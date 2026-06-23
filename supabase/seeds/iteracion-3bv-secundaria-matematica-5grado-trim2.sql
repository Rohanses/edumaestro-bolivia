-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bv — Secundaria · Matemática · 5° Grado · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 (funciones-límites) → el álgebra lineal: las
--   matrices, los determinantes y los sistemas, las inecuaciones y la
--   programación lineal.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','5°',2,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de las matrices, los determinantes, los sistemas de ecuaciones y la programación lineal, aplicándolos a la resolución de problemas de optimización de la vida productiva, para fortalecer el razonamiento, el cálculo y la toma de decisiones.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en álgebra lineal y programación lineal. Verbo: Desarrollamos.'),
('Secundaria','Matemática','5°',2,1,
 'Aplicamos las operaciones con matrices y determinantes, la resolución de sistemas y la programación lineal en problemas de optimización del contexto productivo y económico, desarrollando el cálculo, la modelización y la toma de decisiones con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, optimización y decisiones. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','5°',2,
 'Las matrices',
 'La matriz como ordenamiento rectangular de datos. Los tipos de matrices (fila, columna, cuadrada, identidad, nula, transpuesta). Las operaciones con matrices: adición, sustracción, producto por un escalar y producto de matrices. Las propiedades de las operaciones. La aplicación de las matrices a la organización y el procesamiento de datos (tablas, transformaciones). La matriz como herramienta para representar información del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',2,
 'Los determinantes y los sistemas de ecuaciones',
 'El determinante de una matriz cuadrada (2×2 y 3×3) y su cálculo. Las propiedades de los determinantes. La matriz inversa (noción). La resolución de sistemas de ecuaciones lineales por el método matricial: la regla de Cramer y el método de Gauss. Los tipos de soluciones de un sistema. La aplicación de los determinantes y las matrices a la resolución de sistemas y problemas del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',2,
 'Las inecuaciones y los sistemas de inecuaciones',
 'Las inecuaciones lineales con dos variables y su representación gráfica (semiplanos). Los sistemas de inecuaciones lineales y la región factible (región solución). El conjunto de soluciones de un sistema en el plano. Los vértices de la región factible. La interpretación de las restricciones de un problema como inecuaciones. La aplicación a la representación de las condiciones de un problema de producción.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',2,
 'La programación lineal',
 'La programación lineal como método de optimización. La función objetivo (maximizar o minimizar) y las restricciones. El planteo de un problema de programación lineal a partir de una situación del contexto. La región factible y los puntos extremos. La búsqueda del valor óptimo en los vértices de la región factible. La aplicación a problemas de producción, costos, ganancias y recursos. La toma de decisiones óptimas.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Organizar datos: las matrices"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='Las matrices';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Organizamos datos reales en tablas: las ventas de varios productos en varios meses, las notas de un curso por materia. Los estudiantes ven que la información se ordena en filas y columnas. Descubren la matriz como una forma poderosa de organizar y procesar datos, presente en hojas de cálculo y en la informática. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la MATRIZ como ordenamiento rectangular de datos y sus TIPOS (fila, columna, cuadrada, IDENTIDAD, nula, TRANSPUESTA). Estudiamos las OPERACIONES con matrices (adición, producto por un ESCALAR y PRODUCTO de matrices) y sus propiedades, y la aplicación de las matrices a la organización y el procesamiento de datos del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes representan datos reales en matrices y realizan operaciones (sumar matrices de ventas, multiplicar por un escalar, producto de matrices) interpretando el resultado en el contexto. Resuelven una situación que requiera procesar datos con matrices (combinar precios y cantidades) y presentan su procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las matrices? ¿Cómo lo aprendí? ¿Por qué las matrices son útiles para organizar datos? ¿Dónde se usan (hojas de cálculo, informática, gráficos)? ¿Qué me costó del producto de matrices? Valoramos las matrices como herramienta para organizar y procesar la información en la era de los datos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden y rigor en el cálculo y valora las matrices como herramienta para organizar y procesar la información.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la matriz, sus tipos y las operaciones con matrices (adición, producto por escalar, producto de matrices).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Representa datos en matrices, opera con ellas e interpreta los resultados en situaciones del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Organizar datos: las matrices',
    'Estudio de las matrices y sus operaciones con la representación y el procesamiento de datos reales del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Determinantes y sistemas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='Los determinantes y los sistemas de ecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Retomamos un sistema de ecuaciones con varias incógnitas (visto en 3°) y nos preguntamos si hay un método más sistemático para resolverlo, sobre todo con muchas variables. Los estudiantes recuperan los sistemas y las matrices y descubren los determinantes y los métodos matriciales de resolución (Cramer, Gauss). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el DETERMINANTE de una matriz cuadrada (2×2 y 3×3) y su cálculo, sus PROPIEDADES y la MATRIZ INVERSA. Estudiamos la resolución de SISTEMAS de ecuaciones lineales por el método matricial: la REGLA DE CRAMER y el método de GAUSS, y los TIPOS DE SOLUCIONES de un sistema, con aplicaciones a la resolución de problemas del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan determinantes 2×2 y 3×3 y resuelven sistemas de ecuaciones por la regla de Cramer y por Gauss, verificando las soluciones. Plantean y resuelven un problema del contexto (mezclas, precios, producción de varios rubros) mediante un sistema y un método matricial, presentando su procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los determinantes y los sistemas? ¿Cómo lo aprendí? ¿Por qué los métodos matriciales son más sistemáticos? ¿Qué me dice un determinante sobre el sistema? ¿Qué método prefiero y cuándo? Valoramos la potencia y la elegancia del álgebra lineal para resolver problemas con varias variables. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y rigor y valora la potencia y la elegancia del álgebra lineal para resolver problemas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el determinante, sus propiedades y la resolución de sistemas por la regla de Cramer y el método de Gauss.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula determinantes, resuelve sistemas por Cramer y Gauss y plantea y resuelve un problema del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Determinantes y sistemas',
    'Estudio de los determinantes y la resolución matricial de sistemas (Cramer, Gauss) con problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Regiones del plano: inecuaciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='Las inecuaciones y los sistemas de inecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos una situación con varias restricciones: "produzco mesas y sillas; tengo límites de madera, de horas y de presupuesto". Los estudiantes representan cada condición como una desigualdad y se preguntan qué combinaciones son posibles. Recuperan las inecuaciones de 3° y descubren la región factible en el plano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las INECUACIONES LINEALES con dos variables y su representación gráfica (SEMIPLANOS), los SISTEMAS de inecuaciones y la REGIÓN FACTIBLE (región solución) y sus VÉRTICES. Estudiamos cómo interpretar las RESTRICCIONES de un problema como inecuaciones y representar las condiciones de un problema de producción en el plano. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes grafican inecuaciones lineales y determinan la región factible de un sistema, hallando sus vértices. Traducen las restricciones de un problema real de producción a un sistema de inecuaciones y representan la región de soluciones posibles, presentando e interpretando el resultado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las inecuaciones y la región factible? ¿Cómo lo aprendí? ¿Cómo represento las restricciones de un problema? ¿Qué significa la región factible? ¿Por qué importan sus vértices? Valoramos la matemática para representar las condiciones y los límites de las situaciones de producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y orden y valora la matemática para representar las condiciones y los límites de las situaciones reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las inecuaciones lineales con dos variables, los sistemas de inecuaciones y la región factible y sus vértices.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Grafica inecuaciones, determina la región factible y sus vértices y traduce las restricciones de un problema a inecuaciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Regiones del plano: inecuaciones',
    'Estudio de las inecuaciones lineales y la región factible con la representación de las restricciones de un problema de producción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Decidir lo mejor: la programación lineal"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=2 AND titulo='La programación lineal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Retomamos el problema de producir mesas y sillas con recursos limitados y preguntamos: ¿cuántas de cada una conviene producir para ganar lo máximo? Los estudiantes intuyen que entre todas las combinaciones posibles hay una óptima. Recuperan la región factible y descubren la programación lineal como método de optimización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la PROGRAMACIÓN LINEAL como método de OPTIMIZACIÓN: la FUNCIÓN OBJETIVO (maximizar o minimizar) y las RESTRICCIONES. Estudiamos el PLANTEO de un problema a partir de una situación, la REGIÓN FACTIBLE y los PUNTOS EXTREMOS, y la búsqueda del valor ÓPTIMO en los VÉRTICES de la región factible, con aplicaciones a la producción, los costos, las ganancias y los recursos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven un problema completo de programación lineal: definen las variables y la función objetivo, plantean las restricciones, grafican la región factible, hallan los vértices y evalúan la función objetivo en cada uno para encontrar el óptimo. Aplican el método a un caso real de producción o economía de su comunidad y presentan la decisión óptima. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la programación lineal? ¿Cómo lo aprendí? ¿Cómo encuentro la mejor decisión entre muchas posibles? ¿Por qué el óptimo está en un vértice? ¿Cómo aplico esto a la producción y la economía? Valoramos la matemática para tomar decisiones óptimas en la producción y el uso eficiente de los recursos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática para tomar decisiones óptimas y el uso eficiente de los recursos en la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la programación lineal, la función objetivo, las restricciones y la búsqueda del óptimo en los vértices.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Plantea y resuelve un problema de programación lineal y halla la decisión óptima aplicándolo a un caso real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Decidir lo mejor: la programación lineal',
    'Estudio de la programación lineal con la resolución completa de un problema de optimización de la producción.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '5°' AND c.trimestre = 2;
