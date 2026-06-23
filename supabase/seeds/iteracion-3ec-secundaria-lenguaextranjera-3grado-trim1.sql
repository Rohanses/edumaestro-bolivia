-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ec — Secundaria · Lengua Extranjera (Inglés) · 3° · T1
-- MONO-ÁREA. FUENTE OFICIAL: Planes y Programas Educación Secundaria
--   Comunitaria Productiva 2023 (R.M. 1040/2022), Min. de Educación, Bolivia.
-- Tema T1: PERTENENCIA CULTURAL / PERSONAJES HISTÓRICOS.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Lengua Extranjera','3°',1,1,
 'Desarrollamos la pertenencia cultural narrando historias de personajes históricos de nuestra comunidad en lengua extranjera mediante el verbo TO BE en pasado, las preguntas con BE, los verbos irregulares y los adjetivos descriptivos.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Lengua Extranjera','3°',1,1,
 'Usamos el verbo TO BE en pasado, las question words (What, Where, Who, Why, When) y los verbos irregulares para describir y valorar a los personajes históricos y a las personas importantes de nuestra comunidad y país.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Lengua Extranjera','3°',1,
 'Historias de vida: el verbo TO BE en pasado (Life Stories)',
 'Life stories: verb "TO BE" in past (affirmative and negative form), contractions (was not - were not), past time expressions (yesterday, last week, last month, ago).',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','3°',1,
 'Preguntas con BE en pasado (Questions with BE in Past)',
 'Questions with BE in past: yes/no questions, question words What – Where – Who – Why – When, asking about people and events in the past.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Lengua Extranjera','3°',1,
 'Hablando de personas famosas: adjetivos descriptivos (Talking About Famous People)',
 'Talking about famous people in our community and country: adjectives that describe people (brave, kind, intelligent, humble, strong), describing personality and appearance.',
 3, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Lengua Extranjera','3°',1,
 'Personajes históricos: verbos irregulares en pasado (Historical Figures - Irregular Verbs)',
 'Historical figures and irregular verbs in simple past (became, gave, went, did, saw, made, took): narrating the deeds of historical figures and important people of our community.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "Life Stories — TO BE in Past" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='3°' AND trimestre=1 AND titulo='Historias de vida: el verbo TO BE en pasado (Life Stories)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes cuentan sobre personas que conocen (He was a teacher, they were friends, I was born in...) usando TO BE en pasado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos el VERBO "TO BE" EN PASADO (was/were), las formas afirmativa y negativa, las CONTRACCIONES (was not, were not) y las EXPRESIONES DE TIEMPO PASADO (yesterday, last week, ago). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe un párrafo sobre una persona importante en su vida, describiendo cómo era y dónde nació usando TO BE en pasado. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Usé bien TO BE en pasado? Valoramos las historias de las personas que nos formaron. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora las historias de vida y demuestra respeto hacia las personas que narra.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce el verbo TO BE en pasado, las contracciones y las expresiones de tiempo pasado.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe un párrafo biográfico usando TO BE en pasado con contracciones y expresiones de tiempo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Life stories','Narración de vidas usando TO BE en pasado con contracciones y expresiones de tiempo.','cultural',6,'basicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Questions with BE in Past" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='3°' AND trimestre=1 AND titulo='Preguntas con BE en pasado (Questions with BE in Past)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes hacen y responden preguntas sobre el pasado (Were you at home? Where was she born? Why were they happy?). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos las YES/NO QUESTIONS con was/were y las QUESTION WORDS (What, Where, Who, Why, When) para preguntar sobre personas y eventos del pasado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','En parejas, los estudiantes elaboran una entrevista sobre el pasado de un compañero o personaje usando preguntas con BE. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Formulé bien las preguntas con BE? Valoramos la curiosidad y el respeto al indagar sobre la vida de otros. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Demuestra respeto y escucha activa al indagar sobre la vida de otras personas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce las yes/no questions y las question words (What, Where, Who, Why, When) con BE en pasado.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Elabora una entrevista sobre el pasado usando correctamente preguntas con BE.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Questions with BE in past','Yes/no questions y question words con was/were para indagar sobre el pasado.','integrada',6,'basicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Talking About Famous People — Adjectives" ────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='3°' AND trimestre=1 AND titulo='Hablando de personas famosas: adjetivos descriptivos (Talking About Famous People)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes describen a personas famosas de su comunidad y país usando adjetivos (She is brave and kind, he was very intelligent). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos el VOCABULARIO de FAMOUS PEOPLE in our community and country y los ADJECTIVES que describen personas (brave, kind, intelligent, humble, strong). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante elabora una ficha descriptiva de una persona famosa de Bolivia, destacando sus cualidades con adjetivos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Describí bien las cualidades? Valoramos los aportes de personas destacadas de nuestra cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Demuestra aprecio y respeto hacia personas destacadas de su comunidad y país.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce y usa adjetivos descriptivos para caracterizar a las personas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Elabora una ficha descriptiva de una persona famosa usando adjetivos apropiados.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Talking about famous people','Adjetivos descriptivos para caracterizar a personas famosas de la comunidad y el país.','investigativa',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "Historical Figures — Irregular Verbs" ───────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Lengua Extranjera' AND grado='3°' AND trimestre=1 AND titulo='Personajes históricos: verbos irregulares en pasado (Historical Figures - Irregular Verbs)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Práctica','Los estudiantes narran las hazañas de personajes históricos usando verbos irregulares (He became a leader, she gave her life, they went to war). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Teoría','Estudiamos los VERBOS IRREGULARES en SIMPLE PAST (became, gave, went, did, saw, made, took) para narrar las acciones de personajes históricos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Producción','Cada estudiante escribe una biografía corta de un personaje histórico de Bolivia usando verbos irregulares en pasado. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Lengua Extranjera','Valoración','Reflexionamos: ¿Usé bien los verbos irregulares? Valoramos el legado de los personajes históricos de nuestra patria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SER','Valora el legado de los personajes históricos y lo comunica con orgullo en inglés.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','SABER','Reconoce los verbos irregulares en simple past para narrar hechos pasados.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Lengua Extranjera','HACER','Escribe una biografía de un personaje histórico usando verbos irregulares en pasado.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Historical figures - irregular verbs','Verbos irregulares en simple past para narrar las hazañas de personajes históricos.','cultural',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Lengua Extranjera 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Lengua Extranjera' AND c.grado='3°' AND c.trimestre=1;
