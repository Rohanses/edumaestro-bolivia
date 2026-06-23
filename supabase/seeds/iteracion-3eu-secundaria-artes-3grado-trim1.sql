-- ITERACIÓN 3eu — Secundaria · Artes Plásticas y Visuales · 3° · T1
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Dibujo técnico lineal (curvas) y artes gráficas (color digital)
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','3°',1,1,'Desarrollamos el dibujo técnico lineal mediante las curvas policéntricas, cónicas y cíclicas, y las composiciones gráficas con síntesis del color, para proyectos constructivos y expresiones corporativas.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Artes Plásticas y Visuales','3°',1,1,'Aplicamos el trazado de curvas y la síntesis del color RGB-CMYK para producciones gráficas de calidad en el contexto comunitario.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','3°',1,'Curvas policéntricas','Curvas policéntricas, abiertas y cerradas, y su aplicación en proyectos constructivos bidimensionales. Técnicas de estudio y glosario del área.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','3°',1,'Curvas cónicas y cíclicas','Curvas cónicas (elipse, parábola, hipérbola) y curvas cíclicas (hélices, cicloide, epicicloide, hipocicloide y cardioide) en su aplicación al dibujo mecánico.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','3°',1,'Síntesis del color: RGB y CMYK','Teorías de la síntesis aditiva RGB y sustractiva CMYK aplicadas al diseño y la impresión gráfica.',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','3°',1,'Calidad de imagen y diseño gráfico','La calidad de imagen para el cuidado estético y comunicativo; tipos y clasificaciones ilustrativas del dibujo y diseño gráfico.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=1 AND titulo='Curvas policéntricas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes trazan curvas policéntricas abiertas y cerradas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos las curvas policéntricas y su construcción (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una lámina de curvas policéntricas (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Tracé bien las curvas? Valoramos la precisión en el dibujo técnico lineal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la precisión en el dibujo técnico lineal.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las curvas policéntricas abiertas y cerradas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una lámina de curvas policéntricas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Curvas policéntricas, abiertas y cerradas.','Curvas policéntricas, abiertas y cerradas, y su aplicación en proyectos constructivos bidimensionales. Técnicas de estudio y glosario del área.','productiva',6,'basicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=1 AND titulo='Curvas cónicas y cíclicas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes trazan curvas cónicas y cíclicas aplicadas al dibujo mecánico (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos las curvas cónicas y cíclicas y su aplicación mecánica (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una lámina de curvas cónicas y cíclicas (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Construí las curvas correctamente? Valoramos las curvas como base del dibujo mecánico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el dibujo mecánico como aplicación técnica del arte.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las curvas cónicas y cíclicas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una lámina de curvas cónicas y cíclicas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Curvas cónicas y cíclicas.','Curvas cónicas (elipse, parábola, hipérbola) y curvas cíclicas (hélices, cicloide, epicicloide, hipocicloide y cardioide) en su aplicación al dibujo mecánico.','productiva',6,'basicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=1 AND titulo='Síntesis del color: RGB y CMYK';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes comparan la síntesis RGB y CMYK en diseños digitales (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la síntesis aditiva RGB y sustractiva CMYK (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora un diseño aplicando los modos de color RGB y CMYK (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Distinguí RGB de CMYK? Valoramos la ciencia del color en el diseño gráfico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la ciencia del color en el diseño y la impresión.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce la síntesis aditiva RGB y sustractiva CMYK.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un diseño aplicando los modos de color RGB y CMYK.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Síntesis del color RGB y CMYK.','Teorías de la síntesis aditiva RGB y sustractiva CMYK aplicadas al diseño y la impresión gráfica.','integrada',6,'tecnologicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='3°' AND trimestre=1 AND titulo='Calidad de imagen y diseño gráfico';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes evalúan la calidad de imagen y clasifican estilos de diseño (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la calidad de imagen y la clasificación del dibujo y diseño gráfico (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una pieza gráfica cuidando la calidad de imagen (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Cuidé la calidad de imagen? Valoramos la estética y la comunicación en el diseño. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la estética y la comunicación en el diseño gráfico.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce la calidad de imagen y los tipos de diseño gráfico.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una pieza gráfica cuidando la calidad de imagen.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Calidad de imagen y clasificación del diseño gráfico.','La calidad de imagen para el cuidado estético y comunicativo; tipos y clasificaciones ilustrativas del dibujo y diseño gráfico.','integrada',6,'tecnologicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Artes Plásticas y Visuales 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='3°' AND c.trimestre=1;
