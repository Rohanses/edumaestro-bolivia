-- ITERACIÓN 3fs — Secundaria · Educación Musical · 5° · T1
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: La música: estudio conceptual y fonológico
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Musical','5°',1,1,'Conceptualizamos la música como lenguaje, ciencia y arte mediante los géneros vocales y la clasificación de instrumentos, para interpretar repertorio variado.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Musical','5°',1,1,'Aplicamos la interpretación técnico-vocal de los géneros vocales y la ejecución instrumental según el contexto.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Musical','5°',1,'La música como lenguaje, ciencia y arte','Conceptualización de la música como lenguaje a partir del sonido; la música como ciencia y arte.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','5°',1,'Géneros y formas vocales','Conceptualización y audición dirigida de géneros y formas vocales: lied, cantata, oratorio, misa, ópera y otros.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','5°',1,'Interpretación técnico-vocal de géneros','Interpretación técnico vocal de los géneros y formas vocales (lied, cantata, oratorio, misa, ópera y otros).',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','5°',1,'Clasificación y ejecución de instrumentos','Clasificación de instrumentos musicales universales y del contexto; ejecución de instrumentos armónicos, melódicos y rítmicos según el contexto.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='La música como lenguaje, ciencia y arte';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes reflexionan sobre la música como lenguaje, ciencia y arte (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos la conceptualización de la música como lenguaje, ciencia y arte (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante elabora una reflexión sobre la música como lenguaje y arte (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Comprendí la naturaleza de la música? Valoramos la música como lenguaje universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la música como lenguaje universal, ciencia y arte.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce la conceptualización de la música como lenguaje, ciencia y arte.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Elabora una reflexión sobre la música como lenguaje y arte.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'La música como lenguaje, ciencia y arte.','Conceptualización de la música como lenguaje a partir del sonido; la música como ciencia y arte.','investigativa',6,'básicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='Géneros y formas vocales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes identifican auditivamente los géneros vocales (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos los géneros y formas vocales: lied, cantata, oratorio, misa y ópera (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante elabora un cuadro de géneros vocales con ejemplos (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Distinguí los géneros vocales? Valoramos los géneros vocales del patrimonio universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora los géneros vocales como patrimonio universal.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce los géneros y formas vocales (lied, cantata, oratorio, misa, ópera).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Elabora un cuadro de géneros vocales con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Géneros y formas vocales.','Conceptualización y audición dirigida de géneros y formas vocales: lied, cantata, oratorio, misa, ópera y otros.','cultural',6,'básicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='Interpretación técnico-vocal de géneros';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes interpretan fragmentos de géneros vocales (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos la técnica vocal aplicada a los géneros vocales (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante interpreta un fragmento de un género vocal (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Interpreté con técnica? Valoramos la interpretación vocal de calidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la interpretación vocal de calidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce la técnica vocal aplicada a los géneros vocales.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Interpreta un fragmento de un género vocal.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Interpretación técnico-vocal de géneros.','Interpretación técnico vocal de los géneros y formas vocales (lied, cantata, oratorio, misa, ópera y otros).','creativa',6,'básicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='5°' AND trimestre=1 AND titulo='Clasificación y ejecución de instrumentos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes clasifican y ejecutan instrumentos del contexto (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos la clasificación de instrumentos universales y del contexto (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante ejecuta un instrumento armónico, melódico o rítmico (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Ejecuté mi instrumento? Valoramos la diversidad instrumental universal y local. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la diversidad instrumental universal y local.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce la clasificación de instrumentos universales y del contexto.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Ejecuta un instrumento armónico, melódico o rítmico.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Clasificación y ejecución de instrumentos.','Clasificación de instrumentos musicales universales y del contexto; ejecución de instrumentos armónicos, melódicos y rítmicos según el contexto.','productiva',6,'básicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Musical 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Musical' AND c.grado='5°' AND c.trimestre=1;
