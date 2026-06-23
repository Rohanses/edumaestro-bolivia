-- ════════════════════════════════════════════════════════════════════
-- EduMaestro · Catálogo SEP · Secundaria 6° (6 áreas × 3 trimestres)
-- Bundle generado por concatenación de seeds/ (pegar en Supabase SQL Editor).
-- PRERREQUISITO: schema-v2.sql ya ejecutado.
-- ════════════════════════════════════════════════════════════════════


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cm-secundaria-matematica-6grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cm — Secundaria · Matemática · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la INTRODUCCIÓN AL CÁLCULO: las funciones reales,
--   el límite de una función, la continuidad y las asíntotas, y las sucesiones
--   y series. (Año de culminación, preparación preuniversitaria.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','6°',1,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de las funciones reales, el límite de una función, la continuidad y las sucesiones y series, a través de la resolución de problemas y la representación gráfica, para sentar las bases del cálculo y la formación científica preuniversitaria.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en funciones, límites y continuidad. Verbo: Desarrollamos.'),
('Secundaria','Matemática','6°',1,1,
 'Investigamos el comportamiento de las funciones reales mediante el cálculo de límites, el análisis de la continuidad y las asíntotas y el estudio de las sucesiones y series, para comprender los fundamentos del cálculo y aplicarlos a la ciencia y la tecnología.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en el análisis del comportamiento de funciones. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','6°',1,
 'Las funciones reales y sus tipos',
 'La función real de variable real: dominio, rango y representación. Los tipos de funciones: polinómicas, racionales, exponenciales, logarítmicas y trigonométricas. El análisis del comportamiento de las funciones (crecimiento, paridad, periodicidad). Las operaciones con funciones y la función compuesta. La función inversa. El gráfico de funciones y su interpretación. El uso de las funciones para modelar fenómenos de la ciencia, la economía y la naturaleza.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',1,
 'El límite de una función',
 'La idea intuitiva de límite: la aproximación a un valor. El límite de una función en un punto y los límites laterales. Las propiedades de los límites y su cálculo. Las indeterminaciones (0/0, ∞/∞) y su resolución (factorización, racionalización). Los límites infinitos y los límites en el infinito. El número e como límite (noción). La interpretación gráfica del límite. La aplicación del límite al estudio del comportamiento de funciones.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',1,
 'La continuidad y las asíntotas',
 'La continuidad de una función en un punto y en un intervalo. Los tipos de discontinuidad (evitable, de salto, infinita). El estudio de la continuidad mediante límites. Las asíntotas verticales, horizontales y oblicuas y su cálculo. El análisis completo del comportamiento de una función racional. La representación gráfica detallada de funciones. La aplicación de la continuidad y las asíntotas al modelado de situaciones reales.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','6°',1,
 'Las sucesiones y las series',
 'Las sucesiones: definición, término general y representación. Las sucesiones aritméticas y geométricas y sus propiedades. El límite de una sucesión y la convergencia. Las series: la suma de los términos de una sucesión. La serie geométrica y su suma. Las progresiones aplicadas a problemas de crecimiento, interés compuesto y fenómenos naturales. La introducción a la idea de proceso infinito y aproximación.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El universo de las funciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='Las funciones reales y sus tipos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Modelamos situaciones reales (un crecimiento, una caída, un sonido) con distintos tipos de funciones y comparamos sus gráficas. Los estudiantes reconocen cada familia de funciones por su forma. Recuperan las funciones de 4°-5° y las sistematizan como herramienta para modelar el mundo, base del cálculo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la FUNCIÓN REAL (DOMINIO, RANGO, representación) y sus TIPOS (POLINÓMICAS, RACIONALES, EXPONENCIALES, LOGARÍTMICAS, TRIGONOMÉTRICAS). Analizamos el COMPORTAMIENTO (crecimiento, PARIDAD, PERIODICIDAD), las OPERACIONES con funciones, la función COMPUESTA y la INVERSA, y el GRÁFICO y su interpretación para modelar fenómenos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes determinan el dominio, el rango y el comportamiento de funciones de distintos tipos y las grafican. Componen funciones y hallan inversas. Modelan un fenómeno real (crecimiento poblacional, decaimiento, oscilación) con la función adecuada, justificando su elección, y presentan su modelo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones reales? ¿Cómo lo aprendí? ¿Cómo reconozco cada tipo de función por su gráfica? ¿Cómo elijo una función para modelar un fenómeno? ¿Por qué son la base del cálculo? Valoramos las funciones como un lenguaje potente para describir y predecir los fenómenos del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y valora las funciones como un lenguaje potente para describir y predecir los fenómenos del mundo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las funciones reales, sus tipos, su comportamiento, la composición y la función inversa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Determina dominio, rango y comportamiento, grafica funciones y modela un fenómeno real con la función adecuada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El universo de las funciones',
    'Estudio de las funciones reales y sus tipos con el modelado de un fenómeno real con la función adecuada.',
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
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='El límite de una función';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Calculamos el valor al que se acerca una función dando a x valores cada vez más próximos a un punto, y observamos la tendencia en una tabla y una gráfica. Los estudiantes descubren la idea de límite. Este concepto, nuevo y central, abre la puerta al cálculo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la idea de LÍMITE (aproximación a un valor), el LÍMITE en un punto y los LÍMITES LATERALES, las PROPIEDADES y el cálculo de límites, las INDETERMINACIONES (0/0, ∞/∞) y su resolución (FACTORIZACIÓN, RACIONALIZACIÓN), los LÍMITES INFINITOS y en el INFINITO, el número e como límite y la interpretación GRÁFICA del límite. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan límites de distintos tipos (directos, laterales, indeterminados con factorización y racionalización, en el infinito) y los relacionan con la gráfica de la función. Resuelven un conjunto graduado de problemas de límites e interpretan el comportamiento de la función a partir de ellos, presentando sus procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el límite? ¿Cómo lo aprendí? ¿Qué significa que una función "tiende" a un valor? ¿Cómo resuelvo una indeterminación? ¿Por qué el límite es la base del cálculo? Valoramos el concepto de límite como una idea poderosa que permite estudiar lo infinito y lo infinitesimal con rigor. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y perseverancia y valora el límite como idea poderosa para estudiar lo infinito con precisión.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el concepto de límite, los límites laterales, las indeterminaciones y los límites infinitos y en el infinito.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula límites de distintos tipos, resuelve indeterminaciones y relaciona el límite con la gráfica de la función.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Acercarse sin llegar: el límite',
    'Estudio del límite de una función con el cálculo de indeterminaciones y la interpretación gráfica del comportamiento.',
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
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='La continuidad y las asíntotas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos gráficas con saltos, huecos y ramas que se acercan a una recta sin tocarla. Los estudiantes distinguen funciones continuas de discontinuas y descubren las asíntotas. Aplican los límites recién aprendidos para estudiar la continuidad y el comportamiento de las funciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la CONTINUIDAD de una función en un punto y en un intervalo, los tipos de DISCONTINUIDAD (EVITABLE, de SALTO, INFINITA) y el estudio de la continuidad mediante LÍMITES. Estudiamos las ASÍNTOTAS VERTICALES, HORIZONTALES y OBLICUAS y su cálculo, el análisis completo de una función RACIONAL y su representación gráfica detallada. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes estudian la continuidad de funciones (clasificando sus discontinuidades con límites) y determinan las asíntotas de funciones racionales. Realizan el análisis completo de una función racional (dominio, asíntotas, comportamiento) y construyen su gráfica detallada, presentando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la continuidad y las asíntotas? ¿Cómo lo aprendí? ¿Cómo uso los límites para estudiar la continuidad? ¿Qué me dicen las asíntotas sobre una función? ¿Cómo construyo una gráfica completa? Valoramos el análisis riguroso del comportamiento de las funciones como herramienta del pensamiento matemático. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y valora el análisis del comportamiento de las funciones como herramienta del pensamiento matemático.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la continuidad, los tipos de discontinuidad y las asíntotas verticales, horizontales y oblicuas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Estudia la continuidad con límites, determina asíntotas y realiza el análisis y la gráfica completa de una función racional.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Continuidad y asíntotas',
    'Estudio de la continuidad y las asíntotas con el análisis y la gráfica completa de una función racional.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Sucesiones y series: el infinito ordenado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°'
      AND trimestre=1 AND titulo='Las sucesiones y las series';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos patrones numéricos: el crecimiento de un ahorro con interés, la reproducción de una población, una sucesión geométrica. Los estudiantes buscan el término general y la suma. Recuperan las progresiones de 4° y las profundizan con el límite de una sucesión y las series. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las SUCESIONES (definición, TÉRMINO GENERAL, representación), las sucesiones ARITMÉTICAS y GEOMÉTRICAS y sus propiedades, el LÍMITE de una sucesión y la CONVERGENCIA, las SERIES (suma de los términos), la SERIE GEOMÉTRICA y su suma, y las progresiones aplicadas al CRECIMIENTO, el INTERÉS COMPUESTO y los fenómenos naturales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes hallan términos generales y sumas de sucesiones aritméticas y geométricas, analizan la convergencia de una sucesión y calculan la suma de una serie geométrica. Aplican las progresiones a un problema real (interés compuesto, crecimiento, depreciación) y presentan la solución con su modelo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las sucesiones y las series? ¿Cómo lo aprendí? ¿Qué significa que una sucesión converge? ¿Cómo se suma una serie infinita? ¿Cómo modelo el interés compuesto? Valoramos las sucesiones y series como una forma de ordenar y comprender el infinito con aplicaciones en la economía y la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y valora las sucesiones y series para comprender el infinito y modelar fenómenos económicos y naturales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las sucesiones aritméticas y geométricas, el límite de una sucesión, la convergencia y las series.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Halla términos generales y sumas, analiza la convergencia y aplica las progresiones a un problema real como el interés compuesto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sucesiones y series: el infinito ordenado',
    'Estudio de las sucesiones y series con el análisis de convergencia y la aplicación al interés compuesto y el crecimiento.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '6°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cn-secundaria-matematica-6grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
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


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3co-secundaria-matematica-6grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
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


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cp-secundaria-comunicacion-6grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cp — Secundaria · Comunicación y Lenguajes · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la LITERATURA CONTEMPORÁNEA: las vanguardias del
--   siglo XX, el boom latinoamericano, la literatura boliviana contemporánea
--   y el análisis y la crítica literaria. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',1,1,
 'Desarrollamos la sensibilidad estética y el pensamiento crítico mediante el estudio de las vanguardias literarias, el boom latinoamericano, la literatura boliviana contemporánea y el análisis literario, a través de la lectura y la producción, para valorar la literatura como expresión de la identidad y la condición humana.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante A: énfasis en literatura contemporánea y crítica. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','6°',1,1,
 'Analizamos las vanguardias, la narrativa latinoamericana contemporánea y la literatura boliviana actual aplicando las herramientas de la crítica literaria, valorando la palabra como creación, para fortalecer la lectura crítica y la producción literaria propia.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante B: énfasis en análisis crítico y producción literaria. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',1,
 'Las vanguardias literarias del siglo XX',
 'El contexto histórico del siglo XX y la ruptura vanguardista. Los movimientos de vanguardia (futurismo, dadaísmo, surrealismo, creacionismo, ultraísmo). La renovación del lenguaje poético y la experimentación. Los grandes poetas (Vallejo, Neruda, Huidobro, García Lorca). La poesía vanguardista en Latinoamérica y Bolivia. Los recursos y las rupturas formales. La lectura, el análisis y la valoración de la poesía vanguardista y su renovación del lenguaje.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',1,
 'El boom y la narrativa latinoamericana',
 'El contexto de la narrativa latinoamericana del siglo XX. El realismo mágico y lo real maravilloso. El boom latinoamericano y sus autores (García Márquez, Cortázar, Vargas Llosa, Rulfo, Borges). Las técnicas narrativas innovadoras (el tiempo, el narrador, la estructura). Los temas latinoamericanos: identidad, historia, poder, lo fantástico. La lectura y el análisis de obras del boom. La proyección de la narrativa latinoamericana contemporánea.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',1,
 'La literatura boliviana contemporánea',
 'La literatura boliviana del siglo XX y XXI. La narrativa, la poesía, el teatro y el ensayo bolivianos contemporáneos. Los autores y las obras representativas (de la generación del Chaco a las voces actuales). Los temas de la literatura boliviana: la identidad, lo social, lo histórico, lo urbano y lo indígena. La literatura en las lenguas originarias. Las nuevas voces y la literatura emergente. La lectura, el análisis y la valoración de la literatura boliviana como expresión de la identidad nacional.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',1,
 'El análisis y la crítica literaria',
 'La teoría y la crítica literaria. Las corrientes de análisis (formalismo, estructuralismo, sociocrítica, nociones). Los niveles del análisis literario: forma, contenido, contexto y sentido. La interpretación y la valoración fundamentada de un texto literario. El comentario y la reseña crítica. La intertextualidad y el diálogo entre obras. La producción de un análisis crítico literario riguroso y argumentado de una obra elegida.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Romper para crear: las vanguardias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='Las vanguardias literarias del siglo XX';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema vanguardista que rompe con la rima y la lógica habitual y conversamos sobre por qué los poetas del siglo XX quisieron renovarlo todo. Los estudiantes se sorprenden ante la experimentación. Recuperan la poesía y los movimientos literarios de 4°-5° y descubren las vanguardias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el CONTEXTO del siglo XX y la RUPTURA vanguardista, los MOVIMIENTOS (FUTURISMO, DADAÍSMO, SURREALISMO, CREACIONISMO, ULTRAÍSMO), la RENOVACIÓN del lenguaje poético y la EXPERIMENTACIÓN, los grandes poetas (VALLEJO, NERUDA, HUIDOBRO, GARCÍA LORCA), la vanguardia en Latinoamérica y Bolivia y los RECURSOS y rupturas formales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un poema vanguardista (movimiento, recursos, ruptura, sentido) y crean un poema propio de inspiración vanguardista experimentando con el lenguaje y la forma. Comparten sus creaciones en un recital y elaboran un breve comentario del movimiento que inspiró su obra. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las vanguardias? ¿Cómo lo aprendí? ¿Por qué los vanguardistas rompieron con la tradición? ¿Cómo renovaron el lenguaje? ¿Qué sentí al crear un poema vanguardista? Valoramos la vanguardia como una audaz renovación del lenguaje y la libertad creadora de la palabra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la vanguardia como renovación del lenguaje y demuestra audacia y libertad creadora en la palabra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las vanguardias literarias, sus movimientos, sus recursos y su renovación del lenguaje poético.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un poema vanguardista y crea un poema propio experimentando con el lenguaje y la forma.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Romper para crear: las vanguardias',
    'Estudio de las vanguardias literarias con el análisis y la creación de un poema de inspiración vanguardista.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Realismo mágico: el boom latinoamericano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El boom y la narrativa latinoamericana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento donde lo extraordinario se cuenta como lo más natural (una lluvia de flores, un personaje que asciende al cielo). Los estudiantes descubren el realismo mágico. Recuperan la narrativa latinoamericana de 5° y la profundizan con el boom y sus técnicas innovadoras. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el contexto de la narrativa latinoamericana, el REALISMO MÁGICO y lo REAL MARAVILLOSO, el BOOM y sus autores (GARCÍA MÁRQUEZ, CORTÁZAR, VARGAS LLOSA, RULFO, BORGES), las TÉCNICAS narrativas innovadoras (el TIEMPO, el NARRADOR, la ESTRUCTURA) y los TEMAS latinoamericanos (identidad, historia, poder, lo fantástico). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan un cuento o fragmento del boom (técnicas, temas, realismo mágico) y escriben un relato breve propio que incorpore el realismo mágico aplicado a su contexto boliviano. Comparten sus relatos y comentan cómo lo extraordinario ilumina la realidad latinoamericana. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el boom y el realismo mágico? ¿Cómo lo aprendí? ¿Por qué el boom dio fama mundial a la literatura latinoamericana? ¿Cómo funciona el realismo mágico? ¿Qué dice de nuestra identidad? Valoramos la narrativa latinoamericana como una de las grandes creaciones de la literatura universal y un espejo de nuestra identidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la narrativa latinoamericana como gran creación de la literatura universal y espejo de la identidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el boom latinoamericano, el realismo mágico, sus autores, técnicas y temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una obra del boom y escribe un relato propio con realismo mágico aplicado a su contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Realismo mágico: el boom latinoamericano',
    'Estudio del boom y el realismo mágico con el análisis de una obra y la escritura de un relato propio con realismo mágico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Nuestras voces: literatura boliviana"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='La literatura boliviana contemporánea';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos a autores bolivianos contemporáneos que hablan de nuestra realidad: lo social, lo urbano, lo indígena, lo histórico. Los estudiantes se reconocen en estas voces. Recuperan la literatura boliviana de 4°-5° y la profundizan en sus expresiones contemporáneas y en lenguas originarias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA BOLIVIANA del siglo XX y XXI: la NARRATIVA, la POESÍA, el TEATRO y el ENSAYO contemporáneos, los AUTORES y obras representativas (de la generación del CHACO a las voces actuales), los TEMAS (identidad, lo social, histórico, urbano, indígena), la literatura en LENGUAS ORIGINARIAS y las NUEVAS VOCES emergentes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan una obra de la literatura boliviana contemporánea (tema, contexto, voz, identidad) e investigan a su autor. Elaboran una reseña que valora la obra como expresión de la identidad boliviana y, si es posible, recogen y comparten una creación literaria en lengua originaria de su región. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana contemporánea? ¿Cómo lo aprendí? ¿Cómo expresa nuestra identidad y realidad? ¿Qué temas aborda? ¿Por qué importa la literatura en lenguas originarias? Valoramos la literatura boliviana como expresión viva de nuestra identidad plural y como patrimonio que debemos leer y difundir. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como expresión viva de la identidad plural y patrimonio que debe leer y difundir.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura boliviana contemporánea, sus autores, temas y la producción en lenguas originarias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una obra boliviana contemporánea, investiga a su autor y elabora una reseña valorando su identidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Nuestras voces: literatura boliviana',
    'Estudio de la literatura boliviana contemporánea con el análisis de una obra y una reseña que valora la identidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leer con ojo crítico: análisis literario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=1 AND titulo='El análisis y la crítica literaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos opiniones superficiales sobre una obra con un análisis fundamentado, y vemos que interpretar tiene método. Los estudiantes descubren la crítica literaria. Integran todo lo leído (vanguardias, boom, literatura boliviana) para analizar una obra con rigor y argumentos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la TEORÍA y la CRÍTICA literaria, las corrientes de análisis (FORMALISMO, ESTRUCTURALISMO, SOCIOCRÍTICA), los NIVELES del análisis (FORMA, CONTENIDO, CONTEXTO, SENTIDO), la INTERPRETACIÓN y la valoración fundamentada, el COMENTARIO y la RESEÑA crítica y la INTERTEXTUALIDAD y el diálogo entre obras. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen una obra (de las estudiadas u otra) y producen un análisis crítico literario riguroso: contextualizan, analizan la forma y el contenido, interpretan el sentido y argumentan una valoración. Revisan el texto entre pares y presentan su crítica literaria fundamentada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el análisis y la crítica literaria? ¿Cómo lo aprendí? ¿Qué niveles considero al analizar una obra? ¿Cómo fundamento mi interpretación? ¿Qué aporta la crítica a la lectura? Valoramos la crítica literaria como una forma de leer con profundidad, rigor y sensibilidad, y de dialogar con las obras. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la crítica literaria como forma de leer con profundidad, rigor y sensibilidad y de dialogar con las obras.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la teoría y la crítica literaria, las corrientes de análisis y los niveles de la interpretación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce un análisis crítico literario riguroso de una obra, fundamentando la interpretación y la valoración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer con ojo crítico: análisis literario',
    'Estudio del análisis y la crítica literaria con la producción de una crítica literaria rigurosa y fundamentada de una obra.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '6°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cq-secundaria-comunicacion-6grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cq — Secundaria · Comunicación y Lenguajes · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (literatura) → la LENGUA, el DISCURSO y los
--   MEDIOS: la lingüística y el lenguaje, el análisis del discurso y la
--   argumentación, los medios y la comunicación digital, y la oratoria y el debate.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',2,1,
 'Desarrollamos la competencia comunicativa y el pensamiento crítico mediante el estudio de la lingüística, el análisis del discurso y la argumentación, los medios y la comunicación digital y la oratoria, a través de la práctica comunicativa, para comunicarnos con eficacia, ética y sentido crítico en todos los contextos.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante A: énfasis en lingüística, discurso y medios. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','6°',2,1,
 'Analizamos el lenguaje, el discurso y la argumentación, los medios de comunicación y la comunicación digital, y practicamos la oratoria y el debate, valorando la comunicación ética, para ejercer una ciudadanía comunicativa crítica y participativa.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación productiva territorial'],
 'Variante B: énfasis en comunicación crítica y ciudadanía. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',2,
 'La lingüística y el estudio del lenguaje',
 'La lingüística como ciencia del lenguaje. El signo lingüístico (significante y significado) y la semiótica. Los niveles de estudio de la lengua: fonético-fonológico, morfosintáctico, léxico-semántico y pragmático. El lenguaje como sistema y como hecho social. Las variedades lingüísticas (geográficas, sociales, de registro). El plurilingüismo de Bolivia y las lenguas en contacto. La reflexión científica sobre el lenguaje y su valoración como facultad humana.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',2,
 'El análisis del discurso y la argumentación',
 'El discurso y sus tipos. El análisis del discurso: la intención, el contexto, los implícitos y la ideología. La argumentación: la tesis, los argumentos, las pruebas y las falacias. Los recursos persuasivos y retóricos. El discurso político, publicitario y mediático y su análisis crítico. La detección de la manipulación, los sesgos y las falacias en el discurso. La producción de discursos argumentativos sólidos, éticos y bien fundamentados.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',2,
 'Los medios y la comunicación digital',
 'Los medios masivos de comunicación y su rol social. El lenguaje de los medios (prensa, radio, televisión). La comunicación digital, las redes sociales y la cultura digital. La alfabetización mediática e informacional. Las noticias falsas (fake news), la desinformación y su verificación. La identidad digital, la huella digital y la ciudadanía digital. El uso ético, crítico y responsable de los medios y las TIC. La producción de contenidos comunicacionales responsables.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',2,
 'La oratoria, el debate y el discurso público',
 'La comunicación oral formal y el discurso público. La oratoria: la estructura del discurso, la voz, el cuerpo y la conexión con el auditorio. La preparación y la exposición de un discurso. El debate: la argumentación oral, la réplica y la contraréplica. Las técnicas de la persuasión ética. La escucha activa y el respeto en el intercambio de ideas. La práctica de la oratoria y el debate sobre temas relevantes de la realidad de Bolivia.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La ciencia del lenguaje"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='La lingüística y el estudio del lenguaje';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Reflexionamos sobre cómo una misma idea se dice distinto según la región, el grupo o la situación, y cómo en Bolivia conviven muchas lenguas. Los estudiantes se asombran ante el lenguaje como objeto de estudio. Recuperan la gramática de años previos y la elevan a una mirada científica: la lingüística. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LINGÜÍSTICA como ciencia del lenguaje, el SIGNO lingüístico (SIGNIFICANTE y SIGNIFICADO) y la SEMIÓTICA, los NIVELES de estudio (FONÉTICO-FONOLÓGICO, MORFOSINTÁCTICO, LÉXICO-SEMÁNTICO, PRAGMÁTICO), el lenguaje como SISTEMA y hecho SOCIAL, las VARIEDADES lingüísticas y el PLURILINGÜISMO de Bolivia y las lenguas en contacto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un texto en distintos niveles lingüísticos e investigan las variedades del español de su región y la situación de las lenguas originarias de su entorno. Elaboran un pequeño estudio sobre el plurilingüismo de su comunidad y lo presentan valorando la diversidad lingüística. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lingüística? ¿Cómo lo aprendí? ¿Qué niveles de estudio tiene la lengua? ¿Por qué hay variedades lingüísticas? ¿Qué valor tiene el plurilingüismo de Bolivia? Valoramos el lenguaje como facultad humana y el plurilingüismo de Bolivia como una riqueza cultural que debemos conocer y proteger. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el lenguaje como facultad humana y el plurilingüismo de Bolivia como riqueza cultural que debe proteger.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la lingüística, el signo lingüístico, los niveles de estudio de la lengua y las variedades lingüísticas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un texto en distintos niveles lingüísticos y elabora un estudio sobre el plurilingüismo de su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La ciencia del lenguaje',
    'Estudio de la lingüística y los niveles de la lengua con un estudio sobre el plurilingüismo de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Discurso y argumentación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='El análisis del discurso y la argumentación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos un discurso político o un anuncio publicitario y descubrimos qué dice, qué oculta y cómo busca persuadirnos. Los estudiantes detectan intenciones y trucos. Recuperan el texto argumentativo de 4°-5° y lo profundizan con el análisis del discurso y las falacias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el DISCURSO y sus tipos, el ANÁLISIS DEL DISCURSO (INTENCIÓN, CONTEXTO, IMPLÍCITOS, IDEOLOGÍA), la ARGUMENTACIÓN (TESIS, ARGUMENTOS, PRUEBAS, FALACIAS), los RECURSOS persuasivos y RETÓRICOS, el discurso POLÍTICO, PUBLICITARIO y MEDIÁTICO y la detección de la MANIPULACIÓN, los SESGOS y las FALACIAS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan críticamente un discurso real (político, publicitario o mediático) identificando la intención, la ideología, los recursos persuasivos y las falacias. Producen luego un discurso argumentativo propio, sólido y ético, sobre un tema de interés y lo someten a revisión, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el discurso y la argumentación? ¿Cómo lo aprendí? ¿Cómo descubro la intención y la ideología de un discurso? ¿Cómo detecto una falacia? ¿Cómo argumento con ética? Valoramos el análisis crítico del discurso como una herramienta para no dejarnos manipular y para argumentar con honestidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el análisis crítico del discurso para no dejarse manipular y asume el compromiso de argumentar con honestidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el análisis del discurso, la argumentación, las falacias y los recursos persuasivos y retóricos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente un discurso real detectando falacias y produce un discurso argumentativo sólido y ético.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Discurso y argumentación',
    'Estudio del análisis del discurso y la argumentación con la crítica de un discurso real y la producción de uno propio ético.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Medios, redes y ciudadanía digital"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='Los medios y la comunicación digital';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Rastreamos una noticia que se viralizó y verificamos si era verdadera, y conversamos sobre cómo las redes moldean lo que pensamos. Los estudiantes reconocen el poder de los medios y las fake news. Recuperan los medios de comunicación de 4°-5° y los profundizan con la comunicación y la ciudadanía digital. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los MEDIOS MASIVOS y su rol social, el LENGUAJE de los medios (prensa, radio, TV), la COMUNICACIÓN DIGITAL, las REDES SOCIALES y la cultura digital, la ALFABETIZACIÓN MEDIÁTICA e informacional, las NOTICIAS FALSAS (fake news), la DESINFORMACIÓN y su VERIFICACIÓN, la IDENTIDAD y la HUELLA DIGITAL y la CIUDADANÍA DIGITAL y el uso ético de las TIC. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes verifican la veracidad de varias noticias o contenidos virales aplicando técnicas de fact-checking y analizan su propia huella digital. Producen un contenido comunicacional responsable (un post, un video, una campaña) de alfabetización mediática contra la desinformación, que difunden en la comunidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y la comunicación digital? ¿Cómo lo aprendí? ¿Cómo verifico una noticia? ¿Qué huella digital dejo? ¿Cómo soy un ciudadano digital responsable? Valoramos el uso crítico, ético y responsable de los medios y las redes como parte de una ciudadanía digital activa. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume el uso crítico, ético y responsable de los medios y las redes como parte de una ciudadanía digital activa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el rol de los medios, la comunicación digital, las fake news, la desinformación y la ciudadanía digital.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Verifica noticias con técnicas de fact-checking y produce un contenido de alfabetización mediática responsable.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medios, redes y ciudadanía digital',
    'Estudio de los medios y la comunicación digital con la verificación de noticias y un contenido de alfabetización mediática.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Hablar en público: oratoria y debate"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=2 AND titulo='La oratoria, el debate y el discurso público';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Vemos un buen orador y analizamos por qué nos convence: su voz, su cuerpo, su estructura, su conexión con el público. Los estudiantes reconocen que hablar en público se aprende. Recuperan la exposición oral de años previos y la elevan a la oratoria y el debate formal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la comunicación ORAL FORMAL y el DISCURSO PÚBLICO, la ORATORIA (ESTRUCTURA del discurso, la VOZ, el CUERPO, la conexión con el AUDITORIO), la PREPARACIÓN y la exposición, el DEBATE (argumentación oral, RÉPLICA y CONTRARRÉPLICA), las técnicas de PERSUASIÓN ÉTICA y la ESCUCHA ACTIVA y el respeto en el intercambio de ideas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y pronuncian un discurso breve sobre un tema relevante, cuidando la estructura, la voz y el cuerpo. Luego participan en un debate formal sobre un tema de la realidad de Bolivia, argumentando, replicando y escuchando con respeto, y autoevalúan su desempeño oral. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oratoria y el debate? ¿Cómo lo aprendí? ¿Cómo conecto con el auditorio? ¿Cómo argumento y replico con respeto? ¿Cómo superé el miedo a hablar en público? Valoramos la palabra hablada como herramienta de participación ciudadana ejercida con preparación, ética y respeto al otro. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la palabra hablada como herramienta de participación ciudadana ejercida con ética y respeto al otro.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la oratoria, la estructura del discurso público, el debate y las técnicas de persuasión ética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Pronuncia un discurso cuidando voz y cuerpo y participa en un debate formal argumentando y escuchando con respeto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hablar en público: oratoria y debate',
    'Estudio de la oratoria y el debate con la exposición de un discurso y la participación en un debate formal sobre Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '6°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cr-secundaria-comunicacion-6grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cr — Secundaria · Comunicación y Lenguajes · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de la Comunicación de Secundaria: el texto académico y el ensayo,
--   la investigación documental y la citación, la creación literaria propia
--   y el proyecto comunicacional final.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',3,1,
 'Desarrollamos la competencia comunicativa y productiva mediante la producción del texto académico y el ensayo, la investigación documental, la creación literaria propia y un proyecto comunicacional, a través de la escritura y la creación, para comunicar el conocimiento y la sensibilidad con rigor y autonomía al culminar la secundaria.',
 1, ARRAY['Educación productiva territorial','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en producción académica, creativa y proyecto. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','6°',3,1,
 'Producimos textos académicos, ensayos e investigaciones documentales con normas de citación, una creación literaria propia y un proyecto comunicacional, valorando la palabra como herramienta de conocimiento y creación, para ejercer una comunicación autónoma, ética y rigurosa.',
 2, ARRAY['Educación productiva territorial','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en autonomía y rigor en la producción. Verbo: Producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',3,
 'El texto académico y el ensayo',
 'El texto académico y sus características (objetividad, rigor, estructura). Los tipos de texto académico: el informe, el artículo, la monografía y el ensayo. El ensayo: la tesis, el desarrollo argumentativo y la conclusión. La estructura y la coherencia del texto académico. El registro formal y la precisión léxica. La redacción clara y cohesionada. La planificación, la textualización y la revisión del texto académico. La producción de un ensayo académico riguroso sobre un tema relevante.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',3,
 'La investigación documental y la citación',
 'El proceso de investigación documental. La búsqueda, la selección y la evaluación de fuentes confiables. La lectura crítica y la toma de notas. La síntesis y la integración de fuentes. La paráfrasis y la cita textual. Las normas de citación y referencia (APA, nociones). La honestidad académica y la prevención del plagio. La elaboración de un marco teórico y una bibliografía. La integración de la investigación documental en la producción académica.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',3,
 'La creación literaria propia',
 'La creación literaria como expresión personal y estética. La elección del género (cuento, poema, microrrelato, ensayo literario, dramaturgia). Los recursos literarios y el estilo propio. El proceso creativo: la inspiración, la escritura, la revisión y la edición. La voz y la identidad del autor. La relación entre la creación y la tradición literaria boliviana y universal. La producción y la edición de una obra literaria propia y su difusión en una antología o recital.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',3,
 'El proyecto comunicacional final',
 'El proyecto comunicacional integrador. La identificación de una necesidad comunicativa de la comunidad. La planificación del proyecto (objetivos, público, mensaje, medios, formato). La integración de las competencias comunicativas (lectura, escritura, oralidad, lenguajes audiovisuales y digitales). La producción del producto comunicacional (revista, periódico escolar, programa, campaña, podcast, video). La difusión y la evaluación del proyecto. La comunicación al servicio de la comunidad como cierre de la formación.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Escribir con rigor: el ensayo académico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='El texto académico y el ensayo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos un texto de opinión informal con un ensayo académico y notamos las diferencias en rigor, estructura y registro. Los estudiantes reconocen las exigencias del texto académico, esenciales para la universidad. Recuperan el texto argumentativo y el ensayo de años previos y los formalizan. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el TEXTO ACADÉMICO y sus características (OBJETIVIDAD, RIGOR, ESTRUCTURA), sus TIPOS (INFORME, ARTÍCULO, MONOGRAFÍA, ENSAYO), el ENSAYO (TESIS, DESARROLLO argumentativo, CONCLUSIÓN), la COHERENCIA y la COHESIÓN, el REGISTRO FORMAL y la precisión léxica, y el proceso de PLANIFICACIÓN, TEXTUALIZACIÓN y REVISIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes planifican y redactan un ensayo académico sobre un tema relevante: formulan una tesis, la desarrollan con argumentos y concluyen, cuidando la estructura, la coherencia y el registro formal. Revisan el texto entre pares con una rúbrica y producen una versión final corregida. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto académico y el ensayo? ¿Cómo lo aprendí? ¿Qué distingue al texto académico? ¿Cómo formulo y defiendo una tesis? ¿Por qué importa la revisión? Valoramos la escritura académica rigurosa como una herramienta clave para comunicar el conocimiento y prepararnos para la educación superior. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la escritura académica rigurosa para comunicar el conocimiento y demuestra autoexigencia y honestidad intelectual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el texto académico, sus tipos, la estructura del ensayo y el proceso de planificación, textualización y revisión.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, redacta y revisa un ensayo académico riguroso con tesis, desarrollo argumentativo y conclusión.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir con rigor: el ensayo académico',
    'Estudio del texto académico y el ensayo con la planificación, redacción y revisión de un ensayo riguroso.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Investigar y citar con honestidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='La investigación documental y la citación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Reflexionamos sobre cómo distinguir una fuente confiable de una dudosa, y por qué copiar sin citar es plagio. Los estudiantes valoran la honestidad académica. Recuperan la búsqueda de información de años previos y la formalizan como investigación documental con citación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el proceso de INVESTIGACIÓN DOCUMENTAL, la BÚSQUEDA, SELECCIÓN y EVALUACIÓN de FUENTES confiables, la LECTURA CRÍTICA y la TOMA DE NOTAS, la SÍNTESIS e integración de fuentes, la PARÁFRASIS y la CITA TEXTUAL, las NORMAS de CITACIÓN (APA), la HONESTIDAD ACADÉMICA y la prevención del PLAGIO y la elaboración del MARCO TEÓRICO y la BIBLIOGRAFÍA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan un tema buscando y evaluando fuentes confiables, toman notas, parafrasean y citan correctamente, y elaboran un breve marco teórico con su bibliografía en normas APA. Integran esta investigación documental para enriquecer y fundamentar el ensayo académico iniciado, evitando el plagio. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la investigación documental y la citación? ¿Cómo lo aprendí? ¿Cómo evalúo una fuente confiable? ¿Cómo cito y evito el plagio? ¿Por qué importa la honestidad académica? Valoramos la investigación rigurosa y la honestidad académica como bases del conocimiento y del respeto a la autoría ajena. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la investigación rigurosa y la honestidad académica y respeta la autoría ajena evitando el plagio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la investigación documental, la evaluación de fuentes, la paráfrasis, la cita y las normas de citación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un tema evaluando fuentes, parafrasea y cita correctamente y elabora un marco teórico con bibliografía APA.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Investigar y citar con honestidad',
    'Estudio de la investigación documental y la citación con la elaboración de un marco teórico y bibliografía en normas APA.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Mi voz de autor: creación literaria"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='La creación literaria propia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Recordamos las obras que nos marcaron a lo largo de la secundaria y nos animamos a crear las nuestras. Los estudiantes eligen un género y exploran su voz como autores. Integran toda su formación literaria para crear una obra propia con estilo e identidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la CREACIÓN LITERARIA como expresión personal y estética, la elección del GÉNERO (CUENTO, POEMA, MICRORRELATO, ENSAYO LITERARIO, DRAMATURGIA), los RECURSOS literarios y el ESTILO propio, el PROCESO CREATIVO (inspiración, escritura, REVISIÓN, EDICIÓN), la VOZ y la IDENTIDAD del autor y la relación entre la creación y la TRADICIÓN literaria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes crean una obra literaria propia en el género elegido, trabajando los recursos, el estilo y la voz personal. Revisan y editan su obra con apoyo de pares y docente, y la reúnen en una antología del curso o la comparten en un recital literario, valorando la creación de cada compañero. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al crear mi obra literaria? ¿Cómo lo aprendí? ¿Cuál es mi voz como autor? ¿Qué recursos elegí y por qué? ¿Qué sentí al compartir mi creación? Valoramos la creación literaria como una forma profunda de expresión personal y de aporte a la cultura, y reconocemos nuestra voz creadora. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la creación literaria como expresión personal y aporte a la cultura y reconoce y cuida su voz creadora.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la creación literaria, los géneros, los recursos, el estilo y el proceso creativo de escritura y edición.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Crea, revisa y edita una obra literaria propia con estilo y voz personal y la comparte en una antología o recital.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi voz de autor: creación literaria',
    'Estudio de la creación literaria con la producción, edición y difusión de una obra literaria propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Comunicar para la comunidad: proyecto final"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='El proyecto comunicacional final';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Identificamos una necesidad comunicativa real de nuestra comunidad o escuela (informar, sensibilizar, dar voz a alguien) y decidimos crear un producto comunicacional para responderla. Los estudiantes integran todo lo aprendido en la secundaria en un proyecto final con sentido social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el PROYECTO COMUNICACIONAL integrador: la identificación de una NECESIDAD comunicativa, la PLANIFICACIÓN (OBJETIVOS, PÚBLICO, MENSAJE, MEDIOS, FORMATO), la INTEGRACIÓN de las competencias (lectura, escritura, ORALIDAD, lenguajes AUDIOVISUALES y DIGITALES), la PRODUCCIÓN del producto (REVISTA, PERIÓDICO escolar, programa, CAMPAÑA, PODCAST, VIDEO) y su DIFUSIÓN y EVALUACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En equipos, los estudiantes planifican, producen y difunden un proyecto comunicacional (revista, periódico escolar, podcast, campaña, video) que responde a una necesidad real de la comunidad, integrando todas sus competencias comunicativas. Evalúan el impacto del proyecto y presentan los resultados como cierre de su formación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí con el proyecto comunicacional? ¿Cómo lo aprendí? ¿Cómo integré todas mis competencias? ¿Qué impacto tuvo en la comunidad? ¿Cómo me preparó la comunicación para la vida? Valoramos la comunicación como una herramienta poderosa al servicio de la comunidad y celebramos el cierre de nuestra formación comunicativa. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación como herramienta al servicio de la comunidad y demuestra compromiso, trabajo en equipo y ética.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el proyecto comunicacional, su planificación y la integración de las competencias comunicativas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, produce y difunde un proyecto comunicacional que responde a una necesidad real de la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comunicar para la comunidad: proyecto final',
    'Proyecto comunicacional integrador que responde a una necesidad real de la comunidad como cierre de la formación.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '6°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cs-secundaria-biologiageografia-6grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cs — Secundaria · Biología-Geografía · 6° · Trimestre 1
-- MONO-ÁREA (área integrada). Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la GENÉTICA y la HERENCIA: el ADN y el código
--   genético, las leyes de Mendel, la genética humana y las enfermedades
--   hereditarias, y las mutaciones y la variabilidad. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','6°',1,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio del ADN y el código genético, las leyes de la herencia, la genética humana y las mutaciones, a través de la investigación, para comprender la base molecular de la herencia y valorar la diversidad genética y la salud.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en ADN, genética mendeliana y humana. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','6°',1,1,
 'Investigamos la base molecular de la herencia, las leyes de Mendel, la genética humana y la variabilidad genética, mediante el análisis de casos y problemas, para comprender cómo se transmite la vida y asumir el cuidado de la salud y el respeto a la diversidad.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en la transmisión de la vida y la diversidad. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','6°',1,
 'El ADN y el código genético',
 'La base molecular de la herencia. La estructura del ADN (la doble hélice, los nucleótidos, las bases nitrogenadas). La replicación del ADN. El gen y el cromosoma. El código genético y la síntesis de proteínas (transcripción y traducción). La expresión génica. La relación entre el ADN, los genes, las proteínas y los caracteres. El genoma y el Proyecto Genoma Humano. La importancia del ADN como molécula de la vida y la información genética.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',1,
 'Las leyes de Mendel y la herencia',
 'Gregor Mendel y los fundamentos de la genética. Los conceptos básicos: gen, alelo, genotipo, fenotipo, homocigoto, heterocigoto, dominante y recesivo. La primera y la segunda ley de Mendel. Los cruces monohíbridos y dihíbridos y el cuadro de Punnett. Las proporciones genéticas. La herencia y la probabilidad. La resolución de problemas de genética mendeliana. La aplicación de las leyes de la herencia en la agricultura, la ganadería y la comprensión de la vida.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','6°',1,
 'La genética humana y la salud',
 'La genética humana y la herencia de los caracteres. La herencia ligada al sexo y los cromosomas sexuales. Los grupos sanguíneos y la herencia (alelos múltiples). Las enfermedades genéticas y hereditarias (nociones). El árbol genealógico y el asesoramiento genético. La predisposición genética y la interacción con el ambiente. La ética de la genética. La importancia de la genética para la salud, la prevención y la comprensión de la diversidad humana.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',1,
 'Las mutaciones y la variabilidad genética',
 'La variabilidad genética y su origen. Las mutaciones: génicas, cromosómicas y genómicas. Las causas de las mutaciones (agentes mutágenos). Los efectos de las mutaciones (neutras, perjudiciales, beneficiosas). La recombinación genética y la reproducción sexual como fuente de variabilidad. La relación entre la variabilidad, la adaptación y la evolución. La importancia de la variabilidad genética para la supervivencia de las especies y la biodiversidad.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La molécula de la vida: el ADN"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='El ADN y el código genético';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Nos preguntamos cómo cabe en una célula la información que nos hace ser como somos. Extraemos ADN de una fruta con materiales caseros y lo observamos. Los estudiantes se maravillan ante la molécula de la herencia. Recuperan la célula y la reproducción de 4°-5° y descubren el ADN y el código genético. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ESTRUCTURA del ADN (DOBLE HÉLICE, NUCLEÓTIDOS, BASES nitrogenadas), la REPLICACIÓN, el GEN y el CROMOSOMA, el CÓDIGO GENÉTICO y la SÍNTESIS DE PROTEÍNAS (TRANSCRIPCIÓN y TRADUCCIÓN), la EXPRESIÓN GÉNICA, la relación ADN-genes-proteínas-caracteres y el GENOMA y el Proyecto Genoma Humano. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen un modelo del ADN y representan la síntesis de proteínas (de la transcripción a la traducción) a partir de una secuencia, usando una tabla del código genético. Realizan la extracción de ADN y elaboran un esquema que explica cómo el ADN determina los caracteres, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ADN y el código genético? ¿Cómo lo aprendí? ¿Cómo guarda el ADN la información de la vida? ¿Cómo se traduce un gen en una proteína? ¿Qué significó descifrar el genoma humano? Valoramos el ADN como la molécula que guarda la información de la vida con asombro ante la unidad de todos los seres vivos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro ante el ADN como molécula de la vida y valora la unidad de todos los seres vivos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la estructura y la replicación del ADN, el código genético y la síntesis de proteínas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye un modelo del ADN, representa la síntesis de proteínas y realiza la extracción de ADN.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La molécula de la vida: el ADN',
    'Estudio del ADN y el código genético con un modelo del ADN, la síntesis de proteínas y la extracción de ADN.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las leyes de la herencia: Mendel"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='Las leyes de Mendel y la herencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo unos rasgos pasan de padres a hijos (color de ojos, de flores, de semillas) y nos preguntamos por las reglas. Los estudiantes redescubren el trabajo de Mendel con guisantes. Aplican el ADN y los genes de C1 a las leyes de la herencia y los cruces. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos a MENDEL y los conceptos básicos (GEN, ALELO, GENOTIPO, FENOTIPO, HOMOCIGOTO, HETEROCIGOTO, DOMINANTE, RECESIVO), la PRIMERA y SEGUNDA LEY de Mendel, los cruces MONOHÍBRIDOS y DIHÍBRIDOS y el CUADRO DE PUNNETT, las PROPORCIONES genéticas, la herencia y la PROBABILIDAD y la aplicación en la AGRICULTURA y la GANADERÍA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes resuelven problemas de genética mendeliana (cruces monohíbridos y dihíbridos) con el cuadro de Punnett, calculando genotipos, fenotipos y proporciones. Aplican las leyes a un caso de mejoramiento agrícola o ganadero de Bolivia y presentan la resolución y su interpretación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de Mendel? ¿Cómo lo aprendí? ¿Cómo predigo la herencia con el cuadro de Punnett? ¿Cómo se relacionan la genética y la probabilidad? ¿Cómo se aplica en el campo? Valoramos las leyes de la herencia como un descubrimiento que explica la transmisión de la vida y mejora la producción agropecuaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra rigor y valora las leyes de la herencia para explicar la transmisión de la vida y mejorar la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los conceptos genéticos, las leyes de Mendel, los cruces y la relación entre la herencia y la probabilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Resuelve problemas de genética mendeliana con el cuadro de Punnett y los aplica a un caso agropecuario de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las leyes de la herencia: Mendel',
    'Estudio de las leyes de Mendel con la resolución de problemas con el cuadro de Punnett y un caso agropecuario de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La genética y nuestra salud"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='La genética humana y la salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos por qué el daltonismo o la hemofilia afectan más a varones, y cómo se heredan los grupos sanguíneos. Los estudiantes ven que la genética explica la salud y la diversidad humana. Aplican las leyes de Mendel a la genética humana, la herencia ligada al sexo y los árboles genealógicos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GENÉTICA HUMANA, la HERENCIA LIGADA AL SEXO y los cromosomas sexuales, los GRUPOS SANGUÍNEOS y los ALELOS MÚLTIPLES, las ENFERMEDADES genéticas y HEREDITARIAS, el ÁRBOL GENEALÓGICO y el ASESORAMIENTO genético, la PREDISPOSICIÓN genética y el AMBIENTE, y la ÉTICA de la genética, con su importancia para la salud y la prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes resuelven problemas de herencia ligada al sexo y de grupos sanguíneos, y analizan un árbol genealógico para rastrear un carácter. Investigan una enfermedad genética y el rol del asesoramiento genético, reflexionando sobre la ética, y presentan su trabajo con respeto a la diversidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la genética humana y la salud? ¿Cómo lo aprendí? ¿Cómo se heredan los caracteres ligados al sexo y los grupos sanguíneos? ¿Para qué sirve el asesoramiento genético? ¿Qué dilemas éticos plantea la genética? Valoramos la genética para cuidar la salud y respetamos la diversidad humana sin discriminación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la genética para cuidar la salud y respeta la diversidad humana sin discriminación, con sentido ético.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la genética humana, la herencia ligada al sexo, los grupos sanguíneos y las enfermedades hereditarias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Resuelve problemas de herencia ligada al sexo y grupos sanguíneos y analiza un árbol genealógico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La genética y nuestra salud',
    'Estudio de la genética humana con problemas de herencia ligada al sexo, grupos sanguíneos y el análisis de un árbol genealógico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mutaciones y variabilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='Las mutaciones y la variabilidad genética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Nos preguntamos por qué no hay dos individuos iguales y de dónde viene la variedad de la vida. Analizamos casos de mutaciones (resistencia bacteriana, variedades). Los estudiantes descubren las mutaciones y la variabilidad. Conectan la genética de C1-C3 con el origen de la diversidad y la evolución. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la VARIABILIDAD genética y su origen, las MUTACIONES (GÉNICAS, CROMOSÓMICAS, GENÓMICAS), las CAUSAS (agentes MUTÁGENOS), los EFECTOS (neutras, perjudiciales, BENEFICIOSAS), la RECOMBINACIÓN genética y la REPRODUCCIÓN SEXUAL como fuente de variabilidad y la relación entre VARIABILIDAD, ADAPTACIÓN y EVOLUCIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes clasifican tipos de mutaciones y analizan un caso real (la resistencia a antibióticos, una variedad agrícola, una enfermedad cromosómica) explicando su origen y efecto. Elaboran un esquema que relaciona la variabilidad genética con la adaptación y la biodiversidad, y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las mutaciones y la variabilidad? ¿Cómo lo aprendí? ¿Por qué somos todos distintos? ¿Cómo surgen las mutaciones y qué efectos tienen? ¿Por qué la variabilidad es clave para la vida? Valoramos la variabilidad genética como la base de la biodiversidad y de la capacidad de las especies para adaptarse y evolucionar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la variabilidad genética como base de la biodiversidad y de la adaptación de las especies a la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las mutaciones, sus causas y efectos, la recombinación y la relación entre variabilidad, adaptación y evolución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica mutaciones, analiza un caso real y relaciona la variabilidad genética con la adaptación y la biodiversidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mutaciones y variabilidad',
    'Estudio de las mutaciones y la variabilidad genética con el análisis de un caso real y su relación con la biodiversidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '6°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3ct-secundaria-biologiageografia-6grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ct — Secundaria · Biología-Geografía · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (genética) → la BIOTECNOLOGÍA, la EVOLUCIÓN y la
--   ECOLOGÍA: la biotecnología e ingeniería genética, la evolución, la
--   biodiversidad de Bolivia y la ecología global y el cambio climático.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','6°',2,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio de la biotecnología, la evolución, la biodiversidad de Bolivia y la ecología global y el cambio climático, a través de la investigación, para comprender la transformación y la diversidad de la vida y asumir el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en biotecnología, evolución y ecología global. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','6°',2,1,
 'Investigamos la biotecnología y la ingeniería genética, la evolución de las especies, la biodiversidad de Bolivia y el cambio climático, mediante el análisis de casos, para comprender la vida y comprometernos con la sostenibilidad y la protección de la naturaleza.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en la sostenibilidad y la protección de la vida. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','6°',2,
 'La biotecnología y la ingeniería genética',
 'La biotecnología tradicional (fermentación, cultivos) y moderna. La ingeniería genética y el ADN recombinante. Los organismos genéticamente modificados (OGM/transgénicos) y sus aplicaciones y debates. La clonación y las células madre (nociones). Las técnicas (PCR, secuenciación, edición génica CRISPR, nociones). Las aplicaciones en la medicina, la agricultura y la industria. La bioética y los límites de la biotecnología. La biotecnología y su potencial y sus riesgos para Bolivia.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',2,
 'La evolución y el origen de las especies',
 'Las teorías sobre el origen de la vida y la evolución. El fijismo, el lamarckismo y el darwinismo. La teoría de Darwin: la selección natural y la adaptación. La teoría sintética de la evolución (genética y selección natural). Las pruebas de la evolución (paleontológicas, anatómicas, embriológicas, moleculares). La especiación y los mecanismos evolutivos. La evolución humana. La valoración científica de la evolución como explicación de la diversidad y la unidad de la vida.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',2,
 'La biodiversidad y los ecosistemas de Bolivia',
 'La biodiversidad y sus niveles (genética, de especies, de ecosistemas). Bolivia como país megadiverso. Los pisos ecológicos y los ecosistemas de Bolivia (altiplano, valles, yungas, chaco, amazonía). Las especies endémicas y emblemáticas. Las áreas protegidas y los parques nacionales. Las amenazas a la biodiversidad (deforestación, caza, contaminación, incendios). La conservación y el uso sostenible. La biodiversidad como patrimonio natural y la responsabilidad de protegerla.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','6°',2,
 'La ecología global y el cambio climático',
 'La ecología y los grandes ciclos de la biosfera. Los ciclos biogeoquímicos (carbono, agua, nitrógeno). El cambio climático: causas, evidencias y consecuencias. El calentamiento global y el efecto invernadero. La crisis ambiental global (pérdida de biodiversidad, contaminación, agotamiento de recursos). Los acuerdos internacionales sobre el clima. La mitigación y la adaptación. El desarrollo sostenible y el Vivir Bien. La responsabilidad global y local frente a la crisis ambiental.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Reescribir la vida: la biotecnología"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La biotecnología y la ingeniería genética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hablamos de alimentos transgénicos, insulina producida por bacterias y la edición génica, y debatimos sus promesas y riesgos. Los estudiantes ven que ya podemos modificar la vida. Recuperan el ADN y la genética de T1 y descubren la biotecnología y la ingeniería genética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOTECNOLOGÍA tradicional y moderna, la INGENIERÍA GENÉTICA y el ADN RECOMBINANTE, los ORGANISMOS GENÉTICAMENTE MODIFICADOS (transgénicos) y sus debates, la CLONACIÓN y las CÉLULAS MADRE, las técnicas (PCR, secuenciación, CRISPR), las aplicaciones en MEDICINA, AGRICULTURA e INDUSTRIA y la BIOÉTICA y los límites, con su relevancia para Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan una aplicación de la biotecnología (insulina, vacunas, transgénicos, CRISPR) explicando su base genética, sus beneficios y sus riesgos. Realizan un debate argumentado sobre un dilema bioético (transgénicos, edición génica) y elaboran una posición fundamentada, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biotecnología? ¿Cómo lo aprendí? ¿Qué puede hacer la ingeniería genética? ¿Qué beneficios y riesgos tiene? ¿Qué límites éticos debe tener? Valoramos la biotecnología por su potencial para la salud y la producción, con responsabilidad bioética y precaución frente a sus riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biotecnología con responsabilidad bioética y precaución, ponderando sus beneficios y sus riesgos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biotecnología, la ingeniería genética, los transgénicos, las técnicas genéticas y la bioética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una aplicación biotecnológica y argumenta una posición fundamentada sobre un dilema bioético.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reescribir la vida: la biotecnología',
    'Estudio de la biotecnología y la ingeniería genética con una investigación aplicada y un debate bioético argumentado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El origen de las especies: la evolución"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La evolución y el origen de las especies';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo especies parecidas habitan lugares distintos y cómo los fósiles muestran formas que ya no existen. Los estudiantes se preguntan cómo surgió tanta diversidad de vida. Recuperan la variabilidad de T1 y descubren la evolución como su explicación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las teorías sobre el ORIGEN de la vida y la EVOLUCIÓN, el FIJISMO, el LAMARCKISMO y el DARWINISMO, la teoría de DARWIN (SELECCIÓN NATURAL y ADAPTACIÓN), la TEORÍA SINTÉTICA (genética y selección), las PRUEBAS de la evolución (paleontológicas, anatómicas, embriológicas, MOLECULARES), la ESPECIACIÓN y la EVOLUCIÓN HUMANA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan pruebas de la evolución (fósiles, órganos homólogos, semejanzas moleculares) y explican un caso de adaptación por selección natural. Elaboran un esquema de la evolución de un grupo (o de la evolución humana) integrando la genética y la selección natural, y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la evolución? ¿Cómo lo aprendí? ¿Cómo explica la selección natural la diversidad de la vida? ¿Qué pruebas la sustentan? ¿Cómo se relaciona con la genética? Valoramos la evolución como la gran teoría que explica científicamente la diversidad y la unidad de toda la vida en la Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la evolución como teoría científica que explica la diversidad y la unidad de la vida y demuestra pensamiento científico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las teorías de la evolución, la selección natural, la teoría sintética y las pruebas de la evolución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza pruebas de la evolución, explica un caso de adaptación y esquematiza la evolución de un grupo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El origen de las especies: la evolución',
    'Estudio de la evolución y la selección natural con el análisis de pruebas y un esquema de la evolución de un grupo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia megadiversa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La biodiversidad y los ecosistemas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Recorremos con imágenes los ecosistemas de Bolivia, del altiplano a la amazonía, y su enorme variedad de seres vivos. Los estudiantes se enorgullecen de vivir en un país megadiverso. Recuperan los ecosistemas y los pisos ecológicos de 4°-5° y los sistematizan como biodiversidad y patrimonio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIODIVERSIDAD y sus NIVELES (genética, de ESPECIES, de ECOSISTEMAS), Bolivia como país MEGADIVERSO, los PISOS ECOLÓGICOS y ECOSISTEMAS (altiplano, valles, YUNGAS, CHACO, AMAZONÍA), las especies ENDÉMICAS, las ÁREAS PROTEGIDAS, las AMENAZAS (deforestación, caza, INCENDIOS, contaminación) y la CONSERVACIÓN y el uso sostenible. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes investigan un ecosistema o área protegida de Bolivia (sus especies, su importancia, sus amenazas) y elaboran una ficha de biodiversidad. Diseñan una propuesta o campaña de conservación de la biodiversidad de su región frente a una amenaza concreta, que difunden en la comunidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biodiversidad de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia es megadiversa? ¿Qué amenaza a nuestra biodiversidad? ¿Cómo la protejo? Valoramos la biodiversidad de Bolivia como un patrimonio natural invaluable y asumimos la responsabilidad de protegerla para las futuras generaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad de Bolivia como patrimonio natural y asume la responsabilidad de protegerla.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biodiversidad, sus niveles, los ecosistemas de Bolivia, las amenazas y la conservación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga un ecosistema de Bolivia y diseña una propuesta o campaña de conservación de la biodiversidad de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia megadiversa',
    'Estudio de la biodiversidad y los ecosistemas de Bolivia con una ficha de biodiversidad y una campaña de conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El planeta en crisis: cambio climático"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La ecología global y el cambio climático';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos evidencias del cambio climático que ya vivimos en Bolivia: el retroceso de los glaciares, las sequías, los incendios. Los estudiantes comprenden la urgencia de la crisis ambiental. Recuperan los ecosistemas y la contaminación de años previos y los integran en la ecología global. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ECOLOGÍA y los grandes CICLOS de la biosfera, los CICLOS BIOGEOQUÍMICOS (CARBONO, agua, nitrógeno), el CAMBIO CLIMÁTICO (causas, evidencias, consecuencias), el CALENTAMIENTO GLOBAL y el EFECTO INVERNADERO, la CRISIS ambiental global, los ACUERDOS internacionales, la MITIGACIÓN y la ADAPTACIÓN y el DESARROLLO SOSTENIBLE y el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan datos del cambio climático y su impacto en Bolivia (glaciares, agua, agricultura) y elaboran un esquema de un ciclo biogeoquímico afectado por la acción humana. Diseñan un plan de mitigación y adaptación al cambio climático para su comunidad y lo presentan con compromiso ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ecología global y el cambio climático? ¿Cómo lo aprendí? ¿Cuáles son las causas y consecuencias del cambio climático? ¿Cómo afecta a Bolivia? ¿Qué puedo hacer? Valoramos el compromiso urgente con la mitigación y la adaptación al cambio climático y el cuidado de la Madre Tierra como responsabilidad de todos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el compromiso urgente con la mitigación y la adaptación al cambio climático y el cuidado de la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los ciclos biogeoquímicos, el cambio climático, el efecto invernadero y el desarrollo sostenible.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza el impacto del cambio climático en Bolivia y diseña un plan de mitigación y adaptación para su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta en crisis: cambio climático',
    'Estudio de la ecología global y el cambio climático con su impacto en Bolivia y un plan de mitigación y adaptación.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '6°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cu-secundaria-biologiageografia-6grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cu — Secundaria · Biología-Geografía · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre del área en Secundaria: la geografía física global, la geografía de
--   la población y las ciudades, la geopolítica y Bolivia en el mundo y los
--   desafíos globales y el desarrollo sostenible.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','6°',3,1,
 'Desarrollamos la comprensión del territorio y el mundo mediante el estudio de la geografía física global, la geografía de la población y las ciudades, la geopolítica y Bolivia en el mundo y los desafíos globales, a través del análisis, para comprender la dinámica planetaria y el lugar de Bolivia con conciencia geográfica y soberana.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en geografía global, geopolítica y desafíos. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','6°',3,1,
 'Investigamos los grandes sistemas físicos de la Tierra, la población y las ciudades del mundo, la geopolítica y la posición de Bolivia y los desafíos globales, mediante el análisis cartográfico y de casos, para comprender el mundo y asumir el compromiso con la soberanía y el desarrollo sostenible al culminar la secundaria.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en el análisis del mundo y la soberanía. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','6°',3,
 'La geografía física global',
 'La Tierra como sistema: litosfera, hidrosfera, atmósfera y biosfera. La dinámica de la litosfera (tectónica de placas, relieve, riesgos geológicos). La dinámica atmosférica y los climas del mundo. La hidrosfera: océanos, corrientes y agua dulce. La interacción de los sistemas terrestres. Los grandes paisajes y biomas del planeta. El análisis cartográfico y las herramientas geográficas (SIG, nociones). La comprensión integral de los sistemas físicos de la Tierra.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','6°',3,
 'La geografía de la población y las ciudades',
 'La población mundial: distribución, crecimiento y estructura. La transición demográfica. Las migraciones internacionales y sus causas y efectos. La urbanización y las grandes ciudades del mundo. Los problemas urbanos (desigualdad, marginalidad, sostenibilidad). La población y las ciudades de Bolivia en el contexto mundial. La relación entre la población, los recursos y el territorio. Los desafíos demográficos y urbanos del siglo XXI.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','6°',3,
 'La geopolítica y Bolivia en el mundo',
 'La geopolítica y la organización política del mundo. Los Estados, las fronteras y los conflictos territoriales. Los recursos estratégicos y la geopolítica (agua, energía, minerales, litio). Los bloques geopolíticos y las potencias. Bolivia en el contexto geopolítico sudamericano y mundial. La cuestión marítima y la integración. Los recursos estratégicos de Bolivia (gas, litio, agua, biodiversidad). La soberanía, los recursos y la posición geopolítica de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','6°',3,
 'Los desafíos globales y el desarrollo sostenible',
 'Los grandes desafíos globales del siglo XXI: la crisis ambiental y climática, la desigualdad, el agua, la energía, la seguridad alimentaria y las migraciones. Los Objetivos de Desarrollo Sostenible (ODS) y la Agenda 2030. La relación entre lo global y lo local. La geografía del desarrollo y las desigualdades mundiales. El rol de Bolivia y los pueblos frente a los desafíos globales. El Vivir Bien como propuesta. El proyecto de investigación geográfica sobre un desafío del territorio.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El planeta como sistema"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='La geografía física global';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Relacionamos un terremoto, un clima y una corriente marina con los grandes sistemas de la Tierra y vemos cómo interactúan. Los estudiantes integran lo aprendido sobre la geografía física. Recuperan el relieve, el clima y la hidrografía de años previos y los unifican como sistemas terrestres globales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la TIERRA como SISTEMA (LITOSFERA, HIDROSFERA, ATMÓSFERA, BIOSFERA), la dinámica de la LITOSFERA (TECTÓNICA DE PLACAS, relieve, RIESGOS geológicos), la dinámica ATMOSFÉRICA y los CLIMAS del mundo, la HIDROSFERA (océanos, CORRIENTES, agua dulce), la INTERACCIÓN de los sistemas, los BIOMAS del planeta y el análisis CARTOGRÁFICO y los SIG. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran e interpretan mapas temáticos (de placas, climas, biomas o corrientes) y analizan cómo interactúan los sistemas terrestres en una región. Explican un fenómeno geográfico (un riesgo sísmico, un clima, una corriente) integrando varios sistemas, y presentan su análisis cartográfico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física global? ¿Cómo lo aprendí? ¿Cómo interactúan los sistemas de la Tierra? ¿Cómo leo e interpreto un mapa temático? ¿Para qué sirven los SIG? Valoramos la Tierra como un sistema integrado y la geografía como ciencia para comprender la dinámica de nuestro planeta. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la Tierra como sistema integrado y la geografía como ciencia para comprender la dinámica del planeta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los sistemas terrestres, la tectónica, los climas, la hidrosfera, los biomas y el análisis cartográfico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora e interpreta mapas temáticos y explica un fenómeno geográfico integrando varios sistemas terrestres.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta como sistema',
    'Estudio de la geografía física global con la elaboración e interpretación de mapas temáticos de los sistemas terrestres.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Población, migraciones y ciudades"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='La geografía de la población y las ciudades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos por qué unas regiones del mundo están abarrotadas y otras vacías, por qué la gente migra y por qué las ciudades crecen sin parar. Los estudiantes relacionan población, migración y territorio. Recuperan la población de Bolivia de 5° y la sitúan en el contexto mundial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la POBLACIÓN MUNDIAL (DISTRIBUCIÓN, CRECIMIENTO, ESTRUCTURA), la TRANSICIÓN DEMOGRÁFICA, las MIGRACIONES internacionales (causas y efectos), la URBANIZACIÓN y las grandes CIUDADES, los PROBLEMAS URBANOS (desigualdad, marginalidad, sostenibilidad), la población de BOLIVIA en el contexto mundial y la relación entre POBLACIÓN, RECURSOS y TERRITORIO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan e interpretan pirámides de población y datos demográficos (del mundo y de Bolivia) y elaboran un mapa o gráfico de las migraciones o la urbanización. Investigan un problema demográfico o urbano (la migración, el crecimiento de una ciudad) y proponen ideas para abordarlo, presentando su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población y las ciudades? ¿Cómo lo aprendí? ¿Qué es la transición demográfica? ¿Por qué migra la gente? ¿Qué desafíos traen las ciudades? Valoramos la geografía de la población para comprender los grandes movimientos humanos y los desafíos demográficos y urbanos con sentido social. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la geografía de la población para comprender los movimientos humanos con sentido social y empatía hacia el migrante.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la población mundial, la transición demográfica, las migraciones, la urbanización y los problemas urbanos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta pirámides y datos demográficos, mapea migraciones o urbanización e investiga un problema demográfico o urbano.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Población, migraciones y ciudades',
    'Estudio de la geografía de la población con el análisis de pirámides y datos y la investigación de un problema demográfico o urbano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia en el tablero mundial: geopolítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='La geopolítica y Bolivia en el mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos por qué los países disputan recursos como el agua, el gas o el litio, y la posición estratégica de Bolivia, con sus recursos y su demanda marítima. Los estudiantes comprenden la geopolítica. Recuperan los recursos y las fronteras de Bolivia de años previos y los analizan geopolíticamente. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOPOLÍTICA y la organización política del mundo, los ESTADOS, las FRONTERAS y los CONFLICTOS territoriales, los RECURSOS ESTRATÉGICOS (AGUA, ENERGÍA, minerales, LITIO), los BLOQUES geopolíticos y las POTENCIAS, BOLIVIA en el contexto sudamericano y mundial, la CUESTIÓN MARÍTIMA y la integración y los RECURSOS ESTRATÉGICOS de Bolivia (gas, litio, agua, biodiversidad). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa geopolítico de Bolivia (recursos estratégicos, fronteras, posición regional) y analizan un tema geopolítico (el litio, el gas, el agua, la salida al mar) ponderando su importancia. Argumentan una posición sobre cómo Bolivia puede aprovechar sus recursos con soberanía, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geopolítica y Bolivia en el mundo? ¿Cómo lo aprendí? ¿Por qué los recursos son estratégicos? ¿Qué posición geopolítica tiene Bolivia? ¿Cómo defiendo nuestros recursos y soberanía? Valoramos la conciencia geopolítica y el compromiso con la soberanía y el aprovechamiento estratégico de los recursos de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume la conciencia geopolítica y el compromiso con la soberanía y el aprovechamiento estratégico de los recursos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la geopolítica, los recursos estratégicos, los bloques y la posición geopolítica de Bolivia en el mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa geopolítico de Bolivia y argumenta una posición sobre el aprovechamiento soberano de un recurso estratégico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el tablero mundial: geopolítica',
    'Estudio de la geopolítica y Bolivia en el mundo con un mapa geopolítico y el análisis de un recurso estratégico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Desafíos globales: proyecto geográfico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='Los desafíos globales y el desarrollo sostenible';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Identificamos los grandes desafíos del siglo XXI (el clima, el agua, la desigualdad, las migraciones) y cómo conectan lo global con lo local. Los estudiantes asumen su rol como ciudadanos del mundo. Integran toda la biología y la geografía de la secundaria en un proyecto sobre un desafío del territorio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los DESAFÍOS GLOBALES del siglo XXI (crisis CLIMÁTICA, DESIGUALDAD, AGUA, ENERGÍA, SEGURIDAD ALIMENTARIA, MIGRACIONES), los OBJETIVOS DE DESARROLLO SOSTENIBLE y la AGENDA 2030, la relación entre lo GLOBAL y lo LOCAL, la geografía del DESARROLLO y las DESIGUALDADES mundiales, el rol de Bolivia y los pueblos y el VIVIR BIEN como propuesta. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Como proyecto final integrador, los estudiantes investigan un desafío global presente en su territorio (agua, biodiversidad, clima, residuos, alimentación): lo analizan con datos y mapas, lo vinculan con los ODS y proponen acciones locales viables. Presentan su proyecto de investigación geográfica como cierre del área. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los desafíos globales? ¿Cómo lo aprendí? ¿Cómo conectan lo global y lo local? ¿Qué proponen los ODS y el Vivir Bien? ¿Qué puedo hacer desde mi territorio? Valoramos el compromiso con el desarrollo sostenible y el Vivir Bien y nuestro rol como ciudadanos responsables del planeta al culminar la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el compromiso con el desarrollo sostenible y el Vivir Bien y su rol como ciudadano responsable del planeta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los desafíos globales del siglo XXI, los ODS, la relación global-local y el desarrollo sostenible.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Desarrolla un proyecto de investigación geográfica sobre un desafío del territorio vinculado a los ODS con acciones locales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Desafíos globales: proyecto geográfico',
    'Proyecto de investigación geográfica sobre un desafío global del territorio vinculado a los ODS como cierre del área.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '6°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cv-secundaria-fisica-6grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cv — Secundaria · Física · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la TERMODINÁMICA: el calor y la temperatura, las
--   leyes de la termodinámica, los gases y la teoría cinética y las máquinas
--   térmicas y la entropía. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','6°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio del calor y la temperatura, las leyes de la termodinámica, la teoría cinética de los gases y las máquinas térmicas, a través de la experimentación y la resolución de problemas, para comprender la energía térmica y su aprovechamiento tecnológico y productivo.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en termodinámica y máquinas térmicas. Verbo: Desarrollamos.'),
('Secundaria','Física','6°',1,1,
 'Investigamos el calor, las leyes de la termodinámica, el comportamiento de los gases y el funcionamiento de las máquinas térmicas, mediante experimentos y problemas, para comprender la energía térmica y relacionarla con la tecnología, la industria y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','6°',1,
 'El calor, la temperatura y la dilatación',
 'La diferencia entre calor y temperatura. Las escalas termométricas (Celsius, Kelvin, Fahrenheit) y su conversión. El equilibrio térmico y la ley cero. El calor específico y la capacidad calorífica. La calorimetría y el intercambio de calor. Los cambios de estado y el calor latente. La dilatación de los sólidos, líquidos y gases. La transmisión del calor (conducción, convección, radiación). La resolución de problemas de calorimetría y dilatación del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',1,
 'Las leyes de la termodinámica',
 'El sistema termodinámico y las variables de estado. La energía interna. El trabajo y el calor en los procesos termodinámicos. La primera ley de la termodinámica (conservación de la energía). Los procesos termodinámicos (isotérmico, isobárico, isócoro, adiabático). La segunda ley de la termodinámica y la dirección de los procesos. La resolución de problemas de la primera ley. La importancia de la termodinámica en la energía y los procesos naturales e industriales.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',1,
 'Los gases y la teoría cinética',
 'El estado gaseoso y sus variables (presión, volumen, temperatura). Las leyes de los gases (Boyle, Charles, Gay-Lussac) y la ley general. La ecuación de estado del gas ideal. La teoría cinético-molecular de los gases. La relación entre la temperatura y la energía cinética de las moléculas. La presión como resultado de los choques moleculares. La resolución de problemas con la ecuación de los gases. La explicación microscópica de los fenómenos térmicos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',1,
 'Las máquinas térmicas y la entropía',
 'Las máquinas térmicas y su funcionamiento. El ciclo termodinámico y el ciclo de Carnot. El rendimiento de una máquina térmica. El motor de combustión, el refrigerador y la bomba de calor. La segunda ley y la imposibilidad del móvil perpetuo. La entropía y el desorden. La degradación de la energía. Las aplicaciones de las máquinas térmicas en la industria y el transporte. La eficiencia energética y el impacto ambiental de las máquinas térmicas.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Calor y temperatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='El calor, la temperatura y la dilatación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Mezclamos agua caliente y fría y medimos cómo llegan al equilibrio, y observamos cómo se dilata un metal al calentarlo. Los estudiantes distinguen calor de temperatura. Recuperan el calor y la temperatura de 2° y los retoman con rigor cuantitativo: calorimetría y dilatación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la diferencia entre CALOR y TEMPERATURA, las ESCALAS termométricas (CELSIUS, KELVIN, FAHRENHEIT) y su CONVERSIÓN, el EQUILIBRIO TÉRMICO y la LEY CERO, el CALOR ESPECÍFICO, la CALORIMETRÍA y el intercambio de calor, los CAMBIOS DE ESTADO y el CALOR LATENTE, la DILATACIÓN y la TRANSMISIÓN del calor (CONDUCCIÓN, CONVECCIÓN, RADIACIÓN). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de calorimetría (calor cedido y absorbido, equilibrio térmico, cambios de estado con calor latente) y de dilatación. Realizan una experiencia de calorimetría (determinar el equilibrio térmico o un calor específico) y comparan el resultado con el cálculo, presentando su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el calor y la temperatura? ¿Cómo lo aprendí? ¿En qué se diferencian calor y temperatura? ¿Cómo calculo el calor intercambiado? ¿Cómo se transmite el calor? Valoramos la física térmica para comprender y aprovechar la energía calorífica con rigor cuantitativo en la vida y la tecnología. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor cuantitativo y valora la física térmica para comprender y aprovechar la energía calorífica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el calor, la temperatura, las escalas, la calorimetría, el calor latente, la dilatación y la transmisión del calor.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de calorimetría y dilatación y realiza una experiencia de calorimetría comparándola con el cálculo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Calor y temperatura',
    'Estudio del calor, la temperatura y la dilatación con problemas de calorimetría y una experiencia de equilibrio térmico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las leyes de la termodinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='Las leyes de la termodinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos cómo un gas al calentarse empuja un pistón (realiza trabajo) y cómo el calor siempre fluye del cuerpo caliente al frío y nunca al revés solo. Los estudiantes intuyen las leyes de la termodinámica. Aplican la energía y el calor de C1 a los procesos termodinámicos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el SISTEMA TERMODINÁMICO y las VARIABLES DE ESTADO, la ENERGÍA INTERNA, el TRABAJO y el CALOR en los procesos, la PRIMERA LEY (CONSERVACIÓN de la energía), los PROCESOS (ISOTÉRMICO, ISOBÁRICO, ISÓCORO, ADIABÁTICO) y la SEGUNDA LEY y la DIRECCIÓN de los procesos, con su importancia en la energía y los procesos naturales e industriales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de la primera ley (relacionando calor, trabajo y energía interna en distintos procesos) e interpretan procesos termodinámicos en diagramas presión-volumen. Analizan un proceso real (un motor, una olla a presión) aplicando las leyes y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de la termodinámica? ¿Cómo lo aprendí? ¿Qué dice la primera ley sobre la energía? ¿Por qué los procesos tienen una dirección? ¿Cómo se aplican? Valoramos la termodinámica como una de las grandes teorías de la física que rige la energía en el universo y la tecnología. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora la termodinámica como gran teoría que rige la energía en el universo y la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las variables de estado, la energía interna, la primera y la segunda ley y los procesos termodinámicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de la primera ley, interpreta procesos en diagramas P-V y analiza un proceso termodinámico real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las leyes de la termodinámica',
    'Estudio de las leyes de la termodinámica con problemas de la primera ley y el análisis de un proceso termodinámico real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los gases y la teoría cinética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='Los gases y la teoría cinética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comprimimos un gas en una jeringa y observamos cómo cambian presión y volumen, y cómo al calentarlo se expande. Los estudiantes relacionan las variables de un gas. Recuperan los estados de la materia de 2°-4° y los explican con las leyes de los gases y la teoría cinética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el ESTADO GASEOSO y sus variables (PRESIÓN, VOLUMEN, TEMPERATURA), las LEYES DE LOS GASES (BOYLE, CHARLES, GAY-LUSSAC) y la LEY GENERAL, la ECUACIÓN del GAS IDEAL, la TEORÍA CINÉTICO-MOLECULAR, la relación entre la TEMPERATURA y la ENERGÍA CINÉTICA de las moléculas y la PRESIÓN como resultado de los CHOQUES moleculares. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con las leyes de los gases y la ecuación del gas ideal (relacionando presión, volumen, temperatura y cantidad). Verifican experimentalmente una ley de los gases (Boyle o Charles con materiales simples) y explican un fenómeno con la teoría cinética, presentando sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los gases y la teoría cinética? ¿Cómo lo aprendí? ¿Cómo se relacionan presión, volumen y temperatura? ¿Qué explica la teoría cinética? ¿Por qué la temperatura es energía cinética molecular? Valoramos la teoría cinética por explicar a nivel microscópico los fenómenos térmicos que observamos a nivel macroscópico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora la teoría cinética por explicar a nivel microscópico los fenómenos térmicos macroscópicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de los gases, la ecuación del gas ideal y la teoría cinético-molecular.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con las leyes de los gases, verifica una ley experimentalmente y explica un fenómeno con la teoría cinética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los gases y la teoría cinética',
    'Estudio de las leyes de los gases y la teoría cinética con problemas y la verificación experimental de una ley de los gases.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Máquinas térmicas y entropía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=1 AND titulo='Las máquinas térmicas y la entropía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos cómo un motor convierte calor en movimiento y por qué siempre desperdicia parte de la energía. Los estudiantes ven que ninguna máquina es perfecta. Recuperan la energía y la termodinámica de C2 y descubren las máquinas térmicas, su rendimiento y la entropía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las MÁQUINAS TÉRMICAS y su funcionamiento, el CICLO termodinámico y el CICLO DE CARNOT, el RENDIMIENTO, el MOTOR de combustión, el REFRIGERADOR y la bomba de calor, la SEGUNDA LEY y la imposibilidad del MÓVIL PERPETUO, la ENTROPÍA y el DESORDEN, la DEGRADACIÓN de la energía y la EFICIENCIA energética y el impacto AMBIENTAL de las máquinas térmicas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes calculan el rendimiento de máquinas térmicas (incluido el límite de Carnot) y analizan el funcionamiento de un motor o un refrigerador real, identificando dónde se degrada la energía. Elaboran una propuesta de eficiencia energética y reducción del impacto ambiental, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las máquinas térmicas y la entropía? ¿Cómo lo aprendí? ¿Por qué ninguna máquina tiene rendimiento total? ¿Qué es la entropía? ¿Cómo mejoro la eficiencia y reduzco el impacto ambiental? Valoramos la termodinámica para comprender los límites de la energía y promover su uso eficiente y responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la termodinámica para comprender los límites de la energía y promueve su uso eficiente y responsable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las máquinas térmicas, el ciclo de Carnot, el rendimiento, la segunda ley y la entropía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Calcula el rendimiento de máquinas térmicas, analiza un motor o refrigerador real y propone mejoras de eficiencia energética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas térmicas y entropía',
    'Estudio de las máquinas térmicas, el rendimiento y la entropía con el análisis de un motor y una propuesta de eficiencia energética.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '6°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cw-secundaria-fisica-6grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cw — Secundaria · Física · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (termodinámica) → las ONDAS, el SONIDO y la LUZ:
--   el movimiento ondulatorio, el sonido y la acústica, la óptica geométrica
--   y la óptica física y los instrumentos.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','6°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del movimiento ondulatorio, el sonido y la acústica, la óptica geométrica y la óptica física, a través de la experimentación y la resolución de problemas, para comprender las ondas y la luz y su aplicación en la tecnología y la comunicación.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en ondas, sonido y óptica. Verbo: Desarrollamos.'),
('Secundaria','Física','6°',2,1,
 'Investigamos las ondas, el sonido y la luz mediante experimentos y problemas de óptica y acústica, para comprender los fenómenos ondulatorios y luminosos y relacionarlos con los instrumentos, la salud auditiva y visual y las comunicaciones.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','6°',2,
 'El movimiento ondulatorio',
 'El movimiento armónico simple (el péndulo y el resorte). Las ondas y su naturaleza. Los tipos de ondas (mecánicas y electromagnéticas; longitudinales y transversales). Los elementos de una onda (amplitud, longitud de onda, frecuencia, período, velocidad). La ecuación de la onda (v = λ·f). Los fenómenos ondulatorios: reflexión, refracción, difracción e interferencia. Las ondas estacionarias. La resolución de problemas de ondas y la comprensión de los fenómenos ondulatorios.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',2,
 'El sonido y la acústica',
 'El sonido como onda mecánica longitudinal. La producción y la propagación del sonido. Las cualidades del sonido (intensidad, tono y timbre). La velocidad del sonido en distintos medios. Los fenómenos acústicos (eco, reverberación, resonancia). El efecto Doppler. El nivel de intensidad sonora (decibeles) y la contaminación acústica. La salud auditiva. Las aplicaciones del sonido (música, ecografía, sonar). La resolución de problemas de acústica del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',2,
 'La luz y la óptica geométrica',
 'La naturaleza de la luz y su velocidad. La óptica geométrica: la propagación rectilínea de la luz. La reflexión de la luz y los espejos (planos y esféricos). La refracción de la luz y la ley de Snell. Las lentes (convergentes y divergentes) y la formación de imágenes. Los instrumentos ópticos (lupa, microscopio, telescopio). El ojo humano y los defectos de la visión y su corrección. La resolución de problemas de espejos y lentes.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',2,
 'La óptica física y la luz como onda',
 'La luz como onda electromagnética. El espectro electromagnético y la luz visible. Los fenómenos de la óptica física: la dispersión de la luz (el arcoíris). La interferencia y la difracción de la luz. La polarización. El color y la visión del color. Las aplicaciones (láser, fibra óptica, fotografía, pantallas). Las ondas electromagnéticas y las comunicaciones. La valoración de la óptica en la ciencia, la tecnología y la comunicación moderna.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El movimiento de las ondas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='El movimiento ondulatorio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Generamos ondas en una cuerda y en el agua y observamos cómo se propagan, se reflejan y se cruzan. Los estudiantes identifican los elementos de una onda. Recuperan el sonido y las ondas de 3° y los retoman con rigor: el movimiento armónico simple y los fenómenos ondulatorios. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO ARMÓNICO SIMPLE (péndulo, resorte), las ONDAS y su naturaleza, los TIPOS (MECÁNICAS y ELECTROMAGNÉTICAS; LONGITUDINALES y TRANSVERSALES), los ELEMENTOS (AMPLITUD, LONGITUD DE ONDA, FRECUENCIA, PERÍODO, velocidad), la ECUACIÓN (v = λ·f), los FENÓMENOS (REFLEXIÓN, REFRACCIÓN, DIFRACCIÓN, INTERFERENCIA) y las ONDAS ESTACIONARIAS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de ondas (relacionando velocidad, longitud de onda, frecuencia y período) e identifican los fenómenos ondulatorios en situaciones reales. Realizan una experiencia con ondas (en una cuerda o el agua) observando reflexión, interferencia u ondas estacionarias, y presentan su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento ondulatorio? ¿Cómo lo aprendí? ¿Qué elementos describen una onda? ¿Cómo se relacionan? ¿Qué fenómenos ondulatorios reconozco? Valoramos el modelo ondulatorio por describir fenómenos tan diversos como el sonido, la luz y las comunicaciones con un mismo lenguaje. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora el modelo ondulatorio por describir el sonido, la luz y las comunicaciones con un mismo lenguaje.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento armónico simple, los tipos y elementos de las ondas y los fenómenos ondulatorios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de ondas, identifica fenómenos ondulatorios y realiza una experiencia con ondas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El movimiento de las ondas',
    'Estudio del movimiento ondulatorio con problemas de ondas y una experiencia de reflexión, interferencia u ondas estacionarias.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El sonido y la acústica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='El sonido y la acústica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Experimentamos con sonidos graves y agudos, fuertes y suaves, y con el eco y la resonancia de instrumentos. Los estudiantes relacionan las cualidades del sonido con las ondas. Aplican el modelo ondulatorio de C1 al sonido y la acústica, incluido el efecto Doppler. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el SONIDO como onda MECÁNICA LONGITUDINAL, su PRODUCCIÓN y PROPAGACIÓN, las CUALIDADES (INTENSIDAD, TONO, TIMBRE), la VELOCIDAD del sonido en distintos medios, los FENÓMENOS ACÚSTICOS (ECO, REVERBERACIÓN, RESONANCIA), el EFECTO DOPPLER, el nivel de intensidad sonora (DECIBELES) y la CONTAMINACIÓN ACÚSTICA, la SALUD AUDITIVA y las aplicaciones (música, ECOGRAFÍA, SONAR). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de acústica (velocidad del sonido, eco, frecuencia, decibeles) y relacionan las cualidades del sonido con sus magnitudes. Realizan una medición del nivel de ruido de su entorno o un análisis de la salud auditiva, y proponen medidas contra la contaminación acústica, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sonido y la acústica? ¿Cómo lo aprendí? ¿Qué determina el tono, la intensidad y el timbre? ¿Qué es el efecto Doppler? ¿Cómo cuido mi salud auditiva? Valoramos la física del sonido para comprender la música, la comunicación y para cuidar la salud auditiva frente a la contaminación acústica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física del sonido para comprender la música y la comunicación y cuida la salud auditiva ante el ruido.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el sonido, sus cualidades, los fenómenos acústicos, el efecto Doppler y la contaminación acústica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de acústica y mide o analiza el ruido del entorno proponiendo medidas contra la contaminación acústica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El sonido y la acústica',
    'Estudio del sonido y la acústica con problemas y una medición del ruido del entorno y medidas contra la contaminación acústica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La luz: espejos y lentes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='La luz y la óptica geométrica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos cómo un espejo y una lente forman imágenes, cómo una cuchara en el agua parece quebrada y cómo una lupa aumenta. Los estudiantes exploran la reflexión y la refracción. Recuperan la luz de 3° y la retoman con rigor: la óptica geométrica, los espejos y las lentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la naturaleza de la LUZ y su velocidad, la ÓPTICA GEOMÉTRICA y la PROPAGACIÓN RECTILÍNEA, la REFLEXIÓN y los ESPEJOS (planos y ESFÉRICOS), la REFRACCIÓN y la LEY DE SNELL, las LENTES (CONVERGENTES y DIVERGENTES) y la FORMACIÓN DE IMÁGENES, los INSTRUMENTOS ÓPTICOS (lupa, MICROSCOPIO, TELESCOPIO) y el OJO HUMANO y los DEFECTOS de la visión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen diagramas de rayos y resuelven problemas de espejos y lentes (posición, tamaño y naturaleza de la imagen) y aplican la ley de Snell. Analizan un instrumento óptico o un defecto visual y su corrección, y construyen un instrumento óptico sencillo (cámara oscura, periscopio), presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la luz y la óptica geométrica? ¿Cómo lo aprendí? ¿Cómo forman imágenes los espejos y las lentes? ¿Qué dice la ley de Snell? ¿Cómo se corrigen los defectos visuales? Valoramos la óptica para comprender la visión, diseñar instrumentos y cuidar la salud visual. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora la óptica para comprender la visión, diseñar instrumentos y cuidar la salud visual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la reflexión, los espejos, la refracción, la ley de Snell, las lentes y la formación de imágenes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye diagramas de rayos, resuelve problemas de espejos y lentes y construye un instrumento óptico sencillo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz: espejos y lentes',
    'Estudio de la óptica geométrica con diagramas de rayos, problemas de espejos y lentes y la construcción de un instrumento óptico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La luz como onda: óptica física"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='La óptica física y la luz como onda';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Descomponemos la luz blanca con un prisma y vemos los colores del arcoíris, y observamos los reflejos irisados de un CD. Los estudiantes descubren que la luz se comporta como onda. Conectan la óptica geométrica de C3 con la naturaleza ondulatoria y electromagnética de la luz. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la LUZ como ONDA ELECTROMAGNÉTICA, el ESPECTRO ELECTROMAGNÉTICO y la luz VISIBLE, los fenómenos de la ÓPTICA FÍSICA (DISPERSIÓN — el ARCOÍRIS, INTERFERENCIA, DIFRACCIÓN, POLARIZACIÓN), el COLOR y la VISIÓN del color, las aplicaciones (LÁSER, FIBRA ÓPTICA, fotografía, pantallas) y las ondas electromagnéticas y las COMUNICACIONES. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan experiencias de óptica física (dispersión con un prisma, difracción con un CD, mezcla de colores) y las explican con la naturaleza ondulatoria de la luz. Investigan una aplicación tecnológica (el láser, la fibra óptica, las pantallas) y elaboran un esquema del espectro electromagnético, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la óptica física y la luz como onda? ¿Cómo lo aprendí? ¿Por qué la luz es una onda electromagnética? ¿Cómo se forma el arcoíris? ¿Cómo funciona la fibra óptica? Valoramos la óptica física por revelar la naturaleza de la luz y sustentar tecnologías clave de la comunicación moderna. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la óptica física por revelar la naturaleza de la luz y sustentar tecnologías clave de la comunicación moderna.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la luz como onda electromagnética, el espectro, la dispersión, la interferencia, la difracción y la polarización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Realiza experiencias de óptica física, las explica con el modelo ondulatorio e investiga una aplicación tecnológica de la luz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz como onda: óptica física',
    'Estudio de la óptica física con experiencias de dispersión y difracción y la investigación de una aplicación tecnológica de la luz.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '6°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cx-secundaria-fisica-6grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cx — Secundaria · Física · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de la Física de Secundaria: la FÍSICA MODERNA — la relatividad, la
--   física cuántica, la física atómica y nuclear y las aplicaciones y el universo.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','6°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la teoría de la relatividad, la física cuántica, la física atómica y nuclear y el universo, a través del análisis y la investigación, para comprender las fronteras de la física moderna y su impacto en la ciencia, la tecnología y la cosmovisión.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en relatividad, cuántica y física nuclear. Verbo: Desarrollamos.'),
('Secundaria','Física','6°',3,1,
 'Investigamos las ideas de la relatividad, la física cuántica, la estructura atómica y nuclear y el origen del universo, mediante el análisis de fenómenos y aplicaciones, para comprender la física moderna y valorar su papel en la ciencia y la tecnología al culminar la secundaria.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en la comprensión del universo y las aplicaciones. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','6°',3,
 'La teoría de la relatividad',
 'La crisis de la física clásica a inicios del siglo XX. La relatividad especial de Einstein: los postulados, la constancia de la velocidad de la luz. La relatividad del tiempo (dilatación) y del espacio (contracción). La equivalencia masa-energía (E = m·c²). La relatividad general y la gravedad como curvatura del espacio-tiempo (noción). Las evidencias y las aplicaciones (GPS). El cambio de paradigma que introdujo Einstein en la comprensión del espacio, el tiempo y la energía.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',3,
 'La física cuántica',
 'El nacimiento de la física cuántica. La radiación del cuerpo negro y la cuantización de Planck. El efecto fotoeléctrico (Einstein) y el fotón. La dualidad onda-partícula. El modelo atómico de Bohr y los niveles de energía. El principio de incertidumbre de Heisenberg (noción). La mecánica cuántica y la probabilidad. Las aplicaciones de la física cuántica (láser, semiconductores, electrónica). El carácter revolucionario y contraintuitivo del mundo cuántico.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',3,
 'La física atómica y nuclear',
 'La estructura del átomo y del núcleo. Las partículas subatómicas y el modelo estándar (noción). La radiactividad natural (alfa, beta, gamma) y su descubrimiento. La desintegración radiactiva y el período de semidesintegración. La fisión y la fusión nuclear. La energía nuclear: centrales, usos y riesgos. Las aplicaciones de la radiactividad (medicina, datación, industria). Los efectos biológicos de la radiación y la protección radiológica. El uso responsable de la energía nuclear.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',3,
 'La física, el universo y la tecnología',
 'La cosmología moderna. El origen del universo: la teoría del Big Bang y sus evidencias. La estructura y la evolución del universo (galaxias, estrellas, agujeros negros). El ciclo de vida de las estrellas y el origen de los elementos. La frontera de la física actual (materia oscura, energía oscura, nociones). La relación entre la física moderna y la tecnología (electrónica, energía, comunicaciones, medicina). El diálogo entre la ciencia y las cosmovisiones. El proyecto de investigación sobre un tema de física moderna.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Espacio, tiempo y energía: la relatividad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La teoría de la relatividad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Nos planteamos preguntas que rompen el sentido común: ¿el tiempo pasa igual para todos?, ¿la masa puede convertirse en energía? Los estudiantes se asombran ante las ideas de Einstein. Recuperan el movimiento relativo y la energía de 5° y dan el salto a la física moderna con la relatividad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CRISIS de la física clásica, la RELATIVIDAD ESPECIAL de EINSTEIN (POSTULADOS, constancia de la VELOCIDAD DE LA LUZ), la relatividad del TIEMPO (DILATACIÓN) y del ESPACIO (CONTRACCIÓN), la equivalencia MASA-ENERGÍA (E = m·c²), la RELATIVIDAD GENERAL y la gravedad como CURVATURA del ESPACIO-TIEMPO y las evidencias y aplicaciones (GPS). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas sencillos de equivalencia masa-energía (E = m·c²) y analizan un caso donde la relatividad es necesaria (el GPS, el Sol). Elaboran una explicación divulgativa de una idea de la relatividad (la dilatación del tiempo, E = m·c²) con un ejemplo, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la relatividad? ¿Cómo lo aprendí? ¿Por qué el tiempo y el espacio son relativos? ¿Qué significa E = m·c²? ¿Cómo cambió Einstein nuestra visión del universo? Valoramos la teoría de la relatividad como una revolución del pensamiento que transformó nuestra comprensión del espacio, el tiempo y la energía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro y mente abierta y valora la relatividad como revolución que transformó la comprensión del universo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende los postulados de la relatividad, la dilatación del tiempo, la equivalencia masa-energía y la relatividad general.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de E = m·c², analiza un caso donde la relatividad es necesaria y explica una idea relativista de forma divulgativa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Espacio, tiempo y energía: la relatividad',
    'Estudio de la teoría de la relatividad con problemas de E = m·c² y una explicación divulgativa de una idea relativista.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mundo cuántico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La física cuántica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos cómo una celda solar genera electricidad con la luz y cómo los átomos emiten colores característicos. Los estudiantes ven que el mundo microscópico no sigue las reglas clásicas. Recuperan el átomo de 4° y la luz de T2 y entran en la física cuántica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el nacimiento de la FÍSICA CUÁNTICA, la radiación del CUERPO NEGRO y la CUANTIZACIÓN de PLANCK, el EFECTO FOTOELÉCTRICO (Einstein) y el FOTÓN, la DUALIDAD ONDA-PARTÍCULA, el modelo de BOHR y los NIVELES DE ENERGÍA, el principio de INCERTIDUMBRE de HEISENBERG, la mecánica cuántica y la PROBABILIDAD y las aplicaciones (LÁSER, SEMICONDUCTORES, electrónica). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes explican el efecto fotoeléctrico y los espectros atómicos con la cuantización de la energía, y resuelven problemas sencillos (energía del fotón E = h·f). Investigan una aplicación de la física cuántica (el láser, los semiconductores, los paneles solares) y explican su base cuántica, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física cuántica? ¿Cómo lo aprendí? ¿Qué significa que la energía esté cuantizada? ¿Qué es la dualidad onda-partícula? ¿Por qué el mundo cuántico es probabilístico? Valoramos la física cuántica por revelar un mundo microscópico contraintuitivo y por sustentar gran parte de la tecnología actual. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra mente abierta y valora la física cuántica por revelar el mundo microscópico y sustentar la tecnología actual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cuantización, el efecto fotoeléctrico, la dualidad onda-partícula, el modelo de Bohr y la incertidumbre.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Explica el efecto fotoeléctrico y los espectros con la cuantización e investiga una aplicación de la física cuántica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo cuántico',
    'Estudio de la física cuántica con la explicación del efecto fotoeléctrico y la investigación de una aplicación cuántica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Átomos y núcleos: la física nuclear"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La física atómica y nuclear';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hablamos de cómo el Sol produce su energía, cómo funciona una central nuclear y cómo la radiactividad sirve en medicina y para datar fósiles. Los estudiantes ven el poder del núcleo. Recuperan el átomo de 4° y descubren la física nuclear, la radiactividad, la fisión y la fusión. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la ESTRUCTURA del ÁTOMO y del NÚCLEO, las PARTÍCULAS subatómicas y el MODELO ESTÁNDAR, la RADIACTIVIDAD (ALFA, BETA, GAMMA), la DESINTEGRACIÓN y el PERÍODO DE SEMIDESINTEGRACIÓN, la FISIÓN y la FUSIÓN nuclear, la ENERGÍA NUCLEAR (centrales, usos, riesgos), las APLICACIONES (medicina, DATACIÓN) y los EFECTOS BIOLÓGICOS y la PROTECCIÓN RADIOLÓGICA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de desintegración radiactiva (período de semidesintegración) y comparan la fisión y la fusión. Investigan una aplicación de la física nuclear (medicina nuclear, datación por carbono-14, energía nuclear) ponderando beneficios y riesgos, y presentan un análisis sobre su uso responsable. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física atómica y nuclear? ¿Cómo lo aprendí? ¿Qué es la radiactividad? ¿En qué se diferencian la fisión y la fusión? ¿Qué usos y riesgos tiene la energía nuclear? Valoramos la física nuclear por su enorme potencial para la energía y la medicina, con responsabilidad ética ante sus riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física nuclear por su potencial para la energía y la medicina con responsabilidad ética ante sus riesgos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la estructura nuclear, la radiactividad, la desintegración, la fisión y la fusión y la energía nuclear.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de desintegración radiactiva e investiga una aplicación nuclear ponderando beneficios y riesgos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Átomos y núcleos: la física nuclear',
    'Estudio de la física atómica y nuclear con problemas de desintegración y la investigación de una aplicación nuclear responsable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física y el universo: proyecto final"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=3 AND titulo='La física, el universo y la tecnología';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Miramos el cielo nocturno y nos preguntamos cómo nació el universo, de qué están hechas las estrellas y nosotros. Los estudiantes conectan la física con las grandes preguntas. Integran la relatividad, la cuántica y la física nuclear para comprender el cosmos en un proyecto final. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la COSMOLOGÍA moderna, el ORIGEN del universo (BIG BANG y evidencias), la ESTRUCTURA y EVOLUCIÓN del universo (GALAXIAS, ESTRELLAS, AGUJEROS NEGROS), el CICLO DE VIDA de las estrellas y el ORIGEN DE LOS ELEMENTOS, las FRONTERAS de la física (MATERIA OSCURA, ENERGÍA OSCURA), la relación física-TECNOLOGÍA y el DIÁLOGO entre la ciencia y las COSMOVISIONES. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Como proyecto final integrador, los estudiantes investigan un tema de física moderna (el Big Bang, las estrellas, los agujeros negros, una tecnología derivada) y elaboran una producción divulgativa (exposición, video, póster) que conecta la física con el universo y la tecnología. La presentan dialogando con las cosmovisiones, como cierre del área. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física y el universo? ¿Cómo lo aprendí? ¿Cómo explica la física el origen del universo y los elementos? ¿Qué fronteras le quedan a la física? ¿Cómo dialogan la ciencia y las cosmovisiones? Valoramos la física como una de las grandes aventuras del pensamiento humano para comprender el universo al culminar la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física como gran aventura del pensamiento humano para comprender el universo y dialoga con las cosmovisiones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cosmología, el Big Bang, la evolución del universo, el origen de los elementos y las fronteras de la física.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Desarrolla un proyecto de investigación divulgativo sobre un tema de física moderna que conecta la física, el universo y la tecnología.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física y el universo: proyecto final',
    'Proyecto de investigación divulgativo sobre un tema de física moderna que conecta la física, el universo y la tecnología.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '6°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cy-secundaria-quimica-6grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cy — Secundaria · Química · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la QUÍMICA FÍSICA: la termoquímica, la cinética
--   química, el equilibrio químico y el equilibrio iónico. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','6°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la termoquímica, la cinética química, el equilibrio químico y el equilibrio iónico, a través de la experimentación y la resolución de problemas, para comprender la energía, la velocidad y el equilibrio de las reacciones y su aplicación productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en termoquímica, cinética y equilibrio. Verbo: Desarrollamos.'),
('Secundaria','Química','6°',1,1,
 'Investigamos la energía de las reacciones, la velocidad y los factores que la afectan y el equilibrio químico e iónico, mediante experimentos y cálculos, para comprender el comportamiento de las reacciones y aplicarlo a los procesos industriales y ambientales.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a procesos. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','6°',1,
 'La termoquímica',
 'La energía en las reacciones químicas. Las reacciones exotérmicas y endotérmicas. La entalpía y la variación de entalpía de reacción. Los diagramas de energía. La ley de Hess y el cálculo de entalpías. La entalpía de formación, de combustión y de enlace. La energía de los combustibles y los alimentos. La espontaneidad de las reacciones (entropía y energía libre, nociones). La resolución de problemas de termoquímica y su aplicación a la energía y la producción.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','6°',1,
 'La cinética química',
 'La velocidad de reacción y su medición. La teoría de las colisiones y la energía de activación. Los factores que afectan la velocidad de reacción (concentración, temperatura, superficie de contacto, catalizadores). Los catalizadores y la catálisis. Los mecanismos de reacción (noción). La ley de velocidad (noción). La cinética en los procesos biológicos e industriales. La resolución de problemas y la experimentación sobre la velocidad de las reacciones del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','6°',1,
 'El equilibrio químico',
 'Las reacciones reversibles y el estado de equilibrio. La constante de equilibrio (Kc, Kp) y su significado. El cociente de reacción. El principio de Le Chatelier y el desplazamiento del equilibrio (efecto de la concentración, la presión y la temperatura). El equilibrio en los procesos industriales (la síntesis del amoníaco, nociones). El equilibrio en los sistemas naturales. La resolución de problemas de equilibrio químico y la predicción del comportamiento de las reacciones.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',1,
 'El equilibrio iónico: ácidos, bases y solubilidad',
 'El equilibrio iónico en disolución. Las teorías ácido-base (Arrhenius, Brønsted-Lowry). La autoionización del agua y el producto iónico. El pH y el pOH y su cálculo. Los ácidos y bases fuertes y débiles y sus constantes (Ka, Kb). La hidrólisis de sales. Las disoluciones reguladoras (buffer) y su importancia biológica. El equilibrio de solubilidad y el producto de solubilidad. La resolución de problemas de pH y equilibrio iónico.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La energía de las reacciones: termoquímica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='La termoquímica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comprobamos que unas reacciones liberan calor (una combustión, una disolución) y otras lo absorben (una mezcla que se enfría). Los estudiantes miden los cambios de temperatura. Recuperan las reacciones químicas y la energía de 4°-5° y las retoman con rigor: la termoquímica y la entalpía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ENERGÍA en las reacciones, las reacciones EXOTÉRMICAS y ENDOTÉRMICAS, la ENTALPÍA y su VARIACIÓN, los DIAGRAMAS DE ENERGÍA, la LEY DE HESS y el cálculo de entalpías, la entalpía de FORMACIÓN, COMBUSTIÓN y ENLACE, la energía de los COMBUSTIBLES y la ESPONTANEIDAD (ENTROPÍA y ENERGÍA LIBRE), con su aplicación a la energía y la producción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan la variación de entalpía de reacciones aplicando la ley de Hess y las entalpías de formación, y construyen diagramas de energía. Realizan una experiencia de medición del calor de una reacción (calorimetría sencilla) y comparan combustibles por su energía, presentando sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la termoquímica? ¿Cómo lo aprendí? ¿Qué es la entalpía? ¿Cómo aplico la ley de Hess? ¿Qué hace espontánea a una reacción? Valoramos la termoquímica para comprender y aprovechar la energía de las reacciones químicas en los combustibles, los alimentos y la industria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora la termoquímica para comprender y aprovechar la energía de las reacciones químicas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la entalpía, los diagramas de energía, la ley de Hess y la espontaneidad de las reacciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula entalpías de reacción con la ley de Hess, construye diagramas de energía y mide el calor de una reacción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía de las reacciones: termoquímica',
    'Estudio de la termoquímica con el cálculo de entalpías por la ley de Hess y una experiencia de medición del calor de reacción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La velocidad de las reacciones: cinética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='La cinética química';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos cómo una pastilla efervescente se disuelve más rápido en agua caliente o triturada, y cómo un catalizador acelera una reacción. Los estudiantes identifican los factores de la velocidad. Recuperan la cinética y los catalizadores de 4° y los retoman con rigor: la teoría de las colisiones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la VELOCIDAD de reacción y su medición, la TEORÍA DE LAS COLISIONES y la ENERGÍA DE ACTIVACIÓN, los FACTORES que afectan la velocidad (CONCENTRACIÓN, TEMPERATURA, SUPERFICIE de contacto, CATALIZADORES), la CATÁLISIS, los MECANISMOS de reacción y la LEY DE VELOCIDAD, con la cinética en los procesos biológicos e industriales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes diseñan y ejecutan un experimento que mide cómo un factor (temperatura, concentración, superficie, catalizador) afecta la velocidad de una reacción, registran datos y los grafican. Explican los resultados con la teoría de las colisiones y la energía de activación, presentando su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cinética química? ¿Cómo lo aprendí? ¿Qué factores controlan la velocidad de una reacción? ¿Qué es la energía de activación? ¿Cómo actúa un catalizador? Valoramos la cinética química para controlar las reacciones en la industria, la biología y la vida cotidiana con base experimental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor experimental y valora la cinética química para controlar las reacciones en la industria y la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la velocidad de reacción, la teoría de las colisiones, la energía de activación y los factores y la catálisis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Diseña y ejecuta un experimento sobre un factor de la velocidad de reacción y explica los resultados con la teoría de colisiones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La velocidad de las reacciones: cinética',
    'Estudio de la cinética química con un experimento sobre un factor de la velocidad de reacción explicado por la teoría de colisiones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El equilibrio químico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='El equilibrio químico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos una reacción reversible que cambia de color al añadir un reactivo o calentar, y vuelve al cambiar las condiciones. Los estudiantes descubren el equilibrio dinámico. Aplican la cinética de C2 para comprender el estado de equilibrio y el principio de Le Chatelier. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las reacciones REVERSIBLES y el ESTADO DE EQUILIBRIO, la CONSTANTE DE EQUILIBRIO (Kc, Kp) y su significado, el COCIENTE de reacción, el principio de LE CHATELIER y el DESPLAZAMIENTO del equilibrio (CONCENTRACIÓN, PRESIÓN, TEMPERATURA), el equilibrio en procesos INDUSTRIALES (síntesis del AMONÍACO) y en los sistemas NATURALES. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas de equilibrio (cálculo de la constante, del cociente y de concentraciones en equilibrio) y predicen, con Le Chatelier, cómo se desplaza un equilibrio al cambiar las condiciones. Analizan la optimización de un proceso industrial mediante el equilibrio y presentan su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio químico? ¿Cómo lo aprendí? ¿Qué significa que una reacción está en equilibrio? ¿Qué dice la constante de equilibrio? ¿Cómo predigo un desplazamiento con Le Chatelier? Valoramos el equilibrio químico para entender y optimizar las reacciones en la industria y la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora el equilibrio químico para entender y optimizar las reacciones en la industria y la naturaleza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el estado de equilibrio, la constante de equilibrio, el cociente de reacción y el principio de Le Chatelier.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas de equilibrio y predice el desplazamiento con Le Chatelier aplicándolo a un proceso industrial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El equilibrio químico',
    'Estudio del equilibrio químico y el principio de Le Chatelier con la resolución de problemas y la optimización de un proceso industrial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ácidos, bases y solubilidad: equilibrio iónico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='El equilibrio iónico: ácidos, bases y solubilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Medimos el pH de distintas sustancias y observamos cómo una disolución reguladora resiste los cambios de pH. Los estudiantes profundizan en la acidez como un equilibrio. Recuperan los ácidos, las bases y el pH de 4° y los retoman con rigor: el equilibrio iónico y el cálculo de pH. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el EQUILIBRIO IÓNICO en disolución, las TEORÍAS ácido-base (ARRHENIUS, BRØNSTED-LOWRY), la AUTOIONIZACIÓN del agua y el PRODUCTO IÓNICO, el pH y el pOH y su CÁLCULO, los ácidos y bases FUERTES y DÉBILES y sus constantes (Ka, Kb), la HIDRÓLISIS de sales, las disoluciones REGULADORAS (BUFFER) y el EQUILIBRIO DE SOLUBILIDAD y el producto de solubilidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan el pH de disoluciones de ácidos y bases fuertes y débiles y analizan el comportamiento de una disolución reguladora. Realizan una experiencia midiendo el pH y resolviendo problemas de equilibrio iónico, y explican la importancia de los buffer en la sangre o el ambiente, presentando su trabajo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio iónico? ¿Cómo lo aprendí? ¿Cómo calculo el pH de una disolución? ¿Qué diferencia a un ácido fuerte de uno débil? ¿Por qué son importantes las disoluciones reguladoras? Valoramos el equilibrio iónico para comprender la acidez, la salud (el pH de la sangre) y los procesos ambientales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora el equilibrio iónico para comprender la acidez, la salud y los procesos ambientales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las teorías ácido-base, el cálculo de pH, los ácidos y bases débiles, los buffer y el equilibrio de solubilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula el pH de disoluciones, analiza una disolución reguladora y resuelve problemas de equilibrio iónico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos, bases y solubilidad: equilibrio iónico',
    'Estudio del equilibrio iónico con el cálculo de pH, el análisis de disoluciones reguladoras y problemas de solubilidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '6°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3cz-secundaria-quimica-6grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cz — Secundaria · Química · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (química física) → la ELECTROQUÍMICA y la QUÍMICA
--   NUCLEAR: las reacciones redox, las pilas, la electrólisis y el litio de
--   Bolivia y la química nuclear.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','6°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las reacciones redox, las pilas, la electrólisis y la química nuclear, a través de la experimentación y la resolución de problemas, para comprender la relación entre la química y la electricidad y su aplicación en la energía y la industrialización del litio de Bolivia.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electroquímica y química nuclear. Verbo: Desarrollamos.'),
('Secundaria','Química','6°',2,1,
 'Investigamos las reacciones de oxidación-reducción, el funcionamiento de las pilas y la electrólisis y la química nuclear, mediante experimentos y cálculos, para relacionar la química con la energía y comprender la industrialización del litio y los usos de la radiactividad.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación energética. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','6°',2,
 'Las reacciones de oxidación-reducción',
 'Los conceptos de oxidación y reducción. El número de oxidación y su determinación. Los agentes oxidantes y reductores. El balanceo de ecuaciones redox (por el método del ion-electrón). Las semirreacciones de oxidación y reducción. Las reacciones redox en la vida cotidiana (combustión, respiración, oxidación de metales). La importancia de las reacciones redox en la biología, la industria y la naturaleza. La resolución de problemas de balanceo redox.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','6°',2,
 'Las pilas y las celdas galvánicas',
 'La conversión de energía química en eléctrica. La celda galvánica o pila: estructura (electrodos, ánodo, cátodo, puente salino). El potencial de electrodo y la serie electroquímica. La fuerza electromotriz de una pila y su cálculo. Las pilas y baterías comerciales (pila seca, batería de plomo, baterías de litio). La espontaneidad de las reacciones redox. Las aplicaciones de las pilas en la tecnología. La importancia de las baterías de litio para la energía y Bolivia.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',2,
 'La electrólisis y sus aplicaciones',
 'La electrólisis: la conversión de energía eléctrica en química. La celda electrolítica y su funcionamiento. Las leyes de Faraday de la electrólisis. La electrólisis del agua y de sales fundidas y disoluciones. Las aplicaciones industriales: la obtención de metales (aluminio, litio), la galvanoplastia, la purificación de metales. La producción de litio metálico y su importancia. La electroquímica al servicio de la industrialización de los recursos de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',2,
 'La química nuclear y la radioquímica',
 'El núcleo atómico y su estabilidad. La radiactividad natural y artificial. Los tipos de radiación (alfa, beta, gamma) y las reacciones nucleares. La desintegración radiactiva y el período de semidesintegración. La fisión y la fusión nuclear. La energía nuclear y sus usos. Las aplicaciones de la radioquímica (datación, medicina nuclear, trazadores, conservación de alimentos). Los riesgos de la radiación y la protección. El uso responsable y ético de la química nuclear.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Ganar y perder electrones: redox"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='Las reacciones de oxidación-reducción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos cómo un clavo se oxida, cómo un metal desplaza a otro de una disolución y cómo arde un combustible. Los estudiantes ven que en todo ello hay transferencia de electrones. Recuperan las reacciones químicas de 4°-5° y descubren las reacciones redox y el número de oxidación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la OXIDACIÓN y la REDUCCIÓN, el NÚMERO DE OXIDACIÓN y su determinación, los AGENTES OXIDANTES y REDUCTORES, el BALANCEO de ecuaciones REDOX (método del ION-ELECTRÓN), las SEMIRREACCIONES y las reacciones redox en la vida (COMBUSTIÓN, RESPIRACIÓN, oxidación de METALES), con su importancia en la biología, la industria y la naturaleza. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes determinan números de oxidación, identifican el agente oxidante y reductor y balancean ecuaciones redox por el método del ion-electrón. Realizan una experiencia de una reacción redox (desplazamiento de metales, oxidación) e interpretan la transferencia de electrones, presentando su trabajo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones redox? ¿Cómo lo aprendí? ¿Qué es oxidarse y reducirse? ¿Cómo balanceo una redox? ¿Dónde encuentro reacciones redox en la vida? Valoramos las reacciones redox por estar en la base de la respiración, la combustión, la corrosión y la producción de energía eléctrica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora las reacciones redox por estar en la base de la respiración, la combustión y la energía eléctrica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la oxidación-reducción, el número de oxidación, los agentes redox y el balanceo por el método del ion-electrón.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Balancea ecuaciones redox por el método del ion-electrón y realiza e interpreta una experiencia de reacción redox.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ganar y perder electrones: redox',
    'Estudio de las reacciones redox con el balanceo por el método del ion-electrón y una experiencia de reacción redox.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "De la química a la electricidad: las pilas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='Las pilas y las celdas galvánicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Construimos una pila casera (con frutas o metales y disolución) que enciende un LED, y revisamos las baterías que usamos. Los estudiantes ven cómo una reacción redox genera electricidad. Aplican las redox de C1 a las celdas galvánicas y al potencial de electrodo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la conversión de energía QUÍMICA en ELÉCTRICA, la CELDA GALVÁNICA o PILA (ELECTRODOS, ÁNODO, CÁTODO, PUENTE SALINO), el POTENCIAL DE ELECTRODO y la SERIE ELECTROQUÍMICA, la FUERZA ELECTROMOTRIZ y su cálculo, las PILAS y BATERÍAS comerciales (pila seca, batería de plomo, BATERÍAS DE LITIO), la ESPONTANEIDAD redox y la importancia del LITIO para Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una pila y calculan la fuerza electromotriz de celdas usando la serie de potenciales, identificando ánodo y cátodo. Investigan las baterías de litio y la importancia estratégica del litio de Bolivia para la energía, y presentan un análisis sobre su potencial de industrialización. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las pilas y las celdas galvánicas? ¿Cómo lo aprendí? ¿Cómo genera electricidad una reacción redox? ¿Cómo calculo la fem? ¿Por qué es estratégico el litio de Bolivia? Valoramos la electroquímica de las pilas y el litio boliviano como claves para la energía y el desarrollo del país. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la electroquímica de las pilas y el litio boliviano como claves para la energía y el desarrollo del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la celda galvánica, el potencial de electrodo, la serie electroquímica, la fem y las baterías de litio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye una pila, calcula la fem con la serie de potenciales e investiga la importancia del litio de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'De la química a la electricidad: las pilas',
    'Estudio de las celdas galvánicas con la construcción de una pila, el cálculo de la fem y la importancia del litio de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La electrólisis y el litio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='La electrólisis y sus aplicaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos la electrólisis del agua y vemos cómo la corriente la descompone en hidrógeno y oxígeno, y hablamos de cómo se obtienen el aluminio y el litio. Los estudiantes ven el proceso inverso a la pila. Aplican la electroquímica de C2 a la electrólisis y la industrialización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ELECTRÓLISIS (energía ELÉCTRICA a QUÍMICA), la CELDA ELECTROLÍTICA y su funcionamiento, las LEYES DE FARADAY de la electrólisis, la electrólisis del AGUA y de sales fundidas y disoluciones, las APLICACIONES industriales (obtención de ALUMINIO y LITIO, GALVANOPLASTIA, purificación de metales) y la producción de LITIO metálico al servicio de la industrialización de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan la electrólisis del agua o de una sal e identifican los productos en cada electrodo, aplicando las leyes de Faraday en cálculos sencillos. Investigan el proceso de obtención del litio y proponen ideas para su industrialización sostenible en Bolivia, presentando su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electrólisis y el litio? ¿Cómo lo aprendí? ¿Cómo descompone la electricidad a las sustancias? ¿Cómo se obtienen los metales por electrólisis? ¿Cómo industrializar el litio con valor agregado? Valoramos la electrólisis como base de la industrialización de los recursos de Bolivia con soberanía y sostenibilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la electrólisis como base de la industrialización de los recursos de Bolivia con soberanía y sostenibilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la electrólisis, la celda electrolítica, las leyes de Faraday y la obtención electrolítica de metales y del litio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza la electrólisis identificando productos, aplica las leyes de Faraday e investiga la industrialización del litio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La electrólisis y el litio',
    'Estudio de la electrólisis y las leyes de Faraday con la electrólisis del agua y la industrialización sostenible del litio de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El poder del núcleo: química nuclear"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=2 AND titulo='La química nuclear y la radioquímica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hablamos de cómo se data un fósil con carbono-14, cómo la medicina nuclear diagnostica y trata, y cómo funciona una central nuclear. Los estudiantes ven el poder y los riesgos del núcleo. Recuperan el átomo de 4° y descubren la química nuclear y la radioquímica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el NÚCLEO atómico y su ESTABILIDAD, la RADIACTIVIDAD natural y ARTIFICIAL, los tipos de RADIACIÓN (ALFA, BETA, GAMMA) y las REACCIONES NUCLEARES, la DESINTEGRACIÓN y el PERÍODO DE SEMIDESINTEGRACIÓN, la FISIÓN y la FUSIÓN, la ENERGÍA NUCLEAR, las APLICACIONES (DATACIÓN, MEDICINA NUCLEAR, TRAZADORES, conservación de alimentos) y los RIESGOS y la PROTECCIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas de desintegración radiactiva (período de semidesintegración, datación) y ajustan ecuaciones nucleares sencillas. Investigan una aplicación de la radioquímica (medicina nuclear, datación, trazadores) ponderando sus beneficios y riesgos, y presentan un análisis sobre su uso responsable. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química nuclear? ¿Cómo lo aprendí? ¿Qué es la radiactividad? ¿Cómo se data con carbono-14? ¿Qué usos y riesgos tiene la energía nuclear? Valoramos la química nuclear por sus aplicaciones en la medicina, la datación y la energía, con responsabilidad ética y precaución ante sus riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química nuclear por sus aplicaciones con responsabilidad ética y precaución ante sus riesgos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la radiactividad, los tipos de radiación, las reacciones nucleares, la fisión y la fusión y la radioquímica aplicada.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas de desintegración, ajusta ecuaciones nucleares e investiga una aplicación de la radioquímica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder del núcleo: química nuclear',
    'Estudio de la química nuclear y la radioquímica con problemas de desintegración y la investigación de una aplicación responsable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '6°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3da-secundaria-quimica-6grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3da — Secundaria · Química · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- Numeración: tras 3cz continúa 3da (estilo planilla, doble letra).
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de la Química de Secundaria: la química verde y la sostenibilidad,
--   la química de la energía, los nuevos materiales y el proyecto integrador.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','6°',3,1,
 'Desarrollamos el pensamiento científico y la conciencia ambiental mediante el estudio de la química verde, la química de la energía y los nuevos materiales y un proyecto integrador, a través de la investigación, para aplicar la química al desarrollo sostenible y soberano de Bolivia al culminar la secundaria.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en química verde, energía y proyecto. Verbo: Desarrollamos.'),
('Secundaria','Química','6°',3,1,
 'Investigamos la química verde y la sostenibilidad, la química de la energía y los nuevos materiales, y desarrollamos un proyecto de investigación química, valorando la química al servicio de la vida, para aportar al desarrollo sostenible de Bolivia y la humanidad.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en la química al servicio del desarrollo sostenible. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','6°',3,
 'La química verde y la sostenibilidad',
 'Los principios de la química verde. La prevención de la contaminación en su origen. La economía atómica y la eficiencia de las reacciones. Los disolventes y reactivos más seguros. Las materias primas renovables. La reducción de residuos y el diseño de productos degradables. La química y los Objetivos de Desarrollo Sostenible. La ética y la responsabilidad del químico. La aplicación de la química verde a los procesos productivos de Bolivia para un desarrollo sostenible.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','6°',3,
 'La química de la energía',
 'La química y las fuentes de energía. Los combustibles fósiles y su química y su impacto. Las energías renovables y la química (biocombustibles, hidrógeno, solar). Las celdas de combustible y las baterías. El almacenamiento de la energía y el litio. La transición energética y la descarbonización. La química al servicio de una matriz energética limpia. El potencial energético de Bolivia (gas, litio, energías renovables) y su aprovechamiento sostenible.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',3,
 'Los nuevos materiales y los desafíos del futuro',
 'La química de los nuevos materiales. Los nanomateriales y la nanotecnología. Los materiales inteligentes y funcionales. Los biomateriales y los materiales sostenibles. Los polímeros avanzados y biodegradables. La química frente a los grandes desafíos (agua, alimentos, salud, ambiente). La química y la innovación tecnológica. Las fronteras de la química y su rol en el futuro de la humanidad y el desarrollo de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',3,
 'El proyecto de investigación química integrador',
 'El proyecto de investigación química como síntesis de la formación. La identificación de un problema o necesidad del contexto abordable con la química. La formulación de preguntas e hipótesis. El diseño experimental y la metodología. La investigación documental y experimental. El análisis de resultados y las conclusiones. La comunicación científica del proyecto. La química al servicio de la comunidad y el ambiente. La presentación y la valoración del proyecto como cierre de la formación en química.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Química verde: cuidar haciendo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='La química verde y la sostenibilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos un proceso químico contaminante con uno diseñado para no generar residuos, y nos preguntamos cómo hacer química cuidando la Madre Tierra. Los estudiantes descubren la química verde. Recuperan la química ambiental de 5° y la profundizan como un nuevo modo de hacer química. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los PRINCIPIOS de la QUÍMICA VERDE, la PREVENCIÓN de la contaminación en su ORIGEN, la ECONOMÍA ATÓMICA y la EFICIENCIA, los DISOLVENTES y reactivos más SEGUROS, las MATERIAS PRIMAS RENOVABLES, la REDUCCIÓN de RESIDUOS y los productos DEGRADABLES, la química y los ODS y la ÉTICA y la RESPONSABILIDAD del químico, aplicadas a los procesos de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes evalúan un proceso químico cotidiano o industrial según los principios de la química verde y proponen mejoras (menos residuos, materias primas renovables, mayor eficiencia). Rediseñan o documentan un proceso más sostenible para su contexto y lo presentan vinculándolo con los ODS. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química verde? ¿Cómo lo aprendí? ¿Cómo prevenir la contaminación desde el diseño? ¿Qué es la economía atómica? ¿Cómo se relaciona con los ODS? Valoramos la química verde como un compromiso ético del químico con el cuidado de la Madre Tierra y el desarrollo sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume la química verde como compromiso ético con el cuidado de la Madre Tierra y el desarrollo sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los principios de la química verde, la economía atómica, las materias primas renovables y su vínculo con los ODS.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Evalúa un proceso químico según la química verde y rediseña una alternativa más sostenible vinculada a los ODS.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química verde: cuidar haciendo',
    'Estudio de la química verde con la evaluación y el rediseño de un proceso químico más sostenible vinculado a los ODS.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La química de la energía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='La química de la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos cómo obtenemos energía hoy (combustibles fósiles) y las alternativas limpias (biocombustibles, hidrógeno, baterías de litio). Los estudiantes ven el rol de la química en la transición energética. Recuperan la termoquímica y la electroquímica de T1-T2 y las aplican a la energía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la química y las FUENTES DE ENERGÍA, los COMBUSTIBLES FÓSILES y su IMPACTO, las ENERGÍAS RENOVABLES y la química (BIOCOMBUSTIBLES, HIDRÓGENO, solar), las CELDAS DE COMBUSTIBLE y las BATERÍAS, el ALMACENAMIENTO y el LITIO, la TRANSICIÓN ENERGÉTICA y la DESCARBONIZACIÓN y el potencial energético de BOLIVIA (gas, litio, renovables). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes comparan fuentes de energía por su química, su rendimiento y su impacto ambiental, y elaboran un biocombustible sencillo o documentan una tecnología (hidrógeno, batería de litio). Proponen una matriz energética sostenible para Bolivia aprovechando sus recursos, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química de la energía? ¿Cómo lo aprendí? ¿Qué impacto tienen los combustibles fósiles? ¿Qué aportan las energías renovables? ¿Cómo puede liderar Bolivia con su litio y gas? Valoramos la química para impulsar una transición hacia una energía limpia, soberana y sostenible para Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química para impulsar una transición hacia una energía limpia, soberana y sostenible para Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química de las fuentes de energía, las renovables, las baterías, el almacenamiento y la transición energética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Compara fuentes de energía por su química e impacto y propone una matriz energética sostenible para Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la energía',
    'Estudio de la química de la energía con la comparación de fuentes y una propuesta de matriz energética sostenible para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los materiales del futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='Los nuevos materiales y los desafíos del futuro';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Exploramos materiales sorprendentes: nanomateriales, materiales que se autorreparan, biomateriales y plásticos biodegradables. Los estudiantes imaginan cómo la química resuelve desafíos del futuro. Recuperan los polímeros y materiales de 5° y los proyectan hacia la innovación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la química de los NUEVOS MATERIALES, los NANOMATERIALES y la NANOTECNOLOGÍA, los materiales INTELIGENTES y funcionales, los BIOMATERIALES y materiales SOSTENIBLES, los POLÍMEROS AVANZADOS y BIODEGRADABLES, la química frente a los grandes DESAFÍOS (AGUA, ALIMENTOS, SALUD, AMBIENTE), la INNOVACIÓN tecnológica y las FRONTERAS de la química. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes investigan un nuevo material o una innovación química (nanomaterial, biomaterial, material inteligente) y cómo aborda un gran desafío (agua, alimentos, salud, ambiente). Elaboran o documentan un material sostenible y proponen una aplicación para Bolivia, presentando su trabajo con visión de futuro. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los nuevos materiales? ¿Cómo lo aprendí? ¿Qué pueden lograr los nanomateriales y los materiales inteligentes? ¿Cómo aborda la química los desafíos del futuro? ¿Qué papel puede tener Bolivia? Valoramos la química de los materiales como motor de innovación para resolver los grandes desafíos de la humanidad con sostenibilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química de los materiales como motor de innovación para resolver los desafíos de la humanidad con sostenibilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los nuevos materiales, la nanotecnología, los biomateriales y el rol de la química frente a los grandes desafíos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un nuevo material o innovación química y propone una aplicación sostenible para un desafío de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los materiales del futuro',
    'Estudio de los nuevos materiales y la nanotecnología con la investigación de una innovación química para un desafío de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Proyecto de investigación química"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=3 AND titulo='El proyecto de investigación química integrador';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Identificamos un problema o necesidad de nuestra comunidad que la química pueda abordar (calidad del agua, un producto local, un residuo, una sustancia natural). Los estudiantes asumen el reto de investigar. Integran toda su formación química en un proyecto final con impacto real. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el PROYECTO de INVESTIGACIÓN química como síntesis: la identificación del PROBLEMA, la formulación de PREGUNTAS e HIPÓTESIS, el DISEÑO EXPERIMENTAL y la METODOLOGÍA, la investigación DOCUMENTAL y EXPERIMENTAL, el ANÁLISIS de RESULTADOS y las CONCLUSIONES, la COMUNICACIÓN científica y la química al servicio de la COMUNIDAD y el AMBIENTE. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Como proyecto final integrador, los estudiantes desarrollan una investigación química sobre el problema elegido: formulan hipótesis, diseñan y ejecutan experimentos (o una investigación documental rigurosa), analizan resultados y concluyen. Comunican el proyecto con rigor científico y proponen su aplicación, presentándolo como cierre de la formación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí con mi proyecto de investigación química? ¿Cómo lo aprendí? ¿Cómo apliqué el método científico? ¿Qué aporta mi proyecto a la comunidad? ¿Para qué me servirá la química? Valoramos la química como una ciencia al servicio de la vida, la comunidad y el desarrollo sostenible al culminar la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química como ciencia al servicio de la vida, la comunidad y el desarrollo sostenible y demuestra rigor y compromiso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el proceso de investigación química: problema, hipótesis, diseño experimental, análisis y comunicación científica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Desarrolla un proyecto de investigación química sobre un problema de la comunidad y comunica sus resultados con rigor.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Proyecto de investigación química',
    'Proyecto de investigación química integrador sobre un problema de la comunidad como cierre de la formación en química.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '6°' AND c.trimestre = 3;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3db-secundaria-cienciassociales-6grado-trim1.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3db — Secundaria · Ciencias Sociales · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la CIENCIA POLÍTICA y el ESTADO: la ciencia
--   política y el poder, el Estado y el Estado Plurinacional, la democracia y
--   la participación y la Constitución y los derechos. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',1,1,
 'Desarrollamos la conciencia ciudadana y política mediante el estudio de la ciencia política, el Estado Plurinacional, la democracia y la Constitución y los derechos, a través del análisis, para comprender la organización del poder y ejercer una ciudadanía activa, crítica y comprometida con la democracia.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en ciencia política, Estado y democracia. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','6°',1,1,
 'Analizamos la ciencia política y el poder, el Estado Plurinacional de Bolivia, la democracia y la Constitución y los derechos, valorando la participación, para comprender la organización política y asumir un ejercicio ciudadano responsable y transformador.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en el ejercicio ciudadano responsable. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',1,
 'La ciencia política y el poder',
 'La ciencia política como ciencia social. El poder político y sus formas. La autoridad y la legitimidad. Las ideologías políticas (liberalismo, socialismo, conservadurismo, nacionalismo, indianismo, nociones). Los actores políticos (partidos, movimientos, sociedad civil). La cultura política y la participación. El pensamiento político y los grandes pensadores. La aplicación de la ciencia política a la comprensión crítica de la realidad política de Bolivia y el mundo.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',1,
 'El Estado y el Estado Plurinacional de Bolivia',
 'El Estado: concepto, elementos (territorio, población, gobierno, soberanía) y funciones. Las formas de Estado y de gobierno. La organización del Estado: los órganos del poder público. El Estado Plurinacional de Bolivia: su construcción y características. Las autonomías y la organización territorial. La plurinacionalidad y el pluralismo jurídico. El Estado y los pueblos indígena originario campesinos. La transformación del Estado boliviano y sus desafíos.',
 2, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','6°',1,
 'La democracia y la participación política',
 'La democracia: concepto, principios e historia. Las formas de democracia (representativa, participativa, comunitaria, directa). El sistema democrático de Bolivia. El sufragio, las elecciones y los órganos electorales. Los mecanismos de participación y control social. La democracia intercultural en Bolivia. Los desafíos de la democracia (representación, transparencia, participación). La cultura democrática y el rol de la ciudadanía en el fortalecimiento de la democracia.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',1,
 'La Constitución, los derechos y los deberes',
 'La Constitución Política del Estado y su importancia. La estructura y los principios de la CPE de Bolivia. Los derechos fundamentales y las garantías constitucionales. Los derechos individuales, colectivos y de los pueblos. Los derechos sociales, económicos y culturales. Los deberes de los ciudadanos. Los mecanismos de defensa de los derechos. El bloque de constitucionalidad y los tratados internacionales. El ejercicio y la defensa de los derechos y el cumplimiento de los deberes ciudadanos.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El poder y la política"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='La ciencia política y el poder';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre qué es el poder político, quién manda y por qué le obedecemos, y qué ideas defienden los distintos partidos. Los estudiantes reconocen la política como objeto de estudio. Recuperan las ciencias sociales de 5° y profundizan en la ciencia política y el poder. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIENCIA POLÍTICA, el PODER político y sus formas, la AUTORIDAD y la LEGITIMIDAD, las IDEOLOGÍAS políticas (LIBERALISMO, SOCIALISMO, CONSERVADURISMO, NACIONALISMO, INDIANISMO), los ACTORES POLÍTICOS (PARTIDOS, movimientos, SOCIEDAD CIVIL), la CULTURA POLÍTICA y la participación y el PENSAMIENTO POLÍTICO, aplicados a la realidad de Bolivia y el mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo de las ideologías políticas (principios, visión del Estado y la economía) y analizan un fenómeno político actual de Bolivia desde la ciencia política (los actores, el poder, la legitimidad). Presentan un análisis crítico argumentado, distinguiendo la ciencia de la opinión. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ciencia política y el poder? ¿Cómo lo aprendí? ¿Qué es la legitimidad del poder? ¿En qué se diferencian las ideologías? ¿Cómo analizo la política con rigor? Valoramos la ciencia política para comprender críticamente el poder y participar de manera informada en la vida política. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la ciencia política para comprender críticamente el poder y participar de manera informada en la vida política.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ciencia política, el poder, la legitimidad, las ideologías políticas y los actores políticos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara las ideologías políticas y analiza un fenómeno político actual de Bolivia desde la ciencia política.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder y la política',
    'Estudio de la ciencia política y las ideologías con el análisis crítico de un fenómeno político actual de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El Estado Plurinacional de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='El Estado y el Estado Plurinacional de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos qué es el Estado, cómo se organiza el poder en Bolivia y qué significa que sea un Estado Plurinacional. Los estudiantes distinguen el Estado del gobierno. Recuperan la plurinacionalidad de 5° y la profundizan con la teoría del Estado y la organización del Estado boliviano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el ESTADO (concepto, ELEMENTOS: TERRITORIO, POBLACIÓN, GOBIERNO, SOBERANÍA, y funciones), las FORMAS de Estado y de gobierno, los ÓRGANOS del PODER PÚBLICO, el ESTADO PLURINACIONAL de Bolivia y sus características, las AUTONOMÍAS y la organización territorial, la PLURINACIONALIDAD y el PLURALISMO JURÍDICO y el Estado y los pueblos indígena originario campesinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un esquema de la organización del Estado Plurinacional de Bolivia (órganos del poder, niveles de autonomía) y analizan una característica distintiva (la plurinacionalidad, el pluralismo jurídico, las autonomías). Comparan el Estado Plurinacional con el Estado anterior y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado y el Estado Plurinacional? ¿Cómo lo aprendí? ¿Cuáles son los elementos y órganos del Estado? ¿Qué significa la plurinacionalidad y el pluralismo jurídico? ¿Qué desafíos enfrenta? Valoramos el Estado Plurinacional como una construcción histórica que reconoce e integra la diversidad de los pueblos de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el Estado Plurinacional como construcción histórica que reconoce e integra la diversidad de los pueblos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el Estado, sus elementos y órganos, el Estado Plurinacional, las autonomías y el pluralismo jurídico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Esquematiza la organización del Estado Plurinacional y analiza una de sus características distintivas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Estado Plurinacional de Bolivia',
    'Estudio del Estado y el Estado Plurinacional con un esquema de su organización y el análisis de una característica distintiva.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La democracia y la participación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='La democracia y la participación política';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre qué significa vivir en democracia, cómo elegimos a nuestras autoridades y cómo participamos más allá del voto. Los estudiantes valoran la democracia y sus formas. Recuperan la participación y los movimientos sociales de 5° y profundizan en la democracia intercultural de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la DEMOCRACIA (concepto, principios, historia), sus FORMAS (REPRESENTATIVA, PARTICIPATIVA, COMUNITARIA, DIRECTA), el sistema democrático de Bolivia, el SUFRAGIO, las ELECCIONES y los ÓRGANOS ELECTORALES, los mecanismos de PARTICIPACIÓN y CONTROL SOCIAL, la DEMOCRACIA INTERCULTURAL y los DESAFÍOS de la democracia (representación, TRANSPARENCIA, participación). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan las formas de democracia en Bolivia (representativa, participativa, comunitaria) y los mecanismos de participación y control social, identificando cómo pueden ejercerlos. Diseñan una propuesta de participación democrática para su escuela o comunidad, la ejecutan o simulan y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la democracia y la participación? ¿Cómo lo aprendí? ¿Qué formas de democracia existen en Bolivia? ¿Cómo participo más allá del voto? ¿Qué desafíos tiene nuestra democracia? Valoramos la democracia intercultural y la participación ciudadana como pilares de una sociedad justa y los ejercemos activamente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia intercultural y la participación ciudadana como pilares de una sociedad justa y los ejerce activamente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la democracia, sus formas, el sufragio, los mecanismos de participación y control social y la democracia intercultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza las formas de democracia de Bolivia y diseña una propuesta de participación democrática para su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La democracia y la participación',
    'Estudio de la democracia intercultural y la participación con una propuesta de participación democrática para la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La Constitución y los derechos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=1 AND titulo='La Constitución, los derechos y los deberes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Revisamos la Constitución Política del Estado y descubrimos los derechos que nos protegen y los deberes que tenemos. Los estudiantes ven la CPE como la norma suprema que organiza nuestra convivencia. Recuperan los derechos de años previos y los sistematizan desde la Constitución de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CONSTITUCIÓN POLÍTICA DEL ESTADO y su importancia, la ESTRUCTURA y los PRINCIPIOS de la CPE de Bolivia, los DERECHOS FUNDAMENTALES y las GARANTÍAS constitucionales, los derechos INDIVIDUALES, COLECTIVOS y de los PUEBLOS, los derechos SOCIALES, ECONÓMICOS y CULTURALES, los DEBERES ciudadanos, los mecanismos de DEFENSA y el BLOQUE de CONSTITUCIONALIDAD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan en la CPE un grupo de derechos (fundamentales, sociales, de los pueblos) y los mecanismos para defenderlos, y analizan un caso real de ejercicio o vulneración de derechos. Elaboran una guía ciudadana de derechos y deberes y la difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Constitución, los derechos y los deberes? ¿Cómo lo aprendí? ¿Por qué la CPE es la norma suprema? ¿Qué derechos me protegen y cómo los defiendo? ¿Qué deberes tengo? Valoramos la Constitución y los derechos como base de la convivencia democrática y asumimos el ejercicio responsable de nuestros derechos y deberes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la Constitución y los derechos como base de la convivencia y asume el ejercicio responsable de derechos y deberes.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la CPE, los derechos fundamentales, colectivos, sociales y de los pueblos, los deberes y los mecanismos de defensa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga derechos en la CPE, analiza un caso de derechos y elabora una guía ciudadana de derechos y deberes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La Constitución y los derechos',
    'Estudio de la CPE, los derechos y los deberes con el análisis de un caso y la elaboración de una guía ciudadana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '6°' AND c.trimestre = 1;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3dc-secundaria-cienciassociales-6grado-trim2.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dc — Secundaria · Ciencias Sociales · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (ciencia política) → la HISTORIA INTEGRAL de
--   Bolivia: la síntesis histórica, la historia contemporánea del siglo XX,
--   el proceso de cambio del siglo XXI y la memoria histórica.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',2,1,
 'Desarrollamos la conciencia histórica mediante el estudio de la síntesis de la historia de Bolivia, la historia contemporánea del siglo XX, el proceso de cambio del siglo XXI y la memoria histórica, a través del análisis, para comprender los procesos que nos formaron y fortalecer la identidad y el compromiso con la patria.',
 1, ARRAY['Educación descolonizadora','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en historia integral y procesos contemporáneos. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','6°',2,1,
 'Analizamos la historia de Bolivia desde los pueblos originarios hasta el Estado Plurinacional, los procesos del siglo XX y XXI y la memoria histórica, valorando los aportes de los pueblos, para comprender el presente y construir el futuro de Bolivia con identidad.',
 2, ARRAY['Educación descolonizadora','Educación para la convivencia con valores sociocomunitarios'],
 'Variante B: énfasis en la comprensión del presente desde la historia. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',2,
 'Síntesis de la historia de Bolivia',
 'Una mirada integral a la historia de Bolivia. Los pueblos y las culturas precolombinas (Tiwanaku, los señoríos, el Tawantinsuyu). La colonia y el sistema colonial. La independencia y la fundación de Bolivia. El siglo XIX: la república oligárquica, las guerras y las pérdidas territoriales. Las grandes etapas y los procesos de larga duración. La interpretación de la historia desde los pueblos y la descolonización. La comprensión de los procesos históricos que dieron forma a Bolivia.',
 1, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','6°',2,
 'La historia contemporánea de Bolivia (siglo XX)',
 'La Guerra del Chaco y sus consecuencias. La Revolución Nacional de 1952 y sus transformaciones (voto universal, reforma agraria, nacionalización de minas). El nacionalismo revolucionario y sus límites. Las dictaduras militares y la resistencia. La recuperación de la democracia (1982). El periodo neoliberal y sus efectos. Las luchas sociales de fin de siglo (la Guerra del Agua, la Guerra del Gas). Los procesos que prepararon la transformación del Estado.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',2,
 'El proceso de cambio y el Estado Plurinacional (siglo XXI)',
 'El proceso de cambio en Bolivia. La Asamblea Constituyente y la nueva Constitución (2009). La fundación del Estado Plurinacional. Las transformaciones económicas, sociales y políticas. La nacionalización de los recursos y el modelo económico. La inclusión de los pueblos indígena originario campesinos. Los logros, las tensiones y los debates del proceso. Bolivia en el siglo XXI y sus desafíos. El análisis crítico y plural de los procesos contemporáneos.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','6°',2,
 'La memoria histórica, el patrimonio y la identidad',
 'La memoria histórica y su importancia. La historia oficial y las historias silenciadas. La memoria de los pueblos, las mujeres y los sectores populares. Los lugares de memoria y las conmemoraciones. El patrimonio histórico y cultural de Bolivia (material e inmaterial). La identidad nacional plurinacional y su construcción. La relación entre la memoria, la identidad y el futuro. La valoración de la memoria histórica como fundamento de la identidad y la dignidad de los pueblos.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "De Tiwanaku a la república: síntesis histórica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='Síntesis de la historia de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Recorremos en una línea de tiempo las grandes etapas de Bolivia: de Tiwanaku al Tawantinsuyu, la colonia, la independencia y el siglo XIX. Los estudiantes integran lo aprendido en una visión de conjunto. Recuperan la historia de Bolivia de 4° y la sintetizan con mirada de larga duración y descolonizadora. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos una mirada INTEGRAL de la historia de Bolivia: los pueblos PRECOLOMBINOS (TIWANAKU, señoríos, TAWANTINSUYU), la COLONIA y el sistema colonial, la INDEPENDENCIA y la FUNDACIÓN de Bolivia, el SIGLO XIX (república OLIGÁRQUICA, guerras y PÉRDIDAS TERRITORIALES), las grandes ETAPAS y los procesos de LARGA DURACIÓN y la interpretación desde los PUEBLOS y la DESCOLONIZACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo integral de la historia de Bolivia con sus grandes procesos y rupturas, e interpretan un proceso de larga duración (la cuestión de la tierra, la exclusión de los pueblos) desde la colonia hasta hoy. Presentan su síntesis con mirada crítica y descolonizadora. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí al sintetizar la historia de Bolivia? ¿Cómo lo aprendí? ¿Qué procesos de larga duración marcan nuestra historia? ¿Cómo se ve la historia desde los pueblos? ¿Cómo el pasado explica el presente? Valoramos la historia integral de Bolivia para comprender nuestras raíces y los procesos que nos formaron como nación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la historia integral de Bolivia para comprender sus raíces y los procesos que la formaron, desde los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las grandes etapas de la historia de Bolivia y los procesos de larga duración desde una mirada descolonizadora.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo integral de Bolivia e interpreta un proceso de larga duración desde la colonia hasta hoy.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'De Tiwanaku a la república: síntesis histórica',
    'Síntesis integral de la historia de Bolivia con una línea de tiempo y la interpretación de un proceso de larga duración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El siglo XX boliviano: revolución y democracia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='La historia contemporánea de Bolivia (siglo XX)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos con la generación de nuestros abuelos sobre la Revolución del 52, las dictaduras y la recuperación de la democracia. Los estudiantes conectan la historia con la memoria viva. Recuperan el siglo XX de 4° y lo profundizan como historia contemporánea de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GUERRA DEL CHACO y sus consecuencias, la REVOLUCIÓN NACIONAL DE 1952 (VOTO UNIVERSAL, REFORMA AGRARIA, NACIONALIZACIÓN de minas), el NACIONALISMO REVOLUCIONARIO y sus límites, las DICTADURAS militares y la RESISTENCIA, la RECUPERACIÓN de la DEMOCRACIA (1982), el periodo NEOLIBERAL y las luchas sociales de fin de siglo (GUERRA DEL AGUA, GUERRA DEL GAS). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un proceso del siglo XX boliviano (la Revolución del 52, una dictadura, la Guerra del Agua o del Gas) con fuentes y testimonios, analizando sus causas y consecuencias. Elaboran un trabajo histórico (ensayo, documental, exposición) que recoge también la memoria oral, y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el siglo XX boliviano? ¿Cómo lo aprendí? ¿Qué transformó la Revolución del 52? ¿Qué significaron las dictaduras y la lucha por la democracia? ¿Cómo prepararon las luchas el cambio? Valoramos las luchas del pueblo boliviano por la democracia, la justicia y la soberanía a lo largo del siglo XX. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las luchas del pueblo boliviano por la democracia, la justicia y la soberanía a lo largo del siglo XX.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Revolución de 1952, las dictaduras, la recuperación de la democracia, el neoliberalismo y las luchas sociales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un proceso del siglo XX boliviano con fuentes y testimonios y elabora un trabajo histórico que recoge la memoria oral.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El siglo XX boliviano: revolución y democracia',
    'Estudio de la historia contemporánea del siglo XX con una investigación histórica que recoge fuentes y memoria oral.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia en el siglo XXI: el proceso de cambio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='El proceso de cambio y el Estado Plurinacional (siglo XXI)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos los cambios que vivió Bolivia en el siglo XXI: la Asamblea Constituyente, la nueva Constitución y el Estado Plurinacional. Los estudiantes reconocen que viven un proceso histórico. Recuperan el Estado Plurinacional de T1 y lo analizan en su contexto histórico contemporáneo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el PROCESO DE CAMBIO en Bolivia, la ASAMBLEA CONSTITUYENTE y la nueva CONSTITUCIÓN (2009), la fundación del ESTADO PLURINACIONAL, las TRANSFORMACIONES económicas, sociales y políticas, la NACIONALIZACIÓN de los recursos, la INCLUSIÓN de los pueblos indígena originario campesinos y los LOGROS, TENSIONES y DEBATES del proceso, con análisis crítico y plural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan una transformación del proceso de cambio (la nueva Constitución, la nacionalización, la inclusión de los pueblos) y analizan sus logros y tensiones desde distintas perspectivas. Elaboran un análisis crítico y plural del proceso contemporáneo de Bolivia y lo presentan con argumentos y respeto a las diferencias. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el proceso de cambio y el Estado Plurinacional? ¿Cómo lo aprendí? ¿Qué transformó este proceso? ¿Qué logros y tensiones tiene? ¿Cómo analizo el presente con pluralidad? Valoramos el análisis crítico y plural de los procesos que vivimos para comprender el presente y participar en la construcción del futuro de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume el análisis crítico y plural de los procesos contemporáneos con respeto a las diferentes perspectivas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el proceso de cambio, la Asamblea Constituyente, el Estado Plurinacional y sus transformaciones y debates.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una transformación del proceso de cambio y elabora un análisis crítico y plural del Bolivia contemporáneo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el siglo XXI: el proceso de cambio',
    'Estudio del proceso de cambio y el Estado Plurinacional con un análisis crítico y plural del Bolivia contemporáneo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Memoria, patrimonio e identidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='La memoria histórica, el patrimonio y la identidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Nos preguntamos qué historias se cuentan y cuáles se silencian, y quién decide qué recordamos. Los estudiantes descubren la memoria histórica y las voces ausentes. Recuperan la identidad y la descolonización de 5° y las profundizan con la memoria, el patrimonio y la identidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la MEMORIA HISTÓRICA y su importancia, la HISTORIA OFICIAL y las HISTORIAS SILENCIADAS, la memoria de los PUEBLOS, las MUJERES y los sectores POPULARES, los LUGARES DE MEMORIA y las CONMEMORACIONES, el PATRIMONIO histórico y cultural (MATERIAL e INMATERIAL), la IDENTIDAD nacional PLURINACIONAL y la relación entre MEMORIA, IDENTIDAD y FUTURO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes realizan un trabajo de recuperación de la memoria histórica de su comunidad (una historia silenciada, un personaje popular, un lugar de memoria, un patrimonio) mediante testimonios y fuentes. Elaboran un producto de memoria (archivo, exposición, mural, audiovisual) que valora la identidad local y lo comparten. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la memoria, el patrimonio y la identidad? ¿Cómo lo aprendí? ¿Por qué importan las historias silenciadas? ¿Qué patrimonio debemos cuidar? ¿Cómo se vincula la memoria con la identidad? Valoramos la memoria histórica como fundamento de la identidad y la dignidad de los pueblos y nos comprometemos a preservarla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica como fundamento de la identidad y la dignidad de los pueblos y se compromete a preservarla.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la memoria histórica, las historias silenciadas, el patrimonio cultural y la identidad nacional plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Recupera la memoria histórica de su comunidad con testimonios y fuentes y elabora un producto de memoria que valora la identidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Memoria, patrimonio e identidad',
    'Estudio de la memoria histórica y el patrimonio con un trabajo de recuperación de la memoria de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '6°' AND c.trimestre = 2;


-- ┌─────────────────────────────────────────────────────────────────
-- │ FUENTE: iteracion-3dd-secundaria-cienciassociales-6grado-trim3.sql
-- └─────────────────────────────────────────────────────────────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dd — Secundaria · Ciencias Sociales · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- CIERRE DEL CATÁLOGO SEP: la ética y los valores sociocomunitarios, los
--   derechos humanos y la cultura de paz, la ciudadanía activa y el proyecto
--   de vida y de sociedad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',3,1,
 'Desarrollamos la conciencia ética y ciudadana mediante el estudio de los valores sociocomunitarios, los derechos humanos y la cultura de paz, la ciudadanía activa y el proyecto de vida y de sociedad, a través de la reflexión y la acción, para asumir un compromiso transformador con la comunidad y la patria al culminar la secundaria.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante A: énfasis en ética, ciudadanía y proyecto de vida-sociedad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','6°',3,1,
 'Asumimos los valores sociocomunitarios, los derechos humanos y la cultura de paz y la ciudadanía activa, y elaboramos nuestro proyecto de vida y de sociedad, valorando el bien común, para egresar como ciudadanos comprometidos con la transformación de Bolivia.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante B: énfasis en el egreso como ciudadano comprometido. Verbo: Asumimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',3,
 'La ética y los valores sociocomunitarios',
 'La ética y la moral. La reflexión ética y los dilemas morales. Los valores sociocomunitarios (reciprocidad, complementariedad, solidaridad, respeto, responsabilidad). Los valores del Vivir Bien y de los pueblos. La ética en la vida pública y la lucha contra la corrupción. La ética del cuidado de la Madre Tierra. La toma de decisiones éticas. La construcción de un proyecto de vida ético y comprometido con el bien común y la comunidad.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',3,
 'Los derechos humanos y la cultura de paz',
 'Los derechos humanos: concepto, historia y generaciones. La Declaración Universal de los Derechos Humanos y el sistema internacional. Los derechos humanos en Bolivia. La dignidad humana como fundamento. La igualdad, la no discriminación y la equidad de género. La violencia y la cultura de paz. La resolución pacífica de conflictos. La defensa de los derechos humanos. El compromiso con una cultura de paz, de respeto y de no violencia en la convivencia.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',3,
 'La ciudadanía activa y la transformación social',
 'La ciudadanía y sus dimensiones (civil, política, social, cultural, ambiental). La ciudadanía activa y participativa. El compromiso social y la responsabilidad ciudadana. La participación en la comunidad y las organizaciones sociales. La incidencia en lo público y la transformación social. El liderazgo y el trabajo comunitario. La ciudadanía y los desafíos de Bolivia. El rol de la juventud en la construcción de una sociedad más justa, democrática e intercultural.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',3,
 'El proyecto de vida y de sociedad',
 'El proyecto de vida personal: el autoconocimiento, las metas y los valores. La vocación, la continuidad de estudios y el mundo del trabajo. El proyecto de vida en relación con la comunidad y el país. El proyecto de sociedad: la visión de la Bolivia y el mundo que queremos construir. La articulación entre el proyecto personal y el proyecto colectivo. El compromiso transformador. La síntesis de la formación: egresar como ciudadano y ciudadana con un proyecto de vida ético y comprometido con la sociedad.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Vivir con valores: la ética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='La ética y los valores sociocomunitarios';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Discutimos dilemas morales reales (la corrupción, la honestidad, el cuidado del otro y de la Madre Tierra) y nos preguntamos cómo decidir lo correcto. Los estudiantes reflexionan sobre sus valores. Recuperan los valores sociocomunitarios y el Vivir Bien de años previos y los profundizan como ética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ÉTICA y la MORAL, la reflexión ética y los DILEMAS morales, los VALORES SOCIOCOMUNITARIOS (RECIPROCIDAD, COMPLEMENTARIEDAD, SOLIDARIDAD, RESPETO, RESPONSABILIDAD), los valores del VIVIR BIEN, la ÉTICA en la vida pública y la lucha contra la CORRUPCIÓN, la ética del CUIDADO de la Madre Tierra y la TOMA DE DECISIONES éticas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un dilema ético real (la corrupción, una injusticia, un daño ambiental) aplicando los valores sociocomunitarios y argumentan una decisión ética. Elaboran un decálogo de valores para la convivencia y un compromiso ético personal, que comparten y asumen ante el curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ética y los valores? ¿Cómo lo aprendí? ¿Cómo decido lo correcto ante un dilema? ¿Qué valores sociocomunitarios guían mi vida? ¿Cómo combato la corrupción desde mis actos? Valoramos la ética y los valores sociocomunitarios como guía para una vida digna, honesta y comprometida con el bien común. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume la ética y los valores sociocomunitarios como guía para una vida digna, honesta y comprometida con el bien común.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ética, los dilemas morales, los valores sociocomunitarios y del Vivir Bien y la toma de decisiones éticas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un dilema ético aplicando los valores sociocomunitarios y elabora un compromiso ético personal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Vivir con valores: la ética',
    'Estudio de la ética y los valores sociocomunitarios con el análisis de un dilema ético y un compromiso ético personal.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Derechos humanos y cultura de paz"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='Los derechos humanos y la cultura de paz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos casos de respeto y de vulneración de derechos humanos y de violencia en nuestra sociedad. Los estudiantes reconocen la dignidad humana como fundamento. Recuperan los derechos y la equidad de 5° y T1, y los profundizan con los derechos humanos y la cultura de paz. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los DERECHOS HUMANOS (concepto, HISTORIA, GENERACIONES), la DECLARACIÓN UNIVERSAL y el sistema INTERNACIONAL, los derechos humanos en BOLIVIA, la DIGNIDAD HUMANA como fundamento, la IGUALDAD, la NO DISCRIMINACIÓN y la EQUIDAD DE GÉNERO, la VIOLENCIA y la CULTURA DE PAZ, la RESOLUCIÓN PACÍFICA de conflictos y la DEFENSA de los derechos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un derecho humano y un caso de su vigencia o vulneración en Bolivia, y aprenden técnicas de resolución pacífica de conflictos. Diseñan y ejecutan una campaña o acción de promoción de los derechos humanos, la equidad de género y la cultura de paz en su comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los derechos humanos y la cultura de paz? ¿Cómo lo aprendí? ¿Por qué la dignidad humana es el fundamento de los derechos? ¿Cómo resuelvo conflictos sin violencia? ¿Cómo defiendo los derechos? Valoramos los derechos humanos y la cultura de paz como base de una convivencia justa y nos comprometemos a defenderlos y promoverlos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora los derechos humanos y la cultura de paz como base de la convivencia justa y se compromete a defenderlos y promoverlos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los derechos humanos, la dignidad humana, la equidad de género, la cultura de paz y la resolución de conflictos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un derecho humano y un caso en Bolivia y ejecuta una campaña de promoción de los derechos y la cultura de paz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Derechos humanos y cultura de paz',
    'Estudio de los derechos humanos y la cultura de paz con una campaña de promoción de los derechos y la resolución pacífica de conflictos.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ciudadanía activa y transformación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='La ciudadanía activa y la transformación social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Nos preguntamos qué significa ser ciudadanos más allá de tener derechos: participar, comprometernos, transformar. Los estudiantes se reconocen como agentes de cambio. Recuperan la participación democrática de T1 y los movimientos sociales de 5°, y los proyectan en una ciudadanía activa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIUDADANÍA y sus DIMENSIONES (CIVIL, POLÍTICA, SOCIAL, CULTURAL, AMBIENTAL), la CIUDADANÍA ACTIVA y PARTICIPATIVA, el COMPROMISO SOCIAL y la RESPONSABILIDAD ciudadana, la PARTICIPACIÓN en la comunidad y las ORGANIZACIONES, la INCIDENCIA en lo público y la TRANSFORMACIÓN SOCIAL, el LIDERAZGO y el TRABAJO COMUNITARIO y el rol de la JUVENTUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En equipos, los estudiantes identifican un problema de su comunidad y diseñan y ejecutan una acción de ciudadanía activa para abordarlo (un proyecto comunitario, una incidencia, una campaña). Documentan la experiencia, evalúan su impacto y reflexionan sobre su rol como jóvenes transformadores, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ciudadanía activa? ¿Cómo lo aprendí? ¿Qué dimensiones tiene la ciudadanía? ¿Cómo incido en lo público? ¿Qué puedo transformar como joven? Valoramos la ciudadanía activa y el compromiso social como vías para transformar la realidad y construir una sociedad más justa, democrática e intercultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume la ciudadanía activa y el compromiso social como vías para transformar la realidad y construir una sociedad más justa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las dimensiones de la ciudadanía, la ciudadanía activa, la incidencia pública y la transformación social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Diseña y ejecuta una acción de ciudadanía activa para abordar un problema de su comunidad y evalúa su impacto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudadanía activa y transformación',
    'Estudio de la ciudadanía activa con el diseño y la ejecución de una acción comunitaria de transformación social.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mi proyecto de vida y de sociedad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='El proyecto de vida y de sociedad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Al cerrar la secundaria, nos preguntamos: ¿quién quiero ser?, ¿qué quiero estudiar o hacer?, ¿qué Bolivia y qué mundo quiero ayudar a construir? Los estudiantes proyectan su futuro. Integran toda su formación en un proyecto de vida articulado con un proyecto de sociedad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el PROYECTO DE VIDA personal (AUTOCONOCIMIENTO, METAS, VALORES), la VOCACIÓN, la continuidad de ESTUDIOS y el mundo del TRABAJO, el proyecto de vida en relación con la COMUNIDAD y el PAÍS, el PROYECTO DE SOCIEDAD (la Bolivia y el mundo que queremos), la ARTICULACIÓN entre lo PERSONAL y lo COLECTIVO y el COMPROMISO TRANSFORMADOR. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Como producción final de su formación, los estudiantes elaboran su proyecto de vida (autoconocimiento, vocación, metas de estudio y trabajo, valores) articulado con un proyecto de sociedad (su visión de la Bolivia que quieren construir y su aporte a ella). Lo presentan y comparten como cierre de la educación secundaria. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí al construir mi proyecto de vida y de sociedad? ¿Cómo lo aprendí? ¿Quién quiero ser y qué quiero aportar? ¿Cómo articulo mis metas con el bien común? ¿Qué Bolivia quiero construir? Valoramos egresar de la secundaria como ciudadanos y ciudadanas con un proyecto de vida ético, con identidad y comprometido con la transformación de la sociedad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Egresa con un proyecto de vida ético, con identidad y comprometido con la transformación de la sociedad y el bien común.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el proyecto de vida personal, su articulación con el proyecto de sociedad y el compromiso transformador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora su proyecto de vida articulado con un proyecto de sociedad y lo presenta como cierre de la formación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi proyecto de vida y de sociedad',
    'Elaboración del proyecto de vida personal articulado con un proyecto de sociedad como cierre de la educación secundaria.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '6°' AND c.trimestre = 3;

