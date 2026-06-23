-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cd — Secundaria · Física · 5° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la CINEMÁTICA vectorial rigurosa: las magnitudes
--   y los vectores, el movimiento rectilíneo, el movimiento en dos dimensiones
--   y el movimiento circular y relativo.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','5°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio vectorial de la cinemática del movimiento rectilíneo, en dos dimensiones, circular y relativo, a través de la experimentación y la resolución rigurosa de problemas, para comprender y describir cuantitativamente el movimiento de los cuerpos.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en cinemática vectorial y movimiento 2D. Verbo: Desarrollamos.'),
('Secundaria','Física','5°',1,1,
 'Investigamos el movimiento de los cuerpos aplicando los vectores y las ecuaciones de la cinemática del movimiento rectilíneo, parabólico, circular y relativo, mediante experimentos y gráficas, para fortalecer el método científico y relacionar la física con la tecnología.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y resolución rigurosa. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','5°',1,
 'Magnitudes, vectores y sistemas de referencia',
 'Las magnitudes físicas y el análisis dimensional. El Sistema Internacional y la notación científica. Las magnitudes escalares y vectoriales. El álgebra vectorial: componentes rectangulares, suma y resta de vectores por componentes, producto escalar y vectorial (nociones). El sistema de referencia y la relatividad del movimiento. La posición, el desplazamiento y la trayectoria como vectores. La medición y los errores experimentales.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',1,
 'El movimiento rectilíneo',
 'El movimiento rectilíneo uniforme (MRU) y uniformemente variado (MRUV): tratamiento vectorial. La velocidad media e instantánea y la aceleración. Las ecuaciones del movimiento y su deducción. Las gráficas del movimiento (posición, velocidad y aceleración en función del tiempo) y su interpretación y construcción. La caída libre y el lanzamiento vertical. La resolución rigurosa de problemas de encuentro, alcance y frenado.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',1,
 'El movimiento en dos dimensiones',
 'La composición de movimientos. El movimiento parabólico (de proyectiles): el lanzamiento horizontal y el oblicuo. La descomposición vectorial del movimiento. El alcance, la altura máxima, el tiempo de vuelo y la velocidad en cualquier punto. La trayectoria parabólica y su ecuación. Las aplicaciones (deportes, balística, chorros). La resolución de problemas de movimiento de proyectiles del contexto.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',1,
 'El movimiento circular y el movimiento relativo',
 'El movimiento circular uniforme y variado. Las magnitudes angulares (posición angular, velocidad y aceleración angular) y su relación con las lineales. La aceleración centrípeta y tangencial. El período y la frecuencia. La transmisión del movimiento. El movimiento relativo: la composición de velocidades (el bote en el río, el viento). Las aplicaciones del movimiento circular y relativo en la tecnología y la vida.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El lenguaje del movimiento: vectores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=1 AND titulo='Magnitudes, vectores y sistemas de referencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Retomamos las magnitudes y los vectores que vimos en 2°-3° y nos preguntamos cómo manejarlos con rigor, descomponiéndolos en componentes para operarlos con precisión. Los estudiantes representan desplazamientos y fuerzas y notan la potencia del método de componentes. Profundizan en el álgebra vectorial como base de la física. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las MAGNITUDES físicas, el ANÁLISIS DIMENSIONAL, el SI y la NOTACIÓN CIENTÍFICA, y las magnitudes ESCALARES y VECTORIALES. Estudiamos el ÁLGEBRA VECTORIAL: COMPONENTES RECTANGULARES, suma y resta por componentes y el PRODUCTO ESCALAR y vectorial. Analizamos el SISTEMA DE REFERENCIA, la posición, el desplazamiento y la trayectoria como vectores, y los ERRORES experimentales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes operan con vectores por el método de componentes (suma, resta, módulo, dirección) y resuelven problemas de desplazamientos y fuerzas. Realizan un análisis dimensional para verificar una fórmula y aplican la notación científica y el manejo de errores a una medición real, presentando sus procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los vectores y las magnitudes? ¿Cómo lo aprendí? ¿Por qué el método de componentes es tan poderoso? ¿Para qué sirve el análisis dimensional? ¿Cómo manejo los errores de una medición? Valoramos el rigor y la precisión del lenguaje matemático de la física para describir la realidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y precisión y valora el lenguaje matemático de la física para describir la realidad con exactitud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el álgebra vectorial por componentes, el análisis dimensional y la relatividad del movimiento y los errores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Opera con vectores por componentes, verifica fórmulas con análisis dimensional y maneja la medición y los errores.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El lenguaje del movimiento: vectores',
    'Estudio del álgebra vectorial por componentes y el análisis dimensional con la resolución rigurosa de problemas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "En línea recta: el movimiento rectilíneo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=1 AND titulo='El movimiento rectilíneo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Medimos el movimiento de un móvil (a velocidad constante y acelerado) y construimos sus gráficas. Los estudiantes interpretan las pendientes y las áreas de las gráficas. Recuperan el MRU y MRUV de 2° y los retoman con rigor vectorial y gráfico, deduciendo las ecuaciones del movimiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MRU y el MRUV con tratamiento VECTORIAL, la VELOCIDAD media e instantánea y la ACELERACIÓN, las ECUACIONES del movimiento y su DEDUCCIÓN, y las GRÁFICAS (posición, velocidad, aceleración) y su interpretación (pendientes y áreas) y construcción. Estudiamos la CAÍDA LIBRE y el lanzamiento vertical y la resolución rigurosa de problemas de encuentro, alcance y frenado. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen e interpretan las gráficas del movimiento de un móvil real y resuelven problemas complejos de MRU y MRUV (encuentro, alcance, frenado, caída libre) relacionando la fórmula con la gráfica. Aplican el análisis a un caso de seguridad vial (distancia de frenado) y presentan sus soluciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento rectilíneo? ¿Cómo lo aprendí? ¿Qué me dicen la pendiente y el área de una gráfica del movimiento? ¿Cómo deduzco las ecuaciones? ¿Cómo se relaciona con la seguridad vial? Valoramos la física para describir y predecir el movimiento con rigor matemático y gráfico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor analítico y gráfico y valora la física para describir y predecir el movimiento con exactitud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el MRU y el MRUV, sus ecuaciones y sus gráficas y la interpretación de las pendientes y las áreas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye e interpreta gráficas del movimiento y resuelve problemas complejos de MRU, MRUV y caída libre.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'En línea recta: el movimiento rectilíneo',
    'Estudio riguroso del MRU y el MRUV con la construcción de gráficas y la resolución de problemas complejos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Movimiento de proyectiles"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=1 AND titulo='El movimiento en dos dimensiones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Lanzamos un proyectil con distintos ángulos y observamos su trayectoria parabólica. Los estudiantes descomponen el movimiento en horizontal y vertical y miden el alcance. Recuperan el movimiento parabólico de 3° y lo retoman con tratamiento vectorial riguroso, deduciendo el alcance, la altura y el tiempo de vuelo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la COMPOSICIÓN de movimientos y el MOVIMIENTO PARABÓLICO (de proyectiles): el lanzamiento HORIZONTAL y el OBLICUO, la DESCOMPOSICIÓN VECTORIAL del movimiento, el cálculo del ALCANCE, la ALTURA MÁXIMA, el TIEMPO DE VUELO y la VELOCIDAD en cualquier punto, y la ecuación de la TRAYECTORIA. Aplicamos todo a los deportes, la balística y los chorros. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas completos de movimiento de proyectiles (alcance, altura, tiempo, velocidad en un punto) descomponiendo el movimiento. Realizan una experiencia de lanzamiento con un ángulo, miden el alcance y lo comparan con el cálculo teórico, analizando las diferencias, y presentan su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento de proyectiles? ¿Cómo lo aprendí? ¿Por qué el movimiento horizontal y el vertical son independientes? ¿Qué ángulo da el mayor alcance? ¿Cómo se aplica en el deporte? Valoramos la capacidad de la física para descomponer y predecir movimientos complejos con rigor. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el método físico de descomponer y predecir movimientos complejos y demuestra rigor en el análisis vectorial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento parabólico, la descomposición vectorial y el cálculo del alcance, la altura y el tiempo de vuelo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de proyectiles por descomposición vectorial y compara el alcance teórico con el medido en un experimento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Movimiento de proyectiles',
    'Estudio riguroso del movimiento parabólico con su descomposición vectorial y una experiencia de medición de alcance.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Giros y referencias: circular y relativo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=1 AND titulo='El movimiento circular y el movimiento relativo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos ruedas, engranajes y un objeto que gira, y analizamos un bote que cruza un río con corriente. Los estudiantes ven que el movimiento depende del sistema de referencia y que el giro tiene sus propias magnitudes. Recuperan el movimiento circular de 3° y lo retoman con rigor, junto al movimiento relativo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO CIRCULAR uniforme y variado, las MAGNITUDES ANGULARES (posición, velocidad y aceleración angular) y su relación con las LINEALES, la ACELERACIÓN CENTRÍPETA y TANGENCIAL, el PERÍODO y la FRECUENCIA y la transmisión del movimiento. Estudiamos el MOVIMIENTO RELATIVO y la COMPOSICIÓN DE VELOCIDADES (el bote en el río, el viento) y sus aplicaciones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de movimiento circular (relacionando magnitudes angulares y lineales, aceleración centrípeta) y de movimiento relativo (composición de velocidades de un bote o un avión con corriente o viento). Analizan un sistema de transmisión real y presentan sus cálculos y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento circular y relativo? ¿Cómo lo aprendí? ¿Cómo se relacionan las magnitudes angulares y lineales? ¿Por qué el movimiento depende del sistema de referencia? ¿Dónde lo aplico? Valoramos la física para analizar el movimiento desde distintos puntos de vista con rigor y profundidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y curiosidad científica y valora la física para analizar el movimiento desde distintos puntos de vista.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento circular, las magnitudes angulares y lineales, la aceleración centrípeta y el movimiento relativo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de movimiento circular y relativo y analiza un sistema de transmisión del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Giros y referencias: circular y relativo',
    'Estudio del movimiento circular y relativo con la resolución de problemas y el análisis de un sistema de transmisión.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '5°' AND c.trimestre = 1;
