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
