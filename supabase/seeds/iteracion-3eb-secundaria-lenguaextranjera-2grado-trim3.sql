-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3eb — Secundaria · Lengua Extranjera (Inglés) · 2° · T3
-- MONO-ÁREA. FUENTE OFICIAL: Planes y Programas Educación Secundaria
--   Comunitaria Productiva 2023 (R.M. 1040/2022), Min. de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Lengua Extranjera','2°',3,1,
 'Desarrollamos la comunicación intercultural mediante el uso de la tecnología y la expresión de emociones y habilidades en lengua extranjera, utilizando el presente continuo, colocaciones sobre dispositivos electrónicos, el verbo modal CAN, y vocabulario sobre música y deportes.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Lengua Extranjera','2°',3,1,
 'Usamos el presente continuo, las acciones con verbos ING, las colocaciones tecnológicas, el modal CAN y conectores para hablar de nuestras habilidades, emociones, y preferencias sobre música y deportes en inglés.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Lengua Extranjera','2°',3,
 'Hardware y software de la computadora (The Hardware and Software)',
 'The hardware and software of the computer: collocations for using electronic devices (scan a document, upload a photo, print a document), present continuous tense (affirmative and negative), ING verbs rules, action verbs (to plug in, to turn on/off, to connect).',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','2°',3,
 'Sentimientos y emociones (Feelings and Emotions)',
 'Feelings and emotions: knowing my town and important places, connectors (and, but), expressing emotions and reactions, vocabulary for emotional states.',
 2, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Lengua Extranjera','2°',3,
 'Habilidades y destrezas con modal CAN (Hobbies and Abilities)',
 'Hobbies and abilities: modal verb CAN (affirmative, negative, interrogative), expressing what you can and cannot do, abilities in sports and activities, short sentences about abilities.',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','2°',3,
 'Instrumentos musicales y deportes (Musical Instruments and Sports)',
 'Musical instruments and sports: present continuous tense (interrogative), writing and speaking about favorite music, favorite sports, pronunciation tips, action verbs for sports.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "The Hardware and Software" ──────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=3 AND titulo='Hardware y software de la computadora (The Hardware and Software)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes describen qué están haciendo en la computadora usando presente continuo (I am uploading a photo, she is scanning a document). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos las COLLOCATIONS para usar DISPOSITIVOS (scan, upload, print), el PRESENT CONTINUOUS (affirmative and negative), los VERBOS ING y los ACTION VERBS (to plug in, to turn on/off, to connect). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En parejas, los estudiantes crean un diálogo o tutorial sobre cómo usar una función de la computadora en presente continuo. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Puedo describir acciones usando presente continuo? Valoramos el uso responsable de la tecnología. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora el uso responsable y seguro de la tecnología en inglés.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce las colocaciones tecnológicas, el presente continuo negativo y los verbos de acción sobre dispositivos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Crea un diálogo o tutorial sobre funciones de computadora en presente continuo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'The hardware and software','Colocaciones tecnológicas y presente continuo para describir acciones en computadora.','productiva',6,'tecnologicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Feelings and Emotions" ───────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=3 AND titulo='Sentimientos y emociones (Feelings and Emotions)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes expresan sus emociones y sentimientos sobre lugares de su pueblo usando conectores (I love my town because it is beautiful and peaceful). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos el VOCABULARIO de EMOCIONES, los CONECTORES (and, but) y cómo expresar SENTIMIENTOS sobre LUGARES de nuestra COMUNIDAD en inglés. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe un párrafo describiendo su lugar favorito del pueblo y sus sentimientos, usando conectores and/but. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Expresé bien mis sentimientos? Valoramos la importancia de expresar emociones y la pertenencia a nuestro pueblo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora y expresa sus sentimientos sobre su comunidad y demuestra empatía hacia otros.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el vocabulario de emociones y los conectores and/but para expresar sentimientos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe un párrafo sobre un lugar favorito expresando sentimientos con conectores.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Feelings and emotions','Expresión de emociones y sentimientos sobre lugares con conectores and/but.','cultural',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Hobbies and Abilities with CAN" ──────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=3 AND titulo='Habilidades y destrezas con modal CAN (Hobbies and Abilities)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes hablan de lo que pueden y no pueden hacer usando CAN (I can play basketball, I cannot dance very well). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos el MODAL VERB CAN (affirmative, negative, interrogative), las HABILIDADES en DEPORTES y ACTIVIDADES, y cómo hacer PREGUNTAS sobre habilidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En grupos, los estudiantes hacen una encuesta sobre las habilidades de sus compañeros usando "Can you...?" (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Uso bien CAN para hablar de habilidades? Valoramos las habilidades diversas de cada uno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora las habilidades propias y de otros, reconociendo la diversidad de talentos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el uso correcto del modal CAN en todas sus formas (affirmative, negative, interrogative).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Participa en encuestas expresando habilidades propias y preguntando sobre las de otros con CAN.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Hobbies and abilities','El modal CAN para expresar habilidades en deportes y actividades.','integrada',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Musical Instruments and Sports" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='2°' AND trimestre=3 AND titulo='Instrumentos musicales y deportes (Musical Instruments and Sports)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes dicen qué música o deportes les gustan y usan presente continuo interrogativo (What is he playing? Is she playing tennis?). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos el PRESENT CONTINUOUS INTERROGATIVO, el VOCABULARIO de INSTRUMENTOS MUSICALES, DEPORTES, y cómo HABLAR sobre MÚSICA FAVORITA en inglés. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe y presenta un párrafo sobre su música favorita o deporte favorito, describiendo por qué le gusta. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Expresé bien mis preferencias sobre música y deportes? Valoramos la riqueza de géneros musicales y deportes en nuestra cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Demuestra aprecio por la diversidad musical y deportiva de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el presente continuo interrogativo y el vocabulario de instrumentos y deportes.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe y presenta un párrafo sobre música o deporte favorito en presente continuo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Musical instruments and sports','Presente continuo interrogativo y vocabulario sobre música y deportes.','ludica',6,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Lengua Extranjera 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Lengua Extranjera' AND c.grado='2°' AND c.trimestre=3;
