"""Escribe la migración de actividades propias por módulo de BTH.

Lee datos/*.tsv (una línea por módulo):
  área|grado|trimestre|título del módulo|Práctica|Teoría|Producción|Valoración|SER|SABER|HACER
Los momentos llevan «{tema}» donde va el tema de la semana (ver ponerTema en
src/lib/catalogoQueries.js). NO editar el SQL a mano: se regenera.
"""
import glob, os, sys

AQUI = os.path.dirname(os.path.abspath(__file__))
SALIDA = os.path.join(AQUI, '..', '..', 'supabase', 'migrations',
                      '2026-12-26-actividades-modulos-bth.sql')
NOTA = 'Ampliación 2026-12: actividades propias del módulo de BTH'
q = lambda s: "'" + s.replace("'", "''") + "'"

filas, vistos, errores = [], set(), []
for f in sorted(glob.glob(os.path.join(AQUI, 'datos', '*.tsv'))):
    for n, linea in enumerate(open(f, encoding='utf-8'), 1):
        linea = linea.rstrip('\n')
        if not linea.strip() or linea.startswith('#'):
            continue
        c = [x.strip() for x in linea.split('|')]
        donde = f'{os.path.basename(f)}:{n}'
        if os.path.basename(f).startswith('00-comunes'):
            # Módulo que se repite en muchas carreras: vale para todas las que lo tengan.
            if len(c) != 8:
                errores.append(f'{donde}: {len(c)} campos (comunes: 8)'); continue
            c = ['*', '*', '0'] + c
        if len(c) != 11:
            errores.append(f'{donde}: {len(c)} campos'); continue
        area, grado, trim, titulo, *resto = c
        clave = (area, grado, trim, titulo)
        if clave in vistos:
            errores.append(f'{donde}: módulo repetido'); continue
        vistos.add(clave)
        if not trim.isdigit() or (trim == '0' and area != '*'):
            errores.append(f'{donde}: trimestre «{trim}»')
        for i, x in enumerate(resto[:3]):
            if '{tema}' not in x:
                errores.append(f'{donde}: el momento {i + 1} no lleva {{tema}}')
        for x in resto:
            if len(x) < 15:
                errores.append(f'{donde}: campo corto «{x}»')
        filas.append(c)
if errores:
    print('\n'.join(errores)); sys.exit(1)

out = ['-- Actividades propias por MÓDULO de BTH (generado por scripts/bth-modulos/generar.py).',
       '-- Cada momento lleva «{tema}»: el PDC pone ahí el tema de la semana.',
       '-- Idempotente: sólo inserta en módulos que aún no tienen momentos propios.',
       f"-- Revertir: DELETE de cat_momentos_formativos y cat_criterios_evaluacion WHERE notas = '{NOTA}'.", '']
def valores(area_sql, pares, col):
    return ',\n      '.join(
        f"('BTH',{area_sql},c,{q(k)},{x},{q(NOTA)})" for k, x in pares)

# Los de cada carrera van primero: si un módulo común también tiene texto propio
# en una carrera, gana el propio (los bloques saltan módulos que ya tienen momentos).
for area, grado, trim, titulo, p, t, pr, v, ser, sab, hac in sorted(filas, key=lambda f: f[0] == '*'):
    mom = (('Práctica', p), ('Teoría', t), ('Producción', pr), ('Valoración', v))
    cri = (('SER', ser), ('SABER', sab), ('HACER', hac))
    if area == '*':
        # «{carrera}» se reemplaza por el área de cada fila que tenga el módulo.
        ins = lambda pares: valores('r.area', [(k, f"replace({q(x)},'{{carrera}}',r.area)") for k, x in pares], None)
        out.append(f"""DO $do$
DECLARE r record; c uuid;
BEGIN
  FOR r IN SELECT id, area FROM public.cat_contenidos
            WHERE nivel = 'BTH' AND titulo = {q(titulo)}
              AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos m WHERE m.contenido_id = cat_contenidos.id)
  LOOP
    c := r.id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      {ins(mom)};
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      {ins(cri)};
  END LOOP;
END $do$;
""")
        continue
    sub = lambda x: q(x.replace('{carrera}', area))
    out.append(f"""DO $do$
DECLARE c uuid;
BEGIN
  SELECT id INTO c FROM public.cat_contenidos
   WHERE nivel = 'BTH' AND area = {q(area)} AND grado = {q(grado)} AND trimestre = {trim}
     AND titulo = {q(titulo)} LIMIT 1;
  IF c IS NOT NULL AND NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = c) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, contenido_id, momento, texto, notas) VALUES
      {valores(q(area), [(k, sub(x)) for k, x in mom], None)};
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, contenido_id, dimension, texto, notas) VALUES
      {valores(q(area), [(k, sub(x)) for k, x in cri], None)};
  END IF;
END $do$;
""")
open(SALIDA, 'w', encoding='utf-8').write('\n'.join(out))
print(f'{len(filas)} módulos → {os.path.relpath(SALIDA)}')
