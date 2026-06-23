-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 2s — Primaria · Educación Física y Deportes · 1° · T1/T2/T3
-- FUENTE OFICIAL: Programas de Estudio, Educación Primaria Comunitaria
--   Vocacional (Ministerio de Educación, Bolivia). Contenidos fieles al
--   documento por grado y trimestre.
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 9 contenidos (3 × 3 trimestres) × 1 secuencia = 9 secuencias.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes × 3 trimestres)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Primaria','Educación Física y Deportes','1°',1,1,
 'Desarrollamos hábitos de vida saludable y habilidades motrices básicas mediante el reconocimiento de nuestro cuerpo, los juegos motores tradicionales y la gimnasia educativa, para fortalecer la salud integral y la convivencia comunitaria.',
 1, ARRAY['Educación para la salud y la vida'], 'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Física y Deportes','1°',1,1,
 'Practicamos juegos motores y ejercicios de gimnasia educativa reconociendo las medidas de nuestro cuerpo y los hábitos de higiene, para cuidar la salud y desarrollar la coordinación y la lateralidad.',
 2, ARRAY['Educación para la salud y la vida'], 'Variante B.'),
('Primaria','Educación Física y Deportes','1°',2,1,
 'Desarrollamos las habilidades motrices y la condición física mediante la práctica del mini atletismo, el mini básquet y el mini voleibol, para fortalecer la salud, el juego limpio y el trabajo en equipo.',
 1, ARRAY['Educación física, deportiva y recreativa'], 'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Física y Deportes','1°',2,1,
 'Practicamos juegos pre-deportivos de atletismo, básquet y voleibol con reglas básicas, valorando los hábitos de alimentación saludable para el desarrollo físico.',
 2, ARRAY['Educación física, deportiva y recreativa'], 'Variante B.'),
('Primaria','Educación Física y Deportes','1°',3,1,
 'Desarrollamos las habilidades deportivas mediante la práctica del fútbol, los deportes individuales y el ajedrez, para fortalecer la coordinación, el pensamiento estratégico y la convivencia.',
 1, ARRAY['Educación física, deportiva y recreativa'], 'Fuente: Programas de Estudio Primaria.'),
('Primaria','Educación Física y Deportes','1°',3,1,
 'Practicamos el fútbol, el tenis de mesa, la natación y el ajedrez con reglas básicas, valorando el juego limpio y el respeto a las y los compañeros.',
 2, ARRAY['Educación física, deportiva y recreativa'], 'Variante B.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (9 — 3 por trimestre)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
-- T1
('Primaria','Educación Física y Deportes','1°',1,
 'Mi cuerpo y la salud: medidas antropométricas',
 'Medidas antropométricas (peso y talla) e índice de masa corporal. Detección de alteraciones posturales y dificultades de salud. Hábitos de higiene y cuidado del cuerpo en la actividad física.',
 1, 3, 'Educación para la salud y la vida', ''),
('Primaria','Educación Física y Deportes','1°',1,
 'Juegos motores tradicionales y populares',
 'Juegos motores, tradicionales y populares de la comunidad en actividades recreativas. Desarrollo de la coordinación, la lateralidad y las habilidades motrices básicas (caminar, correr, saltar, lanzar).',
 2, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','1°',1,
 'Gimnasia educativa: organización y formaciones',
 'Gimnasia educativa: procedimientos organizativos y formaciones. Posiciones, desplazamientos y formaciones básicas (filas, columnas, círculos). El calentamiento y el cuidado del cuerpo.',
 3, 3, 'Educación física, deportiva y recreativa', ''),
-- T2
('Primaria','Educación Física y Deportes','1°',2,
 'Mini atletismo: arrancada y carreras',
 'Ejercicios de atletismo (mini atletismo): arrancada, pasos normales y transitorios, carrera de rendimiento de 30 a 50 m y carrera de relevo con reglas específicas.',
 1, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','1°',2,
 'Mini básquet y alimentación saludable',
 'Mini básquet: juegos pre-deportivos individuales y grupales. Hábitos del consumo de alimentos que contribuyen al desarrollo físico y a la salud integral.',
 2, 3, 'Educación para la salud y la vida', ''),
('Primaria','Educación Física y Deportes','1°',2,
 'Mini voleibol: digitación y antebrazo',
 'Mini voleibol: el voleo por arriba (digitación) y el voleo por abajo (antebrazo) como juegos pre-deportivos, con reglas básicas y trabajo en equipo.',
 3, 3, 'Educación física, deportiva y recreativa', ''),
-- T3
('Primaria','Educación Física y Deportes','1°',3,
 'Fútbol: pase, recepción y conducción',
 'Fútbol: el pase, la recepción y la conducción del balón con reglas básicas de juego. Juego limpio, cooperación y respeto a las reglas.',
 1, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','1°',3,
 'Deportes individuales: tenis de mesa y natación',
 'Deportes individuales: el tenis de mesa (simples, dobles y mixtos) y la natación. Habilidades básicas, reglas elementales y cuidado del cuerpo.',
 2, 3, 'Educación física, deportiva y recreativa', ''),
('Primaria','Educación Física y Deportes','1°',3,
 'Ajedrez: el tablero y las piezas',
 'Deportes de mesa: el ajedrez. El tablero y las piezas, sus reglas básicas y movimientos. Desarrollo de la concentración y el pensamiento estratégico.',
 3, 3, 'Educación física, deportiva y recreativa', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (9 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ── T1 SEQ 1 · "Conozco y cuido mi cuerpo" ───────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=1 AND titulo='Mi cuerpo y la salud: medidas antropométricas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Nos pesamos y medimos entre compañeros con ayuda del maestro y observamos cómo somos cada uno. Conversamos sobre cómo cuidamos nuestro cuerpo: el aseo, la postura al sentarnos y al jugar. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Aprendemos qué son el PESO y la TALLA y para qué sirven, y reconocemos hábitos de HIGIENE y buena POSTURA. Identificamos alteraciones posturales sencillas y cómo prevenirlas. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'Cada estudiante registra su peso y talla en una ficha sencilla y dibuja su silueta señalando una buena postura. Elaboramos entre todos un cartel de hábitos de higiene y cuidado del cuerpo. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre mi cuerpo? ¿Cómo lo cuido? ¿Por qué es importante la higiene y la buena postura? Valoramos el cuidado del propio cuerpo como base de la salud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Valora el cuidado de su cuerpo y practica hábitos de higiene y buena postura.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce las medidas de su cuerpo (peso y talla) y los hábitos de higiene y cuidado postural.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Registra su peso y talla y representa una buena postura corporal.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Conozco y cuido mi cuerpo',
    'Reconocimiento de las medidas del cuerpo (peso y talla) y los hábitos de higiene y postura con una ficha personal.',
    'investigativa', 4, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T1 SEQ 2 · "A jugar como en mi comunidad" ────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=1 AND titulo='Juegos motores tradicionales y populares';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Jugamos juegos tradicionales y populares de nuestra comunidad (la liga, las chacas, la cuerda, el pañuelo y otros) corriendo, saltando y lanzando. Compartimos qué juegos conocemos en casa. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Reconocemos las HABILIDADES MOTRICES básicas (caminar, correr, saltar, lanzar), la COORDINACIÓN y la LATERALIDAD (izquierda-derecha) que usamos al jugar, y el valor de los juegos de nuestra cultura. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'En grupos, los estudiantes eligen un juego tradicional, explican sus reglas a los demás y lo dirigen. Armamos un "libro de juegos de la comunidad" con dibujos. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Qué juegos aprendí? ¿Cómo me moví? ¿Jugué respetando a mis compañeros? Valoramos los juegos tradicionales como parte de nuestra cultura y la convivencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Valora los juegos tradicionales de su comunidad y comparte y respeta a sus compañeros al jugar.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce las habilidades motrices básicas, la coordinación y la lateralidad en los juegos motores.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Practica y dirige un juego tradicional aplicando habilidades motrices básicas.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'A jugar como en mi comunidad',
    'Práctica de juegos motores tradicionales y populares para desarrollar las habilidades motrices y la lateralidad.',
    'ludica', 4, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T1 SEQ 3 · "Nos organizamos: gimnasia educativa" ─────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=1 AND titulo='Gimnasia educativa: organización y formaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Hacemos un calentamiento y nos organizamos en filas, columnas y círculos siguiendo las indicaciones del maestro. Probamos desplazarnos sin chocar y ocupar bien el espacio. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Aprendemos qué es la GIMNASIA EDUCATIVA, para qué sirven el CALENTAMIENTO y las FORMACIONES (filas, columnas, círculos) y cómo ayudan a movernos en orden y con seguridad. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'En grupos, los estudiantes preparan y muestran una pequeña rutina de calentamiento y una formación (un círculo, una fila que se mueve) a sus compañeros. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Por qué calentamos antes de jugar? ¿Cómo nos organizamos sin chocar? ¿Trabajé en equipo? Valoramos el orden, el cuidado del cuerpo y el trabajo en grupo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Valora el calentamiento y el orden, y colabora con su grupo en las formaciones.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce la gimnasia educativa, el calentamiento y las formaciones básicas (filas, columnas, círculos).','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Realiza un calentamiento sencillo y se organiza en distintas formaciones desplazándose con seguridad.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Nos organizamos: gimnasia educativa',
    'Práctica del calentamiento y las formaciones básicas de la gimnasia educativa con una rutina grupal.',
    'productiva', 4, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T2 SEQ 4 · "Corro y compito: mini atletismo" ────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=2 AND titulo='Mini atletismo: arrancada y carreras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Practicamos la arrancada y corremos distancias cortas (30 a 50 m) y carreras de relevo con un testimonio. Jugamos a salir rápido a la señal y a entregar bien el relevo. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Aprendemos qué es el MINI ATLETISMO: la ARRANCADA, los pasos, la CARRERA DE RENDIMIENTO de 30 a 50 m y la CARRERA DE RELEVO con sus reglas específicas. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'Organizamos una mini competencia de carreras de velocidad y de relevo por equipos, respetando las reglas. Registramos quiénes participaron y cómo nos sentimos. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Cómo mejoré mi arrancada y mi carrera? ¿Respeté las reglas y a mis compañeros? ¿Qué siente mi cuerpo al correr? Valoramos el esfuerzo, el juego limpio y el trabajo en equipo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Demuestra esfuerzo y juego limpio y respeta las reglas y a sus compañeros en las carreras.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce la arrancada, la carrera de rendimiento de 30 a 50 m y la carrera de relevo y sus reglas.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Ejecuta la arrancada, corre distancias cortas y participa en una carrera de relevo respetando las reglas.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Corro y compito: mini atletismo',
    'Práctica del mini atletismo (arrancada, carreras cortas y relevo) con una mini competencia por equipos.',
    'productiva', 4, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T2 SEQ 5 · "Mini básquet y comer sano" ──────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=2 AND titulo='Mini básquet y alimentación saludable';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Jugamos juegos pre-deportivos del mini básquet: pasar y recibir el balón, botar y encestar en grupos. Conversamos sobre qué alimentos nos dan energía para jugar. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Conocemos el MINI BÁSQUET como juego pre-deportivo (pase, bote, lanzamiento) y los HÁBITOS DE ALIMENTACIÓN saludable que contribuyen al desarrollo físico y a la salud. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'Jugamos un mini partido por equipos y, al terminar, armamos un cartel de "alimentos que me dan energía" con dibujos o recortes de comidas saludables del contexto. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Cómo trabajé en equipo? ¿Qué alimentos me ayudan a jugar mejor? ¿Por qué debo comer sano? Valoramos el trabajo en equipo y la alimentación saludable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Trabaja en equipo en el juego y valora la alimentación saludable para su desarrollo.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce el mini básquet como juego pre-deportivo y los hábitos de alimentación saludable.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Practica juegos pre-deportivos de mini básquet (pase, bote, lanzamiento) y elabora un cartel de alimentación saludable.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Mini básquet y comer sano',
    'Juegos pre-deportivos de mini básquet y hábitos de alimentación saludable con un cartel de alimentos.',
    'ludica', 4, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T2 SEQ 6 · "Mini voleibol: toco y paso" ─────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=2 AND titulo='Mini voleibol: digitación y antebrazo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Jugamos a tocar el balón con los dedos (digitación) y con los antebrazos sin que caiga, primero solos y luego en parejas. Probamos pasarnos el balón por encima de una cuerda. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Conocemos el MINI VOLEIBOL: el VOLEO POR ARRIBA (digitación) y el VOLEO POR ABAJO (antebrazo) como juegos pre-deportivos, con reglas básicas y el trabajo en equipo. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'En grupos, jugamos un mini partido pasando el balón con digitación y antebrazo, contando cuántos pases logramos sin que caiga. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Logré pasar el balón con los dedos y los antebrazos? ¿Cómo me coordiné con mi equipo? Valoramos el esfuerzo, la coordinación y el juego en equipo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Coopera con su equipo y demuestra esfuerzo y perseverancia en el juego.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce el voleo por arriba (digitación) y por abajo (antebrazo) del mini voleibol.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Ejecuta la digitación y el antebrazo y participa en un mini partido de voleibol.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Mini voleibol: toco y paso',
    'Juegos pre-deportivos de mini voleibol con la digitación y el antebrazo en un mini partido por equipos.',
    'ludica', 4, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T3 SEQ 7 · "Jugamos fútbol con reglas" ──────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=3 AND titulo='Fútbol: pase, recepción y conducción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Jugamos a pasar, recibir y conducir el balón con los pies en parejas y grupos pequeños. Practicamos llevar el balón sin perderlo y pasarlo a un compañero. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Aprendemos los fundamentos del FÚTBOL: el PASE, la RECEPCIÓN y la CONDUCCIÓN del balón, y las REGLAS BÁSICAS de juego y el respeto a los compañeros y al árbitro. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'Jugamos un mini partido de fútbol por equipos aplicando el pase, la recepción y la conducción, respetando las reglas y el juego limpio. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Cómo pasé y conduje el balón? ¿Respeté las reglas y a mis compañeros? ¿Disfruté jugando en equipo? Valoramos el juego limpio, la cooperación y el respeto. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Practica el juego limpio, coopera con su equipo y respeta las reglas y a sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce el pase, la recepción y la conducción del balón y las reglas básicas del fútbol.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Ejecuta el pase, la recepción y la conducción y participa en un mini partido de fútbol con reglas.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Jugamos fútbol con reglas',
    'Práctica del pase, la recepción y la conducción del fútbol con un mini partido por equipos y juego limpio.',
    'productiva', 4, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T3 SEQ 8 · "Deportes individuales: tenis de mesa y natación" ─────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=3 AND titulo='Deportes individuales: tenis de mesa y natación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Probamos golpear una pelota con la paleta en el tenis de mesa (o con materiales del contexto) y, si hay acceso a agua segura, practicamos la familiarización con el medio acuático. Conversamos sobre estos deportes. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Conocemos los DEPORTES INDIVIDUALES: el TENIS DE MESA (simples, dobles y mixtos) y la NATACIÓN, sus habilidades básicas, reglas elementales y el cuidado del cuerpo y la seguridad. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'Organizamos un pequeño torneo de tenis de mesa por turnos (o un circuito de habilidades), respetando las reglas. Dibujamos el deporte que más nos gustó. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Qué deporte individual probé? ¿Qué cuidados debo tener? ¿Respeté mi turno y a los demás? Valoramos los deportes individuales y el cuidado del cuerpo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Respeta los turnos y a sus compañeros y valora el cuidado del cuerpo en los deportes individuales.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce el tenis de mesa y la natación como deportes individuales y sus reglas y cuidados básicos.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Practica habilidades básicas de tenis de mesa (o natación) respetando turnos y reglas.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Deportes individuales: tenis de mesa y natación',
    'Práctica de habilidades básicas de tenis de mesa y natación con un pequeño torneo o circuito.',
    'productiva', 4, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── T3 SEQ 9 · "Pienso jugando: el ajedrez" ─────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
   WHERE nivel='Primaria' AND area='Educación Física y Deportes' AND grado='1°'
     AND trimestre=3 AND titulo='Ajedrez: el tablero y las piezas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Práctica',
   'Observamos un tablero de ajedrez y sus piezas, las ubicamos en su lugar y jugamos a mover algunas piezas. Conversamos sobre dónde hemos visto el ajedrez. (Práctica)',
   '1 período') RETURNING id INTO v_prac_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Teoría',
   'Conocemos el AJEDREZ como deporte de mesa: el TABLERO (filas y columnas), las PIEZAS y sus nombres, y las REGLAS BÁSICAS de cómo se ubican y se mueven, que desarrollan la concentración. (Teoría)',
   '1 período') RETURNING id INTO v_teor_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Producción',
   'En parejas, los estudiantes arman el tablero correctamente y juegan una partida sencilla moviendo las piezas según sus reglas básicas, con apoyo del maestro. (Producción)',
   '1 período') RETURNING id INTO v_prod_id;
  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Primaria','Educación Física y Deportes','Valoración',
   'Reflexionamos: ¿Reconozco las piezas y cómo se ubican? ¿El ajedrez me ayuda a concentrarme y pensar? ¿Respeté mi turno? Valoramos el ajedrez como un juego que desarrolla el pensamiento y la paciencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SER','Respeta los turnos, demuestra paciencia y valora el ajedrez como juego que desarrolla el pensamiento.','actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','SABER','Reconoce el tablero, las piezas del ajedrez y sus reglas básicas de ubicación y movimiento.','conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Primaria','Educación Física y Deportes','HACER','Arma el tablero correctamente y juega una partida sencilla moviendo las piezas según sus reglas básicas.','procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
     estacion_mes_sugerido, practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id, 'Pienso jugando: el ajedrez',
    'Introducción al ajedrez (tablero, piezas y reglas básicas) con una partida sencilla en parejas.',
    'investigativa', 4, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Primaria Educación Física 1°' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel='Primaria' AND c.area='Educación Física y Deportes' AND c.grado='1°';
