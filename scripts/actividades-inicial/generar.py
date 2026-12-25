"""Genera la migración de actividades propias para los contenidos de Inicial.

Uso:  python3 scripts/actividades-inicial/generar.py

Lee `temas.json` (los 585 contenidos de Inicial, con su id local I0001…) y las
filas de `datos/*.tsv` (id, Práctica, Teoría, Producción, Valoración, SER,
SABER, HACER) y escribe un bloque DO por contenido. Ver LEEME.md.
"""
import json
import pathlib
import sys

AQUI = pathlib.Path(__file__).resolve().parent
RAIZ = AQUI.parents[1]
SALIDA = RAIZ / 'supabase/migrations/2026-12-25-actividades-contenidos-inicial.sql'
NOTA = 'Ampliación 2026-12: actividades propias del contenido de Inicial'
MOMENTOS = ['Práctica', 'Teoría', 'Producción', 'Valoración']
CRITERIOS = [('SER', 'actitudinal'), ('SABER', 'conceptual'), ('HACER', 'procedimental')]


def q(s):
    return "'" + s.replace("'", "''") + "'"


def main():
    temas = {t['id']: t for t in json.loads((AQUI / 'temas.json').read_text(encoding='utf8'))}
    filas, errores = {}, []
    for tsv in sorted((AQUI / 'datos').glob('*.tsv')):
        for n, linea in enumerate(tsv.read_text(encoding='utf8').splitlines(), 1):
            if not linea.strip():
                continue
            campos = linea.split('\t')
            donde = f'{tsv.name}:{n}'
            if len(campos) != 8:
                errores.append(f'{donde}: {len(campos)} campos, se esperaban 8')
                continue
            tid = campos[0]
            if tid not in temas:
                errores.append(f'{donde}: id desconocido {tid}')
            elif tid in filas:
                errores.append(f'{donde}: {tid} repetido')
            for c in campos[1:]:
                if len(c.strip()) < 15:
                    errores.append(f'{donde}: campo demasiado corto «{c}»')
            filas[tid] = [c.strip() for c in campos[1:]]
    faltan = sorted(set(temas) - set(filas))
    if faltan:
        errores.append(f'faltan {len(faltan)} contenidos: {", ".join(faltan[:10])}…')
    if errores:
        print('\n'.join(errores), file=sys.stderr)
        sys.exit(1)

    partes = [CABECERA.format(n=len(filas), nota=NOTA)]
    for tid in sorted(filas):
        t, f = temas[tid], filas[tid]
        mom = ',\n      '.join(
            f"('Inicial', {q(t['area'])}, {q(m)}, {q(f[i])}, v_id, {q(NOTA)})"
            for i, m in enumerate(MOMENTOS)
        )
        cri = ',\n      '.join(
            f"('Inicial', {q(t['area'])}, {q(d)}, {q(f[4 + i])}, {q(tipo)}, v_id, {q(NOTA)})"
            for i, (d, tipo) in enumerate(CRITERIOS)
        )
        partes.append(f"""-- {tid} · {t['area']} {t['grado']} T{t['trimestre']} · {t['titulo'][:80]}
DO $do$
DECLARE v_id uuid;
BEGIN
  SELECT id INTO v_id FROM public.cat_contenidos
   WHERE nivel = 'Inicial' AND area = {q(t['area'])} AND grado = {q(t['grado'])}
     AND trimestre = {t['trimestre']} AND titulo = {q(t['titulo'])}
   ORDER BY created_at LIMIT 1;
  IF v_id IS NULL THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_momentos_formativos WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, contenido_id, notas) VALUES
      {mom};
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_criterios_evaluacion WHERE contenido_id = v_id) THEN
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido, contenido_id, notas) VALUES
      {cri};
  END IF;
END $do$;
""")
    SALIDA.write_text('\n'.join(partes), encoding='utf8')
    print(f'{len(filas)} contenidos → {SALIDA.relative_to(RAIZ)}')


CABECERA = """-- ════════════════════════════════════════════════════════════════════
-- Actividades propias para los {n} contenidos de Educación Inicial
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: Inicial no tiene secuencias didácticas. Sus semanas se armaban con
-- momentos «genéricos» del campo elegidos por parecido con el título, y con
-- los PRIMEROS 2·3·3 criterios del campo, que no tienen grado y nombran cada
-- uno un tema concreto. Así, el PDC de «Los animales de mi comunidad» salía
-- con el criterio de «Mi nombre y mi familia».
--
-- QUÉ HACE: a cada contenido de Inicial (los 291 enunciados oficiales de
-- RM 1040/2022 y las páginas de los Textos de Aprendizaje 2025) le agrega
-- 4 momentos (Práctica, Teoría, Producción, Valoración) y 3 criterios
-- (SER actitudinal, SABER conceptual, HACER procedimental) atados por
-- `contenido_id`. La app ya prefiere los momentos propios del contenido; los
-- criterios propios los usa desde el mismo PR que trae esta migración.
--
-- ORDEN: primero el frontend, después esta migración. Con la app anterior los
-- criterios atados a un contenido entrarían al reparto «primeros 2·3·3» del
-- campo.
--
-- Idempotente: un contenido que ya tiene momentos (o criterios) propios se
-- salta, y uno que no existe en la base también. Volver a correrla no duplica.
--
-- Generado por scripts/actividades-inicial/generar.py — no editar a mano.
--
-- Para revertir:
--   DELETE FROM public.cat_momentos_formativos  WHERE nivel = 'Inicial' AND notas = '{nota}';
--   DELETE FROM public.cat_criterios_evaluacion WHERE nivel = 'Inicial' AND notas = '{nota}';
-- ════════════════════════════════════════════════════════════════════
"""

if __name__ == '__main__':
    main()
