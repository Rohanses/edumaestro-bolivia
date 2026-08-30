#!/usr/bin/env python3
"""Convierte el paquete normativo (CSV de los Planes y Programas) en migraciones.

El paquete lo produjo una extracción documentada de los documentos oficiales
—ver `estructura.md` que lo acompaña— y trae más de lo que la aplicación tenía:
dos carreras de BTH que faltaban, la formación humanística de CEA, y objetivos
holísticos y perfiles adicionales.

Este script NO carga nada: escribe archivos .sql en supabase/migrations/ para
revisarlos antes de aplicarlos. Los datos van del CSV al disco sin pasar por el
contexto de ningún modelo.

    python scripts/paquete-normativo/importar.py <carpeta-del-paquete>

TRAMPAS QUE RESUELVE, y por las que no se puede cargar el CSV tal cual:

1. `periodos_sugeridos` del CSV son HORAS del módulo o del año (64, 80, 27...).
   La aplicación guarda PERÍODOS SEMANALES. Para BTH el Reglamento fija el
   equivalente semanal: 8 en 4°, 12 en 5° y 6°, que es justo lo que ya tienen
   las carreras cargadas.
2. Los nombres vienen EN MAYÚSCULAS y con la denominación larga del grado
   («CUARTO AÑO DE ESCOLARIDAD»); la base usa «Sistemas Informáticos» y «4°».
   El mapa es explícito a propósito: `.title()` convertiría «DE» en «De».
3. `descripcion` repite el título en todas las filas. Se deja en NULL, como las
   carreras ya cargadas: duplicar el título no aporta desarrollo y falsearía la
   medida de cuántos módulos están desarrollados por dentro.
4. La formación humanística de CEA («APRENDIZAJES APLICADOS (3er. Año)»...) se
   OMITE: sus etapas no existen en el selector de la aplicación, así que cargarla
   exige tocar el código y va aparte.
"""
import csv
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
MIGRACIONES = REPO / 'supabase' / 'migrations'
FECHA = '2026-08-30'

# Todas las carreras del paquete. El paquete CRECIÓ mientras se cargaba —pasó de
# cinco carreras a nueve—, así que aquí no se filtra por «las nuevas»: se procesan
# todas y la idempotencia del WHERE NOT EXISTS evita duplicar las ya cargadas. Si
# mañana aparece otra carrera, basta añadirla a este mapa.
#
# El mapa es explícito y no un `.title()`: eso convertiría «DE» en «De» y
# «EN MADERA Y METAL» en «En Madera Y Metal».
CARRERAS = {
    'SISTEMAS INFORMÁTICOS': 'Sistemas Informáticos',
    'TRANSFORMACIÓN DE ALIMENTOS': 'Transformación de Alimentos',
    'CONTADURÍA GENERAL': 'Contaduría General',
    'GASTRONOMÍA': 'Gastronomía',
    'MECÁNICA AUTOMOTRIZ': 'Mecánica Automotriz',
    'CONSTRUCCIÓN CIVIL': 'Construcción Civil',
    'CARPINTERÍA EN MADERA Y METAL': 'Carpintería en Madera y Metal',
    'QUÍMICA INDUSTRIAL': 'Química Industrial',
    'TEXTILES Y CONFECCIONES': 'Textiles y Confecciones',
    'COMUNICACIÓN Y LENGUAJES': 'Comunicación y Lenguajes',
    'MATEMÁTICA': 'Matemática',
    'CIENCIAS NATURALES': 'Ciencias Naturales',
    'CIENCIAS SOCIALES': 'Ciencias Sociales',
    'MECÁNICA INDUSTRIAL': 'Mecánica Industrial',
    'ELECTRICIDAD INDUSTRIAL': 'Electricidad Industrial',
    'ELECTRÓNICA': 'Electrónica',
    'ELECTROMECÁNICA': 'Electromecánica',
    'ROBÓTICA': 'Robótica',
}

GRADOS_BTH = {
    'CUARTO AÑO DE ESCOLARIDAD': '4°',
    'QUINTO AÑO DE ESCOLARIDAD': '5°',
    'SEXTO AÑO DE ESCOLARIDAD': '6°',
}
PERIODOS_BTH = {'4°': 8, '5°': 12, '6°': 12}

GRADOS_CEA = {
    'TÉCNICO BÁSICO': 'Técnico Básico',
    'TÉCNICO AUXILIAR': 'Técnico Auxiliar',
    'TÉCNICO MEDIO I': 'Técnico Medio I',
    'TÉCNICO MEDIO II': 'Técnico Medio II',
    # La ruta humanística de EPJA: cinco etapas por año, no por semestre.
    'APRENDIZAJES ELEMENTALES (1er. Año)': 'Aprendizajes Elementales (1er. Año)',
    'APRENDIZAJES AVANZADOS (2do. Año)': 'Aprendizajes Avanzados (2do. Año)',
    'APRENDIZAJES APLICADOS (3er. Año)': 'Aprendizajes Aplicados (3er. Año)',
    'APRENDIZAJES COMPLEMENTARIOS (4to. Año)': 'Aprendizajes Complementarios (4to. Año)',
    'APRENDIZAJES ESPECIALIZADOS (5to. Año)': 'Aprendizajes Especializados (5to. Año)',
}

# Los periodos semanales que fija la norma para la formación humanística de EPJA:
# 10 por área activa en Secundaria. En Primaria la carga es integrada y no se
# desagrega por área, así que se usa el valor operativo del propio paquete.
PERIODOS_CEA_HUMANISTICA = {
    'Aprendizajes Elementales (1er. Año)': 4,
    'Aprendizajes Avanzados (2do. Año)': 4,
    'Aprendizajes Aplicados (3er. Año)': 10,
    'Aprendizajes Complementarios (4to. Año)': 10,
    'Aprendizajes Especializados (5to. Año)': 10,
}


def q(v):
    """Literal SQL. NULL cuando no hay valor."""
    if v is None or str(v).strip() == '':
        return 'NULL'
    return "'" + str(v).strip().replace("'", "''") + "'"


def leer(ruta):
    # utf-8-sig: los CSV traen BOM y si no la primera cabecera sale con basura.
    with open(ruta, encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f, delimiter=';'))


def campo(fila, *nombres):
    """El paquete cambió de esquema en la v2: `semana_sugerida` pasó a
    `semana_del_trimestre` y `periodos_sugeridos` se partió en `horas_totales` y
    `periodos_semanales`. Se aceptan los dos para poder recargar entregas viejas."""
    for n in nombres:
        v = (fila.get(n) or '').strip()
        if v:
            return v
    return ''


def normalizar(fila):
    """Devuelve (area, grado) en el formato de la base, o None si va aparte."""
    area = CARRERAS.get(fila['area'])
    grado = GRADOS_BTH.get(fila['grado']) or GRADOS_CEA.get(fila['grado'])
    if not area or not grado:
        return None
    return area, grado


def contenidos_bth(filas):
    """Las dos carreras que faltaban. Idempotente por nivel+área+grado+título.

    La semana del CSV NO sirve tal cual: ahí numera las ~12 semanas del trimestre
    (llega hasta 11) y en la base `semana_sugerida` son las CUATRO semanas de un
    PDC, con un CHECK que lo exige. Se reparten los contenidos de cada trimestre
    en 1-4 por orden, que es lo que hace `ventanaDelPdc` al proponer los temas.
    Es una ayuda de implementación, no una prescripción: el propio paquete lo
    advierte para esta columna.
    """
    propios = [f for f in filas if f['nivel'] == 'BTH' and normalizar(f)]
    propios.sort(key=lambda f: (f['area'], f['grado'], int(f['trimestre']),
                                int(campo(f, 'semana_del_trimestre', 'semana_sugerida') or 1),
                                campo(f, 'codigo')))

    valores, descripciones, orden = [], [], {}
    for f in propios:
        area, grado = normalizar(f)
        clave = (area, grado, f['trimestre'])
        orden[clave] = orden.get(clave, 0) + 1
        semana = (orden[clave] - 1) % 4 + 1
        desglose = campo(f, 'descripcion')
        errata = campo(f, 'nota_fuente')
        notas = campo(f, 'notas')
        if errata:
            notas = f'{notas} · Nota de la fuente: {errata}'.strip(' ·')
        valores.append(
            f"  ('BTH', {q(area)}, {q(grado)}, {f['trimestre']}, {q(f['titulo'])}, "
            f"{q(desglose) if desglose else 'NULL'}, {semana}, {PERIODOS_BTH[grado]}, "
            f"NULL, {q(notas)})"
        )
        if desglose:
            descripciones.append(
                f"  ({q(area)}, {q(grado)}, {q(f['titulo'])}, {q(desglose)})")
    if not valores:
        return None, 0
    cuerpo = ',\n'.join(valores)
    return f"""-- BTH · las dos carreras que faltaban en el catálogo.
--
-- Los Planes y Programas del Bachillerato Técnico Humanístico 2023 traen nueve
-- carreras y la aplicación sólo tenía tres: Gastronomía, Mecánica Automotriz y
-- Contaduría General. Se cargan todas; las ya presentes no se duplican.
--
-- `periodos_sugeridos` NO es el del CSV —ahí son horas del año— sino el
-- equivalente semanal que fija el Reglamento BTH y que ya usan las otras tres
-- carreras: 8 en 4°, 12 en 5° y 6°.
--
-- `descripcion` va en NULL como en el resto de BTH: el CSV repite ahí el título
-- y duplicarlo no aportaría nada.
--
-- `semana_sugerida` tampoco es la del CSV: ahí numera las ~12 semanas del
-- trimestre y aquí son las CUATRO de un PDC (hay un CHECK que lo exige). Se
-- reparten en 1-4 por orden dentro de cada trimestre.
--
-- Idempotente: WHERE NOT EXISTS.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
   periodos_sugeridos, eje_articulador, notas)
SELECT v.*
FROM (VALUES
{cuerpo}
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
       periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.titulo = v.titulo);
""", len(valores)


def contenidos_cea_humanistica(filas):
    """Las cuatro áreas humanísticas de EPJA, que la aplicación no tenía: hoy CEA
    sólo sirve para las tres carreras técnicas, y la mayoría de estudiantes de un
    CEA está en la formación humanística."""
    propios = [f for f in filas
               if f['nivel'] == 'CEA'
               and campo(f, 'grado').startswith('APRENDIZAJES')
               and normalizar(f)]
    propios.sort(key=lambda f: (f['area'], f['grado'], int(f['trimestre']),
                                int(campo(f, 'semana_del_trimestre', 'semana_sugerida') or 1)))
    valores, orden = [], {}
    for f in propios:
        area, grado = normalizar(f)
        clave = (area, grado, f['trimestre'])
        orden[clave] = orden.get(clave, 0) + 1
        semana = (orden[clave] - 1) % 4 + 1
        desglose = campo(f, 'descripcion')
        valores.append(
            f"  ('CEA', {q(area)}, {q(grado)}, {f['trimestre']}, {q(f['titulo'])}, "
            f"{q(desglose) if desglose else 'NULL'}, {semana}, "
            f"{PERIODOS_CEA_HUMANISTICA.get(grado, 10)}, NULL, {q(campo(f, 'notas'))})")
    if not valores:
        return None, 0
    cuerpo = ',\n'.join(valores)
    return f"""-- CEA · la formación humanística, que faltaba entera.
--
-- Hasta ahora CEA sólo servía para las tres carreras técnicas, y la mayoría de
-- estudiantes de un Centro de Educación Alternativa está en la ruta humanística.
--
-- Sus etapas se nombran por AÑO («Aprendizajes Aplicados (3er. Año)») y no por
-- semestre como las técnicas, así que en la aplicación las etapas dependen del
-- área elegida (ver `gradosDe` en constants/sep.js).
--
-- Idempotente: WHERE NOT EXISTS.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
   periodos_sugeridos, eje_articulador, notas)
SELECT v.*
FROM (VALUES
{cuerpo}
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
       periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.titulo = v.titulo);
""", len(valores)


def holisticos(filas):
    valores = []
    for f in filas:
        norm = normalizar(f)
        if not norm:
            continue
        area, grado = norm
        valores.append(
            f"  ({q(f['nivel'])}, {q(area)}, {q(grado)}, {f['trimestre']}, "
            f"{q(f['texto'])}, {q(f.get('notas'))})"
        )
    if not valores:
        return None, 0
    cuerpo = ',\n'.join(valores)
    return f"""-- Objetivos holísticos por contexto para BTH y la técnica de CEA.
--
-- Se omiten los de la formación humanística de CEA: sus etapas todavía no
-- existen en el selector de la aplicación.
--
-- Idempotente: WHERE NOT EXISTS por nivel+área+grado+trimestre.
INSERT INTO public.cat_objetivos_holisticos (nivel, area, grado, trimestre, texto, notas)
SELECT v.*
FROM (VALUES
{cuerpo}
) AS v(nivel, area, grado, trimestre, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_objetivos_holisticos o
   WHERE o.nivel = v.nivel AND o.area = v.area AND o.grado = v.grado
     AND o.trimestre = v.trimestre);
""", len(valores)


def perfiles(filas):
    valores = []
    for f in filas:
        norm = normalizar(f)
        if not norm:
            continue
        area, grado = norm
        valores.append(
            f"  ({q(f['nivel'])}, {q(area)}, {q(grado)}, {q(f['texto'])}, {q(f.get('fuente'))})"
        )
    if not valores:
        return None, 0
    cuerpo = ',\n'.join(valores)
    return f"""-- Perfiles de salida por carrera y etapa, citando la página de la fuente.
--
-- Se omiten los de la formación humanística de CEA, que va aparte.
--
-- Idempotente: WHERE NOT EXISTS por nivel+área+grado.
INSERT INTO public.cat_perfiles_salida (nivel, area, grado, texto, fuente)
SELECT v.*
FROM (VALUES
{cuerpo}
) AS v(nivel, area, grado, texto, fuente)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_perfiles_salida p
   WHERE p.nivel = v.nivel AND p.area = v.area AND p.grado = v.grado);
""", len(valores)


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    paquete = Path(sys.argv[1])

    trabajos = [
        ('bth-carreras-nuevas', contenidos_bth, leer(paquete / 'contenidos-bth.csv')),
        ('cea-humanistica', contenidos_cea_humanistica, leer(paquete / 'contenidos-cea.csv')),
        ('holisticos-bth-cea', holisticos, leer(paquete / 'holisticos.csv')),
        ('perfiles-bth-cea', perfiles, leer(paquete / 'perfiles.csv')),
    ]

    for nombre, fn, filas in trabajos:
        sql, n = fn(filas)
        if not sql:
            print(f'{nombre}: nada que cargar')
            continue
        destino = MIGRACIONES / f'{FECHA}-{nombre}.sql'
        destino.write_text(sql, encoding='utf-8')
        print(f'{destino.name}: {n} filas (de {len(filas)} del CSV)')


if __name__ == '__main__':
    main()
