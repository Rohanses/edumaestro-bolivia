-- ITERACIÓN 3gr — Secundaria · Técnica Tecnológica General · 1° · T2
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Herramientas, máquinas, objetos y dibujo técnico
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Técnica Tecnológica General','1°',2,1,'Comprendemos las herramientas, mecanismos y máquinas y analizamos objetos tecnológicos, para los procesos de producción del contexto.',1,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Técnica Tecnológica General','1°',2,1,'Aplicamos el dibujo técnico y el análisis de objetos tecnológicos para representar y comprender la producción.',2,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Técnica Tecnológica General','1°',2,'Herramientas, equipos y mecanismos','Herramientas, equipos y mecanismos básicos: mecanismos de transmisión y transformación de movimiento y mecanismos auxiliares.',1,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','1°',2,'Máquinas y estructura del robot','Las máquinas y su clasificación (simples y complejas, según utilidad y funcionamiento); la estructura del robot (sistema mecánico, eléctrico, de control y sensorial).',2,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','1°',2,'Lectura y análisis de objetos tecnológicos','Objetos tecnológicos simples y compuestos; análisis histórico-cultural, morfológico, estructural, funcional, tecnológico, económico y de impacto ambiental; despiece y ficha técnica.',3,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','1°',2,'Dibujo técnico aplicado a la producción I','Introducción y aplicaciones del dibujo técnico: rotulado, cuadro de referencia, caligrafía técnica y plegado de planos.',4,6,'Educación para la producción','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2 AND titulo='Herramientas, equipos y mecanismos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes identifican herramientas y mecanismos y su función (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos las herramientas, los equipos y los mecanismos básicos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora un esquema de mecanismos de transmisión de movimiento (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Reconozco los mecanismos? Valoramos las herramientas y mecanismos en la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora las herramientas y mecanismos en los procesos productivos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce las herramientas, equipos y mecanismos básicos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora un esquema de mecanismos de transmisión de movimiento.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Herramientas, equipos y mecanismos.','Herramientas, equipos y mecanismos básicos: mecanismos de transmisión y transformación de movimiento y mecanismos auxiliares.','productiva',6,'basicos','bs_0_10',5,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2 AND titulo='Máquinas y estructura del robot';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes construyen máquinas simples e identifican la estructura del robot (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la clasificación de las máquinas y la estructura del robot (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante construye una máquina simple con materiales del contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Construí una máquina simple? Valoramos las máquinas y la robótica en la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora las máquinas y la robótica como apoyo a la producción.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce la clasificación de las máquinas y la estructura del robot.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Construye una máquina simple con materiales del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Máquinas y estructura del robot.','Las máquinas y su clasificación (simples y complejas, según utilidad y funcionamiento); la estructura del robot (sistema mecánico, eléctrico, de control y sensorial).','productiva',6,'mixto','bs_0_10',6,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2 AND titulo='Lectura y análisis de objetos tecnológicos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes analizan un objeto tecnológico en sus diferentes dimensiones (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos los tipos de análisis de objetos tecnológicos y el despiece (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora una ficha técnica de un objeto tecnológico (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Analicé el objeto? Valoramos el análisis crítico de la tecnología. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora el análisis crítico de los objetos tecnológicos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce los tipos de análisis de objetos tecnológicos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora una ficha técnica de un objeto tecnológico.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Lectura y análisis de objetos tecnológicos.','Objetos tecnológicos simples y compuestos; análisis histórico-cultural, morfológico, estructural, funcional, tecnológico, económico y de impacto ambiental; despiece y ficha técnica.','investigativa',6,'basicos','bs_0_10',7,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='1°' AND trimestre=2 AND titulo='Dibujo técnico aplicado a la producción I';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes elaboran láminas de dibujo técnico con rotulado (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la introducción al dibujo técnico, el rotulado y la caligrafía técnica (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora una lámina de dibujo técnico aplicada a la producción (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Apliqué el dibujo técnico? Valoramos el dibujo técnico en los procesos productivos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora el dibujo técnico como lenguaje de la producción.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce la introducción al dibujo técnico, el rotulado y la caligrafía técnica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora una lámina de dibujo técnico aplicada a la producción.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Dibujo técnico aplicado a la producción I.','Introducción y aplicaciones del dibujo técnico: rotulado, cuadro de referencia, caligrafía técnica y plegado de planos.','productiva',6,'basicos','bs_0_10',8,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Técnica Tecnológica General 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Técnica Tecnológica General' AND c.grado='1°' AND c.trimestre=2;
