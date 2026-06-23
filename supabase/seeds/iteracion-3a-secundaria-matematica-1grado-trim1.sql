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
