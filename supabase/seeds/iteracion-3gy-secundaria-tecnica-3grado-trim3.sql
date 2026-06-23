-- ITERACIÓN 3gy — Secundaria · Técnica Tecnológica General · 3° · T3
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Costos, emprendimiento, marketing y propiedad intelectual
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Técnica Tecnológica General','3°',3,1,'Analizamos los costos de producción y desarrollamos el emprendimiento, el marketing digital y la protección de la creación intelectual, para los emprendimientos productivos.',1,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Técnica Tecnológica General','3°',3,1,'Aplicamos el análisis de costos, las herramientas de marketing digital y el registro de la propiedad intelectual para los emprendimientos del contexto.',2,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Técnica Tecnológica General','3°',3,'Costos de producción','Costos de producción, de inversión, fijos, operativos y variables (directos e indirectos, materiales y mano de obra); análisis de costos, control de calidad e impacto de los procesos productivos.',1,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','3°',3,'Creatividad, innovación y emprendimiento','La creatividad e innovación, el emprendimiento, las cualidades de un emprendedor y los emprendimientos productivos.',2,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','3°',3,'Marketing digital para emprendimientos','El marketing y las herramientas de marketing digital para los emprendimientos productivos del contexto.',3,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','3°',3,'Registro y protección de la creación intelectual','El Servicio Nacional de Propiedad Intelectual (SENAPI), la protección intelectual y sus áreas (derecho de autor y propiedad industrial).',4,6,'Educación para la producción','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3 AND titulo='Costos de producción';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes calculan los costos de un proceso productivo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos los tipos de costos y el análisis de costos de producción (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora el cálculo de costos de un proceso productivo del contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Calculé los costos? Valoramos el análisis de costos en la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora el análisis de costos para la sostenibilidad productiva.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce los tipos de costos y el análisis de costos de producción.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora el cálculo de costos de un proceso productivo del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Costos de producción.','Costos de producción, de inversión, fijos, operativos y variables (directos e indirectos, materiales y mano de obra); análisis de costos, control de calidad e impacto de los procesos productivos.','integrada',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3 AND titulo='Creatividad, innovación y emprendimiento';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes proponen una idea de emprendimiento innovador (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la creatividad, la innovación y las cualidades del emprendedor (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora la propuesta de un emprendimiento productivo innovador (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Propuse una innovación? Valoramos la creatividad y el emprendimiento productivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora la creatividad y el emprendimiento como motor del desarrollo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce la creatividad, la innovación y las cualidades del emprendedor.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora la propuesta de un emprendimiento productivo innovador.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Creatividad, innovación y emprendimiento.','La creatividad e innovación, el emprendimiento, las cualidades de un emprendedor y los emprendimientos productivos.','creativa',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3 AND titulo='Marketing digital para emprendimientos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes diseñan una estrategia de marketing digital (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos el marketing y sus herramientas digitales para emprendimientos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora una campaña de marketing digital para un emprendimiento del contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Diseñé el marketing? Valoramos el marketing digital para los emprendimientos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora el marketing digital como apoyo a los emprendimientos productivos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce el marketing y las herramientas de marketing digital.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora una campaña de marketing digital para un emprendimiento del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Marketing digital para emprendimientos.','El marketing y las herramientas de marketing digital para los emprendimientos productivos del contexto.','productiva',6,'tecnologicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='3°' AND trimestre=3 AND titulo='Registro y protección de la creación intelectual';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes identifican cómo registrar una creación intelectual (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos el SENAPI y las áreas de la propiedad intelectual (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora la ficha de registro de una creación propia ante el SENAPI (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Sé proteger mi creación? Valoramos la protección de la creación intelectual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora la protección de la creación intelectual propia y de los demás.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce el SENAPI y las áreas de la propiedad intelectual.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora la ficha de registro de una creación propia ante el SENAPI.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Registro y protección de la creación intelectual.','El Servicio Nacional de Propiedad Intelectual (SENAPI), la protección intelectual y sus áreas (derecho de autor y propiedad industrial).','investigativa',6,'basicos','bs_0_10',12,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Técnica Tecnológica General 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Técnica Tecnológica General' AND c.grado='3°' AND c.trimestre=3;
