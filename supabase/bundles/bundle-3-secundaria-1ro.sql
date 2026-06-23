-- ════════════════════════════════════════════════════════════════════
-- BUNDLE: Secundaria 1° (6 áreas)
-- Generado automáticamente. EJECUTAR UNA SOLA VEZ en el SQL Editor de Supabase.
-- PRERREQUISITO: las tablas del catálogo ya existen (schema-v2.sql aplicado).
-- Si lo corres dos veces se duplican los datos (no hay ON CONFLICT).
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-3a-secundaria-matematica-1grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3a — Secundaria · Matemática · 1° Grado · Trimestre 1
-- MONO-ÁREA (Secundaria: un PDC por materia/especialidad).
-- Patrón seeds/ (bloques DO $$ por secuencia, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: conjuntos numéricos, números enteros, divisibilidad
--   (MCM/MCD/primos) y potenciación-radicación.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','1°',1,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los conjuntos numéricos, los números enteros, la divisibilidad y la potenciación, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer el razonamiento, la abstracción y la toma de decisiones con sentido crítico.',
 1, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante A: énfasis en pensamiento lógico y resolución de problemas. Verbo: Desarrollamos.'),
('Secundaria','Matemática','1°',1,1,
 'Aplicamos las operaciones y propiedades de los números naturales y enteros, los criterios de divisibilidad y la potenciación y radicación en la resolución de situaciones problemáticas del contexto, desarrollando el cálculo, la argumentación matemática y la autonomía en el aprendizaje.',
 2, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante B: énfasis en aplicación y argumentación matemática. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','1°',1,
 'Conjuntos numéricos y números naturales',
 'Noción de conjunto y los conjuntos numéricos (N, Z, Q, R: panorama). Los números naturales (N): lectura, escritura y valor posicional de números grandes. Operaciones y sus propiedades (conmutativa, asociativa, distributiva, elemento neutro). Orden y la recta numérica. Operaciones combinadas y jerarquía. Resolución de problemas del contexto productivo y social.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',1,
 'Los números enteros (Z)',
 'El conjunto de los números enteros: positivos, negativos y el cero. La recta numérica entera. Valor absoluto y números opuestos. Orden y comparación. Adición, sustracción, multiplicación y división de enteros (regla de signos). Operaciones combinadas con paréntesis. Situaciones de la vida real: temperaturas, altitudes/profundidades, deudas y haberes.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',1,
 'Divisibilidad: múltiplos, divisores, MCM y MCD',
 'Múltiplos y divisores de un número. Criterios de divisibilidad (2, 3, 5, 6, 9, 10, 11). Números primos y compuestos. Descomposición en factores primos. Mínimo común múltiplo (MCM) y máximo común divisor (MCD) por descomposición. Aplicaciones: simplificación, problemas de reparto, periodicidad y sincronización (ej. encuentros, ciclos productivos).',
 4, 6, 'Educación productiva', ''),
('Secundaria','Matemática','1°',1,
 'Potenciación y radicación',
 'Potenciación: base, exponente y potencia. Propiedades de las potencias (producto y cociente de igual base, potencia de potencia, exponente 0 y 1). Radicación como operación inversa: raíz cuadrada y cúbica exactas. Relación potencia-raíz. Notación y cálculo. Resolución de problemas con áreas, volúmenes y crecimiento en contextos reales.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El universo de los números"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=1 AND titulo='Conjuntos numéricos y números naturales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Partimos de situaciones reales donde se usan distintos números: la población de Bolivia (más de 11 millones), la temperatura bajo cero del altiplano, la mitad de una receta, el número pi. Los estudiantes clasifican estos números y conversan: ¿son todos del mismo tipo? Surgen los conjuntos numéricos. Recogemos sus ideas previas sobre los números naturales y sus usos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los CONJUNTOS NUMÉRICOS (N ⊂ Z ⊂ Q ⊂ R) con un esquema de inclusión. Profundizamos en los NATURALES (N): lectura, escritura y valor posicional de números grandes. Estudiamos las PROPIEDADES de la adición y la multiplicación (conmutativa, asociativa, distributiva, elemento neutro) y la jerarquía de las operaciones combinadas. Representamos el orden en la recta numérica. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'En grupos, los estudiantes elaboran un "mapa de los conjuntos numéricos" con ejemplos de cada uno tomados de la realidad boliviana (censos, precios, medidas). Resuelven una batería de operaciones combinadas aplicando la jerarquía y las propiedades, y crean dos problemas del contexto productivo (producción, comercio) que resuelven y verifican. Presentan sus mapas y problemas al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los conjuntos numéricos y los naturales? ¿Cómo lo aprendí? ¿Por qué es útil distinguir tipos de números? ¿Dónde uso las propiedades y la jerarquía de operaciones en la vida real? ¿Qué estrategia me ayudó a no equivocarme en las operaciones combinadas? Valoramos el orden y el rigor del pensamiento matemático. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden, perseverancia y rigor en el trabajo matemático y valora la utilidad de los números en la vida productiva y social.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los conjuntos numéricos y su relación de inclusión, y las propiedades de las operaciones con números naturales y la jerarquía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Clasifica números en sus conjuntos, resuelve operaciones combinadas aplicando la jerarquía y plantea y resuelve problemas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El universo de los números',
    'Estudio de los conjuntos numéricos y los naturales con un mapa de conjuntos y la resolución de operaciones y problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Más allá del cero"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=1 AND titulo='Los números enteros (Z)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos situaciones reales con cantidades "bajo cero": la temperatura del altiplano en invierno (−8 °C), la profundidad de una mina respecto a la superficie, las deudas y los haberes de un negocio, los pisos de un edificio sobre y bajo el nivel de la calle. Los estudiantes representan estas cantidades y descubren la necesidad de los números negativos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos el conjunto de los ENTEROS (Z): positivos, negativos y cero, en la recta numérica. Estudiamos el VALOR ABSOLUTO y los OPUESTOS, y el orden y la comparación. Establecemos las reglas de las operaciones: adición y sustracción (con la recta y con reglas de signos), multiplicación y división (regla de signos), y las operaciones combinadas con paréntesis respetando la jerarquía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven una colección de operaciones con enteros y operaciones combinadas, y modelan con enteros situaciones reales (variaciones de temperatura, balance de ingresos y gastos, niveles). Cada estudiante crea un problema contextualizado que requiera sumar y restar enteros, lo resuelve y lo intercambia con un compañero para su verificación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números enteros? ¿Cómo lo aprendí? ¿Por qué necesitamos los números negativos? ¿Qué errores cometí con la regla de signos y cómo los corrijo? ¿Dónde modelo con enteros situaciones de mi entorno? Valoramos la matemática como lenguaje para describir la realidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y autocorrección en el cálculo con enteros y valora su utilidad para modelar situaciones reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el conjunto de los enteros, el valor absoluto, el orden y las reglas de las operaciones con su regla de signos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Opera con números enteros respetando la regla de signos y la jerarquía y modela y resuelve problemas del contexto con enteros.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Más allá del cero',
    'Estudio de los números enteros y sus operaciones modelando situaciones reales de temperatura, profundidad y economía.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los secretos de los números"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=1 AND titulo='Divisibilidad: múltiplos, divisores, MCM y MCD';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos situaciones de reparto y sincronización: "¿En cuántos grupos iguales podemos organizar a 36 estudiantes?", "Dos buses salen cada 12 y cada 18 minutos, ¿cada cuánto coinciden?". Los estudiantes exploran con divisiones y conteos y descubren la necesidad de los conceptos de divisor, múltiplo, MCD y MCM. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los MÚLTIPLOS y DIVISORES y los CRITERIOS DE DIVISIBILIDAD (2, 3, 5, 6, 9, 10, 11). Definimos los números PRIMOS y COMPUESTOS y la DESCOMPOSICIÓN en factores primos. Aprendemos a calcular el MCM y el MCD por descomposición, distinguiendo cuándo se usa cada uno (el MCD para repartir/simplificar, el MCM para sincronizar/periodicidad). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes aplican los criterios de divisibilidad y descomponen números en factores primos. Resuelven problemas reales de reparto (con MCD) y de sincronización o periodicidad de ciclos productivos (con MCM). Cada grupo crea y resuelve un problema del contexto que requiera MCM o MCD, justificando cuál usar, y lo presenta al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la divisibilidad, el MCM y el MCD? ¿Cómo lo aprendí? ¿Cómo decido si un problema se resuelve con MCM o con MCD? ¿Dónde veo estos conceptos en la vida (calendarios, producción, engranajes)? Valoramos la estructura y los patrones ocultos de los números. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra curiosidad y razonamiento riguroso ante los patrones de los números y colabora en la resolución de problemas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los múltiplos y divisores, los criterios de divisibilidad, los números primos y el cálculo del MCM y el MCD.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Descompone números en factores primos, calcula MCM y MCD y resuelve problemas de reparto y sincronización justificando el procedimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los secretos de los números',
    'Estudio de la divisibilidad, los primos, el MCM y el MCD aplicados a problemas de reparto y sincronización del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El poder de las potencias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=1 AND titulo='Potenciación y radicación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Exploramos crecimientos rápidos: si una célula se divide en 2 cada hora, ¿cuántas hay en 5 horas? Calculamos el área de un terreno cuadrado y el volumen de un depósito cúbico. Los estudiantes notan que multiplicar un número por sí mismo varias veces aparece en muchas situaciones y descubren la necesidad de una notación más corta: la potencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos la POTENCIACIÓN (base, exponente, potencia) y sus PROPIEDADES: producto y cociente de potencias de igual base, potencia de una potencia, y los casos del exponente 0 y 1. Presentamos la RADICACIÓN como operación inversa: la raíz cuadrada y cúbica exactas y su relación con las potencias. Practicamos la notación y el cálculo con ejemplos del entorno (áreas, volúmenes). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven ejercicios aplicando las propiedades de las potencias y calculan raíces exactas. Resuelven problemas reales con áreas de cuadrados, volúmenes de cubos y crecimientos. Cada grupo elabora un "formulario de potencias y raíces" con las propiedades y un ejemplo de cada una, y crea un problema de aplicación que resuelve y presenta. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la potenciación y la radicación? ¿Cómo lo aprendí? ¿Por qué las potencias simplifican el cálculo? ¿Qué propiedad me costó más y cómo la entendí? ¿Dónde aparecen potencias y raíces en la ciencia y la vida (áreas, volúmenes, crecimiento)? Valoramos la potencia como herramienta del pensamiento matemático. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y perseverancia al aplicar las propiedades de las potencias y valora su utilidad en la ciencia y la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la potenciación y sus propiedades y la radicación como operación inversa con raíces exactas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Aplica las propiedades de las potencias, calcula raíces exactas y resuelve problemas de áreas, volúmenes y crecimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder de las potencias',
    'Estudio de la potenciación, sus propiedades y la radicación aplicadas a áreas, volúmenes y crecimiento.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '1°' AND c.trimestre = 1;


-- ─────────── iteracion-3b-secundaria-matematica-1grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3b — Secundaria · Matemática · 1° Grado · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: números racionales (fracciones), decimales,
--   razones/proporciones/porcentaje e introducción al lenguaje algebraico.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','1°',2,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los números racionales, los decimales, la proporcionalidad y el lenguaje algebraico, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer el razonamiento, el cálculo y la modelización matemática.',
 1, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante A: énfasis en racionales, proporcionalidad y álgebra inicial. Verbo: Desarrollamos.'),
('Secundaria','Matemática','1°',2,1,
 'Aplicamos las operaciones con fracciones y decimales, la proporcionalidad y el porcentaje y el lenguaje algebraico en la resolución de situaciones del contexto, desarrollando el cálculo, la abstracción y la argumentación matemática con autonomía.',
 2, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante B: énfasis en aplicación y abstracción algebraica. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','1°',2,
 'Números racionales (Q): las fracciones',
 'El conjunto de los números racionales (Q). La fracción como parte de un todo, como cociente y como razón. Fracciones equivalentes, simplificación y amplificación. Comparación y orden de fracciones. Operaciones: adición y sustracción (con distinto denominador), multiplicación y división. Operaciones combinadas. Resolución de problemas del contexto (recetas, reparto, producción).',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',2,
 'Números decimales',
 'Los números decimales y su relación con las fracciones. Lectura, escritura y valor posicional (décimos, centésimos, milésimos). Orden y comparación. Operaciones: adición, sustracción, multiplicación y división de decimales. Conversión fracción↔decimal. Decimales exactos y periódicos. Redondeo y estimación. Aplicaciones: dinero, medidas, mediciones científicas.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',2,
 'Razones, proporciones y porcentaje',
 'La razón como comparación entre dos cantidades. La proporción y la propiedad fundamental. Magnitudes directamente e inversamente proporcionales. La regla de tres simple (directa e inversa) y compuesta (introducción). El porcentaje y sus aplicaciones: descuentos, recargos, interés simple, estadísticas. Resolución de problemas de la economía familiar, el comercio y la producción.',
 4, 6, 'Educación productiva', ''),
('Secundaria','Matemática','1°',2,
 'Introducción al lenguaje algebraico',
 'Del lenguaje común al lenguaje algebraico. La incógnita y las variables. Las expresiones algebraicas: términos, coeficientes y parte literal. El valor numérico de una expresión. Términos semejantes y su reducción. Traducción de enunciados a expresiones. Ecuaciones sencillas de primer grado (introducción). El álgebra como herramienta para generalizar y resolver problemas.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo de las fracciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=2 AND titulo='Números racionales (Q): las fracciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Partimos de situaciones reales con partes de un todo: una receta que pide 3/4 de taza, un terreno repartido entre herederos, un descuento de la mitad. Los estudiantes representan estas cantidades con gráficos y plantean: ¿cómo sumamos o comparamos fracciones con distinto denominador? Recuperamos lo trabajado en primaria y detectamos los conceptos a profundizar. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos el conjunto de los RACIONALES (Q) y la fracción como parte, cociente y razón. Estudiamos las fracciones EQUIVALENTES, la SIMPLIFICACIÓN y la amplificación, y la comparación y el orden. Sistematizamos las OPERACIONES: adición y sustracción con distinto denominador (MCM), multiplicación y división, y las operaciones combinadas respetando la jerarquía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven una colección de operaciones con fracciones y operaciones combinadas. Modelan y resuelven problemas reales con fracciones (recetas a escala, reparto de tierras, producción) y crean un problema del contexto que requiera al menos dos operaciones con fracciones, lo resuelven y lo verifican con un compañero. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números racionales y las fracciones? ¿Cómo lo aprendí? ¿Por qué necesito el MCM para sumar fracciones? ¿En qué situaciones de mi vida y mi comunidad uso fracciones? ¿Qué error frecuente debo cuidar? Valoramos la fracción como herramienta para repartir y medir con justicia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden y perseverancia en el cálculo con fracciones y valora su utilidad en el reparto y la medición de la vida productiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el conjunto de los racionales, las fracciones equivalentes y las operaciones con fracciones de distinto denominador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Opera con fracciones (las cuatro operaciones y combinadas), simplifica y resuelve problemas del contexto con fracciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de las fracciones',
    'Estudio de los racionales y las operaciones con fracciones aplicadas a problemas de reparto, recetas y producción.',
    'productiva', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La precisión de los decimales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=2 AND titulo='Números decimales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos números decimales del entorno: precios (Bs. 12,50), medidas (1,75 m), datos científicos (la masa de un objeto). Los estudiantes los leen, comparan y los relacionan con fracciones (0,5 = 1/2). Plantean: ¿cómo operamos con decimales y cómo los convertimos en fracciones? Recogemos lo que ya saben y lo que falta profundizar. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Estudiamos los NÚMEROS DECIMALES y su relación con las fracciones, el valor posicional (décimos, centésimos, milésimos) y el orden. Sistematizamos las OPERACIONES: adición y sustracción (alineando la coma), multiplicación y división de decimales. Aprendemos la CONVERSIÓN fracción↔decimal, los decimales exactos y periódicos, y el redondeo y la estimación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven operaciones con decimales y conversiones fracción↔decimal. Resuelven problemas reales que combinan decimales y fracciones (presupuestos, medidas, conversiones de moneda). Cada grupo elabora una "guía de decimales" con las reglas y un problema del contexto que resuelve, estimando antes para verificar. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los decimales y su relación con las fracciones? ¿Cómo lo aprendí? ¿Por qué la estimación me ayuda a controlar mis resultados? ¿Dónde uso decimales en la vida (dinero, medidas, ciencia)? Valoramos la precisión y el cuidado en el cálculo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión, orden y autocontrol en el cálculo con decimales y valora su utilidad en el dinero, las medidas y la ciencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los números decimales, su valor posicional, su relación con las fracciones y las operaciones y conversiones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Opera con decimales, convierte entre fracción y decimal, estima resultados y resuelve problemas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La precisión de los decimales',
    'Estudio de los decimales, sus operaciones y la conversión con fracciones aplicados a dinero, medidas y ciencia.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Proporciones y porcentajes en la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=2 AND titulo='Razones, proporciones y porcentaje';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos situaciones de proporcionalidad del entorno: el precio por kilo, la receta para más comensales, un descuento del 20%, la velocidad. Los estudiantes identifican cuándo dos magnitudes "van juntas" (directa) o "al revés" (inversa) y plantean cómo resolverlas. Recogemos sus estrategias y la noción intuitiva de proporción. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos la RAZÓN y la PROPORCIÓN y su propiedad fundamental. Distinguimos las magnitudes DIRECTA e INVERSAMENTE proporcionales y aplicamos la REGLA DE TRES simple (directa e inversa) e introducimos la compuesta. Estudiamos el PORCENTAJE y sus aplicaciones: descuentos, recargos, interés simple y estadísticas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven problemas de proporcionalidad directa e inversa con regla de tres y de porcentaje (descuentos, interés, estadísticas de salud o producción de Bolivia). Cada grupo elabora un "caso real" de la economía familiar o el comercio que requiera proporciones y porcentaje, lo resuelve y lo presenta justificando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las proporciones y el porcentaje? ¿Cómo lo aprendí? ¿Cómo distingo la proporcionalidad directa de la inversa? ¿Dónde aplico el porcentaje en la vida (compras, salud, datos)? Valoramos la proporcionalidad como herramienta para tomar decisiones informadas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra razonamiento crítico al aplicar la proporcionalidad y valora su utilidad para tomar decisiones en la vida económica y social.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la razón, la proporción, la proporcionalidad directa e inversa, la regla de tres y el porcentaje.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve problemas con regla de tres directa e inversa y calcula porcentajes en contextos reales justificando el procedimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Proporciones y porcentajes en la vida',
    'Estudio de la proporcionalidad, la regla de tres y el porcentaje aplicados a la economía, el comercio y las estadísticas.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El lenguaje del álgebra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=2 AND titulo='Introducción al lenguaje algebraico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos adivinanzas numéricas ("pienso un número, lo multiplico por 2 y le sumo 3, obtengo 11") y patrones (la cantidad de palitos para formar n cuadrados). Los estudiantes intentan describir lo desconocido y los patrones con palabras y notan que sería útil usar una letra para representar lo que no conocemos. Surge el lenguaje algebraico. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Aprendemos a pasar del LENGUAJE COMÚN al ALGEBRAICO usando variables e incógnitas. Conocemos las EXPRESIONES ALGEBRAICAS: términos, coeficientes y parte literal, y el VALOR NUMÉRICO de una expresión. Aprendemos a reconocer y reducir TÉRMINOS SEMEJANTES. Introducimos las ECUACIONES de primer grado sencillas como igualdades con una incógnita por resolver. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes traducen enunciados a expresiones algebraicas y calculan valores numéricos, reducen términos semejantes y resuelven ecuaciones sencillas de primer grado. Cada grupo crea una adivinanza o un problema del contexto que se modele con una expresión o ecuación, lo resuelve y reta a otro grupo a resolverlo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el lenguaje algebraico? ¿Cómo lo aprendí? ¿Por qué el álgebra nos ayuda a generalizar y resolver problemas? ¿Qué fue lo más difícil de traducir del lenguaje común al algebraico? Valoramos el álgebra como un lenguaje poderoso del pensamiento matemático y base de la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra abstracción, perseverancia y gusto por el razonamiento al trabajar con el lenguaje algebraico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las expresiones algebraicas, sus elementos, el valor numérico, los términos semejantes y la ecuación de primer grado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Traduce enunciados a expresiones algebraicas, calcula valores numéricos, reduce términos semejantes y resuelve ecuaciones sencillas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El lenguaje del álgebra',
    'Introducción al lenguaje algebraico: expresiones, valor numérico, términos semejantes y ecuaciones sencillas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '1°' AND c.trimestre = 2;


-- ─────────── iteracion-3c-secundaria-matematica-1grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3c — Secundaria · Matemática · 1° Grado · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: ecuaciones de primer grado, geometría (ángulos y
--   polígonos), perímetros y áreas, y estadística y probabilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','1°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante la resolución de ecuaciones de primer grado, el estudio de la geometría plana y la estadística, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer el razonamiento, la modelización y la interpretación de datos.',
 1, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante A: énfasis en álgebra, geometría y estadística. Verbo: Desarrollamos.'),
('Secundaria','Matemática','1°',3,1,
 'Aplicamos la resolución de ecuaciones de primer grado, el cálculo de perímetros y áreas y la organización e interpretación de datos estadísticos en situaciones del contexto, desarrollando el cálculo, el razonamiento geométrico y el análisis de la información con autonomía.',
 2, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante B: énfasis en aplicación geométrica y análisis de datos. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','1°',3,
 'Ecuaciones de primer grado con una incógnita',
 'La igualdad y la ecuación. Elementos de una ecuación. Las propiedades de la igualdad (transposición de términos). Resolución de ecuaciones de primer grado con una incógnita (con paréntesis y denominadores sencillos). Verificación de la solución. Planteo y resolución de problemas del contexto mediante ecuaciones (modelización algebraica).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','1°',3,
 'Geometría: ángulos, triángulos y polígonos',
 'Elementos geométricos: punto, recta, semirrecta, segmento, plano. Rectas paralelas, perpendiculares y secantes. Ángulos: clasificación, complementarios y suplementarios; ángulos entre paralelas. Triángulos: clasificación y propiedades (suma de ángulos interiores = 180°). Polígonos: elementos, clasificación y suma de ángulos interiores. Construcciones con regla, compás y transportador.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',3,
 'Perímetros y áreas de figuras planas',
 'El perímetro de polígonos y la longitud de la circunferencia (número pi). El área de triángulos, cuadriláteros (cuadrado, rectángulo, paralelogramo, rombo, trapecio) y del círculo. Áreas de figuras compuestas (descomposición). Unidades de superficie y conversiones. Resolución de problemas de medición de terrenos, construcciones y producción del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','1°',3,
 'Estadística y probabilidad',
 'La estadística: población y muestra, variables. Recolección y organización de datos en tablas de frecuencia. Gráficos estadísticos (barras, líneas, circular, histograma). Medidas de tendencia central: media, mediana y moda. Interpretación crítica de la información. Introducción a la probabilidad: espacio muestral, sucesos y cálculo de probabilidades sencillas. Uso de datos del contexto boliviano.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Resolvemos lo desconocido"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Ecuaciones de primer grado con una incógnita';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Retomamos las adivinanzas numéricas y los problemas del trimestre anterior y los planteamos como igualdades con una incógnita ("un número más 5 es igual a 12"). Usamos una balanza (real o dibujada) para representar el equilibrio de una ecuación. Los estudiantes exploran cómo "despejar" la incógnita manteniendo el equilibrio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos la ECUACIÓN de primer grado con una incógnita y sus elementos. Estudiamos las PROPIEDADES de la igualdad y la transposición de términos para despejar. Resolvemos ecuaciones con paréntesis y denominadores sencillos, y VERIFICAMOS la solución sustituyendo. Aprendemos a PLANTEAR ecuaciones a partir de enunciados (modelización). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven una colección de ecuaciones de primer grado y verifican sus soluciones. Plantean y resuelven problemas del contexto (edades, precios, producción, repartos) mediante ecuaciones. Cada grupo crea un problema real que se modele con una ecuación, lo resuelve y reta a otro grupo a plantearlo y resolverlo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ecuaciones de primer grado? ¿Cómo lo aprendí? ¿Por qué verificar la solución es importante? ¿Cómo me ayuda el álgebra a resolver problemas de la vida? ¿Qué fue lo más difícil de plantear la ecuación? Valoramos el álgebra como herramienta para resolver lo desconocido. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor, perseverancia y verificación en la resolución de ecuaciones y valora el álgebra para resolver problemas reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la ecuación de primer grado, las propiedades de la igualdad y la transposición de términos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve y verifica ecuaciones de primer grado y plantea y resuelve problemas del contexto mediante ecuaciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Resolvemos lo desconocido',
    'Resolución de ecuaciones de primer grado con la analogía de la balanza y la modelización de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mundo de las formas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Geometría: ángulos, triángulos y polígonos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos formas geométricas en la arquitectura, los tejidos y la naturaleza de Bolivia (la Puerta del Sol, los aguayos, los panales). Los estudiantes identifican ángulos, triángulos y polígonos y miden ángulos con transportador. Plantean: ¿cuánto suman los ángulos de un triángulo? Lo comprueban recortando y juntando los tres ángulos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los ELEMENTOS geométricos (punto, recta, segmento, plano) y las rectas paralelas, perpendiculares y secantes. Estudiamos los ÁNGULOS (clasificación, complementarios, suplementarios, entre paralelas), los TRIÁNGULOS (clasificación y la suma de ángulos = 180°) y los POLÍGONOS (elementos, clasificación y suma de ángulos interiores). Practicamos CONSTRUCCIONES con regla, compás y transportador. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven ejercicios de cálculo de ángulos (en triángulos, polígonos y entre paralelas) y construyen con instrumentos triángulos y polígonos dados. Cada grupo diseña una figura o un motivo geométrico inspirado en el arte boliviano usando las propiedades estudiadas, e identifica los ángulos y polígonos que lo componen. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ángulos, triángulos y polígonos? ¿Cómo lo aprendí? ¿Cómo compruebo que los ángulos de un triángulo suman 180°? ¿Dónde veo geometría en el arte y la arquitectura de Bolivia? Valoramos la geometría como lenguaje de las formas y la cultura. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y aprecio por la geometría presente en el arte y la cultura boliviana y trabaja con cuidado los instrumentos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los elementos geométricos, la clasificación y propiedades de los ángulos, triángulos y polígonos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula ángulos aplicando las propiedades y construye triángulos y polígonos con regla, compás y transportador.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de las formas',
    'Estudio de ángulos, triángulos y polígonos y sus propiedades con construcciones inspiradas en el arte boliviano.',
    'investigativa', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Medimos el espacio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Perímetros y áreas de figuras planas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos situaciones reales: cuánto alambre se necesita para cercar un terreno (perímetro) y cuánta superficie tiene para sembrar (área). Los estudiantes miden espacios reales del colegio y estiman su perímetro y área. Plantean: ¿cómo calculamos el área de figuras que no son cuadrados? Surge la necesidad de las fórmulas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el PERÍMETRO de polígonos y la longitud de la CIRCUNFERENCIA (con el número pi). Deducimos y aplicamos las fórmulas del ÁREA del triángulo, los cuadriláteros (cuadrado, rectángulo, paralelogramo, rombo, trapecio) y el CÍRCULO. Aprendemos a calcular áreas de FIGURAS COMPUESTAS por descomposición y las UNIDADES de superficie y sus conversiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan perímetros y áreas de figuras simples y compuestas, y resuelven problemas reales de medición (terrenos, ambientes, materiales de construcción, producción agrícola). Cada grupo realiza un "proyecto de medición": calcular el área y el perímetro de un espacio del colegio o un terreno y estimar materiales o costos, y presenta sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los perímetros y las áreas? ¿Cómo lo aprendí midiendo? ¿En qué se diferencian el perímetro y el área y cuándo uso cada uno? ¿Dónde aplico esto en la construcción y la agricultura? Valoramos la geometría como herramienta para el trabajo productivo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y sentido práctico al medir y calcular, y valora la geometría aplicada al trabajo productivo de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el perímetro y el área de las figuras planas, del círculo y de figuras compuestas y las unidades de superficie.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula perímetros y áreas de figuras simples y compuestas y resuelve problemas de medición del contexto productivo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medimos el espacio',
    'Cálculo de perímetros y áreas de figuras planas y compuestas con un proyecto de medición de espacios reales.',
    'productiva', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leemos la realidad con datos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°'
      AND trimestre=3 AND titulo='Estadística y probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos gráficos estadísticos reales de periódicos o del INE sobre Bolivia (población, producción, deportes). Los estudiantes los interpretan: ¿qué muestra?, ¿cuál es el mayor dato?, ¿se entiende bien? Plantean una pregunta de interés del curso para investigar y deciden cómo recoger los datos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Estudiamos la ESTADÍSTICA: población y muestra, variables, y la organización de datos en TABLAS DE FRECUENCIA. Conocemos los GRÁFICOS (barras, líneas, circular, histograma) y cuándo usar cada uno. Calculamos las MEDIDAS DE TENDENCIA CENTRAL (media, mediana y moda) e interpretamos su significado. Introducimos la PROBABILIDAD: espacio muestral, sucesos y cálculo de probabilidades sencillas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Cada grupo realiza una investigación estadística completa: recoge datos con una encuesta, los organiza en una tabla de frecuencia, construye un gráfico adecuado, calcula la media, la mediana y la moda y redacta conclusiones. Realizan también un experimento de probabilidad (dado, moneda) y calculan probabilidades. Presentan su informe estadístico al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la estadística y la probabilidad? ¿Cómo lo aprendí investigando? ¿Por qué es importante leer críticamente los gráficos y datos? ¿Cómo me ayuda la estadística a entender la realidad de mi comunidad y el país? Valoramos los datos como herramienta para decidir y para no dejarnos engañar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra honestidad en el manejo de datos y pensamiento crítico al interpretar la información estadística de su entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la organización de datos, los gráficos, las medidas de tendencia central y las nociones básicas de probabilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Realiza una investigación estadística (datos, tablas, gráficos y medidas), la interpreta y calcula probabilidades sencillas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leemos la realidad con datos',
    'Investigación estadística completa (datos, tablas, gráficos, medidas) y probabilidad con datos del contexto boliviano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '1°' AND c.trimestre = 3;


-- ─────────── iteracion-3d-secundaria-comunicacion-1grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3d — Secundaria · Comunicación y Lenguajes · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: comunicación y lenguas de Bolivia, texto narrativo,
--   la oración y las clases de palabras, comprensión lectora y ortografía.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio del proceso de la comunicación y la diversidad lingüística de Bolivia, la comprensión y producción de textos narrativos y la reflexión sobre la oración y la ortografía, para fortalecer la comunicación, el pensamiento crítico y la identidad plurilingüe.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en comunicación, narrativa y reflexión lingüística. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','1°',1,1,
 'Comprendemos y producimos textos narrativos, analizamos la estructura de la oración y aplicamos las normas de ortografía, valorando la diversidad lingüística del Estado Plurinacional, para comunicarnos con claridad y corrección en la vida escolar y comunitaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y corrección lingüística. Verbo: Comprendemos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',1,
 'La comunicación y las lenguas de Bolivia',
 'El proceso de la comunicación: emisor, receptor, mensaje, código, canal y contexto. Las funciones del lenguaje. Lengua, habla y norma. La comunicación verbal y no verbal. La diversidad lingüística de Bolivia: el castellano y los 36 idiomas oficiales (CPE 2009). El plurilingüismo como riqueza. Las variedades del castellano boliviano. El respeto y la valoración de las lenguas originarias.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',1,
 'El texto narrativo: cuento, mito y leyenda',
 'La narración como tipo textual. Los elementos del texto narrativo: narrador (tipos), personajes, espacio, tiempo y trama (inicio, nudo, desenlace). El cuento, el mito y la leyenda: características y diferencias. La narrativa de la tradición oral boliviana. La comprensión lectora de textos narrativos. La producción de un texto narrativo propio.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',1,
 'La oración y las clases de palabras',
 'La oración: estructura, sujeto y predicado con sus núcleos. Las clases de palabras: sustantivo, adjetivo, artículo, pronombre, verbo, adverbio, preposición y conjunción. La concordancia. Los complementos básicos (nociones). La oración según la actitud del hablante (enunciativa, interrogativa, exclamativa, imperativa). La gramática como herramienta para comunicar con precisión.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',1,
 'Comprensión lectora y ortografía',
 'Estrategias de comprensión lectora: antes, durante y después de leer; idea principal e ideas secundarias; inferencias; vocabulario en contexto. Tipos de textos y propósitos. Ortografía: reglas de acentuación (palabras agudas, graves, esdrújulas y sobresdrújulas), el hiato y el diptongo, la tilde diacrítica. Los signos de puntuación. La corrección como cuidado de la comunicación escrita.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Somos un país plurilingüe"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='La comunicación y las lenguas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos situaciones comunicativas cotidianas (una conversación, un mensaje de celular, un afiche, un gesto) e identificamos quién comunica, a quién, qué y cómo. Conversamos sobre las lenguas que se hablan en nuestras familias y comunidades. Los estudiantes comparten palabras y saludos en lenguas originarias y reflexionamos sobre la riqueza lingüística de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el PROCESO DE LA COMUNICACIÓN (emisor, receptor, mensaje, código, canal, contexto) y las FUNCIONES del lenguaje. Distinguimos lengua, habla y norma, y la comunicación verbal y no verbal. Estudiamos la DIVERSIDAD LINGÜÍSTICA de Bolivia: el castellano y los 36 idiomas oficiales (CPE 2009), el plurilingüismo como riqueza y las variedades del castellano boliviano. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan distintos actos comunicativos identificando sus elementos y la función del lenguaje predominante. Investigan una lengua originaria de Bolivia (dónde se habla, algunas palabras, su situación actual) y elaboran un mapa lingüístico o una infografía sobre el plurilingüismo. Presentan sus trabajos al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación y las lenguas de Bolivia? ¿Cómo lo aprendí? ¿Por qué el plurilingüismo es una riqueza? ¿Cómo puedo valorar y respetar las lenguas originarias? ¿Qué función del lenguaje uso más? Valoramos nuestra identidad plurilingüe como parte del Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la diversidad lingüística de Bolivia y el plurilingüismo como riqueza cultural y respeta las lenguas originarias.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el proceso de la comunicación, las funciones del lenguaje y la diversidad lingüística del Estado Plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza actos comunicativos identificando sus elementos e investiga y presenta la diversidad lingüística de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos un país plurilingüe',
    'Estudio del proceso de la comunicación y la diversidad lingüística de Bolivia con una infografía del plurilingüismo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Narradores de nuestra tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='El texto narrativo: cuento, mito y leyenda';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un cuento, un mito y una leyenda de la tradición boliviana (por ejemplo, una leyenda del lago Titicaca y un mito de origen). Los estudiantes comparan: ¿qué tienen en común?, ¿en qué se diferencian?, ¿qué explica cada uno? Identifican personajes, lugares y la secuencia de los hechos. Conversamos sobre las narraciones que se cuentan en sus comunidades. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO NARRATIVO y sus elementos: el NARRADOR y sus tipos (primera/tercera persona, omnisciente, testigo), los PERSONAJES, el ESPACIO, el TIEMPO y la TRAMA (inicio, nudo, desenlace). Distinguimos el CUENTO, el MITO y la LEYENDA por sus características y propósitos. Reconocemos la riqueza de la narrativa oral boliviana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante produce un texto narrativo propio (un cuento o una leyenda) siguiendo el proceso de planificación, escritura y revisión, cuidando el narrador, los personajes, el espacio, el tiempo y la trama. Comparten sus textos en una "antología narrativa del curso" y, si recogieron una narración oral de su familia, la incluyen. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto narrativo y sus elementos? ¿Cómo lo aprendí? ¿En qué se diferencian el cuento, el mito y la leyenda? ¿Qué descubrí al crear mi propia narración? ¿Por qué es importante conservar las narraciones de nuestros pueblos? Valoramos la literatura y la tradición oral boliviana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura y la tradición oral boliviana y disfruta de la lectura y la creación de textos narrativos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los elementos del texto narrativo y distingue el cuento, el mito y la leyenda por sus características.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Comprende textos narrativos analizando sus elementos y produce un texto narrativo propio con estructura completa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Narradores de nuestra tierra',
    'Lectura y producción de textos narrativos (cuento, mito, leyenda) con una antología narrativa del curso.',
    'creativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El taller de la oración"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='La oración y las clases de palabras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos oraciones de los textos narrativos leídos y las analizamos: ¿de quién se habla?, ¿qué se dice? Los estudiantes identifican palabras que nombran, describen, indican acciones. Comparan oraciones que afirman, preguntan, exclaman u ordenan. Recogemos lo que ya saben de gramática y detectamos lo que se profundizará. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos la ORACIÓN: el SUJETO y el PREDICADO con sus núcleos, y nociones de complementos. Sistematizamos las CLASES DE PALABRAS (sustantivo, adjetivo, artículo, pronombre, verbo, adverbio, preposición, conjunción) y la CONCORDANCIA. Clasificamos la oración según la actitud del hablante (enunciativa, interrogativa, exclamativa, imperativa). Vemos la gramática como herramienta para comunicar con precisión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan oraciones identificando sujeto, predicado, núcleos y clases de palabras, y clasifican oraciones según la actitud del hablante. Cada estudiante escribe un breve texto y analiza gramaticalmente tres de sus oraciones. En grupos elaboran un "mural gramatical" con ejemplos de cada clase de palabra. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración y las clases de palabras? ¿Cómo lo aprendí? ¿Cómo me ayuda conocer la gramática a escribir mejor? ¿Qué clase de palabra me cuesta más reconocer? Valoramos la reflexión sobre la lengua como medio para comunicarnos con claridad y precisión. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la reflexión gramatical como medio para comunicarse con claridad y muestra cuidado al escribir y revisar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura de la oración, las clases de palabras, la concordancia y la oración según la actitud del hablante.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza oraciones identificando sus elementos y clases de palabras y aplica la gramática en la producción de textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de la oración',
    'Análisis de la oración y las clases de palabras aplicado a la producción de textos con un mural gramatical.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Lectores y escritores competentes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=1 AND titulo='Comprensión lectora y ortografía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto de mediana extensión y los estudiantes aplican estrategias espontáneas para comprenderlo. Comparamos qué subrayó cada uno como idea principal. Revisamos un texto con errores de acentuación y puntuación y detectamos los problemas. Conversamos sobre qué hace que un texto se entienda y se lea con facilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las ESTRATEGIAS de comprensión lectora (antes, durante y después; idea principal y secundarias; inferencias; vocabulario en contexto) y los tipos de texto y propósitos. Estudiamos la ORTOGRAFÍA: las reglas de ACENTUACIÓN (agudas, graves, esdrújulas y sobresdrújulas), el hiato y el diptongo, la tilde diacrítica, y los SIGNOS DE PUNTUACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen un texto y elaboran un organizador gráfico con la idea principal, las secundarias y un resumen, respondiendo preguntas literales e inferenciales. Luego escriben un texto propio y lo revisan aplicando las reglas de acentuación y puntuación, y corrigen un texto con errores. Intercambian para una corrección entre pares. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comprensión lectora y la ortografía? ¿Cómo lo aprendí? ¿Qué estrategia de lectura me resulta más útil? ¿Qué regla de acentuación debo practicar más? ¿Por qué escribir correctamente ayuda a que me entiendan? Valoramos la lectura y la escritura cuidada como herramientas para la vida y el estudio. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la lectura comprensiva y la corrección ortográfica como medios para aprender y comunicarse, y revisa sus textos con cuidado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las estrategias de comprensión lectora y las reglas de acentuación, la tilde diacrítica y la puntuación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Aplica estrategias de comprensión lectora y las normas de acentuación y puntuación al leer, escribir y revisar textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lectores y escritores competentes',
    'Estrategias de comprensión lectora y normas de acentuación y puntuación aplicadas a la lectura y producción de textos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '1°' AND c.trimestre = 1;


-- ─────────── iteracion-3e-secundaria-comunicacion-1grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3e — Secundaria · Comunicación y Lenguajes · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: texto descriptivo, texto expositivo, la poesía
--   y el lenguaje literario, y el verbo y la oración.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',2,1,
 'Desarrollamos las capacidades comunicativas mediante la comprensión y producción de textos descriptivos y expositivos, la apreciación de la poesía y la reflexión sobre el verbo y la oración, para fortalecer la expresión escrita, el pensamiento y la sensibilidad estética.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en descripción, exposición y poesía. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','1°',2,1,
 'Producimos textos descriptivos y expositivos, analizamos los recursos de la poesía y aplicamos el uso del verbo y la estructura de la oración, valorando la lengua como medio de expresión, conocimiento y creación literaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y análisis literario. Verbo: Producimos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',2,
 'El texto descriptivo',
 'La descripción como tipo textual. La descripción objetiva (técnica) y subjetiva (literaria). La descripción de personas (retrato, prosopografía y etopeya), lugares (topografía) y objetos. El orden de la descripción. La adjetivación y el lenguaje sensorial. La comprensión y producción de textos descriptivos del entorno boliviano.',
 1, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',2,
 'El texto expositivo',
 'El texto expositivo como texto para informar y explicar. Su estructura: introducción, desarrollo y conclusión. La organización de la información: descripción, secuencia, comparación, causa-efecto, problema-solución. La idea principal y las secundarias. Los conectores y los organizadores gráficos. La comprensión y producción de textos expositivos sobre temas del contexto.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',2,
 'La poesía y el lenguaje literario',
 'El género lírico y la poesía como expresión de sentimientos. El verso, la estrofa y el poema. La rima (consonante y asonante), el ritmo y la métrica (nociones). Las figuras literarias: metáfora, símil, personificación, hipérbole, anáfora. El lenguaje connotativo. La poesía boliviana (Adela Zamudio, Franz Tamayo, Óscar Alfaro). La lectura expresiva y la creación de poemas.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',2,
 'El verbo y la oración',
 'El verbo: raíz y desinencia; persona, número, tiempo y modo. La conjugación regular (modo indicativo y nociones de subjuntivo e imperativo). Las formas no personales (infinitivo, gerundio, participio). La oración simple y la noción de oración compuesta. La concordancia sujeto-verbo. El uso correcto de los tiempos verbales en la narración y la descripción.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Pintar con palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='El texto descriptivo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos dos descripciones del mismo paisaje boliviano: una técnica (datos objetivos) y una literaria (con sensaciones y emociones). Los estudiantes comparan y descubren las diferencias. Describen oralmente un objeto o lugar para que los demás lo adivinen, notando qué detalles ayudan a "ver" lo descrito. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO DESCRIPTIVO: la descripción OBJETIVA (técnica) y SUBJETIVA (literaria). Conocemos la descripción de PERSONAS (retrato: prosopografía y etopeya), LUGARES (topografía) y OBJETOS, y el ORDEN de la descripción. Analizamos el papel de la ADJETIVACIÓN y el LENGUAJE SENSORIAL para lograr una descripción vívida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante produce dos descripciones de un mismo referente del entorno boliviano (un paisaje, una persona, un objeto cultural): una objetiva y una literaria, cuidando el orden, la adjetivación y el lenguaje sensorial. Revisa y mejora sus textos y los comparte en una galería descriptiva del curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto descriptivo? ¿Cómo lo aprendí? ¿En qué se diferencian la descripción objetiva y la literaria? ¿Cómo logro que el lector "vea" lo que describo? Valoramos la descripción como recurso para observar y expresar con detalle nuestro entorno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la descripción como medio de observación y expresión y muestra cuidado y creatividad al producir y revisar sus textos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el texto descriptivo, sus tipos (objetivo y literario) y el papel de la adjetivación y el lenguaje sensorial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce descripciones objetivas y literarias con orden, adjetivación y lenguaje sensorial sobre referentes del entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pintar con palabras',
    'Comprensión y producción de descripciones objetivas y literarias del entorno boliviano con una galería descriptiva.',
    'creativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Explicar para comprender"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='El texto expositivo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto expositivo sobre un tema de interés (la biodiversidad de Bolivia, una efeméride). Los estudiantes identifican qué información da y cómo está organizada. Comparan un texto bien organizado con uno desordenado y descubren la importancia de la estructura y los conectores. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO EXPOSITIVO: su propósito de informar y explicar y su ESTRUCTURA (introducción, desarrollo, conclusión). Conocemos las formas de ORGANIZAR la información (descripción, secuencia, comparación, causa-efecto, problema-solución), la idea principal y las secundarias, los CONECTORES y los organizadores gráficos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante investiga un tema del contexto (cultural, natural o social de Bolivia) y produce un texto expositivo con introducción, desarrollo y conclusión, usando una forma de organización clara, conectores y un organizador gráfico previo. Revisan entre pares la claridad y la organización, y arman una "revista expositiva" del curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto expositivo? ¿Cómo lo aprendí? ¿Cómo organizo la información para que se entienda? ¿Qué conectores me ayudan más? ¿Dónde uso textos expositivos en el estudio? Valoramos la exposición clara como herramienta para aprender y compartir conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el texto expositivo como medio para informar y aprender y trabaja con rigor y honestidad en la investigación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del texto expositivo, las formas de organización de la información y el uso de conectores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un tema y produce un texto expositivo bien estructurado, con organización clara y conectores adecuados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Explicar para comprender',
    'Investigación y producción de textos expositivos bien estructurados sobre temas del contexto, en una revista del curso.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El taller de poesía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='La poesía y el lenguaje literario';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta poemas de autores bolivianos (Adela Zamudio, Óscar Alfaro) y populares. Los estudiantes comparten qué sienten y qué imágenes les evocan, e identifican expresiones que "no se entienden literalmente". Buscan las palabras que riman y el ritmo. Despertamos la sensibilidad por el lenguaje poético. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el GÉNERO LÍRICO y la poesía: el VERSO, la ESTROFA y el poema; la RIMA (consonante y asonante), el RITMO y nociones de MÉTRICA. Analizamos las FIGURAS LITERARIAS (metáfora, símil, personificación, hipérbole, anáfora) y el LENGUAJE CONNOTATIVO. Conocemos referentes de la POESÍA BOLIVIANA y su valor cultural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante analiza un poema boliviano (tema, figuras, rima) y crea un poema propio (de al menos dos estrofas) sobre la naturaleza, la identidad o un sentimiento, usando al menos tres figuras literarias. Realizamos un recital poético y reunimos las creaciones en un poemario del curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la poesía y el lenguaje literario? ¿Cómo lo aprendí? ¿Qué figura literaria me gustó más usar? ¿Cómo me sentí al leer mi poema en voz alta? Valoramos la poesía como expresión estética y parte de la identidad cultural boliviana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Disfruta de la poesía como expresión estética y valora la poesía boliviana y las creaciones propias y de sus compañeros.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género lírico, el verso, la estrofa, la rima y las figuras literarias y el lenguaje connotativo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un poema reconociendo sus recursos y crea un poema propio con figuras literarias y lo lee de forma expresiva.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El taller de poesía',
    'Análisis de poesía boliviana y creación de poemas con figuras literarias, cerrando con un recital y un poemario.',
    'creativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El verbo en acción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=2 AND titulo='El verbo y la oración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos un texto narrativo y otro descriptivo y observamos los verbos: ¿en qué tiempo están?, ¿por qué? Los estudiantes notan que la narración usa el pasado y la descripción el presente. Transforman un fragmento de un tiempo a otro y observan cómo cambia el sentido. Recogemos lo que saben del verbo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el VERBO: raíz y desinencia; persona, número, TIEMPO y MODO. Conocemos la CONJUGACIÓN regular (modo indicativo y nociones de subjuntivo e imperativo) y las FORMAS NO PERSONALES (infinitivo, gerundio, participio). Repasamos la oración simple e introducimos la ORACIÓN COMPUESTA, y la CONCORDANCIA sujeto-verbo y el uso correcto de los tiempos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes conjugan verbos en distintos tiempos y modos, identifican formas no personales y corrigen errores de concordancia y de uso de los tiempos en textos. Cada estudiante reescribe un texto propio cuidando la coherencia verbal, y en grupos elaboran un "cuadro de la conjugación" con ejemplos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el verbo y la oración? ¿Cómo lo aprendí? ¿Por qué es importante usar bien los tiempos verbales al narrar y describir? ¿Qué error de concordancia debo cuidar? Valoramos el conocimiento del verbo para escribir con coherencia y precisión. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el uso correcto del verbo y la oración para comunicarse con coherencia y revisa sus textos con cuidado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el verbo (persona, número, tiempo, modo), la conjugación, las formas no personales y la concordancia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Conjuga verbos, identifica formas no personales y aplica la concordancia y el uso correcto de los tiempos en sus textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El verbo en acción',
    'Estudio del verbo, la conjugación y la concordancia aplicado a la coherencia verbal en la producción de textos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '1°' AND c.trimestre = 2;


-- ─────────── iteracion-3f-secundaria-comunicacion-1grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3f — Secundaria · Comunicación y Lenguajes · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: texto teatral, texto argumentativo y debate, los medios
--   de comunicación y el pensamiento crítico, y la literatura boliviana.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',3,1,
 'Desarrollamos las capacidades comunicativas mediante la dramatización de textos teatrales, la argumentación y el debate, la lectura crítica de los medios y la apreciación de la literatura boliviana, para fortalecer la expresión, el pensamiento crítico y la identidad cultural.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en teatro, argumentación y pensamiento crítico. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','1°',3,1,
 'Dramatizamos textos teatrales, producimos textos argumentativos y participamos en debates, analizamos críticamente los medios de comunicación y valoramos la literatura boliviana, para comunicarnos con criterio y sentido crítico al concluir el primer grado de secundaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en argumentación, lectura crítica y literatura. Verbo: Dramatizamos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','1°',3,
 'El texto teatral y la dramatización',
 'El género dramático: el texto teatral escrito para ser representado. Estructura: actos, escenas y cuadros. El diálogo, el monólogo, el aparte y las acotaciones. Los personajes y el conflicto dramático. Los elementos de la representación: voz, gesto, movimiento, escenografía y vestuario. La adaptación de una narración a guion teatral y su dramatización.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','1°',3,
 'El texto argumentativo y el debate',
 'La argumentación: defender una postura con razones. Estructura del texto argumentativo: tesis, argumentos, contraargumentos y conclusión. Los tipos de argumentos y los conectores argumentativos. La diferencia entre hecho y opinión. El debate: reglas, roles, escucha y réplica respetuosa. La producción de un texto de opinión y la participación en un debate.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',3,
 'Los medios de comunicación y el pensamiento crítico',
 'Los medios de comunicación: prensa, radio, televisión e internet/redes sociales. Los géneros periodísticos (noticia, crónica, entrevista, opinión). El propósito de los mensajes (informar, entretener, persuadir). La publicidad y sus estrategias. La información veraz frente a las noticias falsas: verificación de fuentes. El uso responsable de internet y las redes.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','1°',3,
 'Literatura boliviana',
 'La literatura boliviana y su valor cultural. Autores y obras representativos (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán). Los géneros en la literatura nacional. La literatura oral de los pueblos indígena originarios. La lectura, el comentario y la apreciación de textos literarios bolivianos. El fomento del hábito lector.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las tablas: hacemos teatro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='El texto teatral y la dramatización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta, repartiendo personajes, un fragmento de una obra teatral. Los estudiantes observan cómo se escribe (los nombres antes de cada parlamento, las acotaciones) y lo comparan con un cuento. Improvisan una escena breve con un conflicto sencillo y conversan sobre qué hace falta para representarla. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el GÉNERO DRAMÁTICO y el texto teatral: su estructura (ACTOS, ESCENAS, cuadros), el DIÁLOGO, el monólogo, el aparte y las ACOTACIONES. Analizamos los PERSONAJES y el CONFLICTO dramático, y los ELEMENTOS de la representación (voz, gesto, movimiento, escenografía, vestuario). Vemos cómo se adapta una narración a guion teatral. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes adaptan una leyenda o cuento boliviano a un breve guion teatral con diálogos y acotaciones, reparten los papeles, ensayan cuidando la voz, el gesto y el movimiento, y preparan una escenografía sencilla. Representan su obra ante el curso en una jornada teatral. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto teatral y la dramatización? ¿Cómo lo aprendí? ¿Qué fue más difícil: escribir el guion o representar? ¿Cómo trabajamos en equipo? ¿Cómo me sentí actuando? Valoramos el teatro como arte colectivo y medio de expresión cultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Participa con compromiso en el trabajo teatral en equipo, respeta los aportes de todos y valora el teatro como expresión cultural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género dramático, la estructura del texto teatral (actos, escenas, diálogo, acotaciones) y la representación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Adapta una narración a guion teatral con diálogos y acotaciones y participa en su dramatización ante el grupo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las tablas: hacemos teatro',
    'Adaptación de una narración boliviana a guion teatral y su dramatización en una jornada teatral del curso.',
    'creativa', 6, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El arte de argumentar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='El texto argumentativo y el debate';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Planteamos un tema polémico y cercano (el uso del celular en el colegio, el cuidado del medio ambiente). Los estudiantes dan su opinión y notamos que hay posturas distintas. Conversamos: ¿cómo convencemos con razones y no solo con "porque sí"? Distinguimos entre afirmaciones que son hechos y las que son opiniones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos el TEXTO ARGUMENTATIVO: la TESIS, los ARGUMENTOS, los CONTRAARGUMENTOS y la CONCLUSIÓN. Conocemos los tipos de argumentos (ejemplos, datos, autoridad, causa) y los CONECTORES argumentativos. Distinguimos HECHO de OPINIÓN. Aprendemos las reglas del DEBATE: roles, turnos, escucha activa y réplica respetuosa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante escribe un texto de opinión con tesis, argumentos, un contraargumento y conclusión, usando conectores. Organizamos un DEBATE sobre un tema de interés: la clase se divide en posturas, prepara sus argumentos y debate con respeto, con un moderador. Evaluamos entre pares la solidez de los argumentos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la argumentación y el debate? ¿Cómo lo aprendí? ¿Por qué es importante dar razones y escuchar otras posturas? ¿Cómo me sentí al defender mi opinión con respeto? Valoramos el diálogo argumentado como base de la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Defiende sus ideas con respeto, escucha las posturas diferentes y valora el diálogo argumentado en la convivencia democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del texto argumentativo, los tipos de argumentos, los conectores y las reglas del debate.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Produce un texto argumentativo estructurado y participa en un debate con argumentos sólidos y escucha respetuosa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de argumentar',
    'Producción de textos de opinión y un debate con argumentos y conectores sobre temas de interés del curso.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Lectores críticos de los medios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='Los medios de comunicación y el pensamiento crítico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos distintos mensajes: una noticia, un anuncio publicitario y una publicación de redes sociales. Los estudiantes identifican su propósito (informar, vender, emocionar) y discuten cuáles son confiables. Comentan cuántos mensajes reciben al día y si todos dicen la verdad. Despertamos la mirada crítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Estudiamos los MEDIOS de comunicación (prensa, radio, TV, internet/redes) y los GÉNEROS periodísticos (noticia, crónica, entrevista, opinión). Analizamos el PROPÓSITO de los mensajes y las estrategias de la PUBLICIDAD. Aprendemos a distinguir la información VERAZ de las NOTICIAS FALSAS y a VERIFICAR fuentes, y reflexionamos sobre el uso responsable de internet y las redes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan críticamente un mensaje real (noticia, anuncio o publicación) con una guía (emisor, propósito, hecho/opinión, fiabilidad). Luego producen su propio mensaje responsable: una noticia escolar veraz o una campaña sobre el uso crítico de las redes, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y el pensamiento crítico? ¿Cómo lo aprendí? ¿Cómo verifico si una noticia es verdadera? ¿Uso las redes de forma responsable? Valoramos el pensamiento crítico como herramienta para no dejarnos manipular y ser ciudadanos informados. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una actitud crítica y responsable frente a los mensajes de los medios y el uso de internet y las redes sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los medios y géneros periodísticos, el propósito de los mensajes, la publicidad y la verificación de la información.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente un mensaje de los medios y produce un mensaje propio responsable y veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lectores críticos de los medios',
    'Análisis crítico de mensajes de los medios y la publicidad y producción de un mensaje propio responsable.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Voces de la literatura boliviana"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°'
      AND trimestre=3 AND titulo='Literatura boliviana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos textos breves de autores bolivianos (un poema de Adela Zamudio, una fábula de Óscar Alfaro, un fragmento narrativo). Los estudiantes comparten qué les transmitió cada texto y qué saben de sus autores. Conversamos sobre la literatura oral de los pueblos y las historias que se cuentan en sus comunidades. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Conocemos la LITERATURA BOLIVIANA y su valor cultural: autores y obras representativos (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán) y los géneros en la literatura nacional. Valoramos la LITERATURA ORAL de los pueblos indígena originarios. Aprendemos a comentar y apreciar un texto literario (tema, recursos, mensaje). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan un autor o una obra de la literatura boliviana y preparan una presentación (vida, obra, un fragmento y por qué recomendarla). Cada estudiante escribe un comentario literario de un texto leído. Organizamos una "feria de la literatura boliviana" y un compromiso lector personal. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la literatura boliviana? ¿Cómo lo aprendí? ¿Qué autor u obra me gustó más y por qué? ¿Qué quiero seguir leyendo? Valoramos la literatura boliviana como parte de nuestra identidad y el hábito lector como fuente de disfrute y conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como patrimonio cultural y desarrolla el gusto y el hábito por la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Conoce autores y obras representativos de la literatura boliviana y la literatura oral de los pueblos originarios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga y presenta un autor u obra boliviana y elabora un comentario literario de un texto leído.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Voces de la literatura boliviana',
    'Estudio y apreciación de autores y obras de la literatura boliviana con una feria literaria y un comentario propio.',
    'cultural', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '1°' AND c.trimestre = 3;


-- ─────────── iteracion-3g-secundaria-biologiageografia-1grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3g — Secundaria · Biología-Geografía · 1° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: la biología y la célula, niveles de organización y
--   clasificación, la geografía y la representación de la Tierra, y la
--   estructura y dinámica de la Tierra.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','1°',1,1,
 'Desarrollamos la comprensión científica de la vida y del planeta mediante el estudio de la célula y los niveles de organización de los seres vivos, la geografía y la estructura de la Tierra, a través de la observación y la investigación, para fortalecer el pensamiento científico y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en célula, clasificación y estructura de la Tierra. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','1°',1,1,
 'Investigamos la estructura celular y la clasificación de los seres vivos, la representación de la Tierra y su dinámica interna, relacionando la biología y la geografía con la conservación de la vida y el territorio, para asumir una conciencia ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y conciencia ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','1°',1,
 'La biología y la célula',
 'La biología como ciencia de la vida y el método científico. Las características de los seres vivos. La célula como unidad de la vida (teoría celular). Tipos de célula: procariota y eucariota; célula animal y vegetal. Las partes de la célula y sus funciones (membrana, citoplasma, núcleo, organelos). El microscopio como instrumento de observación.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','1°',1,
 'Niveles de organización y clasificación de los seres vivos',
 'Los niveles de organización de la materia viva: célula, tejido, órgano, sistema, organismo. Población, comunidad y ecosistema (introducción). La clasificación de los seres vivos: los reinos (mónera, protista, hongos, plantas, animales). Criterios de clasificación. La biodiversidad de Bolivia como país megadiverso.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',1,
 'La geografía y la representación de la Tierra',
 'La geografía como ciencia del espacio y el territorio. La representación de la Tierra: el globo terráqueo y los mapas. Las líneas imaginarias: ecuador, meridianos y paralelos; latitud y longitud (coordenadas geográficas). Los husos horarios. Los tipos de mapas y la escala. La ubicación de Bolivia en el mundo y en América del Sur.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','1°',1,
 'La Tierra: estructura y dinámica',
 'El planeta Tierra: su origen y sus capas (geósfera: corteza, manto, núcleo). La litósfera y las placas tectónicas. La dinámica interna: terremotos y volcanes. La dinámica externa: la erosión y el modelado del relieve. Las formas del relieve (montañas, mesetas, llanuras, valles). El relieve de Bolivia y la cordillera de los Andes.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Exploradores de la célula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='La biología y la célula';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos seres vivos y no vivos del entorno y los comparamos: ¿qué hace que algo esté vivo? Si hay microscopio o lupas, observamos una muestra (catáfila de cebolla, agua de charco); si no, usamos imágenes y videos de células. Los estudiantes describen lo que ven y plantean preguntas sobre la unidad básica de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la BIOLOGÍA y el método científico, y las características de los SERES VIVOS. Conocemos la TEORÍA CELULAR y la CÉLULA como unidad de la vida. Distinguimos la célula PROCARIOTA de la EUCARIOTA y la célula ANIMAL de la VEGETAL, con sus partes y funciones (membrana, citoplasma, núcleo, organelos). Aprendemos el uso del MICROSCOPIO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran una maqueta o un esquema rotulado de la célula animal y vegetal, comparando sus partes y funciones en un cuadro. Si observaron muestras, dibujan lo visto al microscopio. Cada grupo explica una organela y su función. Presentan sus modelos en una "feria celular". (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biología y la célula? ¿Cómo lo aprendí? ¿En qué se diferencian la célula animal y la vegetal? ¿Por qué la célula es la unidad de la vida? Valoramos la ciencia como forma de comprender la vida y el método científico para investigar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra curiosidad científica y rigor en la observación y valora la vida y el método científico para comprenderla.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la teoría celular, los tipos de célula y las partes y funciones de la célula animal y vegetal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Observa o modela células, elabora esquemas rotulados y compara la célula animal y vegetal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores de la célula',
    'Estudio de la célula y sus tipos con observación o modelado y una feria celular comparando célula animal y vegetal.',
    'investigativa', 6, 'mixto', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El árbol de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='Niveles de organización y clasificación de los seres vivos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de la célula estudiada y preguntamos: ¿cómo se organiza un ser vivo completo? Los estudiantes ordenan tarjetas (célula, tejido, órgano, sistema, organismo). Observan imágenes de seres vivos muy distintos (una bacteria, un hongo, una planta, un animal) y proponen criterios para agruparlos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos los NIVELES DE ORGANIZACIÓN de la materia viva (célula → tejido → órgano → sistema → organismo) e introducimos población, comunidad y ecosistema. Conocemos la CLASIFICACIÓN de los seres vivos en REINOS (mónera, protista, hongos, plantas, animales) y sus criterios. Reconocemos a Bolivia como país MEGADIVERSO y su gran biodiversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de los niveles de organización con un ejemplo concreto. En grupos, construyen un "árbol de los reinos" clasificando seres vivos de Bolivia (la llama, el cóndor, un hongo, la quinua, una bacteria) con sus criterios. Cada grupo investiga una especie endémica boliviana y la ubica en su reino. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los niveles de organización y la clasificación de los seres vivos? ¿Cómo lo aprendí? ¿Por qué es útil clasificar la vida? ¿Qué significa que Bolivia sea megadiverso y por qué debemos cuidarlo? Valoramos la diversidad de la vida como patrimonio natural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad de Bolivia como patrimonio natural y asume una actitud de respeto y cuidado por la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los niveles de organización de los seres vivos y la clasificación en reinos con sus criterios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza los niveles de organización y clasifica seres vivos de Bolivia en sus reinos según criterios.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El árbol de la vida',
    'Estudio de los niveles de organización y la clasificación en reinos con un árbol de los reinos de la biodiversidad boliviana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cartógrafos del planeta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='La geografía y la representación de la Tierra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un globo terráqueo y distintos mapas. Los estudiantes localizan Bolivia y conversan: ¿cómo sabemos dónde queda un lugar exactamente? ¿por qué cuando aquí es de día en otro lugar es de noche? Buscan coordenadas de ciudades y notan la utilidad de las líneas imaginarias y los husos horarios. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la GEOGRAFÍA como ciencia del espacio. Conocemos la REPRESENTACIÓN de la Tierra (globo y mapas), las LÍNEAS IMAGINARIAS (ecuador, meridianos, paralelos) y las COORDENADAS GEOGRÁFICAS (latitud y longitud). Aprendemos los HUSOS HORARIOS, los tipos de MAPAS y la ESCALA. Ubicamos Bolivia en el mundo y en América del Sur. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes localizan lugares dados sus coordenadas y determinan las coordenadas de ciudades de Bolivia y el mundo. Resuelven problemas sencillos de husos horarios. Cada grupo elabora un mapa (de Bolivia o un continente) con su escala, leyenda y coordenadas, y lo presenta explicando cómo se lee. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía y la representación de la Tierra? ¿Cómo lo aprendí? ¿Para qué sirven las coordenadas y los mapas en la vida real (GPS, viajes)? ¿Cómo ubico mi país y mi región en el mundo? Valoramos la geografía como herramienta para conocer y cuidar el territorio. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la geografía como herramienta para conocer y cuidar el territorio y muestra precisión en el trabajo con mapas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la representación de la Tierra, las líneas imaginarias, las coordenadas geográficas, los husos horarios y la escala.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Localiza lugares con coordenadas, resuelve problemas de husos horarios y elabora un mapa con escala, leyenda y coordenadas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cartógrafos del planeta',
    'Estudio de la representación de la Tierra, las coordenadas y los husos horarios con la elaboración de un mapa con escala.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El planeta vivo y dinámico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='La Tierra: estructura y dinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de volcanes, terremotos y montañas, y conversamos sobre sismos que han ocurrido en Bolivia o la región. Los estudiantes plantean: ¿por qué tiembla la tierra?, ¿cómo se formaron los Andes? Con una manzana o un modelo, representamos las capas de la Tierra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la estructura de la TIERRA: las capas de la geósfera (corteza, manto, núcleo). Conocemos la LITÓSFERA y las PLACAS TECTÓNICAS, y la DINÁMICA INTERNA (terremotos y volcanes) y EXTERNA (erosión, modelado del relieve). Identificamos las FORMAS DEL RELIEVE (montañas, mesetas, llanuras, valles) y estudiamos el relieve de Bolivia y la cordillera de los Andes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un modelo o esquema de las capas de la Tierra y un perfil del relieve de Bolivia (de los Andes a los llanos). En grupos investigan un fenómeno (un volcán, un sismo) o una forma del relieve de Bolivia y explican su origen. Elaboran una guía sencilla de qué hacer ante un sismo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estructura y la dinámica de la Tierra? ¿Cómo lo aprendí? ¿Por qué ocurren los sismos y cómo se formó el relieve de Bolivia? ¿Cómo me preparo ante un sismo? Valoramos el conocimiento del planeta para vivir en armonía con la Madre Tierra y prevenir riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento del planeta para la prevención de riesgos y la convivencia armónica con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las capas de la Tierra, las placas tectónicas, la dinámica interna y externa y las formas del relieve de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Modela las capas de la Tierra y el relieve de Bolivia, investiga un fenómeno geológico y elabora una guía ante sismos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta vivo y dinámico',
    'Estudio de la estructura y dinámica de la Tierra y el relieve de Bolivia con modelos y una guía de prevención de sismos.',
    'investigativa', 6, 'mixto', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '1°' AND c.trimestre = 1;


-- ─────────── iteracion-3h-secundaria-biologiageografia-1grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3h — Secundaria · Biología-Geografía · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: las funciones vitales (nutrición y
--   relación/reproducción), la hidrósfera y la atmósfera, y los climas y
--   regiones geográficas de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','1°',2,1,
 'Desarrollamos la comprensión científica de la vida y del planeta mediante el estudio de las funciones vitales de los seres vivos, la hidrósfera y la atmósfera y los climas y regiones de Bolivia, para fortalecer el pensamiento científico y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en funciones vitales, agua/aire y climas. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','1°',2,1,
 'Investigamos las funciones de nutrición, relación y reproducción de los seres vivos, la dinámica del agua y la atmósfera y las regiones geográficas de Bolivia, relacionando la biología y la geografía con la conservación de la vida y el territorio.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y relación vida-territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','1°',2,
 'Las funciones vitales: la nutrición',
 'La nutrición como función vital. Seres autótrofos y heterótrofos. La fotosíntesis: proceso por el cual las plantas fabrican su alimento (luz, agua, CO₂, clorofila → glucosa + O₂). La respiración celular. La nutrición en animales: tipos de alimentación (herbívoros, carnívoros, omnívoros). La importancia de los productores en la naturaleza.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',2,
 'Las funciones vitales: relación y reproducción',
 'La función de relación: cómo los seres vivos responden a los estímulos del medio (irritabilidad, tropismos en plantas, sistema nervioso en animales). La función de reproducción: asexual (gemación, esporulación, vegetativa) y sexual (con gametos). Ovíparos, vivíparos y ovovivíparos. El ciclo de vida de los seres vivos. La continuidad de la vida.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',2,
 'La hidrósfera y la atmósfera',
 'La hidrósfera: el agua en el planeta (océanos, ríos, lagos, glaciares, aguas subterráneas). El ciclo del agua. La importancia y el cuidado del agua dulce. La atmósfera: sus capas y composición. El aire y su importancia para la vida. El tiempo atmosférico y los fenómenos (lluvia, viento, presión). La contaminación del agua y del aire.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','1°',2,
 'Climas y regiones geográficas de Bolivia',
 'Los factores del clima (latitud, altitud, relieve). Los elementos del clima (temperatura, precipitación, humedad). Los pisos ecológicos andinos. Las grandes regiones geográficas de Bolivia: Altiplano, Valles, Yungas, Llanos/Amazonía y Chaco; su clima, relieve, flora, fauna y producción. La relación entre el clima, el paisaje y las formas de vida.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La fábrica de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='Las funciones vitales: la nutrición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos una planta y preguntamos: ¿de dónde saca su alimento si no come como los animales? Comparamos cómo se nutre una planta y un animal. Si es posible, montamos un experimento de fotosíntesis (una planta al sol y otra en oscuridad) para observar en los días siguientes. Los estudiantes plantean hipótesis. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la NUTRICIÓN como función vital y la diferencia entre AUTÓTROFOS y HETERÓTROFOS. Explicamos la FOTOSÍNTESIS (luz + agua + CO₂ + clorofila → glucosa + oxígeno) y la RESPIRACIÓN CELULAR. Estudiamos la nutrición en los ANIMALES (herbívoros, carnívoros, omnívoros) y la importancia de los PRODUCTORES como base de la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de la fotosíntesis con sus elementos y productos, y registran el experimento si lo montaron. En grupos, clasifican seres vivos de Bolivia según su tipo de nutrición y explican por qué las plantas son la base de las cadenas alimentarias. Presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la nutrición de los seres vivos? ¿Cómo lo aprendí? ¿Por qué las plantas son la "fábrica de la vida"? ¿Qué relación hay entre la fotosíntesis y el aire que respiramos? Valoramos a las plantas y la importancia de cuidarlas para la vida del planeta. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora a las plantas como base de la vida y demuestra curiosidad científica e interés por el cuidado de la naturaleza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la nutrición autótrofa y heterótrofa, la fotosíntesis, la respiración celular y los tipos de alimentación animal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza la fotosíntesis, registra un experimento y clasifica seres vivos según su tipo de nutrición.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fábrica de la vida',
    'Estudio de la nutrición y la fotosíntesis con un experimento y la clasificación de seres vivos por su nutrición.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La vida se relaciona y se perpetúa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='Las funciones vitales: relación y reproducción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo una planta crece hacia la luz y cómo un animal reacciona ante un estímulo (ruido, contacto). Conversamos: ¿cómo "sienten" los seres vivos? Observamos imágenes de distintas formas de reproducción (una planta que rebrota de un esqueje, un ave con sus huevos, un mamífero con sus crías) y planteamos cómo se continúa la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la función de RELACIÓN: la irritabilidad, los tropismos en las plantas y el sistema nervioso en los animales. Estudiamos la función de REPRODUCCIÓN: ASEXUAL (gemación, esporulación, propagación vegetativa) y SEXUAL (unión de gametos). Distinguimos OVÍPAROS, VIVÍPAROS y OVOVIVÍPAROS y conocemos el CICLO DE VIDA y la continuidad de la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un cuadro comparativo de la reproducción asexual y sexual con ejemplos de Bolivia. En grupos investigan el ciclo de vida de un ser vivo (una planta, un insecto, un anfibio) y lo representan en un esquema. Cada grupo explica cómo se relaciona y se reproduce el ser vivo estudiado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones de relación y reproducción? ¿Cómo lo aprendí? ¿En qué se diferencian la reproducción asexual y la sexual? ¿Por qué la reproducción asegura la continuidad de la vida? Valoramos la vida como un proceso maravilloso que debemos respetar y cuidar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la vida y su continuidad y aborda con respeto y madurez el estudio de la reproducción de los seres vivos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las funciones de relación y reproducción de los seres vivos, sus tipos y los ciclos de vida.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Compara la reproducción asexual y sexual y representa el ciclo de vida de un ser vivo con ejemplos de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La vida se relaciona y se perpetúa',
    'Estudio de las funciones de relación y reproducción con cuadros comparativos y el ciclo de vida de un ser vivo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Agua y aire para la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='La hidrósfera y la atmósfera';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos la situación del agua en Bolivia: el deshielo de los glaciares, la desecación del lago Poopó, la contaminación de ríos. Los estudiantes conversan sobre de dónde viene el agua que consumen. Observamos el cielo y describimos el tiempo atmosférico del día y de la semana. Planteamos por qué el agua y el aire son vitales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la HIDRÓSFERA: el agua del planeta (océanos, ríos, lagos, glaciares, aguas subterráneas) y el CICLO DEL AGUA. Conocemos la importancia y el cuidado del agua dulce. Estudiamos la ATMÓSFERA: sus capas y composición, la importancia del aire, el TIEMPO ATMOSFÉRICO y sus fenómenos (lluvia, viento, presión). Analizamos la CONTAMINACIÓN del agua y del aire. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del ciclo del agua y un registro del tiempo atmosférico durante una semana. En grupos investigan un problema real del agua o el aire en Bolivia (glaciares, lago Poopó, contaminación urbana) y proponen acciones de cuidado, presentando una campaña o infografía. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la hidrósfera y la atmósfera? ¿Cómo lo aprendí? ¿Por qué el agua dulce y el aire limpio son tan valiosos? ¿Qué problemas hídricos y atmosféricos enfrenta Bolivia y cómo puedo aportar? Valoramos el agua y el aire como bienes comunes que debemos proteger. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el agua y el aire como bienes comunes vitales y asume compromisos para su cuidado y la prevención de la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la hidrósfera, el ciclo del agua, la atmósfera, el tiempo atmosférico y los problemas de contaminación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza el ciclo del agua, registra el tiempo atmosférico e investiga un problema del agua o el aire de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Agua y aire para la vida',
    'Estudio de la hidrósfera y la atmósfera con el ciclo del agua y una campaña sobre un problema hídrico o atmosférico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Las regiones de mi Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=2 AND titulo='Climas y regiones geográficas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de los distintos paisajes de Bolivia (el Altiplano, los Valles, los Yungas, la Amazonía, el Chaco) y los productos de cada región. Los estudiantes los comparan: ¿por qué son tan distintos si están en el mismo país? Relacionan el clima con la altitud y plantean cómo influye en la vida de las personas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos los FACTORES del clima (latitud, altitud, relieve) y sus ELEMENTOS (temperatura, precipitación, humedad). Conocemos los PISOS ECOLÓGICOS andinos. Estudiamos las grandes REGIONES GEOGRÁFICAS de Bolivia (Altiplano, Valles, Yungas, Llanos/Amazonía, Chaco): su clima, relieve, flora, fauna y producción, y la relación entre el clima, el paisaje y las formas de vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, cada uno investiga una región geográfica de Bolivia y elabora una ficha completa (clima, relieve, flora, fauna, productos, forma de vida) y la ubica en un mapa. Construimos entre todos un gran "mapa de las regiones de Bolivia" con sus características. Cada grupo presenta su región. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los climas y las regiones de Bolivia? ¿Cómo lo aprendí? ¿Cómo influye el clima en la vida y la producción de cada región? ¿Por qué Bolivia es tan diversa geográficamente? Valoramos la diversidad geográfica y ecológica de nuestro país como una gran riqueza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad geográfica y ecológica de Bolivia y la relación armónica entre las personas y su territorio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los factores y elementos del clima, los pisos ecológicos y las regiones geográficas de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una región geográfica de Bolivia, elabora su ficha y la ubica en un mapa relacionando clima, paisaje y vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las regiones de mi Bolivia',
    'Estudio de los climas y las regiones geográficas de Bolivia con fichas y un mapa de las regiones y sus características.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '1°' AND c.trimestre = 2;


-- ─────────── iteracion-3i-secundaria-biologiageografia-1grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3i — Secundaria · Biología-Geografía · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: los ecosistemas y la biodiversidad, el ser humano y la
--   salud, la población y la geografía humana de Bolivia, y el cuidado del
--   medio ambiente y la Madre Tierra.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','1°',3,1,
 'Desarrollamos la comprensión científica de la vida y del territorio mediante el estudio de los ecosistemas y la biodiversidad, el ser humano y la salud, la geografía humana de Bolivia y el cuidado del medio ambiente, para fortalecer la conciencia ambiental y el compromiso con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en ecosistemas, salud, geografía humana y ambiente. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','1°',3,1,
 'Investigamos los ecosistemas y la biodiversidad de Bolivia, el cuidado de la salud, la población y las actividades humanas y los problemas ambientales, asumiendo compromisos de conservación y desarrollo sostenible en armonía con la Madre Tierra.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en conservación y desarrollo sostenible. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','1°',3,
 'Los ecosistemas y la biodiversidad',
 'El ecosistema: factores bióticos y abióticos. Las relaciones entre los seres vivos: cadenas y redes tróficas (productores, consumidores, descomponedores). El flujo de energía y los ciclos de la materia. El equilibrio ecológico. La biodiversidad de Bolivia y sus ecosistemas. Las especies endémicas y en peligro. Las áreas protegidas como estrategia de conservación.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',3,
 'El ser humano y la salud',
 'El ser humano como ser vivo: panorama de los sistemas del cuerpo (nutrición, relación, reproducción). La salud integral: física, mental y social. La alimentación equilibrada y la nutrición en la adolescencia. La prevención de enfermedades y la importancia de las vacunas. Los cambios de la pubertad y el autocuidado. La salud comunitaria.',
 2, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','1°',3,
 'La población y la geografía humana de Bolivia',
 'La población de Bolivia: distribución, crecimiento y densidad. La población urbana y rural. Las migraciones internas y externas. La división política: departamentos, provincias y municipios. Las actividades económicas y los recursos por región. La relación entre la población y el territorio. Los pueblos indígena originario campesinos.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','1°',3,
 'El cuidado del medio ambiente y la Madre Tierra',
 'Los problemas ambientales: contaminación, deforestación, pérdida de biodiversidad. El cambio climático y sus evidencias en Bolivia (retroceso de glaciares, sequías, inundaciones). Las 3R y la gestión de residuos. El desarrollo sostenible y el Vivir Bien (Suma Qamaña). Los derechos de la Madre Tierra (Ley 071). Las acciones locales de conservación y la ciudadanía ambiental.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La red de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='Los ecosistemas y la biodiversidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos un ecosistema boliviano (la puna, la amazonía) y los seres que lo habitan. Los estudiantes proponen "quién se come a quién" y arman una cadena. Conversamos sobre qué pasaría si desaparece un eslabón (por caza o deforestación). Conectamos con la biodiversidad única de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos el ECOSISTEMA (factores bióticos y abióticos) y las RELACIONES tróficas: cadenas y redes (productores, consumidores, descomponedores), el flujo de energía y los ciclos de la materia. Comprendemos el EQUILIBRIO ECOLÓGICO. Estudiamos la BIODIVERSIDAD de Bolivia, las especies endémicas y en peligro y las ÁREAS PROTEGIDAS como conservación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes construyen la red trófica de un ecosistema boliviano y analizan el efecto de la pérdida de un eslabón. Investigan un área protegida o una especie en peligro de Bolivia y elaboran una ficha-afiche con su importancia y amenazas. Presentan propuestas de conservación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ecosistemas y la biodiversidad? ¿Cómo lo aprendí? ¿Por qué el equilibrio ecológico es frágil? ¿Qué puedo hacer para proteger la biodiversidad de Bolivia? Valoramos la riqueza natural del país y nuestra responsabilidad de cuidarla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad y el equilibrio de los ecosistemas de Bolivia y asume compromisos concretos de conservación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el ecosistema, las relaciones tróficas, el equilibrio ecológico y la biodiversidad y conservación en Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye redes tróficas, analiza el efecto de la pérdida de un eslabón e investiga un área protegida o especie en peligro.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La red de la vida',
    'Estudio de los ecosistemas y las redes tróficas de Bolivia con investigación de áreas protegidas y propuestas de conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cuerpo sano, vida plena"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='El ser humano y la salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos con respeto sobre los cambios que notan en su cuerpo y sus emociones a esta edad y sobre qué entienden por estar sano. Recogen de forma anónima dudas sobre la salud y la adolescencia. Analizan etiquetas de alimentos y conversan sobre la alimentación de los adolescentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos al SER HUMANO como ser vivo y un panorama de los sistemas del cuerpo. Comprendemos la SALUD INTEGRAL (física, mental y social), la ALIMENTACIÓN equilibrada y la nutrición en la ADOLESCENCIA. Conocemos la PREVENCIÓN de enfermedades y la importancia de las VACUNAS, los cambios de la PUBERTAD y el autocuidado, y la salud comunitaria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Cada estudiante elabora un "plan de vida saludable" para la adolescencia (alimentación, actividad física, descanso, salud emocional). En grupos crean una campaña sobre un tema de salud (alimentación, vacunas, higiene, salud mental) para la comunidad escolar. Respondemos juntos, con respeto, las dudas recogidas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ser humano y la salud? ¿Cómo lo aprendí? ¿Qué hábito de salud voy a mejorar en la adolescencia? ¿Por qué la salud es física, mental y social? Valoramos el cuidado integral de nuestro cuerpo y nuestras emociones al crecer. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora y asume el cuidado integral de su salud física, mental y social y aborda con madurez los cambios de la adolescencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la salud integral, la alimentación en la adolescencia, la prevención de enfermedades y los cambios de la pubertad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un plan de vida saludable y participa en una campaña de salud para la comunidad escolar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuerpo sano, vida plena',
    'Estudio de la salud integral y la adolescencia con un plan de vida saludable y una campaña de salud escolar.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia: su gente y su territorio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='La población y la geografía humana de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos datos y mapas de la población de Bolivia (dónde vive más gente, ciudades grandes, zonas despobladas). Los estudiantes conversan sobre por qué la gente migra del campo a la ciudad y sobre las actividades económicas de su región. Conectamos la población con el territorio y sus recursos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la POBLACIÓN de Bolivia: distribución, crecimiento y densidad; población URBANA y RURAL; las MIGRACIONES internas y externas. Repasamos la DIVISIÓN POLÍTICA (departamentos, provincias, municipios). Conocemos las ACTIVIDADES ECONÓMICAS y los recursos por región y la relación población-territorio, y los pueblos indígena originario campesinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran gráficos sobre la población de Bolivia (urbana/rural, por departamento) e interpretan los datos. Investigan las actividades económicas de una región y las representan en un mapa temático. Analizan las causas y efectos de la migración campo-ciudad y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población y la geografía humana de Bolivia? ¿Cómo lo aprendí? ¿Por qué la gente se concentra en ciertas zonas y migra? ¿Cómo se relaciona la población con su territorio y recursos? Valoramos la diversidad humana de Bolivia y el equilibrio entre la población y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad humana de Bolivia y reflexiona críticamente sobre la relación entre la población, el territorio y los recursos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la distribución de la población, las migraciones, la división política y las actividades económicas de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora e interpreta gráficos y mapas temáticos de la población y la economía de Bolivia y analiza la migración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia: su gente y su territorio',
    'Estudio de la población y la geografía humana de Bolivia con gráficos, mapas temáticos y análisis de la migración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Guardianes de la Madre Tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=3 AND titulo='El cuidado del medio ambiente y la Madre Tierra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos noticias e imágenes sobre problemas ambientales de Bolivia (deforestación en la Amazonía, retroceso de glaciares, contaminación de ríos, incendios). Los estudiantes identifican causas y consecuencias y conversan sobre cómo afectan a la vida y a las comunidades. Reflexionan sobre su propia huella ambiental. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos los PROBLEMAS AMBIENTALES (contaminación, deforestación, pérdida de biodiversidad) y el CAMBIO CLIMÁTICO con sus evidencias en Bolivia. Conocemos las 3R y la gestión de residuos, el DESARROLLO SOSTENIBLE y el VIVIR BIEN (Suma Qamaña), los DERECHOS DE LA MADRE TIERRA (Ley 071) y las acciones locales de conservación y la ciudadanía ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes diseñan un PROYECTO ambiental para su escuela o comunidad (gestión de residuos, ahorro de agua/energía, reforestación, huerto) con objetivos y acciones concretas, y lo presentan. Cada estudiante asume compromisos personales de ciudadanía ambiental. Si es posible, ejecutan una acción concreta. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre el cuidado del medio ambiente y la Madre Tierra? ¿Cómo lo aprendí? ¿Qué problema ambiental me preocupa más y cómo puedo aportar? ¿Qué significa el Vivir Bien en armonía con la naturaleza? Valoramos nuestro rol como guardianes de la Madre Tierra y ciudadanos ambientales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume una ciudadanía ambiental responsable y el compromiso de cuidar la Madre Tierra desde el Vivir Bien.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los problemas ambientales y el cambio climático en Bolivia, las 3R, el desarrollo sostenible y los derechos de la Madre Tierra.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Diseña y presenta un proyecto ambiental para su escuela o comunidad y asume compromisos de ciudadanía ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Guardianes de la Madre Tierra',
    'Estudio de los problemas ambientales y el desarrollo sostenible con un proyecto ambiental para la escuela o comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '1°' AND c.trimestre = 3;


-- ─────────── iteracion-3j-secundaria-fisica-1grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3j — Secundaria · Física · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: la física y la medición, la materia y sus propiedades,
--   el movimiento y las fuerzas.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','1°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la física y la medición, las propiedades de la materia, el movimiento y las fuerzas, a través de la observación y la experimentación, para comprender los fenómenos del entorno y su aplicación en la vida productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en medición, materia, movimiento y fuerzas. Verbo: Desarrollamos.'),
('Secundaria','Física','1°',1,1,
 'Investigamos los fenómenos físicos del entorno aplicando la medición, el análisis del movimiento y las fuerzas, mediante experimentos sencillos, para fortalecer el método científico y relacionar la física con la tecnología y la producción.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','1°',1,
 'La física y la medición',
 'La física como ciencia que estudia la materia, la energía y sus interacciones. El método científico. Las magnitudes físicas fundamentales y derivadas. El Sistema Internacional de Unidades (SI). Los instrumentos de medición (regla, balanza, cronómetro, probeta). La precisión, la exactitud y el error. La notación científica y las conversiones de unidades.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',1,
 'La materia y sus propiedades',
 'La materia: todo lo que tiene masa y ocupa un lugar. Propiedades generales (masa, volumen, peso) y específicas (densidad, dureza, punto de fusión). Los estados de la materia y sus cambios. La densidad como propiedad característica (d = m/V) y su cálculo. La medición de masa y volumen. Aplicaciones de la densidad (flotación).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',1,
 'El movimiento',
 'El movimiento como cambio de posición. El sistema de referencia. La trayectoria y la distancia recorrida. La rapidez y la velocidad (con dirección). El movimiento rectilíneo uniforme (MRU) y su fórmula (v = d/t). Las gráficas del movimiento. La aceleración (noción). Resolución de problemas de movimiento del contexto (transporte, deporte).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',1,
 'Las fuerzas',
 'La fuerza como interacción que produce o modifica el movimiento o deforma los cuerpos. Tipos de fuerzas (contacto y a distancia). Los efectos de las fuerzas. La fuerza de gravedad y el peso (diferencia entre masa y peso). La fricción o rozamiento. La representación de fuerzas con vectores (noción). El equilibrio de fuerzas. Aplicaciones en la vida cotidiana.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Medir es conocer"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='La física y la medición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Medimos objetos del aula con distintos instrumentos (regla, balanza, cronómetro) y comparamos resultados. Los estudiantes notan que medir bien requiere unidades comunes e instrumentos adecuados. Conversamos: ¿qué fenómenos del entorno estudia la física? Recogemos ejemplos de la vida diaria (el movimiento, la luz, el calor). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos la FÍSICA y el MÉTODO CIENTÍFICO. Estudiamos las MAGNITUDES físicas (fundamentales y derivadas) y el SISTEMA INTERNACIONAL de unidades (SI). Conocemos los INSTRUMENTOS de medición y los conceptos de precisión, exactitud y ERROR. Aprendemos la NOTACIÓN CIENTÍFICA y las conversiones de unidades. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan mediciones de longitud, masa y tiempo de objetos reales, registran los datos con sus unidades y calculan promedios para reducir el error. Resuelven conversiones de unidades y expresan cantidades en notación científica. Cada grupo elabora un "informe de laboratorio" de sus mediciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física y la medición? ¿Cómo lo aprendí? ¿Por qué es importante medir con unidades comunes y reducir el error? ¿Dónde se usa la medición en la ciencia y el trabajo? Valoramos la medición como base del conocimiento científico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor, precisión y honestidad en la medición y valora el método científico como forma de conocer.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende qué estudia la física, las magnitudes, el Sistema Internacional de Unidades y los conceptos de error y notación científica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Realiza mediciones con instrumentos, registra datos con sus unidades, calcula promedios y convierte unidades.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir es conocer',
    'Estudio de la física y la medición con prácticas de medición real, cálculo de error y un informe de laboratorio.',
    'investigativa', 6, 'mixto', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La materia bajo la lupa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='La materia y sus propiedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comparamos objetos del mismo tamaño pero distinto peso (una pelota de tecnopor y una de metal) y preguntamos por qué. Sumergimos objetos en agua y observamos cuáles flotan y cuáles se hunden. Los estudiantes plantean hipótesis sobre qué propiedad explica esto. Surge la idea de densidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la MATERIA y sus PROPIEDADES generales (masa, volumen, peso) y específicas (densidad, dureza, punto de fusión). Repasamos los ESTADOS de la materia y sus cambios. Definimos la DENSIDAD como propiedad característica (d = m/V) y aprendemos a calcularla midiendo masa y volumen, y a explicar la FLOTACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes miden la masa y el volumen de varios objetos (por desplazamiento de agua) y calculan su densidad, ordenándolos de mayor a menor. Predicen y comprueban cuáles flotan. Cada grupo elabora una tabla de densidades y explica por qué un barco de metal flota. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la materia y la densidad? ¿Cómo lo aprendí experimentando? ¿Por qué algunos objetos flotan y otros no? ¿Dónde se aplica la densidad (barcos, globos)? Valoramos la experimentación como camino para entender las propiedades de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad y rigor experimental y valora la indagación para comprender las propiedades de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las propiedades de la materia, los estados y sus cambios y la densidad como propiedad característica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Mide masa y volumen, calcula la densidad de objetos y predice y explica la flotación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La materia bajo la lupa',
    'Estudio de las propiedades de la materia y la densidad con experimentos de medición y flotación.',
    'investigativa', 6, 'mixto', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Todo se mueve"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='El movimiento';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Salimos al patio y cronometramos el tiempo que tarda un compañero en recorrer una distancia conocida. Calculamos cuántos metros recorre por segundo. Conversamos: ¿qué es más rápido y por qué? ¿el movimiento depende de desde dónde lo miramos? Surge la idea de sistema de referencia y rapidez. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos el MOVIMIENTO como cambio de posición respecto a un SISTEMA DE REFERENCIA. Distinguimos TRAYECTORIA y DISTANCIA, y RAPIDEZ y VELOCIDAD (con dirección). Estudiamos el MOVIMIENTO RECTILÍNEO UNIFORME (MRU) y su fórmula v = d/t, las GRÁFICAS del movimiento y la noción de ACELERACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de MRU (calcular velocidad, distancia o tiempo) del contexto (transporte, deporte) y construyen e interpretan gráficas de movimiento. Con los datos del patio, calculan velocidades y las comparan. Cada grupo crea un problema de movimiento real y lo resuelve. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento? ¿Cómo lo aprendí? ¿Por qué el movimiento depende del sistema de referencia? ¿En qué se diferencian rapidez y velocidad? ¿Dónde aplico esto (viajes, deportes)? Valoramos la física para describir y predecir el movimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor en la toma de datos y el cálculo y valora la física para comprender el movimiento del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento, el sistema de referencia, la rapidez y la velocidad, el MRU y sus gráficas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de MRU, construye e interpreta gráficas del movimiento y calcula velocidades con datos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Todo se mueve',
    'Estudio del movimiento y el MRU con mediciones en el patio, gráficas y resolución de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Las fuerzas que nos rodean"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='Las fuerzas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Empujamos y jalamos objetos, estiramos una liga, dejamos caer una pelota. Los estudiantes observan los efectos: mover, deformar, detener. Comparan cuánto cuesta arrastrar un objeto sobre distintas superficies (lisa y rugosa). Plantean qué es una fuerza y qué la causa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la FUERZA como interacción que produce o modifica el movimiento o deforma los cuerpos. Distinguimos fuerzas de CONTACTO y a DISTANCIA y sus EFECTOS. Estudiamos la GRAVEDAD y el PESO (y su diferencia con la masa), y la FRICCIÓN. Aprendemos a representar fuerzas con VECTORES (noción) y el EQUILIBRIO de fuerzas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes experimentan con la fricción (medir el esfuerzo en distintas superficies) y con un dinamómetro casero (liga) para comparar fuerzas. Diferencian masa y peso con ejemplos. Representan con flechas las fuerzas que actúan sobre objetos en situaciones dadas. Cada grupo explica un ejemplo de fuerza de la vida cotidiana. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fuerzas? ¿Cómo lo aprendí? ¿En qué se diferencian masa y peso? ¿Por qué la fricción a veces ayuda y a veces estorba? ¿Dónde veo fuerzas en la vida y la tecnología? Valoramos la física para comprender las interacciones del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad e indagación al estudiar las fuerzas y valora la física para entender las interacciones del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la fuerza y sus efectos, los tipos de fuerza, la gravedad, el peso, la masa y la fricción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Experimenta con la fricción y las fuerzas, diferencia masa y peso y representa fuerzas con vectores.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las fuerzas que nos rodean',
    'Estudio de las fuerzas, la gravedad, el peso y la fricción con experimentos y la representación de fuerzas con vectores.',
    'investigativa', 6, 'mixto', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '1°' AND c.trimestre = 1;


-- ─────────── iteracion-3k-secundaria-fisica-1grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3k — Secundaria · Física · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: trabajo y máquinas simples, la energía, el
--   calor y la temperatura, y la luz.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','1°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del trabajo y las máquinas simples, la energía y sus transformaciones, el calor y la luz, a través de la experimentación, para comprender los fenómenos físicos y su aplicación en la tecnología y la vida productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en máquinas, energía, calor y luz. Verbo: Desarrollamos.'),
('Secundaria','Física','1°',2,1,
 'Investigamos el funcionamiento de las máquinas simples, las transformaciones de la energía y los fenómenos del calor y la luz, mediante experimentos, para relacionar la física con la tecnología, el ahorro de energía y la vida cotidiana.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','1°',2,
 'El trabajo y las máquinas simples',
 'El trabajo mecánico como producto de la fuerza por la distancia (noción y fórmula W = F·d). Las máquinas simples: palanca (géneros), polea (fija y móvil), plano inclinado, rueda, cuña y tornillo. La ventaja mecánica: cómo las máquinas facilitan el trabajo. La potencia (noción). Las máquinas en el trabajo y la producción de la comunidad.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','1°',2,
 'La energía y sus transformaciones',
 'La energía como capacidad de producir cambios o realizar trabajo. Formas de energía: mecánica (cinética y potencial), térmica, lumínica, sonora, eléctrica, química, nuclear. Las transformaciones de la energía. La conservación de la energía. Las fuentes de energía renovables y no renovables de Bolivia. El uso eficiente y el ahorro de energía.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','1°',2,
 'El calor y la temperatura',
 'La diferencia entre calor y temperatura. La medición de la temperatura: el termómetro y las escalas (Celsius, Kelvin). La transferencia del calor: conducción, convección y radiación. La dilatación de los cuerpos por el calor. El efecto del calor en los cambios de estado de la materia. Aplicaciones cotidianas (cocción, abrigo, clima).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',2,
 'La luz',
 'La luz como forma de energía. Las fuentes de luz naturales y artificiales. La propagación rectilínea de la luz y las sombras. La velocidad de la luz (noción). La reflexión (espejos planos) y la refracción (lentes, el lápiz "quebrado" en el agua). La descomposición de la luz blanca y los colores. El ojo y la visión. Instrumentos ópticos.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Máquinas que facilitan el trabajo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='El trabajo y las máquinas simples';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Levantamos un objeto pesado directamente y luego con una tabla inclinada o una palanca. Los estudiantes comparan el esfuerzo y descubren que las máquinas simples facilitan el trabajo. Identifican máquinas simples en herramientas cotidianas (tijera, carretilla, rampa, sacapuntas). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos el TRABAJO mecánico (W = F·d) y la POTENCIA (noción). Estudiamos las MÁQUINAS SIMPLES: la PALANCA (géneros), la POLEA (fija y móvil), el PLANO INCLINADO, la RUEDA, la CUÑA y el TORNILLO. Comprendemos la VENTAJA MECÁNICA: cómo las máquinas multiplican o cambian la dirección de la fuerza para facilitar el trabajo en la producción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen una máquina simple con materiales reciclados (una palanca, una polea, un plano inclinado) y comprueban cómo reduce el esfuerzo. Resuelven problemas sencillos de trabajo (W = F·d). Cada grupo identifica las máquinas simples en una herramienta del trabajo de su comunidad y explica su funcionamiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo y las máquinas simples? ¿Cómo lo aprendí? ¿Cómo facilitan las máquinas el trabajo? ¿Qué máquinas simples se usan en el trabajo de mi comunidad? Valoramos la física y la tecnología al servicio del trabajo productivo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física y las máquinas simples al servicio del trabajo productivo y muestra ingenio y cuidado al construir.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo mecánico, las máquinas simples y la ventaja mecánica que facilita el trabajo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye una máquina simple, comprueba su ventaja y resuelve problemas sencillos de trabajo mecánico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas que facilitan el trabajo',
    'Estudio del trabajo y las máquinas simples con construcción de una máquina y análisis de herramientas de la comunidad.',
    'productiva', 6, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La energía que mueve el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='La energía y sus transformaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos transformaciones de energía cotidianas: una linterna (química→eléctrica→lumínica), un molino (eólica→mecánica), una olla al fuego (química→térmica). Los estudiantes identifican qué energía entra y qué sale en cada caso. Conversan sobre de dónde viene la energía que usan en casa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos la ENERGÍA como capacidad de producir cambios o realizar trabajo. Estudiamos sus FORMAS (mecánica: cinética y potencial; térmica, lumínica, sonora, eléctrica, química, nuclear) y sus TRANSFORMACIONES, y el principio de CONSERVACIÓN de la energía. Conocemos las FUENTES renovables y no renovables de Bolivia y la importancia del uso eficiente y el AHORRO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes elaboran "cadenas de transformación de energía" de objetos y procesos cotidianos. En grupos investigan una fuente de energía de Bolivia (solar, hidroeléctrica, gas) y sus ventajas y desventajas. Cada estudiante elabora un plan de ahorro de energía para el hogar y la escuela. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la energía y sus transformaciones? ¿Cómo lo aprendí? ¿Por qué la energía no se crea ni se destruye, solo se transforma? ¿Cómo puedo ahorrar energía? ¿Qué fuentes limpias podría aprovechar Bolivia? Valoramos el uso responsable de la energía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el uso eficiente y el ahorro de la energía y aprecia las fuentes de energía limpias de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la energía, sus formas y transformaciones, su conservación y las fuentes renovables y no renovables.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Identifica cadenas de transformación de energía, investiga una fuente de Bolivia y propone acciones de ahorro.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía que mueve el mundo',
    'Estudio de la energía y sus transformaciones con cadenas de energía, investigación de fuentes de Bolivia y un plan de ahorro.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Calor y temperatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='El calor y la temperatura';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Tocamos objetos de metal y de madera a la misma temperatura ambiente y notamos que se sienten distintos. Medimos con un termómetro la temperatura de agua fría, tibia y caliente. Observamos cómo se derrite un hielo. Los estudiantes plantean: ¿calor y temperatura son lo mismo? (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Distinguimos CALOR (energía en tránsito) de TEMPERATURA (nivel térmico). Estudiamos el TERMÓMETRO y las escalas (Celsius, Kelvin). Conocemos las formas de TRANSFERENCIA del calor (conducción, convección, radiación), la DILATACIÓN de los cuerpos y el efecto del calor en los CAMBIOS DE ESTADO. Vemos aplicaciones cotidianas (cocción, abrigo, clima). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan experimentos: medir cómo cambia la temperatura del agua al calentarse, observar la conducción en distintos materiales y la convección. Registran datos y elaboran una gráfica de temperatura vs tiempo. Cada grupo explica un fenómeno cotidiano de transferencia de calor (por qué la ropa abriga, por qué hierve el agua). (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el calor y la temperatura? ¿Cómo lo aprendí experimentando? ¿En qué se diferencian calor y temperatura? ¿Dónde aplico esto en la cocina y el clima de mi región? Valoramos la física para entender los fenómenos térmicos de la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor experimental y cuidado en el manejo del calor y valora la física para comprender los fenómenos térmicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la diferencia entre calor y temperatura, las escalas, la transferencia del calor y la dilatación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Mide temperaturas, experimenta con la transferencia del calor, registra datos y elabora gráficas temperatura-tiempo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Calor y temperatura',
    'Estudio del calor, la temperatura y su transferencia con experimentos y gráficas de temperatura vs tiempo.',
    'investigativa', 6, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La luz y los colores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='La luz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Con una linterna formamos sombras y observamos cómo la luz viaja en línea recta. Nos miramos en un espejo y metemos un lápiz en un vaso con agua para verlo "quebrado". Hacemos pasar luz por agua o un prisma para ver colores. Los estudiantes plantean preguntas sobre cómo se comporta la luz. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la LUZ como forma de energía, sus FUENTES (naturales y artificiales) y su PROPAGACIÓN rectilínea (sombras), y la velocidad de la luz (noción). Conocemos la REFLEXIÓN (espejos) y la REFRACCIÓN (lentes, el lápiz quebrado), la DESCOMPOSICIÓN de la luz blanca y los COLORES, y el OJO y la VISIÓN, con instrumentos ópticos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan experimentos de reflexión y refracción y construyen un instrumento óptico sencillo (periscopio o cámara oscura) o un disco de Newton para los colores. Registran sus observaciones y explican el fenómeno físico de cada uno. Presentan sus construcciones en una "feria de la luz". (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la luz y los colores? ¿Cómo lo aprendí construyendo? ¿Por qué se forma una sombra y por qué el lápiz se ve quebrado en el agua? ¿Cómo vemos los colores? Valoramos la física para comprender la luz y cuidar nuestra vista. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad científica e ingenio al estudiar la luz y valora el cuidado de la vista y la física aplicada.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la luz como energía, su propagación, la reflexión, la refracción y la descomposición en colores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Experimenta con la reflexión y refracción, construye un instrumento óptico sencillo y explica los fenómenos de la luz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz y los colores',
    'Estudio de la luz, la reflexión y la refracción con experimentos y la construcción de un instrumento óptico sencillo.',
    'investigativa', 6, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '1°' AND c.trimestre = 2;


-- ─────────── iteracion-3l-secundaria-fisica-1grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3l — Secundaria · Física · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: el sonido, la electricidad, el magnetismo y la física
--   aplicada a la tecnología y la vida.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','1°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio del sonido, la electricidad, el magnetismo y la física aplicada, a través de la experimentación, para comprender los fenómenos físicos y su uso responsable en la tecnología y la vida productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en sonido, electricidad, magnetismo y tecnología. Verbo: Desarrollamos.'),
('Secundaria','Física','1°',3,1,
 'Investigamos los fenómenos del sonido, la electricidad y el magnetismo y sus aplicaciones tecnológicas, mediante experimentos y montajes sencillos, para relacionar la física con la innovación, el ahorro de energía y el cuidado del entorno.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','1°',3,
 'El sonido',
 'El sonido como onda producida por la vibración de los cuerpos. La propagación del sonido en los medios (sólido, líquido, gas) y su velocidad. Las cualidades del sonido: intensidad (fuerte/débil), tono (agudo/grave) y timbre. El eco y la reverberación. La contaminación acústica y el cuidado del oído. Aplicaciones: instrumentos musicales y comunicación.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',3,
 'La electricidad',
 'La carga eléctrica (positiva y negativa) y la electricidad estática. La corriente eléctrica. El circuito eléctrico simple: pila, conductores, receptor (foco) e interruptor. Materiales conductores y aislantes. El voltaje, la corriente y la resistencia (nociones). Circuitos en serie y en paralelo (introducción). El uso seguro y el ahorro de la electricidad.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','1°',3,
 'El magnetismo',
 'Los imanes: polos norte y sur, atracción y repulsión. El campo magnético. La brújula y el magnetismo terrestre. La relación entre electricidad y magnetismo: el electroimán (electromagnetismo básico). Aplicaciones del magnetismo en la tecnología (motores, generadores, dispositivos). La construcción de un electroimán sencillo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',3,
 'La física en la tecnología y la vida',
 'La física como base de la tecnología. Los grandes avances y aplicaciones de la física (electricidad, comunicaciones, transporte, medicina). La física y la energía en Bolivia (hidroeléctricas, gas, energía solar). La ciencia y la tecnología al servicio de la comunidad y el medio ambiente. La innovación y la tecnología apropiada. El uso responsable de la tecnología.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El universo del sonido"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='El sonido';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Tocamos un tambor o una regla en el borde de la mesa y sentimos la vibración que produce el sonido. Comparamos sonidos fuertes y débiles, agudos y graves. Acercamos el oído a la mesa y golpeamos al otro extremo para oír el sonido por el sólido. Los estudiantes plantean cómo se produce y viaja el sonido. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos el SONIDO como onda producida por la VIBRACIÓN de los cuerpos y su PROPAGACIÓN en los medios (sólido, líquido, gas) y su velocidad. Conocemos las CUALIDADES del sonido: INTENSIDAD (fuerte/débil), TONO (agudo/grave) y TIMBRE. Estudiamos el ECO y la reverberación, la CONTAMINACIÓN ACÚSTICA y el cuidado del oído. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un instrumento musical sencillo (un cordófono con ligas, una flauta de pajitas, un tambor) y experimentan cómo cambia el sonido al variar la tensión o el tamaño, explicando el tono y la intensidad. En grupos investigan la contaminación acústica en su entorno y proponen acciones para cuidar el oído. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sonido? ¿Cómo lo aprendí construyendo? ¿Por qué el sonido necesita un medio para viajar? ¿Cómo cuido mis oídos de los ruidos fuertes? Valoramos la física para comprender el sonido y cuidar nuestra salud auditiva. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad e ingenio al estudiar el sonido y valora el cuidado del oído frente a la contaminación acústica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el sonido como onda, su propagación y sus cualidades (intensidad, tono, timbre) y el eco.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un instrumento sonoro, experimenta con las cualidades del sonido y propone el cuidado del oído.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El universo del sonido',
    'Estudio del sonido y sus cualidades con la construcción de un instrumento musical y el cuidado del oído.',
    'investigativa', 6, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Encendemos el circuito"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='La electricidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Frotamos un globo o una regla y atraemos papelitos (electricidad estática). Conversamos: ¿qué aparatos usan electricidad en casa? Mostramos una pila, cables y un foquito y planteamos el reto de encenderlo. Los estudiantes proponen cómo conectar los elementos para que el foco prenda. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la CARGA ELÉCTRICA (positiva y negativa) y la electricidad ESTÁTICA. Definimos la CORRIENTE eléctrica y el CIRCUITO simple (pila, conductores, receptor, interruptor) y los materiales CONDUCTORES y AISLANTES. Conocemos las nociones de VOLTAJE, CORRIENTE y RESISTENCIA y los circuitos en SERIE y en PARALELO, y el uso SEGURO y el ahorro de electricidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes arman un circuito eléctrico simple con pila, cables y foquito y comprueban el interruptor; luego prueban qué materiales conducen la electricidad. Montan un circuito en serie y otro en paralelo y comparan. Dibujan los circuitos con su simbología y elaboran normas de seguridad y ahorro eléctrico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electricidad? ¿Cómo lo aprendí armando circuitos? ¿En qué se diferencia un circuito en serie de uno en paralelo? ¿Cómo uso la electricidad de forma segura y ahorrativa? Valoramos la electricidad y su uso responsable en la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el uso seguro y el ahorro de la electricidad y trabaja con cuidado y orden en los montajes eléctricos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la carga y la corriente eléctrica, el circuito simple, los conductores y aislantes y los circuitos en serie y paralelo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Arma circuitos simples, en serie y en paralelo, identifica conductores y aislantes y aplica normas de seguridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Encendemos el circuito',
    'Estudio de la electricidad y el circuito con montajes en serie y paralelo y normas de seguridad y ahorro.',
    'productiva', 6, 'mixto', 'bs_10_30', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La fuerza de los imanes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='El magnetismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Exploramos con imanes qué objetos atraen y cuáles no, y qué pasa al acercar dos imanes por distintos polos (atracción/repulsión). Espolvoreamos limaduras de hierro sobre un papel con un imán debajo para ver el campo magnético. Usamos una brújula y observamos que siempre apunta al norte. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos los IMANES (polos norte y sur, atracción y repulsión) y el CAMPO MAGNÉTICO. Conocemos la BRÚJULA y el MAGNETISMO TERRESTRE. Estudiamos la relación entre ELECTRICIDAD y MAGNETISMO: el ELECTROIMÁN (electromagnetismo básico) y sus aplicaciones tecnológicas (motores, generadores, dispositivos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un ELECTROIMÁN sencillo (un clavo con alambre enrollado y una pila) y comprueban cómo atrae objetos solo cuando hay corriente. Fabrican también una brújula casera. Investigan una aplicación tecnológica del electromagnetismo y la explican. Presentan sus montajes. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el magnetismo? ¿Cómo lo aprendí construyendo? ¿Cómo se relacionan la electricidad y el magnetismo? ¿Dónde se usa el electromagnetismo en la tecnología? Valoramos la física como base de muchos aparatos que usamos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad e ingenio al experimentar con el magnetismo y valora la física aplicada a la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende los imanes, el campo magnético, la brújula y la relación entre electricidad y magnetismo (electroimán).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un electroimán y una brújula casera e investiga una aplicación tecnológica del electromagnetismo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza de los imanes',
    'Estudio del magnetismo y el electromagnetismo con la construcción de un electroimán y una brújula casera.',
    'investigativa', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física que transforma la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=3 AND titulo='La física en la tecnología y la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos una lista de aparatos y tecnologías que usamos cada día y conversamos qué fenómeno físico hay detrás de cada uno (el celular, el foco, el transporte, el refrigerador). Los estudiantes descubren que la física está en todo. Conversan sobre de dónde viene la energía en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Comprendemos la FÍSICA como base de la TECNOLOGÍA. Conocemos grandes AVANCES y aplicaciones (electricidad, comunicaciones, transporte, medicina). Estudiamos la física y la ENERGÍA en Bolivia (hidroeléctricas, gas, energía solar). Reflexionamos sobre la ciencia y la tecnología al servicio de la comunidad y el ambiente, la INNOVACIÓN, la tecnología apropiada y su uso responsable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'En grupos, los estudiantes identifican un problema de su comunidad o escuela y diseñan (en plano o maqueta) una solución tecnológica basada en la física estudiada (un sistema de riego, un calentador solar, una alarma con circuito). Aplican los conceptos del trimestre y presentan su proyecto en una "feria de física y tecnología". (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la física en la tecnología y la vida? ¿Cómo lo aprendí? ¿Cómo puede la física ayudar a mi comunidad? ¿Qué tecnología me gustaría crear o mejorar? Valoramos la física y la tecnología como herramientas para el desarrollo y el cuidado del entorno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física y la tecnología al servicio de la comunidad y el ambiente y muestra creatividad y compromiso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la relación entre la física y la tecnología, sus aplicaciones y la energía en Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Diseña una solución tecnológica basada en la física para un problema de su comunidad y la presenta.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física que transforma la vida',
    'La física como base de la tecnología con el diseño de una solución tecnológica para la comunidad en una feria.',
    'productiva', 6, 'mixto', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '1°' AND c.trimestre = 3;


-- ─────────── iteracion-3m-secundaria-quimica-1grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3m — Secundaria · Química · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: la química y la materia, mezclas y sustancias puras,
--   el átomo, y los elementos químicos y la tabla periódica.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','1°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la química y la materia, las mezclas y sustancias puras, el átomo y los elementos químicos, a través de la observación y la experimentación, para comprender la composición de la materia y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en materia, mezclas, átomo y elementos. Verbo: Desarrollamos.'),
('Secundaria','Química','1°',1,1,
 'Investigamos la composición de la materia, los métodos de separación de mezclas, la estructura del átomo y la organización de los elementos en la tabla periódica, mediante experimentos, para fortalecer el método científico y relacionar la química con el entorno y los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y en los recursos de Bolivia. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','1°',1,
 'La química y la materia',
 'La química como ciencia que estudia la materia, su composición, propiedades y transformaciones. El método científico en química y las normas de seguridad en el laboratorio. La materia y sus propiedades (generales y específicas). Los estados de la materia y la teoría cinética (las partículas en movimiento). Los cambios de estado y su explicación a nivel de partículas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',1,
 'Mezclas y sustancias puras',
 'Sustancias puras (elementos y compuestos) y mezclas (homogéneas y heterogéneas). Las disoluciones: soluto y solvente; concentración (noción). Los métodos de separación de mezclas: filtración, decantación, evaporación, destilación, tamizado, imantación, cromatografía. La aplicación de la separación de mezclas en la vida cotidiana y la producción.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','1°',1,
 'El átomo',
 'La idea de átomo a lo largo de la historia (Demócrito, Dalton, modelos atómicos). La estructura del átomo: el núcleo (protones y neutrones) y la corteza (electrones). El número atómico (Z) y el número másico (A). Los iones (cationes y aniones) y los isótopos (nociones). El átomo como unidad básica de la materia y de los elementos químicos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',1,
 'Los elementos químicos y la tabla periódica',
 'Los elementos químicos y sus símbolos. La organización de la tabla periódica: grupos y períodos. Los metales, no metales y metaloides. Las propiedades periódicas (noción). Los elementos más comunes y su importancia (oxígeno, hidrógeno, carbono, hierro). Los elementos y recursos minerales de Bolivia (litio, estaño, plata, zinc).',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La ciencia de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='La química y la materia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos la materia en sus estados (un hielo derritiéndose, agua hirviendo, un globo con aire) y conversamos sobre qué es la química y qué estudia. Los estudiantes notan que la materia cambia. Establecemos las normas de seguridad para trabajar con cuidado. Plantean qué hace que la materia cambie de estado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Definimos la QUÍMICA como ciencia de la materia, su composición, propiedades y transformaciones, y el MÉTODO CIENTÍFICO y las NORMAS DE SEGURIDAD. Estudiamos la MATERIA y sus PROPIEDADES (generales y específicas), los ESTADOS y la TEORÍA CINÉTICA (las partículas en movimiento), y explicamos los CAMBIOS DE ESTADO a nivel de partículas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan un experimento de cambios de estado (calentar y enfriar agua) y registran la temperatura, explicando lo que ocurre con las partículas. Elaboran un esquema de los estados de la materia con el modelo de partículas y un cartel de normas de seguridad en el laboratorio. Presentan sus observaciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química y la materia? ¿Cómo lo aprendí? ¿Cómo explica la teoría cinética los cambios de estado? ¿Por qué son importantes las normas de seguridad? Valoramos la química para comprender la materia que nos rodea. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor, cuidado y respeto por las normas de seguridad y valora la química para comprender la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende qué estudia la química, las propiedades y estados de la materia y la teoría cinética de los cambios de estado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Experimenta con los cambios de estado, registra datos y explica los estados de la materia con el modelo de partículas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La ciencia de la materia',
    'Estudio de la química, la materia y la teoría cinética con experimentos de cambios de estado y normas de seguridad.',
    'investigativa', 6, 'mixto', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Separar para conocer"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='Mezclas y sustancias puras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Preparamos distintas mezclas: agua con sal (se ve uniforme), agua con arena, agua con aceite. Los estudiantes las observan y las clasifican según si se distinguen o no sus componentes. Plantean: ¿cómo podríamos separar cada mezcla y recuperar sus componentes? (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Distinguimos las SUSTANCIAS PURAS (elementos y compuestos) de las MEZCLAS (homogéneas y heterogéneas). Estudiamos las DISOLUCIONES (soluto y solvente) y la concentración (noción). Conocemos los MÉTODOS DE SEPARACIÓN de mezclas (filtración, decantación, evaporación, destilación, tamizado, imantación, cromatografía) y cuándo usar cada uno. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes separan una mezcla de agua, sal y arena aplicando filtración y evaporación, y observan otros métodos (decantación de agua y aceite, imantación de limaduras). Registran el procedimiento y los resultados en un informe. Cada grupo relaciona un método de separación con un proceso de la vida o la producción (potabilización del agua, minería). (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las mezclas y su separación? ¿Cómo lo aprendí experimentando? ¿En qué se diferencian una mezcla y una sustancia pura? ¿Dónde se aplican los métodos de separación en la vida y la producción de Bolivia? Valoramos la química aplicada a procesos cotidianos y productivos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor experimental y valora la química aplicada a procesos de separación de la vida y la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la diferencia entre sustancias puras y mezclas, las disoluciones y los métodos de separación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica mezclas, aplica métodos de separación en el laboratorio y los relaciona con procesos productivos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Separar para conocer',
    'Estudio de mezclas y sustancias puras con experimentos de separación y su relación con procesos productivos.',
    'investigativa', 6, 'mixto', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El mundo del átomo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='El átomo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos un papel por la mitad varias veces y preguntamos: ¿hasta cuándo se puede dividir la materia? Los estudiantes imaginan la partícula más pequeña. Mostramos imágenes de los modelos atómicos a lo largo de la historia y conversamos cómo la idea del átomo fue cambiando con la ciencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la idea de ÁTOMO en la historia (Demócrito, Dalton, modelos atómicos) y su ESTRUCTURA: el NÚCLEO (protones y neutrones) y la corteza (electrones). Definimos el NÚMERO ATÓMICO (Z) y el NÚMERO MÁSICO (A). Conocemos los IONES (cationes y aniones) y los ISÓTOPOS (nociones) y entendemos el átomo como unidad de los elementos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen modelos de átomos sencillos (con plastilina, semillas o dibujos) ubicando protones, neutrones y electrones, y determinan Z y A de elementos dados. En grupos elaboran una línea de tiempo de los modelos atómicos. Cada estudiante representa el átomo de un elemento e indica sus partículas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el átomo? ¿Cómo lo aprendí? ¿Cómo cambió la idea del átomo con la ciencia? ¿Qué representan el número atómico y el másico? Valoramos cómo la ciencia construye y mejora sus modelos para explicar la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la construcción histórica del conocimiento científico y demuestra interés por comprender la estructura de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la estructura del átomo, las partículas subatómicas y el número atómico y másico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye modelos de átomos, determina el número atómico y másico y elabora una línea de tiempo de los modelos atómicos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo del átomo',
    'Estudio de la estructura del átomo y los modelos atómicos con la construcción de modelos y una línea de tiempo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La tabla periódica y los elementos de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='Los elementos químicos y la tabla periódica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Mostramos objetos hechos de distintos elementos (hierro, aluminio, cobre, grafito) y preguntamos de qué están hechos. Presentamos la tabla periódica y los estudiantes la exploran: ¿qué orden tiene?, ¿qué significan los símbolos? Conversan sobre los minerales y recursos que se extraen en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos los ELEMENTOS QUÍMICOS y sus SÍMBOLOS, y la organización de la TABLA PERIÓDICA (grupos y períodos). Distinguimos METALES, NO METALES y METALOIDES y conocemos las propiedades periódicas (noción). Estudiamos los elementos más comunes (oxígeno, hidrógeno, carbono, hierro) y los ELEMENTOS y RECURSOS MINERALES de Bolivia (litio, estaño, plata, zinc) y su importancia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes ubican elementos en la tabla periódica e identifican su grupo, período y si son metales o no metales. En grupos investigan un elemento o mineral importante de Bolivia (el litio del Salar de Uyuni, el estaño, la plata de Potosí): dónde se encuentra, para qué sirve y su valor económico. Presentan una ficha del elemento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los elementos y la tabla periódica? ¿Cómo lo aprendí? ¿Cómo está organizada la tabla periódica? ¿Por qué son importantes los recursos minerales de Bolivia? Valoramos la riqueza mineral del país y la importancia de su aprovechamiento responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la riqueza mineral de Bolivia y la importancia de su aprovechamiento responsable y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los elementos químicos, sus símbolos, la organización de la tabla periódica y los recursos minerales de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Ubica elementos en la tabla periódica e investiga un elemento o mineral importante de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La tabla periódica y los elementos de Bolivia',
    'Estudio de los elementos y la tabla periódica con la investigación de un mineral o recurso estratégico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '1°' AND c.trimestre = 1;


-- ─────────── iteracion-3n-secundaria-quimica-1grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3n — Secundaria · Química · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: cambios físicos y químicos, los compuestos
--   químicos, la química del agua y el aire y los gases.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','1°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los cambios físicos y químicos, los compuestos químicos, la química del agua y el aire, a través de la experimentación, para comprender las transformaciones de la materia y su cuidado en el entorno.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en cambios, compuestos, agua y aire. Verbo: Desarrollamos.'),
('Secundaria','Química','1°',2,1,
 'Investigamos las reacciones químicas, la composición de los compuestos y la química del agua y el aire, mediante experimentos, para relacionar la química con la salud, el ambiente y el cuidado de los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y cuidado del ambiente. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','1°',2,
 'Cambios físicos y químicos',
 'Los cambios físicos (no cambian la sustancia: romper, derretir, disolver) y los cambios químicos o reacciones (forman nuevas sustancias). Los indicadores de una reacción química: cambio de color, formación de gas, precipitado, cambio de temperatura, emisión de luz. Las reacciones cotidianas: combustión, oxidación, fermentación. Los reactivos y los productos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',2,
 'Los compuestos químicos',
 'Los átomos se unen para formar moléculas y compuestos. Los enlaces químicos (noción: iónico y covalente). Las fórmulas químicas y su lectura (H₂O, CO₂, NaCl). Los elementos y compuestos más comunes en la vida diaria. Nociones de nomenclatura sencilla (óxidos, sales comunes). La importancia de los compuestos en los alimentos, los materiales y el cuerpo.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',2,
 'La química del agua',
 'El agua: su composición química (H₂O) y sus propiedades (disolvente universal, tensión superficial, estados). La importancia del agua para la vida. El agua potable y su tratamiento (potabilización). La contaminación del agua y sus causas y consecuencias. El cuidado del agua dulce en Bolivia. La calidad del agua y la salud.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','1°',2,
 'El aire y los gases',
 'El aire como mezcla de gases (nitrógeno, oxígeno, dióxido de carbono y otros). Las propiedades de los gases. El oxígeno y la combustión; el dióxido de carbono. La oxidación (formación de óxidos, la corrosión del hierro). La contaminación del aire y el efecto invernadero. El cuidado del aire y la importancia de las plantas. La química en la atmósfera.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Reacciones que transforman"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='Cambios físicos y químicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Mostramos varios procesos: doblar un papel, derretir hielo, oxidar un clavo, mezclar bicarbonato con vinagre, quemar un fósforo. Los estudiantes observan cuáles producen una sustancia nueva y cuáles no. Plantean cómo distinguir un cambio físico de uno químico. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Distinguimos el CAMBIO FÍSICO (no cambia la sustancia) del CAMBIO QUÍMICO o REACCIÓN (forma nuevas sustancias). Estudiamos los INDICADORES de una reacción (cambio de color, gas, precipitado, cambio de temperatura, luz) y los REACTIVOS y PRODUCTOS. Conocemos reacciones cotidianas: COMBUSTIÓN, OXIDACIÓN y FERMENTACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan experimentos seguros (bicarbonato + vinagre, oxidación de un clavo, disolución de sal) y clasifican cada proceso como cambio físico o químico, identificando los indicadores de reacción. Registran todo en una bitácora científica y reconocen reactivos y productos. Presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cambios físicos y químicos? ¿Cómo lo aprendí experimentando? ¿Cómo sé que ocurrió una reacción química? ¿Qué reacciones veo al cocinar o en la naturaleza? Valoramos la observación cuidadosa y el método científico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor, cuidado y seguridad en los experimentos y valora la observación como base del trabajo científico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la diferencia entre cambio físico y químico, los indicadores de reacción y los reactivos y productos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza experimentos, clasifica procesos en cambios físicos y químicos e identifica los indicadores de reacción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reacciones que transforman',
    'Estudio de los cambios físicos y químicos con experimentos seguros y la identificación de indicadores de reacción.',
    'investigativa', 6, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cómo se unen los átomos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='Los compuestos químicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Mostramos sustancias cotidianas y sus fórmulas: agua (H₂O), sal (NaCl), gas de la respiración (CO₂). Los estudiantes observan que las fórmulas indican de qué átomos están hechas. Plantean: ¿cómo se unen los átomos para formar estas sustancias? Recuperan lo aprendido sobre el átomo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos cómo los ÁTOMOS se unen para formar MOLÉCULAS y COMPUESTOS mediante ENLACES químicos (noción de iónico y covalente). Aprendemos a leer las FÓRMULAS QUÍMICAS (H₂O, CO₂, NaCl) y conocemos compuestos comunes de la vida diaria. Vemos nociones de NOMENCLATURA sencilla (óxidos, sales) y la importancia de los compuestos en los alimentos, los materiales y el cuerpo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen modelos moleculares sencillos (con plastilina o esferas) de compuestos comunes (agua, dióxido de carbono, sal) e interpretan sus fórmulas indicando qué átomos y cuántos los forman. En grupos investigan un compuesto presente en la vida diaria (la sal, el azúcar, el bicarbonato) y su uso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los compuestos químicos? ¿Cómo lo aprendí? ¿Qué me dice una fórmula química? ¿Qué compuestos uso cada día? Valoramos la química para comprender de qué están hechas las cosas que nos rodean. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra interés por comprender la composición de la materia y valora la química en la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende cómo se unen los átomos en moléculas y compuestos, los enlaces (noción) y la lectura de fórmulas químicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye modelos moleculares, interpreta fórmulas químicas e investiga un compuesto de la vida diaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se unen los átomos',
    'Estudio de los compuestos químicos y las fórmulas con la construcción de modelos moleculares de sustancias comunes.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El agua, molécula de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='La química del agua';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Disolvemos distintas sustancias en agua (sal, azúcar, aceite) y observamos qué pasa. Comprobamos la tensión superficial (una aguja que flota, gotas que se juntan). Conversamos sobre el agua que consumimos y su calidad. Los estudiantes plantean por qué el agua es tan especial para la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos el AGUA: su composición (H₂O) y propiedades (disolvente universal, tensión superficial, sus estados). Comprendemos su importancia para la VIDA. Conocemos el agua POTABLE y su TRATAMIENTO (potabilización), la CONTAMINACIÓN del agua (causas y consecuencias) y el cuidado del agua dulce en Bolivia, y la relación entre la calidad del agua y la SALUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen un filtro casero de agua (con arena, grava, carbón) y observan cómo mejora el agua turbia, explicando el proceso. Investigan un problema real del agua en Bolivia (contaminación minera, falta de agua potable) y proponen acciones de cuidado en una campaña. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química del agua? ¿Cómo lo aprendí construyendo el filtro? ¿Por qué el agua es la molécula de la vida? ¿Cómo cuido el agua y evito contaminarla? Valoramos el agua como recurso vital y nuestra responsabilidad de protegerla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el agua como recurso vital y asume compromisos para su cuidado y la prevención de la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la composición y propiedades del agua, su potabilización y los problemas de contaminación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye un filtro de agua, explica la potabilización e investiga un problema del agua de Bolivia con propuestas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El agua, molécula de la vida',
    'Estudio de la química del agua con un filtro casero y una campaña sobre el cuidado del agua en Bolivia.',
    'investigativa', 6, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El aire que respiramos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='El aire y los gases';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Encendemos una vela y la tapamos con un vaso para ver cómo se apaga al acabarse el oxígeno. Inflamos un globo para "atrapar" aire. Observamos un clavo oxidado. Los estudiantes plantean de qué está hecho el aire y qué papel cumple el oxígeno en la combustión y la oxidación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos el AIRE como MEZCLA de gases (nitrógeno, oxígeno, dióxido de carbono y otros) y las propiedades de los GASES. Profundizamos en el OXÍGENO y la COMBUSTIÓN y en el DIÓXIDO DE CARBONO. Estudiamos la OXIDACIÓN (óxidos, corrosión del hierro), la CONTAMINACIÓN del aire y el EFECTO INVERNADERO, y el cuidado del aire y el papel de las plantas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan el experimento de la vela y el vaso midiendo el tiempo, y observan la oxidación de clavos en distintas condiciones (seco, húmedo) durante varios días. Registran los resultados y los explican químicamente. En grupos investigan la contaminación del aire en su ciudad y proponen acciones para mejorarla. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el aire y los gases? ¿Cómo lo aprendí experimentando? ¿Qué papel cumple el oxígeno en la combustión y la oxidación? ¿Cómo cuido el aire que respiro? Valoramos el aire limpio como esencial para la vida y la importancia de las plantas y el cuidado ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el aire limpio como esencial para la vida y asume actitudes de cuidado del ambiente y prevención de la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la composición del aire, las propiedades de los gases, la combustión, la oxidación y la contaminación del aire.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Experimenta con la combustión y la oxidación, registra y explica los resultados e investiga la contaminación del aire.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El aire que respiramos',
    'Estudio del aire y los gases con experimentos de combustión y oxidación y una investigación sobre la contaminación del aire.',
    'investigativa', 6, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '1°' AND c.trimestre = 2;


-- ─────────── iteracion-3o-secundaria-quimica-1grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3o — Secundaria · Química · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: la química de la vida, ácidos/bases/sales, la química
--   en la industria y los recursos de Bolivia, y química y medio ambiente.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','1°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la química de la vida, los ácidos, bases y sales, la química en la industria y los recursos de Bolivia y la química ambiental, para comprender la materia y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en química de la vida, ácido-base, industria y ambiente. Verbo: Desarrollamos.'),
('Secundaria','Química','1°',3,1,
 'Investigamos las biomoléculas, los ácidos, bases y sales, la química aplicada a la industria y los recursos de Bolivia y los problemas ambientales, mediante experimentos, para relacionar la química con la salud, la producción y el cuidado del medio ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','1°',3,
 'La química de la vida',
 'La química orgánica y el carbono como base de la vida. Las biomoléculas: carbohidratos, lípidos, proteínas y vitaminas, y su presencia en los alimentos. La función de los nutrientes en el organismo. La alimentación saludable desde la química. Aplicaciones cotidianas. Los alimentos de Bolivia y su valor nutritivo (quinua, papa, amaranto).',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','1°',3,
 'Ácidos, bases y sales',
 'Los ácidos y las bases: características y ejemplos cotidianos (limón, vinagre, jabón, bicarbonato). La escala de pH y los indicadores (naturales: col morada, papel indicador). La reacción de neutralización (ácido + base → sal + agua). Las sales y su importancia. Aplicaciones en la vida diaria, la salud (acidez estomacal) y el ambiente (lluvia ácida, suelos).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',3,
 'La química en la industria y los recursos de Bolivia',
 'La química aplicada a la industria y la producción. Los procesos químicos en la elaboración de alimentos, materiales y productos. Los recursos naturales de Bolivia y su procesamiento: la minería (estaño, plata, zinc), los hidrocarburos (gas natural) y el litio (baterías) y la industrialización. La química al servicio del desarrollo productivo con responsabilidad social y ambiental.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','1°',3,
 'Química y medio ambiente',
 'La contaminación química del agua, el aire y el suelo. Los residuos y su clasificación (orgánicos, inorgánicos, peligrosos). El manejo responsable de las sustancias químicas. La química verde y las alternativas sostenibles. El reciclaje y la reducción de residuos. La química al servicio del cuidado de la Madre Tierra y el Vivir Bien.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La química de los alimentos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='La química de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos etiquetas nutricionales de alimentos e identificamos carbohidratos, proteínas y grasas. Hacemos pruebas sencillas (la mancha de grasa en papel, el yodo con un alimento con almidón). Los estudiantes conversan sobre qué contienen los alimentos que comen y por qué el carbono es la base de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la QUÍMICA ORGÁNICA y el CARBONO como base de la vida. Conocemos las BIOMOLÉCULAS (carbohidratos, lípidos, proteínas y vitaminas) y su presencia en los alimentos y función en el organismo. Comprendemos la alimentación saludable desde la química y valoramos los alimentos de Bolivia y su valor nutritivo (quinua, papa, amaranto). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan pruebas de identificación de nutrientes en alimentos (almidón con yodo, grasa en papel) y registran los resultados. Elaboran una tabla de los nutrientes de alimentos bolivianos y diseñan un menú equilibrado explicando su aporte químico-nutricional. Presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química de la vida y los alimentos? ¿Cómo lo aprendí? ¿Por qué el carbono es la base de la vida? ¿Cómo me ayuda la química a alimentarme mejor? Valoramos los alimentos de Bolivia y la química para una vida saludable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la alimentación saludable desde la química y aprecia los alimentos nutritivos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el carbono como base de la vida, las biomoléculas y su presencia y función en los alimentos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza pruebas de identificación de nutrientes y elabora una tabla nutricional y un menú equilibrado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de los alimentos',
    'Estudio de las biomoléculas y la química de la vida con pruebas de nutrientes y un menú equilibrado con alimentos bolivianos.',
    'investigativa', 6, 'mixto', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Ácidos y bases en mi entorno"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='Ácidos, bases y sales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Probamos (con seguridad) sustancias cotidianas: limón y vinagre (ácidos), jabón y bicarbonato (bases). Preparamos un indicador natural con col morada y observamos cómo cambia de color con cada sustancia. Los estudiantes plantean cómo distinguir un ácido de una base. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos los ÁCIDOS y las BASES, sus características y ejemplos cotidianos. Conocemos la escala de PH y los INDICADORES (naturales y papel indicador). Estudiamos la reacción de NEUTRALIZACIÓN (ácido + base → sal + agua) y las SALES. Vemos aplicaciones en la vida diaria, la SALUD (acidez estomacal) y el AMBIENTE (lluvia ácida, pH de los suelos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican varias sustancias del hogar como ácidas, neutras o básicas usando el indicador de col morada y elaboran una escala de pH casera. Realizan una neutralización sencilla (bicarbonato + vinagre o limón) y la explican. Investigan una aplicación (antiácidos, encalado de suelos) y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ácidos, bases y sales? ¿Cómo lo aprendí experimentando? ¿Para qué sirve conocer el pH? ¿Dónde veo ácidos y bases en mi casa, mi salud y el ambiente? Valoramos la química para entender y cuidar nuestra salud y entorno. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y seguridad en los experimentos y valora la química para comprender la salud y el ambiente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los ácidos, las bases, la escala de pH, los indicadores y la reacción de neutralización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica sustancias por su pH con un indicador natural, realiza una neutralización e investiga una aplicación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos y bases en mi entorno',
    'Estudio de ácidos, bases y sales con un indicador natural de pH y una reacción de neutralización casera.',
    'investigativa', 6, 'mixto', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química que produce Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='La química en la industria y los recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos productos de uso diario y de dónde vienen (el gas de cocina, las baterías, los metales, los alimentos procesados). Los estudiantes conversan sobre los recursos que Bolivia extrae y produce. Mostramos imágenes del Salar de Uyuni y la minería, y planteamos el rol de la química en transformar los recursos en productos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la QUÍMICA aplicada a la INDUSTRIA y la producción y los PROCESOS químicos en la elaboración de alimentos, materiales y productos. Conocemos los RECURSOS NATURALES de Bolivia y su procesamiento: la MINERÍA (estaño, plata, zinc), los HIDROCARBUROS (gas natural) y el LITIO (baterías) y la INDUSTRIALIZACIÓN. Reflexionamos sobre la química al servicio del desarrollo con responsabilidad social y ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un recurso estratégico de Bolivia (litio, gas, un mineral) y elaboran un informe: qué es, cómo se procesa, para qué sirve, su valor económico y los retos de su industrialización responsable. Presentan un debate sobre cómo aprovechar los recursos cuidando el ambiente y las comunidades. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química en la industria y los recursos de Bolivia? ¿Cómo lo aprendí? ¿Por qué es importante industrializar nuestros recursos? ¿Cómo hacerlo cuidando el ambiente y las comunidades? Valoramos la riqueza del país y la química al servicio de un desarrollo responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora los recursos de Bolivia y reflexiona críticamente sobre su industrialización responsable con el ambiente y las comunidades.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química aplicada a la industria y el procesamiento de los recursos naturales de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un recurso estratégico de Bolivia, su procesamiento e industrialización y participa en un debate argumentado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química que produce Bolivia',
    'Estudio de la química industrial y los recursos de Bolivia con investigación del litio/minerales y un debate sobre su industrialización.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Química verde para la Madre Tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=3 AND titulo='Química y medio ambiente';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Analizamos casos de contaminación química en Bolivia (ríos contaminados por la minería, basura, humo). Los estudiantes clasifican los residuos que generan en un día y conversan sobre su impacto. Plantean cómo la química puede causar problemas pero también ofrecer soluciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la CONTAMINACIÓN QUÍMICA del agua, el aire y el suelo y los RESIDUOS y su clasificación (orgánicos, inorgánicos, peligrosos). Aprendemos el manejo RESPONSABLE de las sustancias químicas, la QUÍMICA VERDE y las alternativas sostenibles, el RECICLAJE y la reducción de residuos, y la química al servicio del cuidado de la Madre Tierra y el VIVIR BIEN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes diseñan un proyecto de química verde para su escuela o comunidad (elaborar productos de limpieza ecológicos, compostaje, gestión de residuos, reciclaje) con sus pasos y beneficios. Si es posible, elaboran un producto sencillo (jabón o limpiador casero). Presentan su proyecto y asumen compromisos ambientales. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre la química y el medio ambiente? ¿Cómo lo aprendí? ¿Cómo puede la química ayudar a cuidar la Madre Tierra? ¿Qué compromiso asumo? Valoramos la química responsable y nuestro papel en el cuidado del ambiente y el Vivir Bien. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el uso responsable de las sustancias químicas y el compromiso con el cuidado de la Madre Tierra y el Vivir Bien.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la contaminación química, la clasificación de residuos, la química verde y las alternativas sostenibles.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Diseña un proyecto de química verde para su escuela o comunidad y, si es posible, elabora un producto ecológico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química verde para la Madre Tierra',
    'Estudio de la química ambiental con un proyecto de química verde y la elaboración de un producto ecológico para la comunidad.',
    'productiva', 6, 'mixto', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '1°' AND c.trimestre = 3;


-- ─────────── iteracion-3p-secundaria-cienciassociales-1grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3p — Secundaria · Ciencias Sociales · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: las ciencias sociales y el tiempo histórico, el origen
--   de la humanidad, las primeras civilizaciones del mundo y las culturas de
--   Abya Yala (América precolombina).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',1,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de las ciencias sociales, el origen de la humanidad, las primeras civilizaciones y las culturas de Abya Yala, a través de la investigación y el análisis de fuentes, para fortalecer la identidad y el pensamiento crítico.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en tiempo histórico, primeras civilizaciones y Abya Yala. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','1°',1,1,
 'Analizamos los procesos históricos del origen de la humanidad, las primeras civilizaciones del mundo y las culturas precolombinas de América, valorando la diversidad cultural y los saberes ancestrales, para construir una identidad crítica y descolonizadora.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis histórico e identidad descolonizadora. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',1,
 'Las ciencias sociales y el tiempo histórico',
 'Las ciencias sociales: qué estudian (historia, geografía, economía, sociología, antropología). La historia y el tiempo histórico. Las fuentes históricas (escritas, orales, materiales). La línea de tiempo, la cronología y la periodización. Las edades de la historia. La importancia de conocer el pasado para comprender el presente. La interpretación crítica de la historia.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','1°',1,
 'El origen de la humanidad y las primeras sociedades',
 'El origen del ser humano y el proceso de hominización. El Paleolítico: los cazadores-recolectores, el nomadismo, el dominio del fuego y las herramientas. La revolución del Neolítico: la agricultura, la ganadería, el sedentarismo y las primeras aldeas. La división del trabajo y la organización social. El poblamiento de América.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','1°',1,
 'Las primeras civilizaciones del mundo',
 'Las primeras civilizaciones de la Antigüedad: Mesopotamia, Egipto, India y China; Grecia y Roma. Las características de una civilización: ciudades, escritura, organización política, religión, tecnología. Los aportes a la humanidad (la escritura, las leyes, las matemáticas, la arquitectura). La esclavitud y las desigualdades en el mundo antiguo.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','1°',1,
 'Las culturas de Abya Yala (América precolombina)',
 'Abya Yala: el nombre originario de América. El poblamiento y las grandes culturas precolombinas: en Mesoamérica los mayas y aztecas; en los Andes Tiwanaku y el Tawantinsuyu (incas), del que formó parte el actual territorio boliviano. La cosmovisión andina, la organización (ayllu, ayni, mita), la agricultura y la tecnología. Los pueblos de tierras bajas. El legado vivo.',
 6, 6, 'Educación descolonizadora', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Detectives del tiempo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='Las ciencias sociales y el tiempo histórico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Llevamos al aula distintas "fuentes" (una foto antigua, un objeto viejo, un relato de un abuelo, un documento). Los estudiantes analizan qué nos dice cada una sobre el pasado. Conversamos: ¿cómo sabemos lo que pasó antes? ¿qué estudian las ciencias sociales? Recogemos sus ideas sobre el tiempo y la historia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos las CIENCIAS SOCIALES (historia, geografía, economía, sociología, antropología) y el TIEMPO HISTÓRICO. Conocemos las FUENTES históricas (escritas, orales, materiales), la LÍNEA DE TIEMPO, la cronología y la PERIODIZACIÓN (las edades de la historia). Reflexionamos sobre la importancia de conocer el pasado y la interpretación CRÍTICA de la historia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes clasifican distintas fuentes históricas y elaboran una línea de tiempo de las edades de la historia con sus hitos. Cada estudiante construye una "línea de tiempo personal o familiar" usando fuentes (fotos, testimonios). En grupos analizan una fuente y deducen información del pasado, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ciencias sociales y el tiempo histórico? ¿Cómo lo aprendí? ¿Por qué es importante usar fuentes para conocer el pasado? ¿Cómo nos ayuda la historia a entender el presente? Valoramos la historia como herramienta para comprender quiénes somos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la historia y las fuentes para comprender el presente y demuestra una actitud crítica e investigadora.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende qué estudian las ciencias sociales, el tiempo histórico, las fuentes y la periodización de la historia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Clasifica fuentes históricas y elabora líneas de tiempo, deduciendo información del pasado a partir de las fuentes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Detectives del tiempo',
    'Estudio de las ciencias sociales y el tiempo histórico con el análisis de fuentes y la elaboración de líneas de tiempo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "De la caverna a la aldea"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='El origen de la humanidad y las primeras sociedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos imágenes de herramientas de piedra, pinturas rupestres y la evolución humana. Los estudiantes imaginan cómo vivían los primeros seres humanos: qué comían, dónde dormían, cómo se protegían. Conversamos sobre el gran cambio que significó aprender a cultivar. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos el ORIGEN del ser humano y la HOMINIZACIÓN. Conocemos el PALEOLÍTICO (cazadores-recolectores, nomadismo, el fuego, las herramientas) y la REVOLUCIÓN DEL NEOLÍTICO (agricultura, ganadería, sedentarismo, primeras aldeas). Comprendemos la división del trabajo y la organización social, y el POBLAMIENTO DE AMÉRICA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo entre el Paleolítico y el Neolítico (vida, alimentación, organización). En grupos representan o ilustran cómo la agricultura cambió la vida humana. Investigan cómo se pobló América y elaboran un mapa o esquema del proceso. Presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el origen de la humanidad? ¿Cómo lo aprendí? ¿Por qué la agricultura cambió tanto la vida humana? ¿Qué herencias de esas primeras sociedades conservamos? Valoramos el largo camino de la humanidad y los saberes ancestrales sobre la tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el proceso de desarrollo de la humanidad y los saberes ancestrales sobre la tierra y la organización social.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el origen del ser humano, el Paleolítico, la revolución neolítica y el poblamiento de América.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara el Paleolítico y el Neolítico y representa el cambio de la agricultura y el poblamiento de América.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'De la caverna a la aldea',
    'Estudio del origen de la humanidad y la revolución neolítica con cuadros comparativos y el poblamiento de América.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las cunas de la civilización"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='Las primeras civilizaciones del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de las pirámides de Egipto, la escritura cuneiforme, el Coliseo romano y la Gran Muralla. Los estudiantes conversan sobre qué tienen en común estas culturas y qué aportes nuestros provienen de ellas (la escritura, las leyes, los números). Ubican estas civilizaciones en un mapa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos las primeras CIVILIZACIONES de la Antigüedad (Mesopotamia, Egipto, India, China, Grecia y Roma) y las CARACTERÍSTICAS de una civilización (ciudades, escritura, organización política, religión, tecnología). Reconocemos sus APORTES a la humanidad (escritura, leyes, matemáticas, arquitectura) y reflexionamos críticamente sobre la esclavitud y las desigualdades del mundo antiguo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una civilización antigua y elaboran una ficha-cartel con su ubicación, organización, religión, tecnología y aportes. Construimos una línea de tiempo y un mapa de las civilizaciones antiguas. Cada grupo presenta su civilización e identifica un aporte que aún usamos hoy. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las primeras civilizaciones? ¿Cómo lo aprendí? ¿Qué aportes de ellas usamos hoy? ¿Por qué es importante mirar críticamente también sus desigualdades? Valoramos la herencia cultural de la humanidad con sentido crítico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora los aportes de las civilizaciones antiguas y analiza con sentido crítico sus desigualdades.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las características de las primeras civilizaciones del mundo y sus aportes a la humanidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una civilización antigua y la presenta ubicándola en el tiempo y el espacio e identificando sus aportes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las cunas de la civilización',
    'Investigación de las primeras civilizaciones del mundo y sus aportes con líneas de tiempo y un mapa histórico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Abya Yala: raíces de nuestra América"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=1 AND titulo='Las culturas de Abya Yala (América precolombina)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de Tiwanaku, Machu Picchu, las pirámides mayas y aztecas. Los estudiantes reconocen lo que saben y conversan sobre el nombre "Abya Yala". Recuperan lo aprendido en primaria sobre Tiwanaku y el Tawantinsuyu y comparten saberes de sus familias sobre la cultura andina. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos ABYA YALA (nombre originario de América) y las grandes CULTURAS PRECOLOMBINAS: en Mesoamérica los MAYAS y AZTECAS; en los Andes TIWANAKU y el TAWANTINSUYU (incas), del que formó parte el actual territorio boliviano. Conocemos la COSMOVISIÓN andina, la organización (AYLLU, AYNI, MITA), la agricultura y la tecnología, y los pueblos de tierras bajas, valorando el legado vivo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una cultura de Abya Yala (Tiwanaku, Tawantinsuyu, mayas, aztecas) y elaboran un informe con su organización, cosmovisión, aportes y tecnología. Comparan la organización comunitaria andina (ayllu, ayni) con formas actuales. Cada grupo presenta el legado vivo de esa cultura en la Bolivia de hoy. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las culturas de Abya Yala? ¿Cómo lo aprendí? ¿Qué saberes ancestrales (ayni, cosmovisión, agricultura) siguen vivos hoy? ¿Por qué es importante valorar nuestras raíces originarias? Valoramos con orgullo la herencia de los pueblos de Abya Yala como base de nuestra identidad plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora con orgullo la herencia de los pueblos de Abya Yala y los saberes ancestrales como base de la identidad plurinacional.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las culturas precolombinas de Abya Yala, su cosmovisión, organización (ayllu, ayni, mita) y aportes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una cultura de Abya Yala y presenta su organización, cosmovisión y legado vivo en la actualidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Abya Yala: raíces de nuestra América',
    'Investigación de las culturas precolombinas de Abya Yala, su cosmovisión y organización y su legado vivo en Bolivia.',
    'cultural', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '1°' AND c.trimestre = 1;


-- ─────────── iteracion-3q-secundaria-cienciassociales-1grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3q — Secundaria · Ciencias Sociales · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: la conquista de América y los Andes, la Colonia,
--   las resistencias indígenas y la geografía del espacio y América.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',2,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de la conquista de América, la Colonia, las resistencias indígenas y la geografía del continente, a través del análisis crítico de fuentes, para valorar la lucha de los pueblos y fortalecer una identidad descolonizadora.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante A: énfasis en conquista, colonia, resistencias y geografía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','1°',2,1,
 'Analizamos los procesos de la conquista y la Colonia, las rebeliones indígenas y la geografía de América, valorando la memoria de las luchas de los pueblos, para construir una mirada crítica del pasado y del territorio.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis crítico y memoria de las luchas. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',2,
 'La conquista de América y de los Andes',
 'La expansión europea y los "descubrimientos" (siglo XV-XVI). La llegada de los españoles a América y al territorio andino. El encuentro/choque de dos mundos: las armas, los caballos y las enfermedades. La caída del Tawantinsuyu (Pizarro y Atahualpa). Las consecuencias demográficas, culturales y económicas para los pueblos originarios. La visión crítica de la conquista.',
 1, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','1°',2,
 'La Colonia y el sistema colonial',
 'La organización política y administrativa de la Colonia (virreinatos, audiencias). La sociedad colonial estamental (peninsulares, criollos, mestizos, indígenas, afrodescendientes). La economía colonial: el Cerro Rico de Potosí, la mita minera y la explotación. La encomienda y el tributo. La Iglesia, la evangelización y el sincretismo cultural. El legado colonial.',
 2, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','1°',2,
 'Resistencias y rebeliones indígenas',
 'La resistencia de los pueblos originarios desde la conquista. Las grandes sublevaciones del siglo XVIII: la Gran Rebelión de 1781 con Túpac Katari y Bartolina Sisa (cerco a La Paz) y Tomás Katari. Otros líderes y movimientos. El significado de la resistencia para la dignidad de los pueblos. La memoria de la lucha y su vigencia en la identidad plurinacional.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',2,
 'Geografía: el espacio y el continente americano',
 'La geografía como ciencia del espacio y el territorio. Los componentes del espacio geográfico (naturales y humanos). El continente americano: relieve, climas, hidrografía y regiones. Los países de América y su división. La ubicación de Bolivia en América del Sur. La relación entre la geografía y la historia de los pueblos. El uso de mapas temáticos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El choque de dos mundos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='La conquista de América y de los Andes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Leemos dos relatos de la conquista: uno desde la mirada europea y otro desde la mirada indígena. Los estudiantes comparan las dos versiones de un mismo hecho. Conversamos: ¿por qué la historia se cuenta distinto según quién la narra? Recuperan lo aprendido sobre el Tawantinsuyu. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la EXPANSIÓN europea y la llegada de los españoles a América y a los Andes. Analizamos el ENCUENTRO/CHOQUE de dos mundos (armas, caballos, enfermedades) y la CAÍDA del Tawantinsuyu (Pizarro y Atahualpa). Comprendemos las CONSECUENCIAS demográficas, culturales y económicas para los pueblos originarios y construimos una visión CRÍTICA de la conquista. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un cuadro de causas y consecuencias de la conquista y una línea de tiempo de los hechos. Analizan fuentes desde ambas miradas (europea e indígena) y redactan un texto que contraste las dos versiones. Presentan una reflexión crítica sobre la conquista. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la conquista de América y los Andes? ¿Cómo lo aprendí? ¿Por qué es importante conocer las distintas miradas de la historia? ¿Qué consecuencias de la conquista perduran? Valoramos la memoria histórica y la mirada descolonizadora del pasado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica de los pueblos originarios y asume una mirada crítica y descolonizadora de la conquista.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el proceso de la conquista de América y los Andes, sus causas, hechos y consecuencias para los pueblos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza fuentes desde distintas miradas y elabora cuadros de causas-consecuencias y una reflexión crítica de la conquista.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El choque de dos mundos',
    'Estudio crítico de la conquista de América y los Andes contrastando las miradas europea e indígena.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La sombra del Cerro Rico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='La Colonia y el sistema colonial';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes del Cerro Rico de Potosí y de la sociedad colonial. Conversamos sobre la frase "valía un Potosí" y qué significa. Los estudiantes plantean cómo era la vida en la Colonia y quiénes trabajaban en las minas. Recuperan lo aprendido en primaria sobre la mita. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la ORGANIZACIÓN de la Colonia (virreinatos, audiencias) y la SOCIEDAD COLONIAL estamental (peninsulares, criollos, mestizos, indígenas, afrodescendientes). Analizamos la ECONOMÍA colonial: el CERRO RICO de Potosí, la MITA minera, la encomienda y el tributo. Estudiamos la IGLESIA, la evangelización y el SINCRETISMO cultural, y el legado colonial. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una pirámide de la sociedad colonial explicando cada grupo y un esquema de la economía colonial (de la plata de Potosí a Europa). En grupos investigan un aspecto (la mita, el sincretismo, Potosí) y lo presentan. Cada estudiante reflexiona por escrito sobre las injusticias del sistema colonial. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Colonia y el sistema colonial? ¿Cómo lo aprendí? ¿Por qué Potosí fue tan importante y a la vez tan trágico? ¿Qué herencias coloniales reconocemos hoy? Valoramos la comprensión crítica del pasado colonial para entender las desigualdades del presente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Analiza con sentido crítico las injusticias del sistema colonial y valora la memoria de los pueblos explotados.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la organización política, social y económica de la Colonia, la mita de Potosí y el sincretismo cultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora esquemas de la sociedad y la economía colonial e investiga un aspecto de la vida colonial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La sombra del Cerro Rico',
    'Estudio del sistema colonial, la sociedad estamental y la economía de la plata de Potosí con análisis crítico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Voces de resistencia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='Resistencias y rebeliones indígenas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de Túpac Katari y Bartolina Sisa y la frase "Volveré y seré millones". Preguntamos por qué hay calles, plazas y un satélite con esos nombres. Los estudiantes conversan sobre por qué los pueblos se rebelaron contra el sistema colonial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la RESISTENCIA de los pueblos originarios desde la conquista y las grandes SUBLEVACIONES del siglo XVIII: la GRAN REBELIÓN de 1781 con TÚPAC KATARI y BARTOLINA SISA (cerco a La Paz) y TOMÁS KATARI. Conocemos otros líderes y movimientos. Comprendemos el SIGNIFICADO de la resistencia para la dignidad de los pueblos y su vigencia en la identidad plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan a un líder o movimiento de la resistencia indígena y elaboran una "ficha biográfica histórica" (quién fue, qué hizo, por qué luchó, su legado). Montamos una galería "Voces de resistencia" y cada grupo expone. Cada estudiante escribe qué valor de estos líderes admira y por qué sigue vigente. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las resistencias y rebeliones indígenas? ¿Cómo lo aprendí? ¿Por qué Túpac Katari y Bartolina Sisa son símbolos hoy? ¿Qué injusticias actuales requieren que sigamos luchando? Valoramos la lucha por la dignidad como herencia viva de nuestros pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la lucha de los pueblos indígenas por la dignidad y la justicia y reconoce su legado en la identidad plurinacional.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las resistencias y rebeliones indígenas, en especial la Gran Rebelión de 1781, y su significado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga y presenta a un líder o movimiento de la resistencia indígena y su legado vigente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Voces de resistencia',
    'Investigación de las rebeliones indígenas (Túpac Katari, Bartolina Sisa) con una galería de líderes y su legado.',
    'cultural', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El territorio americano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='Geografía: el espacio y el continente americano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de América y ubicamos Bolivia y los países vecinos. Los estudiantes describen los grandes paisajes del continente (los Andes, el Amazonas, las llanuras). Conversamos cómo la geografía influyó en la historia de los pueblos (dónde se asentaron, qué producían). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la GEOGRAFÍA como ciencia del espacio y los COMPONENTES del espacio geográfico (naturales y humanos). Conocemos el CONTINENTE AMERICANO: su relieve, climas, hidrografía y regiones, y los PAÍSES de América y su división. Ubicamos a Bolivia en América del Sur y analizamos la RELACIÓN entre la geografía y la historia de los pueblos, usando MAPAS TEMÁTICOS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran mapas temáticos de América (relieve, climas o países) y una ficha de una región del continente. Analizan cómo la geografía influyó en una cultura precolombina (por qué los incas se desarrollaron en los Andes). Presentan la relación entre el territorio y la vida de los pueblos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía de América? ¿Cómo lo aprendí? ¿Cómo influye la geografía en la historia y la vida de los pueblos? ¿Cómo se ubica Bolivia en el continente? Valoramos la geografía para comprender la relación entre los pueblos y su territorio. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la relación entre los pueblos y su territorio y muestra interés por conocer la geografía de América.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el espacio geográfico, la geografía del continente americano y la ubicación de Bolivia en él.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora mapas temáticos de América y analiza la influencia de la geografía en la historia de los pueblos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El territorio americano',
    'Estudio de la geografía de América con mapas temáticos y la relación entre el territorio y la historia de los pueblos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '1°' AND c.trimestre = 2;


-- ─────────── iteracion-3r-secundaria-cienciassociales-1grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3r — Secundaria · Ciencias Sociales · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: la independencia y el nacimiento de Bolivia, el Estado
--   Plurinacional, los derechos humanos y la ciudadanía, y Bolivia en el
--   mundo y la diversidad cultural.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',3,1,
 'Desarrollamos la conciencia histórica y ciudadana mediante el estudio de la independencia y el nacimiento de Bolivia, el Estado Plurinacional, los derechos humanos y la diversidad cultural, para fortalecer la identidad, la ciudadanía democrática y el compromiso con la comunidad.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en independencia, Estado, DDHH y diversidad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','1°',3,1,
 'Analizamos el proceso de la independencia y la organización del Estado Plurinacional, y ejercemos los derechos humanos y la ciudadanía valorando la diversidad cultural de Bolivia y el mundo, para asumir un compromiso democrático y descolonizador.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en ciudadanía democrática y compromiso. Verbo: Analizamos y ejercemos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',3,
 'La independencia y el nacimiento de Bolivia',
 'Las causas de la independencia (ideas ilustradas, crisis del imperio español, desigualdades). El Primer Grito Libertario de 1809 (Chuquisaca y La Paz). La guerra de la independencia (1809-1825) y las republiquetas; las heroínas y héroes (Juana Azurduy, Pedro Domingo Murillo). Bolívar y Sucre. La fundación de Bolivia el 6 de agosto de 1825 y la primera Constitución.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',3,
 'El Estado Plurinacional de Bolivia',
 'Bolivia como Estado Plurinacional (CPE 2009, Art. 1): reconocimiento de 36 naciones y pueblos indígena originario campesinos. La Constitución Política del Estado y el proceso constituyente. Los cuatro órganos del Estado (Ejecutivo, Legislativo, Judicial, Electoral). Las autonomías. La democracia intercultural (representativa, directa y comunitaria). Los símbolos del Estado Plurinacional.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',3,
 'Derechos humanos y ciudadanía',
 'Los derechos humanos: características (universales, inalienables, indivisibles). Las generaciones de derechos. La Declaración Universal de DDHH (1948) y los derechos en la CPE 2009. Los derechos de la niñez y la adolescencia (CDN). La ciudadanía: derechos y deberes. La participación democrática y la cultura de paz. La equidad de género y la no discriminación.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',3,
 'Bolivia en el mundo y la diversidad cultural',
 'Bolivia en América del Sur y el mundo: fronteras y países vecinos. La integración regional (CAN, MERCOSUR, UNASUR/CELAC, nociones). La diversidad cultural de Bolivia y del mundo: pueblos, lenguas y culturas. La interculturalidad y el respeto a la diversidad. La globalización y sus efectos (nociones). La identidad cultural en un mundo interconectado.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El nacimiento de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='La independencia y el nacimiento de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre qué celebramos el 6 de agosto y el 16 de julio. Mostramos imágenes de los próceres y de Juana Azurduy. Los estudiantes recuperan lo aprendido en primaria y plantean cómo un territorio colonial llegó a ser un país libre. Reflexionan sobre el papel de las mujeres en la independencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos las CAUSAS de la independencia y el PRIMER GRITO LIBERTARIO de 1809 (Chuquisaca y La Paz). Conocemos la GUERRA de la independencia y las REPUBLIQUETAS, las HEROÍNAS y HÉROES (Juana Azurduy, Pedro Domingo Murillo), el papel de BOLÍVAR y SUCRE, y la FUNDACIÓN de Bolivia el 6 de agosto de 1825 y la primera Constitución. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran una línea de tiempo de la independencia (1809-1825) e investigan a un personaje, dando especial relevancia al papel de las mujeres. Preparan un "noticiero histórico" de un hecho clave (el primer grito, una batalla de Azurduy, la firma del Acta). Cada estudiante escribe una reflexión sobre el sentido de la libertad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la independencia y el nacimiento de Bolivia? ¿Cómo lo aprendí? ¿Qué heroína o héroe me inspira y por qué? ¿Cómo honro hoy la libertad conquistada? Valoramos la lucha por la libertad y la patria como un legado que debemos cuidar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la libertad y la independencia como conquistas del pueblo y honra a las heroínas y héroes de la patria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las causas, el proceso y los protagonistas de la independencia y el significado del 6 de agosto de 1825.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo de la independencia e investiga y presenta a un protagonista del proceso.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El nacimiento de Bolivia',
    'Estudio de la independencia con una línea de tiempo, un noticiero histórico y el papel de las heroínas y héroes.',
    'cultural', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Somos un Estado Plurinacional"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='El Estado Plurinacional de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿qué significa que Bolivia sea un "Estado Plurinacional"? Mostramos la wiphala junto a la bandera y los símbolos del Estado. Los estudiantes comentan qué autoridades conocen (presidente, gobernador, alcalde) y cómo se eligen. Plantean cómo se organiza nuestro país. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos a Bolivia como ESTADO PLURINACIONAL (CPE 2009): el reconocimiento de 36 naciones y pueblos. Conocemos la CONSTITUCIÓN y el proceso constituyente, los CUATRO ÓRGANOS del Estado (Ejecutivo, Legislativo, Judicial, Electoral), las AUTONOMÍAS y la DEMOCRACIA INTERCULTURAL (representativa, directa y comunitaria), y los símbolos del Estado Plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un esquema de los cuatro órganos del Estado con sus funciones y un cuadro de los tipos de democracia. Investigan qué es una autonomía y cómo participa la ciudadanía. Simulan una "asamblea" para tomar una decisión por democracia directa. Presentan cómo funciona el Estado Plurinacional. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado Plurinacional? ¿Cómo lo aprendí? ¿Por qué es importante que se reconozcan las naciones y pueblos? ¿Cómo puedo participar en la democracia? Valoramos el Estado Plurinacional como expresión de la diversidad y la democracia intercultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el Estado Plurinacional, la democracia intercultural y el reconocimiento de las naciones y pueblos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el carácter plurinacional del Estado, la CPE 2009, los cuatro órganos del Estado y la democracia intercultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Esquematiza los órganos del Estado y los tipos de democracia y participa en una simulación de democracia directa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos un Estado Plurinacional',
    'Estudio del Estado Plurinacional, sus órganos y la democracia intercultural con una simulación de asamblea.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Derechos para todas y todos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='Derechos humanos y ciudadanía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos casos cotidianos donde se respetan o vulneran derechos (discriminación, falta de acceso a la educación o salud). Los estudiantes identifican qué derecho está en juego en cada caso. Conversamos sobre sus propios derechos y deberes como adolescentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos los DERECHOS HUMANOS y sus características (universales, inalienables, indivisibles) y las GENERACIONES de derechos. Conocemos la DECLARACIÓN UNIVERSAL de DDHH (1948) y los derechos en la CPE 2009, los DERECHOS de la NIÑEZ y ADOLESCENCIA (CDN), la CIUDADANÍA (derechos y deberes), la participación democrática, la cultura de paz, la equidad de género y la no discriminación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un derecho humano y elaboran una campaña de difusión (afiche, dramatización, mensaje). Analizan un caso de vulneración y proponen cómo defenderlo y a qué instituciones acudir. Cada estudiante redacta su "carta de derechos y deberes" como ciudadano y estudiante. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los derechos humanos y la ciudadanía? ¿Cómo lo aprendí? ¿Cómo ejerzo mis derechos y cumplo mis deberes? ¿Qué hago ante una injusticia o discriminación? Valoramos los derechos humanos y la ciudadanía activa como base de la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora y respeta los derechos humanos, ejerce la ciudadanía activa y rechaza la discriminación en todas sus formas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los derechos humanos y sus características, los derechos de la niñez y la ciudadanía con sus derechos y deberes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un derecho humano, crea una campaña de difusión y propone cómo defender los derechos ante una vulneración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Derechos para todas y todos',
    'Estudio de los derechos humanos y la ciudadanía con una campaña de difusión y el análisis de casos de vulneración.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia en el mundo diverso"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='Bolivia en el mundo y la diversidad cultural';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Ubicamos a Bolivia y sus vecinos en el mapa de Sudamérica. Los estudiantes conversan sobre qué compartimos con otros países (comidas, música, idioma) y qué nos hace únicos. Analizamos productos y noticias que muestran cómo el mundo está interconectado (globalización). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos a BOLIVIA en América del Sur y el mundo: fronteras y países vecinos. Conocemos la INTEGRACIÓN regional (CAN, MERCOSUR, UNASUR/CELAC, nociones). Analizamos la DIVERSIDAD CULTURAL de Bolivia y del mundo (pueblos, lenguas, culturas), la INTERCULTURALIDAD y el respeto, y la GLOBALIZACIÓN y sus efectos, y la identidad cultural en un mundo interconectado. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un país vecino o un organismo de integración y lo presentan. Elaboran un mural de la diversidad cultural (de Bolivia y del mundo) destacando la interculturalidad. Debaten sobre las ventajas y los riesgos de la globalización para nuestra identidad cultural. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre Bolivia en el mundo y la diversidad cultural? ¿Cómo lo aprendí? ¿Cómo cuido mi identidad cultural en un mundo globalizado? ¿Por qué es valiosa la integración y el respeto a la diversidad? Valoramos nuestra identidad plurinacional y la convivencia intercultural en el mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la identidad plurinacional, la integración regional y el respeto a la diversidad cultural en un mundo interconectado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ubicación de Bolivia en el mundo, la integración regional, la diversidad cultural y la globalización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un país vecino u organismo de integración y debate sobre la globalización y la identidad cultural.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el mundo diverso',
    'Estudio de Bolivia en el mundo, la integración regional y la diversidad cultural con un debate sobre la globalización.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '1°' AND c.trimestre = 3;

