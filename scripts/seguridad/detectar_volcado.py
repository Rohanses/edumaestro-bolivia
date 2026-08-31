#!/usr/bin/env python3
"""¿Alguien está copiando el catálogo? Mira quién lo lee y cómo.

POR QUÉ NO SE PUEDE IMPEDIR, Y SÍ SE PUEDE VER. Con una cuenta gratuita se
pueden paginar las tablas del catálogo y llevarse unas 47 000 filas. Eso no
tiene arreglo completo: si el navegador del maestro recibe el dato para
pintarlo, el dato se puede guardar. Lo que sí se puede es DARSE CUENTA, y ahí
el patrón es inconfundible —un maestro consulta su nivel, su área y su grado;
quien copia recorre las 464 combinaciones que existen—.

POR QUÉ POR LOS REGISTROS DE LA API Y NO DESDE LA APLICACIÓN. Contar desde el
cliente no serviría de nada: quien copia no usa la aplicación, va directo a
`/rest/v1/`. Los registros de la puerta de entrada, en cambio, ven TODAS las
peticiones, vengan de donde vengan, y traen quién las hizo, qué pidió y con
qué programa. Y esto no toca ni una línea de lo que está funcionando.

    python scripts/seguridad/detectar_volcado.py          # últimas 23 horas
    python scripts/seguridad/detectar_volcado.py --horas 6

⚠️ LOS REGISTROS NO SON ETERNOS: la ventana máxima que devuelve la API es de 24
horas, y Supabase los conserva según el plan. Esto sirve para mirar qué pasó
ayer, no para auditar el mes pasado. Si sospechas de algo, guarda la salida.
"""
import argparse
import datetime
import json
import os
import subprocess
import sys
import urllib.parse
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402

PROYECTO = 'rxoytgfxibpdzdxgynkb'

# Umbrales, medidos sobre el uso real: los maestros más activos hacen entre 20 y
# 270 peticiones al día y consultan entre 10 y 140 combinaciones. Quien copia
# necesita recorrer las 464 que existen, y lo hace de una sentada.
TOPE_PETICIONES = 500
TOPE_CONSULTAS = 200

# Cuentas de casa. NO se excluyen del informe —esconderlas sería el sitio
# perfecto para esconderse— pero se marcan, porque la de pruebas dispara la
# alarma cada vez que corre el E2E y una alarma que suena siempre deja de
# leerse.
CUENTAS_PROPIAS = {
    'e2e.playwright@pdcfaster.com': 'cuenta de pruebas automáticas (E2E)',
}

# Un maestro entra por el navegador, y todos los navegadores dicen «Mozilla» en
# su identificación. `curl`, `python-requests`, `wget` o `node` no son un
# maestro: son un programa. Basta UNA petición así para mirar la cuenta de
# cerca.
CONSULTA = """
select payload.subject as usuario,
       count(*) as peticiones,
       count(distinct request.search) as consultas,
       countif(headers.user_agent not like '%Mozilla%') as no_navegador,
       substr(any_value(headers.user_agent), 1, 46) as agente
from edge_logs
cross join unnest(metadata) as m
cross join unnest(m.request) as request
cross join unnest(request.headers) as headers
cross join unnest(request.sb) as sb
cross join unnest(sb.jwt) as jwt
cross join unnest(jwt.authorization) as authz
cross join unnest(authz.payload) as payload
where request.path like '%/rest/v1/cat_%'
group by usuario
order by peticiones desc
limit 40
"""


def registros(horas):
    token = os.environ.get('SUPABASE_ACCESS_TOKEN')
    if not token:
        raise SystemExit('Falta SUPABASE_ACCESS_TOKEN en el entorno.')
    fin = datetime.datetime.now(datetime.timezone.utc)
    ini = fin - datetime.timedelta(hours=min(horas, 23))
    url = (f'https://api.supabase.com/v1/projects/{PROYECTO}'
           f'/analytics/endpoints/logs.all?sql={urllib.parse.quote(CONSULTA)}'
           f'&iso_timestamp_start={ini.strftime("%Y-%m-%dT%H:%M:%SZ")}'
           f'&iso_timestamp_end={fin.strftime("%Y-%m-%dT%H:%M:%SZ")}')
    r = subprocess.run(['curl', '-sS', '-H', f'Authorization: Bearer {token}', url],
                       capture_output=True, text=True, encoding='utf-8',
                       errors='replace', timeout=120)
    datos = json.loads(r.stdout or '{}')
    if datos.get('error'):
        raise SystemExit(f'La API de registros respondió: {datos["error"]}')
    return datos.get('result', [])


def con_nombre(filas):
    """Cambia los identificadores por correos, para saber a quién escribirle."""
    ids = [f['usuario'] for f in filas if f.get('usuario')]
    if not ids:
        return {}
    lista = ', '.join(f"'{i}'" for i in ids if len(i) == 36 and i.count('-') == 4)
    if not lista:
        return {}
    ok, texto = consultar(
        f'SELECT id::text, email, created_at::date alta FROM public.users WHERE id IN ({lista})')
    if not ok:
        return {}
    return {f['id']: f for f in json.loads(texto)}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--horas', type=int, default=23)
    horas = ap.parse_args().horas

    filas = registros(horas)
    if not filas:
        print(f'Sin lecturas del catálogo en las últimas {horas} horas.')
        return

    quien = con_nombre(filas)
    sospechosas = [f for f in filas
                   if f['no_navegador'] > 0
                   or f['peticiones'] > TOPE_PETICIONES
                   or f['consultas'] > TOPE_CONSULTAS]

    print(f'Lecturas del catálogo en las últimas {min(horas, 23)} horas: '
          f'{sum(f["peticiones"] for f in filas)} peticiones de {len(filas)} cuentas.\n')

    if not sospechosas:
        print('✅ Ninguna cuenta se sale de lo normal.')
    else:
        print(f'⚠️  {len(sospechosas)} cuenta(s) que conviene mirar:\n')
        for f in sospechosas:
            u = quien.get(f['usuario'], {})
            correo = u.get('email') or f['usuario'][:12] or '(sin sesión)'
            motivos = []
            if f['no_navegador'] > 0:
                motivos.append(f'{f["no_navegador"]} peticiones desde un programa, no un navegador')
            if f['peticiones'] > TOPE_PETICIONES:
                motivos.append(f'{f["peticiones"]} peticiones')
            if f['consultas'] > TOPE_CONSULTAS:
                motivos.append(f'{f["consultas"]} combinaciones distintas de las 464 que existen')
            propia = CUENTAS_PROPIAS.get(correo)
            print(f'  {correo}' + (f'   ← {propia}' if propia else ''))
            print(f'      alta: {u.get("alta", "—")} · agente: {f["agente"]}')
            for m in motivos:
                print(f'      · {m}')
            print()

    print('--- todas las cuentas, de más a menos:')
    print(f'  {"cuenta":38} {"petic.":>7} {"consul.":>8} {"programa":>9}')
    for f in filas[:15]:
        u = quien.get(f['usuario'], {})
        correo = (u.get('email') or f['usuario'][:12] or '(sin sesión)')[:38]
        print(f'  {correo:38} {f["peticiones"]:7} {f["consultas"]:8} {f["no_navegador"]:9}')


if __name__ == '__main__':
    main()
