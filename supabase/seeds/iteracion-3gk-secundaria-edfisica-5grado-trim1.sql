-- ITERACIÓN 3gk — Secundaria · Educación Física y Deportes · 5° · T1
-- FUENTE OFICIAL: Planes y Programas Secundaria 2023 (R.M. 1040/2022). Tema: Salud comunitaria, condición física y atletismo
-- 4 contenidos × 1 secuencia = 4 seqs · 16 momentos · 12 criterios.

INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Secundaria','Educación Física y Deportes','5°',1,1,'Interactuamos en equipo y cuidamos la salud mediante la prevención del doping, las capacidades físicas y el atletismo, para el disfrute de la actividad física.',1,ARRAY['Educación en convivencia con la naturaleza y salud comunitaria','Educación en valores sociocomunitarios'],'Variante A. Fuente: Planes y Programas Secundaria 2023.'),
('Secundaria','Educación Física y Deportes','5°',1,1,'Aplicamos las capacidades coordinativas y condicionales y las pruebas de atletismo con equidad de género, conociendo los efectos del doping.',2,ARRAY['Educación en convivencia con la naturaleza y salud comunitaria','Educación en valores sociocomunitarios'],'Variante B.');

INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas) VALUES
('Secundaria','Educación Física y Deportes','5°',1,'Salud comunitaria y prevención del doping','Prevención ante el consumo de drogas y sus complicaciones a largo plazo; el doping y sus consecuencias. Medidas biométricas - IMC y test funcionales.',1,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','5°',1,'Capacidades coordinativas','Capacidades coordinativas: orientación, equilibrio, ritmo, reacción, diferenciación, sincronización, cambio y relajación.',2,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','5°',1,'Capacidades condicionales','Capacidades condicionales: fuerza, resistencia, velocidad y flexibilidad.',3,6,'Educación en convivencia con la naturaleza y salud comunitaria',''),
('Secundaria','Educación Física y Deportes','5°',1,'Atletismo con equidad de género','Efectos de la resistencia aeróbica y anaeróbica (pulmones-corazón); pruebas de pista (carreras de vallas, 3000m); pruebas de campo (lanzamientos de disco y jabalina); reglamento básico y juegos tradicionales.',4,6,'Educación en convivencia con la naturaleza y salud comunitaria','');

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='5°' AND trimestre=1 AND titulo='Salud comunitaria y prevención del doping';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes analizan las consecuencias del doping y las drogas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos la prevención de drogas a largo plazo y el doping (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante elabora un informe sobre el doping y su ficha de IMC (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Conozco los riesgos del doping? Valoramos el deporte limpio y la salud a largo plazo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Asume el deporte limpio y el rechazo al doping.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las consecuencias del doping y el cálculo del IMC.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Elabora un informe sobre el doping y su ficha de IMC.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Salud comunitaria y prevención del doping.','Prevención ante el consumo de drogas y sus complicaciones a largo plazo; el doping y sus consecuencias. Medidas biométricas - IMC y test funcionales.','investigativa',6,'basicos','bs_0_10',1,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='5°' AND trimestre=1 AND titulo='Capacidades coordinativas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes ejercitan las capacidades coordinativas en circuitos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos las capacidades coordinativas (orientación, equilibrio, ritmo, reacción y otras) (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante ejecuta un circuito de capacidades coordinativas (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Mejoré mi coordinación? Valoramos la coordinación como base del movimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora la coordinación como base del movimiento saludable.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las capacidades coordinativas y su importancia.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Ejecuta un circuito de capacidades coordinativas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Capacidades coordinativas.','Capacidades coordinativas: orientación, equilibrio, ritmo, reacción, diferenciación, sincronización, cambio y relajación.','productiva',6,'basicos','bs_0_10',2,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='5°' AND trimestre=1 AND titulo='Capacidades condicionales';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes ejercitan fuerza, resistencia, velocidad y flexibilidad (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos las capacidades condicionales y su entrenamiento (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante ejecuta una rutina de capacidades condicionales (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Mejoré mi condición física? Valoramos la condición física para la salud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora la condición física como base de la salud integral.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce las capacidades condicionales (fuerza, resistencia, velocidad, flexibilidad).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una rutina de capacidades condicionales.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Capacidades condicionales.','Capacidades condicionales: fuerza, resistencia, velocidad y flexibilidad.','productiva',6,'basicos','bs_0_10',3,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='5°' AND trimestre=1 AND titulo='Atletismo con equidad de género';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Práctica','Los estudiantes practican carreras de vallas, fondo y lanzamientos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Teoría','Estudiamos la resistencia aeróbica-anaeróbica y las pruebas de pista y campo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Producción','Cada estudiante participa en una competencia de atletismo con equidad de género (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Mejoré mi resistencia? Valoramos el atletismo y la salud cardiovascular. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SER','Valora el atletismo y la salud cardiovascular.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','SABER','Reconoce la resistencia aeróbica-anaeróbica y las pruebas de atletismo.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Secundaria','Educación Física y Deportes','HACER','Participa en una competencia de atletismo con equidad de género.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen) VALUES (v_cont_id,'Atletismo con equidad de género.','Efectos de la resistencia aeróbica y anaeróbica (pulmones-corazón); pruebas de pista (carreras de vallas, 3000m); pruebas de campo (lanzamientos de disco y jabalina); reglamento básico y juegos tradicionales.','ludica',6,'basicos','bs_0_10',4,v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
END $$;

SELECT 'Educación Física y Deportes 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Secundaria' AND c.area='Educación Física y Deportes' AND c.grado='5°' AND c.trimestre=1;
