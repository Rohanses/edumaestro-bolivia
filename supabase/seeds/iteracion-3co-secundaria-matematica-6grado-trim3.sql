-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3co — Secundaria · Matemática · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de la Matemática de Secundaria: la integral indefinida, la integral
--   definida y el área, la estadística inferencial y la probabilidad y la
--   toma de decisiones.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','6°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de la integral indefinida y definida, la estadística inferencial y la probabilidad, a través de la resolución de problemas, para completar la formación en cálculo y datos y aplicarla a la ciencia, la producción y la toma de decisiones.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en integral, estadística y probabilidad. Verbo: Desarrollamos.'),
('Secundaria','Matemática','6°',3,1,
 'Investigamos la integral como operación inversa de la derivada y el cálculo de áreas, y la estadística y la probabilidad para el análisis de datos y la toma de decisiones, para aplicar la matemática a la investigación y la realidad de Bolivia al concluir la secundaria.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación a la investigación y la decisión. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','6°',3,
 'La integral indefinida',
 'La antiderivada o primitiva de una función. La integral indefinida como operación inversa de la derivada. Las integrales inmediatas (potencia, exponencial, logarítmica, trigonométrica). Las propiedades de la integral. Los métodos básicos de integración: por sustitución (cambio de variable) y nociones de integración por partes. La constante de integración y su significado. El cálculo de integrales indefinidas de funciones diversas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',3,
 'La integral definida y el área',
 'La integral definida y la idea de suma de áreas (sumas de Riemann, noción intuitiva). El teorema fundamental del cálculo: la relación entre la derivada y la integral. La regla de Barrow para evaluar integrales definidas. El cálculo del área bajo una curva y del área entre curvas. Las aplicaciones de la integral definida (área, volumen, espacio recorrido, trabajo). La interpretación y la aplicación de la integral a problemas de la ciencia y la producción.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',3,
 'La estadística inferencial',
 'La estadística descriptiva (repaso) y la estadística inferencial. La población y la muestra; el muestreo. Las medidas de tendencia central y de dispersión en el análisis de datos. La distribución normal y sus propiedades (noción). La estimación y la inferencia a partir de muestras. La interpretación crítica de datos, gráficos y estudios estadísticos. La aplicación de la estadística a la investigación y al análisis de la realidad social y productiva de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','6°',3,
 'La probabilidad y la toma de decisiones',
 'La probabilidad: el repaso de los conceptos y la probabilidad condicional. Los sucesos dependientes e independientes. La probabilidad total y el teorema de Bayes (noción). Las distribuciones de probabilidad (binomial, noción). La relación entre la probabilidad y la estadística. La toma de decisiones bajo incertidumbre. La aplicación de la probabilidad y la estadística a un proyecto de investigación sobre un problema real de la comunidad o el país.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La operación inversa: la integral"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=3 AND titulo='La integral indefinida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Nos preguntamos: si conozco la velocidad, ¿puedo recuperar la posición?, es decir, ¿puedo "deshacer" una derivada? Los estudiantes descubren la antiderivada. Recuperan las reglas de derivación de T2 y las invierten para construir la integral indefinida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la ANTIDERIVADA o PRIMITIVA, la INTEGRAL INDEFINIDA como operación INVERSA de la derivada, las INTEGRALES INMEDIATAS (potencia, exponencial, logarítmica, trigonométrica), las PROPIEDADES de la integral, los métodos por SUSTITUCIÓN (cambio de variable) e integración por PARTES (noción) y la CONSTANTE de integración y su significado. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan integrales indefinidas inmediatas y por sustitución, verificando el resultado al derivarlo. Resuelven un conjunto graduado de integrales y un problema en que, a partir de una razón de cambio (velocidad), recuperan la función original (posición), presentando sus procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la integral indefinida? ¿Cómo lo aprendí? ¿Por qué la integral "deshace" la derivada? ¿Para qué sirve la constante de integración? ¿Cómo verifico una integral? Valoramos la integral como la operación inversa de la derivada y una idea central que completa el cálculo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y valora la integral como la operación inversa de la derivada que completa el cálculo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la antiderivada, la integral indefinida, las integrales inmediatas y el método de sustitución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula integrales indefinidas inmediatas y por sustitución y recupera una función a partir de su razón de cambio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La operación inversa: la integral',
    'Estudio de la integral indefinida y el método de sustitución con la recuperación de una función a partir de su razón de cambio.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El área bajo la curva: la integral definida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=3 AND titulo='La integral definida y el área';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Buscamos el área de una región limitada por una curva, aproximándola con rectángulos cada vez más finos. Los estudiantes intuyen que la suma de infinitas franjas da el área exacta. Conectan esta idea con la integral, a través del teorema fundamental del cálculo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la INTEGRAL DEFINIDA y la idea de SUMA de áreas (SUMAS DE RIEMANN), el TEOREMA FUNDAMENTAL DEL CÁLCULO (relación entre DERIVADA e INTEGRAL), la REGLA DE BARROW para evaluar integrales definidas, el cálculo del ÁREA bajo una curva y ENTRE CURVAS, y las aplicaciones (área, VOLUMEN, espacio recorrido, TRABAJO). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes evalúan integrales definidas con la regla de Barrow y calculan el área bajo una curva y entre dos curvas. Aplican la integral definida a un problema real (el espacio recorrido a partir de la velocidad, el área de una región) e interpretan el resultado, presentando el procedimiento completo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la integral definida? ¿Cómo lo aprendí? ¿Por qué la integral calcula el área bajo una curva? ¿Qué dice el teorema fundamental del cálculo? ¿Cómo lo aplico? Valoramos el teorema fundamental del cálculo como una de las grandes síntesis de la matemática que une la derivada y la integral. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y valora el teorema fundamental del cálculo como una gran síntesis que une la derivada y la integral.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la integral definida, el teorema fundamental del cálculo, la regla de Barrow y el cálculo de áreas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Evalúa integrales definidas con la regla de Barrow, calcula áreas y aplica la integral a un problema real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El área bajo la curva: la integral definida',
    'Estudio de la integral definida y el teorema fundamental del cálculo con el cálculo de áreas y una aplicación real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Inferir a partir de los datos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=3 AND titulo='La estadística inferencial';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos cómo una encuesta a una muestra permite estimar lo que piensa toda una población, y cómo se pueden manipular o malinterpretar los datos. Los estudiantes distinguen la estadística descriptiva de la inferencial. Recuperan la estadística de 4°-5° y la profundizan con la inferencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la estadística DESCRIPTIVA e INFERENCIAL, la POBLACIÓN y la MUESTRA y el MUESTREO, las medidas de TENDENCIA CENTRAL y DISPERSIÓN en el análisis, la DISTRIBUCIÓN NORMAL y sus propiedades, la ESTIMACIÓN y la INFERENCIA a partir de muestras y la INTERPRETACIÓN CRÍTICA de datos, gráficos y estudios estadísticos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes diseñan un muestreo, recogen datos sobre un tema de su comunidad y los analizan con medidas de tendencia central y dispersión, infiriendo conclusiones sobre la población con prudencia. Evalúan críticamente un estudio o gráfico estadístico real detectando posibles sesgos, y presentan su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estadística inferencial? ¿Cómo lo aprendí? ¿Cómo infiero algo de la población a partir de una muestra? ¿Por qué importa un buen muestreo? ¿Cómo detecto un dato manipulado? Valoramos la estadística como herramienta para investigar la realidad y para defendernos de la manipulación de los datos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la estadística para investigar la realidad con rigor y asume una actitud crítica frente a la manipulación de datos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la estadística inferencial, el muestreo, la distribución normal y la estimación a partir de muestras.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Diseña un muestreo, analiza datos e infiere conclusiones, y evalúa críticamente un estudio estadístico real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Inferir a partir de los datos',
    'Estudio de la estadística inferencial con un muestreo propio y la evaluación crítica de un estudio estadístico real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Decidir con probabilidad: proyecto final"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=3 AND titulo='La probabilidad y la toma de decisiones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos decisiones bajo incertidumbre: un diagnóstico médico, un pronóstico, un riesgo. Los estudiantes ven cómo la probabilidad ayuda a decidir. Recuperan la probabilidad de 4°-5° y la profundizan con la probabilidad condicional, integrándola con la estadística en un proyecto final. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la PROBABILIDAD CONDICIONAL, los sucesos DEPENDIENTES e INDEPENDIENTES, la PROBABILIDAD TOTAL y el teorema de BAYES (noción), las DISTRIBUCIONES de probabilidad (BINOMIAL), la relación entre PROBABILIDAD y ESTADÍSTICA y la TOMA DE DECISIONES bajo INCERTIDUMBRE, aplicadas a un proyecto de investigación sobre un problema real. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Como proyecto final integrador, los estudiantes investigan un problema real de su comunidad o del país: formulan preguntas, recogen y analizan datos con estadística, calculan probabilidades relevantes y, a partir de ellos, formulan conclusiones y recomendaciones para la toma de decisiones. Presentan su informe de investigación matemática. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la probabilidad y la toma de decisiones? ¿Cómo lo aprendí? ¿Cómo ayuda la probabilidad a decidir con incertidumbre? ¿Cómo integré la estadística y la probabilidad en mi proyecto? ¿Para qué me servirá la matemática? Valoramos la matemática como una herramienta para investigar, decidir y transformar la realidad al culminar la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática como herramienta para investigar, decidir y transformar la realidad al culminar la secundaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la probabilidad condicional, los sucesos dependientes e independientes y la toma de decisiones bajo incertidumbre.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Desarrolla un proyecto de investigación que integra estadística y probabilidad para fundamentar una toma de decisiones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Decidir con probabilidad: proyecto final',
    'Estudio de la probabilidad y la toma de decisiones con un proyecto final que integra estadística y probabilidad sobre un problema real.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '6°' AND c.trimestre = 3;
