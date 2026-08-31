#!/usr/bin/env python3
"""Convierte lo extraído del PDF de BTH en dos migraciones.

POR QUÉ DOS, y no una que reemplace el catálogo: las 14 carreras que ya están
cargadas están en producción y sus títulos salieron de esta misma fuente —458 de
sus 507 módulos coinciden letra por letra con el PDF—. Reescribirlas cambiaría
la propuesta por defecto de los PDC que las maestras ya vienen usando. Así que:

  1. DESGLOSE. Un UPDATE que sólo toca módulos cuya `descripcion` está vacía.
     Hasta ahora el maestro veía el título del módulo y nada más.
  2. CARRERAS FALTANTES. Un INSERT idempotente con las 23 carreras que el
     documento oficial trae y el catálogo no tenía —entre ellas Turismo y
     Hotelería, Agropecuaria y las cuatro de música—.

Los módulos de las 14 comunes que NO casan por título (49) no se tocan: pueden
ser una redacción distinta del mismo contenido, y decidir eso a ciegas es
justamente lo que no se debe hacer con un catálogo normativo.

    python scripts/contenidos-oficiales/migracion_bth.py
"""
import csv
from pathlib import Path

AQUI = Path(__file__).resolve().parent
REPO = AQUI.parents[1]
ORIGEN = AQUI / 'salida-bth' / 'contenidos-bth-extraido.csv'
MIGRACIONES = REPO / 'supabase' / 'migrations'

# Los títulos del PDF van en mayúsculas; el catálogo los guarda con su
# ortografía. El mapa es explícito a propósito: `.title()` produce «En Madera Y
# Metal» y «De Empresas», y en este proyecto ya rompió un nombre antes.
NOMBRES = {
    'ADMINISTRACIÓN DE EMPRESAS': 'Administración de Empresas',
    'AGROECOLOGÍA': 'Agroecología',
    'AGROPECUARIA': 'Agropecuaria',
    'ARTE Y ARTESANÍA': 'Arte y Artesanía',
    'BELLEZA INTEGRAL': 'Belleza Integral',
    'CANTO': 'Canto',
    'CARPINTERÍA EN MADERA Y METAL': 'Carpintería en Madera y Metal',
    'CERÁMICA Y ALFARERÍA': 'Cerámica y Alfarería',
    'COMUNICACIÓN': 'Comunicación',
    'CONSTRUCCIÓN CIVIL': 'Construcción Civil',
    'CONTADURÍA GENERAL': 'Contaduría General',
    'DANZA FOLKLÓRICA': 'Danza Folklórica',
    'DISEÑO GRÁFICO': 'Diseño Gráfico',
    'ELECTRICIDAD INDUSTRIAL': 'Electricidad Industrial',
    'ELECTROMECÁNICA': 'Electromecánica',
    'ELECTRÓNICA': 'Electrónica',
    'GASTRONOMÍA': 'Gastronomía',
    'GESTIÓN AMBIENTAL': 'Gestión Ambiental',
    'INSTRUMENTO MUSICAL: CUERDA': 'Instrumento Musical: Cuerda',
    'INSTRUMENTO MUSICAL: PERCUSIÓN': 'Instrumento Musical: Percusión',
    'INSTRUMENTO MUSICAL: VIENTO': 'Instrumento Musical: Viento',
    'MECÁNICA AUTOMOTRIZ': 'Mecánica Automotriz',
    'MECÁNICA INDUSTRIAL': 'Mecánica Industrial',
    'MERCADOTECNIA': 'Mercadotecnia',
    'QUÍMICA INDUSTRIAL': 'Química Industrial',
    'ROBÓTICA': 'Robótica',
    'SALUD Y PRIMEROS AUXILIOS': 'Salud y Primeros Auxilios',
    'SECRETARIADO EJECUTIVO': 'Secretariado Ejecutivo',
    'SISTEMAS INFORMÁTICOS': 'Sistemas Informáticos',
    'TEATRO': 'Teatro',
    'TEJIDOS Y TELARES': 'Tejidos y Telares',
    'TEXTILES Y CONFECCIONES': 'Textiles y Confecciones',
    'TRADUCTOR E INTÉRPRETE DE LENGUA EXTRANJERA: INGLÉS':
        'Traductor e Intérprete de Lengua Extranjera: Inglés',
    'TRANSFORMACIÓN DE ALIMENTOS': 'Transformación de Alimentos',
    'TURISMO Y HOTELERÍA': 'Turismo y Hotelería',
    'VETERINARIA Y ZOOTECNIA': 'Veterinaria y Zootecnia',
    'VITICULTURA Y ENOLOGÍA': 'Viticultura y Enología',
}

# Ya cargadas y en producción: de éstas sólo se rellena el desglose que falta.
EN_LA_BASE = {
    'Carpintería en Madera y Metal', 'Construcción Civil', 'Contaduría General',
    'Electricidad Industrial', 'Electromecánica', 'Electrónica', 'Gastronomía',
    'Mecánica Automotriz', 'Mecánica Industrial', 'Química Industrial',
    'Robótica', 'Sistemas Informáticos', 'Textiles y Confecciones',
    'Transformación de Alimentos',
}

# Carga horaria de BTH: 4° lleva menos períodos que 5° y 6°.
PERIODOS = {'4°': 8, '5°': 12, '6°': 12}


def q(v):
    return "'" + str(v).replace("'", "''") + "'"


def main():
    with open(ORIGEN, encoding='utf-8-sig', newline='') as f:
        filas = list(csv.DictReader(f, delimiter=';'))

    faltan = sorted({r['area'] for r in filas} - set(NOMBRES))
    if faltan:
        raise SystemExit(f'sin nombre definido: {faltan}')

    desglose, nuevas = [], []
    for r in filas:
        area = NOMBRES[r['area']]
        if not r['descripcion']:
            continue
        if area in EN_LA_BASE:
            desglose.append((area, r['grado'], r['titulo'].upper(), r['descripcion']))
        else:
            nuevas.append((area, r['grado'], int(r['trimestre']),
                           r['titulo'], r['descripcion'],
                           int(r['semana_del_trimestre']), r['notas']))

    cuerpo = ',\n'.join(
        f'  ({q(a)}, {q(g)}, {q(t)}, {q(d)})' for a, g, t, d in desglose)
    (MIGRACIONES / '2026-08-30-bth-desglose-oficial.sql').write_text(f"""-- Desglose oficial de los módulos de BTH que ya están en el catálogo.
--
-- Hasta ahora el maestro elegía un módulo de BTH y veía su título y nada más:
-- «SEGURIDAD Y SALUD OCUPACIONAL», sin saber qué contiene. El desglose sale de
-- los Planes y Programas del BTH 2023, extraído con
-- `scripts/contenidos-oficiales/extraer_bth.py`.
--
-- Sólo toca filas con la descripción VACÍA y con el título idéntico al oficial.
-- Las 165 que ya traían desarrollo redactado se quedan como están, y los módulos
-- cuyo título no coincide letra por letra tampoco se tocan: pueden ser otra
-- redacción del mismo contenido, y eso no se decide a ciegas.
UPDATE public.cat_contenidos AS c
   SET descripcion = v.descripcion
FROM (VALUES
{cuerpo}
) AS v(area, grado, titulo, descripcion)
WHERE c.nivel = 'BTH' AND c.area = v.area AND c.grado = v.grado
  AND upper(c.titulo) = v.titulo
  AND coalesce(c.descripcion, '') = '';
""", encoding='utf-8')

    valores = ',\n'.join(
        f"  ('BTH', {q(a)}, {q(g)}, {t}, {q(ti)}, {q(d)}, {s}, {PERIODOS[g]}, {q(n)})"
        for a, g, t, ti, d, s, n in nuevas)
    (MIGRACIONES / '2026-08-30-bth-carreras-oficiales-restantes.sql').write_text(f"""-- Las 23 carreras de BTH que el documento oficial trae y el catálogo no tenía.
--
-- El catálogo cubría 14 carreras. Los Planes y Programas del BTH 2023 desarrollan
-- 37: faltaban Turismo y Hotelería, Agropecuaria, Veterinaria, Agroecología, las
-- cuatro de música, Teatro, Danza, Diseño Gráfico, Comunicación, Belleza
-- Integral, Salud y Primeros Auxilios y las administrativas. Un maestro de esas
-- carreras no encontraba su especialidad en la lista.
--
-- Idempotente: reejecutarlo no duplica nada.
INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
   periodos_sugeridos, notas)
SELECT v.*
FROM (VALUES
{valores}
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida,
       periodos_sugeridos, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.titulo = v.titulo);
""", encoding='utf-8')

    print(f'desglose para modulos ya cargados: {len(desglose)} filas')
    print(f'carreras nuevas: {len({a for a, *_ in nuevas})} / {len(nuevas)} modulos')


if __name__ == '__main__':
    main()
