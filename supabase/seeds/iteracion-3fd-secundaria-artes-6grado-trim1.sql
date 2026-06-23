-- ITERACIÓN 3fd — Secundaria · Artes Plásticas y Visuales · 6° · T1
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Dibujo arquitectónico
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','6°',1,1,'Creamos proyectos aplicados a la comunidad mediante el dibujo arquitectónico, las estructuras y normas de diseño y la tecnología arquitectónica, para responder a las necesidades de la vida comunitaria.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Artes Plásticas y Visuales','6°',1,1,'Aplicamos las nociones del dibujo arquitectónico para representar planos y proyectos que beneficien a la comunidad.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','6°',1,'Introducción al dibujo arquitectónico','Introducción al dibujo arquitectónico. Técnicas de estudio, glosario e investigación de las artes plásticas y visuales para el año de escolaridad.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',1,'Proyecto arquitectónico para la comunidad','Análisis del entorno y propuestas creativas de proyecto arquitectónico para la vida y la comunidad.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',1,'Estructuras y normas de diseño arquitectónico','Estructuras y normas establecidas de diseño arquitectónico para la representación de proyectos.',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',1,'Tecnología arquitectónica y planos','Tecnología arquitectónica aplicada y representación de planos para proyectos de la comunidad.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1 AND titulo='Introducción al dibujo arquitectónico';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes exploran las nociones y herramientas del dibujo arquitectónico (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la introducción al dibujo arquitectónico y su glosario (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora un glosario y un primer ejercicio de dibujo arquitectónico (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Comprendí el dibujo arquitectónico? Valoramos el dibujo arquitectónico como proyección de la vida comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el dibujo arquitectónico como proyección de la vida comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las nociones y herramientas del dibujo arquitectónico.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un primer ejercicio de dibujo arquitectónico.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Introducción al dibujo arquitectónico.','Introducción al dibujo arquitectónico. Técnicas de estudio, glosario e investigación de las artes plásticas y visuales para el año de escolaridad.','productiva',6,'basicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1 AND titulo='Proyecto arquitectónico para la comunidad';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes analizan el entorno y proponen un proyecto arquitectónico comunitario (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos el proceso de un proyecto arquitectónico para la comunidad (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante propone el boceto de un proyecto arquitectónico para su comunidad (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Mi proyecto responde a una necesidad? Valoramos la arquitectura al servicio de la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la arquitectura como respuesta a las necesidades de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce el proceso de un proyecto arquitectónico comunitario.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Propone el boceto de un proyecto arquitectónico para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Proyecto arquitectónico para la comunidad.','Análisis del entorno y propuestas creativas de proyecto arquitectónico para la vida y la comunidad.','investigativa',6,'basicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1 AND titulo='Estructuras y normas de diseño arquitectónico';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes aplican las normas de diseño en la representación de estructuras (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos las estructuras y normas de diseño arquitectónico (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora un plano aplicando las normas de diseño (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Apliqué las normas de diseño? Valoramos la normalización en el diseño arquitectónico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la normalización en el diseño arquitectónico.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las estructuras y normas de diseño arquitectónico.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un plano aplicando las normas de diseño.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Estructuras y normas de diseño arquitectónico.','Estructuras y normas establecidas de diseño arquitectónico para la representación de proyectos.','productiva',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=1 AND titulo='Tecnología arquitectónica y planos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes representan planos con apoyo de la tecnología arquitectónica (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la tecnología arquitectónica y la representación de planos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora un plano de un proyecto comunitario (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Representé bien el plano? Valoramos la tecnología arquitectónica para la vida comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la tecnología arquitectónica para la vida comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce la tecnología arquitectónica y la representación de planos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un plano de un proyecto comunitario.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Tecnología arquitectónica y representación de planos.','Tecnología arquitectónica aplicada y representación de planos para proyectos de la comunidad.','integrada',6,'tecnologicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Artes Plásticas y Visuales 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='6°' AND c.trimestre=1;
