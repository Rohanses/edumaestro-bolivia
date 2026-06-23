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
