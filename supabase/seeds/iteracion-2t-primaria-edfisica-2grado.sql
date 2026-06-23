-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2t — Primaria · Educación Física y Deportes · 2° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia).
-- 9 contenidos (3 × 3 trimestres) × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Primaria','Educación Física y Deportes','2°',1,1,
 'Desarrollamos las habilidades motrices y la condición física mediante el reconocimiento del cuerpo, los juegos motores recreativos y la gimnasia educativa, para fortalecer la fuerza, la velocidad, la resistencia y la flexibilidad con hábitos de vida saludable.',
 1, ARRAY['Educación para la salud y la vida'], 'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Física y Deportes','2°',1,1,
 'Practicamos juegos recreativos y gimnasia educativa demostrando nuestras habilidades motrices y la lateralidad, con hábitos de higiene y alimentación que contribuyen al desarrollo integral de la salud.',
 2, ARRAY['Educación para la salud y la vida'], 'Variante B.'),
('Primaria','Educación Física y Deportes','2°',2,1,
 'Desarrollamos las habilidades pre-deportivas mediante la práctica del mini atletismo, el mini básquet y el mini voleibol con reglas básicas, para fortalecer la condición física y el trabajo en equipo.',
 1, ARRAY['Educación física, deportiva y recreativa'], 'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Física y Deportes','2°',2,1,
 'Practicamos juegos pre-deportivos de atletismo, básquet y voleibol valorando los hábitos de consumo de alimentos para el desarrollo físico.',
 2, ARRAY['Educación física, deportiva y recreativa'], 'Variante B.'),
('Primaria','Educación Física y Deportes','2°',3,1,
 'Desarrollamos las habilidades deportivas mediante la práctica del fútbol (mini fútbol), los deportes individuales y el ajedrez, para fortalecer la coordinación, el pensamiento estratégico y la convivencia.',
 1, ARRAY['Educación física, deportiva y recreativa'], 'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Física y Deportes','2°',3,1,
 'Practicamos el mini fútbol, el tenis de mesa, la natación y el ajedrez con reglas básicas, valorando el juego limpio y el respeto a las y los compañeros.',
 2, ARRAY['Educación física, deportiva y recreativa'], 'Variante B.');

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Primaria','Educación Física y Deportes','2°',1,
 'Las medidas de mi cuerpo y la condición física',
 'Medidas antropométricas (peso y talla) e índice de masa corporal; detección de alteraciones posturales. Hábitos de higiene. Capacidades físicas básicas: fuerza, velocidad, resistencia y flexibilidad.',
 1, 3, 'Educación para la salud y la vida', ''),
('Primaria','Educación Física y Deportes','2°',1,
 'Juegos motores y habilidades básicas',
 'Juegos motores, tradicionales y populares en actividades recreativas. Desarrollo de las habilidades motrices básicas, la coordinación y la lateralidad a través del juego.',
 2, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','2°',1,
 'Gimnasia educativa: formaciones y desplazamientos',
 'Gimnasia educativa: procedimientos organizativos y formaciones (filas, columnas, círculos). Desplazamientos, calentamiento y cuidado del cuerpo.',
 3, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','2°',2,
 'Mini atletismo: arrancada, carreras y relevos',
 'Ejercicios de atletismo (mini atletismo): arrancada, pasos normales y transitorios, carrera de rendimiento de 30 a 50 m y carrera de relevo con reglas específicas.',
 1, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','2°',2,
 'Mini básquet: juegos pre-deportivos',
 'Mini básquet: juegos pre-deportivos individuales y grupales (pase, bote, lanzamiento). Hábitos del consumo de alimentos que contribuyen al desarrollo físico.',
 2, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','2°',2,
 'Mini voleibol: digitación y antebrazo',
 'Mini voleibol: el voleo por arriba (digitación) y el voleo por abajo (antebrazo) como juegos pre-deportivos, con reglas básicas y trabajo en equipo.',
 3, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','2°',3,
 'Mini fútbol: pase, recepción y conducción',
 'Fútbol (mini fútbol): el pase, la recepción y la conducción del balón con reglas básicas de juego, el juego limpio y la cooperación.',
 1, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','2°',3,
 'Deportes individuales: tenis de mesa y natación',
 'Deportes individuales: el tenis de mesa (simples, dobles y mixtos) y la natación. Habilidades básicas, reglas elementales y cuidado del cuerpo.',
 2, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','2°',3,
 'Ajedrez: tablero, piezas y reglas',
 'Deportes de mesa: el ajedrez. El tablero y las piezas, sus reglas básicas y movimientos. Desarrollo de la concentración y el pensamiento estratégico.',
 3, 3, 'Educación física, deportiva y recreativa', '');

-- ── T1 SEQ 1 · "Mi cuerpo en forma" ─────────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1 AND titulo='Las medidas de mi cuerpo y la condición física';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Nos medimos y pesamos con ayuda del maestro y hacemos pequeños retos de fuerza, velocidad, resistencia y flexibilidad (saltar, correr, estirarnos). Sentimos cómo responde nuestro cuerpo. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Aprendemos qué son el PESO y la TALLA, los hábitos de HIGIENE y las CAPACIDADES FÍSICAS básicas: FUERZA, VELOCIDAD, RESISTENCIA y FLEXIBILIDAD, y para qué nos sirven. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','Cada estudiante registra su peso y talla en una ficha y, en un circuito por estaciones, prueba un ejercicio de cada capacidad física, anotando cuál le resultó más fácil. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Cómo está mi cuerpo? ¿Qué capacidad física debo mejorar? ¿Por qué cuidar la higiene? Valoramos el cuidado del cuerpo y el ejercicio para la salud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Valora el cuidado del cuerpo y el ejercicio físico para la salud y practica hábitos de higiene.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce las medidas de su cuerpo y las capacidades físicas básicas (fuerza, velocidad, resistencia, flexibilidad).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Registra su peso y talla y ejecuta ejercicios de las distintas capacidades físicas en un circuito.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Mi cuerpo en forma', 'Reconocimiento de las medidas del cuerpo y las capacidades físicas básicas con un circuito por estaciones.', 'investigativa', 4, 'basicos', 'bs_0_10', 3, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T1 SEQ 2 · "Juegos para moverme mejor" ──────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1 AND titulo='Juegos motores y habilidades básicas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Jugamos juegos motores tradicionales y populares corriendo, saltando, lanzando y atrapando, combinando movimientos. Compartimos juegos que conocemos en casa. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Reconocemos las HABILIDADES MOTRICES (correr, saltar, lanzar, atrapar, girar), la COORDINACIÓN y la LATERALIDAD que ponemos en juego, y el valor de los juegos de nuestra cultura. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','En grupos, los estudiantes crean o adaptan un juego motor con sus reglas, lo enseñan y lo dirigen para sus compañeros. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Qué habilidades mejoré? ¿Jugué respetando las reglas y a mis compañeros? Valoramos los juegos tradicionales, la coordinación y la convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Valora los juegos tradicionales y respeta las reglas y a sus compañeros al jugar.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce las habilidades motrices, la coordinación y la lateralidad en los juegos motores.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Practica, crea y dirige un juego motor aplicando habilidades motrices básicas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Juegos para moverme mejor', 'Práctica y creación de juegos motores tradicionales para desarrollar las habilidades motrices y la lateralidad.', 'ludica', 4, 'basicos', 'bs_0_10', 4, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T1 SEQ 3 · "Gimnasia: orden y movimiento" ───────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=1 AND titulo='Gimnasia educativa: formaciones y desplazamientos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Hacemos un calentamiento y practicamos formaciones (filas, columnas, círculos) y desplazamientos siguiendo las indicaciones del maestro, sin chocar y ocupando bien el espacio. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Aprendemos para qué sirven la GIMNASIA EDUCATIVA, el CALENTAMIENTO, las FORMACIONES y los DESPLAZAMIENTOS, y cómo nos ayudan a movernos en orden y con seguridad. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','En grupos, los estudiantes preparan y muestran una rutina de calentamiento y una secuencia de formaciones y desplazamientos coordinados. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Por qué calentamos? ¿Cómo nos coordinamos sin chocar? ¿Trabajé en equipo? Valoramos el orden, la coordinación y el cuidado del cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Valora el calentamiento y el orden y colabora con su grupo en las formaciones y desplazamientos.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce la gimnasia educativa, el calentamiento, las formaciones y los desplazamientos básicos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Realiza un calentamiento y ejecuta formaciones y desplazamientos coordinados con su grupo.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Gimnasia: orden y movimiento', 'Práctica del calentamiento, las formaciones y los desplazamientos de la gimnasia educativa con una rutina grupal.', 'productiva', 4, 'basicos', 'bs_0_10', 5, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T2 SEQ 4 · "Atletismo: salgo y corro" ───────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2 AND titulo='Mini atletismo: arrancada, carreras y relevos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Practicamos la arrancada, corremos 30 a 50 m y hacemos carreras de relevo entregando el testimonio. Jugamos a salir rápido a la señal y a relevar bien. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Aprendemos el MINI ATLETISMO: la ARRANCADA, los pasos, la CARRERA de 30 a 50 m y la CARRERA DE RELEVO con sus reglas específicas y la entrega del relevo. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','Organizamos una mini competencia de velocidad y de relevo por equipos respetando las reglas; registramos los equipos y cómo nos sentimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Mejoré mi arrancada y mi carrera? ¿Entregué bien el relevo? ¿Respeté las reglas? Valoramos el esfuerzo, el juego limpio y el trabajo en equipo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Demuestra esfuerzo y juego limpio y respeta las reglas y a sus compañeros en las carreras.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce la arrancada, la carrera de 30 a 50 m y la carrera de relevo y sus reglas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Ejecuta la arrancada, corre distancias cortas y participa en carreras de relevo respetando las reglas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Atletismo: salgo y corro', 'Práctica del mini atletismo (arrancada, carreras y relevos) con una mini competencia por equipos.', 'productiva', 4, 'basicos', 'bs_0_10', 6, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T2 SEQ 5 · "Mini básquet en equipo" ─────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2 AND titulo='Mini básquet: juegos pre-deportivos';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Jugamos juegos pre-deportivos de mini básquet: pasar y recibir, botar el balón y encestar en grupos. Hablamos de qué alimentos nos dan energía para el juego. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Conocemos el MINI BÁSQUET (pase, bote, lanzamiento) como juego pre-deportivo y los HÁBITOS DE ALIMENTACIÓN que contribuyen al desarrollo físico. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','Jugamos un mini partido por equipos y luego armamos un cartel de alimentos saludables que nos dan energía, con dibujos o recortes del contexto. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Cómo trabajé en equipo? ¿Qué alimentos me ayudan a jugar mejor? Valoramos el trabajo en equipo y la alimentación saludable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Trabaja en equipo y valora la alimentación saludable para su desarrollo físico.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce el mini básquet (pase, bote, lanzamiento) y los hábitos de alimentación saludable.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Practica juegos pre-deportivos de mini básquet y elabora un cartel de alimentación saludable.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Mini básquet en equipo', 'Juegos pre-deportivos de mini básquet y hábitos de alimentación saludable con un cartel de alimentos.', 'ludica', 4, 'basicos', 'bs_0_10', 7, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T2 SEQ 6 · "Mini voleibol: dedos y antebrazos" ──────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=2 AND titulo='Mini voleibol: digitación y antebrazo';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Tocamos el balón con los dedos (digitación) y con los antebrazos sin que caiga, solos y en parejas, y lo pasamos por encima de una cuerda. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Conocemos el MINI VOLEIBOL: el VOLEO POR ARRIBA (digitación) y POR ABAJO (antebrazo), sus reglas básicas y el trabajo en equipo. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','En grupos jugamos un mini partido pasando con digitación y antebrazo, contando cuántos pases logramos sin que caiga. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Logré la digitación y el antebrazo? ¿Cómo me coordiné con mi equipo? Valoramos el esfuerzo, la coordinación y el juego en equipo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Coopera con su equipo y demuestra esfuerzo y perseverancia en el juego.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce el voleo por arriba (digitación) y por abajo (antebrazo) del mini voleibol.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Ejecuta la digitación y el antebrazo y participa en un mini partido de voleibol.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Mini voleibol: dedos y antebrazos', 'Juegos pre-deportivos de mini voleibol con la digitación y el antebrazo en un mini partido por equipos.', 'ludica', 4, 'basicos', 'bs_0_10', 8, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T3 SEQ 7 · "Mini fútbol con reglas" ─────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3 AND titulo='Mini fútbol: pase, recepción y conducción';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Practicamos pasar, recibir y conducir el balón con los pies en parejas y grupos, llevándolo sin perderlo y pasándolo a un compañero. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Aprendemos los fundamentos del MINI FÚTBOL: el PASE, la RECEPCIÓN y la CONDUCCIÓN, y las REGLAS BÁSICAS de juego y el respeto a los compañeros. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','Jugamos un mini partido por equipos aplicando el pase, la recepción y la conducción, respetando las reglas y el juego limpio. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Cómo pasé y conduje el balón? ¿Respeté las reglas y a mis compañeros? Valoramos el juego limpio, la cooperación y el respeto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Practica el juego limpio, coopera con su equipo y respeta las reglas y a sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce el pase, la recepción y la conducción y las reglas básicas del mini fútbol.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Ejecuta el pase, la recepción y la conducción y participa en un mini partido de fútbol con reglas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Mini fútbol con reglas', 'Práctica del pase, la recepción y la conducción del mini fútbol con un mini partido por equipos.', 'productiva', 4, 'basicos', 'bs_0_10', 9, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T3 SEQ 8 · "Deportes individuales" ──────────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3 AND titulo='Deportes individuales: tenis de mesa y natación';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Golpeamos una pelota con la paleta en el tenis de mesa (o con materiales del contexto) y, si hay agua segura, practicamos la familiarización acuática. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Conocemos los DEPORTES INDIVIDUALES: el TENIS DE MESA (simples, dobles, mixtos) y la NATACIÓN, sus habilidades y reglas básicas y el cuidado del cuerpo. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','Organizamos un pequeño torneo de tenis de mesa por turnos (o un circuito de habilidades) respetando las reglas y los turnos. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Qué deporte probé? ¿Qué cuidados debo tener? ¿Respeté mi turno? Valoramos los deportes individuales y el cuidado del cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Respeta los turnos y a sus compañeros y valora el cuidado del cuerpo en los deportes individuales.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce el tenis de mesa y la natación y sus reglas y cuidados básicos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Practica habilidades básicas de tenis de mesa (o natación) respetando turnos y reglas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Deportes individuales', 'Práctica de habilidades básicas de tenis de mesa y natación con un pequeño torneo o circuito.', 'productiva', 4, 'basicos', 'bs_0_10', 10, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T3 SEQ 9 · "Ajedrez: pienso mis jugadas" ────────────────────────
DO $$
DECLARE v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid; v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='2°' AND trimestre=3 AND titulo='Ajedrez: tablero, piezas y reglas';
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica','Armamos el tablero, ubicamos las piezas y jugamos a moverlas según sus reglas básicas, recordando cómo se mueve cada una. (Práctica)','1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría','Conocemos el AJEDREZ: el TABLERO, las PIEZAS y sus movimientos, y las REGLAS BÁSICAS del juego, que desarrollan la concentración y el pensamiento. (Teoría)','1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción','En parejas, los estudiantes juegan una partida sencilla aplicando las reglas básicas de movimiento de las piezas, con apoyo del maestro. (Producción)','1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración','Reflexionamos: ¿Conozco el movimiento de las piezas? ¿El ajedrez me ayuda a pensar y concentrarme? ¿Respeté mi turno? Valoramos el ajedrez como juego que desarrolla el pensamiento y la paciencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SER','Respeta los turnos, demuestra paciencia y valora el ajedrez como juego que desarrolla el pensamiento.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','SABER','Reconoce el tablero, las piezas del ajedrez y sus reglas básicas de movimiento.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES ('Primaria','Educación Física y Deportes','HACER','Juega una partida sencilla de ajedrez aplicando las reglas básicas de movimiento de las piezas.','procedimental') RETURNING id INTO v_hac_id;
  INSERT INTO public.cat_secuencias_didacticas (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Ajedrez: pienso mis jugadas', 'Práctica del ajedrez (tablero, piezas y reglas de movimiento) con una partida sencilla en parejas.', 'investigativa', 4, 'basicos', 'bs_0_10', 11, v_prac_id, v_teor_id, v_prod_id, v_valr_id, ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

SELECT 'Primaria Educación Física 2°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Educación Física y Deportes' AND c.grado='2°';
