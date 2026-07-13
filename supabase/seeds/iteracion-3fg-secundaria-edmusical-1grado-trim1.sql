-- ITERACIÓN 3fg — Secundaria · Educación Musical · 1° · T1
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Manifestaciones musicales de los pueblos originarios
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Musical','1°',1,1,'Valoramos las manifestaciones musicales de los pueblos originarios mediante la música y danza por región, la clasificación de instrumentos y los símbolos musicales, para fortalecer la identidad cultural.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Musical','1°',1,1,'Reconocemos la música originaria, los instrumentos del contexto y el pentagrama para interpretar y registrar melodías de nuestra región.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Musical','1°',1,'Música y danza originaria de la región','Características de la música originaria según la región (altiplano, valle o llano) y la música y danza originaria de la región.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','1°',1,'Clasificación de instrumentos del contexto','Clasificación de instrumentos musicales de acuerdo al contexto (sonoridades y formas).',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','1°',1,'Símbolos musicales: el pentagrama','Símbolos musicales: pentagrama, líneas adicionales, notas musicales.',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Educación Musical','1°',1,'Himnos, marchas y canciones cívicas','Himnos, marchas y canciones de acuerdo a las fechas cívicas, para el fortalecimiento del civismo.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1 AND titulo='Música y danza originaria de la región';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes identifican y escuchan música y danza originaria de su región (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos las características de la música originaria del altiplano, valle y llano (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante presenta una música o danza originaria de su región (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Reconozco la música de mi región? Valoramos la música originaria como identidad de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la música originaria como identidad de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce las características de la música originaria por región.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Presenta una música o danza originaria de su región.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Música y danza originaria de la región.','Características de la música originaria según la región (altiplano, valle o llano) y la música y danza originaria de la región.','cultural',6,'básicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1 AND titulo='Clasificación de instrumentos del contexto';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes clasifican instrumentos del contexto por su sonoridad y forma (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos la clasificación de los instrumentos musicales del contexto (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante elabora un registro ilustrado de instrumentos de su contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Clasifiqué los instrumentos? Valoramos la riqueza instrumental de nuestras regiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la riqueza instrumental de las regiones del país.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce la clasificación de instrumentos por sonoridad y forma.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Elabora un registro ilustrado de instrumentos del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Clasificación de instrumentos del contexto.','Clasificación de instrumentos musicales de acuerdo al contexto (sonoridades y formas).','investigativa',6,'básicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1 AND titulo='Símbolos musicales: el pentagrama';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes ubican notas en el pentagrama y sus líneas adicionales (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos el pentagrama, las líneas adicionales y las notas musicales (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante elabora ejercicios de escritura de notas en el pentagrama (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Ubico las notas en el pentagrama? Valoramos la notación musical como lenguaje universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora la notación musical como lenguaje universal.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce el pentagrama, las líneas adicionales y las notas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Elabora ejercicios de escritura de notas en el pentagrama.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Símbolos musicales: el pentagrama.','Símbolos musicales: pentagrama, líneas adicionales, notas musicales.','integrada',6,'básicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Musical' AND grado='1°' AND trimestre=1 AND titulo='Himnos, marchas y canciones cívicas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Práctica','Los estudiantes entonan himnos y canciones de las fechas cívicas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Teoría','Estudiamos los himnos, marchas y canciones de las fechas cívicas (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Producción','Cada estudiante participa en la interpretación de un himno o marcha cívica (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Musical','Valoración','Reflexionamos: ¿Entoné con respeto el himno? Valoramos los símbolos patrios y el civismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SER','Valora los himnos y marchas como expresión del civismo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','SABER','Reconoce los himnos, marchas y canciones de las fechas cívicas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES ('Secundaria','Educación Musical','HACER','Participa en la interpretación de un himno o marcha cívica.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Himnos, marchas y canciones cívicas.','Himnos, marchas y canciones de acuerdo a las fechas cívicas, para el fortalecimiento del civismo.','cultural',6,'básicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Musical 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Musical' AND c.grado='1°' AND c.trimestre=1;
