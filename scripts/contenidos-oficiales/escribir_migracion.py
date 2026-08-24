import json
from rutas import MIGRACIONES, intermedio

with intermedio('filas.json').open(encoding='utf-8') as origen:
  fs = json.load(origen)
q = lambda s: s.replace("'", "''")

CAB = """-- ════════════════════════════════════════════════════════════════════
-- Contenidos oficiales de Educación {larga} que faltaban en el catálogo
-- ════════════════════════════════════════════════════════════════════
-- Fuente: «Planes y Programas de Educación {larga}» (Ministerio de
-- Educación, 2023 — RM 1040/2022), tablas de contenidos de {grados}, extraídas
-- del PDF {como}.
--
-- POR QUÉ: el catálogo de {nivel} se redactó pidiendo «título breve y claro del
-- tema» (docs/CONTRATO-AMPLIACION-TEMAS.md), es decir paráfrasis del temario, no
-- el enunciado de la norma. A diferencia de Inicial la descripción sí arrastraba
-- el vocabulario oficial, así que el problema no era sólo de nombre: al comparar
-- área por área y grado por grado contra el documento aparecieron contenidos que
-- no estaban de ninguna forma{ejemplos}.
--
-- QUÉ HACE: agrega {n} contenidos con el enunciado oficial. NO toca ni borra los
-- temas que ya existen: los redactados aportan una entrada de aula trabajada y
-- los oficiales aportan la trazabilidad con la norma. Se complementan.
--
--   · titulo      → enunciado oficial (recortado a 110 caracteres en frontera
--                   natural cuando es más largo, para que la lista se lea)
--   · descripcion → enunciado oficial ÍNTEGRO, con sus subtemas
--   · notas       → la fuente, que es lo que permite distinguirlos y revertir
--   · semana_sugerida → reparto uniforme en las 4 semanas, respetando el orden
--                   del documento (que es el orden pedagógico oficial)
--
-- OJO: `fetchContenidos` ordena por semana_sugerida y título, y `ventanaDelPdc`
-- toma de ahí los 4 temas que el PDC propone por defecto. Al entrar estos
-- contenidos esa propuesta cambia para {nivel}: no es un efecto colateral, es
-- que la sugerencia pasa a incluir los contenidos de la norma.
--
-- Idempotente: re-ejecutar no duplica (compara nivel+área+grado+trimestre+título).
--
-- Para revertir:
--   DELETE FROM public.cat_contenidos
--    WHERE nivel = '{nivel}' AND notas = '{notas}';
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.titulo, v.descripcion, v.semana, v.periodos, v.notas
FROM (VALUES
{valores}
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana, periodos, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.trimestre = v.trimestre AND c.titulo = v.titulo
);
"""

META = {
  'Primaria': dict(
    larga='Primaria Comunitaria Vocacional', grados='1° a 6° año',
    como='respetando la columna de contenidos, que el texto plano mezcla con la de perfil de salida',
    ejemplos=' («Sistema Internacional de Medidas, no convencionales del contexto y NyPIOs»)',
    archivo='2026-08-18-contenidos-oficiales-primaria.sql'),
  'Secundaria': dict(
    larga='Secundaria Comunitaria Productiva', grados='1° a 6° año',
    como='respetando las tres columnas de trimestre, que el texto plano entremezcla línea a línea',
    ejemplos=' («Las leyes de Exvinculación», «Serigrafía», «Calor específico de los cuerpos»)',
    archivo='2026-08-18-contenidos-oficiales-secundaria.sql'),
}

# El editor SQL de Supabase se atraganta con un archivo de 700 KB, así que
# Secundaria va partida por pares de años; cada parte es idempotente por sí sola.
PARTES = {'Primaria': [('', ['1°','2°','3°','4°','5°','6°'])],
          'Secundaria': [('-1y2', ['1°','2°']), ('-3y4', ['3°','4°']), ('-5y6', ['5°','6°'])]}

for nivel, meta in META.items():
  for sufijo, grados in PARTES[nivel]:
    sub = [f for f in fs if f['nivel'] == nivel and f['grado'] in grados]
    vals = ',\n'.join(
        f"  ('{f['nivel']}', '{q(f['area'])}', '{f['grado']}', {f['trimestre']}::smallint, "
        f"'{q(f['titulo'])}', '{q(f['descripcion'])}', {f['semana']}::smallint, "
        f"{f['periodos']}::smallint, '{q(f['notas'])}')" for f in sub)
    datos = {k: v for k, v in meta.items() if k != 'archivo'}
    if sufijo: datos['grados'] = ' y '.join(grados) + ' año'
    txt = CAB.format(nivel=nivel, n=len(sub), notas=sub[0]['notas'], valores=vals, **datos)
    nombre = meta['archivo'].replace('.sql', sufijo + '.sql')
    ruta = MIGRACIONES / nombre
    ruta.write_text(txt, encoding='utf-8')
    print(nombre, len(sub), 'filas,', round(ruta.stat().st_size / 1024), 'KB')
