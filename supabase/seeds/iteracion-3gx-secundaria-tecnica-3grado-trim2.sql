-- ITERACIÓN 3gx — Secundaria · Técnica Tecnológica General · 3° · T2
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Proyectos productivos y entidades socioproductivas
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Técnica Tecnológica General','3°',2,1,'Elaboramos proyectos productivos comunitarios y conocemos las entidades socioproductivas, para responder a las demandas y necesidades del contexto.',1,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Técnica Tecnológica General','3°',2,1,'Aplicamos la estructura del proyecto productivo, el diagnóstico comunitario y la gestión de entidades para el desarrollo de la región.',2,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Técnica Tecnológica General','3°',2,'Elaboración de proyectos productivos comunitarios','El proyecto productivo comunitario, las formas de organización de la comunidad y la estructura básica del proyecto (título, localización, problema, objetivos, plan de acción, costos y presupuestos).',1,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','3°',2,'Diagnóstico comunitario','Diagnóstico comunitario y herramientas (lluvia de ideas, árbol de problemas, matriz FODA, diagrama causa-efecto, mapa parlante).',2,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','3°',2,'Gestión y establecimiento de entidades socioproductivas','Micro y pequeña empresa, formas de organización de entidades productivas, gestión de recursos y el establecimiento y formalización de una entidad productiva (SEPREC, Impuestos, CNS, AFP).',3,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','3°',2,'Taller de proyecto de vida','Proyecto de vida desde las potencialidades y vocaciones productivas de la región, considerando el cuidado de la Madre Tierra.',4,6,'Educación para la producción','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2 AND titulo='Elaboración de proyectos productivos comunitarios';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes elaboran la estructura de un proyecto productivo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la estructura básica de un proyecto productivo comunitario (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora un proyecto productivo comunitario para su contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Elaboré el proyecto? Valoramos el proyecto productivo como respuesta a las necesidades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora el proyecto productivo como respuesta a las necesidades del contexto.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce la estructura básica de un proyecto productivo comunitario.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora un proyecto productivo comunitario para su contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Elaboración de proyectos productivos comunitarios.','El proyecto productivo comunitario, las formas de organización de la comunidad y la estructura básica del proyecto (título, localización, problema, objetivos, plan de acción, costos y presupuestos).','productiva',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2 AND titulo='Diagnóstico comunitario';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes elaboran un diagnóstico comunitario con FODA (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos el diagnóstico comunitario y sus herramientas (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora un diagnóstico comunitario con árbol de problemas y FODA (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Diagnostiqué la realidad? Valoramos el diagnóstico como base del proyecto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora el diagnóstico comunitario como base del proyecto productivo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce las herramientas del diagnóstico comunitario (FODA, árbol de problemas).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora un diagnóstico comunitario con árbol de problemas y FODA.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Diagnóstico comunitario.','Diagnóstico comunitario y herramientas (lluvia de ideas, árbol de problemas, matriz FODA, diagrama causa-efecto, mapa parlante).','investigativa',6,'basicos','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2 AND titulo='Gestión y establecimiento de entidades socioproductivas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes diseñan la organización de una entidad socioproductiva (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos los tipos de entidades productivas, la gestión de recursos y la formalización (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora la propuesta de una entidad socioproductiva del contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Diseñé la entidad? Valoramos las entidades socioproductivas para el desarrollo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora las entidades socioproductivas para el desarrollo comunitario.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce los tipos de entidades productivas y su formalización.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora la propuesta de una entidad socioproductiva del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Gestión y establecimiento de entidades socioproductivas.','Micro y pequeña empresa, formas de organización de entidades productivas, gestión de recursos y el establecimiento y formalización de una entidad productiva (SEPREC, Impuestos, CNS, AFP).','integrada',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=2 AND titulo='Taller de proyecto de vida';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes elaboran su proyecto de vida productivo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos el proyecto de vida desde las vocaciones productivas de la región (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora su proyecto de vida orientado a una vocación productiva (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Definí mi proyecto de vida? Valoramos el proyecto de vida productivo y sostenible. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora su proyecto de vida desde las vocaciones productivas y el cuidado de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce el proyecto de vida desde las potencialidades productivas de la región.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora su proyecto de vida orientado a una vocación productiva.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Taller de proyecto de vida.','Proyecto de vida desde las potencialidades y vocaciones productivas de la región, considerando el cuidado de la Madre Tierra.','creativa',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Técnica Tecnológica General 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Técnica Tecnológica General' AND c.grado='3°' AND c.trimestre=2;
