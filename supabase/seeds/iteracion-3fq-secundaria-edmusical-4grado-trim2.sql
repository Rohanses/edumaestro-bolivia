-- ITERACIÓN 3fq — Secundaria · Educación Musical · 4° · T2
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Solfeo, rítmica y audición; compás compuesto
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Musical','4°',2,1,'Desarrollamos la lectura musical mediante los signos de prolongación y el compás compuesto, a través del solfeo entonado y rezado.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Musical','4°',2,1,'Aplicamos el compás compuesto y la entonación de himnos para la lectura musical en repertorio variado.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Musical','4°',2,'Signos de prolongación del sonido','Los signos de prolongación del sonido: ligadura, puntillo y calderón.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','4°',2,'Compás compuesto y síncopa','Compás compuesto 6/8, 9/8, 12/8 con combinación de negra y corchea (síncopa).',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','4°',2,'Solfeo entonado y rezado (hasta sol)','Solfeo entonado do re mi fa sol y solfeo rezado.',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','4°',2,'Entonación de himnos y marchas','Entonación de himnos y marchas patrióticas y práctica de canciones o himnos.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2 AND titulo='Signos de prolongación del sonido';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes aplican los signos de prolongación en la lectura (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos los signos de prolongación: ligadura, puntillo y calderón (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante resuelve ejercicios con signos de prolongación (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Apliqué los signos de prolongación? Valoramos la duración prolongada del sonido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la precisión en la duración del sonido.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce la ligadura, el puntillo y el calderón.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Resuelve ejercicios con signos de prolongación.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Signos de prolongación del sonido.','Los signos de prolongación del sonido: ligadura, puntillo y calderón.','integrada',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2 AND titulo='Compás compuesto y síncopa';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes interpretan ritmos en compás compuesto con síncopa (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos el compás compuesto (6/8, 9/8, 12/8) y la síncopa (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante interpreta un ejercicio rítmico en compás compuesto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Interpreté el compás compuesto? Valoramos la riqueza rítmica del compás compuesto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la riqueza rítmica del compás compuesto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce el compás compuesto (6/8, 9/8, 12/8) y la síncopa.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Interpreta un ejercicio rítmico en compás compuesto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Compás compuesto y síncopa.','Compás compuesto 6/8, 9/8, 12/8 con combinación de negra y corchea (síncopa).','integrada',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2 AND titulo='Solfeo entonado y rezado (hasta sol)';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes entonan solfeo hasta la nota sol (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos el solfeo entonado (do re mi fa sol) y el solfeo rezado (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante interpreta un ejercicio de solfeo entonado y rezado (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Entoné hasta sol? Valoramos la ampliación del rango en el solfeo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora el progreso en la lectura entonada.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce el solfeo entonado (do re mi fa sol) y el rezado.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Interpreta un ejercicio de solfeo entonado y rezado.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Solfeo entonado y rezado (hasta sol).','Solfeo entonado do re mi fa sol y solfeo rezado.','creativa',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='4°' AND trimestre=2 AND titulo='Entonación de himnos y marchas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes entonan himnos y marchas patrióticas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos la entonación de himnos y marchas patrióticas (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante participa en la entonación de un himno o marcha (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Entoné con identidad? Valoramos los himnos como expresión cívica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora los himnos y marchas como expresión cívica.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce la entonación de himnos y marchas patrióticas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Participa en la entonación de un himno o marcha.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Entonación de himnos y marchas.','Entonación de himnos y marchas patrióticas y práctica de canciones o himnos.','cultural',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Musical 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Musical' AND c.grado='4°' AND c.trimestre=2;
