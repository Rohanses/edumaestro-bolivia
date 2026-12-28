"""Genera src/lib/peru/cnebDesempenosDatos.js desde el CSV del plan de Perú.

Uso: python3 scripts/peru/generar-cneb.py

POR QUÉ un script y no editar el .js a mano: el CSV es la fuente que se va a
corregir (verificar cada fila contra el Programa curricular de Primaria del
Minedu). Se corrige el CSV y se vuelve a generar; el .js no se toca.

Si existe scripts/peru/cneb-primaria-literal.csv (texto LITERAL del Programa
curricular, extraído con extraer-programa-primaria.py), sus filas REEMPLAZAN a
las del plan para esa competencia y grado (o ciclo, en los estándares).

Estados del CSV → estado en la app:
  «literal»                                → 'literal'
  «resumen fiel…» / «…confirmar contra…»   → 'resumen'  (texto por verificar)
  «PENDIENTE…» (sin texto)                 → no se exporta; sólo se cuenta
"""
import csv
import json
import pathlib

RAIZ = pathlib.Path(__file__).resolve().parents[2]
CSV = RAIZ / 'scripts/peru/cneb-primaria-comunicacion-matematica.csv'
LITERAL = RAIZ / 'scripts/peru/cneb-primaria-literal.csv'
SALIDA = RAIZ / 'src/lib/peru/cnebDesempenosDatos.js'

IDS = {
    'Se comunica oralmente en su lengua materna': 'oral',
    'Lee diversos tipos de textos escritos en su lengua materna': 'lee',
    'Escribe diversos tipos de textos en su lengua materna': 'escribe',
    'Resuelve problemas de cantidad': 'cantidad',
    'Resuelve problemas de regularidad, equivalencia y cambio': 'regularidad',
    'Resuelve problemas de forma, movimiento y localización': 'forma',
    'Resuelve problemas de gestión de datos e incertidumbre': 'datos',
}


def estado(e):
    e = e.strip().lower()
    if e == 'literal':
        return 'literal'
    if e.startswith('pendiente'):
        return 'pendiente'
    return 'resumen'


def main():
    estandares, desempenos, pendientes = {}, {}, {}
    literal = set()
    if LITERAL.exists():
        for f in csv.DictReader(LITERAL.open(encoding='utf-8')):
            cid, fila = f['competencia_id'], {'texto': f['texto'], 'estado': 'literal', 'pagina': int(f['pagina_impresa'])}
            if f['tipo'] == 'estandar':
                estandares.setdefault(cid, {})[f['ciclo']] = fila
                literal.add((cid, 'estandar', f['ciclo']))
            else:
                desempenos.setdefault(cid, {}).setdefault(f['grado'], []).append(fila)
                literal.add((cid, 'desempeno', f['grado']))
    for f in csv.DictReader(CSV.open(encoding='utf-8')):
        cid = IDS[f['competencia']]
        est = estado(f['estado'])
        texto = f['texto'].strip()
        if (cid, f['tipo'], f['ciclo'] if f['tipo'] == 'estandar' else f['grado']) in literal:
            continue  # ya está el texto literal del Programa curricular
        if f['tipo'] == 'capacidad':
            continue  # las capacidades viven en cneb.js (y coinciden: lo fija un test)
        if est == 'pendiente' or not texto:
            clave = f"{cid}:{f['tipo']}:{f['ciclo'] or ''}:{f['grado'] or ''}"
            pendientes[clave] = True
            continue
        fila = {'texto': texto, 'estado': est, 'pagina': int(f['pagina_fuente']) if f['pagina_fuente'].strip().isdigit() else None}
        if f['tipo'] == 'estandar':
            estandares.setdefault(cid, {})[f['ciclo']] = fila
        elif f['tipo'] == 'desempeno':
            desempenos.setdefault(cid, {}).setdefault(f['grado'], []).append(fila)
    js = (
        '// GENERADO por scripts/peru/generar-cneb.py desde el CSV del plan de Perú.\n'
        '// No editar a mano: corregir el CSV y volver a generar.\n'
        f'export const ESTANDARES = {json.dumps(estandares, ensure_ascii=False, indent=2)}\n\n'
        f'export const DESEMPENOS = {json.dumps(desempenos, ensure_ascii=False, indent=2)}\n\n'
        '// Filas del CSV todavía sin texto: «competencia:tipo:ciclo:grado».\n'
        f'export const PENDIENTES = {json.dumps(sorted(pendientes), ensure_ascii=False, indent=2)}\n'
    )
    SALIDA.write_text(js, encoding='utf-8')
    n = sum(len(v) for g in desempenos.values() for v in g.values())
    print(f'{n} desempeños, {sum(len(v) for v in estandares.values())} estándares, {len(pendientes)} pendientes → {SALIDA}')


if __name__ == '__main__':
    main()
