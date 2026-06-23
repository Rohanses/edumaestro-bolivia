-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dl — Secundaria · Cosmovisiones, Filosofía y Psicología · 3° · T2
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',2,1,
 'Desarrollamos el pensamiento crítico e intercultural mediante el estudio de los criterios del pensamiento humano, los orígenes de las filosofías de Oriente, el Abya Yala y Occidente, para comprender la pluralidad de las formas de pensar.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',2,1,
 'Analizamos los criterios para el estudio del pensamiento humano y los orígenes de las filosofías orientales, del Abya Yala y occidental, valorando la diversidad de las matrices del pensamiento.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',2,
 'Criterios para el estudio del pensamiento humano',
 'Criterios básicos para el estudio del pensamiento humano en la historia y las culturas: historia e historias, cultura y culturas, filosofía y filosofías. Historiografía de la filosofía. Líneas de tiempo paralelas: Occidente, Oriente y Abya Yala.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',2,
 'Orígenes de las filosofías orientales y del Abya Yala',
 'El interés de comprender el origen, sentido y fin de la realidad. Contexto y origen de las filosofías orientales y de las filosofías del Abya Yala. Diferencias entre cosmogonía, cosmología y teogonía. Cosmovisiones de los pueblos del norte del continente.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',2,
 'El origen de la filosofía occidental',
 'Contexto y origen de la filosofía occidental. Los naturalistas y la búsqueda del arché (principio de todas las cosas).',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','3°',2,
 'Problemas de la historia de la filosofía',
 'Problemas de la historia de la filosofía: factores extrafilosóficos (sociales, políticos, económicos y culturales) que influyen en el desarrollo del pensamiento.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "Historia, cultura y filosofías" ─────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=2 AND titulo='Criterios para el estudio del pensamiento humano';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes comparan cómo distintas culturas explican un mismo fenómeno (el origen del mundo) y descubren que hay muchas historias, culturas y filosofías. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos los CRITERIOS para el estudio del PENSAMIENTO HUMANO: historia e historias, cultura y culturas, filosofía y filosofías, la HISTORIOGRAFÍA y las LÍNEAS de TIEMPO paralelas (Occidente, Oriente, Abya Yala). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes construyen una línea de tiempo paralela del pensamiento (Occidente, Oriente, Abya Yala) y la presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Por qué hablamos de filosofías y no de una sola filosofía? Valoramos la pluralidad del pensamiento humano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la pluralidad del pensamiento humano y de las culturas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce los criterios para estudiar el pensamiento humano y las líneas de tiempo paralelas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Construye una línea de tiempo paralela del pensamiento (Occidente, Oriente, Abya Yala).','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Historia, cultura y filosofías','Los criterios para el estudio del pensamiento humano con una línea de tiempo paralela.','investigativa',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Filosofías de Oriente y del Abya Yala" ──────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=2 AND titulo='Orígenes de las filosofías orientales y del Abya Yala';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes exploran relatos de origen de Oriente y del Abya Yala y conversan sobre qué preguntas sobre la realidad intentan responder. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el CONTEXTO y ORIGEN de las FILOSOFÍAS ORIENTALES y del ABYA YALA, las diferencias entre COSMOGONÍA, COSMOLOGÍA y TEOGONÍA y las cosmovisiones de los pueblos del norte del continente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes comparan una filosofía oriental y una del Abya Yala (idea central, visión de la realidad) y la presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué aportan las filosofías no occidentales? Valoramos la sabiduría de Oriente y del Abya Yala. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las filosofías orientales y del Abya Yala como saberes propios de la humanidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el origen de las filosofías orientales y del Abya Yala y la diferencia entre cosmogonía, cosmología y teogonía.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Compara una filosofía oriental y una del Abya Yala según su visión de la realidad.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Filosofías de Oriente y del Abya Yala','El origen de las filosofías orientales y del Abya Yala con un comparativo.','cultural',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "El origen de la filosofía occidental" ───────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=2 AND titulo='El origen de la filosofía occidental';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes se preguntan "¿de qué está hecho todo?" y descubren que los primeros filósofos griegos buscaron un principio único (el arché). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos el CONTEXTO y ORIGEN de la FILOSOFÍA OCCIDENTAL y a los NATURALISTAS y su búsqueda del ARCHÉ (el principio de todas las cosas: agua, aire, fuego, lo indeterminado). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un cuadro de los naturalistas y su propuesta de arché, y lo exponen. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Por qué fue importante buscar un principio racional? Valoramos el paso del mito a la razón en Occidente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el surgimiento del pensamiento racional como aporte de la filosofía occidental.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce el origen de la filosofía occidental y la búsqueda del arché por los naturalistas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un cuadro de los naturalistas y su propuesta de arché.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El origen de la filosofía occidental','El origen de la filosofía occidental y los naturalistas con un cuadro del arché.','investigativa',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Problemas de la historia de la filosofía" ───────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='3°' AND trimestre=2 AND titulo='Problemas de la historia de la filosofía';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan cómo el contexto social, político o económico de una época influyó en las ideas de un pensador. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos los PROBLEMAS de la HISTORIA de la FILOSOFÍA: los FACTORES EXTRAFILOSÓFICOS (sociales, políticos, económicos, culturales) que influyen en el pensamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes analizan una idea filosófica y los factores extrafilosóficos que la rodearon, y lo presentan. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿El pensamiento es independiente de su época? Valoramos la mirada crítica sobre la historia de las ideas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume una mirada crítica sobre los factores que influyen en el pensamiento.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce los factores extrafilosóficos que influyen en la historia de la filosofía.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Analiza una idea filosófica y los factores extrafilosóficos que la rodearon.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Problemas de la historia de la filosofía','Los factores extrafilosóficos que influyen en el pensamiento con un análisis crítico.','investigativa',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='3°' AND c.trimestre=2;
