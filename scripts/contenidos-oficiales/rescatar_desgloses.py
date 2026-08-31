#!/usr/bin/env python3
"""Recupera el desglose de los módulos que el emparejamiento por título dejó fuera.

Las migraciones de desglose de BTH y CEA sólo tocan módulos cuyo título coincide
LETRA POR LETRA con el oficial, a propósito: decidir a ciegas sobre un catálogo
normativo es lo que no se debe hacer. Quedaron 330 módulos sin desarrollo. Al
mirarlos uno por uno resultan tres grupos, y sólo dos se pueden resolver:

1. DIFERENCIAS DE PUNTUACIÓN. «ESTADÍSTICA APLICADA: ESTADÍGRAFOS…» contra
   «ESTADÍSTICA APLICADA ESTADÍGRAFOS…». Mismas palabras en el mismo orden; lo
   único que cambia son los dos puntos. Son 5.

2. TÍTULOS QUE EL EXTRACTOR FUSIONÓ. En Sistemas Informáticos y Carpintería el
   documento pone el nombre del módulo y, debajo y también en mayúsculas, el del
   primer contenido: «HARDWARE DE COMPUTADORAS / NOCIONES DE ELECTRÓNICA
   BÁSICA». La gramática de viñeta une dos líneas de título seguidas —que es lo
   correcto para un título de dos renglones— y ahí las pega. El catálogo, que
   viene de otra lectura del mismo PDF, sí los tiene separados, y el desglose
   que sigue pertenece al SEGUNDO. Son 10, y el desglose va a ése.

   Cuando dos módulos distintos casan con la cola del mismo título fusionado
   —«BASE DE DATOS» y «FUNDAMENTOS DE BASE DE DATOS»— gana el más largo, que es
   el que nombra de verdad el contenido.

3. LOS QUE EL DOCUMENTO NO DESARROLLA. 315, y no se tocan. La mayoría (259) son
   las cuatro áreas humanísticas de CEA, que salen de otro documento. El resto
   son los módulos emergentes y de graduación —que la norma deja sin contenido
   precargado a propósito— y una veintena de BTH que el catálogo trae y el PDF
   oficial no desarrolla: ésos hay que mirarlos con la fuente delante, no
   rellenarlos por parecido.

    python scripts/contenidos-oficiales/rescatar_desgloses.py
"""
import csv
import json
import re
import sys
import unicodedata
from pathlib import Path

AQUI = Path(__file__).resolve().parent
sys.path.insert(0, str(AQUI))
from cargar import consultar  # noqa: E402

SALIDA = AQUI.parents[1] / 'supabase' / 'migrations' / '2026-08-30-desglose-rescatado.sql'


def sin_tildes(t):
    return ''.join(c for c in unicodedata.normalize('NFKD', t or '')
                   if not unicodedata.combining(c)).upper()


def norm(t):
    """Sólo letras, números y espacios: es lo que permite ver que «ESTADÍSTICA
    APLICADA: ESTADÍGRAFOS» y «ESTADÍSTICA APLICADA ESTADÍGRAFOS» son el mismo."""
    return re.sub(r'\s+', ' ', re.sub(r'[^A-ZÑ0-9 ]', ' ', sin_tildes(t))).strip()


def q(v):
    return "'" + str(v).replace("'", "''") + "'"


def main():
    ok, texto = consultar("""
        SELECT nivel, area, grado, titulo FROM public.cat_contenidos
         WHERE nivel IN ('BTH','CEA') AND coalesce(descripcion,'') = ''
         ORDER BY nivel, area, grado""")
    if not ok:
        raise SystemExit(f'ERROR: {texto[:300]}')
    huerfanos = json.loads(texto)

    oficial = []
    for nivel, carpeta in (('BTH', 'salida-bth'), ('CEA', 'salida-cea')):
        ruta = AQUI / carpeta / f'contenidos-{nivel.lower()}-extraido.csv'
        with open(ruta, encoding='utf-8-sig', newline='') as f:
            for r in csv.DictReader(f, delimiter=';'):
                if r['descripcion']:
                    oficial.append((nivel, sin_tildes(r['area']), r['grado'],
                                    norm(r['titulo']), r['descripcion']))

    rescatados, colas, sin_par = [], {}, 0
    for h in huerfanos:
        clave = (h['nivel'], sin_tildes(h['area']), h['grado'])
        titulo = norm(h['titulo'])
        candidatos = [o for o in oficial if (o[0], o[1], o[2]) == clave]

        igual = next((o for o in candidatos if o[3] == titulo), None)
        if igual:
            rescatados.append((h, igual[4]))
            continue
        # Cola de un título fusionado; se resuelve después, quedándose con el
        # módulo más largo cuando varios compiten por la misma.
        cola = next((o for o in candidatos if o[3].endswith(' ' + titulo)), None)
        if cola:
            anterior = colas.get((clave, cola[3]))
            if anterior is None or len(titulo) > len(norm(anterior[0]['titulo'])):
                colas[(clave, cola[3])] = (h, cola[4])
            continue
        sin_par += 1

    rescatados += list(colas.values())
    cuerpo = ',\n'.join(
        f"  ({q(h['nivel'])}, {q(h['area'])}, {q(h['grado'])}, {q(h['titulo'])}, {q(d)})"
        for h, d in rescatados)

    SALIDA.write_text(f"""-- Desglose de los módulos que el emparejamiento por título dejó fuera.
--
-- Las migraciones de desglose sólo tocan títulos idénticos al oficial, a
-- propósito. De los 330 módulos que quedaron sin desarrollo, éstos son los que
-- sí se pueden resolver mirándolos uno por uno:
--
--   · Diferencias de puntuación: «ESTADÍSTICA APLICADA: ESTADÍGRAFOS…» contra
--     «ESTADÍSTICA APLICADA ESTADÍGRAFOS…».
--   · Títulos que el extractor fusionó: en Sistemas Informáticos y Carpintería
--     el documento pone el nombre del módulo y debajo, también en mayúsculas, el
--     del primer contenido. La gramática une dos líneas de título seguidas —lo
--     correcto para un título de dos renglones— y ahí las pega. El catálogo los
--     tiene separados y el desglose pertenece al segundo.
--
-- Los 315 restantes NO se tocan: 259 son las áreas humanísticas de CEA, que
-- salen de otro documento; el resto son los módulos emergentes y de graduación
-- —que la norma deja sin contenido a propósito— y una veintena de BTH que el
-- catálogo trae y el documento oficial no desarrolla.
--
-- Sigue sin tocar nada que ya tenga descripción.
UPDATE public.cat_contenidos AS c
   SET descripcion = v.descripcion
FROM (VALUES
{cuerpo}
) AS v(nivel, area, grado, titulo, descripcion)
WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
  AND c.titulo = v.titulo
  AND coalesce(c.descripcion, '') = '';
""", encoding='utf-8')

    print(f'{SALIDA.name}: {len(rescatados)} modulos rescatados')
    print(f'  sin pareja en el documento (no se tocan): {sin_par}')


if __name__ == '__main__':
    main()
