-- ITERACIÓN 3fk — Secundaria · Educación Musical · 2° · T2
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Teoría de la música: compás y figuras
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Musical','2°',2,1,'Comprendemos la teoría musical mediante el compás, las figuras y silencios, y los signos de escritura, a través del solfeo en la escala diatónica.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Musical','2°',2,1,'Aplicamos las figuras, los silencios y las claves para leer y escribir música en compás simple.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Musical','2°',2,'El compás','El compás como organización del tiempo musical.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','2°',2,'Figuras y silencios','Figuras musicales y silencios y su valor de duración.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','2°',2,'Claves y signos de escritura','Claves, líneas divisorias, doble barra y líneas adicionales.',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','2°',2,'Compás simple y valores','Pulso y subdivisión en dos (metrónomo); compás simple 2/4, 3/4 y 4/4 con negra, blanca con punto, redonda y corchea.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2 AND titulo='El compás';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes organizan ritmos según el compás (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos el compás como organización del tiempo musical (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante elabora ejercicios de organización en compases (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Comprendí el compás? Valoramos el compás como estructura del ritmo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora el compás como estructura organizadora del ritmo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce el compás y su función en la música.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Elabora ejercicios de organización en compases.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'El compás.','El compás como organización del tiempo musical.','integrada',6,'básicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2 AND titulo='Figuras y silencios';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes leen figuras y silencios en ejercicios rítmicos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos las figuras musicales y los silencios y sus valores (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante resuelve ejercicios con figuras y silencios (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Distingo las figuras y silencios? Valoramos la duración como elemento del ritmo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la duración como elemento esencial del ritmo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce las figuras musicales y los silencios.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Resuelve ejercicios con figuras y silencios.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Figuras y silencios.','Figuras musicales y silencios y su valor de duración.','integrada',6,'básicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2 AND titulo='Claves y signos de escritura';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes aplican las claves y los signos de escritura musical (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos las claves, líneas divisorias, doble barra y líneas adicionales (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante elabora un pentagrama aplicando los signos de escritura (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Apliqué los signos de escritura? Valoramos la escritura musical precisa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la escritura musical precisa y ordenada.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce las claves, líneas divisorias, doble barra y líneas adicionales.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Elabora un pentagrama aplicando los signos de escritura.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Claves y signos de escritura.','Claves, líneas divisorias, doble barra y líneas adicionales.','integrada',6,'básicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='2°' AND trimestre=2 AND titulo='Compás simple y valores';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes interpretan ritmos en compás simple con diferentes valores (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos el compás simple 2/4, 3/4, 4/4 y los valores (negra, blanca con punto, redonda, corchea) (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante interpreta un ejercicio rítmico en compás simple (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Apliqué los valores? Valoramos la precisión rítmica en el compás simple. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la precisión rítmica en el compás simple.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce el compás simple y los valores de las figuras.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Interpreta un ejercicio rítmico en compás simple.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Compás simple y valores.','Pulso y subdivisión en dos (metrónomo); compás simple 2/4, 3/4 y 4/4 con negra, blanca con punto, redonda y corchea.','integrada',6,'básicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Musical 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Musical' AND c.grado='2°' AND c.trimestre=2;
