"""banco-secundaria.csv → src/lib/estrategiaSecundariaBanco.js.

El CSV es la fuente: se abre en Excel o Sheets, una fila por actividad.
Columnas: id (único, b.<area>.<cap>.<a|b><n>), area (lex, cos, cs, cyl…),
capacidad (lec, esc, ora, log, ind), anios (1-3 o 4-6), titulo,
que_se_hace, evidencia, criterio_1a4 (el número del criterio del punto 5.1).

    python3 scripts/estrategia-secundaria/generar_banco.py
"""
import csv, json, pathlib, sys

AQUI = pathlib.Path(__file__).parent
SALIDA = AQUI.parent.parent / 'src/lib/estrategiaSecundariaBanco.js'
AREAS = {'bio','ef','fis','qui','mat','tec','lex','lor','cyl','cs','apv','mus','cos','val'}
CAPS = {'lec','esc','ora','log','ind'}

filas, ids = [], set()
with open(AQUI / 'banco-secundaria.csv', encoding='utf-8') as f:
    for i, r in enumerate(csv.DictReader(f), start=2):
        err = []
        if r['id'] in ids: err.append('id repetido')
        if r['area'] not in AREAS: err.append('área desconocida')
        if r['capacidad'] not in CAPS: err.append('capacidad desconocida')
        if r['anios'] not in ('1-3', '4-6'): err.append('anios debe ser 1-3 o 4-6')
        if r['criterio_1a4'] not in ('1','2','3','4'): err.append('criterio debe ser 1 a 4')
        if not all(r[k].strip() for k in ('titulo','que_se_hace','evidencia')): err.append('falta texto')
        if err: sys.exit(f'Fila {i}: ' + ', '.join(err))
        ids.add(r['id'])
        filas.append([r['id'], r['anios'], r['titulo'].strip(), r['que_se_hace'].strip(), r['evidencia'].strip(), int(r['criterio_1a4']) - 1])

cuerpo = ',\n'.join('  ' + json.dumps(f, ensure_ascii=False) for f in filas)
SALIDA.write_text(
    '// GENERADO por scripts/estrategia-secundaria/generar_banco.py desde\n'
    '// banco-secundaria.csv. No editar a mano: se edita el CSV.\n'
    '// Propuestas escritas a mano a partir del documento de la Estrategia, NO\n'
    '// actividades del Ministerio. [id, años, título, qué se hace, evidencia, criterio]\n'
    f'export const BANCO = [\n{cuerpo},\n]\n', encoding='utf-8')
print(f'{len(filas)} actividades → {SALIDA.relative_to(AQUI.parent.parent)}')
