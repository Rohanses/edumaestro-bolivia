-- Biología-Geografía 6° · el contenido que faltaba: ORIGEN DEL PLANETA TIERRA.
--
-- POR QUÉ: al cotejar el índice del texto oficial de 6° contra el catálogo,
-- 14 de los 15 temas estaban. El único ausente era el origen del PLANETA. Es
-- fácil darlo por cubierto porque el trimestre ya trae el origen de la VIDA
-- —abiogénesis, panspermia, coacervados de Oparin, generación espontánea,
-- teoría creacionista— y «Edad de la Tierra». Son cosas distintas: ninguna
-- explica la formación del planeta.
--
-- Va al PRIMER trimestre, semana 3, que es donde ya viven «Edad de la tierra» y
-- «Eras geológicas de la Tierra»: el tema encadena con ellas.
--
-- `notas` NO dice «Planes y Programas Secundaria 2023» a propósito. Esa marca la
-- llevan las filas extraídas del PDF oficial con el pipeline; ésta se redactó a
-- partir del índice del texto, así que se rotula como ampliación —es lo que
-- permite distinguirla y revertirla—.
--
-- Idempotente: WHERE NOT EXISTS.

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
SELECT v.nivel, v.area, v.grado, v.trimestre, v.titulo, v.descripcion,
       v.semana_sugerida, v.periodos_sugeridos, v.eje_articulador, v.notas
FROM (VALUES
  ('Secundaria', 'Biología-Geografía', '6°', 1,
   'Origen del planeta Tierra',
   'Formación del planeta Tierra a partir de la nebulosa solar: acreción de materia y diferenciación en capas. Estructura interna de la Tierra —núcleo, manto y corteza— y su relación con la escala del tiempo geológico.',
   3, 6, 'Educación científica y tecnológica',
   'Ampliación 2026-08-25: falta detectada al cotejar el índice del texto oficial de 6°.')
) AS v(nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
WHERE NOT EXISTS (
  SELECT 1 FROM public.cat_contenidos c
   WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
     AND c.titulo = v.titulo
);
