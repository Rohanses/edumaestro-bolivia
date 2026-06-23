-- ITERACIÓN 3gj — Secundaria · Educación Física y Deportes · 4° · T3
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Voleibol y gimnasia artística con equidad de género
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Física y Deportes','4°',3,1,'Desarrollamos la táctica del voleibol y las habilidades gimnásticas con aparatos, para la ejecución de acciones tácticas y motrices.',1,ARRAY['Educación en convivencia con la naturaleza y salud comunitaria','Educación en valores sociocomunitarios'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Física y Deportes','4°',3,1,'Aplicamos las estrategias de ataque y defensa del voleibol y la gimnasia con aparatos con equidad de género.',2,ARRAY['Educación en convivencia con la naturaleza y salud comunitaria','Educación en valores sociocomunitarios'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Física y Deportes','4°',3,'Voleibol: posiciones y estrategia','El sistema respiratorio y su intervención en la relajación; posiciones del voleibol y sus funciones; dril de estrategias de defensa del espacio propio; dril de ataque al espacio libre.',1,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','4°',3,'Voleibol: reglamento y juego','Reglamento básico en juegos de aplicación y juegos tradicionales orientados al voleibol.',2,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','4°',3,'Gimnasia artística: aparatos y acrobacia','Ejercicios para fortalecer músculos dorsales y lumbares; habilidades gimnásticas con aparatos y acrobacia; gimnasia rítmica con elementos.',3,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','4°',3,'Gimnasia artística: normas y juegos','Normas básicas de gimnasia acrobática y gimnasia rítmica; juegos de habilidades gimnásticas y juegos tradicionales orientados a la gimnasia.',4,6,'Educación en convivencia con la naturaleza y salud comunitaria','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3 AND titulo='Voleibol: posiciones y estrategia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes aplican posiciones y estrategias de ataque y defensa (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos las posiciones, funciones y estrategias del voleibol (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante participa en un juego aplicando estrategias de voleibol (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Cumplí mi posición? Valoramos la estrategia y el juego colectivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora la estrategia y el juego colectivo en el voleibol.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las posiciones, funciones y estrategias del voleibol.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Participa en un juego aplicando estrategias de voleibol.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Voleibol: posiciones y estrategia.','El sistema respiratorio y su intervención en la relajación; posiciones del voleibol y sus funciones; dril de estrategias de defensa del espacio propio; dril de ataque al espacio libre.','integrada',6,'basicos','bs_0_10',9,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3 AND titulo='Voleibol: reglamento y juego';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes aplican el reglamento en juegos de voleibol (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos el reglamento del voleibol y los juegos tradicionales (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante participa en un juego reglamentado de voleibol (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Apliqué las reglas? Valoramos el trabajo colectivo en el voleibol. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora el trabajo colectivo y el respeto a las reglas.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce el reglamento del voleibol y los juegos tradicionales.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Participa en un juego reglamentado de voleibol.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Voleibol: reglamento y juego.','Reglamento básico en juegos de aplicación y juegos tradicionales orientados al voleibol.','integrada',6,'basicos','bs_0_10',10,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3 AND titulo='Gimnasia artística: aparatos y acrobacia';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes ejecutan habilidades con aparatos y acrobacia (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos las habilidades con aparatos, la acrobacia y la gimnasia rítmica (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante ejecuta una rutina con aparatos o acrobacia (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Logré la habilidad? Valoramos la gimnasia con aparatos y el fortalecimiento corporal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora la gimnasia con aparatos y el fortalecimiento corporal.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las habilidades con aparatos, la acrobacia y la rítmica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una rutina con aparatos o acrobacia.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Gimnasia artística: aparatos y acrobacia.','Ejercicios para fortalecer músculos dorsales y lumbares; habilidades gimnásticas con aparatos y acrobacia; gimnasia rítmica con elementos.','creativa',6,'basicos','bs_0_10',11,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3 AND titulo='Gimnasia artística: normas y juegos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes participan en juegos de habilidades gimnásticas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos las normas básicas de la gimnasia acrobática y rítmica (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante participa en un juego de habilidades gimnásticas (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Respeté las normas? Valoramos la gimnasia recreativa en comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora la gimnasia recreativa y el juego en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las normas básicas de la gimnasia acrobática y rítmica.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Participa en un juego de habilidades gimnásticas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Gimnasia artística: normas y juegos.','Normas básicas de gimnasia acrobática y gimnasia rítmica; juegos de habilidades gimnásticas y juegos tradicionales orientados a la gimnasia.','ludica',6,'basicos','bs_0_10',12,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Física y Deportes 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Física y Deportes' AND c.grado='4°' AND c.trimestre=3;
