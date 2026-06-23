-- ITERACIÓN 3ga — Secundaria · Educación Física y Deportes · 1° · T3
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Voleibol y gimnasia artística con equidad de género
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Física y Deportes','1°',3,1,'Desarrollamos los fundamentos del voleibol y la gimnasia artística mediante la técnica, las normas y los juegos, para la expresión motriz y el trabajo en equipo.',1,ARRAY['Educación en convivencia con la naturaleza y salud comunitaria','Educación en valores sociocomunitarios'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Física y Deportes','1°',3,1,'Aplicamos los fundamentos del voleibol y las habilidades gimnásticas con equidad de género para la práctica deportiva y recreativa.',2,ARRAY['Educación en convivencia con la naturaleza y salud comunitaria','Educación en valores sociocomunitarios'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Física y Deportes','1°',3,'Voleibol: técnica básica','Ejercicios de relajación para la salud física y mental; voleo (digitación), defensa baja (antebrazo), saques y recepciones.',1,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','1°',3,'Voleibol: reglamento y juego','Reglamento básico en juegos de aplicación y juegos tradicionales orientados al voleibol.',2,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','1°',3,'Gimnasia artística: habilidades de suelo','Importancia de la postura corporal; habilidades gimnásticas de suelo (volteos en A, V y C) y habilidades de gimnasia rítmica.',3,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','1°',3,'Gimnasia artística: normas y juegos','Normas básicas de gimnasia de suelo y gimnasia rítmica; juegos de habilidades gimnásticas combinadas y juegos tradicionales orientados a la gimnasia.',4,6,'Educación en convivencia con la naturaleza y salud comunitaria','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3 AND titulo='Voleibol: técnica básica';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes practican voleo, defensa baja y saques (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos los fundamentos técnicos del voleibol y la relajación (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante ejecuta un circuito técnico de voleibol (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Dominé el voleo? Valoramos el voleibol como práctica deportiva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora el voleibol como práctica deportiva y recreativa.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce los fundamentos técnicos del voleibol (voleo, defensa, saque).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Ejecuta un circuito técnico de voleibol.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Voleibol: técnica básica.','Ejercicios de relajación para la salud física y mental; voleo (digitación), defensa baja (antebrazo), saques y recepciones.','productiva',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3 AND titulo='Voleibol: reglamento y juego';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes aplican el reglamento en juegos de aplicación de voleibol (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos el reglamento básico del voleibol y los juegos tradicionales (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante participa en un juego reglamentado de voleibol (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Apliqué las reglas? Valoramos el trabajo en equipo en el voleibol. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora el trabajo en equipo y el respeto a las reglas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce el reglamento básico del voleibol y los juegos tradicionales.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Participa en un juego reglamentado de voleibol.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Voleibol: reglamento y juego.','Reglamento básico en juegos de aplicación y juegos tradicionales orientados al voleibol.','integrada',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3 AND titulo='Gimnasia artística: habilidades de suelo';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes ejecutan volteos y habilidades de suelo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos las habilidades gimnásticas de suelo y la postura corporal (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante ejecuta una secuencia de habilidades de suelo (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Logré los volteos? Valoramos la gimnasia como expresión motriz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora la gimnasia como expresión motriz y control corporal.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las habilidades de suelo (volteos en A, V y C) y la postura.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una secuencia de habilidades de suelo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Gimnasia artística: habilidades de suelo.','Importancia de la postura corporal; habilidades gimnásticas de suelo (volteos en A, V y C) y habilidades de gimnasia rítmica.','creativa',6,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3 AND titulo='Gimnasia artística: normas y juegos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes participan en juegos de habilidades gimnásticas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos las normas básicas de la gimnasia de suelo y rítmica (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante participa en un juego de habilidades gimnásticas combinadas (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Respeté las normas? Valoramos la gimnasia recreativa en comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora la gimnasia recreativa y el juego en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las normas básicas de la gimnasia de suelo y rítmica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Participa en un juego de habilidades gimnásticas combinadas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Gimnasia artística: normas y juegos.','Normas básicas de gimnasia de suelo y gimnasia rítmica; juegos de habilidades gimnásticas combinadas y juegos tradicionales orientados a la gimnasia.','ludica',6,'basicos','bs_0_10',12,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Física y Deportes 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Física y Deportes' AND c.grado='1°' AND c.trimestre=3;
