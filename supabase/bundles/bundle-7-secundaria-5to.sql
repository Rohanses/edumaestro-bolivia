-- ════════════════════════════════════════════════════════════════════
-- EduMaestro · Catálogo SEP · Secundaria 5° (6 áreas × 3 trimestres)
-- Bundle generado por concatenación de seeds/ (pegar en Supabase SQL Editor).
-- PRERREQUISITO: schema-v2.sql ya ejecutado.
-- ════════════════════════════════════════════════════════════════════


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3bu-secundaria-matematica-5grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bu — Secundaria · Matemática · 5° Grado · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → pre-cálculo: las funciones reales, los límites
--   y la continuidad, las asíntotas y la modelización con funciones.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','5°',1,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de las funciones reales, los límites y la continuidad, aplicándolos al análisis y la modelización de fenómenos del contexto, para fortalecer la abstracción, el razonamiento y la representación gráfica como base del cálculo.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en funciones, límites y continuidad. Verbo: Desarrollamos.'),
('Secundaria','Matemática','5°',1,1,
 'Aplicamos el análisis de las funciones reales, el cálculo de límites y el estudio de la continuidad y las asíntotas en la modelización de situaciones del contexto, desarrollando el razonamiento analítico, el cálculo y la interpretación de gráficas con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, análisis y gráficas. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','5°',1,
 'Las funciones reales',
 'El concepto de función real de variable real. El dominio y el rango y su determinación. Los tipos de funciones (polinómicas, racionales, radicales, exponenciales, logarítmicas, trigonométricas). El álgebra de funciones (suma, resta, producto, cociente) y la composición de funciones. La función inversa. Las características de una función (crecimiento, paridad, simetría) y su lectura gráfica. La modelización con funciones.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',1,
 'El límite de una función',
 'La noción intuitiva de límite. El límite de una función en un punto y en el infinito. Los límites laterales. Las propiedades de los límites y su cálculo. Las indeterminaciones (0/0, ∞/∞) y técnicas para resolverlas (factorización, racionalización). El límite como herramienta para analizar el comportamiento de una función. La interpretación gráfica del límite. La aplicación al estudio de tendencias.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',1,
 'La continuidad y las asíntotas',
 'La continuidad de una función en un punto y en un intervalo. Los tipos de discontinuidad (evitable, de salto, infinita). La relación entre límite y continuidad. Las asíntotas verticales, horizontales y oblicuas y su cálculo mediante límites. El estudio del comportamiento de una función mediante sus asíntotas. La construcción de gráficas a partir del análisis de continuidad y asíntotas. Aplicaciones.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',1,
 'Funciones, modelización y aplicaciones',
 'Las funciones definidas por tramos y la función valor absoluto. La modelización de fenómenos reales con funciones (crecimiento, costos, optimización, periódicos). La interpretación de las funciones en contextos del entorno productivo, económico y científico. La lectura y la elaboración de gráficas para describir y predecir comportamientos. El uso de las funciones para resolver problemas del contexto. El análisis crítico de modelos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo de las funciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Las funciones reales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Retomamos funciones que ya conocemos (lineal, cuadrática, exponencial, trigonométrica) y las reunimos en un solo "mapa". Los estudiantes identifican qué tipo de fenómeno modela cada una. Recuperan las funciones de 3° y 4° y descubren la necesidad de estudiarlas de forma integrada y más profunda como base del cálculo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la FUNCIÓN REAL, el DOMINIO y el RANGO y su determinación, y los TIPOS de funciones (polinómicas, racionales, radicales, exponenciales, logarítmicas, trigonométricas). Estudiamos el ÁLGEBRA de funciones (suma, producto, cociente) y la COMPOSICIÓN, la FUNCIÓN INVERSA y las características (crecimiento, paridad, simetría) con su lectura gráfica, hacia la modelización. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes determinan el dominio y el rango de funciones de distinto tipo, operan y componen funciones y hallan funciones inversas. Elaboran un "catálogo de funciones" con la gráfica, las características y un fenómeno que modela cada tipo, y lo presentan al curso relacionando cada función con su uso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones reales? ¿Cómo lo aprendí? ¿Por qué conviene estudiar las funciones de forma integrada? ¿Cómo determino el dominio de una función? ¿Qué función modela mejor un fenómeno dado? Valoramos las funciones como el gran lenguaje de la matemática para describir el cambio y la relación entre magnitudes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y orden en el análisis y valora las funciones como lenguaje de la matemática para describir el cambio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las funciones reales, su dominio y rango, los tipos de funciones, el álgebra de funciones y la función inversa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Determina dominio y rango, opera y compone funciones, halla inversas y relaciona cada tipo con el fenómeno que modela.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de las funciones',
    'Estudio integrado de las funciones reales con un catálogo de funciones, sus características y los fenómenos que modelan.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Acercarse sin llegar: el límite"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='El límite de una función';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos qué valor "se aproxima" una función cuando x se acerca a un punto, evaluándola en valores cada vez más cercanos en una tabla. Los estudiantes observan una tendencia. Recuperan el comportamiento de las funciones y descubren la idea de límite: el valor al que una función se acerca, aunque no llegue. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la noción de LÍMITE de una función en un PUNTO y en el INFINITO, los LÍMITES LATERALES y las PROPIEDADES de los límites y su cálculo. Estudiamos las INDETERMINACIONES (0/0, ∞/∞) y las técnicas para resolverlas (FACTORIZACIÓN, RACIONALIZACIÓN), y la interpretación gráfica del límite como herramienta para analizar el comportamiento de una función. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan límites de funciones (directos, laterales y al infinito) y resuelven indeterminaciones por factorización y racionalización, verificando con tablas y gráficas. Crean y resuelven ejercicios de límites, y analizan el comportamiento de una función modelando una tendencia del contexto, presentando sus procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el límite de una función? ¿Cómo lo aprendí? ¿Qué significa "acercarse sin llegar"? ¿Cómo resuelvo una indeterminación? ¿Para qué sirve el límite en el estudio de tendencias? Valoramos el límite como una idea profunda y poderosa, puerta de entrada al cálculo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y rigor en el análisis y valora el límite como una idea profunda y puerta de entrada al cálculo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la noción de límite, los límites laterales y al infinito, sus propiedades y las indeterminaciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula límites, resuelve indeterminaciones por factorización y racionalización y analiza tendencias de una función.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Acercarse sin llegar: el límite',
    'Estudio del límite de una función con el cálculo de límites y la resolución de indeterminaciones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Continuidad y asíntotas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='La continuidad y las asíntotas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Comparamos gráficas: una que se dibuja "sin levantar el lápiz" y otra que tiene saltos o se dispara hacia el infinito cerca de un valor. Los estudiantes describen estas diferencias. Recuperan el límite y descubren la continuidad y las asíntotas, que describen el comportamiento global de una función. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la CONTINUIDAD de una función en un punto y en un intervalo y los tipos de DISCONTINUIDAD (evitable, de salto, infinita), con la relación entre LÍMITE y continuidad. Estudiamos las ASÍNTOTAS verticales, horizontales y oblicuas y su cálculo mediante límites, y cómo construir GRÁFICAS a partir del análisis de continuidad y asíntotas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes analizan la continuidad de funciones e identifican y clasifican sus discontinuidades, y calculan las asíntotas de funciones racionales. Construyen la gráfica aproximada de una función a partir de su dominio, sus asíntotas y su continuidad, y presentan su análisis completo del comportamiento de la función. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la continuidad y las asíntotas? ¿Cómo lo aprendí? ¿Qué significa que una función sea continua? ¿Cómo me ayudan las asíntotas a entender una gráfica? ¿Cómo uso el límite para hallarlas? Valoramos el análisis riguroso del comportamiento de las funciones como base del pensamiento matemático avanzado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor analítico y valora el estudio del comportamiento de las funciones como base del pensamiento matemático avanzado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la continuidad, los tipos de discontinuidad y las asíntotas y su cálculo mediante límites.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Analiza la continuidad, clasifica discontinuidades, calcula asíntotas y construye la gráfica de una función racional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Continuidad y asíntotas',
    'Estudio de la continuidad y las asíntotas con la clasificación de discontinuidades y la construcción de gráficas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Modelar la realidad con funciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=1 AND titulo='Funciones, modelización y aplicaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos situaciones reales con datos: una tarifa que cambia por tramos, el costo de producción según la cantidad, el crecimiento de una población. Los estudiantes buscan qué función describe cada caso. Recuperan los tipos de funciones y las aplican a la modelización de fenómenos del contexto. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las funciones DEFINIDAS POR TRAMOS y la función VALOR ABSOLUTO, y la MODELIZACIÓN de fenómenos reales con funciones (crecimiento, costos, optimización, periódicos). Estudiamos la INTERPRETACIÓN de las funciones en contextos productivo, económico y científico, la lectura y elaboración de GRÁFICAS para describir y predecir, y el análisis CRÍTICO de los modelos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes modelan una situación real de su contexto (una tarifa por tramos, un costo de producción, un crecimiento) con la función adecuada, la grafican y la usan para hacer predicciones y tomar decisiones. Analizan críticamente los límites del modelo y presentan su trabajo justificando la elección de la función. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la modelización con funciones? ¿Cómo lo aprendí? ¿Cómo elijo la función que mejor describe un fenómeno? ¿Qué decisiones puedo tomar con un modelo? ¿Qué límites tiene un modelo matemático? Valoramos la matemática como herramienta para describir, predecir y decidir en la vida productiva y científica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática para describir, predecir y decidir y demuestra sentido crítico ante los modelos matemáticos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las funciones definidas por tramos y la modelización de fenómenos reales con funciones y su interpretación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Modela una situación real con la función adecuada, la grafica, predice con ella y analiza críticamente el modelo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Modelar la realidad con funciones',
    'Estudio de la modelización con funciones (por tramos, valor absoluto) aplicada a fenómenos reales del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '5°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3bv-secundaria-matematica-5grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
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


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3bw-secundaria-matematica-5grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bw — Secundaria · Matemática · 5° Grado · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: los vectores, la geometría analítica del espacio, las
--   sucesiones y los límites de sucesiones, y las series.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','5°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los vectores, la geometría analítica del espacio, las sucesiones y las series, aplicándolos a la representación, la medición y el análisis de procesos infinitos, para fortalecer el razonamiento, la abstracción y la visión espacial.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en vectores, espacio, sucesiones y series. Verbo: Desarrollamos.'),
('Secundaria','Matemática','5°',3,1,
 'Aplicamos las operaciones con vectores, la geometría analítica del espacio y el análisis de sucesiones y series en la resolución de problemas del contexto, desarrollando el razonamiento, la visión espacial y la comprensión del infinito con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, visión espacial e infinito. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','5°',3,
 'Los vectores en el plano y el espacio',
 'El vector como magnitud con módulo, dirección y sentido. Los vectores en el plano (R²) y en el espacio (R³): componentes. Las operaciones con vectores: adición, sustracción, producto por un escalar. El módulo de un vector. El producto escalar y el ángulo entre vectores. La perpendicularidad y el paralelismo. Las aplicaciones de los vectores a la física (fuerzas, velocidades) y a la geometría. La representación vectorial de situaciones del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',3,
 'La geometría analítica del espacio',
 'El sistema de coordenadas en el espacio (tres dimensiones). La distancia entre dos puntos y el punto medio en el espacio. La ecuación vectorial y paramétrica de la recta en el espacio (noción). La ecuación del plano (noción). Las posiciones relativas de rectas y planos. La representación de figuras en el espacio. La aplicación de la geometría analítica del espacio a la modelización tridimensional y a la tecnología.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',3,
 'Las sucesiones y su límite',
 'Repaso de las sucesiones y las progresiones (aritmética y geométrica). El término general de una sucesión. La monotonía y el acotamiento de una sucesión. El límite de una sucesión: la noción de convergencia y divergencia. El cálculo de límites de sucesiones sencillas. El número e como límite. La aplicación de las sucesiones a la modelización de procesos discretos (crecimiento, ahorro, fenómenos repetitivos).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',3,
 'Las series y el infinito',
 'La serie como suma de los términos de una sucesión. La suma de una progresión aritmética y geométrica. La serie geométrica y su suma cuando converge (|r| < 1). La idea de suma infinita y la convergencia. Las aplicaciones de las series (interés compuesto, fractales, aproximaciones). La paradoja del infinito y la reflexión matemática sobre lo infinito. La resolución de problemas con series del contexto.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Flechas con dirección: los vectores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Los vectores en el plano y el espacio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Recuperamos la idea de vector que vimos en Física (fuerzas, velocidades) y la llevamos al lenguaje matemático en el plano y el espacio. Los estudiantes representan desplazamientos y fuerzas con flechas y los operan. Profundizan en los vectores con sus componentes y operaciones, como puente entre la geometría y la física. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el VECTOR (módulo, dirección, sentido) en el PLANO (R²) y el ESPACIO (R³) con sus COMPONENTES. Estudiamos las OPERACIONES (adición, producto por un escalar), el MÓDULO, el PRODUCTO ESCALAR y el ÁNGULO entre vectores, la PERPENDICULARIDAD y el PARALELISMO, y las aplicaciones a la física (fuerzas, velocidades) y a la geometría. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes operan con vectores (suman, restan, multiplican por escalar), calculan módulos, productos escalares y ángulos, y determinan si dos vectores son perpendiculares o paralelos. Aplican los vectores a un problema de física o geometría (la resultante de fuerzas, el ángulo entre dos direcciones) y presentan su solución. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los vectores? ¿Cómo lo aprendí? ¿Cómo unen los vectores la geometría y la física? ¿Qué me dice el producto escalar? ¿Dónde uso vectores? Valoramos los vectores como lenguaje común de la matemática y la física para describir el mundo con dirección y sentido. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y rigor y valora los vectores como lenguaje común de la matemática y la física.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los vectores en R² y R³, sus operaciones, el módulo, el producto escalar y el ángulo entre vectores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Opera con vectores, calcula módulos, productos escalares y ángulos y los aplica a un problema de física o geometría.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Flechas con dirección: los vectores',
    'Estudio de los vectores en el plano y el espacio con sus operaciones y su aplicación a la física y la geometría.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Geometría en tres dimensiones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='La geometría analítica del espacio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Pensamos cómo se ubica un punto en el espacio (no solo en una hoja): la posición de un dron, la esquina de una habitación, un objeto 3D en una computadora. Los estudiantes ven que hacen falta tres coordenadas. Recuperan la geometría analítica del plano de 3° y los vectores, y descubren la geometría analítica del espacio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el sistema de COORDENADAS en el ESPACIO (tres dimensiones), la DISTANCIA entre dos puntos y el PUNTO MEDIO. Estudiamos la ecuación VECTORIAL y PARAMÉTRICA de la RECTA en el espacio y la ecuación del PLANO, las posiciones RELATIVAS de rectas y planos, y la aplicación de la geometría analítica del espacio a la modelización tridimensional y la tecnología (gráficos 3D). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes ubican puntos en el espacio, calculan distancias y puntos medios y escriben la ecuación de una recta o un plano a partir de datos. Modelan una situación tridimensional (la trayectoria de un dron, una estructura) con coordenadas y ecuaciones del espacio, y presentan su representación analizando las posiciones relativas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geometría analítica del espacio? ¿Cómo lo aprendí? ¿Cómo describo posiciones y figuras en 3D con números? ¿Dónde se usa (gráficos por computadora, drones, arquitectura)? ¿Qué me costó visualizar en el espacio? Valoramos la matemática para representar y manejar el espacio tridimensional, base de la tecnología 3D. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra visión espacial y rigor y valora la matemática para representar el espacio tridimensional y la tecnología 3D.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las coordenadas en el espacio, la distancia, el punto medio y las ecuaciones de la recta y el plano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Ubica puntos, calcula distancias y escribe ecuaciones en el espacio y modela una situación tridimensional del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Geometría en tres dimensiones',
    'Estudio de la geometría analítica del espacio con la modelización de una situación tridimensional del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Hacia dónde van las sucesiones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Las sucesiones y su límite';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos sucesiones que se acercan a un valor: 1, 1/2, 1/3, 1/4… que se aproxima a 0, o un ahorro que tiende a un tope. Los estudiantes calculan más términos y notan la tendencia. Recuperan las progresiones de 3° y el límite de funciones de 5° T1 y descubren el límite de una sucesión y la idea de convergencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos las SUCESIONES y las PROGRESIONES y el TÉRMINO GENERAL, e introducimos la MONOTONÍA y el ACOTAMIENTO. Sistematizamos el LÍMITE de una sucesión: la CONVERGENCIA y la DIVERGENCIA, el cálculo de límites de sucesiones sencillas y el NÚMERO e como límite. Aplicamos las sucesiones a la modelización de procesos discretos (crecimiento, ahorro, fenómenos repetitivos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes analizan sucesiones determinando si son monótonas y acotadas y calculan límites de sucesiones sencillas, decidiendo si convergen o divergen. Modelan un proceso discreto del contexto (un ahorro que se aproxima a un tope, un crecimiento) con una sucesión y analizan su tendencia, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las sucesiones y su límite? ¿Cómo lo aprendí? ¿Qué significa que una sucesión converja? ¿Cómo modelo un proceso que se acerca a un tope? ¿Qué relación hay con el límite de funciones? Valoramos la matemática para describir y predecir procesos que se aproximan a un valor con el paso del tiempo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor analítico y valora la matemática para describir y predecir procesos que tienden a un valor.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la monotonía, el acotamiento y el límite de una sucesión y la convergencia y la divergencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Analiza la monotonía y el acotamiento, calcula límites de sucesiones y modela un proceso discreto del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hacia dónde van las sucesiones',
    'Estudio del límite de las sucesiones (convergencia) con la modelización de un proceso discreto del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Sumar infinito: las series"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Las series y el infinito';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos una paradoja: si avanzo la mitad de la distancia, luego la mitad de lo que falta, y así infinitamente, ¿llego alguna vez? Los estudiantes suman 1/2 + 1/4 + 1/8 + … y se sorprenden de que el total se acerca a 1. Recuperan las progresiones geométricas y descubren las series y la suma infinita. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la SERIE como suma de los términos de una sucesión, la SUMA de una progresión aritmética y geométrica, y la SERIE GEOMÉTRICA y su suma cuando CONVERGE (|r| < 1). Estudiamos la idea de SUMA INFINITA y la CONVERGENCIA, las aplicaciones (interés compuesto, fractales, aproximaciones) y la reflexión matemática sobre lo INFINITO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan la suma de progresiones y de series geométricas convergentes, y determinan si una serie geométrica converge o diverge. Aplican las series a un caso real (el valor de una inversión, una aproximación, un patrón fractal) y presentan su análisis, reflexionando sobre cómo una suma de infinitos términos puede dar un valor finito. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las series y el infinito? ¿Cómo lo aprendí? ¿Cómo puede una suma de infinitos términos dar un resultado finito? ¿Qué aplicaciones tiene? ¿Qué me hizo pensar la idea de infinito? Valoramos la matemática como un saber capaz de dominar y comprender el infinito, una de las ideas más profundas del pensamiento humano. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra asombro intelectual ante el infinito y valora la matemática como saber capaz de comprenderlo y dominarlo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la serie, la suma de progresiones, la serie geométrica y su convergencia y la idea de suma infinita.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula sumas de series geométricas convergentes, decide su convergencia y las aplica a un caso real del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sumar infinito: las series',
    'Estudio de las series y la convergencia con el cálculo de sumas infinitas y su aplicación a un caso real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '5°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3bx-secundaria-comunicacion-5grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bx — Secundaria · Comunicación y Lenguajes · 5° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la literatura española, la gramática del texto,
--   los textos especializados y el análisis literario.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura española, la gramática del texto, los textos especializados y el análisis literario, para fortalecer el pensamiento crítico, la expresión escrita rigurosa y la apreciación de la cultura literaria hispánica.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura española, gramática textual y análisis. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','5°',1,1,
 'Analizamos la literatura española clásica, la coherencia y cohesión del texto y los textos especializados, y producimos textos rigurosos, valorando la lengua y la literatura como patrimonio y herramienta del conocimiento.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis literario y producción rigurosa. Verbo: Analizamos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',1,
 'La literatura española: de la Edad Media al Siglo de Oro',
 'La literatura española medieval (el Cantar de Mio Cid, el Mester de Clerecía, La Celestina). El Renacimiento y el Siglo de Oro: la poesía (Garcilaso, San Juan de la Cruz), la novela picaresca y Cervantes (Don Quijote de la Mancha). El Barroco (Quevedo, Góngora, el teatro de Lope de Vega y Calderón). El contexto histórico y los temas. La influencia de la literatura española en la hispanoamericana. La lectura y el comentario de fragmentos representativos.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',1,
 'La gramática del texto: coherencia y cohesión',
 'La lingüística del texto. Las propiedades del texto: adecuación, coherencia y cohesión. Los mecanismos de cohesión: la referencia, la elipsis, la sustitución, los conectores y la repetición. La progresión temática (tema y rema). La estructura del párrafo y del texto. Los marcadores del discurso. La revisión de la coherencia y la cohesión en los textos propios. La construcción de textos bien estructurados y conectados.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',1,
 'Los textos especializados y técnicos',
 'Los textos especializados según el ámbito (científico, técnico, jurídico, administrativo). Las características del lenguaje especializado: precisión, objetividad, terminología. El informe técnico, el manual de instrucciones, el texto científico y el documento administrativo (la solicitud, la carta formal, el acta). La estructura y el registro de cada tipo. La comprensión y la producción de textos especializados del contexto académico y laboral.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',1,
 'El análisis literario',
 'El análisis literario como interpretación rigurosa de la obra. Los niveles del análisis: el tema y el contenido, la estructura, los personajes, el narrador o la voz, el tiempo y el espacio, el estilo y los recursos literarios. El contexto del autor y de la obra. Las corrientes de la crítica literaria (noción). La elaboración de un comentario de texto literario fundamentado. La lectura crítica y el goce estético de la literatura.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El Siglo de Oro de las letras españolas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='La literatura española: de la Edad Media al Siglo de Oro';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento del Quijote y una breve poesía del Siglo de Oro y conversamos sobre por qué siguen siendo obras maestras de nuestra lengua. Los estudiantes reconocen el origen español de mucha de la literatura que conocen. Recuperan la literatura universal moderna de 4° y se centran en la literatura española y su Siglo de Oro. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA ESPAÑOLA: la MEDIEVAL (Cantar de Mio Cid, Mester de Clerecía, La Celestina), el RENACIMIENTO y el SIGLO DE ORO (la poesía de Garcilaso y San Juan, la novela PICARESCA y CERVANTES con el Quijote) y el BARROCO (QUEVEDO, GÓNGORA, el teatro de Lope y Calderón). Analizamos el contexto, los temas y la influencia en la literatura hispanoamericana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan un autor u obra de la literatura española (el Quijote, la picaresca, el teatro del Siglo de Oro) y elaboran un análisis o una exposición sobre su importancia y su influencia. Comentan un fragmento representativo relacionándolo con su contexto y presentan sus trabajos valorando el legado de las letras hispánicas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura española clásica? ¿Cómo lo aprendí? ¿Por qué el Quijote es una obra universal? ¿Cómo influyó la literatura española en la nuestra? ¿Qué obra me gustaría leer? Valoramos la literatura española como raíz compartida de la lengua y la cultura hispanoamericana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura española como raíz compartida de la lengua y la cultura hispanoamericana y cultiva el hábito lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura española medieval, del Siglo de Oro y del Barroco, sus autores, obras y su influencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un autor u obra de la literatura española y comenta un fragmento relacionándolo con su contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Siglo de Oro de las letras españolas',
    'Estudio de la literatura española clásica con la investigación de un autor u obra y el comentario de un fragmento.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Tejer el texto: coherencia y cohesión"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='La gramática del texto: coherencia y cohesión';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos dos textos sobre el mismo tema: uno con ideas sueltas y repeticiones, y otro bien hilado con conectores y referencias. Los estudiantes identifican qué hace que el segundo "fluya". Recuperan la oración compuesta y los conectores de 2°-3° y descubren la gramática del texto: la coherencia y la cohesión. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LINGÜÍSTICA DEL TEXTO y las propiedades del texto: ADECUACIÓN, COHERENCIA y COHESIÓN. Estudiamos los mecanismos de cohesión (la REFERENCIA, la ELIPSIS, la SUSTITUCIÓN, los CONECTORES, la repetición), la PROGRESIÓN TEMÁTICA (tema y rema), la estructura del PÁRRAFO y los MARCADORES del discurso, y la revisión de la coherencia y la cohesión en los textos propios. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan la cohesión de un texto identificando sus mecanismos (referencias, conectores, elipsis) y reescriben un texto poco cohesionado mejorándolo. Revisan y editan un texto propio aplicando los mecanismos de cohesión y la progresión temática, y comparan la versión inicial con la mejorada, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la coherencia y la cohesión del texto? ¿Cómo lo aprendí? ¿Por qué un texto bien cohesionado se entiende mejor? ¿Qué mecanismo me ayuda más a hilar las ideas? ¿Cómo mejoré mi escritura? Valoramos la lingüística del texto como herramienta para escribir con claridad, orden y elegancia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra cuidado y autoexigencia en la escritura y valora la cohesión textual para escribir con claridad y orden.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las propiedades del texto y los mecanismos de cohesión, la progresión temática y los marcadores del discurso.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza la cohesión de un texto, reescribe textos mejorando su cohesión y revisa y edita sus propios textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Tejer el texto: coherencia y cohesión',
    'Estudio de la gramática del texto y la cohesión con la revisión y mejora de textos propios y ajenos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Escribir con precisión: textos especializados"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='Los textos especializados y técnicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Revisamos un manual de instrucciones, un informe técnico, una solicitud formal y un texto científico, y notamos que cada ámbito tiene su forma de escribir. Los estudiantes reconocen el lenguaje preciso y objetivo de estos textos. Recuperan los textos académicos de 3° y avanzan a los textos especializados del mundo académico y laboral. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los TEXTOS ESPECIALIZADOS según el ámbito (CIENTÍFICO, TÉCNICO, JURÍDICO, ADMINISTRATIVO) y las características del LENGUAJE especializado (PRECISIÓN, OBJETIVIDAD, TERMINOLOGÍA). Estudiamos el INFORME TÉCNICO, el MANUAL de instrucciones, el texto científico y los documentos ADMINISTRATIVOS (la solicitud, la carta formal, el acta), su estructura y su registro. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes producen un texto especializado de utilidad real (un informe técnico sencillo, un manual de instrucciones, una solicitud formal o un acta) aplicando el lenguaje, la estructura y el registro adecuados. Lo revisan con una pauta de precisión y objetividad y lo presentan, valorando su utilidad para la vida académica y laboral. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos especializados? ¿Cómo lo aprendí? ¿Por qué cada ámbito tiene su forma de escribir? ¿Por qué importan la precisión y la objetividad? ¿Cómo me servirá en mi futuro estudio o trabajo? Valoramos la escritura especializada como una competencia clave para la vida académica, laboral y ciudadana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la escritura especializada como competencia clave para la vida académica, laboral y ciudadana y demuestra rigor.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los textos especializados, el lenguaje técnico y la estructura del informe, el manual y los documentos administrativos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce un texto especializado (informe, manual, solicitud o acta) con el lenguaje, la estructura y el registro adecuados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir con precisión: textos especializados',
    'Estudio de los textos especializados y técnicos con la producción de un texto de utilidad real (informe, manual o documento).',
    'productiva', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Interpretar la obra: el análisis literario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=1 AND titulo='El análisis literario';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema o un cuento y, en lugar de quedarnos en "me gustó", nos preguntamos: ¿de qué trata en el fondo?, ¿cómo está construido?, ¿qué recursos usa?, ¿qué quiso decir el autor? Los estudiantes descubren que una obra se puede analizar a fondo. Recuperan los géneros y recursos literarios y aprenden el análisis literario riguroso. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el ANÁLISIS LITERARIO como interpretación rigurosa de la obra y sus NIVELES: el TEMA y el contenido, la ESTRUCTURA, los PERSONAJES, el NARRADOR o la voz, el TIEMPO y el ESPACIO, el ESTILO y los recursos. Estudiamos el CONTEXTO del autor y la obra, nociones de CRÍTICA LITERARIA y la elaboración de un COMENTARIO DE TEXTO fundamentado, con goce estético. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen una obra o un texto literario y elaboran un comentario de texto completo, analizando el tema, la estructura, los personajes, el narrador, el estilo y el contexto, con una valoración fundamentada. Comparten sus comentarios en un coloquio literario del aula, argumentando sus interpretaciones con respeto. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis literario? ¿Cómo lo aprendí? ¿Por qué analizar una obra enriquece su lectura? ¿Qué nivel de análisis me resultó más revelador? ¿Cómo fundamento mi interpretación? Valoramos el análisis literario como camino para comprender en profundidad y disfrutar plenamente la literatura. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el análisis literario como camino para comprender y disfrutar la literatura y argumenta sus interpretaciones con respeto.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los niveles del análisis literario (tema, estructura, personajes, narrador, estilo) y el comentario de texto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Elabora un comentario de texto literario completo analizando sus niveles con una valoración fundamentada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Interpretar la obra: el análisis literario',
    'Estudio del análisis literario con la elaboración de un comentario de texto completo y un coloquio literario.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '5°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3by-secundaria-comunicacion-5grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3by — Secundaria · Comunicación y Lenguajes · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 → la literatura contemporánea, el periodismo,
--   la comunicación digital y audiovisual y la comunicación oral profesional.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',2,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura contemporánea, el periodismo, la comunicación digital y audiovisual y la comunicación oral profesional, para fortalecer el pensamiento crítico, la expresión y la competencia comunicativa en distintos medios.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura contemporánea, medios y comunicación profesional. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','5°',2,1,
 'Analizamos la literatura contemporánea y los medios de comunicación, y producimos textos periodísticos, mensajes digitales y discursos orales profesionales, valorando la comunicación crítica y ética en la sociedad de la información.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción mediática y comunicación profesional. Verbo: Analizamos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',2,
 'La literatura contemporánea',
 'La literatura española e hispanoamericana del siglo XX y XXI. La Generación del 27 (Lorca, Alberti). La literatura de posguerra. El boom hispanoamericano y el realismo mágico (revisión). La poesía y la narrativa contemporáneas. Las nuevas tendencias y voces (literatura actual, microrrelato, literatura digital). Los temas de la literatura contemporánea. La lectura crítica y la apreciación de la diversidad de la literatura actual.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',2,
 'El periodismo y la comunicación social',
 'El periodismo y su función social. Los géneros periodísticos: informativos (noticia, reportaje, entrevista, crónica) y de opinión (editorial, columna, artículo, crítica). La estructura de la noticia (pirámide invertida, las 5W). La redacción periodística: claridad, veracidad, objetividad. La ética periodística y la responsabilidad social. El análisis crítico de la información. La producción de textos periodísticos para un medio escolar o comunitario.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',2,
 'La comunicación digital y audiovisual',
 'La comunicación en la era digital. El lenguaje audiovisual y multimedia: imagen, sonido, texto y movimiento. Los géneros digitales (blog, podcast, video, redes sociales). La producción de contenidos digitales responsables. La narrativa audiovisual (el guion, el storyboard, la edición básica). La alfabetización digital y mediática. La ciudadanía digital, la huella digital y el uso ético y seguro de las tecnologías. La comunicación creativa en medios digitales.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',2,
 'La comunicación oral profesional',
 'La comunicación oral en contextos profesionales y académicos. La exposición y la presentación profesional con apoyos visuales. La entrevista (de trabajo, periodística) y sus técnicas. La conversación, la reunión y la negociación. La comunicación asertiva y la escucha activa. Los recursos verbales, paraverbales y no verbales. El manejo del público, del tiempo y de los nervios. La preparación y la realización de una comunicación oral profesional.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Voces contemporáneas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='La literatura contemporánea';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema de Lorca y un microrrelato actual, y comentamos cómo la literatura sigue viva y se renueva. Los estudiantes reconocen formas nuevas (microrrelato, literatura digital). Recuperan las vanguardias y el boom de 3°-4° y completan el panorama con la literatura contemporánea española e hispanoamericana. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA CONTEMPORÁNEA: la GENERACIÓN DEL 27 (Lorca, Alberti), la literatura de POSGUERRA, el BOOM hispanoamericano y el realismo mágico, la poesía y la narrativa CONTEMPORÁNEAS y las nuevas tendencias (microrrelato, LITERATURA DIGITAL). Analizamos los temas de la literatura actual y promovemos la lectura crítica y la apreciación de su diversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan una obra o un autor de la literatura contemporánea y elaboran una reseña o un análisis crítico. Crean su propia obra breve en una forma actual (un microrrelato, un poema visual, un texto para redes) y la comparten en una muestra de literatura contemporánea del aula, explicando su propuesta. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura contemporánea? ¿Cómo lo aprendí? ¿Cómo se renueva la literatura en nuestra época? ¿Qué forma actual me atrae más? ¿Por qué la literatura sigue siendo importante hoy? Valoramos la literatura contemporánea como expresión viva, diversa y en constante renovación de la creatividad humana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura contemporánea como expresión viva y diversa de la creatividad y disfruta de la lectura y la creación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura contemporánea, sus corrientes y nuevas tendencias y sus temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una obra contemporánea y crea su propia obra breve en una forma actual.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Voces contemporáneas',
    'Estudio de la literatura contemporánea con el análisis de una obra y la creación de una obra breve en forma actual.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Contar la realidad: el periodismo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='El periodismo y la comunicación social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos una noticia, un reportaje y una columna de opinión sobre un mismo tema. Los estudiantes distinguen lo que informa de lo que opina y reconocen la estructura de la noticia. Recuperan los géneros periodísticos y el análisis del discurso de 1°-3° y profundizan en el periodismo y la comunicación social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el PERIODISMO y su función social, los GÉNEROS periodísticos INFORMATIVOS (noticia, reportaje, entrevista, crónica) y de OPINIÓN (editorial, columna, artículo, crítica). Estudiamos la estructura de la NOTICIA (pirámide invertida, las 5W), la REDACCIÓN periodística (claridad, veracidad, objetividad), la ÉTICA periodística y el análisis crítico de la información. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes producen textos periodísticos para un medio escolar o comunitario: investigan un hecho real, redactan una noticia con su estructura y un texto de opinión, y los editan según las normas periodísticas y éticas. Publican un boletín o periódico escolar y reflexionan sobre la responsabilidad de informar. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el periodismo? ¿Cómo lo aprendí? ¿Por qué el periodismo es importante para la democracia? ¿Qué diferencia hay entre informar y opinar? ¿Qué responsabilidad ética tiene quien informa? Valoramos el periodismo veraz y ético como pilar de una sociedad informada y democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el periodismo veraz y ético como pilar de una sociedad informada y democrática y asume la responsabilidad de informar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los géneros periodísticos, la estructura de la noticia, la redacción periodística y la ética del periodismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce textos periodísticos (noticia y opinión) con su estructura y ética para un medio escolar o comunitario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Contar la realidad: el periodismo',
    'Estudio del periodismo y sus géneros con la producción de textos periodísticos para un medio escolar o comunitario.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Comunicar en lo digital y audiovisual"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='La comunicación digital y audiovisual';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos un video corto, un podcast y una publicación de redes que comunican bien, y otros que confunden o engañan. Los estudiantes reconocen el lenguaje audiovisual (imagen, sonido, texto, movimiento). Recuperan los textos multimodales de 4° y profundizan en la comunicación digital y audiovisual y su producción responsable. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN DIGITAL y el LENGUAJE AUDIOVISUAL y multimedia (imagen, sonido, texto, movimiento), los GÉNEROS DIGITALES (blog, PODCAST, video, redes), la producción de CONTENIDOS responsables y la NARRATIVA audiovisual (guion, storyboard, edición básica). Reflexionamos sobre la ALFABETIZACIÓN DIGITAL, la CIUDADANÍA DIGITAL, la huella digital y el uso ético y seguro de las tecnologías. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes producen un contenido digital responsable (un video corto, un podcast, una campaña en redes) sobre un tema de interés comunitario: planifican el guion o storyboard, lo realizan con los recursos disponibles y lo difunden cuidando la ética y la seguridad digital. Presentan su producto y reflexionan sobre su impacto. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación digital y audiovisual? ¿Cómo lo aprendí? ¿Cómo comunico bien con imagen y sonido? ¿Cómo cuido mi huella digital y la ética en línea? ¿Cómo uso las tecnologías para el bien común? Valoramos la comunicación digital creativa, responsable y ética como competencia clave del siglo XXI. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una comunicación digital creativa, responsable y ética y valora la ciudadanía digital y el cuidado de la huella digital.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el lenguaje audiovisual, los géneros digitales, la narrativa audiovisual y la ciudadanía digital.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica y produce un contenido digital responsable (video, podcast o campaña) sobre un tema comunitario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comunicar en lo digital y audiovisual',
    'Estudio de la comunicación digital y audiovisual con la producción de un contenido digital responsable para la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Hablar como profesionales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=2 AND titulo='La comunicación oral profesional';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Simulamos situaciones reales del futuro: una entrevista de trabajo, una presentación ante un jurado, una negociación. Los estudiantes notan que comunicar bien en estos contextos abre puertas. Recuperan la oratoria y el debate de 3°-4° y avanzan a la comunicación oral profesional y académica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN ORAL PROFESIONAL y académica: la EXPOSICIÓN y la presentación con apoyos visuales, la ENTREVISTA (de trabajo, periodística) y sus técnicas, la reunión y la NEGOCIACIÓN, la comunicación ASERTIVA y la ESCUCHA ACTIVA, los recursos verbales, PARAVERBALES y no verbales y el manejo del público, del tiempo y de los nervios. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y realizan una comunicación oral profesional (una presentación con apoyo visual, una entrevista de trabajo simulada o una negociación), aplicando la asertividad, la escucha activa y los recursos verbales y no verbales. Se coevalúan con una pauta y reflexionan sobre su desempeño y sus áreas de mejora. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación oral profesional? ¿Cómo lo aprendí? ¿Qué hice bien y qué mejorar en una entrevista o presentación? ¿Cómo manejo los nervios y comunico con seguridad? ¿Por qué esto me servirá en mi futuro? Valoramos la comunicación oral profesional, asertiva y respetuosa como competencia clave para la vida y el trabajo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Se comunica con asertividad y respeto, escucha activamente y valora la comunicación oral profesional para la vida y el trabajo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la exposición profesional, la entrevista, la negociación, la asertividad y los recursos de la comunicación oral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Prepara y realiza una comunicación oral profesional aplicando la asertividad, la escucha activa y los recursos verbales y no verbales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hablar como profesionales',
    'Estudio de la comunicación oral profesional con la preparación y realización de una presentación, entrevista o negociación.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '5°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3bz-secundaria-comunicacion-5grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bz — Secundaria · Comunicación y Lenguajes · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la literatura boliviana en profundidad, la investigación
--   lingüística y literaria, las lenguas de Bolivia y la planificación
--   lingüística, y un proyecto de investigación o producción.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',3,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura boliviana, la investigación lingüística y literaria, las lenguas de Bolivia y un proyecto de investigación, para fortalecer la identidad cultural, el pensamiento crítico y la producción rigurosa del conocimiento.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura boliviana, investigación y lenguas. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','5°',3,1,
 'Valoramos la literatura y las lenguas de Bolivia y producimos una investigación lingüística o literaria, asumiendo la lengua y la literatura como expresión de la identidad y herramienta del conocimiento al concluir el quinto grado.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en identidad cultural y producción investigativa. Verbo: Valoramos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',3,
 'La literatura boliviana en profundidad',
 'La historia de la literatura boliviana: la época colonial, la literatura del siglo XIX (el costumbrismo, el romanticismo), el modernismo (Ricardo Jaimes Freyre, Franz Tamayo), la novela del siglo XX (la novela del Chaco, el indigenismo: Alcides Arguedas, la narrativa social), la poesía boliviana y la literatura contemporánea. La literatura oral de los pueblos indígena originarios. Los grandes temas de la literatura nacional. La lectura crítica de obras representativas.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',3,
 'La investigación lingüística y literaria',
 'La investigación en el campo del lenguaje y la literatura. El método de investigación: la pregunta, el objeto de estudio, las hipótesis, la recolección y el análisis de datos. Las fuentes y la bibliografía. La monografía y el ensayo de investigación. La cita, la referencia y las normas de presentación (APA, nociones). La ética de la investigación y el respeto a las fuentes. La elaboración de un trabajo de investigación lingüística o literaria.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',3,
 'Las lenguas de Bolivia y la planificación lingüística',
 'El panorama de las lenguas de Bolivia: el castellano y los idiomas indígena originarios oficiales. La situación, la vitalidad y la diversidad de las lenguas. La planificación lingüística y la política lingüística del Estado Plurinacional (Ley 269 de Derechos Lingüísticos). La normalización, la normativización y la revitalización de las lenguas originarias. La educación intracultural, intercultural y plurilingüe. El bilingüismo y el plurilingüismo como derecho y patrimonio.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',3,
 'Proyecto de investigación o producción comunicativa',
 'La integración de las competencias del año en un proyecto de investigación o producción. La elección y delimitación del tema (literario, lingüístico o comunicativo). La planificación, el desarrollo y la presentación del proyecto. La investigación con rigor o la producción de una obra comunicativa de calidad. El trabajo individual o en equipo. La presentación pública o la publicación. La autoevaluación del proceso. El aporte del proyecto a la comunidad y al conocimiento.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El gran panorama de las letras bolivianas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='La literatura boliviana en profundidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento de una novela del Chaco y de un poema de Tamayo, y comentamos cómo la literatura boliviana cuenta nuestra historia y nuestra alma. Los estudiantes reconocen autores vistos en grados anteriores. Recuperan la literatura boliviana de 2°-4° y la organizan en un panorama histórico completo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la HISTORIA de la LITERATURA BOLIVIANA: la época COLONIAL, el siglo XIX (COSTUMBRISMO, romanticismo), el MODERNISMO (Jaimes Freyre, TAMAYO), la novela del siglo XX (la novela del CHACO, el INDIGENISMO de ARGUEDAS, la narrativa social), la POESÍA y la literatura CONTEMPORÁNEA y la literatura ORAL de los pueblos. Identificamos los grandes TEMAS nacionales con lectura crítica de obras. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes elaboran una línea de tiempo o un panorama crítico de la literatura boliviana con sus etapas, autores y obras, y profundizan en una obra o un autor mediante un análisis literario. Organizan una antología comentada o una exposición de las letras bolivianas y la presentan valorando el patrimonio literario nacional. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana? ¿Cómo lo aprendí? ¿Cómo refleja nuestra literatura la historia y la identidad de Bolivia? ¿Qué etapa o autor me marcó? ¿Por qué valorar a nuestros escritores? Valoramos la literatura boliviana como patrimonio, memoria e identidad del Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como patrimonio, memoria e identidad del Estado Plurinacional y cultiva el hábito lector crítico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la historia de la literatura boliviana, sus etapas, autores, obras y temas y la literatura oral de los pueblos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Elabora un panorama crítico de la literatura boliviana y profundiza en una obra o autor con un análisis literario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El gran panorama de las letras bolivianas',
    'Estudio en profundidad de la literatura boliviana con un panorama crítico y el análisis de una obra o autor.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Investigar el lenguaje y la literatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='La investigación lingüística y literaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Partimos de una pregunta sobre el lenguaje o la literatura de nuestro entorno: ¿cómo hablan los jóvenes de mi barrio?, ¿qué temas trata un autor local? Los estudiantes ven que se puede investigar con método. Recuperan los textos académicos de 3° y la monografía y aprenden la investigación lingüística y literaria. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la INVESTIGACIÓN en lenguaje y literatura: el MÉTODO (la pregunta, el objeto de estudio, las HIPÓTESIS, la recolección y el análisis de datos), las FUENTES y la bibliografía, la MONOGRAFÍA y el ensayo de investigación, la CITA y la REFERENCIA y las normas de presentación (APA), y la ÉTICA de la investigación y el respeto a las fuentes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes formulan una pregunta de investigación sobre un tema lingüístico o literario de su contexto, diseñan un plan (objeto, hipótesis, fuentes, método), recogen y analizan datos y redactan un breve trabajo de investigación con citas y referencias correctas. Lo presentan, valorando el rigor y la honestidad intelectual. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la investigación lingüística y literaria? ¿Cómo lo aprendí? ¿Cómo se investiga con método un tema del lenguaje o la literatura? ¿Por qué debo citar y respetar las fuentes? ¿Cómo me servirá para mi futuro académico? Valoramos la investigación rigurosa y honesta como camino para construir conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra honestidad intelectual y rigor y valora la investigación como camino para construir conocimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el método de investigación lingüística y literaria, la monografía y las normas de cita y referencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Diseña y desarrolla un trabajo de investigación lingüística o literaria con método, citas y referencias correctas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Investigar el lenguaje y la literatura',
    'Estudio de la investigación lingüística y literaria con el desarrollo de un breve trabajo de investigación con método y citas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las lenguas de Bolivia: derecho y patrimonio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='Las lenguas de Bolivia y la planificación lingüística';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre cuántas lenguas se hablan en Bolivia, cuáles conocen los estudiantes y cuáles están en peligro. Reflexionamos sobre por qué el Estado promueve las lenguas originarias. Recuperan la sociolingüística de 4° y profundizan en las lenguas de Bolivia y su planificación lingüística como política del Estado Plurinacional. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el panorama de las LENGUAS DE BOLIVIA (el castellano y los idiomas indígena originarios oficiales), su situación, VITALIDAD y diversidad. Estudiamos la PLANIFICACIÓN y la POLÍTICA LINGÜÍSTICA del Estado Plurinacional (Ley 269 de Derechos Lingüísticos), la NORMALIZACIÓN, normativización y REVITALIZACIÓN de las lenguas, la EDUCACIÓN intracultural, intercultural y plurilingüe y el bilingüismo como DERECHO y PATRIMONIO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan la situación de una lengua originaria de Bolivia (hablantes, vitalidad, esfuerzos de revitalización, normativización) y elaboran un informe o un mapa lingüístico. Proponen y ejecutan una acción concreta de valoración o revitalización (registrar saberes orales, un glosario bilingüe, una campaña) y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las lenguas de Bolivia y su planificación? ¿Cómo lo aprendí? ¿Por qué cada lengua es un derecho y un patrimonio? ¿Cómo se revitaliza una lengua en peligro? ¿Cómo aporto a la diversidad lingüística? Valoramos las lenguas de Bolivia como derecho, identidad y patrimonio, y nos comprometemos con su preservación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora las lenguas de Bolivia como derecho, identidad y patrimonio y se compromete con su preservación y revitalización.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de las lenguas de Bolivia, la planificación y política lingüística y la revitalización de las lenguas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga la situación de una lengua originaria y ejecuta una acción concreta de valoración o revitalización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las lenguas de Bolivia: derecho y patrimonio',
    'Estudio de las lenguas de Bolivia y la planificación lingüística con una acción de valoración o revitalización de una lengua.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mi proyecto de investigación o producción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='Proyecto de investigación o producción comunicativa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre qué nos gustaría investigar o crear: un estudio sobre el habla de nuestra comunidad, una antología de relatos locales, un documental, una revista. Los estudiantes proponen ideas. Integran todas las competencias del año y eligen un proyecto de investigación o producción comunicativa para cerrar el quinto grado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la PLANIFICACIÓN de un PROYECTO de investigación o producción: la ELECCIÓN y DELIMITACIÓN del tema (literario, lingüístico o comunicativo), las FASES (planificación, desarrollo, presentación), la investigación con RIGOR o la producción de una obra de CALIDAD, el trabajo individual o en EQUIPO, la PRESENTACIÓN pública o publicación y la AUTOEVALUACIÓN del proceso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes desarrollan su proyecto integrador: planifican, ejecutan (investigan o producen) y elaboran el producto final (una investigación, una antología, un producto audiovisual, una revista). Lo presentan públicamente o lo publican en la comunidad educativa, integrando todas las competencias comunicativas del año, y evalúan el proceso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al realizar mi proyecto? ¿Cómo lo aprendí? ¿Cómo integré la investigación, la escritura y la comunicación? ¿Cómo trabajé en equipo? ¿De qué manera mi proyecto aporta a la comunidad o al conocimiento? Valoramos la capacidad de investigar, crear y comunicar con autonomía y rigor al concluir el quinto grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la capacidad de investigar, crear y comunicar con autonomía y rigor y demuestra responsabilidad y colaboración.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la planificación de un proyecto de investigación o producción y la integración de las competencias comunicativas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, desarrolla y presenta un proyecto de investigación o producción comunicativa integrando las competencias del año.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi proyecto de investigación o producción',
    'Proyecto integrador de investigación o producción comunicativa que articula las competencias del año con presentación pública.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '5°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3ca-secundaria-biologiageografia-5grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ca — Secundaria · Biología-Geografía · 5° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la anatomía y fisiología humana I (la nutrición:
--   digestivo, respiratorio, circulatorio y excretor) y la geografía física
--   de Bolivia en profundidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','5°',1,1,
 'Desarrollamos la comprensión científica del cuerpo humano y del territorio mediante el estudio de los sistemas de nutrición y la geografía física de Bolivia, a través de la investigación, para fortalecer el autocuidado, el pensamiento científico y la valoración del territorio.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en los sistemas de nutrición y la geografía de Bolivia. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','5°',1,1,
 'Investigamos la anatomía y la fisiología de los sistemas de nutrición del cuerpo humano y la geografía física del territorio boliviano, relacionando la biología y la geografía con la salud y la identidad territorial, para asumir una conciencia científica y del cuidado de la vida.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en investigación, salud y territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','5°',1,
 'El sistema digestivo y la nutrición',
 'La nutrición humana y los nutrientes. La anatomía del sistema digestivo: la boca, el esófago, el estómago, el intestino delgado y grueso, y las glándulas anexas (hígado, páncreas). La fisiología de la digestión: la digestión mecánica y química y la absorción de los nutrientes. El metabolismo. Los trastornos digestivos y la alimentación saludable. La nutrición y los alimentos de Bolivia. El cuidado del sistema digestivo.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',1,
 'El sistema respiratorio y el intercambio gaseoso',
 'La anatomía del sistema respiratorio: las vías respiratorias, los pulmones y los alvéolos. La fisiología de la respiración: la ventilación pulmonar (inspiración y espiración) y el intercambio gaseoso (hematosis). El transporte de oxígeno y dióxido de carbono. La respiración celular y su relación con la respiración pulmonar. La adaptación a la altura (el altiplano boliviano). Las enfermedades respiratorias y el cuidado de los pulmones (el tabaco).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',1,
 'El sistema circulatorio y el excretor',
 'La anatomía del sistema circulatorio: el corazón, los vasos sanguíneos (arterias, venas, capilares) y la sangre. La fisiología de la circulación: el ciclo cardíaco, la circulación mayor y menor y la presión arterial. Los grupos sanguíneos y la transfusión. El sistema excretor: los riñones y la formación de la orina; la homeostasis. Las enfermedades cardiovasculares y renales y su prevención. El cuidado de la salud cardiovascular.',
 4, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',1,
 'La geografía física de Bolivia',
 'El territorio boliviano: ubicación, límites y extensión. El relieve de Bolivia (cordilleras, Altiplano, valles, llanos, escudo precámbrico). La hidrografía: las cuencas (del Amazonas, del Plata y endorreica). Los climas y los pisos ecológicos. Las ecorregiones y la megadiversidad de Bolivia. La relación entre el medio físico, la vida y las actividades humanas. La interpretación de mapas físicos del país y el uso de tecnologías geográficas (SIG, nociones).',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Del alimento a la energía: el sistema digestivo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='El sistema digestivo y la nutrición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Seguimos el recorrido de un alimento desde la boca hasta su absorción y nos preguntamos cómo el cuerpo "deshace" la comida y aprovecha sus nutrientes. Los estudiantes reconocen los órganos digestivos. Recuperan la nutrición de 2°-3° y la profundizan en la anatomía y la fisiología detallada del sistema digestivo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la NUTRICIÓN humana y la ANATOMÍA del sistema DIGESTIVO (boca, esófago, ESTÓMAGO, intestino delgado y grueso, glándulas anexas: HÍGADO, PÁNCREAS). Estudiamos la FISIOLOGÍA de la digestión (mecánica y QUÍMICA) y la ABSORCIÓN de nutrientes, el METABOLISMO, los trastornos digestivos y la alimentación saludable con los alimentos de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema o modelo del sistema digestivo señalando la función de cada órgano y el destino de cada nutriente. Analizan una dieta real y proponen mejoras para cuidar el sistema digestivo, relacionando la nutrición con los alimentos nativos de Bolivia, y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema digestivo y la nutrición? ¿Cómo lo aprendí? ¿Cómo transforma el cuerpo el alimento en nutrientes? ¿Qué hábitos cuidan mi digestión? ¿Cómo me alimento mejor con productos de Bolivia? Valoramos el conocimiento del cuerpo para el autocuidado y una alimentación saludable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento del cuerpo para el autocuidado y asume hábitos de alimentación saludable con productos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y la fisiología del sistema digestivo, la digestión, la absorción de nutrientes y el metabolismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema digestivo y sus funciones y analiza una dieta proponiendo mejoras de autocuidado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Del alimento a la energía: el sistema digestivo',
    'Estudio de la anatomía y fisiología del sistema digestivo con un modelo y el análisis de una dieta saludable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El aliento de la vida: el sistema respiratorio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='El sistema respiratorio y el intercambio gaseoso';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Medimos cuántas respiraciones damos por minuto en reposo y tras correr, y conversamos sobre por qué nos cuesta respirar en el altiplano. Los estudiantes relacionan el aire, los pulmones y la energía. Recuperan la hidrósfera-atmósfera y la respiración de 1°-2° y profundizan en la fisiología respiratoria y la adaptación a la altura. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ANATOMÍA del sistema RESPIRATORIO (vías respiratorias, PULMONES, ALVÉOLOS) y la FISIOLOGÍA de la respiración: la VENTILACIÓN (inspiración y espiración) y el INTERCAMBIO GASEOSO (hematosis), el TRANSPORTE de O₂ y CO₂ y la relación con la respiración CELULAR. Estudiamos la ADAPTACIÓN A LA ALTURA (el altiplano), las enfermedades respiratorias y el cuidado de los pulmones (el tabaco). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del sistema respiratorio y explican el intercambio gaseoso en los alvéolos. Investigan cómo el cuerpo de los habitantes del altiplano se adapta a la altura (más glóbulos rojos) y elaboran recomendaciones de cuidado respiratorio (contra el tabaco y la contaminación), que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema respiratorio? ¿Cómo lo aprendí? ¿Cómo llega el oxígeno del aire a mis células? ¿Cómo nos adaptamos a la altura del altiplano? ¿Cómo cuido mis pulmones? Valoramos el conocimiento de la respiración para el autocuidado y la admiración por la adaptación de los pueblos andinos a la altura. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el autocuidado respiratorio y admira la adaptación de los pueblos andinos a la altura como expresión de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y fisiología del sistema respiratorio, el intercambio gaseoso y la adaptación a la altura.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema respiratorio, explica el intercambio gaseoso e investiga la adaptación a la altura.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El aliento de la vida: el sistema respiratorio',
    'Estudio del sistema respiratorio y el intercambio gaseoso con la investigación de la adaptación a la altura del altiplano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El río de la vida: circulación y excreción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='El sistema circulatorio y el excretor';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Tomamos nuestro pulso y sentimos los latidos del corazón, y conversamos sobre cómo la sangre llega a todo el cuerpo y cómo se eliminan los desechos. Los estudiantes reconocen el corazón, los vasos y los riñones. Recuperan la nutrición y el transporte de 2°-3° y profundizan en la fisiología circulatoria y excretora. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ANATOMÍA del sistema CIRCULATORIO (CORAZÓN, arterias, venas, capilares, SANGRE) y la FISIOLOGÍA: el CICLO CARDÍACO, la circulación MAYOR y MENOR y la PRESIÓN ARTERIAL, los GRUPOS SANGUÍNEOS y la transfusión. Estudiamos el sistema EXCRETOR (RIÑONES, formación de la orina, HOMEOSTASIS), las enfermedades cardiovasculares y renales y su prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de la circulación mayor y menor y de la función de los riñones, y miden e interpretan la frecuencia cardíaca y la presión (si es posible). Investigan un factor de riesgo cardiovascular (sedentarismo, sal, estrés) y proponen hábitos de prevención cardiovascular y renal, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la circulación y la excreción? ¿Cómo lo aprendí? ¿Cómo llega la sangre y se eliminan los desechos? ¿Qué cuida mi corazón y mis riñones? ¿Por qué es importante donar sangre? Valoramos el conocimiento del cuerpo para prevenir enfermedades y la solidaridad de la donación de sangre. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la prevención de enfermedades cardiovasculares y la solidaridad de la donación de sangre y asume hábitos saludables.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y fisiología del sistema circulatorio y el excretor, la circulación, los grupos sanguíneos y la homeostasis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa la circulación y la función renal e investiga un factor de riesgo cardiovascular proponiendo prevención.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El río de la vida: circulación y excreción',
    'Estudio de los sistemas circulatorio y excretor con la medición de signos vitales y la prevención cardiovascular.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El territorio boliviano en profundidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='La geografía física de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa físico de Bolivia e imágenes de sus paisajes (cordilleras, altiplano, valles, llanos, escudo precámbrico). Los estudiantes ubican su región y comentan la diversidad del país. Recuperan la geografía física de Bolivia de 3° y la profundizan con las cuencas, los pisos ecológicos y las herramientas geográficas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA FÍSICA de Bolivia: ubicación, límites y extensión, el RELIEVE (cordilleras, ALTIPLANO, valles, llanos, ESCUDO PRECÁMBRICO), la HIDROGRAFÍA (cuencas del AMAZONAS, del PLATA y ENDORREICA), los CLIMAS y PISOS ECOLÓGICOS y las ECORREGIONES y la MEGADIVERSIDAD. Analizamos la relación entre el medio físico, la vida y las actividades humanas con mapas y tecnologías geográficas (SIG). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa físico temático de Bolivia (relieve, cuencas, ecorregiones) y una caracterización detallada de su ecorregión, relacionando el medio físico con la vida y las actividades productivas. Investigan el uso de tecnologías geográficas (mapas digitales, SIG) y presentan sus trabajos valorando el territorio. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia tiene una geografía tan diversa? ¿Cómo influye el medio físico en la vida y la producción? ¿Cómo me ayudan las tecnologías geográficas? Valoramos la diversidad geográfica de Bolivia como riqueza natural y base de la identidad y la producción territorial. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad geográfica de Bolivia como riqueza natural y base de la identidad y la producción territorial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el relieve, la hidrografía, los pisos ecológicos y las ecorregiones de Bolivia y las tecnologías geográficas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa físico temático de Bolivia y caracteriza su ecorregión relacionando el medio físico con la producción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El territorio boliviano en profundidad',
    'Estudio de la geografía física de Bolivia con un mapa temático y la caracterización detallada de la ecorregión propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '5°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cb-secundaria-biologiageografia-5grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cb — Secundaria · Biología-Geografía · 5° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 → la anatomía y fisiología humana II (los
--   sistemas de relación, control y reproducción) y la geografía humana de
--   Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','5°',2,1,
 'Desarrollamos la comprensión científica del cuerpo humano y del territorio mediante el estudio de los sistemas de relación, control y reproducción y la geografía humana de Bolivia, a través de la investigación, para fortalecer el autocuidado, el pensamiento científico y la comprensión de la población.',
 1, ARRAY['Educación científica y tecnológica','Educación inclusiva'],
 'Variante A: énfasis en relación, control, reproducción y geografía humana. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','5°',2,1,
 'Investigamos la fisiología de los sistemas nervioso, endocrino, locomotor y reproductor y la dinámica de la población boliviana, relacionando la biología y la geografía con la salud y la sociedad, para asumir el autocuidado y una conciencia social y científica.',
 2, ARRAY['Educación científica y tecnológica','Educación inclusiva'],
 'Variante B: énfasis en investigación, salud y sociedad. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','5°',2,
 'El sistema nervioso y los sentidos',
 'La anatomía del sistema nervioso: el sistema nervioso central (encéfalo y médula espinal) y periférico. La neurona y el impulso nervioso (la sinapsis). El arco reflejo y los actos voluntarios e involuntarios. Las funciones del encéfalo. Los órganos de los sentidos (vista, oído, olfato, gusto, tacto) y la percepción. El sistema nervioso y la salud mental. Las adicciones y su efecto en el sistema nervioso. El cuidado del sistema nervioso.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',2,
 'El sistema endocrino y la regulación',
 'El sistema endocrino y las glándulas (hipófisis, tiroides, suprarrenales, páncreas, gónadas). Las hormonas y su acción. La regulación hormonal y el equilibrio interno (homeostasis). La coordinación entre el sistema nervioso y el endocrino. Los cambios hormonales de la adolescencia. Los trastornos endocrinos comunes (diabetes, tiroides) y su prevención. La importancia del equilibrio hormonal para la salud.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',2,
 'El sistema locomotor y la reproducción',
 'El sistema locomotor: el sistema óseo (huesos, articulaciones) y el muscular y el movimiento. El cuidado de la postura y la actividad física. El sistema reproductor masculino y femenino: anatomía y fisiología. El ciclo menstrual y la fecundación. El embarazo y el desarrollo. La salud sexual y reproductiva responsable. La prevención del embarazo adolescente y de las infecciones de transmisión sexual. Los derechos sexuales y reproductivos.',
 4, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',2,
 'La geografía humana de Bolivia',
 'La población de Bolivia: composición, distribución, densidad y crecimiento. La estructura de la población (pirámides). La diversidad étnica y cultural. Las migraciones internas y externas. La urbanización y las ciudades de Bolivia. La población rural y las comunidades. La división política-administrativa. Los indicadores sociodemográficos (esperanza de vida, alfabetización). La relación entre la población, el territorio y el desarrollo.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La red de la mente: sistema nervioso y sentidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema nervioso y los sentidos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Probamos reflejos (la rodilla, retirar la mano del calor) e ilusiones de los sentidos, y conversamos sobre cómo el cerebro controla todo y cómo percibimos el mundo. Los estudiantes recuperan la función de relación de 2°-3° y profundizan en la anatomía y la fisiología del sistema nervioso y los sentidos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ANATOMÍA del sistema NERVIOSO CENTRAL (ENCÉFALO, MÉDULA) y periférico, la NEURONA y el IMPULSO nervioso (SINAPSIS), el ARCO REFLEJO y los actos voluntarios e involuntarios y las funciones del encéfalo. Estudiamos los ÓRGANOS DE LOS SENTIDOS y la percepción, la SALUD MENTAL, el efecto de las ADICCIONES y el cuidado del sistema nervioso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del sistema nervioso y del arco reflejo, e investigan cómo las adicciones (alcohol, drogas) afectan el sistema nervioso. Elaboran una campaña de cuidado de la salud mental y de prevención de adicciones para la adolescencia, que presentan con información veraz. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema nervioso y los sentidos? ¿Cómo lo aprendí? ¿Cómo controla el cerebro mi cuerpo y mi percepción? ¿Cómo dañan las adicciones el sistema nervioso? ¿Cómo cuido mi salud mental? Valoramos el cuidado del sistema nervioso y la salud mental como parte esencial del autocuidado integral. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el cuidado del sistema nervioso y la salud mental y asume la prevención de las adicciones como autocuidado integral.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y fisiología del sistema nervioso, la neurona, el arco reflejo y los órganos de los sentidos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema nervioso y el arco reflejo e investiga el efecto de las adicciones elaborando una campaña preventiva.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La red de la mente: sistema nervioso y sentidos',
    'Estudio del sistema nervioso y los sentidos con una campaña de cuidado de la salud mental y prevención de adicciones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los mensajeros químicos: el sistema endocrino"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema endocrino y la regulación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre los cambios del cuerpo en la adolescencia, el estrés, el azúcar en la sangre: todos controlados por "mensajeros químicos". Los estudiantes se preguntan qué los regula. Recuperan la función de relación y descubren el sistema endocrino y las hormonas como segundo gran sistema de control del cuerpo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el sistema ENDOCRINO y las GLÁNDULAS (HIPÓFISIS, TIROIDES, suprarrenales, PÁNCREAS, gónadas), las HORMONAS y su acción, la REGULACIÓN hormonal y la HOMEOSTASIS, y la COORDINACIÓN entre el sistema nervioso y el endocrino. Estudiamos los cambios hormonales de la ADOLESCENCIA, los trastornos endocrinos (DIABETES, tiroides) y su prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de las glándulas endocrinas y sus hormonas, y explican un ejemplo de regulación (el azúcar en la sangre por la insulina). Investigan un trastorno endocrino frecuente (la diabetes) con sus causas, síntomas y prevención, y elaboran recomendaciones de hábitos saludables, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema endocrino? ¿Cómo lo aprendí? ¿Cómo regulan las hormonas mi cuerpo? ¿Cómo se coordinan el sistema nervioso y el endocrino? ¿Cómo prevengo la diabetes? Valoramos el conocimiento de la regulación del cuerpo para mantener la salud y prevenir enfermedades. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento de la regulación del cuerpo para mantener la salud y asume hábitos de prevención de trastornos endocrinos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el sistema endocrino, las hormonas, la regulación, la homeostasis y la coordinación nervioso-endocrina.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa las glándulas y hormonas, explica un mecanismo de regulación e investiga un trastorno endocrino y su prevención.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los mensajeros químicos: el sistema endocrino',
    'Estudio del sistema endocrino y la regulación hormonal con la investigación de un trastorno endocrino y su prevención.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Movimiento y vida: locomotor y reproducción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='El sistema locomotor y la reproducción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos cómo nos movemos (huesos y músculos trabajando juntos) y conversamos con respeto sobre los cambios y la reproducción humana. Los estudiantes reconocen la importancia del movimiento y de la salud sexual y reproductiva. Recuperan el sistema locomotor y la reproducción de 2°-3° y los profundizan con responsabilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el sistema LOCOMOTOR (ÓSEO: huesos y articulaciones; y MUSCULAR) y el movimiento, con el cuidado de la POSTURA y la actividad física. Estudiamos el sistema REPRODUCTOR masculino y femenino (anatomía y fisiología), el CICLO MENSTRUAL, la FECUNDACIÓN, el EMBARAZO, la salud sexual y reproductiva RESPONSABLE, la prevención del embarazo adolescente y las ITS y los DERECHOS sexuales y reproductivos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del sistema locomotor y de los aparatos reproductores. En grupos, preparan una campaña de salud sexual y reproductiva responsable para adolescentes (prevención del embarazo adolescente y de las ITS, derechos, autocuidado) con información veraz y respeto, y la difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema locomotor y la reproducción? ¿Cómo lo aprendí? ¿Cómo cuido mi sistema locomotor con actividad física? ¿Cómo tomo decisiones responsables sobre mi salud sexual? ¿Por qué importa la información veraz? Valoramos el autocuidado, la salud sexual y reproductiva responsable y el respeto al propio cuerpo y al de los demás. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el autocuidado, la salud sexual y reproductiva responsable y el respeto al propio cuerpo y al de los demás.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el sistema locomotor y el reproductor, el ciclo menstrual, la fecundación y la salud sexual y reproductiva.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema locomotor y reproductor y elabora una campaña de salud sexual y reproductiva responsable.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Movimiento y vida: locomotor y reproducción',
    'Estudio del sistema locomotor y reproductor con una campaña de salud sexual y reproductiva responsable para la adolescencia.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La población de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=2 AND titulo='La geografía humana de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos datos del último censo de Bolivia: cuánta gente vive en cada departamento, en el campo y la ciudad, su diversidad. Los estudiantes notan cómo cambia la población. Recuperan la geografía humana de 1° y la población mundial de 2° y profundizan en la geografía humana de Bolivia con datos reales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la POBLACIÓN de Bolivia: composición, distribución, DENSIDAD y crecimiento, su ESTRUCTURA (PIRÁMIDES) y la DIVERSIDAD étnica y cultural. Estudiamos las MIGRACIONES internas y externas, la URBANIZACIÓN y las ciudades, la población RURAL y las comunidades, la división política-administrativa y los INDICADORES sociodemográficos (esperanza de vida, alfabetización) y su relación con el territorio y el desarrollo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes interpretan pirámides de población y mapas de densidad de Bolivia y elaboran un perfil sociodemográfico de su departamento o región con datos reales. Investigan un proceso de su contexto (la migración campo-ciudad, el crecimiento urbano) con sus causas y consecuencias y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población de Bolivia? ¿Cómo lo aprendí? ¿Cómo es y cómo cambia nuestra población? ¿Por qué la gente migra del campo a la ciudad? ¿Cómo se relaciona la población con el desarrollo? Valoramos la comprensión de la población de Bolivia para construir un desarrollo equilibrado y una convivencia diversa y solidaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la comprensión de la población de Bolivia para un desarrollo equilibrado y una convivencia diversa y solidaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la composición, distribución, estructura y dinámica de la población boliviana y los indicadores sociodemográficos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta pirámides y mapas de población, elabora un perfil sociodemográfico regional e investiga un proceso poblacional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La población de Bolivia',
    'Estudio de la geografía humana de Bolivia con un perfil sociodemográfico regional y el análisis de un proceso poblacional.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '5°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cc-secundaria-biologiageografia-5grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cc — Secundaria · Biología-Geografía · 5° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: el sistema inmunológico y las enfermedades, las
--   enfermedades y los estilos de vida, la salud pública y la epidemiología,
--   y la geografía económica de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','5°',3,1,
 'Desarrollamos la comprensión científica de la salud y del territorio mediante el estudio del sistema inmunológico, las enfermedades, la salud pública y la geografía económica de Bolivia, para fortalecer el autocuidado, la salud comunitaria y la valoración del desarrollo productivo.',
 1, ARRAY['Educación inclusiva','Educación productiva territorial'],
 'Variante A: énfasis en inmunología, salud pública y economía territorial. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','5°',3,1,
 'Investigamos el sistema inmunológico y la prevención de enfermedades, la salud pública y la epidemiología y la geografía económica de Bolivia, asumiendo el autocuidado, la salud comunitaria y el compromiso con el desarrollo al concluir el quinto grado.',
 2, ARRAY['Educación inclusiva','Educación productiva territorial'],
 'Variante B: énfasis en salud comunitaria y desarrollo. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','5°',3,
 'El sistema inmunológico y las enfermedades infecciosas',
 'El sistema inmunológico y las defensas del cuerpo (barreras, inmunidad innata y adquirida). Los agentes patógenos (bacterias, virus, hongos, parásitos) y las enfermedades infecciosas. Los mecanismos de transmisión y de contagio. La respuesta inmune y la memoria inmunológica. Las vacunas y la inmunización. Los antibióticos y la resistencia antimicrobiana. Las epidemias y las pandemias. La prevención de las enfermedades infecciosas en la comunidad.',
 1, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',3,
 'Las enfermedades y los estilos de vida',
 'Las enfermedades no transmisibles (cardiovasculares, diabetes, cáncer, respiratorias crónicas) y su relación con los estilos de vida. Los factores de riesgo (sedentarismo, mala alimentación, tabaco, alcohol, estrés). La salud mental y las enfermedades mentales. La nutrición y la actividad física como prevención. La detección temprana. La salud integral y el bienestar. La promoción de estilos de vida saludables en la adolescencia y la comunidad.',
 2, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',3,
 'La salud pública y la salud comunitaria',
 'La salud pública y el sistema de salud. La epidemiología: el estudio de las enfermedades en la población. Los determinantes sociales de la salud. La promoción de la salud y la prevención. El saneamiento básico, el agua segura y la salud ambiental. La medicina tradicional y los saberes de los pueblos. La salud comunitaria y la participación. El acceso a la salud como derecho. La salud pública en Bolivia y los desafíos sanitarios.',
 4, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',3,
 'La geografía económica de Bolivia',
 'Las actividades económicas de Bolivia: la agropecuaria, la minería, los hidrocarburos, la industria, el comercio y los servicios. Los recursos productivos y su distribución por regiones. Los polos de desarrollo y las desigualdades regionales. La economía plural y la producción comunitaria. La infraestructura y las vías de comunicación. El comercio interno y externo. La relación entre la geografía, la economía y el desarrollo regional y nacional.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las defensas del cuerpo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='El sistema inmunológico y las enfermedades infecciosas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre la experiencia de las pandemias y por qué las vacunas nos protegen. Los estudiantes comparten cómo el cuerpo combate una infección. Recuperan los microorganismos de 2° y descubren el sistema inmunológico, las defensas del cuerpo y la importancia de las vacunas, en el contexto de epidemias y pandemias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el sistema INMUNOLÓGICO y las DEFENSAS (barreras, inmunidad INNATA y ADQUIRIDA), los AGENTES PATÓGENOS y las enfermedades infecciosas, los mecanismos de TRANSMISIÓN, la RESPUESTA INMUNE y la MEMORIA inmunológica, las VACUNAS y la inmunización, los ANTIBIÓTICOS y la RESISTENCIA antimicrobiana, las EPIDEMIAS y PANDEMIAS y la prevención en la comunidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de la respuesta inmune y de cómo actúa una vacuna, e investigan una enfermedad infecciosa relevante (su agente, transmisión, prevención, vacuna). Elaboran una campaña de prevención y de promoción de la vacunación para la comunidad, basada en evidencia, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema inmunológico? ¿Cómo lo aprendí? ¿Cómo defiende el cuerpo de las infecciones? ¿Por qué son importantes las vacunas? ¿Por qué no debo abusar de los antibióticos? Valoramos la inmunización y la prevención como pilares de la salud individual y colectiva basados en la ciencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la inmunización y la prevención basadas en la ciencia como pilares de la salud individual y colectiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el sistema inmunológico, la respuesta inmune, las vacunas, los antibióticos y la prevención de enfermedades infecciosas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa la respuesta inmune, investiga una enfermedad infecciosa y elabora una campaña de prevención y vacunación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las defensas del cuerpo',
    'Estudio del sistema inmunológico y las enfermedades infecciosas con una campaña de prevención y promoción de la vacunación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Vivir sano: enfermedades y estilos de vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='Las enfermedades y los estilos de vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre enfermedades cada vez más comunes (diabetes, hipertensión, obesidad) y su relación con cómo vivimos. Los estudiantes reflexionan sobre sus propios hábitos. Recuperan la salud integral de 2°-3° y profundizan en las enfermedades no transmisibles y su prevención mediante estilos de vida saludables. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las ENFERMEDADES NO TRANSMISIBLES (cardiovasculares, DIABETES, cáncer, respiratorias crónicas) y su relación con los ESTILOS DE VIDA, los FACTORES DE RIESGO (sedentarismo, mala alimentación, tabaco, alcohol, estrés), la SALUD MENTAL, la NUTRICIÓN y la actividad física como prevención, la DETECCIÓN TEMPRANA y la promoción de estilos de vida saludables en la adolescencia y la comunidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes evalúan sus propios hábitos de vida (alimentación, actividad física, descanso, estrés) con una rúbrica y elaboran un plan personal de estilo de vida saludable. En grupos, diseñan una campaña de promoción de la salud y prevención de enfermedades no transmisibles para la escuela y la comunidad, que ejecutan o presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las enfermedades y los estilos de vida? ¿Cómo lo aprendí? ¿Por qué muchas enfermedades dependen de cómo vivimos? ¿Qué hábitos voy a cambiar? ¿Cómo promuevo la salud en mi entorno? Valoramos los estilos de vida saludables y la prevención como decisiones que cuidan la vida propia y de la comunidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume estilos de vida saludables y la prevención como decisiones que cuidan la vida propia y de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las enfermedades no transmisibles, sus factores de riesgo y la prevención mediante estilos de vida saludables.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Evalúa sus hábitos, elabora un plan de vida saludable y diseña una campaña de promoción de la salud para la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Vivir sano: enfermedades y estilos de vida',
    'Estudio de las enfermedades no transmisibles y la prevención con un plan de vida saludable y una campaña de promoción de la salud.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La salud de todos: salud pública"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='La salud pública y la salud comunitaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre cómo la salud no depende solo de cada persona: el agua segura, los centros de salud, el saneamiento, la pobreza. Los estudiantes reconocen que la salud es también colectiva. Recuperan la salud comunitaria y la medicina tradicional ya vistas y profundizan en la salud pública y la epidemiología. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la SALUD PÚBLICA y el sistema de salud, la EPIDEMIOLOGÍA (el estudio de las enfermedades en la población), los DETERMINANTES SOCIALES de la salud, la PROMOCIÓN de la salud y la prevención, el SANEAMIENTO básico, el agua segura y la SALUD AMBIENTAL, la MEDICINA TRADICIONAL y los saberes de los pueblos, la salud COMUNITARIA y la participación, y el acceso a la salud como DERECHO en Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes realizan un diagnóstico de salud de su comunidad (problemas, determinantes sociales, acceso a servicios, saneamiento) y proponen acciones de salud comunitaria. Valoran la articulación entre la medicina tradicional y la moderna y presentan su propuesta de mejora de la salud colectiva. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la salud pública? ¿Cómo lo aprendí? ¿Por qué la salud es también un asunto colectivo y social? ¿Cómo influyen el agua y el saneamiento en la salud? ¿Cómo se complementan la medicina tradicional y la moderna? Valoramos la salud como un derecho y un bien colectivo y la participación comunitaria en su cuidado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la salud como derecho y bien colectivo y la participación comunitaria, y respeta la medicina tradicional de los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la salud pública, la epidemiología, los determinantes sociales de la salud y el saneamiento y la salud comunitaria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Realiza un diagnóstico de salud de su comunidad y propone acciones de salud comunitaria articulando saberes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La salud de todos: salud pública',
    'Estudio de la salud pública y la epidemiología con un diagnóstico de salud comunitaria y propuestas de mejora.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La economía del territorio boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='La geografía económica de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Identificamos qué produce y de qué vive cada región de Bolivia: la agricultura de los valles, la minería del occidente, el gas y la soya del oriente. Los estudiantes relacionan el territorio con la economía. Recuperan los recursos y las regiones de Bolivia de 3°-4° y profundizan en la geografía económica y el desarrollo regional. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las ACTIVIDADES ECONÓMICAS de Bolivia (AGROPECUARIA, MINERÍA, HIDROCARBUROS, industria, comercio, servicios), los RECURSOS productivos y su distribución por regiones, los POLOS de desarrollo y las DESIGUALDADES regionales, la ECONOMÍA PLURAL y la producción comunitaria, la INFRAESTRUCTURA y las vías de comunicación, el COMERCIO interno y externo y la relación entre geografía, economía y desarrollo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa económico de Bolivia (actividades y recursos por región) y analizan las desigualdades regionales y los polos de desarrollo. Investigan la economía de su región y proponen ideas de desarrollo productivo sostenible con identidad y valor agregado, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía económica de Bolivia? ¿Cómo lo aprendí? ¿Por qué hay desigualdades entre las regiones? ¿Cómo aporta mi región a la economía nacional? ¿Qué desarrollo necesitamos? Valoramos los recursos y el trabajo de las regiones de Bolivia y el compromiso con un desarrollo equilibrado, sostenible y soberano. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora los recursos y el trabajo de las regiones de Bolivia y se compromete con un desarrollo equilibrado y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las actividades económicas de Bolivia, su distribución regional, las desigualdades y la economía plural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa económico de Bolivia, analiza las desigualdades regionales y propone ideas de desarrollo sostenible.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía del territorio boliviano',
    'Estudio de la geografía económica de Bolivia con un mapa económico regional y propuestas de desarrollo sostenible.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '5°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cd-secundaria-fisica-5grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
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


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3ce-secundaria-fisica-5grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ce — Secundaria · Física · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 (cinemática) → la DINÁMICA y la ENERGÍA: las
--   leyes de Newton, la dinámica circular y la gravitación, el trabajo y la
--   energía, y la cantidad de movimiento.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','5°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las leyes de Newton, la dinámica circular y la gravitación, el trabajo y la energía y la cantidad de movimiento, a través de la experimentación y la resolución rigurosa de problemas, para comprender las causas y las leyes de conservación del movimiento.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en dinámica, energía y conservación. Verbo: Desarrollamos.'),
('Secundaria','Física','5°',2,1,
 'Investigamos las causas del movimiento aplicando las leyes de Newton, la gravitación universal, la conservación de la energía y de la cantidad de movimiento, mediante experimentos y problemas, para relacionar la física con la tecnología, los astros y la seguridad.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y leyes de conservación. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','5°',2,
 'Las leyes de Newton y la dinámica',
 'Las tres leyes de Newton y su tratamiento vectorial. Las fuerzas: peso, normal, tensión, fricción (estática y cinética). El diagrama de cuerpo libre. La segunda ley de Newton aplicada a sistemas de cuerpos. El plano inclinado. Los sistemas de poleas y cuerpos enlazados. La fuerza de rozamiento y el coeficiente de fricción. La resolución rigurosa de problemas de dinámica del contexto productivo y tecnológico.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',2,
 'La dinámica circular y la gravitación universal',
 'La fuerza centrípeta (Fc = m·v²/r) y la dinámica del movimiento circular (curvas, peraltes, rotación). La ley de gravitación universal de Newton y el campo gravitatorio. El peso y la gravedad. Las leyes de Kepler del movimiento planetario. Los satélites y la velocidad orbital. El movimiento de los planetas y los astros. Las aplicaciones de la gravitación a la astronáutica y la comprensión del universo.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',2,
 'El trabajo, la energía y la potencia',
 'El trabajo de una fuerza (incluido el trabajo de fuerzas variables, noción). La energía cinética y el teorema del trabajo y la energía. La energía potencial gravitatoria y elástica. La energía mecánica y su conservación. Las fuerzas conservativas y no conservativas (el rozamiento y la disipación). La potencia y el rendimiento. La resolución de problemas de energía y la aplicación al uso eficiente de la energía.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','5°',2,
 'La cantidad de movimiento y los choques',
 'La cantidad de movimiento o momento lineal y el impulso de una fuerza. La relación entre el impulso y el cambio de la cantidad de movimiento. El principio de conservación de la cantidad de movimiento en sistemas aislados. Los choques elásticos e inelásticos. La aplicación a la seguridad (airbag, cinturón), los deportes y la propulsión a reacción. La resolución de problemas de colisiones y conservación del momento.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las causas del movimiento: dinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='Las leyes de Newton y la dinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Arrastramos cuerpos sobre distintas superficies y por un plano inclinado, midiendo el esfuerzo. Los estudiantes identifican todas las fuerzas en juego. Recuperan las leyes de Newton de 2° y la dinámica, y las retoman con rigor vectorial, resolviendo sistemas de cuerpos con diagramas de cuerpo libre. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las TRES LEYES DE NEWTON con tratamiento VECTORIAL y las FUERZAS (peso, normal, tensión, FRICCIÓN estática y cinética). Estudiamos el DIAGRAMA DE CUERPO LIBRE, la segunda ley aplicada a SISTEMAS DE CUERPOS, el PLANO INCLINADO, los sistemas de POLEAS y cuerpos enlazados y el COEFICIENTE DE FRICCIÓN, con resolución rigurosa de problemas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes trazan diagramas de cuerpo libre y resuelven problemas de dinámica con varios cuerpos (plano inclinado, poleas, cuerpos enlazados, fricción), calculando aceleraciones y tensiones. Diseñan o analizan un sistema mecánico real (una rampa, un montacargas) aplicando las leyes de Newton y presentan su solución. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de Newton y la dinámica? ¿Cómo lo aprendí? ¿Por qué el diagrama de cuerpo libre es clave? ¿Cómo influye el rozamiento? ¿Cómo aplico esto a máquinas y rampas? Valoramos el método riguroso y sistemático de la física para analizar y diseñar sistemas mecánicos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra orden y método y valora el procedimiento riguroso de la física para analizar y diseñar sistemas mecánicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de Newton, las fuerzas, el diagrama de cuerpo libre, el plano inclinado y la fricción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Traza diagramas de cuerpo libre y resuelve problemas de dinámica con varios cuerpos, plano inclinado, poleas y fricción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las causas del movimiento: dinámica',
    'Estudio riguroso de las leyes de Newton y la dinámica con diagramas de cuerpo libre y sistemas de cuerpos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La fuerza de los astros: gravitación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='La dinámica circular y la gravitación universal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos por qué un auto derrapa en una curva, por qué las carreteras tienen peralte y cómo se mantiene un satélite en órbita. Los estudiantes relacionan el giro con una fuerza hacia el centro. Recuperan la fuerza centrípeta y la gravitación de 3° y las retoman con rigor, incluidas las leyes de Kepler. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la FUERZA CENTRÍPETA (Fc = m·v²/r) y la DINÁMICA del movimiento circular (curvas, PERALTES, rotación). Estudiamos la LEY DE GRAVITACIÓN UNIVERSAL y el CAMPO GRAVITATORIO, el peso y la gravedad, las LEYES DE KEPLER, los SATÉLITES y la VELOCIDAD ORBITAL y el movimiento de los planetas, con aplicaciones a la astronáutica y la comprensión del universo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de fuerza centrípeta (la velocidad máxima en una curva con peralte) y de gravitación (la fuerza entre cuerpos, la velocidad orbital de un satélite). Analizan con las leyes de Kepler el movimiento planetario y elaboran una explicación de cómo orbitan los satélites, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la dinámica circular y la gravitación? ¿Cómo lo aprendí? ¿Por qué una curva necesita peralte? ¿Cómo se mantiene un satélite en órbita? ¿Cómo unifica la gravitación la caída y el movimiento de los planetas? Valoramos la física como clave para comprender el cosmos y diseñar tecnología espacial. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro ante el universo y valora la física como clave para comprender el cosmos y la tecnología espacial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la fuerza centrípeta, la dinámica circular, la gravitación universal, las leyes de Kepler y el movimiento orbital.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de fuerza centrípeta y gravitación y explica el movimiento orbital con las leyes de Kepler.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza de los astros: gravitación',
    'Estudio de la dinámica circular y la gravitación universal con las leyes de Kepler y el movimiento de los satélites.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Energía que se transforma y se conserva"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='El trabajo, la energía y la potencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos una montaña rusa o un péndulo y seguimos cómo la energía pasa de potencial a cinética y cómo el rozamiento la disipa. Los estudiantes describen las transformaciones. Recuperan el trabajo y la energía de 2°-3° y los retoman con rigor, distinguiendo fuerzas conservativas y no conservativas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el TRABAJO de una fuerza (incluido el de fuerzas variables), la ENERGÍA CINÉTICA y el TEOREMA del trabajo y la energía, la energía POTENCIAL gravitatoria y ELÁSTICA, la ENERGÍA MECÁNICA y su CONSERVACIÓN, las fuerzas CONSERVATIVAS y NO CONSERVATIVAS (el rozamiento y la disipación) y la POTENCIA y el RENDIMIENTO, con el uso eficiente de la energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de conservación de la energía (con y sin rozamiento) y aplican el teorema del trabajo y la energía. Analizan un sistema real (una montaña rusa, una hidroeléctrica, un salto) siguiendo las transformaciones de energía y calculando su rendimiento, y presentan sus análisis con propuestas de eficiencia. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo, la energía y la potencia? ¿Cómo lo aprendí? ¿Por qué la energía se conserva aunque parte se disipe? ¿Qué diferencia hay entre fuerzas conservativas y no conservativas? ¿Por qué importa el rendimiento? Valoramos la conservación de la energía como principio fundamental y el ahorro energético como responsabilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la conservación de la energía como principio fundamental y asume el uso eficiente y el ahorro de energía.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo, el teorema trabajo-energía, la energía potencial, la conservación de la energía y la potencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de conservación de la energía con rozamiento y analiza el rendimiento de un sistema real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Energía que se transforma y se conserva',
    'Estudio riguroso del trabajo, la energía y su conservación con el análisis del rendimiento de un sistema real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Choques y conservación del momento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='La cantidad de movimiento y los choques';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos choques de bolas y el retroceso de un arma o un cohete, y cómo el airbag protege. Los estudiantes ven que el momento total se conserva. Recuperan la cantidad de movimiento de 3° y la retoman con rigor, aplicándola a choques elásticos e inelásticos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CANTIDAD DE MOVIMIENTO y el IMPULSO de una fuerza y su RELACIÓN, el principio de CONSERVACIÓN del momento lineal en sistemas AISLADOS y los CHOQUES ELÁSTICOS e INELÁSTICOS. Aplicamos todo a la SEGURIDAD (airbag, cinturón), los deportes y la PROPULSIÓN A REACCIÓN, con la resolución de problemas de colisiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de choques elásticos e inelásticos aplicando la conservación del momento (y de la energía en los elásticos). Analizan un caso real de colisión o de propulsión (un choque de vehículos, un cohete) y explican cómo el principio de conservación y el impulso protegen o impulsan, presentando sus cálculos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cantidad de movimiento y los choques? ¿Cómo lo aprendí? ¿Por qué se conserva el momento en un choque? ¿Cómo protege el airbag mediante el impulso? ¿Cómo se impulsa un cohete? Valoramos la física aplicada a la seguridad y a la tecnología y las leyes de conservación como principios universales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física aplicada a la seguridad y la tecnología y las leyes de conservación como principios universales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cantidad de movimiento, el impulso, su conservación y los choques elásticos e inelásticos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de choques aplicando la conservación del momento y analiza un caso real de colisión o propulsión.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Choques y conservación del momento',
    'Estudio de la cantidad de movimiento y los choques con la conservación del momento y el análisis de una colisión o propulsión.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '5°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cf-secundaria-fisica-5grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cf — Secundaria · Física · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la ELECTRICIDAD y el MAGNETISMO cuantitativos — la
--   electrostática, la corriente y los circuitos, el campo magnético y la
--   inducción electromagnética.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','5°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio cuantitativo de la electrostática, la corriente y los circuitos, el campo magnético y la inducción electromagnética, a través de la experimentación y la resolución de problemas, para comprender los fenómenos electromagnéticos y su aplicación en la tecnología.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electrostática, circuitos y electromagnetismo. Verbo: Desarrollamos.'),
('Secundaria','Física','5°',3,1,
 'Investigamos las cargas y los campos eléctricos, los circuitos, el campo magnético y la inducción, mediante experimentos, montajes y problemas, para relacionar la física con la tecnología, la generación de energía y las comunicaciones.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','5°',3,
 'La electrostática',
 'La carga eléctrica y su conservación y cuantización. La ley de Coulomb (F = k·q₁·q₂/r²) y su tratamiento vectorial. El campo eléctrico (E) y las líneas de campo. El potencial eléctrico y la diferencia de potencial. La energía potencial eléctrica. Los conductores y los aislantes y la distribución de carga. Los capacitores y la capacidad (noción). Las aplicaciones de la electrostática. La resolución de problemas de fuerzas y campos eléctricos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',3,
 'La corriente eléctrica y los circuitos',
 'La corriente eléctrica, la intensidad y la densidad de corriente. La resistencia eléctrica y la resistividad. La ley de Ohm (V = I·R). La asociación de resistencias en serie, paralelo y mixta y el cálculo de la resistencia equivalente. Las leyes de Kirchhoff (noción). La potencia eléctrica y el efecto Joule. La energía eléctrica y su consumo. El uso seguro y eficiente de la electricidad. La resolución de problemas de circuitos.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','5°',3,
 'El campo magnético y las fuerzas magnéticas',
 'El magnetismo y el campo magnético. Los imanes y el campo magnético terrestre. El campo magnético creado por una corriente (Oersted) y por un solenoide. La fuerza magnética sobre una carga en movimiento y sobre un conductor con corriente (la fuerza de Lorentz, noción). El motor eléctrico. Las aplicaciones del campo magnético en la tecnología. La resolución de problemas de fuerzas y campos magnéticos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',3,
 'La inducción electromagnética',
 'El flujo magnético. La ley de Faraday de la inducción electromagnética y la ley de Lenz. La generación de corriente por un campo magnético variable. El generador y el alternador. La corriente alterna y la corriente continua. El transformador y el transporte de la energía eléctrica. La síntesis del electromagnetismo (las ecuaciones de Maxwell, noción) y las ondas electromagnéticas. Las aplicaciones en la generación y el transporte de energía.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cargas, campos y potencial: la electrostática"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='La electrostática';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Electrizamos objetos por frotamiento y observamos atracción, repulsión y descargas. Los estudiantes representan la interacción entre cargas. Recuperan la electrostática de 3° y la retoman con rigor cuantitativo: la ley de Coulomb vectorial, el campo y el potencial eléctrico. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CARGA eléctrica (conservación, cuantización), la LEY DE COULOMB (F = k·q₁·q₂/r²) con tratamiento VECTORIAL, el CAMPO ELÉCTRICO (E) y las líneas de campo, el POTENCIAL eléctrico y la DIFERENCIA DE POTENCIAL, la ENERGÍA POTENCIAL eléctrica, los CONDUCTORES y AISLANTES y los CAPACITORES y la capacidad, con resolución de problemas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la ley de Coulomb (fuerza entre cargas, fuerza resultante) y calculan el campo y el potencial eléctrico de cargas puntuales. Realizan experiencias de electrización (electroscopio, generador electrostático) e investigan una aplicación (el pararrayos, el capacitor), presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electrostática? ¿Cómo lo aprendí? ¿Qué es un campo eléctrico y un potencial? ¿Cómo calculo la fuerza entre cargas? ¿Dónde se aplica (pararrayos, capacitores, electrónica)? Valoramos la física para comprender y aprovechar los fenómenos eléctricos con rigor cuantitativo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor cuantitativo y valora la física para comprender y aprovechar los fenómenos eléctricos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la ley de Coulomb, el campo eléctrico, el potencial, la energía potencial eléctrica y los capacitores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la ley de Coulomb, calcula campos y potenciales y realiza experiencias de electrización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cargas, campos y potencial: la electrostática',
    'Estudio cuantitativo de la electrostática (Coulomb, campo, potencial) con problemas y experiencias de electrización.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El camino de la corriente: circuitos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='La corriente eléctrica y los circuitos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Montamos circuitos con resistencias en serie, paralelo y mixto y medimos voltaje y corriente. Los estudiantes analizan cómo se distribuyen. Recuperan la Ley de Ohm y los circuitos de 3° y los retoman con rigor: resistencia equivalente, leyes de Kirchhoff y potencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CORRIENTE eléctrica, la INTENSIDAD, la RESISTENCIA y la RESISTIVIDAD, la LEY DE OHM (V = I·R), la asociación de resistencias en SERIE, PARALELO y MIXTA y la RESISTENCIA EQUIVALENTE, las LEYES DE KIRCHHOFF, la POTENCIA eléctrica y el EFECTO JOULE, la ENERGÍA eléctrica y su consumo y el uso seguro y eficiente, con resolución de problemas de circuitos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven circuitos mixtos calculando la resistencia equivalente, las corrientes y los voltajes (con Ohm y Kirchhoff) y los verifican con un montaje real cuando es posible. Calculan el consumo y el costo de energía de aparatos del hogar y elaboran un plan de eficiencia y seguridad eléctrica, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la corriente y los circuitos? ¿Cómo lo aprendí? ¿Cómo se distribuyen el voltaje y la corriente en serie y en paralelo? ¿Cómo calculo el consumo de energía? ¿Cómo uso la electricidad con seguridad y ahorro? Valoramos la electricidad como recurso valioso que debemos usar con seguridad, eficiencia y conciencia ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Asume el uso seguro, eficiente y responsable de la electricidad con conciencia ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la Ley de Ohm, la asociación de resistencias, las leyes de Kirchhoff, la potencia y la energía eléctrica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve circuitos mixtos con Ohm y Kirchhoff, calcula el consumo de energía y elabora un plan de eficiencia eléctrica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El camino de la corriente: circuitos',
    'Estudio cuantitativo de los circuitos (Ohm, Kirchhoff, potencia) con el montaje y un plan de eficiencia eléctrica.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Imanes y corrientes: el campo magnético"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='El campo magnético y las fuerzas magnéticas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Acercamos una brújula a un cable con corriente y observamos que se desvía; construimos un electroimán y vemos cómo un motor gira. Los estudiantes relacionan la corriente con el magnetismo. Recuperan el magnetismo y el electromagnetismo de 1°-3° y lo retoman con el campo magnético y la fuerza magnética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MAGNETISMO y el CAMPO MAGNÉTICO, los IMANES y el campo magnético TERRESTRE, el campo creado por una CORRIENTE (Oersted) y por un SOLENOIDE, la FUERZA MAGNÉTICA sobre una CARGA en movimiento y sobre un CONDUCTOR con corriente (fuerza de LORENTZ) y el MOTOR ELÉCTRICO, con sus aplicaciones tecnológicas y la resolución de problemas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de fuerza magnética sobre cargas y conductores y construyen un electroimán o un motor eléctrico sencillo explicando su funcionamiento con el campo magnético. Investigan una aplicación del magnetismo (los motores, los trenes maglev, los discos) y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el campo magnético? ¿Cómo lo aprendí? ¿Por qué una corriente crea un campo magnético? ¿Cómo gira un motor eléctrico? ¿Qué tecnologías dependen del magnetismo? Valoramos el electromagnetismo como base de gran parte de la tecnología que mueve el mundo moderno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el electromagnetismo como base de la tecnología moderna y demuestra interés por la innovación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el campo magnético, el campo creado por una corriente, la fuerza magnética y el motor eléctrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de fuerza magnética y construye un electroimán o motor explicando su funcionamiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Imanes y corrientes: el campo magnético',
    'Estudio del campo magnético y la fuerza magnética con la construcción de un electroimán o motor eléctrico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Generar energía: la inducción electromagnética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=3 AND titulo='La inducción electromagnética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Movemos un imán dentro de una bobina conectada a un foco o medidor y vemos que se genera corriente. Los estudiantes descubren que el movimiento y el magnetismo producen electricidad: el principio de toda central eléctrica. Recuperan la inducción de 3° y la retoman con la ley de Faraday y sus aplicaciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el FLUJO MAGNÉTICO, la LEY DE FARADAY de la inducción y la LEY DE LENZ, la generación de corriente por un campo magnético VARIABLE, el GENERADOR y el ALTERNADOR, la CORRIENTE ALTERNA y CONTINUA, el TRANSFORMADOR y el TRANSPORTE de energía. Presentamos la SÍNTESIS del electromagnetismo (ecuaciones de Maxwell) y las ONDAS ELECTROMAGNÉTICAS, con aplicaciones a la generación y el transporte de energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un generador o un transformador sencillo y explican su funcionamiento con la ley de Faraday. Elaboran un esquema completo del camino de la energía eléctrica desde la central (hidroeléctrica, eólica) hasta el hogar, incluyendo la transformación de voltaje, y presentan su trabajo valorando el electromagnetismo en la energía. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la inducción electromagnética? ¿Cómo lo aprendí? ¿Cómo se genera la electricidad que uso? ¿Por qué se transporta en alta tensión? ¿Cómo unifica Maxwell la electricidad, el magnetismo y la luz? Valoramos el electromagnetismo como uno de los grandes logros de la física, base de la generación de energía y las comunicaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el electromagnetismo como base de la generación de energía y las comunicaciones y demuestra asombro científico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la ley de Faraday, la inducción, el generador, el transformador y la síntesis del electromagnetismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un generador o transformador sencillo y esquematiza el camino de la energía eléctrica desde la central al hogar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Generar energía: la inducción electromagnética',
    'Estudio de la inducción electromagnética con la construcción de un generador o transformador y el camino de la energía eléctrica.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '5°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cg-secundaria-quimica-5grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cg — Secundaria · Química · 5° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la QUÍMICA ORGÁNICA en profundidad: el carbono
--   y la isomería, los hidrocarburos y la nomenclatura IUPAC, las funciones
--   oxigenadas y las funciones nitrogenadas y las reacciones orgánicas.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','5°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio del carbono y la isomería, los hidrocarburos y su nomenclatura, las funciones oxigenadas y nitrogenadas y las reacciones orgánicas, a través de la experimentación, para comprender la química del carbono y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en química orgánica, isomería y funciones. Verbo: Desarrollamos.'),
('Secundaria','Química','5°',1,1,
 'Investigamos la estructura y la isomería del carbono, la nomenclatura de los hidrocarburos y las funciones orgánicas y sus reacciones, mediante el estudio de fórmulas y experimentos, para relacionar la química orgánica con los combustibles, los materiales y la vida.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','5°',1,
 'El carbono y la isomería',
 'El átomo de carbono: la hibridación (sp³, sp², sp) y los tipos de enlace (simple, doble, triple). Las cadenas carbonadas y la representación de las moléculas orgánicas (fórmulas). El concepto de isomería: la isomería estructural (de cadena, de posición, de función) y la estereoisomería (geométrica cis-trans y óptica, nociones). La importancia de la isomería en las propiedades de los compuestos y en la vida (moléculas biológicas).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',1,
 'Los hidrocarburos y la nomenclatura IUPAC',
 'Los hidrocarburos alifáticos: alcanos, alquenos y alquinos. Los hidrocarburos cíclicos y los aromáticos (el benceno). La nomenclatura IUPAC sistemática de los hidrocarburos. Las propiedades físicas y químicas. Las reacciones de los hidrocarburos (combustión, sustitución, adición). El petróleo, el gas natural y sus derivados; los hidrocarburos de Bolivia. La importancia de los hidrocarburos como combustibles y materias primas.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','5°',1,
 'Las funciones orgánicas oxigenadas',
 'Las funciones orgánicas con oxígeno: alcoholes, fenoles, éteres, aldehídos, cetonas, ácidos carboxílicos y ésteres. El grupo funcional, la nomenclatura IUPAC y las propiedades de cada función. Las reacciones características (oxidación, esterificación). El reconocimiento de estas funciones en sustancias cotidianas (alcohol, vinagre, aromas, azúcares). La importancia de las funciones oxigenadas en la industria, los alimentos y la vida.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',1,
 'Las funciones nitrogenadas y las reacciones orgánicas',
 'Las funciones orgánicas con nitrógeno: aminas, amidas y nitrilos (nociones), y los aminoácidos. El grupo funcional, la nomenclatura y las propiedades. Los principales tipos de reacciones orgánicas: sustitución, adición, eliminación, oxidación-reducción y condensación. Los mecanismos de reacción (noción). La síntesis orgánica y su importancia (fármacos, colorantes). La química orgánica al servicio de la producción y la salud.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El carbono y la isomería"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='El carbono y la isomería';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Construimos con modelos dos moléculas con la misma fórmula pero distinta estructura y vemos que son sustancias diferentes. Los estudiantes se sorprenden de que el mismo "conteo" de átomos dé compuestos distintos. Recuperan el carbono y la química orgánica de 3°-4° y descubren la hibridación y la isomería. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el átomo de CARBONO: la HIBRIDACIÓN (sp³, sp², sp) y los tipos de ENLACE, las CADENAS carbonadas y las FÓRMULAS. Estudiamos la ISOMERÍA: ESTRUCTURAL (de cadena, posición, función) y la ESTEREOISOMERÍA (geométrica cis-trans y ÓPTICA), y su importancia en las PROPIEDADES de los compuestos y en las moléculas biológicas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes representan moléculas orgánicas con sus fórmulas y construyen modelos de isómeros estructurales de un compuesto, identificando sus diferencias. Investigan un caso real donde la isomería importa (un fármaco, un aroma, una molécula biológica) y explican por qué, presentando sus modelos y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el carbono y la isomería? ¿Cómo lo aprendí? ¿Por qué la misma fórmula puede dar sustancias distintas? ¿Por qué importa la isomería en la vida y los fármacos? ¿Qué me sorprendió? Valoramos la riqueza y la precisión de la química del carbono como base de la diversidad de la materia y la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y asombro ante la química del carbono y valora la precisión de la estructura molecular en la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la hibridación del carbono, las fórmulas y la isomería estructural y la estereoisomería.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Representa moléculas orgánicas, construye isómeros e investiga un caso real donde la isomería es determinante.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El carbono y la isomería',
    'Estudio del carbono, la hibridación y la isomería con modelos de isómeros y un caso real donde la isomería es clave.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Hidrocarburos: nombrar el mundo del carbono"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='Los hidrocarburos y la nomenclatura IUPAC';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de los combustibles y derivados del petróleo y el gas que usamos, y de cómo se nombran químicamente. Los estudiantes ven la necesidad de un sistema universal de nombres. Recuperan los hidrocarburos de 3° y los profundizan con la nomenclatura IUPAC sistemática y los hidrocarburos aromáticos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los HIDROCARBUROS ALIFÁTICOS (ALCANOS, ALQUENOS, ALQUINOS), los CÍCLICOS y los AROMÁTICOS (el BENCENO), la NOMENCLATURA IUPAC sistemática, las propiedades físicas y químicas y las REACCIONES (combustión, sustitución, adición). Destacamos el PETRÓLEO, el GAS NATURAL y sus derivados y los hidrocarburos de BOLIVIA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes nombran hidrocarburos con la nomenclatura IUPAC (incluyendo ramificados) y, a la inversa, escriben fórmulas a partir del nombre. Clasifican reacciones de hidrocarburos e investigan la importancia del gas natural de Bolivia y su industrialización, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los hidrocarburos y la nomenclatura IUPAC? ¿Cómo lo aprendí? ¿Por qué es importante un sistema universal de nombres en química? ¿Por qué es estratégico el gas de Bolivia? ¿Qué impacto ambiental tienen los combustibles? Valoramos el lenguaje universal de la química y los recursos hidrocarburíferos de Bolivia con responsabilidad ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el lenguaje universal de la química y los recursos hidrocarburíferos de Bolivia con responsabilidad ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los hidrocarburos alifáticos, cíclicos y aromáticos, la nomenclatura IUPAC y sus reacciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Nombra y formula hidrocarburos con la nomenclatura IUPAC y clasifica sus reacciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hidrocarburos: nombrar el mundo del carbono',
    'Estudio de los hidrocarburos y la nomenclatura IUPAC con la formulación sistemática y la importancia del gas de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las funciones oxigenadas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='Las funciones orgánicas oxigenadas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Identificamos sustancias cotidianas: el alcohol, el vinagre (ácido), el aroma de una fruta (éster), el azúcar. Los estudiantes notan que cada una tiene un grupo de átomos característico. Recuperan los grupos funcionales de 3° y los profundizan con las funciones oxigenadas, su nomenclatura IUPAC y sus reacciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las FUNCIONES OXIGENADAS: ALCOHOLES, fenoles, ÉTERES, ALDEHÍDOS, CETONAS, ÁCIDOS CARBOXÍLICOS y ÉSTERES, con su GRUPO FUNCIONAL, su NOMENCLATURA IUPAC y sus propiedades. Estudiamos las REACCIONES características (OXIDACIÓN, ESTERIFICACIÓN) y el reconocimiento de estas funciones en sustancias cotidianas, con su importancia en la industria, los alimentos y la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican y nombran funciones oxigenadas en fórmulas y en sustancias cotidianas, y realizan o documentan una reacción (la esterificación para obtener un aroma, la oxidación de un alcohol). Elaboran una tabla de las funciones oxigenadas con ejemplos y usos, y la presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones oxigenadas? ¿Cómo lo aprendí? ¿Por qué el grupo funcional define las propiedades? ¿Qué funciones reconozco en mi vida diaria? ¿Cómo se forma un aroma o un ácido? Valoramos la química orgánica para comprender las sustancias que usamos y consumimos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y curiosidad científica y valora la química orgánica para comprender las sustancias de la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las funciones orgánicas oxigenadas, su nomenclatura IUPAC, sus propiedades y sus reacciones características.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica y nombra funciones oxigenadas y realiza o documenta una reacción característica (esterificación, oxidación).',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las funciones oxigenadas',
    'Estudio de las funciones orgánicas oxigenadas con su nomenclatura IUPAC y una reacción de esterificación u oxidación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Funciones nitrogenadas y reacciones orgánicas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='Las funciones nitrogenadas y las reacciones orgánicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de las proteínas (formadas por aminoácidos con nitrógeno) y de medicamentos y colorantes. Los estudiantes ven que el nitrógeno está en moléculas clave para la vida y la industria. Recuperan las funciones oxigenadas y completan con las funciones nitrogenadas y los grandes tipos de reacciones orgánicas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las FUNCIONES NITROGENADAS: AMINAS, AMIDAS y nitrilos y los AMINOÁCIDOS, con su grupo funcional, nomenclatura y propiedades. Estudiamos los principales TIPOS DE REACCIONES orgánicas (SUSTITUCIÓN, ADICIÓN, ELIMINACIÓN, oxidación-reducción, CONDENSACIÓN), los MECANISMOS de reacción y la SÍNTESIS ORGÁNICA y su importancia (fármacos, colorantes). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican funciones nitrogenadas (incluido el grupo amino de los aminoácidos) y clasifican reacciones orgánicas dadas según su tipo. Investigan la síntesis de un producto orgánico de importancia (un fármaco, un colorante, un jabón) y explican las reacciones implicadas, presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones nitrogenadas y las reacciones orgánicas? ¿Cómo lo aprendí? ¿Por qué el nitrógeno es clave en las proteínas y los fármacos? ¿Cómo se sintetizan los compuestos orgánicos? Valoramos la química orgánica como base de la síntesis de medicamentos, materiales y moléculas de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química orgánica como base de la síntesis de medicamentos, materiales y moléculas de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las funciones nitrogenadas, los aminoácidos y los principales tipos de reacciones orgánicas y la síntesis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica funciones nitrogenadas, clasifica reacciones orgánicas e investiga la síntesis de un producto orgánico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Funciones nitrogenadas y reacciones orgánicas',
    'Estudio de las funciones nitrogenadas y los tipos de reacciones orgánicas con la investigación de la síntesis de un producto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '5°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3ch-secundaria-quimica-5grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ch — Secundaria · Química · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 (química orgánica) → la BIOQUÍMICA y los
--   MATERIALES: las biomoléculas, las enzimas y el metabolismo, los polímeros
--   y los materiales, y la química, la salud y los medicamentos.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','5°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las biomoléculas, las enzimas y el metabolismo, los polímeros y los materiales y la química de los medicamentos, a través de la investigación, para comprender la química de la vida y los materiales y su aplicación en la salud y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en bioquímica, materiales y química de la salud. Verbo: Desarrollamos.'),
('Secundaria','Química','5°',2,1,
 'Investigamos la estructura y la función de las biomoléculas, las enzimas y el metabolismo, los polímeros y los medicamentos, mediante experimentos, para relacionar la química con la vida, la salud, los materiales y el cuidado del ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación a la salud y los materiales. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','5°',2,
 'Las biomoléculas',
 'La bioquímica y las biomoléculas. Los carbohidratos (monosacáridos, disacáridos, polisacáridos): estructura y función. Los lípidos (grasas, aceites, fosfolípidos): estructura y función. Las proteínas: los aminoácidos, el enlace peptídico y los niveles de estructura (primaria a cuaternaria). Los ácidos nucleicos (ADN y ARN): estructura y función. La relación entre la estructura química y la función biológica de cada biomolécula.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',2,
 'Las enzimas y el metabolismo',
 'Las enzimas como catalizadores biológicos: su naturaleza proteica, el sitio activo y el modelo de acción. Los factores que afectan la actividad enzimática (temperatura, pH). El metabolismo: el anabolismo y el catabolismo. Las rutas metabólicas (la glucólisis, la respiración celular, la fotosíntesis a nivel químico, nociones). El ATP y la energía. La bioquímica de la nutrición. La importancia de las enzimas en la vida, la salud y la industria (fermentación, biotecnología).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',2,
 'Los polímeros y los materiales',
 'Los polímeros: monómeros, polimerización (por adición y condensación) y macromoléculas. Los polímeros naturales (celulosa, almidón, caucho, proteínas) y sintéticos (plásticos, fibras, resinas). Las propiedades y los usos de los polímeros. Los nuevos materiales (biomateriales, materiales inteligentes, nanomateriales, nociones). El problema de los plásticos y los residuos. Los polímeros biodegradables y el reciclaje. La química de los materiales y la sostenibilidad.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','5°',2,
 'La química, la salud y los medicamentos',
 'La química farmacéutica y los medicamentos. El principio activo y el mecanismo de acción (noción). Los grupos de medicamentos (analgésicos, antibióticos, antiinflamatorios). El desarrollo de un medicamento y los ensayos clínicos. El uso racional de los medicamentos y los riesgos de la automedicación. La resistencia a los antibióticos. Las plantas medicinales y la fitoquímica de Bolivia. La química al servicio de la salud con responsabilidad.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las moléculas de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='Las biomoléculas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos pruebas en alimentos (almidón con yodo, proteínas, grasas) y conversamos sobre cómo unas pocas clases de moléculas forman toda la vida. Los estudiantes relacionan la química orgánica con la biología. Recuperan las biomoléculas de 3°-4° y las profundizan en su estructura química y su función biológica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las BIOMOLÉCULAS y su estructura química: los CARBOHIDRATOS (mono, di, polisacáridos), los LÍPIDOS (grasas, aceites, fosfolípidos), las PROTEÍNAS (AMINOÁCIDOS, enlace PEPTÍDICO, niveles de ESTRUCTURA primaria a cuaternaria) y los ÁCIDOS NUCLEICOS (ADN, ARN). Analizamos la relación entre la ESTRUCTURA química y la FUNCIÓN biológica de cada biomolécula. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes elaboran un cuadro o modelo de las biomoléculas (estructura, función, ejemplos, alimentos) y realizan pruebas de identificación en alimentos. Analizan la composición bioquímica de un alimento nativo de Bolivia y relacionan la estructura de una biomolécula con su función, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las biomoléculas? ¿Cómo lo aprendí? ¿Cómo la estructura química de una molécula define su función en la vida? ¿Por qué pocas clases de moléculas forman toda la vida? ¿Cómo se relaciona con mi alimentación? Valoramos la química de la vida con asombro y como base del cuidado de la salud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra asombro ante la química de la vida y la valora como base del cuidado de la salud y la alimentación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la estructura química y la función de los carbohidratos, lípidos, proteínas y ácidos nucleicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica biomoléculas en alimentos y relaciona la estructura química de una biomolécula con su función biológica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las moléculas de la vida',
    'Estudio de las biomoléculas (estructura y función) con pruebas en alimentos y el análisis de un alimento nativo de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las enzimas y el metabolismo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='Las enzimas y el metabolismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos cómo la saliva descompone el almidón o cómo la levadura fermenta, y cómo el calor o el ácido "estropean" estas reacciones. Los estudiantes descubren que unas moléculas aceleran las reacciones de la vida: las enzimas. Recuperan la cinética y los catalizadores de 4° y la respiración celular y profundizan en las enzimas y el metabolismo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las ENZIMAS como CATALIZADORES BIOLÓGICOS (naturaleza proteica, SITIO ACTIVO, modelo de acción) y los FACTORES que afectan su actividad (temperatura, pH). Estudiamos el METABOLISMO (ANABOLISMO y CATABOLISMO), las RUTAS metabólicas (glucólisis, respiración celular, fotosíntesis a nivel químico), el ATP y la energía, la bioquímica de la NUTRICIÓN y la importancia de las enzimas en la salud y la industria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan una experiencia sobre la actividad enzimática (la acción de la catalasa en el peróxido, o la digestión del almidón por la saliva) variando un factor (temperatura, pH) y la interpretan. Elaboran un esquema de una ruta metabólica o de la acción enzimática y lo presentan relacionándolo con la nutrición y la fermentación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las enzimas y el metabolismo? ¿Cómo lo aprendí? ¿Cómo aceleran las enzimas las reacciones de la vida? ¿Por qué la temperatura y el pH las afectan? ¿Cómo se relaciona con mi alimentación y la fermentación? Valoramos la bioquímica para comprender y cuidar los procesos de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor experimental y valora la bioquímica para comprender y cuidar los procesos de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las enzimas como catalizadores, los factores de su actividad, el metabolismo y las rutas metabólicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza una experiencia sobre la actividad enzimática y esquematiza una ruta metabólica o la acción enzimática.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las enzimas y el metabolismo',
    'Estudio de las enzimas y el metabolismo con una experiencia de actividad enzimática y el esquema de una ruta metabólica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Polímeros y materiales del futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='Los polímeros y los materiales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Clasificamos objetos según su material (plásticos, fibras, naturales) y hablamos de nuevos materiales (biomateriales, nanomateriales) y del problema de los residuos plásticos. Los estudiantes reconocen las macromoléculas. Recuperan los polímeros de 3° y los profundizan con la polimerización y los nuevos materiales sostenibles. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los POLÍMEROS: MONÓMEROS, POLIMERIZACIÓN (por ADICIÓN y CONDENSACIÓN) y MACROMOLÉCULAS. Distinguimos los polímeros NATURALES (celulosa, almidón, caucho, proteínas) y SINTÉTICOS (plásticos, fibras, resinas), sus propiedades y usos, los NUEVOS MATERIALES (biomateriales, materiales inteligentes, NANOMATERIALES), el problema de los plásticos y las ALTERNATIVAS (biodegradables, reciclaje) y la sostenibilidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican polímeros según su tipo y polimerización, y elaboran o documentan un bioplástico (a partir de almidón). Investigan un nuevo material (un biomaterial, un nanomaterial, un plástico biodegradable) y su aplicación, y proponen alternativas sostenibles a los plásticos para su comunidad, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los polímeros y los materiales? ¿Cómo lo aprendí? ¿Cómo se forman las macromoléculas? ¿Qué nuevos materiales transforman la tecnología? ¿Cómo reduzco el impacto de los plásticos? Valoramos la química de los materiales con responsabilidad ambiental y compromiso con la sostenibilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume la responsabilidad ambiental ante los plásticos y valora la química de los materiales sostenibles.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los polímeros, la polimerización, los polímeros naturales y sintéticos y los nuevos materiales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica polímeros, elabora un bioplástico e investiga un nuevo material proponiendo alternativas sostenibles.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Polímeros y materiales del futuro',
    'Estudio de los polímeros y los nuevos materiales con un bioplástico y propuestas de materiales sostenibles.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La química de la salud: los medicamentos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='La química, la salud y los medicamentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Revisamos prospectos de medicamentos comunes (su principio activo, dosis, advertencias) y hablamos de las plantas medicinales de Bolivia. Los estudiantes reflexionan sobre los riesgos de la automedicación. Recuperan la química y la salud de 3° y profundizan en la química farmacéutica y el uso racional de los medicamentos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA FARMACÉUTICA y los MEDICAMENTOS: el PRINCIPIO ACTIVO y el mecanismo de acción, los GRUPOS de medicamentos (analgésicos, ANTIBIÓTICOS, antiinflamatorios), el DESARROLLO de un medicamento y los ENSAYOS CLÍNICOS, el USO RACIONAL y los riesgos de la AUTOMEDICACIÓN, la RESISTENCIA a los antibióticos y las PLANTAS MEDICINALES y la fitoquímica de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes investigan un medicamento (su principio activo, su grupo, su uso correcto) o una planta medicinal de Bolivia y sus compuestos activos. Elaboran una campaña de uso racional de los medicamentos y de prevención de la automedicación y la resistencia a los antibióticos, que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química de los medicamentos? ¿Cómo lo aprendí? ¿Por qué es peligrosa la automedicación? ¿Por qué no debo abusar de los antibióticos? ¿Qué valor tienen las plantas medicinales? Valoramos la química al servicio de la salud con un uso responsable de los medicamentos y el respeto a los saberes medicinales de los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el uso responsable de los medicamentos, rechaza la automedicación y valora los saberes medicinales de los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química farmacéutica, el principio activo, los grupos de medicamentos, el uso racional y la fitoquímica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un medicamento o una planta medicinal y elabora una campaña de uso racional de los medicamentos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la salud: los medicamentos',
    'Estudio de la química farmacéutica con la investigación de un medicamento o planta medicinal y una campaña de uso racional.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '5°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3ci-secundaria-quimica-5grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ci — Secundaria · Química · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la química analítica cualitativa y cuantitativa, la
--   química ambiental y el análisis del agua, el aire y el suelo, y la
--   química industrial y los recursos de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','5°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la química analítica cualitativa y cuantitativa, la química ambiental y la química industrial de Bolivia, a través de la experimentación, para comprender el análisis de la materia y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en química analítica, ambiental e industrial. Verbo: Desarrollamos.'),
('Secundaria','Química','5°',3,1,
 'Investigamos las técnicas de análisis cualitativo y cuantitativo, el análisis ambiental del agua, el aire y el suelo y la química industrial de los recursos de Bolivia, mediante experimentos, para relacionar la química con la salud, la producción y el cuidado del ambiente al concluir el quinto grado.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','5°',3,
 'La química analítica cualitativa',
 'La química analítica y su importancia. El análisis cualitativo: la identificación de las sustancias y sus componentes. Las reacciones de identificación (ensayos a la llama, precipitación, formación de color). El reconocimiento de cationes y aniones (nociones). Los indicadores. La cromatografía como técnica de separación e identificación. Las técnicas de laboratorio y las normas de seguridad. La aplicación del análisis cualitativo en la salud, la industria y el ambiente.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',3,
 'La química analítica cuantitativa',
 'El análisis cuantitativo: la determinación de la cantidad de una sustancia. La gravimetría (medición de masa) y la volumetría (medición de volumen). La titulación o valoración ácido-base y redox. El punto de equivalencia y los indicadores. Los cálculos en el análisis cuantitativo. La precisión, la exactitud y el manejo de los errores. El análisis instrumental (espectrofotometría, nociones). La aplicación del análisis cuantitativo en el control de calidad.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',3,
 'La química ambiental',
 'La química del ambiente: el agua, el aire y el suelo. Los contaminantes químicos y sus efectos. El análisis de la calidad del agua (pH, dureza, oxígeno disuelto, contaminantes). El análisis del aire y la contaminación atmosférica. La contaminación del suelo y los agroquímicos. El tratamiento de aguas y de residuos. La química verde y la prevención de la contaminación. El monitoreo ambiental y su importancia en Bolivia. La química al servicio del cuidado del ambiente.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','5°',3,
 'La química industrial y los recursos de Bolivia',
 'La industria química y los grandes procesos de producción. La química aplicada a la transformación de los recursos de Bolivia: la minería y la metalurgia, los hidrocarburos y la petroquímica, el litio y las baterías, la industria alimentaria y agroindustrial. El valor agregado y la industrialización. El control de calidad y la normativa. La química verde en la industria. La química al servicio del desarrollo productivo, soberano y sostenible de Bolivia.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Identificar la materia: análisis cualitativo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química analítica cualitativa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos un ensayo a la llama (los colores característicos de distintos metales) y una cromatografía de tinta. Los estudiantes ven cómo la química permite "descubrir" qué hay en una muestra. Recuperan los indicadores y las reacciones de 3°-4° y descubren la química analítica cualitativa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA ANALÍTICA y el ANÁLISIS CUALITATIVO: la identificación de sustancias, las REACCIONES de identificación (ENSAYOS A LA LLAMA, precipitación, color), el reconocimiento de CATIONES y ANIONES, los INDICADORES y la CROMATOGRAFÍA como técnica de separación e identificación. Estudiamos las técnicas de laboratorio, las normas de SEGURIDAD y las aplicaciones en la salud, la industria y el ambiente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan ensayos de identificación sencillos (ensayo a la llama, una cromatografía en papel de tintas o pigmentos vegetales) e interpretan los resultados. Diseñan y ejecutan un análisis cualitativo para identificar una sustancia desconocida o separar los componentes de una mezcla, registrando el procedimiento y presentando sus hallazgos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis cualitativo? ¿Cómo lo aprendí? ¿Cómo identifica la química lo que hay en una muestra? ¿Dónde se aplica (forense, salud, ambiente, industria)? ¿Qué cuidados de seguridad seguí? Valoramos la química analítica como herramienta para conocer la composición de la materia con rigor y seguridad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y seguridad en el laboratorio y valora la química analítica para conocer la composición de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el análisis cualitativo, las reacciones de identificación, la cromatografía y las técnicas y la seguridad de laboratorio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza ensayos de identificación y diseña y ejecuta un análisis cualitativo de una sustancia o una mezcla con seguridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Identificar la materia: análisis cualitativo',
    'Estudio de la química analítica cualitativa con ensayos de identificación y un análisis de una sustancia o mezcla.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Medir con precisión: análisis cuantitativo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química analítica cuantitativa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Nos preguntamos no solo qué hay en una muestra, sino cuánto: cuánto ácido tiene un vinagre, cuánta cal un agua. Los estudiantes ven que se necesita medir con precisión. Recuperan la titulación y el pH de 4° y profundizan en el análisis cuantitativo: la volumetría y la gravimetría. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el ANÁLISIS CUANTITATIVO: la determinación de la cantidad de una sustancia, la GRAVIMETRÍA (masa) y la VOLUMETRÍA (volumen), la TITULACIÓN ácido-base y REDOX, el PUNTO DE EQUIVALENCIA y los indicadores, los CÁLCULOS, la PRECISIÓN y la EXACTITUD y el manejo de ERRORES, y el análisis INSTRUMENTAL (espectrofotometría), con aplicación al CONTROL DE CALIDAD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan una titulación ácido-base (por ejemplo, determinar la acidez de un vinagre con una base) y calculan la concentración a partir del punto de equivalencia, analizando la precisión y los errores. Aplican el análisis cuantitativo a un control de calidad real (un alimento, un agua) y presentan sus resultados con sus cálculos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis cuantitativo? ¿Cómo lo aprendí? ¿Cómo determino cuánto hay de una sustancia? ¿Por qué importan la precisión y la exactitud? ¿Cómo se aplica al control de calidad? Valoramos la química cuantitativa para garantizar la calidad y la seguridad de los productos con rigor científico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra precisión y rigor y valora la química cuantitativa para garantizar la calidad y la seguridad de los productos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el análisis cuantitativo, la gravimetría, la volumetría, la titulación, la precisión y la exactitud.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza una titulación, calcula la concentración a partir del punto de equivalencia y aplica el análisis a un control de calidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir con precisión: análisis cuantitativo',
    'Estudio del análisis cuantitativo con una titulación ácido-base y el control de calidad de un producto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química del ambiente"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química ambiental';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos casos de contaminación del agua, el aire y el suelo de Bolivia (minería, agroquímicos, residuos) y nos preguntamos cómo se mide y se previene. Los estudiantes reconocen los contaminantes químicos. Recuperan la química ambiental de 3° y la profundizan con el análisis de la calidad ambiental y la química verde. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA del AMBIENTE (agua, aire, suelo), los CONTAMINANTES químicos y sus efectos, el ANÁLISIS de la calidad del AGUA (pH, dureza, oxígeno disuelto, contaminantes), del AIRE y del SUELO. Estudiamos el TRATAMIENTO de aguas y residuos, la QUÍMICA VERDE y la prevención de la contaminación y el MONITOREO ambiental, con su importancia en Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan un análisis sencillo de la calidad de una muestra de agua de su comunidad (pH, turbidez, presencia de contaminantes con métodos accesibles) e interpretan los resultados. Investigan un problema de contaminación química de su región y proponen medidas de tratamiento o prevención según la química verde, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química ambiental? ¿Cómo lo aprendí? ¿Cómo se mide la calidad del agua y del aire? ¿Qué contamina mi región y cómo se previene? ¿Qué propone la química verde? Valoramos la química al servicio del cuidado del ambiente y el monitoreo como herramienta para proteger la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el compromiso con el cuidado del ambiente y valora el monitoreo y la química verde para proteger la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química ambiental, los contaminantes, el análisis de la calidad del agua, el aire y el suelo y la química verde.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Analiza la calidad de una muestra de agua e investiga un problema de contaminación proponiendo medidas de prevención.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química del ambiente',
    'Estudio de la química ambiental con el análisis de la calidad del agua y propuestas de prevención de la contaminación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La química industrial de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=3 AND titulo='La química industrial y los recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Seguimos la transformación de los recursos de Bolivia: del mineral al metal, del gas a la urea, del litio a la batería. Los estudiantes ven el valor de industrializar con química. Recuperan la química industrial de 3°-4° y la profundizan con los grandes procesos y la industrialización de los recursos de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la INDUSTRIA QUÍMICA y los grandes procesos, y la química aplicada a la transformación de los RECURSOS de Bolivia: la MINERÍA y la METALURGIA, los HIDROCARBUROS y la PETROQUÍMICA, el LITIO y las baterías, y la industria ALIMENTARIA y agroindustrial. Estudiamos el VALOR AGREGADO y la industrialización, el CONTROL DE CALIDAD y la normativa y la QUÍMICA VERDE en la industria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un proceso de la industria química de Bolivia (la metalurgia, la planta de urea, la del litio, una agroindustria) y elaboran un diagrama del proceso con su química y su valor agregado. Proponen mejoras de química verde y de industrialización sostenible para un recurso de su región y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química industrial de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviene industrializar nuestros recursos con química? ¿Cómo equilibrar producción y ambiente? ¿Qué papel puede tener la química en el futuro de Bolivia? Valoramos la química como motor del desarrollo productivo, soberano y sostenible de Bolivia al concluir el quinto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química como motor del desarrollo productivo, soberano y sostenible de Bolivia con responsabilidad ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química industrial, la transformación de los recursos de Bolivia, el valor agregado y la química verde industrial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un proceso de la industria química de Bolivia, lo diagrama y propone mejoras de química verde y sostenibilidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química industrial de Bolivia',
    'Estudio de la química industrial y la industrialización de los recursos de Bolivia con un diagrama de proceso y propuestas sostenibles.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '5°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cj-secundaria-cienciassociales-5grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cj — Secundaria · Ciencias Sociales · 5° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la SOCIOLOGÍA: la sociedad y su estudio, la
--   estructura y las instituciones, el cambio y los movimientos sociales y
--   los problemas sociales contemporáneos de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',1,1,
 'Desarrollamos la conciencia social y crítica mediante el estudio de la sociología, la estructura social, el cambio y los movimientos sociales y los problemas sociales de Bolivia, a través de la investigación, para comprender la sociedad y fortalecer el compromiso con la justicia y la transformación social.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en sociología, cambio social y problemas sociales. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','5°',1,1,
 'Analizamos la sociedad y sus estructuras, las instituciones, el cambio y los movimientos sociales y los problemas sociales contemporáneos de Bolivia con las herramientas de la sociología, valorando la justicia social, para asumir una mirada crítica y transformadora.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en análisis sociológico y compromiso transformador. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',1,
 'La sociología y el estudio de la sociedad',
 'La sociología como ciencia de la sociedad. El objeto y los métodos de la sociología. Los grandes pensadores y las corrientes sociológicas (nociones: Comte, Marx, Durkheim, Weber). La imaginación sociológica y la mirada crítica de lo social. Los conceptos básicos: hecho social, acción social, socialización. La investigación social y sus técnicas. La aplicación de la sociología a la comprensión de la realidad boliviana.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','5°',1,
 'La estructura y las instituciones sociales',
 'La estructura social: los grupos, las clases y los estratos sociales. La estratificación y la movilidad social. Las instituciones sociales (familia, educación, religión, Estado, economía) y sus funciones. Los roles, los estatus y las normas. El poder y la dominación en la sociedad. La desigualdad social y sus causas. La estructura social de Bolivia y su transformación. La construcción de una sociedad más justa e igualitaria.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','5°',1,
 'El cambio social y los movimientos sociales',
 'El cambio social: factores y formas. Las revoluciones y las reformas. Los movimientos sociales como agentes del cambio (obrero, indígena, feminista, ecologista, juvenil). La teoría de los movimientos sociales. La acción colectiva y la organización social. Los movimientos sociales en la historia de Bolivia y su rol protagónico. La participación social y la transformación de la sociedad. La sociología del cambio en Bolivia.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','5°',1,
 'Los problemas sociales contemporáneos de Bolivia',
 'Los problemas sociales actuales: la pobreza y la desigualdad, la exclusión y la discriminación, la violencia (de género, juvenil), las adicciones, la migración y el desempleo. El análisis de las causas estructurales. La cuestión de género y las desigualdades. La juventud y sus desafíos. Las políticas sociales y la respuesta del Estado. La participación ciudadana frente a los problemas sociales. La construcción de soluciones colectivas y comunitarias.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Mirar la sociedad: la sociología"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La sociología y el estudio de la sociedad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de un hecho social cotidiano (el desempleo, la migración, una moda) y nos preguntamos por sus causas profundas más allá de lo individual. Los estudiantes ejercitan la "imaginación sociológica". Recuperan las ciencias sociales de 3° y profundizan en la sociología como ciencia que estudia la sociedad con rigor. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la SOCIOLOGÍA como ciencia de la sociedad, su OBJETO y sus MÉTODOS, los grandes pensadores y CORRIENTES (Comte, MARX, DURKHEIM, WEBER) y la IMAGINACIÓN SOCIOLÓGICA. Estudiamos los conceptos básicos (HECHO SOCIAL, acción social, SOCIALIZACIÓN) y la INVESTIGACIÓN SOCIAL y sus técnicas, aplicados a la comprensión de la realidad boliviana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes realizan una investigación sociológica sobre un fenómeno de su comunidad (una costumbre, un problema, un cambio): formulan una pregunta, aplican una técnica (encuesta, entrevista, observación), analizan los datos con conceptos sociológicos y presentan sus hallazgos con mirada crítica. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la sociología? ¿Cómo lo aprendí? ¿Qué es la imaginación sociológica? ¿Por qué los problemas individuales tienen raíces sociales? ¿Cómo me ayuda a entender mi realidad? Valoramos la sociología como herramienta para comprender críticamente la sociedad y contribuir a transformarla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la sociología para comprender críticamente la sociedad y asume una actitud rigurosa y transformadora.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la sociología, su objeto y métodos, las corrientes y los conceptos básicos del análisis social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Realiza una investigación sociológica sobre un fenómeno de su comunidad aplicando técnicas y conceptos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mirar la sociedad: la sociología',
    'Estudio de la sociología y sus métodos con una investigación sociológica sobre un fenómeno de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cómo se estructura la sociedad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='La estructura y las instituciones sociales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos las instituciones que organizan nuestra vida (la familia, la escuela, el Estado) y las diferencias de clase y oportunidades en la sociedad. Los estudiantes reconocen la estructura social y la desigualdad. Recuperan la estructura social de 3° y la profundizan con las instituciones, la estratificación y la movilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ESTRUCTURA SOCIAL (grupos, CLASES, estratos), la ESTRATIFICACIÓN y la MOVILIDAD social, las INSTITUCIONES (familia, educación, religión, Estado, economía) y sus funciones, los ROLES, ESTATUS y NORMAS, el PODER y la DOMINACIÓN, la DESIGUALDAD social y sus causas, y la estructura social de BOLIVIA y su transformación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan la estructura social de Bolivia con datos (clases, ingresos, acceso a la educación y la salud) e investigan una institución social y su rol. Identifican una desigualdad estructural y proponen, con argumentos sociológicos, vías para una sociedad más justa, presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estructura y las instituciones sociales? ¿Cómo lo aprendí? ¿Por qué existe la desigualdad social? ¿Cómo influyen las instituciones en mi vida? ¿Qué hace posible la movilidad social? Valoramos el compromiso con la justicia social y la construcción de una sociedad más igualitaria e inclusiva. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume el compromiso con la justicia social y la construcción de una sociedad más igualitaria e inclusiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la estructura social, la estratificación, la movilidad, las instituciones sociales y la desigualdad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza la estructura social de Bolivia con datos e investiga una institución proponiendo vías hacia la justicia social.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se estructura la sociedad',
    'Estudio de la estructura y las instituciones sociales con el análisis de la desigualdad estructural de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La sociedad que cambia: los movimientos sociales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='El cambio social y los movimientos sociales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Recordamos cómo en Bolivia los movimientos sociales (obreros, indígenas, campesinos) han transformado la historia. Los estudiantes reconocen la fuerza de la organización colectiva. Recuperan los movimientos sociales de 4° y los analizan ahora con las herramientas de la sociología del cambio social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el CAMBIO SOCIAL (factores y formas), las REVOLUCIONES y las REFORMAS, los MOVIMIENTOS SOCIALES como agentes del cambio (obrero, indígena, feminista, ecologista, juvenil), la TEORÍA de los movimientos sociales, la ACCIÓN COLECTIVA y la organización, y el rol PROTAGÓNICO de los movimientos sociales en la historia de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un movimiento social de Bolivia (su origen, sus demandas, su organización, sus logros y su rol histórico) y lo analizan con la teoría sociológica del cambio. Identifican una causa social vigente y proponen formas de participación y organización, presentando sus análisis con compromiso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cambio social y los movimientos sociales? ¿Cómo lo aprendí? ¿Cómo transforman la sociedad los movimientos sociales? ¿Qué papel han tenido en Bolivia? ¿Cómo puedo participar en el cambio? Valoramos la organización colectiva y los movimientos sociales como motores de la justicia y la transformación social. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la organización colectiva y los movimientos sociales como motores de la justicia y asume un compromiso participativo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el cambio social, los movimientos sociales, la acción colectiva y su rol en la historia de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga y analiza un movimiento social de Bolivia con la teoría del cambio y propone formas de participación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La sociedad que cambia: los movimientos sociales',
    'Estudio del cambio social y los movimientos sociales con el análisis sociológico de un movimiento de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Los desafíos sociales de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=1 AND titulo='Los problemas sociales contemporáneos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos los problemas sociales que más afectan a Bolivia y a nuestra comunidad: la pobreza, la violencia de género, las adicciones, el desempleo juvenil. Los estudiantes expresan cómo les afectan. Recuperan la sociedad boliviana de 3° y profundizan en los problemas sociales con análisis estructural. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los PROBLEMAS SOCIALES actuales: la POBREZA y la DESIGUALDAD, la exclusión y la DISCRIMINACIÓN, la VIOLENCIA (de GÉNERO, juvenil), las ADICCIONES, la MIGRACIÓN y el DESEMPLEO. Analizamos las CAUSAS ESTRUCTURALES, la cuestión de GÉNERO, la JUVENTUD y sus desafíos, las POLÍTICAS SOCIALES y la participación ciudadana frente a los problemas sociales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un problema social de su comunidad con un enfoque estructural (causas, datos, afectados, políticas existentes) y diseñan una propuesta de acción o una campaña de sensibilización y solución comunitaria, con énfasis en la equidad de género y la inclusión, que difunden. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los problemas sociales de Bolivia? ¿Cómo lo aprendí? ¿Por qué los problemas sociales tienen causas estructurales? ¿Cómo afecta la desigualdad de género? ¿Cómo construimos soluciones colectivas? Valoramos la empatía, la equidad y el compromiso con la construcción de soluciones comunitarias a los problemas sociales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Demuestra empatía y compromiso con la equidad y la construcción de soluciones comunitarias a los problemas sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los problemas sociales contemporáneos de Bolivia, sus causas estructurales y las políticas sociales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un problema social con enfoque estructural y diseña una propuesta de acción o campaña comunitaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los desafíos sociales de Bolivia',
    'Estudio de los problemas sociales contemporáneos de Bolivia con una investigación estructural y una propuesta de acción comunitaria.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '5°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3ck-secundaria-cienciassociales-5grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ck — Secundaria · Ciencias Sociales · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 (sociología) → la ANTROPOLOGÍA y la CULTURA:
--   la antropología y la cultura, la diversidad y los pueblos de Bolivia,
--   la identidad y la interculturalidad y la descolonización.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',2,1,
 'Desarrollamos la conciencia intercultural y descolonizadora mediante el estudio de la antropología y la cultura, la diversidad y los pueblos de Bolivia, la identidad y la interculturalidad, a través de la investigación, para valorar la plurinacionalidad y fortalecer el diálogo de saberes.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante A: énfasis en antropología, diversidad cultural e interculturalidad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','5°',2,1,
 'Analizamos la cultura, la diversidad y los pueblos indígena originario campesinos de Bolivia, la identidad, la interculturalidad y la descolonización con las herramientas de la antropología, valorando la plurinacionalidad, para asumir el respeto y el diálogo entre culturas.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en antropología y descolonización. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',2,
 'La antropología y la cultura',
 'La antropología como ciencia del ser humano y la cultura. Las ramas de la antropología (física, cultural, social, lingüística, arqueológica). El concepto de cultura: elementos materiales y simbólicos. La diversidad cultural y el relativismo cultural frente al etnocentrismo. Los métodos de la antropología (la etnografía, el trabajo de campo). La cultura como construcción y herencia. La aplicación de la antropología a la comprensión de la diversidad de Bolivia.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','5°',2,
 'La diversidad cultural y los pueblos de Bolivia',
 'Bolivia como Estado Plurinacional: las 36 naciones y pueblos indígena originario campesinos. La diversidad de lenguas, cosmovisiones, organización social y formas de vida. Los pueblos de tierras altas y de tierras bajas. El patrimonio cultural material e inmaterial. Los saberes y conocimientos de los pueblos. La cosmovisión andino-amazónica y el ayllu. El reconocimiento constitucional de la plurinacionalidad y el respeto a la diversidad.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','5°',2,
 'La identidad y la interculturalidad',
 'La identidad cultural: personal, colectiva y nacional. La construcción de la identidad y su carácter dinámico. La pertenencia y la diversidad de identidades en Bolivia. La interculturalidad como diálogo y convivencia entre culturas en condiciones de igualdad. La diferencia entre multiculturalidad e interculturalidad. Los prejuicios, los estereotipos y la discriminación cultural. La construcción de una identidad plurinacional y de una sociedad intercultural.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','5°',2,
 'La descolonización y el diálogo de saberes',
 'La colonialidad: del colonialismo histórico a la colonialidad del poder, del saber y del ser. La descolonización como proceso de liberación cultural, epistémica y social. La crítica al eurocentrismo. La recuperación y revalorización de los saberes y conocimientos de los pueblos. El diálogo de saberes entre el conocimiento occidental y los conocimientos ancestrales. La descolonización en la educación y la sociedad boliviana. El horizonte del Vivir Bien y la sociedad plurinacional.',
 6, 6, 'Educación descolonizadora', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El ser humano y la cultura: antropología"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La antropología y la cultura';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Comparamos costumbres, comidas, fiestas y formas de saludar de distintas culturas y nos preguntamos por qué juzgamos lo distinto. Los estudiantes reflexionan sobre el etnocentrismo. Recuperan las culturas y la diversidad de 3°-4° y profundizan en la antropología y el concepto de cultura. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ANTROPOLOGÍA como ciencia del ser humano y la CULTURA, sus RAMAS (física, cultural, social, lingüística, arqueológica), el concepto de CULTURA (elementos materiales y simbólicos), la DIVERSIDAD cultural y el RELATIVISMO frente al ETNOCENTRISMO, los métodos (la ETNOGRAFÍA, el trabajo de campo) y la cultura como construcción y herencia, aplicados a Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes realizan una pequeña etnografía de un aspecto cultural de su comunidad (una fiesta, un oficio, una costumbre, un saber): observan, entrevistan y describen con mirada antropológica, sin juzgar. Elaboran un informe etnográfico que valora la cultura estudiada y lo presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la antropología y la cultura? ¿Cómo lo aprendí? ¿Qué es el etnocentrismo y por qué debo superarlo? ¿Por qué toda cultura tiene valor? ¿Cómo me ayuda la etnografía a comprender al otro? Valoramos la antropología para comprender y respetar la diversidad cultural de la humanidad y de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Supera el etnocentrismo y valora la antropología para comprender y respetar la diversidad cultural de la humanidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la antropología, sus ramas, el concepto de cultura, el relativismo cultural y la etnografía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Realiza una etnografía de un aspecto cultural de su comunidad con observación y entrevistas, sin juzgar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El ser humano y la cultura: antropología',
    'Estudio de la antropología y la cultura con una etnografía de un aspecto cultural de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Bolivia plurinacional: pueblos y diversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La diversidad cultural y los pueblos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Ubicamos en el mapa las naciones y pueblos de Bolivia, sus lenguas y formas de vida, de las tierras altas a las bajas. Los estudiantes reconocen la enorme diversidad del país. Recuperan la plurinacionalidad de 4° y la profundizan con las 36 naciones, sus cosmovisiones y su patrimonio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos a BOLIVIA como Estado PLURINACIONAL: las 36 NACIONES y PUEBLOS indígena originario campesinos, la diversidad de LENGUAS, COSMOVISIONES y organización social, los pueblos de TIERRAS ALTAS y BAJAS, el PATRIMONIO cultural material e inmaterial, los SABERES de los pueblos, la cosmovisión ANDINO-AMAZÓNICA y el AYLLU, y el reconocimiento constitucional de la diversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una nación o pueblo de Bolivia (su territorio, lengua, cosmovisión, organización, saberes y desafíos actuales) y elaboran un perfil cultural respetuoso. Construyen un mapa cultural colectivo de la diversidad de Bolivia y lo presentan valorando el aporte de cada pueblo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los pueblos y la diversidad de Bolivia? ¿Cómo lo aprendí? ¿Qué significa ser un Estado Plurinacional? ¿Qué aporta cada pueblo? ¿Cómo se relaciona el ayllu con el Vivir Bien? Valoramos la plurinacionalidad y la diversidad cultural de Bolivia como una riqueza y un patrimonio que debemos conocer y proteger. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la plurinacionalidad y la diversidad cultural de Bolivia como una riqueza y un patrimonio que debe proteger.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el Estado Plurinacional, las naciones y pueblos de Bolivia, sus cosmovisiones, el ayllu y el patrimonio cultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una nación o pueblo de Bolivia y construye un mapa cultural colectivo de la diversidad del país.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia plurinacional: pueblos y diversidad',
    'Estudio de la diversidad cultural y los pueblos de Bolivia con un perfil cultural y un mapa cultural colectivo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Identidad e interculturalidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La identidad y la interculturalidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre quiénes somos: nuestras raíces, lenguas, costumbres e identidades múltiples. Los estudiantes comparten su identidad y notan los prejuicios y estereotipos que existen. Recuperan la identidad y la interculturalidad de 4° y las profundizan como diálogo entre culturas en igualdad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la IDENTIDAD cultural (personal, colectiva, nacional), su CONSTRUCCIÓN y carácter DINÁMICO, la diversidad de identidades en Bolivia, la INTERCULTURALIDAD como DIÁLOGO y convivencia en IGUALDAD, la diferencia entre MULTICULTURALIDAD e INTERCULTURALIDAD, los PREJUICIOS, ESTEREOTIPOS y la DISCRIMINACIÓN, y la construcción de una identidad plurinacional y una sociedad intercultural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un autorretrato de su identidad cultural (raíces, lenguas, pertenencias) e identifican prejuicios y estereotipos presentes en su entorno y los medios. Diseñan una acción o campaña de promoción de la interculturalidad y de combate a la discriminación en la escuela, que ejecutan y presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la identidad y la interculturalidad? ¿Cómo lo aprendí? ¿Por qué la identidad es dinámica y múltiple? ¿En qué se diferencian multiculturalidad e interculturalidad? ¿Cómo combato los prejuicios? Valoramos nuestra identidad y la interculturalidad como diálogo en igualdad y rechazamos toda forma de discriminación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora su identidad y la interculturalidad como diálogo en igualdad y rechaza toda forma de discriminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la identidad cultural, la interculturalidad, la diferencia con la multiculturalidad y los prejuicios y estereotipos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un autorretrato de su identidad y diseña una campaña de interculturalidad y combate a la discriminación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Identidad e interculturalidad',
    'Estudio de la identidad y la interculturalidad con un autorretrato cultural y una campaña contra la discriminación.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Descolonización y diálogo de saberes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=2 AND titulo='La descolonización y el diálogo de saberes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre por qué durante siglos se consideró "superior" lo europeo y "inferior" lo indígena, y cómo eso sigue presente. Los estudiantes reconocen la colonialidad. Recuperan la colonización y la descolonización de 4° y las profundizan como colonialidad del poder, del saber y del ser y diálogo de saberes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la COLONIALIDAD (del colonialismo histórico a la colonialidad del PODER, del SABER y del SER), la DESCOLONIZACIÓN como liberación cultural, epistémica y social, la crítica al EUROCENTRISMO, la RECUPERACIÓN de los saberes de los pueblos, el DIÁLOGO DE SABERES entre el conocimiento occidental y los ancestrales, la descolonización en la EDUCACIÓN y el horizonte del VIVIR BIEN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes identifican expresiones de colonialidad en la vida cotidiana, los medios y el conocimiento, y recuperan un saber o conocimiento ancestral de su comunidad poniéndolo en diálogo con el conocimiento científico. Elaboran una propuesta de descolonización y diálogo de saberes para su contexto, que presentan con argumentos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la descolonización y el diálogo de saberes? ¿Cómo lo aprendí? ¿Qué es la colonialidad del saber y del ser? ¿Por qué revalorizar los saberes de los pueblos? ¿Cómo dialogan los conocimientos? Valoramos la descolonización y el diálogo de saberes como base de una sociedad plurinacional, justa y orientada al Vivir Bien. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la descolonización y el diálogo de saberes como base de una sociedad plurinacional, justa y orientada al Vivir Bien.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la colonialidad del poder, el saber y el ser, la descolonización, el eurocentrismo y el diálogo de saberes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Identifica expresiones de colonialidad y recupera un saber ancestral en diálogo con el conocimiento científico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Descolonización y diálogo de saberes',
    'Estudio de la descolonización y el diálogo de saberes con la recuperación de un saber ancestral en diálogo con la ciencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '5°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cl-secundaria-cienciassociales-5grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cl — Secundaria · Ciencias Sociales · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la ECONOMÍA POLÍTICA y el DESARROLLO — la economía
--   política, la economía de Bolivia, los modelos de desarrollo y el Vivir
--   Bien, y la globalización e integración.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',3,1,
 'Desarrollamos la conciencia crítica y económica mediante el estudio de la economía política, la economía plural de Bolivia, los modelos de desarrollo y el Vivir Bien y la globalización, a través del análisis, para comprender la realidad económica y asumir el compromiso con un desarrollo soberano y sostenible.',
 1, ARRAY['Educación productiva territorial','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en economía política, desarrollo y Vivir Bien. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','5°',3,1,
 'Analizamos la economía política, la economía plural de Bolivia, los modelos de desarrollo y la globalización con una mirada crítica, valorando el horizonte del Vivir Bien, para comprender la realidad económica y comprometernos con un desarrollo justo y sostenible al concluir el quinto grado.',
 2, ARRAY['Educación productiva territorial','Educación para la convivencia con valores sociocomunitarios'],
 'Variante B: énfasis en análisis económico crítico y desarrollo soberano. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',3,
 'La economía política y los sistemas económicos',
 'La economía política como ciencia social. Los conceptos económicos básicos: producción, distribución, circulación y consumo. Los factores de producción y las relaciones de producción. Los sistemas económicos a lo largo de la historia (comunidad primitiva, esclavismo, feudalismo, capitalismo, socialismo). El mercado y el Estado en la economía. Las corrientes del pensamiento económico (liberal, marxista, keynesiana, nociones). El análisis crítico de la economía.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','5°',3,
 'La economía plural de Bolivia',
 'El modelo económico social comunitario productivo. La economía plural: la economía estatal, privada, comunitaria y social cooperativa. Los recursos naturales y su nacionalización. La industrialización y el valor agregado. El comercio interno y externo. La distribución de la riqueza y la redistribución (los bonos y las políticas sociales). El rol del Estado en la economía boliviana. Los logros, los desafíos y los debates de la economía de Bolivia.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','5°',3,
 'El desarrollo y el Vivir Bien',
 'El concepto de desarrollo y sus enfoques (crecimiento económico, desarrollo humano, desarrollo sostenible). Los indicadores del desarrollo (PIB, IDH, pobreza, desigualdad). Las críticas al desarrollismo y al extractivismo. El Vivir Bien (Suma Qamaña, Sumak Kawsay) como paradigma alternativo. La relación armónica con la Madre Tierra. El desarrollo sostenible y los Objetivos de Desarrollo Sostenible. El horizonte de un desarrollo integral, comunitario y en equilibrio con la naturaleza.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','5°',3,
 'La globalización y la integración',
 'La globalización: dimensiones económica, política, cultural y tecnológica. Las ventajas y los problemas de la globalización. Las transnacionales y los organismos internacionales (FMI, Banco Mundial, OMC). La división internacional del trabajo y la dependencia. Los procesos de integración regional (CAN, MERCOSUR, UNASUR, ALBA, CELAC). Bolivia en la economía mundial y latinoamericana. La soberanía y la integración de los pueblos. El lugar de Bolivia en un mundo globalizado.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Entender la economía: economía política"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='La economía política y los sistemas económicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de cómo se produce, distribuye y consume lo que usamos, y de cómo han cambiado las formas de organizar la economía a lo largo de la historia. Los estudiantes reconocen los sistemas económicos. Recuperan la economía de 3°-4° y profundizan en la economía política y sus corrientes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ECONOMÍA POLÍTICA como ciencia social, los conceptos básicos (PRODUCCIÓN, DISTRIBUCIÓN, circulación, CONSUMO), los FACTORES y las RELACIONES de producción, los SISTEMAS ECONÓMICOS en la historia (comunidad primitiva, esclavismo, feudalismo, CAPITALISMO, SOCIALISMO), el MERCADO y el ESTADO, y las corrientes del pensamiento económico (LIBERAL, MARXISTA, KEYNESIANA). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo de los sistemas económicos (relaciones de producción, propiedad, distribución) y analizan un fenómeno económico actual (la inflación, el desempleo, la riqueza) desde distintas corrientes del pensamiento económico, presentando un análisis crítico argumentado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía política? ¿Cómo lo aprendí? ¿Por qué la economía es también política? ¿Cómo se diferencian los sistemas económicos? ¿Qué aportan las distintas corrientes? Valoramos la economía política como herramienta para comprender críticamente cómo se organiza la producción y la riqueza en la sociedad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una mirada crítica y valora la economía política para comprender cómo se organiza la producción y la riqueza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la economía política, los factores y relaciones de producción, los sistemas económicos y las corrientes del pensamiento.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara los sistemas económicos y analiza un fenómeno económico actual desde distintas corrientes del pensamiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Entender la economía: economía política',
    'Estudio de la economía política y los sistemas económicos con el análisis crítico de un fenómeno económico actual.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La economía plural de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='La economía plural de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos los distintos tipos de economía que conviven en Bolivia: las empresas estatales, las privadas, las cooperativas y la economía comunitaria. Los estudiantes reconocen la economía plural. Recuperan los recursos y la economía de Bolivia de 4° y profundizan en el modelo económico social comunitario productivo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el MODELO ECONÓMICO SOCIAL COMUNITARIO PRODUCTIVO y la ECONOMÍA PLURAL (estatal, privada, COMUNITARIA, social cooperativa), los RECURSOS NATURALES y su NACIONALIZACIÓN, la INDUSTRIALIZACIÓN y el VALOR AGREGADO, el COMERCIO, la DISTRIBUCIÓN de la riqueza y la REDISTRIBUCIÓN (bonos, políticas sociales), el ROL DEL ESTADO y los logros, desafíos y debates de la economía de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan la economía plural de Bolivia con datos (sectores, exportaciones, bonos, indicadores) y elaboran un esquema del modelo económico con sus logros y desafíos. Debaten o investigan un tema económico vigente de Bolivia (la industrialización, la redistribución, los recursos) y presentan una posición argumentada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía plural de Bolivia? ¿Cómo lo aprendí? ¿Qué es la economía plural? ¿Por qué importa la nacionalización y la industrialización? ¿Cómo se redistribuye la riqueza? Valoramos la economía comunitaria y el debate informado sobre el modelo económico para un desarrollo justo y soberano de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la economía comunitaria y el debate informado sobre el modelo económico para un desarrollo justo y soberano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el modelo económico social comunitario productivo, la economía plural, la nacionalización y la redistribución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza la economía plural de Bolivia con datos y argumenta una posición sobre un tema económico vigente del país.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía plural de Bolivia',
    'Estudio de la economía plural y el modelo económico de Bolivia con el análisis de datos y un debate económico argumentado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Desarrollo y Vivir Bien"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='El desarrollo y el Vivir Bien';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Nos preguntamos qué significa "desarrollo": ¿crecer económicamente a cualquier costo o vivir bien en armonía? Los estudiantes contrastan el desarrollismo con el Vivir Bien. Recuperan el desarrollo sostenible y el Vivir Bien de 3°-4° y los profundizan como paradigmas en debate. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el concepto de DESARROLLO y sus enfoques (CRECIMIENTO económico, desarrollo HUMANO, desarrollo SOSTENIBLE), los INDICADORES (PIB, IDH, pobreza, desigualdad), las CRÍTICAS al desarrollismo y al EXTRACTIVISMO, el VIVIR BIEN (Suma Qamaña, Sumak Kawsay) como paradigma alternativo, la relación con la MADRE TIERRA, los ODS y el horizonte de un desarrollo integral y comunitario. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes comparan indicadores de desarrollo (PIB e IDH de Bolivia y otros países) e interpretan qué miden y qué omiten. Contrastan el modelo desarrollista con el Vivir Bien y elaboran una propuesta de "buen vivir" para su comunidad que equilibre bienestar, comunidad y Madre Tierra, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el desarrollo y el Vivir Bien? ¿Cómo lo aprendí? ¿Qué miden y qué ocultan los indicadores como el PIB? ¿Qué propone el Vivir Bien frente al desarrollismo? ¿Cómo equilibrar bienestar y naturaleza? Valoramos el Vivir Bien como horizonte de un desarrollo integral, comunitario y en armonía con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el Vivir Bien como horizonte de un desarrollo integral, comunitario y en armonía con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los enfoques e indicadores del desarrollo, las críticas al extractivismo y el paradigma del Vivir Bien.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara indicadores de desarrollo y elabora una propuesta de buen vivir para su comunidad en armonía con la naturaleza.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Desarrollo y Vivir Bien',
    'Estudio de los modelos de desarrollo y el Vivir Bien con la comparación de indicadores y una propuesta de buen vivir.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia en un mundo globalizado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='La globalización y la integración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Rastreamos de dónde vienen los productos, las tecnologías y las modas que usamos, y cómo el mundo está interconectado. Los estudiantes reconocen la globalización y sus efectos. Recuperan la globalización de 4° y la profundizan con la integración regional y el lugar de Bolivia en el mundo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GLOBALIZACIÓN (económica, política, cultural, tecnológica), sus VENTAJAS y PROBLEMAS, las TRANSNACIONALES y los ORGANISMOS internacionales (FMI, Banco Mundial, OMC), la DIVISIÓN internacional del trabajo y la DEPENDENCIA, los procesos de INTEGRACIÓN regional (CAN, MERCOSUR, UNASUR, ALBA, CELAC) y el lugar de BOLIVIA en la economía mundial y latinoamericana, con la soberanía y la integración de los pueblos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un efecto de la globalización en Bolivia (en la economía, la cultura, la tecnología) ponderando ventajas y problemas, e investigan un proceso de integración regional y su importancia para Bolivia. Elaboran una conclusión argumentada sobre cómo Bolivia puede integrarse con soberanía, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la globalización y la integración? ¿Cómo lo aprendí? ¿Qué ventajas y problemas trae la globalización? ¿Por qué importa la integración regional? ¿Cómo se integra Bolivia con soberanía? Valoramos una integración de los pueblos basada en la soberanía, la justicia y la complementariedad al concluir el quinto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una integración de los pueblos basada en la soberanía, la justicia y la complementariedad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la globalización, los organismos internacionales, la dependencia y los procesos de integración regional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un efecto de la globalización en Bolivia e investiga un proceso de integración regional y su importancia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en un mundo globalizado',
    'Estudio de la globalización y la integración regional con el análisis de un efecto en Bolivia y la integración soberana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '5°' AND c.trimestre = 3;

