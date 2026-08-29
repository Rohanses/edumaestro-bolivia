#!/usr/bin/env python3
"""Valida y carga las secuencias didácticas redactadas para BTH.

POR QUÉ ESTE SCRIPT: una secuencia no es una fila suelta. Enlaza por UUID cuatro
momentos que viven en otra tabla, más sus criterios y recursos. Pedirle ese SQL a
quien redacta el contenido es frágil —un enlace mal puesto ensucia el catálogo de
producción—, así que quien redacta entrega JSON PLANO y este script se encarga de
los enlaces, del escapado y de la idempotencia.

    python scripts/secuencias-bth/cargar_secuencias.py respuestas/*.json            # sólo valida
    python scripts/secuencias-bth/cargar_secuencias.py respuestas/*.json --aplicar  # carga

Sin `--aplicar` no toca nada: valida, informa y sale. Necesita SUPABASE_ACCESS_TOKEN.
"""
import argparse
import json
import re
import sys
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402

NIVEL = 'BTH'
MOMENTOS = ['Práctica', 'Teoría', 'Valoración', 'Producción']
DIMENSIONES = ['SER', 'SABER', 'HACER']

ENFOQUES = {'ludica', 'investigativa', 'cultural', 'productiva', 'creativa', 'integrada'}
MATERIALES = {'basicos', 'naturales', 'tecnologicos', 'mixto'}
COSTOS = {'bs_0_10', 'bs_10_30', 'bs_30_mas'}
TIPOS_RECURSO = {'texto', 'video', 'material', 'juego', 'digital', 'recurso_natural'}

# Un documento oficial no lleva emojis ni markdown: si aparecen, es que el texto
# viene del chat y no se revisó.
BASURA = re.compile(r'[\U0001F300-\U0001FAFF☀-➿]|\*\*|^\s*[-*#]\s', re.M)


def sql_txt(valor):
    """Literal SQL seguro. Las comillas simples son lo que rompe estas cargas."""
    return "'" + str(valor or '').replace("'", "''") + "'"


def validar(sec, modulos, vistos):
    """Devuelve la lista de problemas de UNA secuencia. Vacía = está bien."""
    males = []
    mid = sec.get('modulo_id')
    modulo = modulos.get(mid)

    if not modulo:
        return [f'`modulo_id` desconocido: {mid!r} (¿lo copió tal cual de modulos.json?)']
    if mid in vistos:
        males.append('módulo repetido: ya venía otra secuencia para este id')
    vistos.add(mid)

    # El título viaja sólo para cazar cruces: si no coincide, la IA mezcló filas.
    if sec.get('modulo') and sec['modulo'].strip() != modulo['modulo'].strip():
        males.append(f'el título no coincide con el id (llegó {sec["modulo"]!r}, '
                     f'es {modulo["modulo"]!r}): revisa que no se hayan cruzado')

    titulo = (sec.get('titulo') or '').strip()
    if not 8 <= len(titulo) <= 120:
        males.append(f'`titulo` fuera de rango (8-120): {len(titulo)} caracteres')

    desc = (sec.get('descripcion_corta') or '').strip()
    if not 60 <= len(desc) <= 400:
        males.append(f'`descripcion_corta` fuera de rango (60-400): {len(desc)}')

    for campo, permitidos in (('enfoque', ENFOQUES), ('materiales_nivel', MATERIALES),
                              ('costo_aprox', COSTOS)):
        if sec.get(campo) not in permitidos:
            males.append(f'`{campo}` inválido: {sec.get(campo)!r}')

    periodos = sec.get('duracion_periodos')
    if not isinstance(periodos, int) or not 1 <= periodos <= 40:
        males.append(f'`duracion_periodos` debe ser un entero de 1 a 40: {periodos!r}')

    momentos = sec.get('momentos') or {}
    for m in MOMENTOS:
        texto = (momentos.get(m) or '').strip()
        if len(texto) < 80:
            males.append(f'momento «{m}»: falta o es demasiado corto ({len(texto)} caracteres)')
        elif BASURA.search(texto):
            males.append(f'momento «{m}»: trae emojis o markdown')
    if sobran := set(momentos) - set(MOMENTOS):
        males.append(f'momentos que no existen: {sorted(sobran)}')

    criterios = sec.get('criterios') or {}
    if 'DECIDIR' in criterios:
        males.append('DECIDIR no lleva criterio en este documento: quítalo')
    for dim, minimo in (('SER', 2), ('SABER', 3), ('HACER', 3)):
        lista = criterios.get(dim) or []
        if len(lista) < minimo:
            males.append(f'criterios {dim}: se esperaban {minimo}, llegaron {len(lista)}')
        for c in lista:
            if len((c or '').strip()) < 20:
                males.append(f'criterio {dim} demasiado corto: {c!r}')

    for r in sec.get('recursos') or []:
        if r.get('tipo') not in TIPOS_RECURSO:
            males.append(f'recurso con tipo inválido: {r.get("tipo")!r}')
        if not (r.get('titulo') or '').strip():
            males.append('recurso sin título')

    return males


def sql_de(sec, modulo):
    """El SQL de una secuencia: criterios y recursos primero, momentos después, y
    la secuencia enlazándolo todo. Un solo statement, así que o entra entero o no
    entra nada."""
    area = sql_txt(modulo['carrera'])
    mid = sql_txt(sec['modulo_id'])
    partes = []

    crits = [(d, c) for d in DIMENSIONES for c in (sec['criterios'].get(d) or [])]
    partes.append(f"""crit AS (
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, contenido_id)
  VALUES {', '.join(f"('{NIVEL}', {area}, '{d}', {sql_txt(c)}, {mid})" for d, c in crits)}
  RETURNING id)""")

    recursos = sec.get('recursos') or []
    if recursos:
        partes.append(f"""rec AS (
  INSERT INTO public.cat_recursos_didacticos (nivel, area, tipo, titulo)
  VALUES {', '.join(f"('{NIVEL}', {area}, '{r['tipo']}', {sql_txt(r['titulo'])})" for r in recursos)}
  RETURNING id)""")

    alias = {'Práctica': 'mp', 'Teoría': 'mt', 'Valoración': 'mv', 'Producción': 'mpr'}
    for m, al in alias.items():
        partes.append(f"""{al} AS (
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, contenido_id, texto)
  VALUES ('{NIVEL}', {area}, '{m}', {mid}, {sql_txt(sec['momentos'][m])})
  RETURNING id)""")

    arr_rec = 'ARRAY(SELECT id FROM rec)' if recursos else "'{}'::uuid[]"
    return f"""WITH {', '.join(partes)}
INSERT INTO public.cat_secuencias_didacticas
  (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel,
   costo_aprox, requiere_salir_aula, fuera_aula_descripcion,
   practica_id, teoria_id, valoracion_id, produccion_id,
   criterios_sugeridos, recursos_sugeridos, origen, estado_revision, notas)
SELECT {mid}, {sql_txt(sec['titulo'])}, {sql_txt(sec['descripcion_corta'])},
       '{sec['enfoque']}', {sec['duracion_periodos']}, '{sec['materiales_nivel']}',
       '{sec['costo_aprox']}', {str(bool(sec.get('requiere_salir_aula'))).lower()},
       {sql_txt(sec.get('fuera_aula_descripcion'))},
       (SELECT id FROM mp), (SELECT id FROM mt), (SELECT id FROM mv), (SELECT id FROM mpr),
       ARRAY(SELECT id FROM crit), {arr_rec},
       'oficial', 'aprobada', 'Secuencia redactada para BTH (paquete scripts/secuencias-bth)';"""


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('archivos', nargs='+', help='JSON con las secuencias redactadas')
    ap.add_argument('--aplicar', action='store_true', help='cargar de verdad (si no, sólo valida)')
    args = ap.parse_args()

    modulos = {m['id']: m for m in json.loads((AQUI / 'modulos.json').read_text(encoding='utf-8'))}

    # Los módulos que YA tienen secuencia se saltan: volver a correr el script no
    # duplica nada.
    ok, texto = consultar(f"""
        SELECT c.id FROM public.cat_contenidos c
        JOIN public.cat_secuencias_didacticas s ON s.contenido_id = c.id
        WHERE c.nivel = '{NIVEL}' GROUP BY c.id""")
    if not ok:
        print(f'ERROR consultando lo ya cargado: {texto}')
        sys.exit(1)
    ya_estan = {f['id'] for f in json.loads(texto)}

    secuencias, problemas, vistos = [], [], set()
    for ruta in args.archivos:
        try:
            datos = json.loads(Path(ruta).read_text(encoding='utf-8'))
        except json.JSONDecodeError as e:
            problemas.append(f'{ruta}: no es JSON válido ({e})')
            continue
        if not isinstance(datos, list):
            problemas.append(f'{ruta}: se esperaba una lista de secuencias')
            continue
        for i, sec in enumerate(datos, 1):
            # `for/else` aquí sería un error clásico: el `else` corre igual que no
            # haya `break`, así que aceptaría secuencias con problemas.
            males = validar(sec, modulos, vistos)
            if males:
                problemas.extend(f'{Path(ruta).name} #{i}: {m}' for m in males)
            else:
                secuencias.append(sec)

    listas = [s for s in secuencias if s['modulo_id'] in modulos and s['modulo_id'] not in ya_estan]
    saltadas = [s for s in secuencias if s['modulo_id'] in ya_estan]

    print(f'Revisadas   : {len(secuencias)} secuencias de {len(args.archivos)} archivo(s)')
    print(f'Ya cargadas : {len(saltadas)} (se saltan)')
    print(f'Por cargar  : {len(listas)}')
    print(f'Sin secuencia todavía: {len(modulos) - len(ya_estan) - len(listas)} módulos')

    if problemas:
        print(f'\n❌ {len(problemas)} problema(s). NO se carga nada hasta que se corrijan:\n')
        for p in problemas[:40]:
            print(f'   · {p}')
        if len(problemas) > 40:
            print(f'   … y {len(problemas) - 40} más')
        sys.exit(1)

    print('\n✅ Todo válido.')
    if not args.aplicar:
        print('   (prueba: no se cargó nada. Añade --aplicar para hacerlo)')
        return

    for n, sec in enumerate(listas, 1):
        ok, texto = consultar(sql_de(sec, modulos[sec['modulo_id']]))
        if not ok:
            print(f'   ❌ {n}/{len(listas)} «{sec["titulo"]}»: {texto[:300]}')
            sys.exit(1)
        print(f'   ✓ {n}/{len(listas)} {sec["titulo"]}')
    print(f'\nCargadas {len(listas)} secuencias.')


if __name__ == '__main__':
    main()
