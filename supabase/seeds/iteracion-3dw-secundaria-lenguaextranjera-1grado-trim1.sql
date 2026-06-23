-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dw — Secundaria · Lengua Extranjera (Inglés) · 1° · T1
-- MONO-ÁREA. FUENTE OFICIAL: Planes y Programas Educación Secundaria
--   Comunitaria Productiva 2023 (R.M. 1040/2022), Min. de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Lengua Extranjera','1°',1,1,
 'Desarrollamos la comunicación básica en lengua extranjera mediante los saludos, la información personal, el alfabeto, los números, las palabras de pregunta y el verbo TO BE, para interactuar con diálogos breves en nuestra comunidad.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Lengua Extranjera','1°',1,1,
 'Aplicamos saludos, información personal, el alfabeto, los números y el verbo TO BE en diálogos y descripciones breves sobre nuestra comunidad y nuestras amistades.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Lengua Extranjera','1°',1,
 'Saludos e información personal (Greetings & Personal Information)',
 'La comunidad y la diversidad cultural. Greetings and farewells (formal and informal). Personal information. Personal pronouns. Diálogos breves de presentación.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','1°',1,
 'El alfabeto y los números (The Alphabet & Numbers)',
 'The alphabet (spelling names). Numbers 1-20 and numerical nomenclature 21-100. Reading numbers (cell phone numbers, identity card, house). Pronunciation tips.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','1°',1,
 'Palabras de pregunta y mi comunidad (Question Words & My Community)',
 'Question words: What – Who – How old – Where. My community: places around us, animals of my town, prepositions of place. There is / there are (affirmative, negative, interrogative).',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','1°',1,
 'El verbo TO BE: mis amigos (Verb TO BE: My Friends)',
 'Verb "TO BE": affirmative and negative (long and short forms). Possessive adjectives. Professions and occupations. Countries and nationalities.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "Hello! Nice to meet you" ────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='1°' AND trimestre=1 AND titulo='Saludos e información personal (Greetings & Personal Information)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes practican saludos formales e informales (Hello, Hi, Good morning, Goodbye) y se presentan con frases simples (My name is..., I am from...). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos los GREETINGS and FAREWELLS (formal e informal), la PERSONAL INFORMATION y los PERSONAL PRONOUNS (I, you, he, she, it, we, they). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En parejas, los estudiantes crean y representan un diálogo breve de presentación usando saludos, pronombres e información personal. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Puedo saludar y presentarme en inglés? Valoramos la lengua extranjera como puente para comunicarnos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora la lengua extranjera como medio de interacción y respeto intercultural.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce los saludos, las despedidas, la información personal y los pronombres personales.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Crea y representa un diálogo breve de presentación en inglés.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Hello! Nice to meet you','Saludos, información personal y pronombres con un diálogo de presentación.','integrada',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "The alphabet and numbers" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='1°' AND trimestre=1 AND titulo='El alfabeto y los números (The Alphabet & Numbers)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes deletrean sus nombres en inglés (spelling) y leen en voz alta números (teléfonos, carnet, casa) practicando la pronunciación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos el ALPHABET (spelling names), los NUMBERS 1-20 y la numerical nomenclature 21-100, la READING of NUMBERS y los PRONUNCIATION TIPS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En parejas, los estudiantes intercambian y deletrean datos (nombre, número de teléfono) y los escriben correctamente. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Puedo deletrear y leer números en inglés? Valoramos la precisión en la comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Demuestra interés y constancia en la práctica del idioma.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el alfabeto, los números 1-100 y su lectura y pronunciación.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Deletrea nombres y lee números en inglés con pronunciación adecuada.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'The alphabet and numbers','El alfabeto y los números (spelling, 1-100) con práctica de pronunciación.','integrada',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Question words & my community" ──────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='1°' AND trimestre=1 AND titulo='Palabras de pregunta y mi comunidad (Question Words & My Community)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes hacen y responden preguntas (What? Who? Where? How old?) y describen lugares y animales de su comunidad usando there is / there are. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos las QUESTION WORDS (What, Who, How old, Where), MY COMMUNITY (places around us, animals, PREPOSITIONS of place) y THERE IS / THERE ARE (affirmative, negative, interrogative). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En grupos, los estudiantes describen su comunidad (places, animals) con un texto o mapa usando there is/are y preposiciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Puedo preguntar y describir mi entorno en inglés? Valoramos la lengua para compartir nuestra comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora y comparte su comunidad y entorno mediante la lengua extranjera.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce las question words, las prepositions of place y there is / there are.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Describe su comunidad usando there is/are, preposiciones y question words.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Question words & my community','Las question words, there is/are y la descripción de la comunidad.','integrada',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Verb TO BE: my friends" ─────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='1°' AND trimestre=1 AND titulo='El verbo TO BE: mis amigos (Verb TO BE: My Friends)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes describen a sus amigos (He is..., She is from..., They are...) usando el verbo TO BE, profesiones y nacionalidades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos el verbo TO BE (affirmative and negative, long and short forms), los POSSESSIVE ADJECTIVES, las PROFESSIONS and OCCUPATIONS y los COUNTRIES and NATIONALITIES. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe una breve descripción de un amigo o familiar (nombre, país, profesión) con el verbo TO BE y la presenta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Puedo describir personas en inglés? Valoramos la comunicación sobre las personas de nuestra comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Demuestra respeto y valoración por la diversidad de personas, profesiones y nacionalidades.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el verbo TO BE, los possessive adjectives, professions y nationalities.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Describe a una persona en inglés usando el verbo TO BE, profesiones y nacionalidades.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Verb TO BE: my friends','El verbo TO BE, profesiones y nacionalidades con una descripción de personas.','integrada',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Lengua Extranjera 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Lengua Extranjera' AND c.grado='1°' AND c.trimestre=1;
