-- Biología-Geografía 6° · la ingeniería genética vuelve al PRIMER trimestre.
--
-- QUÉ PASABA: el índice del texto oficial pone «INGENIERÍA GENÉTICA» en el
-- primer trimestre, entre la genética de los seres vivos y la biotecnología. En
-- el catálogo estaba en el SEGUNDO. La maestra que arma su PDC del primer
-- trimestre siguiendo el texto no encontraba el tema donde lo esperaba.
--
-- Pasa a la semana 2, que es donde ya está el bloque de biotecnología («Los
-- colores de la biotecnología», «Características de la biotecnología»): el tema
-- es el mismo par.
--
-- No se reescribe el enunciado: sólo cambia dónde vive.
--
-- Idempotente: sólo toca la fila si aún está en el trimestre viejo.

UPDATE public.cat_contenidos AS c
   SET trimestre = v.trimestre_nuevo,
       semana_sugerida = v.semana_nueva
FROM (VALUES
  ('Secundaria', 'Biología-Geografía', '6°', 'La biotecnología y la ingeniería genética', 1, 2)
) AS v(nivel, area, grado, titulo, trimestre_nuevo, semana_nueva)
WHERE c.nivel = v.nivel AND c.area = v.area AND c.grado = v.grado
  AND c.titulo = v.titulo
  AND (c.trimestre IS DISTINCT FROM v.trimestre_nuevo
       OR c.semana_sugerida IS DISTINCT FROM v.semana_nueva);
