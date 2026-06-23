-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ea — Secundaria · Lengua Extranjera (Inglés) · 2° · T2
-- MONO-ÁREA. FUENTE OFICIAL: Planes y Programas Educación Secundaria
--   Comunitaria Productiva 2023 (R.M. 1040/2022), Min. de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Lengua Extranjera','2°',2,1,
 'Desarrollamos la comunicación sobre la responsabilidad en la convivencia con nuestro entorno en lengua extranjera mediante el vocabulario sobre el clima de Bolivia, la comida boliviana, los gustos y preferencias, y las actividades de tiempo libre, utilizando adjetivos comparativos, sustantivos contables e incontables, y adverbios de frecuencia.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Lengua Extranjera','2°',2,1,
 'Usamos los adjetivos comparativos, los sustantivos contables e incontables, los adverbios de frecuencia y el phrasal verb para hablar del clima de Bolivia, la comida sana, nuestros gustos y nuestro tiempo libre en inglés.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Lengua Extranjera','2°',2,
 'El clima de Bolivia con adjetivos comparativos (The Weather in Bolivia)',
 'The weather in Bolivia: months of the year, seasons and weather conditions, comparative adjectives (grammar rules), phrasal verbs (clear up, cloud over, warm up, cool down, pelt down).',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','2°',2,
 'Comida boliviana: saludable y no saludable (Food)',
 'Bolivian food: healthy food - junk food, countable and uncountable nouns, there is – there are, use of some and any (singular and plural nouns), making a recipe.',
 2, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Lengua Extranjera','2°',2,
 'Gustos y preferencias (Likes and Dislikes)',
 'Likes and dislikes: Do you like? Would you like? Interrogative and affirmative structures. Expressions of preference and opinion in English.',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','2°',2,
 'Actividades de tiempo libre con adverbios de frecuencia (Free Time Activities)',
 'Activities in my free time: adverbs of frequency (always, sometimes, never), routines and hobbies, oral expression about preferences and habits.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "The Weather in Bolivia" ──────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=2 AND titulo='El clima de Bolivia con adjetivos comparativos (The Weather in Bolivia)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes describen el clima en diferentes regiones de Bolivia usando adjetivos comparativos (warmer, cooler, sunnier). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos los MONTHS of the YEAR, las SEASONS, las WEATHER CONDITIONS, los COMPARATIVE ADJECTIVES (grammar rules) y los PHRASAL VERBS (clear up, cloud over, warm up, cool down, pelt down). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En parejas, los estudiantes crean un texto o diálogo sobre el clima en su región comparándolo con otras regiones de Bolivia. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Puedo describir y comparar el clima usando adjetivos correctamente? Valoramos la riqueza climática de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora la diversidad climática de Bolivia y la expresa conscientemente en inglés.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce los meses, las estaciones, los adjetivos comparativos y los phrasal verbs sobre el clima.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Crea un texto o diálogo comparando el clima de regiones bolivianas en inglés.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'The weather in Bolivia','Descripciones del clima usando adjetivos comparativos y phrasal verbs sobre Bolivia.','cultural',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Food — Bolivian & Health" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=2 AND titulo='Comida boliviana: saludable y no saludable (Food)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes identifican comidas bolivianas saludables y no saludables, y mencionan cantidades usando sustantivos contables e incontables. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos BOLIVIAN FOOD (healthy - junk), COUNTABLE and UNCOUNTABLE NOUNS, las estructuras THERE IS – THERE ARE, el uso de SOME and ANY en singular y plural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En grupos, los estudiantes escriben una receta de un plato boliviano típico en inglés, usando ingredientes y cantidades con sustantivos contables e incontables. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Puedo usar sustantivos contables e incontables al hablar de comida? Valoramos la gastronomía boliviana y la alimentación sana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora la gastronomía boliviana y demuestra responsabilidad ante la alimentación sana.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce los sustantivos contables e incontables y distingue entre comida saludable y no saludable en inglés.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe una receta boliviana en inglés usando correctamente sustantivos contables e incontables.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Food - Bolivian & Health','Comida boliviana, sustantivos contables e incontables, y recetas saludables en inglés.','integrada',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Likes and Dislikes" ───────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=2 AND titulo='Gustos y preferencias (Likes and Dislikes)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes hacen y responden preguntas sobre sus gustos usando "Do you like?" y "Would you like?" en distintos contextos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos las ESTRUCTURAS INTERROGATIVAS (Do you like? Would you like?), las FORMAS AFIRMATIVAS y NEGATIVAS, y las EXPRESIONES de PREFERENCIA y OPINIÓN en inglés. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En parejas o pequeños grupos, los estudiantes realizan entrevistas expresando gustos y preferencias personales en inglés. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Expresé correctamente mis gustos y preferencias? Valoramos el respeto a los gustos diversos de los demás. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Demuestra respeto hacia los gustos y preferencias de otros en la comunicación.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce y usa las estructuras "Do you like?" y "Would you like?" y expresiones de preferencia.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Participa en entrevistas expresando correctamente sus gustos y preferencias en inglés.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Likes and dislikes','Expresión de gustos y preferencias usando estructuras interrogativas y afirmativas.','integrada',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Free Time Activities & Adverbs of Frequency" ──────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=2 AND titulo='Actividades de tiempo libre con adverbios de frecuencia (Free Time Activities)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes hablan sobre sus actividades de tiempo libre usando adverbios de frecuencia (always, sometimes, never) en presente simple. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos ACTIVITIES in MY FREE TIME, los ADVERBS of FREQUENCY (always, sometimes, never), las ROUTINES, y cómo hablar de HOBBIES en inglés. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe un párrafo describiendo sus actividades de tiempo libre y con qué frecuencia las realiza, usando adverbios en presente simple. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Uso correctamente los adverbios de frecuencia? Valoramos el tiempo libre como oportunidad de aprendizaje y bienestar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora el tiempo libre y asume responsabilidad en sus actividades lúdicas y productivas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce los adverbios de frecuencia (always, sometimes, never) y su uso en presente simple.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe un párrafo sobre actividades de tiempo libre usando adverbios de frecuencia correctamente.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Free time activities','Actividades de tiempo libre con adverbios de frecuencia en presente simple.','integrada',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Lengua Extranjera 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Lengua Extranjera' AND c.grado='2°' AND c.trimestre=2;
