-- ITERACIÓN 3fa — Secundaria · Artes Plásticas y Visuales · 5° · T1
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Geometría descriptiva y diseño editorial
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','5°',1,1,'Representamos objetos tridimensionales mediante la geometría descriptiva, los sistemas de proyección y el diseño editorial, para comprender el entorno y crear producciones publicitarias.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Artes Plásticas y Visuales','5°',1,1,'Aplicamos las proyecciones y el diseño editorial para implementar formas comunicativas e impresas en la comunidad.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','5°',1,'Geometría descriptiva: proyecciones','Geometría descriptiva: proyecciones, como representación gráfica de objetos tridimensionales. Técnicas de estudio y glosario del área.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','5°',1,'Sistema diédrico y triédrico','Sistema diédrico y triédrico para la representación gráfica de objetos tridimensionales.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','5°',1,'Diseño editorial','Diseño editorial: afiche, dípticos, trípticos y revista (partes y secciones).',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','5°',1,'Papelería y pirograbado','Producción de papelería y diseño editorial; pirograbado como técnica de impresión.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1 AND titulo='Geometría descriptiva: proyecciones';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes representan objetos mediante proyecciones (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la geometría descriptiva y las proyecciones (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una lámina de proyecciones de un objeto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Apliqué bien las proyecciones? Valoramos la geometría descriptiva en la representación técnica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la geometría descriptiva en la representación técnica.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce la geometría descriptiva y las proyecciones.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una lámina de proyecciones de un objeto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Geometría descriptiva: proyecciones.','Geometría descriptiva: proyecciones, como representación gráfica de objetos tridimensionales. Técnicas de estudio y glosario del área.','productiva',6,'basicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1 AND titulo='Sistema diédrico y triédrico';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes representan objetos en los sistemas diédrico y triédrico (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos el sistema diédrico y triédrico (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una lámina en sistema diédrico (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Comprendí el sistema diédrico? Valoramos los sistemas de representación en el dibujo técnico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora los sistemas de representación en el dibujo técnico.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce el sistema diédrico y triédrico.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una lámina en sistema diédrico.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Sistema diédrico y triédrico.','Sistema diédrico y triédrico para la representación gráfica de objetos tridimensionales.','productiva',6,'basicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1 AND titulo='Diseño editorial';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes diseñan afiches, dípticos y trípticos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos el diseño editorial y sus partes y secciones (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante diseña un díptico o tríptico sobre un tema comunitario (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Organicé bien el diseño editorial? Valoramos el diseño editorial como medio de comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el diseño editorial como medio de comunicación comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce el diseño editorial (afiche, díptico, tríptico, revista).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Diseña un díptico o tríptico sobre un tema comunitario.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Diseño editorial.','Diseño editorial: afiche, dípticos, trípticos y revista (partes y secciones).','integrada',6,'tecnologicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='5°' AND trimestre=1 AND titulo='Papelería y pirograbado';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes producen papelería y aplican el pirograbado (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la producción de papelería y la técnica del pirograbado (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una pieza de papelería o un pirograbado (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Logré la producción? Valoramos las técnicas de impresión como emprendimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora las técnicas de impresión como oportunidad de emprendimiento.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce la producción de papelería y el pirograbado.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una pieza de papelería o un pirograbado.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Papelería y pirograbado.','Producción de papelería y diseño editorial; pirograbado como técnica de impresión.','productiva',6,'mixto','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Artes Plásticas y Visuales 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='5°' AND c.trimestre=1;
