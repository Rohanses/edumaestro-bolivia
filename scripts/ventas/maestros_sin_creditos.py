#!/usr/bin/env python3
"""La lista de maestros que se quedaron sin créditos, para recuperarlos.

POR QUÉ EXISTE. De los 63 maestros que agotaron su saldo, UNO solo llegó a
subir un comprobante. No es que el flujo de pago sea lento —las aprobaciones
tardaron minutos— sino que los otros 62 se toparon con el muro, se fueron y
nadie les dijo nada nunca. Es la lista más caliente que tiene el producto:
gente que ya lo usó, que sabe para qué sirve, y que se quedó a medias.

Saca un CSV con quién es cada uno, cuánto lo usó y desde cuándo está parado,
ordenado por cuánto lo usó: quien hizo seis PDC y se quedó seco es mejor
candidato que quien hizo uno y no volvió.

    python scripts/ventas/maestros_sin_creditos.py

OJO: son datos personales de los propios usuarios de la plataforma. El archivo
sale a `salida/` (ignorado por git) y no debe subirse a ningún sitio ni pasar
por servicios de terceros.
"""
import csv
import json
import re
import sys
from pathlib import Path
from urllib.parse import quote

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parents[1] / 'scripts' / 'contenidos-oficiales'))
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402

DESTINO = AQUI / 'salida'

# El mensaje. Corto, sin promociones y con la pregunta abierta al final: el
# objetivo de escribir no es cerrar la venta, es enterarse de por qué pararon.
MENSAJE = (
    'Hola {nombre}, le escribo de PDCFast. Vi que ya armó {pdcs} en la '
    'plataforma y que se le terminaron los créditos. Con Bs. 25 tiene 20 '
    'créditos —le alcanzan para todo el trimestre— y ahora entran al toque, '
    'apenas sube el comprobante. Si le sirve le paso el QR. Y si algo no le '
    'funcionó, cuénteme nomás, que para eso estamos.'
)

CONSULTA = """
SELECT u.nombre_completo, u.email, u.telefono, u.distrito, u.unidad_educativa,
       count(p.id) AS pdcs,
       max(p.created_at)::date AS ultimo_pdc,
       (now()::date - max(p.created_at)::date) AS dias_parado,
       u.created_at::date AS se_registro
  FROM public.users u
  LEFT JOIN public.pdcs p ON p.user_id = u.id
 WHERE u.creditos = 0
   AND coalesce(u.rol, '') <> 'admin'
 GROUP BY u.id, u.nombre_completo, u.email, u.telefono, u.distrito,
          u.unidad_educativa, u.created_at
HAVING count(p.id) > 0
 ORDER BY count(p.id) DESC, max(p.created_at) DESC
"""


def main():
    ok, texto = consultar(CONSULTA)
    if not ok:
        raise SystemExit(f'ERROR: {texto[:300]}')
    filas = json.loads(texto)

    # Un enlace por maestro: abrir y enviar. Sólo sale para quien tenga
    # teléfono; hoy no lo tiene nadie, porque el campo se acaba de crear.
    for f in filas:
        nombre = (f['nombre_completo'] or '').split(' ')[0] or 'maestro'
        pdcs = '1 plan' if f['pdcs'] == 1 else f'{f["pdcs"]} planes'
        f['mensaje'] = MENSAJE.format(nombre=nombre, pdcs=pdcs)
        tel = re.sub(r'\D', '', f.get('telefono') or '')
        if tel and not tel.startswith('591'):
            tel = '591' + tel[-8:]
        f['whatsapp'] = (
            f'https://wa.me/{tel}?text=' + quote(f['mensaje']) if tel else ''
        )

    DESTINO.mkdir(exist_ok=True)
    destino = DESTINO / 'maestros-sin-creditos.csv'
    with open(destino, 'w', encoding='utf-8-sig', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(filas[0].keys()), delimiter=';')
        w.writeheader()
        w.writerows(filas)

    print(f'{destino}: {len(filas)} maestros')
    print(f'  ya hicieron {sum(f["pdcs"] for f in filas)} PDC entre todos')
    print('\n  los diez que más lo usaron:')
    for f in filas[:10]:
        nombre = (f['nombre_completo'] or f['email'] or '')[:26]
        print(f"    {nombre:26} {f['pdcs']:2} PDC · parado {f['dias_parado']} dias")


if __name__ == '__main__':
    main()
