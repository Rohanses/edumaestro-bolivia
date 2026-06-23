-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ej — Secundaria · Lengua Extranjera (Inglés) · 5° · T2
-- MONO-ÁREA. FUENTE OFICIAL: Planes y Programas Educación Secundaria
--   Comunitaria Productiva 2023 (R.M. 1040/2022), Min. de Educación, Bolivia.
-- Tema T2: LECTURA, COMPRENSIÓN E INTERPRETACIÓN DE TEXTOS SOBRE LUGARES TURÍSTICOS.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Lengua Extranjera','5°',2,1,
 'Desarrollamos la lectura y la interpretación de textos sobre lugares turísticos en lengua extranjera mediante el present perfect con already/yet/before, los adjetivos en -ED/-ING, el modal WOULD y la estructura USED TO, para difundir los destinos de Bolivia.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Lengua Extranjera','5°',2,1,
 'Usamos el present perfect con already/yet/before, los adjetivos en -ED/-ING, las cláusulas adverbiales de tiempo, el modal WOULD y USED TO para leer, interpretar y producir textos sobre los lugares turísticos de Bolivia.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Lengua Extranjera','5°',2,
 'Lugares turísticos de Bolivia: present perfect (Touristic Places Around Bolivia)',
 'Touristic places around Bolivia: reading about the Uyuni salt flat or another place, the present perfect (already, yet, before), describing visited and pending places.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','5°',2,
 'Describiendo lugares: adjetivos -ED/-ING y phrasal verbs (Describing Places)',
 'Adjectives ending in -ED and -ING, adverb clauses of time (form), separable phrasal verbs, describing feelings and impressions about places.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','5°',2,
 'Mi Bolivia: actividades y el modal WOULD (My Bolivia)',
 'My Bolivia: activities around Bolivia (climb, go sightseeing, take a tour of, take pictures of, trekking, gliding), protected areas in Bolivia, modal WOULD (affirmative, negative and interrogative).',
 3, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Lengua Extranjera','5°',2,
 'Used to y comida típica boliviana (Used To and Typical Food)',
 'Used to (talking about past habits), vocabulary (relaxing, exciting, terrific, unusual, incredible), Bolivian typical food and gastronomy terms (BTH).',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "Touristic Places — Present Perfect" ────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='5°' AND trimestre=2 AND titulo='Lugares turísticos de Bolivia: present perfect (Touristic Places Around Bolivia)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes comentan qué lugares han visitado ya y cuáles no (I have already been to Uyuni, I have not visited Tiwanaku yet). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Leemos un texto sobre el Salar de Uyuni y estudiamos el PRESENT PERFECT con ALREADY, YET y BEFORE. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe un texto informativo sobre un lugar turístico de Bolivia usando already, yet y before. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Usé bien already/yet/before? Valoramos los paisajes y destinos de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora los paisajes y destinos turísticos de Bolivia y los difunde.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el present perfect con already, yet y before y comprende textos turísticos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe un texto informativo sobre un lugar turístico usando already, yet y before.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Touristic places around Bolivia','Lectura turística y present perfect con already, yet y before.','cultural',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Describing Places — ED/ING Adjectives" ─────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='5°' AND trimestre=2 AND titulo='Describiendo lugares: adjetivos -ED/-ING y phrasal verbs (Describing Places)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes expresan impresiones sobre lugares (The trip was exciting, I was excited; the museum was boring). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos los ADJECTIVES en -ED y -ING, las ADVERB CLAUSES of TIME (form) y los SEPARABLE PHRASAL VERBS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe una reseña de un lugar que visitó usando adjetivos en -ED y -ING. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Distinguí -ED de -ING? Valoramos la expresión precisa de nuestras emociones e impresiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora la expresión precisa de emociones e impresiones sobre los lugares.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Distingue los adjetivos en -ED y -ING y usa cláusulas adverbiales de tiempo y phrasal verbs separables.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe una reseña de un lugar usando adjetivos en -ED y -ING.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Describing places','Adjetivos en -ED/-ING, cláusulas de tiempo y phrasal verbs separables.','integrada',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "My Bolivia — Activities and Modal WOULD" ───────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='5°' AND trimestre=2 AND titulo='Mi Bolivia: actividades y el modal WOULD (My Bolivia)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes expresan qué les gustaría hacer en lugares de Bolivia (I would like to go trekking, would you take a tour of Madidi?). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos las ACTIVITIES around Bolivia (climb, go sightseeing, take a tour of, trekking, gliding), las PROTECTED AREAS y el MODAL WOULD (affirmative, negative and interrogative). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante diseña un itinerario de aventura por áreas protegidas de Bolivia usando el modal WOULD. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Usé bien WOULD? Valoramos las áreas protegidas y la biodiversidad de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora las áreas protegidas y la biodiversidad de Bolivia y promueve su cuidado.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el modal WOULD y el vocabulario de actividades y áreas protegidas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Diseña un itinerario de aventura por áreas protegidas usando el modal WOULD.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'My Bolivia','Actividades de aventura y el modal WOULD aplicados a áreas protegidas de Bolivia.','cultural',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Used To and Typical Food" ──────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='5°' AND trimestre=2 AND titulo='Used to y comida típica boliviana (Used To and Typical Food)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes hablan de hábitos pasados y comidas típicas (We used to eat api in the mornings, this dish is incredible). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos USED TO para hablar de hábitos pasados, el VOCABULARY (relaxing, exciting, terrific, unusual, incredible) y los GASTRONOMY TERMS de la comida típica boliviana (BTH). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe sobre las comidas típicas que solían preparar en su familia usando USED TO y términos gastronómicos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Usé bien USED TO? Valoramos las tradiciones gastronómicas de nuestra familia y región. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora las tradiciones gastronómicas de su familia y región.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce la estructura USED TO y el vocabulario gastronómico en inglés.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe sobre comidas típicas familiares usando USED TO y términos gastronómicos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Used to and typical food','La estructura USED TO y el vocabulario gastronómico de la comida típica boliviana.','cultural',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Lengua Extranjera 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Lengua Extranjera' AND c.grado='5°' AND c.trimestre=2;
