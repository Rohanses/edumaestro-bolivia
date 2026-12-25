#!/usr/bin/env python3
"""Carga archivos de migración del catálogo vía la Management API de Supabase.

POR QUÉ existe este script: cargar por el MCP de Supabase obliga a que el SQL pase
por el contexto del modelo —leer el archivo y volver a escribirlo dentro de la
llamada— y eso cuesta ~20 000 tokens por trozo. Aquí los datos van del disco a la
red sin que el modelo los vea: sólo lee el resumen de filas insertadas.

POR QUÉ parte los archivos: cada migración es UN solo INSERT de 200-240 KB con
cientos de filas en el VALUES. La API rechaza cuerpos de ese tamaño, así que hay
que repetir cabecera y pie alrededor de lotes de filas. El corte siempre cae en
una frontera de fila (línea terminada en «),») para no partir un literal SQL.

Uso:
    export SUPABASE_ACCESS_TOKEN=sbp_...
    python3 scripts/contenidos-oficiales/cargar.py supabase/migrations/*.sql

    python3 scripts/contenidos-oficiales/cargar.py --probar   # sólo verifica acceso
"""

import json
import os
import subprocess
import sys
import tempfile

# El script nació en el contenedor Linux de la nube, donde la salida es UTF-8.
# En Windows la consola usa cp1252 y el primer «→» de los mensajes reventaba con
# UnicodeEncodeError ANTES de enviar el primer lote. Se fuerza UTF-8 en la salida
# para que el script sirva en las dos plataformas.
for _flujo in (sys.stdout, sys.stderr):
    if hasattr(_flujo, 'reconfigure'):
        _flujo.reconfigure(encoding='utf-8', errors='replace')

PROYECTO = os.environ.get('SUPABASE_PROJECT_REF', 'rxoytgfxibpdzdxgynkb')
API = f'https://api.supabase.com/v1/projects/{PROYECTO}/database/query'

# 80 KB por lote: holgado bajo el límite de la API y suficientemente grande para
# que los tres archivos de Secundaria entren en ~9 peticiones en total.
TAMANO_LOTE = 80_000


def consultar(sql):
    """Ejecuta SQL contra el proyecto. Devuelve (ok, respuesta_texto)."""
    token = os.environ.get('SUPABASE_ACCESS_TOKEN')
    if not token:
        return False, 'Falta SUPABASE_ACCESS_TOKEN en el entorno'

    with tempfile.NamedTemporaryFile('w', suffix='.json', delete=False,
                                     encoding='utf-8') as f:
        json.dump({'query': sql}, f, ensure_ascii=False)
        payload = f.name

    try:
        # curl y no urllib: ya está configurado para el proxy y el CA bundle
        # del contenedor, y ahí urllib falla la verificación TLS.
        r = subprocess.run(
            ['curl', '-sS', '-X', 'POST', API,
             '-H', f'Authorization: Bearer {token}',
             '-H', 'Content-Type: application/json',
             '-w', '\n%{http_code}',
             '--data-binary', f'@{payload}'],
            # encoding explícito: `text=True` decodifica con la codificación del
            # sistema, que en Windows es cp1252, y la respuesta de la API viene en
            # UTF-8. Con acentos en los datos el hilo lector reventaba ANTES de
            # poder leer el resultado, aunque la carga hubiera ido bien.
            capture_output=True, text=True, encoding='utf-8', errors='replace',
            timeout=300)
    finally:
        os.unlink(payload)

    salida = r.stdout.rsplit('\n', 1)
    codigo = salida[-1].strip() if len(salida) > 1 else '000'
    cuerpo = salida[0] if len(salida) > 1 else r.stdout
    # La Management API responde 201 a este endpoint, no 200: comparar con '200'
    # daba «Acceso FALLÓ» aunque el cuerpo trajera el resultado correcto. Se
    # acepta cualquier 2xx para no volver a atarse a un código concreto.
    return codigo.startswith('2'), (cuerpo or r.stderr).strip()


def partir_bloques(texto):
    """Agrupa bloques `DO $do$ … END $do$;` en lotes de ~TAMANO_LOTE.

    Las migraciones de secuencias (scripts/secuencias-oficiales) no son un INSERT
    con VALUES sino un bloque por tema, porque cada secuencia necesita los ids de
    sus momentos y criterios recién creados. Cada bloque es autónomo e idempotente,
    así que basta con no partir ninguno a la mitad.
    """
    bloques, actual = [], []
    for l in texto.split('\n'):
        if l.startswith('DO $do$'):
            actual = [l]
        elif actual:
            actual.append(l)
            if l.startswith('END $do$;'):
                bloques.append('\n'.join(actual))
                actual = []
    lotes, lote, peso = [], [], 0
    for b in bloques:
        lote.append(b)
        peso += len(b) + 1
        if peso >= TAMANO_LOTE:
            lotes.append('\n'.join(lote))
            lote, peso = [], 0
    if lote:
        lotes.append('\n'.join(lote))
    return lotes


def partir(ruta):
    """Divide un archivo de migración en sentencias INSERT completas."""
    texto = open(ruta, encoding='utf-8').read()
    if '\nDO $do$' in texto:
        return partir_bloques(texto)
    lineas = texto.split('\n')

    ini = fin = None
    for i, l in enumerate(lineas):
        if l.startswith('FROM (VALUES'):
            ini = i
        elif l.startswith(') AS v(') and ini is not None:
            fin = i
            break
    if ini is None or fin is None:
        raise SystemExit(f'{ruta}: no encontré el bloque VALUES')

    # La cabecera arranca en la sentencia, no en el comentario del principio: los
    # comentarios no hacen falta y sólo engordan cada petición. Vale UPDATE además
    # de INSERT porque una migración correctiva sobre filas ya cargadas no puede
    # ser un INSERT (el de origen lleva WHERE NOT EXISTS y no las tocaría).
    cabecera = None
    for i in range(ini, -1, -1):
        if lineas[i].startswith(('INSERT INTO', 'UPDATE ')):
            cabecera = '\n'.join(lineas[i:ini + 1])
            break
    if cabecera is None:
        raise SystemExit(f'{ruta}: el bloque VALUES no cuelga de un INSERT ni de un UPDATE')

    pie = '\n'.join(lineas[fin:])
    filas = lineas[ini + 1:fin]

    lotes, actual, peso = [], [], 0
    for f in filas:
        actual.append(f)
        peso += len(f) + 1
        # Cortar sólo en frontera de fila para no partir un literal a la mitad.
        if peso >= TAMANO_LOTE and f.rstrip().endswith('),'):
            lotes.append(actual)
            actual, peso = [], 0
    if actual:
        lotes.append(actual)

    # La última fila de cada lote no lleva coma final.
    return [cabecera + '\n' + '\n'.join(b).rstrip().rstrip(',') + '\n' + pie
            for b in lotes]


def conteos():
    ok, r = consultar("""
        SELECT nivel, count(*) AS filas, count(DISTINCT area) AS areas,
               count(DISTINCT grado) AS grados
          FROM public.cat_contenidos
         WHERE notas LIKE 'Planes y Programas%'
         GROUP BY nivel ORDER BY nivel
    """)
    print('\n=== Catálogo oficial cargado ===')
    print(r if ok else f'ERROR: {r}')


def main():
    args = sys.argv[1:]

    if not args or '--probar' in args:
        ok, r = consultar('SELECT 1 AS prueba')
        print('Acceso OK' if ok else f'Acceso FALLÓ: {r}')
        if ok and not args:
            conteos()
        return 0 if ok else 1

    ok, r = consultar('SELECT 1')
    if not ok:
        print(f'No hay acceso a la API: {r}')
        return 1

    for ruta in args:
        lotes = partir(ruta)
        print(f'\n{os.path.basename(ruta)} → {len(lotes)} lote(s)')
        for i, sql in enumerate(lotes, 1):
            ok, r = consultar(sql)
            if ok:
                print(f'  lote {i}/{len(lotes)}  OK  ({len(sql) // 1024} KB)')
            else:
                print(f'  lote {i}/{len(lotes)}  FALLÓ: {r[:400]}')
                return 1

    conteos()
    return 0


if __name__ == '__main__':
    sys.exit(main())
