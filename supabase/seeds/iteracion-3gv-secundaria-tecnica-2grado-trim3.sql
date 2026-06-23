-- ITERACIÓN 3gv — Secundaria · Técnica Tecnológica General · 2° · T3
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Contabilidad, derechos del consumidor y robótica
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Técnica Tecnológica General','2°',3,1,'Aplicamos la contabilidad y los servicios financieros, conocemos los derechos del consumidor e iniciamos la robótica, para producir objetos tecnológicos automatizados.',1,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Técnica Tecnológica General','2°',3,1,'Aplicamos el ciclo contable, los servicios financieros, la Ley 453 y la programación de robótica para la producción del contexto.',2,ARRAY['Educación para la producción','Educación en convivencia con la naturaleza y salud comunitaria'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Técnica Tecnológica General','2°',3,'Contabilidad aplicada a unidades productivas','La contabilidad como técnica y ciencia, sus elementos (activo, pasivo, patrimonio, ingresos, egresos), la partida doble y el ciclo contable (libro diario, mayor, balance).',1,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','2°',3,'Servicios financieros y economía comunitaria','Exportaciones e importaciones, divisas y tipo de cambio, servicios financieros (cuenta de ahorro, corriente, créditos, inversiones, seguros) y la economía comunitaria ancestral.',2,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','2°',3,'Derechos de usuarios y consumidores','Ley Nro. 453, Ley General de los derechos de las usuarias y los usuarios, las consumidoras y los consumidores, y los organismos de defensa del consumidor.',3,6,'Educación para la producción',''),
('Secundaria','Técnica Tecnológica General','2°',3,'Taller de robótica','Introducción a la robótica, programación, programas y aplicaciones simuladores de robótica y proyectos de robótica.',4,6,'Educación para la producción','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3 AND titulo='Contabilidad aplicada a unidades productivas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes registran operaciones en un ciclo contable básico (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la contabilidad, la partida doble y el ciclo contable (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora un libro contable de una actividad productiva del contexto (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Registré las operaciones? Valoramos la contabilidad en las unidades productivas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora la contabilidad como base de la gestión productiva.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce los elementos de la contabilidad, la partida doble y el ciclo contable.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora un libro contable de una actividad productiva del contexto.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Contabilidad aplicada a unidades productivas.','La contabilidad como técnica y ciencia, sus elementos (activo, pasivo, patrimonio, ingresos, egresos), la partida doble y el ciclo contable (libro diario, mayor, balance).','integrada',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3 AND titulo='Servicios financieros y economía comunitaria';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes comparan los servicios financieros disponibles (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos los servicios financieros y la economía comunitaria ancestral (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora un cuadro comparativo de servicios financieros (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Conozco los servicios financieros? Valoramos la economía comunitaria y los servicios financieros. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora la economía comunitaria ancestral y los servicios financieros.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce las divisas, los servicios financieros y la economía comunitaria.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora un cuadro comparativo de servicios financieros.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Servicios financieros y economía comunitaria.','Exportaciones e importaciones, divisas y tipo de cambio, servicios financieros (cuenta de ahorro, corriente, créditos, inversiones, seguros) y la economía comunitaria ancestral.','integrada',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3 AND titulo='Derechos de usuarios y consumidores';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes identifican sus derechos como consumidores (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la Ley 453 y los organismos de defensa del consumidor (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante elabora material multimedia sobre los derechos del consumidor (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Conozco mis derechos? Valoramos los derechos de las consumidoras y los consumidores. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Asume y difunde los derechos de las consumidoras y los consumidores.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce la Ley 453 y los organismos de defensa del consumidor.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Elabora material multimedia sobre los derechos del consumidor.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Derechos de usuarios y consumidores.','Ley Nro. 453, Ley General de los derechos de las usuarias y los usuarios, las consumidoras y los consumidores, y los organismos de defensa del consumidor.','investigativa',6,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Técnica Tecnológica General' AND grado='2°' AND trimestre=3 AND titulo='Taller de robótica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Práctica','Los estudiantes programan y simulan un proyecto de robótica (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Teoría','Estudiamos la introducción a la robótica y la programación (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Producción','Cada estudiante desarrolla un proyecto de robótica con un simulador (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Técnica Tecnológica General','Valoración','Reflexionamos: ¿Programé el robot? Valoramos la robótica como producción tecnológica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SER','Valora la robótica como producción tecnológica propia.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','SABER','Reconoce la introducción a la robótica, la programación y los simuladores.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Técnica Tecnológica General','HACER','Desarrolla un proyecto de robótica con un simulador.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Taller de robótica.','Introducción a la robótica, programación, programas y aplicaciones simuladores de robótica y proyectos de robótica.','productiva',6,'tecnologicos','bs_0_10',12,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Técnica Tecnológica General 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Técnica Tecnológica General' AND c.grado='2°' AND c.trimestre=3;
