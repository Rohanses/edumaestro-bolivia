-- ITERACIÓN 3fe — Secundaria · Artes Plásticas y Visuales · 6° · T2
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Artes gráficas digitales: imagen, video e historietas
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','6°',2,1,'Componemos producciones comunicativas mediante los programas digitales de edición de imagen y video, el diseño computarizado y las historietas y murales, para la reflexión social y la cultura de paz.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Artes Plásticas y Visuales','6°',2,1,'Aplicamos las herramientas digitales y el diseño computarizado para crear producciones publicitarias e historietas con pensamiento crítico.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','6°',2,'Edición digital de imagen','Programas y aplicaciones digitales aprovechadas a las artes visuales para la edición de imagen al alcance tecnológico del contexto.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',2,'Edición de video','Edición de video al alcance tecnológico del contexto para las producciones audiovisuales comunitarias.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',2,'Diseño computarizado para la publicidad','Composiciones de diseño computarizado en base a texto, imagen y color para producciones comunicativas y publicitarias.',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',2,'Historietas y murales sociales','Composición de historietas para la reflexión social y diseño de murales sociales para la comunidad, reivindicando valores y la despatriarcalización para la cultura de paz.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2 AND titulo='Edición digital de imagen';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes editan imágenes con programas digitales del contexto (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos los programas y aplicaciones para la edición de imagen (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante edita una imagen con un programa digital (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Logré editar la imagen? Valoramos la tecnología digital al servicio del arte. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la tecnología digital al servicio de la expresión artística.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce los programas y aplicaciones para la edición de imagen.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Edita una imagen con un programa digital.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Edición digital de imagen.','Programas y aplicaciones digitales aprovechadas a las artes visuales para la edición de imagen al alcance tecnológico del contexto.','integrada',6,'tecnologicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2 AND titulo='Edición de video';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes editan un video corto con herramientas del contexto (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos las herramientas y el proceso de edición de video (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante edita un video corto sobre un tema comunitario (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Logré editar el video? Valoramos el audiovisual como medio de expresión comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el audiovisual como medio de expresión comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las herramientas y el proceso de edición de video.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Edita un video corto sobre un tema comunitario.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Edición de video.','Edición de video al alcance tecnológico del contexto para las producciones audiovisuales comunitarias.','integrada',6,'tecnologicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2 AND titulo='Diseño computarizado para la publicidad';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes componen piezas publicitarias con diseño computarizado (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos el diseño computarizado en base a texto, imagen y color (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante diseña una pieza publicitaria sobre un tema comunitario (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Compuse bien la pieza? Valoramos el diseño digital como comunicación social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el diseño digital como medio de comunicación social.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce el diseño computarizado de texto, imagen y color.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña una pieza publicitaria sobre un tema comunitario.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Diseño computarizado para la publicidad.','Composiciones de diseño computarizado en base a texto, imagen y color para producciones comunicativas y publicitarias.','integrada',6,'tecnologicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=2 AND titulo='Historietas y murales sociales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes crean historietas y bocetos de murales con mensaje social (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la historieta y el mural social como medios de reflexión (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante crea una historieta o boceto de mural con mensaje social (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Mi obra invita a reflexionar? Valoramos el arte como promotor de la cultura de paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Asume el arte como promotor de valores y la cultura de paz.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce la historieta y el mural social como medios de reflexión.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Crea una historieta o boceto de mural con mensaje social.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Historietas y murales sociales.','Composición de historietas para la reflexión social y diseño de murales sociales para la comunidad, reivindicando valores y la despatriarcalización para la cultura de paz.','creativa',6,'mixto','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Artes Plásticas y Visuales 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='6°' AND c.trimestre=2;
