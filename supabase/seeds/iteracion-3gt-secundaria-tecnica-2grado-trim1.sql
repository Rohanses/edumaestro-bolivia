-- ITERACIÓN 3gt — Secundaria · Técnica Tecnológica General · 2° · T1
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Educación digital y economía
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Técnica Tecnológica General','2°',1,1,'Practicamos el uso seguro de las TIC y comprendemos el sistema económico, para una ciudadanía digital responsable y el desarrollo económico del país.',1,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Técnica Tecnológica General','2°',1,1,'Aplicamos la ciudadanía digital, la ciberseguridad y los conceptos económicos del mercado para la vida productiva.',2,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Técnica Tecnológica General','2°',1,'Educación digital y ciudadanía digital','Tecnologías de la información y la comunicación, entornos digitales, internet y redes sociales, recursos digitales en educación y ciudadanía digital.',1,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','2°',1,'Ciberseguridad y delitos cibernéticos','Ciberseguridad, delitos cibernéticos y prevención de la violencia digital.',2,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','2°',1,'Introducción a la economía','Introducción a la economía, sistemas económicos, economía plural y sectores de la economía.',3,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','2°',1,'Mercado, oferta y demanda','El intercambio de bienes y servicios, el mercado, la oferta y la demanda, los tipos de mercado y el comercio nacional e internacional.',4,6,'Educación para la producción','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1 AND titulo='Educación digital y ciudadanía digital';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes aplican prácticas de ciudadanía digital en entornos digitales (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos las TIC, los entornos digitales y la ciudadanía digital (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora material multimedia sobre ciudadanía digital (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Soy un ciudadano digital responsable? Valoramos la ciudadanía digital responsable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Asume prácticas de ciudadanía digital responsable.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce las TIC, los entornos digitales y la ciudadanía digital.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora material multimedia sobre ciudadanía digital.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Educación digital y ciudadanía digital.','Tecnologías de la información y la comunicación, entornos digitales, internet y redes sociales, recursos digitales en educación y ciudadanía digital.','integrada',6,'tecnologicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1 AND titulo='Ciberseguridad y delitos cibernéticos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes identifican riesgos digitales y medidas de ciberseguridad (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la ciberseguridad, los delitos cibernéticos y su prevención (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora una guía de prevención de delitos cibernéticos (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Sé protegerme en línea? Valoramos la prevención de los delitos cibernéticos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Asume la prevención de la violencia y los delitos cibernéticos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce la ciberseguridad y los delitos cibernéticos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora una guía de prevención de delitos cibernéticos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Ciberseguridad y delitos cibernéticos.','Ciberseguridad, delitos cibernéticos y prevención de la violencia digital.','investigativa',6,'tecnologicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1 AND titulo='Introducción a la economía';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes analizan los sistemas económicos y la economía plural (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la economía, los sistemas económicos y la economía plural (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora un esquema de los sectores de la economía (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Comprendí la economía? Valoramos la economía como base del desarrollo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora la economía como base del desarrollo del país.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce los sistemas económicos, la economía plural y sus sectores.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora un esquema de los sectores de la economía.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Introducción a la economía.','Introducción a la economía, sistemas económicos, economía plural y sectores de la economía.','integrada',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=1 AND titulo='Mercado, oferta y demanda';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes analizan el mercado, la oferta y la demanda (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos el mercado, la oferta, la demanda y el comercio (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora un análisis de oferta y demanda de un producto del contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Comprendí el mercado? Valoramos el mercado y el intercambio justo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora el intercambio justo de bienes y servicios.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce el mercado, la oferta, la demanda y el comercio.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora un análisis de oferta y demanda de un producto del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Mercado, oferta y demanda.','El intercambio de bienes y servicios, el mercado, la oferta y la demanda, los tipos de mercado y el comercio nacional e internacional.','integrada',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Técnica Tecnológica General 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Técnica Tecnológica General' AND c.grado='2°' AND c.trimestre=1;
