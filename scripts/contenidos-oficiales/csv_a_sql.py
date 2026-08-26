#!/usr/bin/env python3
"""Convierte los CSV del encargo (docs/CONTRATO-CEA-BTH.md) en migraciones SQL.

POR QUE existe: los CSV llegan de un modelo externo y hay que meterlos en
`cat_contenidos`, `cat_perfiles_salida` y `cat_objetivos_holisticos` sin que el
contenido pase por el contexto del modelo —son cientos de filas—. Este script
lee del disco y escribe SQL al disco; despues `cargar.py` lo manda a la API.

Los INSERT son idempotentes (WHERE NOT EXISTS) y el bloque VALUES sigue el
formato que `cargar.py` sabe partir en lotes.

Uso:
    python scripts/contenidos-oficiales/csv_a_sql.py <carpeta_csv> <nivel> <salida.sql>
    python scripts/contenidos-oficiales/csv_a_sql.py ... --tipo perfiles
"""
import argparse
import csv
import io
import os
import sys

for _f in (sys.stdout, sys.stderr):
    if hasattr(_f, 'reconfigure'):
        _f.reconfigure(encoding='utf-8', errors='replace')


def lit(v):
    """Literal SQL: comilla simple duplicada, o NULL si viene vacio."""
    s = (v or '').strip()
    if s == '':
        return 'NULL'
    return "'" + s.replace("'", "''") + "'"


def num(v):
    s = (v or '').strip()
    return s if s.isdigit() else 'NULL'


def semana_pdc(valor):
    """Semana del TRIMESTRE (1-12) -> semana del PDC (1-4).

    `cat_contenidos.semana_sugerida` tiene un CHECK de 1 a 4: no es la semana del
    trimestre sino la del PDC, que son cuatro (un trimestre son ~12 semanas = 3
    PDC de 4). El encargo pidio la del trimestre porque es como lo lee quien
    tiene delante la norma, asi que la conversion se hace aqui: cada bloque de
    tres semanas del trimestre cae en una semana del PDC.
    """
    s = (valor or '').strip()
    if not s.isdigit():
        return 'NULL'
    # Sin atajos para 1-4: si se dejan pasar tal cual, la semana 3 del trimestre
    # cae en la 3 del PDC mientras la 5 cae en la 2, y el orden se desordena.
    return str(min(4, max(1, -(-int(s) // 3))))


def leer(ruta):
    with io.open(ruta, encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f, delimiter=';'))


# La carga semanal REAL del area tecnica especializada, por año (Reglamento BTH
# art. 14: 32/48/48 horas mensuales). El CSV trae en `periodos_sugeridos` las
# horas del MODULO COMPLETO —64, 80, 96—, que no son periodos de una semana: si
# se cargaran tal cual, la columna «Periodos» del PDC diria «64» en cada semana.
PERIODOS_SEMANA_BTH = {
    'CUARTO AÑO DE ESCOLARIDAD': 8,
    'QUINTO AÑO DE ESCOLARIDAD': 12,
    'SEXTO AÑO DE ESCOLARIDAD': 12,
}

# CEA tecnico: 25 periodos semanales (RM 0001/2026 Alternativa, art. 31.I: cinco
# periodos diarios). El CSV trae 100 en `periodos_sugeridos`, que son las HORAS
# del modulo completo, no de una semana.
PERIODOS_SEMANA_CEA = 25

# Los nombres llegan como en la malla oficial —en mayusculas y con el año
# escrito— y NO se quedan en la base: viajan al documento que firma el maestro.
NOMBRES = {
    'CUARTO AÑO DE ESCOLARIDAD': '4°',
    'QUINTO AÑO DE ESCOLARIDAD': '5°',
    'SEXTO AÑO DE ESCOLARIDAD': '6°',
    'TÉCNICO BÁSICO': 'Técnico Básico',
    'TÉCNICO AUXILIAR': 'Técnico Auxiliar',
    'TÉCNICO MEDIO I': 'Técnico Medio I',
    'TÉCNICO MEDIO II': 'Técnico Medio II',
    'GASTRONOMÍA': 'Gastronomía',
    'MECÁNICA AUTOMOTRIZ': 'Mecánica Automotriz',
    'CONTADURÍA GENERAL': 'Contaduría General',
}


def bonito(v):
    s = (v or '').strip()
    return NOMBRES.get(s, s)


def contenidos(filas, nivel, areas=None):
    vals = []
    for f in filas:
        if f['nivel'].strip() != nivel:
            continue
        if areas and f['area'].strip() not in areas:
            continue
        titulo = (f['titulo'] or '').strip()
        desc = (f['descripcion'] or '').strip()
        # El CSV repite el titulo en la descripcion. Al armar el PDC la celda de
        # Contenidos es «titulo\ndescripcion», asi que saldria el mismo texto dos
        # veces en el documento. Si son iguales, la descripcion se deja vacia.
        if desc == titulo:
            desc = ''
        if nivel == 'CEA':
            periodos = str(PERIODOS_SEMANA_CEA)
        else:
            periodos = PERIODOS_SEMANA_BTH.get((f['grado'] or '').strip())
        if periodos is None:
            periodos = num(f.get('periodos_sugeridos'))
        vals.append(
            '  ({}, {}, {}, {}, {}, {}, {}, {}, {}, {})'.format(
                lit(f['nivel']), lit(bonito(f['area'])), lit(bonito(f['grado'])), num(f['trimestre']),
                lit(titulo), lit(desc), semana_pdc(f['semana_sugerida']), periodos,
                lit(f.get('eje_articulador')), lit(f['notas']),
            )
        )
    cab = """INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.titulo, v.descripcion,
       v.semana_sugerida, v.periodos_sugeridos, v.eje_articulador, v.notas
FROM (VALUES"""
    pie = """) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado AND c.titulo = v.titulo
);"""
    return cab, vals, pie


def perfiles(filas, nivel, areas=None):
    vals = []
    for f in filas:
        if f['nivel'].strip() != nivel:
            continue
        if areas and f['area'].strip() not in areas:
            continue
        vals.append(
            '  ({}, {}, {}, {}, {})'.format(
                lit(f['nivel']), lit(bonito(f['area'])), lit(bonito(f['grado'])), lit(f['texto']), lit(f['fuente'])
            )
        )
    cab = """INSERT INTO public.cat_perfiles_salida
  (nivel, area, grado, texto, fuente)
SELECT v.nivel, v.area, v.grado, v.texto, v.fuente
FROM (VALUES"""
    pie = """) AS v(nivel, area, grado, texto, fuente)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_perfiles_salida p
   WHERE p.nivel = v.nivel AND COALESCE(p.area, '') = COALESCE(v.area, '')
     AND COALESCE(p.grado, '') = COALESCE(v.grado, '')
);"""
    return cab, vals, pie


def holisticos(filas, nivel, areas=None):
    vals = []
    for f in filas:
        if f['nivel'].strip() != nivel:
            continue
        if areas and f['area'].strip() not in areas:
            continue
        vals.append(
            '  ({}, {}, {}, {}, {}, {})'.format(
                lit(f['nivel']), lit(bonito(f['area'])), lit(bonito(f['grado'])), num(f['trimestre']),
                lit(f['texto']), lit(f['notas']),
            )
        )
    cab = """INSERT INTO public.cat_objetivos_holisticos
  (nivel, area, grado, trimestre, texto, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.texto, v.notas
FROM (VALUES"""
    pie = """) AS v(nivel, area, grado, trimestre, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_objetivos_holisticos o
   WHERE o.nivel = v.nivel AND o.area = v.area AND o.grado = v.grado AND o.trimestre = v.trimestre
);"""
    return cab, vals, pie


CONSTRUCTORES = {
    'contenidos': (contenidos, 'contenidos-{sufijo}.csv'),
    'perfiles': (perfiles, 'perfiles.csv'),
    'holisticos': (holisticos, 'holisticos.csv'),
}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('carpeta')
    ap.add_argument('nivel')
    ap.add_argument('salida')
    ap.add_argument('--tipo', default='contenidos', choices=sorted(CONSTRUCTORES))
    ap.add_argument('--cabecera', default='')
    ap.add_argument('--areas', default='', help='areas a incluir, separadas por |')
    a = ap.parse_args()

    fn, patron = CONSTRUCTORES[a.tipo]
    ruta = os.path.join(a.carpeta, patron.format(sufijo=a.nivel.lower()))
    areas = set(x.strip() for x in a.areas.split('|') if x.strip()) or None
    cab, vals, pie = fn(leer(ruta), a.nivel, areas)
    if not vals:
        raise SystemExit(f'{ruta}: ninguna fila de nivel {a.nivel}')

    sql = (a.cabecera + '\n' if a.cabecera else '') + cab + '\n' + ',\n'.join(vals) + '\n' + pie + '\n'
    io.open(a.salida, 'w', encoding='utf-8', newline='\n').write(sql)
    print(f'{a.tipo} {a.nivel}: {len(vals)} filas -> {a.salida}')


if __name__ == '__main__':
    main()
