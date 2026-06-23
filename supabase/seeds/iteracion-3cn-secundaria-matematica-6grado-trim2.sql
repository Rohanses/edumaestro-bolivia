-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cn — Secundaria · Matemática · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (límites) → el CÁLCULO DIFERENCIAL: la derivada,
--   las reglas de derivación, el estudio de funciones con la derivada y la
--   optimización.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','6°',2,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de la derivada, las reglas de derivación, el análisis de funciones y la optimización, a través de la resolución de problemas, para comprender el cálculo diferencial y aplicarlo a la ciencia, la economía y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en derivada, análisis y optimización. Verbo: Desarrollamos.'),
('Secundaria','Matemática','6°',2,1,
 'Investigamos la razón de cambio y la pendiente mediante la derivada y sus reglas, el estudio del crecimiento y los extremos de funciones y los problemas de optimización, para aplicar el cálculo diferencial a situaciones reales de la ciencia y la producción.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en la razón de cambio y la aplicación. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','6°',2,
 'La derivada y su interpretación',
 'La razón de cambio media e instantánea. La derivada como límite del cociente incremental. La interpretación geométrica: la pendiente de la recta tangente. La interpretación física: la velocidad instantánea. La derivada en un punto y la función derivada. La relación entre la derivabilidad y la continuidad. El cálculo de derivadas por definición. La derivada como herramienta para medir el cambio en la ciencia, la economía y la naturaleza.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',2,
 'Las reglas de derivación',
 'Las reglas básicas de derivación: la derivada de una constante, de una potencia, de la suma y la diferencia. La derivada del producto y del cociente. La regla de la cadena (derivada de la función compuesta). Las derivadas de las funciones exponenciales, logarítmicas y trigonométricas. Las derivadas sucesivas (segunda derivada). El cálculo eficiente de derivadas de funciones diversas. La derivación como técnica fundamental del cálculo.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',2,
 'El estudio de funciones con la derivada',
 'El crecimiento y el decrecimiento de una función y el signo de la primera derivada. Los puntos críticos y los máximos y mínimos relativos. La concavidad y los puntos de inflexión con la segunda derivada. El análisis completo de una función con el cálculo (dominio, asíntotas, crecimiento, extremos, concavidad). La representación gráfica precisa de funciones. La interpretación del comportamiento de una función mediante sus derivadas.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',2,
 'La optimización y las aplicaciones',
 'Los problemas de optimización: la búsqueda de valores máximos y mínimos en situaciones reales. El planteamiento de la función objetivo y sus restricciones. La resolución de problemas de máximos y mínimos (área, volumen, costo, ganancia, distancia). Las aplicaciones de la derivada en la física (velocidad, aceleración), la economía (costo e ingreso marginal) y la producción. La modelización y la resolución de problemas de optimización del contexto productivo de Bolivia.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Medir el cambio: la derivada"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='La derivada y su interpretación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos cómo cambia algo instante a instante: la velocidad de un móvil, la pendiente de una curva en un punto exacto. Los estudiantes ven que la razón de cambio media no basta y se necesita la instantánea. Apoyados en los límites de T1, descubren la derivada. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la RAZÓN DE CAMBIO media e INSTANTÁNEA, la DERIVADA como LÍMITE del cociente incremental, su interpretación GEOMÉTRICA (PENDIENTE de la TANGENTE) y FÍSICA (VELOCIDAD instantánea), la derivada en un punto y la FUNCIÓN DERIVADA, la relación entre DERIVABILIDAD y CONTINUIDAD y el cálculo de derivadas por DEFINICIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan derivadas por definición (con el límite del cociente incremental), hallan la ecuación de la recta tangente a una curva en un punto e interpretan la derivada como velocidad en un problema de movimiento. Resuelven problemas que relacionan la derivada con la razón de cambio y presentan sus procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la derivada? ¿Cómo lo aprendí? ¿Qué mide la derivada? ¿Cómo se relaciona con la tangente y la velocidad? ¿Por qué nace del límite? Valoramos la derivada como una de las ideas más poderosas de la matemática para medir el cambio en la ciencia y la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y valora la derivada como idea poderosa para medir el cambio en la ciencia y la naturaleza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la derivada como límite del cociente incremental y su interpretación geométrica y física.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula derivadas por definición, halla la recta tangente e interpreta la derivada como razón de cambio y velocidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir el cambio: la derivada',
    'Estudio de la derivada y su interpretación con el cálculo por definición, la recta tangente y la velocidad instantánea.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las reglas de derivación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='Las reglas de derivación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Comprobamos que derivar por definición es lento y nos preguntamos si hay atajos. Los estudiantes descubren, a partir de patrones, las reglas de derivación que agilizan el cálculo. Construyen un repertorio de reglas para derivar cualquier función con eficiencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las REGLAS de derivación: la derivada de una CONSTANTE, de una POTENCIA, de la SUMA y la DIFERENCIA, del PRODUCTO y del COCIENTE, y la REGLA DE LA CADENA (función compuesta). Estudiamos las derivadas de las funciones EXPONENCIALES, LOGARÍTMICAS y TRIGONOMÉTRICAS y las DERIVADAS SUCESIVAS (segunda derivada). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes derivan funciones de creciente complejidad aplicando las reglas (producto, cociente, cadena) y combinando funciones exponenciales, logarítmicas y trigonométricas. Calculan segundas derivadas y resuelven un conjunto graduado de ejercicios, verificando sus resultados y presentando los procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reglas de derivación? ¿Cómo lo aprendí? ¿Por qué las reglas agilizan el cálculo? ¿Cuándo uso la regla de la cadena? ¿Cómo combino varias reglas? Valoramos las reglas de derivación como una técnica fundamental que vuelve potente y eficiente al cálculo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden y precisión y valora las reglas de derivación como técnica fundamental y eficiente del cálculo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las reglas de derivación, la regla de la cadena y las derivadas de las funciones trascendentes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Deriva funciones complejas aplicando las reglas y la regla de la cadena y calcula derivadas sucesivas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las reglas de derivación',
    'Estudio de las reglas de derivación y la regla de la cadena con la derivación de funciones complejas y sucesivas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Estudiar funciones con la derivada"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='El estudio de funciones con la derivada';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos dónde una función sube, baja, alcanza un pico o un valle, y relacionamos eso con el signo de su derivada. Los estudiantes intuyen que la derivada revela el comportamiento de la función. Aplican las derivadas a estudiar el crecimiento, los extremos y la concavidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el CRECIMIENTO y DECRECIMIENTO y el SIGNO de la PRIMERA DERIVADA, los PUNTOS CRÍTICOS y los MÁXIMOS y MÍNIMOS relativos, la CONCAVIDAD y los PUNTOS DE INFLEXIÓN con la SEGUNDA DERIVADA, y el ANÁLISIS COMPLETO de una función con el cálculo (dominio, asíntotas, crecimiento, extremos, concavidad) y su representación GRÁFICA precisa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes determinan los intervalos de crecimiento, los extremos y la concavidad de funciones usando la primera y la segunda derivada. Realizan el estudio completo de una función con el cálculo y construyen su gráfica precisa, presentando el análisis ordenado de su comportamiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el estudio de funciones con la derivada? ¿Cómo lo aprendí? ¿Qué me dice el signo de la primera derivada? ¿Y la segunda? ¿Cómo construyo una gráfica con el cálculo? Valoramos la derivada como una herramienta que revela con precisión el comportamiento completo de una función. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor analítico y valora la derivada como herramienta que revela el comportamiento completo de una función.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la relación entre las derivadas y el crecimiento, los extremos y la concavidad de una función.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Estudia el crecimiento, los extremos y la concavidad con las derivadas y realiza el análisis y la gráfica completa de una función.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Estudiar funciones con la derivada',
    'Estudio del crecimiento, los extremos y la concavidad con las derivadas y el análisis y la gráfica completa de una función.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Optimizar: lo mejor posible"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=2 AND titulo='La optimización y las aplicaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Nos planteamos problemas reales: ¿qué dimensiones dan el máximo volumen con el mínimo material?, ¿qué producción da la máxima ganancia? Los estudiantes ven que los extremos de una función resuelven problemas de la vida y la producción. Aplican la derivada a la optimización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los problemas de OPTIMIZACIÓN: la búsqueda de MÁXIMOS y MÍNIMOS en situaciones reales, el planteamiento de la FUNCIÓN OBJETIVO y sus RESTRICCIONES y la resolución (ÁREA, VOLUMEN, COSTO, GANANCIA, distancia). Estudiamos las aplicaciones de la derivada en la FÍSICA (velocidad, aceleración), la ECONOMÍA (costo e ingreso MARGINAL) y la producción de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven problemas de optimización: plantean la función objetivo con sus restricciones, derivan y hallan el máximo o mínimo, e interpretan el resultado. Modelan y resuelven un problema de optimización del contexto productivo de Bolivia (envases, costos, producción) y presentan la solución óptima justificada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la optimización? ¿Cómo lo aprendí? ¿Cómo planteo una función objetivo? ¿Cómo encuentro lo mejor posible con la derivada? ¿Cómo se aplica en la producción y la economía? Valoramos el cálculo diferencial como una herramienta poderosa para tomar decisiones óptimas en la ciencia y la producción al concluir la matemática de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora el cálculo diferencial como herramienta para tomar decisiones óptimas en la ciencia y la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los problemas de optimización, la función objetivo y las aplicaciones de la derivada en física y economía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve problemas de optimización planteando la función objetivo y modela un problema del contexto productivo de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Optimizar: lo mejor posible',
    'Estudio de la optimización con la derivada y la resolución de un problema de optimización del contexto productivo de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '6°' AND c.trimestre = 2;
