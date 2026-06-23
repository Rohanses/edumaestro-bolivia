-- ITERACIÓN 3fl — Secundaria · Educación Musical · 2° · T3
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Solfeo y rítmica en la interpretación
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Musical','2°',3,1,'Desarrollamos la interpretación vocal mediante el calentamiento, la lectura rítmica y el solfeo entonado, para participar en coros y ensambles del contexto.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Musical','2°',3,1,'Aplicamos el uso del diafragma y el solfeo de segundas y terceras para interpretar repertorio a dos voces.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Musical','2°',3,'Calentamiento vocal y diafragma','Ejercicios de calentamiento vocal e interpretación vocal con uso del diafragma.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','2°',3,'Lectura rítmica con corcheas y semicorcheas','Lectura rítmica de ejercicios en compás simple con células rítmicas de corcheas y semicorcheas aplicadas a repertorio del contexto.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','2°',3,'Solfeo entonado: do re mi','Solfeo entonado do re mi (segundas y terceras).',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','2°',3,'Coros a dos voces y ensambles','Conformación de coros unísonos o a dos voces, ensambles instrumentales del contexto y repertorio de canciones a dos voces.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3 AND titulo='Calentamiento vocal y diafragma';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes realizan calentamiento vocal usando el diafragma (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos los ejercicios de calentamiento vocal y el uso del diafragma (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante aplica el calentamiento y el diafragma en una interpretación (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Usé bien el diafragma? Valoramos la técnica vocal para una buena interpretación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la técnica vocal para una buena interpretación.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce el calentamiento vocal y el uso del diafragma.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Aplica el calentamiento y el diafragma en una interpretación.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Calentamiento vocal y diafragma.','Ejercicios de calentamiento vocal e interpretación vocal con uso del diafragma.','creativa',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3 AND titulo='Lectura rítmica con corcheas y semicorcheas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes leen ritmos con corcheas y semicorcheas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos la lectura rítmica con corcheas y semicorcheas (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante interpreta un ejercicio rítmico con corcheas y semicorcheas (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Leí bien las células rítmicas? Valoramos la lectura rítmica fluida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la lectura rítmica fluida y precisa.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce las células rítmicas de corcheas y semicorcheas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Interpreta un ejercicio rítmico con corcheas y semicorcheas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Lectura rítmica con corcheas y semicorcheas.','Lectura rítmica de ejercicios en compás simple con células rítmicas de corcheas y semicorcheas aplicadas a repertorio del contexto.','integrada',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3 AND titulo='Solfeo entonado: do re mi';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes entonan ejercicios de solfeo con segundas y terceras (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos el solfeo entonado do re mi (segundas y terceras) (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante interpreta un ejercicio de solfeo entonado (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Entoné correctamente? Valoramos la afinación en el solfeo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la afinación y la precisión en el solfeo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce el solfeo entonado do re mi (segundas y terceras).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Interpreta un ejercicio de solfeo entonado.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Solfeo entonado: do re mi.','Solfeo entonado do re mi (segundas y terceras).','creativa',6,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=3 AND titulo='Coros a dos voces y ensambles';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes interpretan repertorio a dos voces en coro y ensamble (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos la conformación de coros a dos voces y los ensambles del contexto (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante participa en un coro o ensamble a dos voces (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Canté en mi voz? Valoramos el trabajo musical en conjunto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora el trabajo musical en conjunto y la convivencia.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce la conformación de coros a dos voces y ensambles.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Participa en un coro o ensamble a dos voces.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Coros a dos voces y ensambles.','Conformación de coros unísonos o a dos voces, ensambles instrumentales del contexto y repertorio de canciones a dos voces.','creativa',6,'basicos','bs_0_10',12,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Musical 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Musical' AND c.grado='2°' AND c.trimestre=3;
