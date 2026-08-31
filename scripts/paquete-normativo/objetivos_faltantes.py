#!/usr/bin/env python3
"""Redacta los objetivos de aprendizaje de las carreras que no tenían.

POR QUÉ HACE FALTA: sin objetivo de aprendizaje la aplicación NO deja descargar
el PDC. Al cargar las 23 carreras que faltaban del documento oficial, un maestro
de Turismo y Hotelería podía armar su plan entero y toparse con un muro justo al
final. Esto lo cierra.

Es hermano de `objetivos_aprendizaje.py` y comparte con él el banco de VALORES
—qué pone en juego cada oficio— y MEDIOS —dónde se aprende de verdad—, para que
los 207 nuevos suenen igual que los 126 que ya existían. La diferencia es que
aquél REESCRIBE objetivos existentes y éste INSERTA los que faltan.

    python scripts/paquete-normativo/objetivos_faltantes.py BTH
    python scripts/paquete-normativo/objetivos_faltantes.py CEA
"""
import argparse
import json
import sys
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI.parent / 'contenidos-oficiales'))
from cargar import consultar  # noqa: E402
from objetivos_aprendizaje import NOTAS, q, redactar  # noqa: E402

MIGRACIONES = AQUI.parents[1] / 'supabase' / 'migrations'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('nivel', choices=['BTH', 'CEA'])
    nivel = ap.parse_args().nivel
    salida = MIGRACIONES / f'2026-08-30-{nivel.lower()}-objetivos-carreras-restantes.sql'

    ok, texto = consultar(f"""
        SELECT c.area, c.grado, c.trimestre,
               json_agg(c.titulo ORDER BY c.semana_sugerida, c.titulo) AS modulos
          FROM public.cat_contenidos c
         WHERE c.nivel = '{nivel}'
           AND NOT EXISTS (SELECT 1 FROM public.cat_objetivos_aprendizaje o
                            WHERE o.nivel = '{nivel}' AND o.area = c.area)
         GROUP BY c.area, c.grado, c.trimestre
         ORDER BY c.area, c.grado, c.trimestre""")
    if not ok:
        raise SystemExit(f'ERROR: {texto[:300]}')

    valores, sin_criterio = [], set()
    for f in json.loads(texto):
        try:
            frase = redactar(f['area'], f['grado'], f['trimestre'], f['modulos'])
        except KeyError:
            sin_criterio.add(f['area'])
            continue
        valores.append(f"  ({q(nivel)}, {q(f['area'])}, {q(f['grado'])}, "
                       f"{f['trimestre']}, {q(frase)}, {q(NOTAS)})")

    if sin_criterio:
        raise SystemExit(f'sin VALORES/MEDIOS definidos: {sorted(sin_criterio)}')

    cuerpo = ',\n'.join(valores)
    salida.write_text(f"""-- Objetivos de aprendizaje de las 23 carreras de BTH recién cargadas.
--
-- Sin objetivo de aprendizaje la aplicación NO deja descargar el PDC: un maestro
-- de Turismo y Hotelería podía armar su plan entero y toparse con un muro justo
-- al final.
--
-- NO son enunciados ministeriales, y `notas` lo dice. Son redacción pedagógica
-- con el mismo criterio que los 126 que ya existían: cada objetivo nombra los
-- módulos reales de su trimestre, varía el verbo según el trimestre (se empieza,
-- se profundiza, se cierra) y nombra el medio propio del oficio —el viñedo y la
-- bodega en Viticultura, el telar en Tejidos, el ensayo en conjunto en las de
-- música—, nunca «el taller» para todo.
--
-- Idempotente: reejecutarlo no duplica nada.
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, texto, notas)
SELECT v.*
FROM (VALUES
{cuerpo}
) AS v(nivel, area, grado, trimestre, texto, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_objetivos_aprendizaje o
   WHERE o.nivel = v.nivel AND o.area = v.area AND o.grado = v.grado
     AND o.trimestre = v.trimestre);
""", encoding='utf-8')

    print(f'{salida.name}: {len(valores)} objetivos')
    for v in valores[:2]:
        print('\n ', v.split("', '")[-1][:150])


if __name__ == '__main__':
    main()
