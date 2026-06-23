-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dt — Secundaria · Cosmovisiones, Filosofía y Psicología · 6° · T1
-- FUENTE OFICIAL: Planes y Programas Educación Secundaria Comunitaria
--   Productiva 2023 (R.M. 1040/2022), Ministerio de Educación, Bolivia.
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,1,
 'Desarrollamos la reflexión sobre el ser humano mediante el estudio de la antropología filosófica, sus problemáticas (libertad, existencia, corporalidad) y la antropología filosófica boliviana, para comprender críticamente la condición humana en nuestro contexto.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,1,
 'Analizamos las problemáticas de la antropología filosófica (el ser humano, la libertad, el sentido de la existencia, la corporalidad) y la antropología filosófica boliviana con sentido crítico.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación en valores sociocomunitarios'],
 'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
 'Introducción a la antropología filosófica',
 'Noción y definición de la antropología filosófica. La relación entre las ciencias humanas y sociales con la antropología filosófica. Las funciones de la antropología filosófica.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
 'El ser humano, la libertad y la existencia',
 'Problemáticas de la antropología filosófica: el ser humano, la libertad humana y el sentido o los sentidos de la existencia.',
 2, 6, 'Educación en valores sociocomunitarios', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
 'Símbolo, técnica y corporalidad',
 'Problemáticas de la antropología filosófica: el símbolo, el mito y la religión; la técnica, la ciencia y la cultura; el cuerpo y la corporalidad; y las problemáticas de género en la filosofía.',
 3, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Cosmovisiones, Filosofía y Psicología','6°',1,
 'Antropología filosófica boliviana',
 'La antropología filosófica boliviana. Condición colonial y descolonización. Las insuficiencias de las respuestas dadas al problema del hombre boliviano (Franz Tamayo, Alcides Arguedas y Fausto Reynaga). La mujer y el hombre boliviano en el siglo XXI.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ── SEQ 1 · C1 "¿Qué es la antropología filosófica?" ────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1 AND titulo='Introducción a la antropología filosófica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes se preguntan "¿qué es el ser humano?" y comparan cómo lo responden la biología, la sociología y la filosofía. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la NOCIÓN y DEFINICIÓN de la ANTROPOLOGÍA FILOSÓFICA, su RELACIÓN con las CIENCIAS HUMANAS y SOCIALES y sus FUNCIONES. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes elaboran un esquema que ubica a la antropología filosófica frente a otras ciencias del ser humano. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Por qué preguntarnos filosóficamente por el ser humano? Valoramos la antropología filosófica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la reflexión filosófica sobre la condición humana.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la noción, la definición y las funciones de la antropología filosófica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora un esquema que ubica a la antropología filosófica frente a otras ciencias humanas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'¿Qué es la antropología filosófica?','La noción, definición y funciones de la antropología filosófica con un esquema.','investigativa',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 2 · C2 "Libertad y sentido de la existencia" ────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1 AND titulo='El ser humano, la libertad y la existencia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes debaten si somos realmente libres y qué da sentido a la vida, recogiendo distintas posturas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos las PROBLEMÁTICAS de la antropología filosófica: el SER HUMANO, la LIBERTAD HUMANA y el SENTIDO o los SENTIDOS de la EXISTENCIA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Cada estudiante escribe un ensayo breve sobre la libertad o el sentido de la existencia, argumentando su postura. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Qué da sentido a mi vida? ¿Soy libre? Valoramos la reflexión sobre la libertad y la existencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la reflexión sobre la libertad y el sentido de la existencia con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las problemáticas del ser humano, la libertad y el sentido de la existencia.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe un ensayo breve argumentando su postura sobre la libertad o el sentido de la existencia.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Libertad y sentido de la existencia','El ser humano, la libertad y el sentido de la existencia con un ensayo argumentativo.','investigativa',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 3 · C3 "Símbolo, técnica y corporalidad" ────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1 AND titulo='Símbolo, técnica y corporalidad';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan cómo el ser humano se expresa por símbolos, transforma el mundo con la técnica y vive desde su cuerpo, con ejemplos actuales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos las problemáticas del SÍMBOLO, el MITO y la RELIGIÓN; la TÉCNICA, la CIENCIA y la CULTURA; el CUERPO y la CORPORALIDAD; y las PROBLEMÁTICAS de GÉNERO en la filosofía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes eligen una problemática (técnica, corporalidad, género) y elaboran una reflexión filosófica sobre ella. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Cómo nos definen el símbolo, la técnica y el cuerpo? Valoramos la reflexión sobre lo que nos hace humanos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume una reflexión crítica sobre el símbolo, la técnica, la corporalidad y el género.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce las problemáticas del símbolo, la técnica, la corporalidad y el género en la filosofía.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora una reflexión filosófica sobre una problemática (técnica, corporalidad o género).','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Símbolo, técnica y corporalidad','Las problemáticas del símbolo, la técnica, la corporalidad y el género con una reflexión.','investigativa',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

-- ── SEQ 4 · C4 "El hombre boliviano: Tamayo, Arguedas, Reynaga" ──────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='6°' AND trimestre=1 AND titulo='Antropología filosófica boliviana';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Los estudiantes analizan cómo distintos autores bolivianos respondieron a la pregunta "¿quién es el hombre boliviano?" y debaten sus límites. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Estudiamos la ANTROPOLOGÍA FILOSÓFICA BOLIVIANA: la condición colonial y la descolonización, las insuficiencias de las respuestas de FRANZ TAMAYO, ALCIDES ARGUEDAS y FAUSTO REYNAGA y la mujer y el hombre boliviano en el siglo XXI. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos, los estudiantes contrastan las respuestas de Tamayo, Arguedas y Reynaga y proponen una mirada propia del ser boliviano hoy. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','Reflexionamos: ¿Quién es el ser boliviano hoy? Valoramos la reflexión descolonizadora sobre nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume una reflexión descolonizadora sobre la identidad del ser boliviano.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Reconoce la antropología filosófica boliviana y las respuestas de Tamayo, Arguedas y Reynaga.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Contrasta las respuestas de los autores y propone una mirada propia del ser boliviano hoy.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El hombre boliviano: Tamayo, Arguedas, Reynaga','La antropología filosófica boliviana y el problema del ser boliviano con un contraste de autores.','cultural',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Secundaria Cosmovisiones 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Cosmovisiones, Filosofía y Psicología' AND c.grado='6°' AND c.trimestre=1;
