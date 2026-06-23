-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3at — Secundaria · Física · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (cinemática y dinámica 1D) → el movimiento
--   circular, el movimiento parabólico, la dinámica circular y la
--   gravitación universal, y la cantidad de movimiento y el impulso.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','3°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio del movimiento circular y parabólico, la gravitación universal y la cantidad de movimiento, a través de la experimentación y la resolución de problemas, para comprender las leyes que rigen el movimiento de los cuerpos y los astros.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en movimiento 2D, gravitación y momento lineal. Verbo: Desarrollamos.'),
('Secundaria','Física','3°',1,1,
 'Investigamos el movimiento circular y de proyectiles, la ley de gravitación universal y la conservación de la cantidad de movimiento, mediante experimentos y la resolución de problemas, para relacionar la física con la tecnología, los astros y la vida cotidiana.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a astros y tecnología. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','3°',1,
 'El movimiento circular',
 'El movimiento circular uniforme (MCU). Las magnitudes angulares: ángulo (radián), período, frecuencia y velocidad angular. La velocidad tangencial y su relación con la velocidad angular (v = ω·r). La aceleración centrípeta. La transmisión del movimiento (poleas, engranajes). Aplicaciones cotidianas (ruedas, ventiladores, relojes). Resolución de problemas del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',1,
 'El movimiento parabólico',
 'La composición de movimientos: un movimiento horizontal uniforme (MRU) y uno vertical de caída libre (MRUV) simultáneos. El movimiento de proyectiles: lanzamiento horizontal y lanzamiento oblicuo. La trayectoria parabólica. El alcance, la altura máxima y el tiempo de vuelo. La independencia de los movimientos. Aplicaciones (deportes, chorros de agua, balística). Resolución de problemas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',1,
 'La dinámica circular y la gravitación universal',
 'La fuerza centrípeta como causa del movimiento circular (Fc = m·v²/r). Ejemplos: curvas, satélites, centrifugado. La ley de gravitación universal de Newton (F = G·m₁·m₂/r²). El peso como fuerza gravitatoria. El movimiento de los planetas y los satélites (las leyes de Kepler, noción). La gravedad en la Tierra y en otros cuerpos. La importancia de la gravitación en el universo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',1,
 'La cantidad de movimiento y el impulso',
 'La cantidad de movimiento o momento lineal (p = m·v). El impulso de una fuerza (I = F·t) y su relación con el cambio de la cantidad de movimiento. El principio de conservación de la cantidad de movimiento en sistemas aislados. Los choques (elásticos e inelásticos, nociones). Aplicaciones: seguridad (cinturón, airbag), deportes, propulsión a reacción. Resolución de problemas del contexto.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Dar vueltas: el movimiento circular"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='El movimiento circular';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos girar un objeto atado a una cuerda y observamos las aspas de un ventilador y las ruedas de una bicicleta. Los estudiantes notan que un punto cerca del centro y otro en el borde giran "juntos" pero recorren distancias distintas. Recuperan el movimiento y la velocidad de 2° y descubren el movimiento circular y sus magnitudes angulares. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO CIRCULAR UNIFORME (MCU) y las magnitudes ANGULARES: ángulo (RADIÁN), PERÍODO, FRECUENCIA y VELOCIDAD ANGULAR. Relacionamos la VELOCIDAD TANGENCIAL con la angular (v = ω·r) y definimos la ACELERACIÓN CENTRÍPETA. Estudiamos la TRANSMISIÓN del movimiento (poleas, engranajes) y sus aplicaciones (ruedas, ventiladores, relojes). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de MCU calculando período, frecuencia, velocidad angular y tangencial y aceleración centrípeta. Analizan un sistema de transmisión real (los platos y piñones de una bicicleta, un sistema de poleas) relacionando los radios con las velocidades, y presentan sus cálculos explicando el funcionamiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento circular? ¿Cómo lo aprendí? ¿Por qué dos puntos de una rueda giran juntos pero a distinta rapidez? ¿Dónde veo movimiento circular en las máquinas y la vida? ¿Cómo me ayuda a entender una bicicleta o un reloj? Valoramos la física para comprender el funcionamiento de las máquinas que usamos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad científica por el funcionamiento de las máquinas y valora la física como explicación de la tecnología cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento circular uniforme, las magnitudes angulares, la velocidad tangencial y la aceleración centrípeta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de MCU y analiza un sistema de transmisión relacionando radios, velocidades angular y tangencial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Dar vueltas: el movimiento circular',
    'Estudio del movimiento circular uniforme y sus magnitudes con el análisis de un sistema de transmisión real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Lanzamientos: el movimiento parabólico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='El movimiento parabólico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Lanzamos una pelota hacia adelante y observamos su trayectoria curva al caer; comparamos con dejar caer otra al mismo tiempo. Los estudiantes notan que el movimiento de un proyectil combina un avance horizontal con una caída. Recuperan el MRU y la caída libre (MRUV) de 2° y descubren el movimiento parabólico como composición de ambos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO PARABÓLICO como COMPOSICIÓN de un movimiento horizontal UNIFORME (MRU) y uno vertical de CAÍDA LIBRE (MRUV) simultáneos e INDEPENDIENTES. Estudiamos el lanzamiento HORIZONTAL y el OBLICUO, la trayectoria PARABÓLICA y el cálculo del ALCANCE, la ALTURA MÁXIMA y el TIEMPO DE VUELO, con aplicaciones a los deportes, los chorros de agua y la balística. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de lanzamiento horizontal y oblicuo calculando alcance, altura y tiempo de vuelo, descomponiendo el movimiento en sus componentes. Realizan una experiencia (lanzar un proyectil con un ángulo y medir su alcance) y comparan el resultado con el cálculo teórico, presentando su análisis del movimiento parabólico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento parabólico? ¿Cómo lo aprendí? ¿Por qué el movimiento horizontal y el vertical son independientes? ¿Cómo me ayuda esto a entender un tiro en el deporte? ¿Qué ángulo da el mayor alcance? Valoramos la capacidad de la física para descomponer fenómenos complejos en partes más simples. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el método físico de descomponer fenómenos complejos en partes simples y demuestra rigor en el análisis del movimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento parabólico como composición de MRU y caída libre y la independencia de los movimientos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de proyectiles descomponiendo el movimiento y compara el alcance teórico con el medido en un experimento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lanzamientos: el movimiento parabólico',
    'Estudio del movimiento parabólico de proyectiles con problemas y una experiencia de medición de alcance.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La fuerza que mueve los astros: gravitación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='La dinámica circular y la gravitación universal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos girar un objeto atado a una cuerda y sentimos cómo tira hacia el centro; soltamos y sale disparado en línea recta. Los estudiantes se preguntan qué fuerza mantiene a la Luna girando alrededor de la Tierra sin caer ni escapar. Recuperan las leyes de Newton de 2° y descubren la fuerza centrípeta y la gravitación universal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la FUERZA CENTRÍPETA (Fc = m·v²/r) como causa del movimiento circular, con ejemplos (curvas, satélites, centrifugado). Enunciamos la LEY DE GRAVITACIÓN UNIVERSAL de Newton (F = G·m₁·m₂/r²) y explicamos el PESO como fuerza gravitatoria. Estudiamos el movimiento de los PLANETAS y SATÉLITES (leyes de KEPLER, noción) y la gravedad en la Tierra y otros cuerpos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de fuerza centrípeta y de gravitación universal (la fuerza entre dos cuerpos, el peso en otro planeta). Investigan cómo se mantienen en órbita los satélites o la Estación Espacial y elaboran un esquema del sistema solar con la gravitación, presentando sus cálculos y explicaciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la fuerza centrípeta y la gravitación? ¿Cómo lo aprendí? ¿Por qué la misma fuerza hace caer una manzana y mantiene a la Luna en órbita? ¿Qué significa que la gravedad sea universal? ¿Cómo cambia mi visión del universo? Valoramos la física como una de las grandes claves para comprender el cosmos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro ante el universo y valora la física como clave para comprender el cosmos y unificar fenómenos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la fuerza centrípeta, la ley de gravitación universal, el peso como fuerza gravitatoria y el movimiento de los astros.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de fuerza centrípeta y gravitación universal y explica el movimiento de satélites y planetas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza que mueve los astros: gravitación',
    'Estudio de la fuerza centrípeta y la gravitación universal con problemas y la explicación del movimiento de los astros.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Choques e impulso: la cantidad de movimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='La cantidad de movimiento y el impulso';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos un choque de bolas (billar, canicas) y cómo el cinturón y el airbag protegen en una frenada brusca. Los estudiantes notan que un cuerpo pesado y rápido "golpea" más y que alargar el tiempo del impacto reduce el daño. Recuperan las leyes de Newton de 2° y descubren la cantidad de movimiento y el impulso. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CANTIDAD DE MOVIMIENTO o momento lineal (p = m·v) y el IMPULSO de una fuerza (I = F·t) y su relación con el cambio de la cantidad de movimiento. Enunciamos el principio de CONSERVACIÓN de la cantidad de movimiento en sistemas aislados y estudiamos los CHOQUES (elásticos e inelásticos). Aplicamos todo a la SEGURIDAD (cinturón, airbag), los deportes y la propulsión a reacción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de cantidad de movimiento e impulso y aplican la conservación del momento a choques sencillos (dos cuerpos que chocan y quedan unidos). Analizan cómo el airbag y el cinturón aplican el concepto de impulso para reducir lesiones, y presentan sus cálculos y conclusiones sobre la seguridad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cantidad de movimiento y el impulso? ¿Cómo lo aprendí? ¿Por qué alargar el tiempo de un impacto reduce el daño? ¿Cómo se conserva el momento en un choque? ¿Cómo se relaciona con mi seguridad en un vehículo? Valoramos la física aplicada a la seguridad y al cuidado de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física aplicada a la seguridad y el cuidado de la vida y asume actitudes responsables (uso del cinturón).',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cantidad de movimiento, el impulso, su relación y el principio de conservación del momento en los choques.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de cantidad de movimiento e impulso y aplica la conservación del momento a choques del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Choques e impulso: la cantidad de movimiento',
    'Estudio de la cantidad de movimiento, el impulso y su conservación con problemas de choques y aplicaciones a la seguridad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '3°' AND c.trimestre = 1;
