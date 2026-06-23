-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3el — Secundaria · Lengua Extranjera (Inglés) · 6° · T1
-- MONO-ÁREA. FUENTE OFICIAL: Planes y Programas Educación Secundaria
--   Comunitaria Productiva 2023 (R.M. 1040/2022), Min. de Educación, Bolivia.
-- Tema T1: TIPOS DE TEXTOS ESCRITOS EN DIFERENTES LENGUAS.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Lengua Extranjera','6°',1,1,
 'Producimos distintos tipos de textos escritos en lengua extranjera mediante los conectores de secuencia, las tag questions, el estilo indirecto (reported speech) y los textos argumentativos y expositivos, para expresar nuestras ideas sobre el futuro y el medio ambiente.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Lengua Extranjera','6°',1,1,
 'Usamos el repaso de tiempos verbales, los conectores de secuencia, las tag questions, el reported speech y los adjetivos enough y too para redactar textos argumentativos y expositivos sobre nuestros planes y el medio ambiente.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Lengua Extranjera','6°',1,
 'Planes después de la escuela: texto argumentativo (Plans After School)',
 'Talking about plans after school: the simple present, past and future (review), sequence connectors, writing argumentative texts, tag questions.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','6°',1,
 'Problemas ambientales: estilo indirecto (Environmental Problems)',
 'Environmental problems: reading "Do not waste water", direct speech and reported speech, reporting verbs (tell, say, add, point out, remark, whisper, yell, order, ask).',
 2, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Lengua Extranjera','6°',1,
 'Texto expositivo sobre el medio ambiente (Expository Writing)',
 'Writing expositive texts or paragraphs: forest fire causes in Bolivia, organizing information to explain environmental causes and effects.',
 3, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Lengua Extranjera','6°',1,
 'Actividades de tiempo libre: enough y too (Free Time Activities)',
 'Free time activities: holiday activities in our community, adjectives enough and too, non-separable phrasal verbs.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "Plans After School — Argumentative Text" ───────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='6°' AND trimestre=1 AND titulo='Planes después de la escuela: texto argumentativo (Plans After School)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes argumentan sobre sus planes tras la escuela y confirman ideas con tag questions (You will study medicine, will not you?). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Repasamos los tres tiempos verbales y estudiamos los SEQUENCE CONNECTORS, las TAG QUESTIONS y la estructura del ARGUMENTATIVE TEXT. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe un texto argumentativo sobre sus planes después de la escuela usando conectores de secuencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Argumenté con claridad? Valoramos la planificación de nuestro proyecto de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora la planificación de su proyecto de vida y la expresa con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce los conectores de secuencia, las tag questions y la estructura del texto argumentativo.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe un texto argumentativo sobre sus planes usando conectores de secuencia.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Plans after school','Texto argumentativo con conectores de secuencia y tag questions sobre el proyecto de vida.','integrada',6,'basicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Environmental Problems — Reported Speech" ──────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='6°' AND trimestre=1 AND titulo='Problemas ambientales: estilo indirecto (Environmental Problems)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes reportan lo que otros dijeron sobre el ambiente (She said that we must save water, he asked why we waste it). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Leemos "Do not waste water" y estudiamos el DIRECT SPEECH y el REPORTED SPEECH con los REPORTING VERBS (tell, say, add, point out, remark, whisper, yell, order, ask). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante reporta una entrevista o noticia ambiental usando el estilo indirecto y verbos de reporte. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Transformé bien el estilo directo a indirecto? Valoramos el cuidado del agua y del medio ambiente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Asume el cuidado del agua y del medio ambiente y lo promueve.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el reported speech y los verbos de reporte para transmitir mensajes.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Reporta una entrevista o noticia ambiental usando el estilo indirecto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Environmental problems','El reported speech y los verbos de reporte aplicados a temas ambientales.','investigativa',6,'basicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Expository Writing — Environment" ──────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='6°' AND trimestre=1 AND titulo='Texto expositivo sobre el medio ambiente (Expository Writing)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes explican causas y efectos de problemas ambientales (Forest fires are caused by..., the effects are...). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos la estructura del EXPOSITIVE TEXT y cómo organizar la información para explicar las causas de los incendios forestales en Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe un párrafo expositivo sobre las causas de los incendios forestales en Bolivia. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Mi texto explica con claridad? Valoramos la protección de nuestros bosques y biodiversidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora la protección de los bosques y la biodiversidad de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce la estructura del texto expositivo y la organización de causas y efectos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe un párrafo expositivo sobre las causas de los incendios forestales en Bolivia.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Expository writing','Texto expositivo sobre causas de los incendios forestales en Bolivia.','investigativa',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Free Time Activities — Enough and Too" ─────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='6°' AND trimestre=1 AND titulo='Actividades de tiempo libre: enough y too (Free Time Activities)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes hablan de actividades de ocio usando enough y too (I have enough time to play, it is too late to go out). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos las HOLIDAY ACTIVITIES de nuestra comunidad, los ADJECTIVES enough and too y los NON-SEPARABLE PHRASAL VERBS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe un texto sobre sus actividades de tiempo libre en la comunidad usando enough y too. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Usé bien enough y too? Valoramos el equilibrio entre el estudio, el ocio y la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora el equilibrio entre el estudio, el ocio y la vida en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el uso de enough y too y los non-separable phrasal verbs.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe un texto sobre actividades de tiempo libre usando enough y too.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Free time activities','Los adjetivos enough y too y phrasal verbs no separables sobre el tiempo libre.','ludica',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Lengua Extranjera 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Lengua Extranjera' AND c.grado='6°' AND c.trimestre=1;
