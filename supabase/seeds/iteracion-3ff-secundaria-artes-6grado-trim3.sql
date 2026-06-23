-- ITERACIÓN 3ff — Secundaria · Artes Plásticas y Visuales · 6° · T3
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Historia contemporánea del arte y orientación profesional
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','6°',3,1,'Analizamos las corrientes artísticas contemporáneas mediante los Ismos, la arquitectura moderna y las expresiones del país y el mundo, para fortalecer la identidad cultural y orientar nuestra vocación.',1,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Artes Plásticas y Visuales','6°',3,1,'Identificamos las corrientes pictóricas y el perfil profesional artístico para optar por una carrera según nuestra identidad personal.',2,ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la producción'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Artes Plásticas y Visuales','6°',3,'Historia del arte: Los Ismos','Historia del arte "Los Ismos": principales corrientes artísticas contemporáneas y sus características.',1,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',3,'Corrientes pictóricas universales','Características más sobresalientes de las corrientes pictóricas en la historia universal, complementadas con expresiones del país.',2,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',3,'Arquitectura moderna y contemporánea','Historia de la arquitectura moderna y contemporánea y sus obras más destacadas.',3,6,'Educación intracultural, intercultural y plurilingüe',''),
('Secundaria','Artes Plásticas y Visuales','6°',3,'Carreras y especialización artística','Carreras de formación y especialización artística; identificación del perfil profesional del estudiante egresado para optar una carrera según su identidad personal.',4,6,'Educación intracultural, intercultural y plurilingüe','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3 AND titulo='Historia del arte: Los Ismos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes describen las características de los Ismos del arte (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la historia del arte de los Ismos contemporáneos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una lámina sobre una corriente de los Ismos (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Distinguí los Ismos? Valoramos las corrientes contemporáneas del arte. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora las corrientes contemporáneas del arte como expresión de su época.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las características de los Ismos del arte.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una lámina sobre una corriente de los Ismos.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Historia del arte: Los Ismos.','Historia del arte "Los Ismos": principales corrientes artísticas contemporáneas y sus características.','cultural',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3 AND titulo='Corrientes pictóricas universales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes comparan corrientes pictóricas universales y nacionales (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos las corrientes pictóricas de la historia universal (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora un cuadro comparativo de corrientes pictóricas (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Comprendí las corrientes pictóricas? Valoramos el diálogo entre el arte universal y el nacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el diálogo entre el arte universal y el nacional.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las corrientes pictóricas de la historia universal.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora un cuadro comparativo de corrientes pictóricas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Corrientes pictóricas universales.','Características más sobresalientes de las corrientes pictóricas en la historia universal, complementadas con expresiones del país.','cultural',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3 AND titulo='Arquitectura moderna y contemporánea';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes identifican obras de la arquitectura moderna y contemporánea (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos la historia de la arquitectura moderna y contemporánea (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora una ficha de una obra arquitectónica destacada (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Reconozco la arquitectura moderna? Valoramos la arquitectura como expresión de su tiempo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora la arquitectura moderna y contemporánea como expresión de su tiempo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce la arquitectura moderna y contemporánea y sus obras.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora una ficha de una obra arquitectónica destacada.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Arquitectura moderna y contemporánea.','Historia de la arquitectura moderna y contemporánea y sus obras más destacadas.','cultural',6,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Artes Plásticas y Visuales' AND grado='6°' AND trimestre=3 AND titulo='Carreras y especialización artística';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Práctica','Los estudiantes exploran las carreras de formación artística según su vocación (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Teoría','Estudiamos las carreras y la especialización artística y el perfil profesional (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Producción','Cada estudiante elabora su perfil vocacional orientado a una carrera artística (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Artes Plásticas y Visuales','Valoración','Reflexionamos: ¿Identifiqué mi vocación? Valoramos el arte como proyecto de vida profesional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SER','Valora el arte como posible proyecto de vida profesional.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','SABER','Reconoce las carreras de formación y especialización artística.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Artes Plásticas y Visuales','HACER','Elabora su perfil vocacional orientado a una carrera artística.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Carreras y especialización artística.','Carreras de formación y especialización artística; identificación del perfil profesional del estudiante egresado para optar una carrera según su identidad personal.','investigativa',6,'basicos','bs_0_10',12,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Artes Plásticas y Visuales 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Artes Plásticas y Visuales' AND c.grado='6°' AND c.trimestre=3;
