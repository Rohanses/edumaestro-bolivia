#!/usr/bin/env python3
"""Compara la extracción reproducida con las filas versionadas en las migraciones."""
import json
import re
from collections import Counter
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
RAIZ = SCRIPTS.parents[1]
PATRON = re.compile(
    r"^  \('((?:''|[^'])*)', '((?:''|[^'])*)', '((?:''|[^'])*)', "
    r"(\d+)::smallint, '((?:''|[^'])*)',"
)


def restaurar(texto):
    return texto.replace("''", "'")


def clave(fila):
    return (fila['nivel'], fila['area'], fila['grado'], int(fila['trimestre']), fila['titulo'])


with (SCRIPTS / 'filas.json').open(encoding='utf-8') as origen:
    extraidas = {clave(fila) for fila in json.load(origen)}

versionadas = set()
# Inicial no sale de este extractor; las demás migraciones de contenidos oficiales sí
# (la de Lengua Originaria 3° llegó después, el 2026-10-10).
for ruta in sorted((RAIZ / 'supabase' / 'migrations').glob(
        '2026-*-contenidos-oficiales-*.sql')):
    if ruta.name.endswith('-inicial.sql'):
        continue
    for linea in ruta.read_text(encoding='utf-8').splitlines():
        match = PATRON.match(linea)
        if match:
            nivel, area, grado, trimestre, titulo = match.groups()
            versionadas.add(tuple(map(restaurar, (nivel, area, grado)))
                            + (int(trimestre), restaurar(titulo)))

solo_versionadas = versionadas - extraidas
solo_extraidas = extraidas - versionadas
print(f'Versionadas: {len(versionadas)} | Extraídas: {len(extraidas)}')
print(f'Sólo versionadas: {len(solo_versionadas)}')
for contexto, cantidad in sorted(Counter(fila[:2] for fila in solo_versionadas).items()):
    print('  ', contexto, cantidad)
print(f'Sólo extraídas: {len(solo_extraidas)}')
for contexto, cantidad in sorted(Counter(fila[:2] for fila in solo_extraidas).items()):
    print('  ', contexto, cantidad)

# La carga pendiente es Secundaria 3°-6°: allí exigimos reproducción exacta.
# El PDF local de Primaria corresponde a otra descarga/edición del mismo documento
# y difiere en algunos cortes de línea; sus migraciones ya fueron cargadas y no se
# regeneran desde esta copia.
diferencias_secundaria = {
    fila for fila in solo_versionadas | solo_extraidas if fila[0] == 'Secundaria'
}
if diferencias_secundaria:
    raise SystemExit(f'Secundaria no coincide: {len(diferencias_secundaria)} diferencias')
print('Secundaria coincide exactamente con las migraciones versionadas.')
