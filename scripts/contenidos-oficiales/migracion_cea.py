#!/usr/bin/env python3
"""Convierte lo extraído del PDF de Técnica EPJA en dos migraciones.

Mismo criterio que `migracion_bth.py`: lo que ya está cargado y en producción no
se reescribe. De las tres carreras que había —Gastronomía, Contaduría General y
Mecánica Automotriz— sólo se rellena la `descripcion` vacía de los módulos cuyo
título coincide letra por letra con el oficial.

  1. DESGLOSE. UPDATE sobre módulos sin descripción. De 57 módulos de esas tres
     carreras, 47 casan por título.
  2. CARRERAS Y MÓDULOS QUE FALTAN. INSERT idempotente con las 399 filas. Entran
     las 17 carreras nuevas y, de paso, los módulos que les faltaban a Contaduría
     (tenía 19 de 20) y a Mecánica Automotriz (18 de 20).

    python scripts/contenidos-oficiales/migracion_cea.py
"""
import csv
from pathlib import Path

AQUI = Path(__file__).resolve().parent
REPO = AQUI.parents[1]
ORIGEN = AQUI / 'salida-cea' / 'contenidos-cea-extraido.csv'
MIGRACIONES = REPO / 'supabase' / 'migrations'

# Explícito, como en BTH: `.title()` estropea «Y ENOLOGÍA» y «DE LA INFORMACIÓN».
# Dos nombres se completan con los del índice, porque el encabezado de la sección
# los corta: «ENTRENADOR DE PRÁCTICAS» y «TECNOLOGÍA DE LA INFORMACIÓN».
NOMBRES = {
    'AGROPECUARIA': 'Agropecuaria',
    'BELLEZA INTEGRAL': 'Belleza Integral',
    'CONSTRUCCIÓN CIVIL': 'Construcción Civil',
    'CONTADURÍA GENERAL': 'Contaduría General',
    'ELECTRICIDAD INDUSTRIAL': 'Electricidad Industrial',
    'ELECTROMECÁNICA': 'Electromecánica',
    'ELECTRÓNICA': 'Electrónica',
    'ENTRENADOR DE PRÁCTICAS': 'Entrenador de Prácticas Deportivas',
    'FRUTICULTURA': 'Fruticultura',
    'GASTRONOMÍA': 'Gastronomía',
    'MECÁNICA AUTOMOTRIZ': 'Mecánica Automotriz',
    'MECÁNICA INDUSTRIAL': 'Mecánica Industrial',
    'MEDICINA TRADICIONAL': 'Medicina Tradicional',
    'PARVULARIA': 'Parvularia',
    'SECRETARIADO EJECUTIVO': 'Secretariado Ejecutivo',
    'SISTEMAS INFORMÁTICOS': 'Sistemas Informáticos',
    'TECNOLOGÍA DE LA INFORMACIÓN': 'Tecnología de la Información Digital',
    'TEXTIL Y CONFECCIÓN': 'Textil y Confección',
    'TURISMO': 'Turismo',
    'VITICULTURA Y ENOLOGÍA': 'Viticultura y Enología',
}

YA_EN_LA_BASE = {'Gastronomía', 'Contaduría General', 'Mecánica Automotriz'}

PERIODOS = 25   # el que ya usan las filas de CEA cargadas


def q(v):
    return "'" + str(v).replace("'", "''") + "'"


def reparto(orden):
    """Un semestre trae cinco módulos y el PDC tiene tres trimestres: van dos,
    dos y uno —el último de cada semestre es el emergente o el de graduación—."""
    return min(3, (orden + 1) // 2), (orden - 1) % 4 + 1


def main():
    with open(ORIGEN, encoding='utf-8-sig', newline='') as f:
        filas = list(csv.DictReader(f, delimiter=';'))

    faltan = sorted({r['area'] for r in filas} - set(NOMBRES))
    if faltan:
        raise SystemExit(f'sin nombre definido: {faltan}')

    desglose, todas, orden = [], [], {}
    for r in filas:
        area = NOMBRES[r['area']]
        clave = (area, r['grado'])
        orden[clave] = orden.get(clave, 0) + 1
        trimestre, semana = reparto(orden[clave])
        todas.append((area, r['grado'], trimestre, r['titulo'], r['descripcion'],
                      semana, r['notas']))
        if r['descripcion'] and area in YA_EN_LA_BASE:
            desglose.append((area, r['grado'], r['titulo'].upper(), r['descripcion']))

    cuerpo = ',\n'.join(f'  ({q(a)}, {q(g)}, {q(t)}, {q(d)})' for a, g, t, d in desglose)
    (MIGRACIONES / '2026-08-30-cea-desglose-oficial.sql').write_text(f"""-- Desglose oficial de los módulos de CEA técnica ya cargados.
--
-- Las tres carreras que había —Gastronomía, Contaduría General y Mecánica
-- Automotriz— entraban al plan con el título del módulo y nada más. El desglose
-- sale de los Planes y Programas de Educación Técnica EPJA 2023, extraído con
-- `scripts/contenidos-oficiales/extraer_cea.py`.
--
-- Sólo toca filas con la descripción VACÍA y con el título idéntico al oficial.
UPDATE public.cat_contenidos AS c
   SET descripcion = v.descripcion
FROM (VALUES
{cuerpo}
) AS v(area, grado, titulo, descripcion)
WHERE c.nivel = 'CEA' AND c.area = v.area AND c.grado = v.grado
  AND upper(c.titulo) = v.titulo
  AND coalesce(c.descripcion, '') = '';
""", encoding='utf-8')

    valores = ',\n'.join(
        f"  ('CEA', {q(a)}, {q(g)}, {t}, {q(ti)}, {q(d)}, {s}, {PERIODOS}, {q(n)})"
        for a, g, t, ti, d, s, n in todas)
    (MIGRACIONES / '2026-08-30-cea-carreras-oficiales-restantes.sql').write_text(f"""-- Las 17 carreras técnicas de CEA que faltaban, y los módulos sueltos de las 3
-- que ya estaban.
--
-- El catálogo cubría 3 carreras técnicas. Los Planes y Programas de Educación
-- Técnica EPJA 2023 desarrollan 20: faltaban Agropecuaria, Belleza Integral,
-- Construcción Civil, Electricidad, Electromecánica, Electrónica, Entrenador de
-- Prácticas Deportivas, Fruticultura, Mecánica Industrial, Medicina Tradicional,
-- Parvularia, Secretariado, Sistemas Informáticos, Tecnología de la Información
-- Digital, Textil y Confección, Turismo y Viticultura y Enología.
--
-- La norma fija 20 módulos por carrera, 5 por semestre, y eso es lo que trae el
-- documento en 19 de las 20 —la excepción es Gastronomía, donde el PDF salta del
-- módulo XII al XIV y Técnico Medio I se queda con cuatro: es un salto del
-- documento, no de la extracción, y por eso no se inventa el que falta—.
--
-- Idempotente: reejecutarlo no duplica nada. Entra también lo que les faltaba a
-- Contaduría General (tenía 19 de 20) y a Mecánica Automotriz (18 de 20).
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
    print(f'insert idempotente: {len(todas)} filas / {len({a for a, *_ in todas})} carreras')


if __name__ == '__main__':
    main()
