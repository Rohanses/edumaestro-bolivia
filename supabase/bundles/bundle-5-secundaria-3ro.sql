-- ════════════════════════════════════════════════════════════════════
-- BUNDLE: Secundaria 3° (6 áreas)
-- Generado automáticamente. EJECUTAR UNA SOLA VEZ en el SQL Editor de Supabase.
-- PRERREQUISITO: las tablas del catálogo ya existen (schema-v2.sql aplicado).
-- Si lo corres dos veces se duplican los datos (no hay ON CONFLICT).
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-3ak-secundaria-matematica-3grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ak — Secundaria · Matemática · 3° Grado · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (álgebra y factorización) → fracciones
--   algebraicas, las funciones (lineal y afín), la función cuadrática y la
--   parábola, y la ecuación de segundo grado.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','3°',1,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de las fracciones algebraicas, las funciones lineales y cuadráticas y la ecuación de segundo grado, aplicándolos a la modelización y la resolución de problemas de la vida productiva y comunitaria, para fortalecer la abstracción, el razonamiento y la representación gráfica.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en funciones y ecuación de segundo grado. Verbo: Desarrollamos.'),
('Secundaria','Matemática','3°',1,1,
 'Aplicamos las operaciones con fracciones algebraicas, el análisis de las funciones lineales y cuadráticas y la resolución de ecuaciones de segundo grado en situaciones del contexto, desarrollando el cálculo algebraico, la modelización y la interpretación de gráficas con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, modelización y gráficas. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','3°',1,
 'Fracciones algebraicas',
 'La fracción algebraica como cociente de polinomios. La simplificación de fracciones algebraicas mediante la factorización (casos de 2°). Las operaciones: adición y sustracción (con común denominador), multiplicación y división de fracciones algebraicas. La simplificación de expresiones complejas. Las restricciones del dominio (valores que anulan el denominador). Aplicación a la resolución de problemas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',1,
 'Relaciones y funciones: la función lineal',
 'El concepto de relación y de función. El dominio y el rango. La representación de funciones (tabla, gráfica, fórmula). La función lineal y la función afín (y = mx + b). La pendiente como razón de cambio y la ordenada al origen. La gráfica de la recta. La proporcionalidad directa como función lineal. La modelización de situaciones del contexto (costos, distancias, producción).',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','3°',1,
 'La función cuadrática y la parábola',
 'La función cuadrática (y = ax² + bx + c) y su gráfica: la parábola. Los elementos de la parábola: vértice, eje de simetría, concavidad (según el signo de a), raíces o ceros e intersecciones con los ejes. La construcción de la gráfica a partir de una tabla y de los elementos. La interpretación de la parábola en fenómenos del contexto (trayectorias, áreas máximas).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',1,
 'La ecuación de segundo grado',
 'La ecuación de segundo grado (ax² + bx + c = 0). Los métodos de resolución: por factorización, por completación de cuadrados (noción) y por la fórmula general. El discriminante y el número de soluciones. La relación entre las raíces de la ecuación y los ceros de la función cuadrática. El planteo y la resolución de problemas del contexto mediante ecuaciones de segundo grado.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Fracciones con letras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=1 AND titulo='Fracciones algebraicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Recordamos cómo simplificamos y operamos fracciones numéricas (½ + ⅓) y planteamos lo mismo con letras: ¿cómo sumar o simplificar fracciones que tienen polinomios? Los estudiantes recuperan la factorización de 2° y descubren que es la clave para simplificar fracciones algebraicas, igual que descomponer en factores ayuda con las numéricas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la FRACCIÓN ALGEBRAICA (cociente de polinomios) y su SIMPLIFICACIÓN mediante la FACTORIZACIÓN. Establecemos las OPERACIONES: adición y sustracción con común denominador, multiplicación y división, y la simplificación de expresiones complejas. Insistimos en las RESTRICCIONES DEL DOMINIO (los valores que anulan el denominador no están permitidos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes simplifican y operan una batería de fracciones algebraicas factorizando numeradores y denominadores, e indican las restricciones del dominio en cada caso. Crean y resuelven un ejercicio que combine varias operaciones, lo intercambian con un compañero para su verificación y presentan los procedimientos justificando cada paso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fracciones algebraicas? ¿Cómo lo aprendí? ¿Por qué la factorización es tan útil para simplificar? ¿Por qué debo cuidar las restricciones del dominio? ¿Qué error cometí y cómo lo corregí? Valoramos el orden, el rigor y la conexión entre los temas del álgebra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden, rigor y perseverancia en el cálculo algebraico y valora la conexión entre los temas de la matemática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la fracción algebraica, su simplificación por factorización, sus operaciones y las restricciones del dominio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Simplifica y opera fracciones algebraicas factorizando e indica correctamente las restricciones del dominio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Fracciones con letras',
    'Estudio de las fracciones algebraicas y sus operaciones con simplificación por factorización y restricciones del dominio.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Funciones: relaciones que cambian"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=1 AND titulo='Relaciones y funciones: la función lineal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos situaciones donde una cantidad depende de otra: el costo de la gasolina según los litros, la distancia recorrida según el tiempo a velocidad constante, el sueldo según las horas trabajadas. Los estudiantes elaboran tablas y notan una regularidad. Recuperan la proporcionalidad de 2° y descubren la idea de función y de razón de cambio constante. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el concepto de RELACIÓN y de FUNCIÓN, el DOMINIO y el RANGO y las formas de representarla (TABLA, GRÁFICA, FÓRMULA). Estudiamos la FUNCIÓN LINEAL y AFÍN (y = mx + b), la PENDIENTE como razón de cambio y la ORDENADA AL ORIGEN, y la GRÁFICA de la recta. Relacionamos la proporcionalidad directa con la función lineal y modelamos situaciones del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes representan funciones lineales mediante tabla, fórmula y gráfica, e interpretan el significado de la pendiente y la ordenada al origen en contextos reales (un costo fijo más un costo por unidad). Modelan una situación de su entorno con una función lineal, la grafican y la usan para predecir valores, presentando su trabajo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones y la función lineal? ¿Cómo lo aprendí? ¿Qué significa la pendiente en una situación real? ¿Cómo me ayuda una función a predecir? ¿Dónde veo relaciones funcionales en mi vida? Valoramos las funciones como herramienta para describir y anticipar los cambios del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora las funciones como herramienta para describir y anticipar los cambios y demuestra rigor en la representación gráfica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el concepto de función, el dominio y el rango y la función lineal y afín con su pendiente y ordenada al origen.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Representa funciones lineales en tabla, fórmula y gráfica, interpreta la pendiente y modela situaciones del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Funciones: relaciones que cambian',
    'Estudio de las funciones y la función lineal con su representación gráfica y la modelización de situaciones del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La parábola: la función cuadrática"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=1 AND titulo='La función cuadrática y la parábola';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos la trayectoria de una pelota lanzada al aire, el chorro de agua de una fuente o la forma de una antena: todas describen una curva similar. Los estudiantes registran cómo la altura sube y baja y notan que no es una recta. Recuperan las funciones lineales y descubren un nuevo tipo de función, la cuadrática, y su gráfica: la parábola. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la FUNCIÓN CUADRÁTICA (y = ax² + bx + c) y su gráfica, la PARÁBOLA. Estudiamos sus ELEMENTOS: el VÉRTICE, el EJE DE SIMETRÍA, la CONCAVIDAD (según el signo de a) y las RAÍCES o ceros e intersecciones con los ejes. Aprendemos a construir la gráfica a partir de una tabla y de sus elementos, e interpretamos la parábola en fenómenos reales (trayectorias, áreas máximas). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes grafican funciones cuadráticas determinando el vértice, el eje de simetría, la concavidad y las raíces. Analizan un problema de optimización sencillo (el área máxima de un terreno rectangular con perímetro fijo) usando la parábola, y presentan sus gráficas e interpretaciones relacionando la curva con el fenómeno modelado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la función cuadrática y la parábola? ¿Cómo lo aprendí? ¿Por qué muchos fenómenos tienen forma de parábola? ¿Qué me dicen el vértice y las raíces sobre el problema? ¿Cómo me ayuda graficar a entender? Valoramos la matemática para descubrir los patrones y las formas que rigen la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática para descubrir los patrones de la naturaleza y demuestra rigor y curiosidad en el análisis gráfico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la función cuadrática y los elementos de la parábola (vértice, eje, concavidad, raíces) y su interpretación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Grafica funciones cuadráticas determinando sus elementos y las aplica a problemas de optimización del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La parábola: la función cuadrática',
    'Estudio de la función cuadrática y la parábola con el graficado de sus elementos y problemas de optimización.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Resolver lo cuadrático: la ecuación de segundo grado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=1 AND titulo='La ecuación de segundo grado';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos un problema: "Un terreno rectangular tiene 2 m más de largo que de ancho y su área es 48 m². ¿Cuáles son sus dimensiones?". Los estudiantes ven que al plantear la ecuación aparece un término al cuadrado y que no se resuelve como las de primer grado. Recuperan la parábola y sus raíces y descubren la ecuación de segundo grado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la ECUACIÓN DE SEGUNDO GRADO (ax² + bx + c = 0) y sus métodos de resolución: por FACTORIZACIÓN, por completación de cuadrados (noción) y por la FÓRMULA GENERAL. Estudiamos el DISCRIMINANTE y el número de soluciones (dos, una o ninguna real), y la relación entre las RAÍCES de la ecuación y los CEROS de la función cuadrática. Planteamos problemas del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven ecuaciones de segundo grado por factorización y por la fórmula general, y usan el discriminante para anticipar el número de soluciones. Plantean y resuelven problemas del contexto (áreas, números, movimiento) mediante ecuaciones cuadráticas, verifican las soluciones y descartan las que no tienen sentido físico, presentando sus procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ecuación de segundo grado? ¿Cómo lo aprendí? ¿Qué método me resulta más útil y cuándo? ¿Qué me dice el discriminante antes de resolver? ¿Por qué a veces descarto una solución? Valoramos la potencia del álgebra para resolver problemas que antes parecían imposibles. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y sentido crítico al resolver y verificar y valora la potencia del álgebra para resolver problemas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la ecuación de segundo grado, sus métodos de resolución, el discriminante y su relación con la función cuadrática.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve ecuaciones de segundo grado por factorización y fórmula general y plantea y verifica problemas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Resolver lo cuadrático: la ecuación de segundo grado',
    'Estudio de la ecuación de segundo grado (factorización y fórmula general) con el discriminante y problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '3°' AND c.trimestre = 1;


-- ─────────── iteracion-3al-secundaria-matematica-3grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3al — Secundaria · Matemática · 3° Grado · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (funciones y cuadráticas) → sistemas de
--   ecuaciones, inecuaciones, progresiones aritméticas y progresiones
--   geométricas e interés compuesto.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','3°',2,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los sistemas de ecuaciones, las inecuaciones y las progresiones aritméticas y geométricas, aplicándolos a la modelización y la resolución de problemas de la vida productiva y financiera, para fortalecer el razonamiento, el cálculo y la toma de decisiones.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en sistemas, inecuaciones y progresiones. Verbo: Desarrollamos.'),
('Secundaria','Matemática','3°',2,1,
 'Aplicamos la resolución de sistemas de ecuaciones e inecuaciones y el cálculo con progresiones aritméticas y geométricas y el interés compuesto en situaciones del contexto, desarrollando la modelización, el razonamiento y la educación financiera con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, modelización y educación financiera. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','3°',2,
 'Sistemas de ecuaciones',
 'Repaso del sistema de dos ecuaciones lineales con dos incógnitas (métodos de sustitución, igualación y reducción). La interpretación gráfica (rectas: solución única, sistema compatible, incompatible o indeterminado). Los sistemas de tres ecuaciones con tres incógnitas (método de reducción/eliminación). Los sistemas mixtos (una lineal y una cuadrática, noción). El planteo y la resolución de problemas del contexto mediante sistemas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',2,
 'Inecuaciones',
 'La desigualdad y la inecuación. Las propiedades de las desigualdades. Las inecuaciones de primer grado con una incógnita y su resolución; el conjunto solución y su representación en la recta y por intervalos. Los sistemas de inecuaciones lineales. La introducción a las inecuaciones de segundo grado (con apoyo de la parábola). La resolución de problemas con restricciones del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',2,
 'Progresiones aritméticas',
 'Las sucesiones numéricas y su regularidad. La progresión aritmética: el término general y la diferencia común (an = a1 + (n−1)d). El cálculo de un término cualquiera. La suma de los n primeros términos (Sn). La aplicación de las progresiones aritméticas a situaciones del contexto (ahorro constante, producción creciente, filas y patrones). La modelización de regularidades.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','3°',2,
 'Progresiones geométricas e interés compuesto',
 'La progresión geométrica: el término general y la razón común (an = a1·r^(n−1)). El cálculo de un término y la suma de los n primeros términos. La diferencia entre el crecimiento aritmético y el geométrico (lineal vs. exponencial). El interés simple y el interés compuesto como aplicación de las progresiones. La educación financiera: ahorro, préstamos y crecimiento. Problemas del contexto económico.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Varias ecuaciones a la vez"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Sistemas de ecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos un problema con tres datos desconocidos (las cantidades de tres productos comprados con tres pistas distintas). Los estudiantes ven que con una sola ecuación no alcanza y recuerdan los sistemas 2×2 de 2°. Descubren que para tres incógnitas hacen falta tres ecuaciones y se preguntan cómo resolver un sistema más grande. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos el SISTEMA 2×2 (sustitución, igualación, reducción) y su INTERPRETACIÓN GRÁFICA (solución única, compatible, incompatible o indeterminado). Estudiamos los SISTEMAS 3×3 con el método de REDUCCIÓN/ELIMINACIÓN escalonada y presentamos los sistemas MIXTOS (una lineal y una cuadrática, noción). Establecemos los pasos para plantear un sistema a partir de un problema. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven sistemas 2×2 y 3×3 por reducción y verifican las soluciones. Plantean y resuelven problemas del contexto (mezclas, precios, producción de tres rubros) mediante sistemas, e interpretan gráficamente algunos casos 2×2. Crean un problema que se modele con un sistema 3×3 y lo presentan al curso justificando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas de ecuaciones? ¿Cómo lo aprendí? ¿Por qué necesito tantas ecuaciones como incógnitas? ¿Qué método me resulta más eficiente? ¿Dónde modelo con sistemas situaciones reales? Valoramos el álgebra como herramienta poderosa para resolver problemas con varias condiciones a la vez. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y orden al resolver sistemas y valora el álgebra para resolver problemas con varias condiciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los sistemas de ecuaciones 2×2 y 3×3, sus métodos de resolución y su interpretación gráfica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve sistemas 2×2 y 3×3 por reducción, verifica las soluciones y plantea y resuelve problemas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Varias ecuaciones a la vez',
    'Estudio de los sistemas de ecuaciones 2×2 y 3×3 y sus métodos de resolución con la modelización de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cuando no todo es igual: las inecuaciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Inecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos situaciones con límites: "necesito al menos 60 puntos para aprobar", "el peso no debe superar los 20 kg", "con mi presupuesto puedo gastar como máximo cierta cantidad". Los estudiantes notan que muchas situaciones no son de igualdad sino de "mayor o menor que". Recuperan las ecuaciones de 1° y descubren las inecuaciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la DESIGUALDAD y la INECUACIÓN y las PROPIEDADES de las desigualdades (en especial el cambio de sentido al multiplicar por un negativo). Resolvemos INECUACIONES de primer grado, expresamos el CONJUNTO SOLUCIÓN en la recta y por INTERVALOS, y abordamos los SISTEMAS de inecuaciones lineales y una introducción a las inecuaciones de SEGUNDO GRADO con apoyo de la parábola. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven inecuaciones de primer grado y sistemas sencillos, representan las soluciones en la recta y por intervalos, y cuidan el cambio de sentido al multiplicar por negativos. Plantean y resuelven problemas con restricciones del contexto (presupuestos, capacidades, calificaciones) y presentan sus soluciones interpretando el conjunto solución. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las inecuaciones? ¿Cómo lo aprendí? ¿Qué diferencia hay entre una ecuación y una inecuación? ¿Por qué cambia el sentido al multiplicar por un negativo? ¿Dónde modelo con inecuaciones límites de la vida real? Valoramos la matemática para representar las condiciones y los límites de las situaciones cotidianas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra atención y rigor al manejar desigualdades y valora la matemática para representar límites y condiciones reales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la inecuación, las propiedades de las desigualdades, el conjunto solución y su representación por intervalos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve inecuaciones y sistemas de inecuaciones, representa el conjunto solución y modela problemas con restricciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuando no todo es igual: las inecuaciones',
    'Estudio de las inecuaciones y su conjunto solución con la representación por intervalos y problemas con restricciones del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Patrones que crecen: progresiones aritméticas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Progresiones aritméticas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos patrones que crecen de forma regular: las butacas de un teatro que aumentan de fila en fila, un ahorro de la misma cantidad cada semana, los peldaños de una construcción. Los estudiantes continúan las secuencias y buscan "la regla" para hallar cualquier término sin contar uno por uno. Descubren las sucesiones y las progresiones aritméticas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las SUCESIONES y la PROGRESIÓN ARITMÉTICA: la DIFERENCIA COMÚN (d) y el TÉRMINO GENERAL (an = a1 + (n−1)·d) para hallar cualquier término. Deducimos la fórmula de la SUMA de los n primeros términos (Sn). Aplicamos las progresiones aritméticas a situaciones del contexto (ahorro constante, producción creciente, patrones y filas) y a la modelización de regularidades. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan términos y sumas de progresiones aritméticas con las fórmulas, y resuelven problemas del contexto (cuánto ahorra alguien en un año aumentando un monto fijo, cuántos elementos hay en un patrón). Crean su propia progresión a partir de una situación real, la modelan y la presentan justificando el uso de las fórmulas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las progresiones aritméticas? ¿Cómo lo aprendí? ¿Por qué una fórmula me ahorra contar término a término? ¿Dónde veo crecimientos regulares en mi vida? ¿Cómo me ayuda esto a planificar un ahorro? Valoramos la matemática para descubrir patrones y planificar con anticipación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática para descubrir patrones y planificar con anticipación y demuestra rigor en el uso de las fórmulas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las sucesiones, la progresión aritmética, su término general y la suma de los n primeros términos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula términos y sumas de progresiones aritméticas y modela situaciones de crecimiento regular del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Patrones que crecen: progresiones aritméticas',
    'Estudio de las progresiones aritméticas (término general y suma) con la modelización de crecimientos regulares del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Crecer multiplicando: progresiones geométricas e interés"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=2 AND titulo='Progresiones geométricas e interés compuesto';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Comparamos dos ahorros: uno que suma siempre lo mismo y otro que cada período se multiplica por un factor. Planteamos la leyenda del tablero de ajedrez con granos que se duplican. Los estudiantes se asombran de lo rápido que crece lo segundo. Recuperan las progresiones aritméticas y descubren las geométricas y el crecimiento exponencial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la PROGRESIÓN GEOMÉTRICA: la RAZÓN COMÚN (r) y el TÉRMINO GENERAL (an = a1·r^(n−1)), y la SUMA de los n primeros términos. Distinguimos el crecimiento ARITMÉTICO (lineal) del GEOMÉTRICO (exponencial). Presentamos el INTERÉS SIMPLE y el INTERÉS COMPUESTO como aplicación de las progresiones y abordamos la EDUCACIÓN FINANCIERA (ahorro, préstamos, crecimiento). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan términos y sumas de progresiones geométricas y comparan, con una tabla y un gráfico, el interés simple y el compuesto sobre un mismo capital. Analizan un caso real de ahorro o de préstamo y calculan el monto final, reflexionando sobre el costo de un crédito, y presentan sus conclusiones con educación financiera. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las progresiones geométricas y el interés compuesto? ¿Cómo lo aprendí? ¿Por qué el crecimiento exponencial es tan rápido? ¿Cómo me ayuda entender el interés compuesto a decidir sobre ahorros y préstamos? ¿Qué cuidados tendré con los créditos? Valoramos la matemática financiera para tomar decisiones económicas responsables. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Asume decisiones económicas responsables y valora la matemática financiera para el ahorro y el manejo prudente del crédito.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la progresión geométrica, su término general y suma y el interés compuesto como crecimiento exponencial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula progresiones geométricas, compara interés simple y compuesto y resuelve problemas de ahorro y crédito del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Crecer multiplicando: progresiones geométricas e interés',
    'Estudio de las progresiones geométricas y el interés compuesto con la comparación de crecimientos y la educación financiera.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '3°' AND c.trimestre = 2;


-- ─────────── iteracion-3am-secundaria-matematica-3grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3am — Secundaria · Matemática · 3° Grado · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: las razones trigonométricas, la resolución de triángulos
--   rectángulos, la geometría analítica (la recta) y la estadística y la
--   probabilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','3°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de las razones trigonométricas, la resolución de triángulos rectángulos, la geometría analítica y la estadística, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer el razonamiento, la medición indirecta y el análisis de datos.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en trigonometría, geometría analítica y estadística. Verbo: Desarrollamos.'),
('Secundaria','Matemática','3°',3,1,
 'Aplicamos las razones trigonométricas, la geometría analítica de la recta y el análisis estadístico y probabilístico en situaciones del contexto, desarrollando la medición indirecta, la representación en el plano y la interpretación crítica de la información con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, medición indirecta y análisis de datos. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','3°',3,
 'Las razones trigonométricas',
 'El triángulo rectángulo y sus elementos (catetos, hipotenusa, ángulos agudos). Las razones trigonométricas de un ángulo agudo: seno, coseno y tangente (y sus recíprocas: cosecante, secante, cotangente). El cálculo de las razones a partir de los lados. Los valores de las razones para ángulos notables (30°, 45°, 60°). El uso de la tabla o la calculadora. La relación con el teorema de Pitágoras.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',3,
 'Resolución de triángulos rectángulos',
 'Resolver un triángulo rectángulo: hallar todos sus lados y ángulos. El uso de las razones trigonométricas y del teorema de Pitágoras. Los ángulos de elevación y de depresión. Las aplicaciones a la medición indirecta: alturas de edificios, árboles y montañas, anchura de ríos, pendientes y rampas. La resolución de problemas de la topografía, la construcción y la producción del contexto.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','3°',3,
 'Geometría analítica: la recta',
 'El plano cartesiano y las coordenadas de un punto. La distancia entre dos puntos y el punto medio de un segmento. La pendiente de una recta a partir de dos puntos. La ecuación de la recta (forma pendiente-ordenada y = mx + b, y forma general). Las rectas paralelas y perpendiculares. La representación gráfica. La aplicación de la geometría analítica a la modelización de situaciones del contexto.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','3°',3,
 'Estadística y probabilidad',
 'La estadística: variables, tablas de frecuencia con datos agrupados y gráficos. Las medidas de tendencia central (media, mediana, moda) y de dispersión (rango, varianza, desviación estándar) para datos agrupados. La interpretación crítica de la información. La probabilidad: espacio muestral, regla de Laplace y nociones de combinatoria (conteo). La probabilidad de sucesos simples y compuestos. El análisis de datos del contexto boliviano.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Los ángulos hablan: la trigonometría"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=3 AND titulo='Las razones trigonométricas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Dibujamos varios triángulos rectángulos con el mismo ángulo agudo pero distinto tamaño y medimos sus lados. Los estudiantes calculan los cocientes entre lados y se sorprenden al ver que, para un mismo ángulo, ese cociente siempre es igual sin importar el tamaño. Recuperan el teorema de Pitágoras de 2° y descubren las razones trigonométricas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el TRIÁNGULO RECTÁNGULO y las RAZONES TRIGONOMÉTRICAS de un ángulo agudo: SENO, COSENO y TANGENTE (y sus recíprocas). Aprendemos a calcularlas a partir de los lados, los valores para los ÁNGULOS NOTABLES (30°, 45°, 60°) y el uso de la tabla o la calculadora. Relacionamos las razones con el teorema de PITÁGORAS y la semejanza de triángulos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan las razones trigonométricas de ángulos dados a partir de los lados de triángulos, y obtienen lados o ángulos usando el seno, el coseno y la tangente. Elaboran una tabla de las razones de los ángulos notables y resuelven ejercicios variados, presentando sus procedimientos y verificando con el teorema de Pitágoras. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las razones trigonométricas? ¿Cómo lo aprendí? ¿Por qué el cociente entre lados depende solo del ángulo? ¿Cómo se conecta con la semejanza y con Pitágoras? ¿Para qué creo que servirá la trigonometría? Valoramos la elegancia de la matemática que relaciona los ángulos con las longitudes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la elegancia y la coherencia de la matemática y demuestra rigor y precisión en el cálculo trigonométrico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las razones trigonométricas (seno, coseno, tangente), su definición en el triángulo rectángulo y los ángulos notables.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula razones trigonométricas a partir de los lados y obtiene lados o ángulos usando seno, coseno y tangente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los ángulos hablan: la trigonometría',
    'Estudio de las razones trigonométricas del triángulo rectángulo con el cálculo de razones y los ángulos notables.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Medir lo inalcanzable con triángulos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=3 AND titulo='Resolución de triángulos rectángulos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos un reto: medir la altura de un poste, un árbol o el mástil de la escuela sin treparse. Los estudiantes proponen ideas y descubren que, midiendo una distancia en el suelo y el ángulo hacia la cima, pueden calcular la altura. Recuperan las razones trigonométricas y descubren la medición indirecta con triángulos rectángulos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la RESOLUCIÓN de un TRIÁNGULO RECTÁNGULO (hallar todos sus lados y ángulos) usando las razones trigonométricas y el teorema de Pitágoras. Definimos los ÁNGULOS DE ELEVACIÓN y DE DEPRESIÓN. Estudiamos las aplicaciones a la MEDICIÓN INDIRECTA (alturas, anchuras, pendientes y rampas) y a la topografía, la construcción y la producción del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'En grupos, los estudiantes resuelven triángulos rectángulos y problemas de ángulos de elevación y depresión. Realizan una medición indirecta real en la escuela o la comunidad (la altura de un edificio o un árbol) construyendo un goniómetro sencillo, calculan el resultado con trigonometría y lo presentan documentando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la resolución de triángulos rectángulos? ¿Cómo lo aprendí? ¿Cómo me permite la trigonometría medir lo que no puedo alcanzar? ¿En qué oficios se usa esto (topografía, construcción)? ¿Qué cuidé al medir? Valoramos la matemática como herramienta práctica y poderosa para el trabajo y la producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática como herramienta práctica para el trabajo y demuestra colaboración y precisión en la medición.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la resolución de triángulos rectángulos, los ángulos de elevación y depresión y la medición indirecta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve triángulos rectángulos y problemas de elevación y depresión y realiza una medición indirecta del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir lo inalcanzable con triángulos',
    'Estudio de la resolución de triángulos rectángulos con una medición indirecta real de alturas o distancias del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Puntos y rectas en el plano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=3 AND titulo='Geometría analítica: la recta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Usamos un mapa con cuadrícula o el plano del barrio y damos "coordenadas" a distintos lugares. Los estudiantes calculan, contando cuadras, la distancia entre dos puntos y trazan el camino más recto. Recuperan el plano cartesiano y las funciones lineales de 3° T1 y descubren que la geometría y el álgebra se unen en la geometría analítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el PLANO CARTESIANO y las COORDENADAS de un punto, la DISTANCIA entre dos puntos (con Pitágoras) y el PUNTO MEDIO de un segmento. Estudiamos la PENDIENTE de una recta a partir de dos puntos, la ECUACIÓN DE LA RECTA (formas pendiente-ordenada y general) y las rectas PARALELAS y PERPENDICULARES, con su representación gráfica y su aplicación a la modelización. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan distancias y puntos medios, determinan la pendiente y la ecuación de rectas que pasan por dos puntos y verifican si dos rectas son paralelas o perpendiculares. Representan en el plano una situación real (un trayecto, un terreno) con coordenadas y rectas, y presentan sus cálculos relacionando la geometría con el álgebra. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geometría analítica y la recta? ¿Cómo lo aprendí? ¿Cómo se unen el álgebra y la geometría en el plano? ¿Para qué sirve describir figuras con ecuaciones? ¿Dónde uso coordenadas en la vida (mapas, GPS)? Valoramos la unión de la geometría y el álgebra como una de las grandes ideas de la matemática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la unión de la geometría y el álgebra y demuestra precisión y orden en el trabajo en el plano cartesiano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las coordenadas, la distancia, el punto medio, la pendiente y la ecuación de la recta y las rectas paralelas y perpendiculares.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula distancias, pendientes y ecuaciones de rectas y representa situaciones del contexto en el plano cartesiano.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Puntos y rectas en el plano',
    'Estudio de la geometría analítica de la recta (distancia, pendiente, ecuación) con la representación de situaciones del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Datos y azar: estadística y probabilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='3°'
      AND trimestre=3 AND titulo='Estadística y probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Partimos de datos reales del curso o la comunidad (notas, estaturas, gastos) y de juegos de azar (dados, sorteos, una rifa). Los estudiantes se preguntan cómo resumir muchos datos en pocos números y cómo medir las posibilidades de ganar. Recuperan la estadística y la probabilidad de 2° y las profundizan con datos agrupados y conteo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la organización de DATOS AGRUPADOS en tablas de frecuencia y gráficos, y el cálculo de las MEDIDAS DE TENDENCIA CENTRAL (media, mediana, moda) y de DISPERSIÓN (rango, varianza, desviación estándar) para datos agrupados. En PROBABILIDAD repasamos el espacio muestral y la REGLA DE LAPLACE e introducimos nociones de COMBINATORIA (conteo) y la probabilidad de sucesos simples y compuestos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'En grupos, los estudiantes realizan una investigación estadística sobre un tema del contexto: recogen datos, los agrupan en intervalos, los grafican y calculan medidas de tendencia central y de dispersión, interpretando los resultados. Calculan probabilidades de experimentos sencillos usando el conteo y presentan un informe con conclusiones e interpretación crítica. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estadística y la probabilidad? ¿Cómo lo aprendí? ¿Por qué las medidas de dispersión completan lo que dice la media? ¿Cómo me ayuda la probabilidad a tomar decisiones y a no dejarme engañar por juegos de azar? ¿Cómo interpreto datos con sentido crítico? Valoramos el análisis de datos para una ciudadanía informada y decisiones responsables. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora el análisis de datos para una ciudadanía informada y demuestra honestidad y sentido crítico en el manejo de la información.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las medidas de tendencia central y de dispersión para datos agrupados y la probabilidad con la regla de Laplace y el conteo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Organiza datos agrupados, calcula medidas estadísticas y probabilidades e interpreta críticamente la información del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Datos y azar: estadística y probabilidad',
    'Estudio de la estadística de datos agrupados y la probabilidad con una investigación estadística del contexto boliviano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '3°' AND c.trimestre = 3;


-- ─────────── iteracion-3an-secundaria-comunicacion-3grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3an — Secundaria · Comunicación y Lenguajes · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec: el lenguaje y la comunicación (semiótica), la
--   novela y sus corrientes, la oración compuesta subordinada y los textos
--   académicos.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio del lenguaje y la comunicación, la novela y sus corrientes, la oración compuesta y la producción de textos académicos, para fortalecer el pensamiento crítico, la expresión escrita y la sensibilidad literaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en comunicación, novela y sintaxis avanzada. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','3°',1,1,
 'Comprendemos y producimos textos narrativos y académicos, analizamos los signos y la comunicación y aplicamos la oración compuesta subordinada, valorando la lengua como medio de conocimiento, creación e identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y análisis lingüístico. Verbo: Comprendemos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',1,
 'El lenguaje, la comunicación y los signos',
 'El lenguaje como capacidad humana y sistema de signos. La semiótica: el signo lingüístico (significante y significado) y los signos no lingüísticos (íconos, símbolos, señales). Las funciones del lenguaje (repaso y profundización). La comunicación verbal y no verbal y el lenguaje de la imagen. La lengua como construcción social y cultural. La intención comunicativa y la interpretación del mensaje.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',1,
 'La novela y las corrientes narrativas',
 'La novela como género narrativo mayor y su evolución. Las corrientes narrativas (realismo, novela contemporánea). La estructura compleja del relato: narrador, tiempo, espacio y personajes redondos. La novela hispanoamericana y boliviana. La lectura de una novela o fragmentos y su análisis. La producción de un relato extenso con planificación. El placer de la lectura literaria.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',1,
 'La oración compuesta subordinada',
 'Repaso de la oración compuesta (coordinación y yuxtaposición). La subordinación: la proposición subordinada y el nexo. Las proposiciones subordinadas sustantivas, adjetivas (de relativo) y adverbiales (de tiempo, lugar, modo, causa, condición, etc.). El análisis sintáctico de la oración compuesta. El uso de la subordinación para expresar relaciones complejas de ideas con cohesión y precisión.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',1,
 'La comprensión y producción de textos académicos',
 'Los textos académicos: el resumen, el informe, la reseña y la monografía escolar. La estructura y las características del lenguaje académico (objetividad, claridad, precisión). La búsqueda y la evaluación de fuentes confiables. La cita y la referencia bibliográfica (evitar el plagio). La paráfrasis. La planificación, la textualización y la revisión. La presentación formal de un trabajo escrito.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo de los signos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='El lenguaje, la comunicación y los signos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos señales de tránsito, logos, emojis, banderas y gestos, junto a palabras. Los estudiantes notan que comunicamos con muchos signos, no solo con palabras, y conversan sobre cómo interpretamos cada uno. Recuperan el proceso de la comunicación de 1° y 2° y descubren la semiótica: la ciencia de los signos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el LENGUAJE como sistema de SIGNOS y la SEMIÓTICA: el SIGNO LINGÜÍSTICO (significante y significado) y los signos NO LINGÜÍSTICOS (íconos, símbolos, señales). Profundizamos las FUNCIONES del lenguaje, la comunicación VERBAL y NO VERBAL y el lenguaje de la IMAGEN. Reflexionamos sobre la lengua como construcción social y la INTENCIÓN comunicativa y la interpretación del mensaje. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un conjunto de signos (publicidad, señalética, símbolos culturales) distinguiendo significante, significado e intención. En grupos, diseñan un sistema de signos o una infografía para comunicar un mensaje a la comunidad (una campaña), justificando cada elección, y lo presentan analizando su poder comunicativo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el lenguaje y los signos? ¿Cómo lo aprendí? ¿Por qué comunicamos con tantos signos distintos? ¿Cómo influyen los signos en lo que pensamos y sentimos? ¿Cómo interpreto críticamente los mensajes que recibo? Valoramos la comunicación consciente y crítica en un mundo lleno de signos e imágenes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación consciente y crítica y demuestra una actitud reflexiva ante los signos y los mensajes del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el signo lingüístico y no lingüístico, la semiótica, las funciones del lenguaje y la comunicación verbal y no verbal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza signos distinguiendo significante, significado e intención y diseña un mensaje comunicativo para la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de los signos',
    'Estudio del lenguaje, la semiótica y los signos con el análisis de mensajes y el diseño de una campaña comunicativa.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La novela: grandes historias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='La novela y las corrientes narrativas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comentamos novelas o películas basadas en novelas que conocen los estudiantes y conversamos sobre qué hace memorable a una gran historia: personajes complejos, un mundo creíble, un conflicto profundo. Recuperan el cuento y la novela de 2° y profundizan en la novela como gran obra narrativa y sus corrientes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la NOVELA como género narrativo mayor y su EVOLUCIÓN, y las CORRIENTES NARRATIVAS (realismo, novela contemporánea). Profundizamos la ESTRUCTURA compleja del relato: NARRADOR, tiempo, espacio y PERSONAJES REDONDOS. Presentamos la novela HISPANOAMERICANA y BOLIVIANA y promovemos la lectura de una novela o fragmentos y su análisis con placer literario. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen una novela breve o fragmentos y la analizan (narrador, tiempo, espacio, personajes, corriente) en una ficha o ensayo de lectura. Luego planifican y escriben el inicio de un relato extenso propio con un personaje complejo y un conflicto, y lo comparten en un círculo de lectura y escritura del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la novela y las corrientes narrativas? ¿Cómo lo aprendí? ¿Qué hace que una novela me atrape? ¿Cómo construye el autor personajes y mundos creíbles? ¿Qué disfruté al leer y al escribir? Valoramos la novela como ventana a otras vidas y la lectura como fuente de conocimiento, empatía y disfrute. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Disfruta la lectura de novelas, valora la literatura como fuente de empatía y conocimiento y cultiva el hábito lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la novela como género, sus corrientes narrativas y la estructura compleja del relato (narrador, tiempo, personajes).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza una novela o fragmentos y planifica y escribe el inicio de un relato extenso con personaje y conflicto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La novela: grandes historias',
    'Estudio de la novela y las corrientes narrativas con el análisis de una obra y la escritura del inicio de un relato extenso.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ideas dentro de ideas: la subordinación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='La oración compuesta subordinada';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos "Llegó tarde. Perdió el bus." con "Llegó tarde porque perdió el bus que pasa a las siete". Los estudiantes notan que la segunda expresa relaciones más ricas entre las ideas (causa, especificación). Recuperan la oración compuesta de 2° y descubren la subordinación, donde una proposición depende de otra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Repasamos la COORDINACIÓN y la YUXTAPOSICIÓN y profundizamos la SUBORDINACIÓN: la PROPOSICIÓN SUBORDINADA y el NEXO. Estudiamos las subordinadas SUSTANTIVAS, ADJETIVAS (de relativo) y ADVERBIALES (de tiempo, lugar, modo, causa, condición, etc.) y el ANÁLISIS SINTÁCTICO de la oración compuesta. Mostramos cómo la subordinación expresa relaciones complejas con cohesión y precisión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes identifican y clasifican proposiciones subordinadas en textos reales y analizan sintácticamente oraciones compuestas. Transforman series de oraciones simples en oraciones con subordinación adecuada y reescriben un párrafo propio enriqueciendo las relaciones entre ideas, comparando ambas versiones y presentando el resultado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración compuesta subordinada? ¿Cómo lo aprendí? ¿Por qué la subordinación me permite expresar ideas más complejas? ¿Qué tipo de subordinada me cuesta más reconocer? ¿Cómo mejora mi escritura al usarlas bien? Valoramos la sintaxis como herramienta del pensamiento complejo y la expresión precisa. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra rigor y cuidado en el uso de la lengua y valora la sintaxis como herramienta del pensamiento complejo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la subordinación y las proposiciones subordinadas sustantivas, adjetivas y adverbiales y su análisis sintáctico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Identifica y clasifica proposiciones subordinadas, analiza oraciones compuestas y enriquece sus textos con subordinación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ideas dentro de ideas: la subordinación',
    'Estudio de la oración compuesta subordinada y su análisis sintáctico con el enriquecimiento de textos propios.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Escribir para aprender: textos académicos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=1 AND titulo='La comprensión y producción de textos académicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Revisamos un trabajo escolar bien hecho y otro improvisado y comparamos: ¿cuál tiene fuentes, orden, lenguaje claro? Los estudiantes reconocen que los trabajos académicos tienen reglas propias. Recuperan el texto expositivo y la investigación de 2° y avanzan a producir textos académicos formales como la monografía y la reseña. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los TEXTOS ACADÉMICOS: el RESUMEN, el INFORME, la RESEÑA y la MONOGRAFÍA escolar, y las características del LENGUAJE ACADÉMICO (objetividad, claridad, precisión). Estudiamos la BÚSQUEDA y EVALUACIÓN de fuentes confiables, la CITA y la REFERENCIA bibliográfica (evitar el PLAGIO), la PARÁFRASIS y el proceso de planificar, textualizar y revisar, con la presentación formal del trabajo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes elaboran una monografía o reseña breve sobre un tema de su interés: delimitan el tema, consultan y evalúan fuentes, redactan con lenguaje académico, citan correctamente y presentan el trabajo con su estructura formal (portada, índice, desarrollo, bibliografía). Coevalúan los trabajos con una pauta y los exponen. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos académicos? ¿Cómo lo aprendí? ¿Por qué debo citar y no copiar (honestidad académica)? ¿Cómo me servirá esto en mi futuro estudio y trabajo? ¿Qué mejoré en mi forma de escribir? Valoramos la honestidad intelectual y la escritura académica como herramienta para aprender y construir conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra honestidad intelectual al citar las fuentes y valora la escritura académica como herramienta para construir conocimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los textos académicos, las características del lenguaje académico y las normas de cita y referencia bibliográfica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Elabora una monografía o reseña con lenguaje académico, fuentes evaluadas, citas correctas y presentación formal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir para aprender: textos académicos',
    'Estudio de los textos académicos con la elaboración de una monografía o reseña con fuentes citadas y presentación formal.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '3°' AND c.trimestre = 1;


-- ─────────── iteracion-3ao-secundaria-comunicacion-3grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ao — Secundaria · Comunicación y Lenguajes · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1: las corrientes literarias y las vanguardias,
--   el texto argumentativo avanzado y el ensayo, el lenguaje de los medios
--   y el discurso, y la normativa y la redacción.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',2,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de las corrientes literarias, la argumentación y el ensayo, el lenguaje de los medios y la normativa de la lengua, para fortalecer el pensamiento crítico, la expresión escrita y la sensibilidad estética.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en corrientes literarias, ensayo y medios. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','3°',2,1,
 'Analizamos las corrientes literarias y el discurso de los medios, producimos ensayos argumentativos y aplicamos la normativa de la lengua, valorando la literatura y la comunicación como expresión del pensamiento crítico y la identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis crítico y producción argumentativa. Verbo: Analizamos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',2,
 'Las corrientes literarias y las vanguardias',
 'La literatura a través del tiempo: las grandes corrientes o movimientos literarios (clasicismo, romanticismo, realismo, modernismo) y las vanguardias del siglo XX. Sus características, contextos y autores representativos. El modernismo hispanoamericano (Rubén Darío) y su huella en Bolivia (Jaimes Freyre). La relación entre la literatura y su época. La lectura comparada de textos de distintas corrientes.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',2,
 'El texto argumentativo avanzado y el ensayo',
 'La argumentación de nivel avanzado: la solidez de los argumentos y la refutación. El ensayo como género de pensamiento: estructura, tono personal y rigor. Los tipos de ensayo. La construcción de una tesis original y su defensa. El uso de evidencias y de citas. La detección de falacias en el discurso ajeno. La producción de un ensayo argumentativo sobre un tema social o cultural del contexto.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',2,
 'El lenguaje de los medios y el análisis del discurso',
 'Los medios de comunicación y el discurso: cómo construyen la realidad. El análisis crítico del discurso: la intención, el punto de vista, lo dicho y lo no dicho. La objetividad y la subjetividad en la noticia. La manipulación y la propaganda. El discurso publicitario y político. Los estereotipos y los sesgos en los medios. La lectura crítica de los mensajes mediáticos y la alfabetización mediática.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',2,
 'La normativa de la lengua y la redacción',
 'La norma como acuerdo para comunicar con claridad. La acentuación (repaso y casos especiales: tilde diacrítica, palabras compuestas). La puntuación avanzada (coma, punto y coma, dos puntos, comillas, paréntesis, raya). El uso correcto de los verbos (conjugación, gerundio, dequeísmo y queísmo). La cohesión y la coherencia del texto. La revisión y la edición. La redacción clara, correcta y adecuada.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La literatura y sus épocas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='Las corrientes literarias y las vanguardias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos breves fragmentos de poemas o relatos muy distintos entre sí (uno romántico, uno realista, uno vanguardista) y los estudiantes notan que cada uno "suena" a una época y a una manera de ver el mundo. Recuperan la poesía y la novela de 2° y descubren que la literatura cambia con el tiempo en grandes corrientes o movimientos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las grandes CORRIENTES LITERARIAS (clasicismo, ROMANTICISMO, REALISMO, MODERNISMO) y las VANGUARDIAS del siglo XX, con sus características, contextos y autores. Destacamos el MODERNISMO hispanoamericano (Rubén Darío) y su huella en Bolivia (Ricardo Jaimes Freyre). Analizamos la relación entre la LITERATURA y su ÉPOCA mediante la lectura comparada de textos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan una corriente literaria (características, contexto, autores y un texto representativo) y elaboran una exposición o una línea de tiempo de la literatura. Comparan dos textos de corrientes distintas señalando sus diferencias de estilo y visión del mundo, y presentan sus análisis al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las corrientes literarias? ¿Cómo lo aprendí? ¿Por qué la literatura cambia con su época? ¿Qué corriente me gustó más y por qué? ¿Cómo refleja un texto el mundo en que se escribió? Valoramos la literatura como patrimonio de la humanidad y espejo de cada época. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura como patrimonio de la humanidad y espejo de cada época y aprecia la diversidad de estilos y movimientos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las corrientes literarias y las vanguardias, sus características y su relación con el contexto histórico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga una corriente literaria y compara textos de distintas corrientes identificando estilo y visión del mundo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La literatura y sus épocas',
    'Estudio de las corrientes literarias y las vanguardias con la lectura comparada de textos y una línea de tiempo literaria.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El ensayo: pensar y argumentar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='El texto argumentativo avanzado y el ensayo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un breve ensayo o columna de opinión sobre un tema actual y conversamos sobre cómo el autor defiende su postura con ideas propias y bien fundadas. Los estudiantes opinan sobre el tema y notan la diferencia entre opinar sin más y argumentar con solidez. Recuperan el texto argumentativo de 2° y avanzan hacia el ensayo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la ARGUMENTACIÓN avanzada (la SOLIDEZ de los argumentos y la REFUTACIÓN) y el ENSAYO como género de pensamiento: su ESTRUCTURA, su tono personal y su rigor, y los TIPOS de ensayo. Estudiamos la construcción de una TESIS ORIGINAL y su defensa con EVIDENCIAS y citas, y la detección de FALACIAS en el discurso ajeno. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen un tema social o cultural del contexto, formulan una tesis original y escriben un ENSAYO argumentativo con argumentos sólidos, refutación de una objeción y conclusión, apoyándose en evidencias. Revisan el ensayo de un compañero detectando falacias y debilidades, y publican los ensayos en una antología o blog del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ensayo y la argumentación avanzada? ¿Cómo lo aprendí? ¿Qué hace fuerte a un argumento? ¿Cómo refuto una idea con respeto? ¿Por qué el ensayo me ayuda a pensar mejor? Valoramos el pensamiento crítico, la argumentación rigurosa y el diálogo respetuoso de ideas en la vida democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora el pensamiento crítico y el diálogo respetuoso de ideas y asume la argumentación rigurosa como práctica democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la argumentación avanzada, la refutación, el ensayo como género y la construcción de una tesis con evidencias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Formula una tesis original y produce un ensayo argumentativo con argumentos sólidos, refutación y evidencias.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El ensayo: pensar y argumentar',
    'Estudio de la argumentación avanzada y el ensayo con la producción de un ensayo con tesis original, evidencias y refutación.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Leer entre líneas: el discurso de los medios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='El lenguaje de los medios y el análisis del discurso';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos cómo dos medios distintos titulan y cuentan una misma noticia. Los estudiantes notan que las palabras elegidas, lo que se destaca y lo que se calla cambian el mensaje. Recuperan los medios y la comunicación digital de 2° y profundizan en el análisis crítico del discurso: lo que los medios dicen y lo que no dicen. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos cómo los MEDIOS construyen la realidad y el ANÁLISIS CRÍTICO DEL DISCURSO: la INTENCIÓN, el punto de vista, lo dicho y lo NO DICHO. Distinguimos OBJETIVIDAD y SUBJETIVIDAD en la noticia, y estudiamos la MANIPULACIÓN, la PROPAGANDA, el discurso publicitario y político y los ESTEREOTIPOS y SESGOS, promoviendo la lectura crítica y la ALFABETIZACIÓN MEDIÁTICA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan críticamente un conjunto de mensajes mediáticos (noticias, publicidad, discurso político) identificando la intención, los sesgos, los estereotipos y lo no dicho. Elaboran un informe o un mensaje alternativo más justo y veraz, y presentan sus análisis fomentando una recepción crítica de los medios. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el discurso de los medios? ¿Cómo lo aprendí? ¿Por qué un mismo hecho se puede contar de maneras distintas? ¿Cómo detecto la manipulación y los estereotipos? ¿Cómo me vuelvo un receptor crítico? Valoramos la lectura crítica de los medios como defensa de la libertad de pensamiento y la verdad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una recepción crítica de los medios como defensa de la libertad de pensamiento y rechaza la manipulación y los estereotipos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el análisis crítico del discurso, la objetividad y subjetividad, la manipulación y los sesgos en los medios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente mensajes mediáticos identificando intención, sesgos y estereotipos y elabora un mensaje alternativo veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer entre líneas: el discurso de los medios',
    'Estudio del análisis crítico del discurso mediático con el examen de mensajes y la elaboración de un mensaje alternativo veraz.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Escribir bien: normativa y redacción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=2 AND titulo='La normativa de la lengua y la redacción';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto con errores de puntuación y de uso (comas mal puestas, dequeísmo, gerundios incorrectos) y vemos cómo cambian o se enturbian las ideas. Los estudiantes corrigen lo que detectan. Recuperan la ortografía de las grafías de 2° y avanzan a la normativa de la puntuación, los verbos y la redacción cuidada. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la NORMATIVA: la ACENTUACIÓN (repaso y casos especiales: tilde diacrítica, palabras compuestas), la PUNTUACIÓN avanzada (coma, punto y coma, dos puntos, comillas, paréntesis, raya) y el uso correcto de los VERBOS (conjugación, gerundio, DEQUEÍSMO y QUEÍSMO). Insistimos en la COHESIÓN y la COHERENCIA del texto y en la revisión y la edición para una redacción clara y correcta. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes corrigen textos con errores de puntuación, acentuación y uso verbal, y aplican las reglas en ejercicios. Sobre todo, revisan y editan un texto propio (por ejemplo, el ensayo del trimestre) mejorando su puntuación, cohesión y corrección con una lista de control, y presentan la versión final cuidada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la normativa y la redacción? ¿Cómo lo aprendí? ¿Por qué la puntuación cambia el sentido de un texto? ¿Qué error de uso voy a cuidar (dequeísmo, gerundio)? ¿Por qué escribir con corrección es importante para mi futuro? Valoramos la escritura cuidada como muestra de respeto al lector y de dominio de la lengua. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra cuidado y autoexigencia en la escritura y valora la corrección como respeto al lector y dominio de la lengua.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la normativa de la acentuación, la puntuación avanzada y el uso correcto de los verbos y la cohesión textual.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Corrige y redacta textos aplicando la normativa de puntuación, acentuación y uso verbal con cohesión y coherencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir bien: normativa y redacción',
    'Estudio de la normativa de la lengua (puntuación, acentuación, verbos) con la revisión y edición de un texto propio.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '3°' AND c.trimestre = 2;


-- ─────────── iteracion-3ap-secundaria-comunicacion-3grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ap — Secundaria · Comunicación y Lenguajes · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la literatura boliviana y latinoamericana contemporánea,
--   la comunicación oral y el debate, la lectura crítica y el pensamiento, y
--   un proyecto comunicativo integrador.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',3,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura boliviana y latinoamericana contemporánea, el debate y la comunicación oral, la lectura crítica y un proyecto comunicativo, para fortalecer la expresión, el pensamiento crítico y la identidad cultural.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura contemporánea, debate y proyecto. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','3°',3,1,
 'Valoramos la literatura boliviana y latinoamericana, participamos en debates con argumentos, leemos críticamente y producimos un proyecto comunicativo, asumiendo la lengua como herramienta de pensamiento, participación e identidad al concluir el tercer grado.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en participación, lectura crítica y producción integradora. Verbo: Valoramos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','3°',3,
 'Literatura boliviana y latinoamericana contemporánea',
 'La literatura latinoamericana del siglo XX y contemporánea: el realismo mágico y el boom (García Márquez, Cortázar, Vargas Llosa, nociones). La literatura boliviana contemporánea: narradores y poetas actuales. Los temas de la literatura latinoamericana (la identidad, lo social, lo fantástico). La literatura de los pueblos indígenas hoy. La lectura, el comentario y la valoración crítica de obras. El fomento del hábito lector autónomo.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','3°',3,
 'La comunicación oral, el debate y la oratoria',
 'La comunicación oral formal de nivel avanzado. El debate académico: la moción, los roles, la argumentación y la refutación oral, las reglas y la evaluación. La oratoria y el discurso persuasivo. La mesa redonda y el panel. Los recursos verbales y no verbales y el manejo del público y del tiempo. La escucha activa y la réplica respetuosa. La preparación y la participación en un debate sobre un tema del contexto.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',3,
 'La lectura crítica y el pensamiento',
 'La lectura crítica como diálogo con el texto. Los niveles de lectura: literal, inferencial y crítico-valorativo. La distinción entre hechos, opiniones e inferencias. La identificación de la postura, las intenciones y los supuestos del autor. La evaluación de la validez y la confiabilidad de un texto. La relación entre textos (intertextualidad). El lector autónomo y crítico frente a cualquier tipo de texto.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','3°',3,
 'Proyecto comunicativo integrador',
 'La integración de las capacidades comunicativas en un proyecto. La planificación de un producto comunicativo para la comunidad: una revista o periódico escolar, un programa de radio, un blog, un recital, una campaña o una antología. La distribución de roles y el trabajo en equipo. La aplicación de la investigación, la redacción, la edición y la oralidad. La difusión del producto y la evaluación del proceso. La comunicación al servicio de la comunidad.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Nuestra América en la literatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='Literatura boliviana y latinoamericana contemporánea';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un breve relato del realismo mágico donde lo cotidiano y lo fantástico se mezclan con naturalidad. Los estudiantes comentan cómo la literatura latinoamericana mira nuestra realidad de un modo único. Recuperan la literatura boliviana e hispanoamericana de 2° y descubren las grandes voces contemporáneas de Nuestra América. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA LATINOAMERICANA del siglo XX y contemporánea: el REALISMO MÁGICO y el BOOM (García Márquez, Cortázar, Vargas Llosa) y sus temas (la identidad, lo social, lo fantástico). Presentamos la LITERATURA BOLIVIANA CONTEMPORÁNEA (narradores y poetas actuales) y la literatura de los PUEBLOS INDÍGENAS hoy, promoviendo la lectura, el comentario y la valoración crítica de obras. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante o grupo elige una obra o autor de la literatura boliviana o latinoamericana contemporánea, la lee y elabora una reseña crítica o un comentario literario con su valoración personal. Organizan un círculo de lectura o una feria del libro del aula donde comparten y recomiendan sus lecturas, fomentando el hábito lector autónomo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana y latinoamericana contemporánea? ¿Cómo lo aprendí? ¿Cómo refleja esta literatura nuestra identidad y nuestra realidad? ¿Qué obra me marcó y por qué? ¿Cómo cultivo el gusto por leer? Valoramos la literatura de Nuestra América como patrimonio, identidad y fuente de pensamiento crítico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura de Nuestra América como patrimonio e identidad y cultiva el hábito y el gusto por la lectura autónoma.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura latinoamericana contemporánea (realismo mágico, boom) y la literatura boliviana actual y sus temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee y comenta críticamente una obra contemporánea y elabora una reseña con su valoración personal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Nuestra América en la literatura',
    'Estudio de la literatura boliviana y latinoamericana contemporánea con la reseña crítica de una obra y un círculo de lectura.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El arte de debatir"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='La comunicación oral, el debate y la oratoria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Vemos un fragmento de un debate y conversamos sobre qué hace ganar a un buen debatiente: argumentos sólidos, escucha, réplica y respeto. Los estudiantes proponen un tema polémico cercano y se entusiasman por defender posturas. Recuperan la argumentación y la oratoria de 2° y avanzan al debate académico formal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN ORAL avanzada y el DEBATE ACADÉMICO: la MOCIÓN, los ROLES, la argumentación y la REFUTACIÓN oral, las reglas y la evaluación. Estudiamos la ORATORIA y el discurso persuasivo, la MESA REDONDA y el PANEL, los recursos verbales y no verbales y el manejo del público y del tiempo, la ESCUCHA ACTIVA y la réplica respetuosa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y realizan un DEBATE sobre un tema del contexto: se organizan en equipos a favor y en contra, investigan, construyen argumentos y refutaciones y debaten respetando los roles y los tiempos. Un grupo modera y otro evalúa con una pauta. Tras el debate, reflexionan sobre la calidad de los argumentos y la escucha. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el debate y la comunicación oral? ¿Cómo lo aprendí? ¿Qué hice bien al argumentar y escuchar y qué mejorar? ¿Cómo manejé los nervios y el respeto al adversario? ¿Por qué el debate es importante en la democracia? Valoramos el debate y la palabra como herramientas de participación democrática y convivencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Participa con respeto y escucha activa, valora el debate como herramienta democrática y respeta las ideas del adversario.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del debate académico, los roles, la refutación oral y los recursos de la oratoria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Prepara y participa en un debate construyendo argumentos y refutaciones y usando recursos verbales y no verbales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de debatir',
    'Estudio del debate académico y la oratoria con la preparación y realización de un debate sobre un tema del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Leer con mirada crítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='La lectura crítica y el pensamiento';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un mismo texto de opinión de dos maneras: primero ingenuamente y luego preguntándonos quién lo escribe, para qué y qué intereses defiende. Los estudiantes descubren que pueden "dialogar" con el texto y cuestionarlo. Recuperan la comprensión lectora y el análisis del discurso ya trabajados y los integran en la lectura crítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LECTURA CRÍTICA como diálogo con el texto y los NIVELES de lectura: LITERAL, INFERENCIAL y CRÍTICO-VALORATIVO. Aprendemos a distinguir HECHOS, OPINIONES e inferencias, a identificar la POSTURA, las intenciones y los SUPUESTOS del autor, a evaluar la VALIDEZ y la confiabilidad de un texto y a relacionar textos (INTERTEXTUALIDAD), formando un lector autónomo y crítico. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen críticamente un texto polémico aplicando los tres niveles: extraen la información, infieren lo no dicho y valoran la postura y la validez del autor, distinguiendo hechos de opiniones. Elaboran un comentario crítico fundamentado y lo contrastan con otro texto sobre el mismo tema, presentando su análisis al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lectura crítica? ¿Cómo lo aprendí? ¿Por qué no debo creer todo lo que leo sin cuestionarlo? ¿Cómo distingo un hecho de una opinión? ¿Cómo me vuelve esto un lector más libre? Valoramos la lectura crítica como herramienta de autonomía intelectual y defensa frente a la manipulación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume la lectura crítica como herramienta de autonomía intelectual y defensa frente a la manipulación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los niveles de lectura, la distinción entre hechos e opiniones y la evaluación de la postura y validez de un texto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee críticamente un texto en sus tres niveles, distingue hechos de opiniones y elabora un comentario crítico fundamentado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer con mirada crítica',
    'Estudio de la lectura crítica y sus niveles con el comentario crítico fundamentado de un texto polémico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Comunicar para la comunidad: proyecto integrador"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°'
      AND trimestre=3 AND titulo='Proyecto comunicativo integrador';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre qué le gustaría comunicar al curso a su comunidad: noticias de la escuela, voces de los abuelos, poesía propia, una campaña por un problema local. Los estudiantes proponen ideas de productos comunicativos (revista, radio, blog, recital). Integran todo lo aprendido en el año y eligen, de forma democrática, un proyecto comunicativo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la PLANIFICACIÓN de un PROYECTO COMUNICATIVO que integre las capacidades del año: la elección del PRODUCTO (revista o periódico escolar, programa de radio, blog, recital, campaña o antología), la distribución de ROLES y el TRABAJO EN EQUIPO, y la aplicación de la INVESTIGACIÓN, la REDACCIÓN, la EDICIÓN y la ORALIDAD. Definimos las fases, la DIFUSIÓN y la evaluación del proceso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes ejecutan el proyecto comunicativo en equipo: investigan, redactan y editan los contenidos, preparan la parte oral o gráfica y elaboran el producto final (un número de la revista, un programa de radio, una antología, una campaña). Lo difunden en la comunidad educativa y evalúan tanto el producto como el trabajo en equipo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al realizar el proyecto comunicativo? ¿Cómo lo aprendí? ¿Cómo integré la investigación, la escritura y la oralidad? ¿Cómo trabajamos en equipo? ¿De qué manera nuestro producto sirve a la comunidad? Valoramos la comunicación como herramienta de participación, servicio a la comunidad y construcción colectiva al cerrar el tercer grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación como servicio a la comunidad y demuestra responsabilidad y colaboración en el trabajo en equipo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la planificación de un proyecto comunicativo y la integración de la investigación, la redacción, la edición y la oralidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, produce y difunde en equipo un producto comunicativo para la comunidad integrando las capacidades del año.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comunicar para la comunidad: proyecto integrador',
    'Proyecto comunicativo integrador (revista, radio, blog, recital o campaña) que articula las capacidades del año al servicio de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '3°' AND c.trimestre = 3;


-- ─────────── iteracion-3aq-secundaria-biologiageografia-3grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aq — Secundaria · Biología-Geografía · 3° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (célula, reinos, cuerpo humano) → la genética y
--   la herencia, la evolución de la vida, y la geografía física de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','3°',1,1,
 'Desarrollamos la comprensión científica de la vida y del territorio mediante el estudio de la genética y la herencia, la evolución de los seres vivos y la geografía física de Bolivia, a través de la investigación, para fortalecer el pensamiento científico y la valoración de la diversidad y el territorio.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en genética, evolución y geografía de Bolivia. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','3°',1,1,
 'Investigamos las leyes de la herencia, los mecanismos de la evolución y la geografía física del territorio boliviano, relacionando la biología y la geografía con la conservación de la vida y la identidad territorial, para asumir una conciencia científica y ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y conciencia científica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','3°',1,
 'La genética y las leyes de la herencia',
 'La genética como ciencia de la herencia. El ADN, los genes y los cromosomas (repaso desde 2°). El genotipo y el fenotipo. Los caracteres hereditarios. Las leyes de Mendel (segregación y distribución independiente) con cruces sencillos (cuadro de Punnett). La herencia de los grupos sanguíneos y la determinación del sexo. Las nociones de dominancia, recesividad y herencia en la vida cotidiana.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','3°',1,
 'La evolución de la vida',
 'El origen y la evolución de la vida en la Tierra. Las pruebas de la evolución (fósiles, anatomía comparada). Las teorías evolutivas: Lamarck y, sobre todo, Darwin (la selección natural). La adaptación y la variabilidad. La especiación. La evolución humana (hominización, repaso ampliado). La biodiversidad como resultado de la evolución. El debate ciencia y sociedad en torno a la evolución.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','3°',1,
 'Genética, mutaciones y la diversidad de la vida',
 'Las mutaciones: cambios en el material genético y sus causas (naturales y ambientales). El papel de las mutaciones en la variabilidad y la evolución. La diversidad genética dentro de las especies. La importancia de conservar la diversidad genética (semillas nativas, razas locales). Los agentes mutagénicos y el cuidado de la salud. La relación entre genética, ambiente y biodiversidad de Bolivia.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','3°',1,
 'La geografía física de Bolivia',
 'El territorio boliviano: ubicación, límites y extensión. El relieve de Bolivia (cordilleras Occidental y Oriental, Altiplano, valles, llanos). La hidrografía: las cuencas del Amazonas, del Plata y endorreica (lago Titicaca, Poopó, salares). Los pisos ecológicos y los climas. Las ecorregiones de Bolivia. La relación entre el relieve, el clima y la vida. La lectura de mapas físicos del país.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Los secretos de la herencia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='La genética y las leyes de la herencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos parecidos y diferencias entre familiares (color de ojos, forma del cabello, hoyuelos) y nos preguntamos por qué un hijo se parece a sus padres pero no es idéntico. Los estudiantes registran caracteres propios y de su familia. Recuperan el ADN y la división celular de 2° y descubren la genética y las leyes de la herencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GENÉTICA: el ADN, los GENES y los CROMOSOMAS, y el GENOTIPO y el FENOTIPO. Estudiamos las LEYES DE MENDEL (segregación y distribución independiente) con cruces sencillos usando el CUADRO DE PUNNETT, y nociones de DOMINANCIA y RECESIVIDAD. Presentamos la herencia de los GRUPOS SANGUÍNEOS y la determinación del SEXO, conectando la genética con la vida cotidiana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes resuelven cruces genéticos sencillos con el cuadro de Punnett y predicen proporciones de fenotipos (por ejemplo, color de un carácter). Analizan la herencia de un rasgo en su propia familia (árbol genealógico de un carácter) y presentan sus resultados explicando dominancia y recesividad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la genética y la herencia? ¿Cómo lo aprendí? ¿Por qué nos parecemos y a la vez somos distintos? ¿Cómo predice la genética la herencia de un carácter? ¿Qué implicaciones tiene conocer nuestra herencia? Valoramos el conocimiento de la vida con respeto, sin discriminación por características hereditarias. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento de la herencia con respeto y rechaza toda discriminación por características hereditarias o de origen.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los genes, el genotipo y el fenotipo y las leyes de Mendel de la herencia con dominancia y recesividad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Resuelve cruces genéticos con el cuadro de Punnett y analiza la herencia de un carácter en un árbol genealógico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los secretos de la herencia',
    'Estudio de la genética y las leyes de Mendel con cruces en el cuadro de Punnett y el análisis de la herencia familiar.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El viaje de la evolución"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='La evolución de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de fósiles y de animales con estructuras parecidas (la mano humana, la aleta de una ballena, el ala de un ave). Los estudiantes se preguntan por qué seres tan distintos comparten estructuras y por qué hay especies que ya no existen. Recuperan la biodiversidad de 1°-2° y descubren la evolución de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el origen y la EVOLUCIÓN de la vida y sus PRUEBAS (fósiles, anatomía comparada). Estudiamos las TEORÍAS evolutivas: LAMARCK y sobre todo DARWIN (la SELECCIÓN NATURAL), la ADAPTACIÓN, la VARIABILIDAD y la ESPECIACIÓN. Abordamos la EVOLUCIÓN HUMANA (hominización) y la biodiversidad como resultado de la evolución, distinguiendo la explicación científica del debate social. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan un caso de adaptación y selección natural (por ejemplo, el camuflaje o la resistencia de bacterias a antibióticos) y explican cómo actúa la selección natural. Elaboran un esquema de las pruebas de la evolución o una línea de tiempo de la evolución de un grupo de seres vivos, y la presentan argumentando con evidencias. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la evolución de la vida? ¿Cómo lo aprendí? ¿Cómo explica la selección natural la diversidad de la vida? ¿Por qué la evolución es una teoría científica respaldada por evidencias? ¿Cómo distingo ciencia de creencia? Valoramos el pensamiento científico basado en evidencias y el respeto por las distintas miradas culturales sobre el origen de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el pensamiento científico basado en evidencias y respeta las distintas miradas culturales sobre el origen de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las pruebas y las teorías de la evolución, la selección natural, la adaptación y la especiación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza casos de adaptación y selección natural y representa las pruebas o la línea de tiempo de la evolución con evidencias.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El viaje de la evolución',
    'Estudio de la evolución y la selección natural con el análisis de casos de adaptación y las pruebas de la evolución.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Mutaciones y diversidad genética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='Genética, mutaciones y la diversidad de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Mostramos ejemplos de variedad dentro de una especie: las muchas variedades de papa o de maíz de Bolivia, o colores y formas inusuales en plantas y animales. Los estudiantes se preguntan de dónde viene tanta variedad. Recuperan la genética y la evolución y descubren las mutaciones como fuente de variabilidad y diversidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las MUTACIONES: cambios en el material genético y sus CAUSAS (naturales y ambientales). Explicamos su papel en la VARIABILIDAD y la evolución y la DIVERSIDAD GENÉTICA dentro de las especies. Destacamos la importancia de CONSERVAR la diversidad genética (SEMILLAS NATIVAS, razas locales), los AGENTES MUTAGÉNICOS y el cuidado de la salud, y la relación entre genética, ambiente y biodiversidad de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan la diversidad genética de un cultivo nativo de Bolivia (papa, maíz, quinua) y su importancia para la seguridad alimentaria. Analizan cómo las mutaciones y la selección de los pueblos originaron esa diversidad, y elaboran un afiche o catálogo de variedades nativas con propuestas para conservarlas, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las mutaciones y la diversidad genética? ¿Cómo lo aprendí? ¿Por qué es importante conservar las semillas nativas? ¿Cómo contribuyeron nuestros pueblos a la diversidad de cultivos? ¿Qué agentes dañan el material genético? Valoramos la diversidad genética y los saberes ancestrales como patrimonio para la seguridad alimentaria y la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad genética y los saberes ancestrales como patrimonio para la seguridad alimentaria y la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las mutaciones, sus causas y su papel en la variabilidad y la importancia de la diversidad genética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga la diversidad genética de un cultivo nativo y propone medidas para conservar las semillas y razas locales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mutaciones y diversidad genética',
    'Estudio de las mutaciones y la diversidad genética con la investigación de un cultivo nativo de Bolivia y su conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El territorio boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='La geografía física de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa físico de Bolivia y fotografías de sus paisajes (el Altiplano, los Yungas, la Amazonía, el Chaco, los salares). Los estudiantes ubican su región y comentan cómo cambia el paisaje de una zona a otra. Recuperan la geografía física del mundo y de América de 2° y la enfocan ahora en el territorio boliviano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA FÍSICA de Bolivia: ubicación, límites y extensión; el RELIEVE (cordilleras Occidental y Oriental, ALTIPLANO, valles, llanos); la HIDROGRAFÍA (cuencas del AMAZONAS, del PLATA y ENDORREICA: Titicaca, Poopó, salares); los PISOS ECOLÓGICOS y los CLIMAS; y las ECORREGIONES de Bolivia. Analizamos la relación entre el relieve, el clima y la vida con la lectura de mapas físicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa físico de Bolivia rotulando relieve, cuencas y ecorregiones, y una ficha de su propia ecorregión (relieve, clima, hidrografía, flora y fauna). Relacionan las características físicas con la vida y la producción de cada región y presentan sus mapas y fichas valorando la diversidad del territorio. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia tiene una geografía tan diversa? ¿Cómo influye el relieve y el clima en la vida de cada región? ¿Qué aporta mi región al país? Valoramos la diversidad geográfica de Bolivia como riqueza natural y base de la identidad territorial. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad geográfica de Bolivia como riqueza natural y base de la identidad territorial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el relieve, la hidrografía, los pisos ecológicos y las ecorregiones de Bolivia y su relación con el clima y la vida.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa físico de Bolivia, caracteriza su ecorregión y relaciona las condiciones físicas con la vida y la producción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El territorio boliviano',
    'Estudio de la geografía física de Bolivia (relieve, cuencas, ecorregiones) con un mapa físico y la caracterización de la ecorregión propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '3°' AND c.trimestre = 1;


-- ─────────── iteracion-3ar-secundaria-biologiageografia-3grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ar — Secundaria · Biología-Geografía · 3° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (genética y evolución) → la salud integral y
--   las enfermedades, la biotecnología y la bioética, y los recursos y la
--   gestión ambiental de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','3°',2,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio de la salud integral y las enfermedades, la biotecnología y la bioética y los recursos y la gestión ambiental de Bolivia, a través de la investigación, para fortalecer el autocuidado, el pensamiento crítico y la responsabilidad ambiental.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en salud, biotecnología-bioética y recursos. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','3°',2,1,
 'Investigamos la salud integral y la prevención de enfermedades, los avances de la biotecnología y sus implicaciones éticas, y la gestión sostenible de los recursos de Bolivia, asumiendo el autocuidado y compromisos de responsabilidad ambiental con la Madre Tierra.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en salud, bioética y gestión ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','3°',2,
 'La salud integral y la prevención de enfermedades',
 'La salud integral (física, mental, social) y los determinantes de la salud. Las enfermedades: infecciosas (causadas por microorganismos, su transmisión y prevención), no transmisibles (diabetes, hipertensión, cáncer) y su relación con el estilo de vida. El sistema inmunológico y las vacunas. La salud sexual y reproductiva responsable. La salud mental en la adolescencia. La prevención de adicciones. La salud comunitaria y la medicina tradicional.',
 1, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','3°',2,
 'La biotecnología y la bioética',
 'La biotecnología: el uso de seres vivos para obtener productos y procesos. La biotecnología tradicional (fermentación, mejoramiento de cultivos) y moderna (ingeniería genética, clonación, organismos transgénicos, nociones). Las aplicaciones en la salud, la agricultura y el ambiente. La bioética: los límites éticos de la manipulación de la vida. Los beneficios y los riesgos. El debate informado y responsable sobre la ciencia y la vida.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','3°',2,
 'Los recursos naturales y su gestión en Bolivia',
 'Los recursos naturales de Bolivia: renovables (agua, suelo, bosques, biodiversidad) y no renovables (minerales, gas, litio). La distribución y el aprovechamiento por ecorregiones. La gestión sostenible de los recursos. La degradación del suelo, la deforestación y la sobreexplotación. Las áreas protegidas de Bolivia y la conservación. El manejo integral de cuencas y del agua. El derecho de la Madre Tierra (Ley 071) y el Vivir Bien.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','3°',2,
 'La contaminación y la gestión ambiental',
 'La contaminación del agua, el aire y el suelo: fuentes, efectos y casos en Bolivia (minería, residuos, agroquímicos). La gestión ambiental: el monitoreo, la normativa y la responsabilidad compartida. La gestión de residuos sólidos (clasificación, las 3R, reciclaje). El saneamiento básico y el agua segura. La educación ambiental y la participación ciudadana. La química verde y las tecnologías limpias. La acción local frente a los problemas ambientales.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cuidar la salud integral"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='La salud integral y la prevención de enfermedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre qué entendemos por estar "sano": ¿es solo no estar enfermo? Los estudiantes mencionan enfermedades comunes en su comunidad y cómo se previenen. Comparten qué hábitos cuidan o dañan la salud física y mental. Recuperan la anatomía y la salud de 2° y profundizan en la salud integral y la prevención. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la SALUD INTEGRAL (física, mental, social) y sus determinantes. Clasificamos las ENFERMEDADES: INFECCIOSAS (microorganismos, transmisión y prevención) y NO TRANSMISIBLES (diabetes, hipertensión, cáncer) y su relación con el ESTILO DE VIDA. Estudiamos el SISTEMA INMUNOLÓGICO y las VACUNAS, la salud sexual y reproductiva responsable, la salud MENTAL en la adolescencia, la prevención de adicciones y la medicina tradicional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes investigan una enfermedad relevante en su comunidad (causa, transmisión o factores de riesgo, prevención) y elaboran una campaña de salud (afiche, charla, dramatización) con medidas concretas de prevención y autocuidado. La presentan a la comunidad educativa con información veraz y respeto. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la salud integral y la prevención? ¿Cómo lo aprendí? ¿Por qué la salud es más que ausencia de enfermedad? ¿Qué hábitos voy a cambiar para cuidarme? ¿Cómo cuido también mi salud mental? Valoramos el autocuidado y la salud como un derecho y una responsabilidad personal y comunitaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el autocuidado y la salud como derecho y responsabilidad personal y comunitaria con hábitos saludables.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la salud integral, los tipos de enfermedades, el sistema inmunológico, las vacunas y la prevención.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una enfermedad de su comunidad y elabora una campaña de prevención y autocuidado con información veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuidar la salud integral',
    'Estudio de la salud integral y la prevención de enfermedades con una campaña de salud para la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La biotecnología y los límites de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='La biotecnología y la bioética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de hechos conocidos: el yogur y el pan (fermentación), la insulina producida por bacterias, las semillas transgénicas, la clonación de animales. Los estudiantes conversan sobre los beneficios y los temores que generan estas tecnologías. Recuperan la genética de 3° T1 y descubren la biotecnología y las preguntas éticas que plantea. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOTECNOLOGÍA (uso de seres vivos para obtener productos y procesos): la TRADICIONAL (fermentación, mejoramiento de cultivos) y la MODERNA (ingeniería genética, clonación, organismos TRANSGÉNICOS). Estudiamos sus APLICACIONES en la salud, la agricultura y el ambiente, y la BIOÉTICA: los límites éticos de la manipulación de la vida, los beneficios y los riesgos y el debate informado. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan una aplicación de la biotecnología (un medicamento, un cultivo transgénico, una vacuna) con sus beneficios y riesgos, y organizan un debate sobre un dilema bioético (por ejemplo, los transgénicos o la clonación) defendiendo posturas con argumentos. Elaboran conclusiones equilibradas y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biotecnología y la bioética? ¿Cómo lo aprendí? ¿Por qué la ciencia necesita límites éticos? ¿Cómo sopeso los beneficios y los riesgos de una tecnología? ¿Cómo formo una opinión informada? Valoramos la ciencia al servicio de la vida con responsabilidad ética y respeto por la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la ciencia al servicio de la vida con responsabilidad ética y asume una posición informada ante los dilemas bioéticos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biotecnología tradicional y moderna, sus aplicaciones y los principios de la bioética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una aplicación biotecnológica y argumenta en un debate bioético sopesando beneficios y riesgos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La biotecnología y los límites de la vida',
    'Estudio de la biotecnología y la bioética con la investigación de una aplicación y un debate sobre un dilema bioético.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los recursos de Bolivia y su gestión"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='Los recursos naturales y su gestión en Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Identificamos los recursos de cada ecorregión de Bolivia (el agua del altiplano, los bosques amazónicos, los minerales, el gas, el litio). Los estudiantes conversan sobre cómo se aprovechan y qué pasa cuando se explotan sin cuidado. Recuperan los recursos naturales de 2° y la geografía física de Bolivia de 3° T1, y abordan su gestión sostenible. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los RECURSOS NATURALES de Bolivia (RENOVABLES y NO RENOVABLES) y su distribución por ECORREGIONES. Estudiamos la GESTIÓN SOSTENIBLE, la DEGRADACIÓN del suelo, la DEFORESTACIÓN y la sobreexplotación, las ÁREAS PROTEGIDAS y la conservación, el manejo integral de CUENCAS y del AGUA, y los DERECHOS DE LA MADRE TIERRA (Ley 071) y el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes analizan un recurso o un área protegida de su región (su importancia, las amenazas y las medidas de conservación) y elaboran un plan o propuesta de gestión sostenible. Construyen un mapa de los recursos y las áreas protegidas de Bolivia y presentan sus propuestas con compromiso ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los recursos de Bolivia y su gestión? ¿Cómo lo aprendí? ¿Por qué debemos aprovechar los recursos de forma sostenible? ¿Qué amenaza a los recursos de mi región? ¿Qué puedo hacer para conservarlos? Valoramos los recursos como bienes de la Madre Tierra y asumimos su gestión responsable para las futuras generaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora los recursos como bienes de la Madre Tierra y asume su gestión sostenible y responsable para las futuras generaciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los recursos naturales de Bolivia, su gestión sostenible, las áreas protegidas y los derechos de la Madre Tierra.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza un recurso o área protegida de su región y elabora una propuesta de gestión sostenible y un mapa de recursos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los recursos de Bolivia y su gestión',
    'Estudio de los recursos naturales de Bolivia y su gestión sostenible con un mapa de recursos y una propuesta de conservación.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Contaminación y gestión ambiental"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=2 AND titulo='La contaminación y la gestión ambiental';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Recorremos (real o con imágenes) el entorno e identificamos problemas de contaminación: basura, aguas contaminadas, humo, agroquímicos. Los estudiantes describen casos cercanos (un río, un botadero) y sus efectos. Recuperan la química ambiental y los problemas ambientales ya vistos y los enfocan en la gestión ambiental y la acción local. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la CONTAMINACIÓN del agua, el aire y el suelo (fuentes, efectos y casos en Bolivia: minería, residuos, agroquímicos). Estudiamos la GESTIÓN AMBIENTAL (monitoreo, normativa, responsabilidad compartida), la GESTIÓN DE RESIDUOS (clasificación, las 3R, reciclaje), el SANEAMIENTO básico y el agua segura, la EDUCACIÓN AMBIENTAL, la química verde y las tecnologías limpias, y la acción local. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes diagnostican un problema ambiental de su comunidad educativa o barrio y diseñan y ejecutan un proyecto de acción ambiental: una campaña de gestión de residuos (las 3R), un punto de reciclaje, una jornada de limpieza o de cuidado del agua. Documentan el proceso y los resultados y los presentan a la comunidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la contaminación y la gestión ambiental? ¿Cómo lo aprendí? ¿Qué problema ambiental afecta a mi comunidad y por qué? ¿Cómo puedo ser parte de la solución? ¿Por qué la gestión ambiental es responsabilidad de todos? Valoramos la acción ambiental y la ciudadanía responsable en convivencia con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume una ciudadanía ambiental responsable y participa activamente en la gestión y el cuidado del ambiente de su comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los tipos y fuentes de contaminación, la gestión ambiental, la gestión de residuos y las tecnologías limpias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Diagnostica un problema ambiental de su comunidad y diseña y ejecuta un proyecto de acción ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Contaminación y gestión ambiental',
    'Estudio de la contaminación y la gestión ambiental con un proyecto de acción ambiental en la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '3°' AND c.trimestre = 2;


-- ─────────── iteracion-3as-secundaria-biologiageografia-3grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3as — Secundaria · Biología-Geografía · 3° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la ecología y el desarrollo sostenible, el cambio
--   climático, el ordenamiento territorial y la geopolítica de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','3°',3,1,
 'Desarrollamos la comprensión científica de la vida y del territorio mediante el estudio de la ecología y el desarrollo sostenible, el cambio climático y el ordenamiento territorial y la geopolítica de Bolivia, para fortalecer la conciencia ambiental y el compromiso con la Madre Tierra y el territorio.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante A: énfasis en sostenibilidad, cambio climático y territorio. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','3°',3,1,
 'Investigamos los principios del desarrollo sostenible, las causas y los efectos del cambio climático y el ordenamiento del territorio boliviano, asumiendo compromisos de conservación, resiliencia y desarrollo en armonía con la Madre Tierra al concluir el tercer grado.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en sostenibilidad, resiliencia y territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','3°',3,
 'La ecología y el desarrollo sostenible',
 'Profundización en la ecología: la biósfera y los grandes ecosistemas (biomas). Los servicios ambientales de los ecosistemas. La huella ecológica y la capacidad de carga. El desarrollo sostenible: equilibrio entre lo ambiental, lo social y lo económico. Los Objetivos de Desarrollo Sostenible (ODS). El Vivir Bien y los saberes de los pueblos sobre la convivencia con la naturaleza. La economía circular.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','3°',3,
 'El cambio climático',
 'El clima y su variabilidad. El efecto invernadero natural y su intensificación. El cambio climático global: causas (gases de efecto invernadero, deforestación) y evidencias. Los impactos en Bolivia: el retroceso de los glaciares, las sequías, las inundaciones y los incendios forestales. La mitigación y la adaptación. La resiliencia de las comunidades. Los acuerdos internacionales (noción) y la acción climática local.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','3°',3,
 'El ordenamiento territorial y los riesgos',
 'El espacio geográfico como construcción social. El ordenamiento territorial: el uso del suelo (urbano, rural, productivo, de conservación). La urbanización y el crecimiento de las ciudades en Bolivia. La gestión del riesgo de desastres: amenazas, vulnerabilidad y prevención (sismos, inundaciones, deslizamientos, heladas). Los mapas de riesgo. La planificación territorial para el Vivir Bien. La participación comunitaria en el territorio.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','3°',3,
 'Bolivia en el mundo: geopolítica e integración',
 'La geopolítica: el territorio, las fronteras y los intereses de los Estados. Bolivia en el contexto sudamericano y mundial. La condición mediterránea y la reivindicación marítima desde la geografía. Los recursos estratégicos de Bolivia (gas, litio, agua, biodiversidad) y su importancia geopolítica. La integración regional (CAN, MERCOSUR, UNASUR/CELAC). La soberanía territorial y la cooperación entre los pueblos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Vivir bien con la naturaleza: desarrollo sostenible"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='La ecología y el desarrollo sostenible';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Calculamos de forma sencilla nuestra "huella" (cuánta agua, energía y residuos generamos) y nos preguntamos qué pasaría si todo el mundo consumiera como los países más ricos. Los estudiantes conversan sobre cómo vivían en equilibrio con la naturaleza nuestros pueblos. Recuperan la ecología de 2° y descubren el desarrollo sostenible y el Vivir Bien. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Profundizamos la ECOLOGÍA: la BIÓSFERA y los grandes BIOMAS y los SERVICIOS AMBIENTALES. Estudiamos la HUELLA ECOLÓGICA y la capacidad de carga, y el DESARROLLO SOSTENIBLE (equilibrio ambiental, social y económico) y los OBJETIVOS DE DESARROLLO SOSTENIBLE (ODS). Relacionamos el VIVIR BIEN y los saberes de los pueblos sobre la convivencia con la naturaleza y la ECONOMÍA CIRCULAR. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan su comunidad o su escuela a la luz de los ODS y del Vivir Bien, identifican prácticas sostenibles e insostenibles y proponen un plan de acciones sostenibles (consumo responsable, reciclaje, huerto, ahorro). Comparan el desarrollo sostenible con los saberes ancestrales de equilibrio con la naturaleza y presentan sus propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ecología y el desarrollo sostenible? ¿Cómo lo aprendí? ¿Por qué no podemos consumir sin límites? ¿Qué relación hay entre el Vivir Bien y la sostenibilidad? ¿Qué hábitos sostenibles asumo? Valoramos el Vivir Bien y el desarrollo sostenible como camino de equilibrio entre la vida humana y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el Vivir Bien y el desarrollo sostenible y asume hábitos de consumo responsable y equilibrio con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los biomas, los servicios ambientales, la huella ecológica, el desarrollo sostenible, los ODS y el Vivir Bien.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza su comunidad según los ODS y propone un plan de acciones sostenibles vinculadas al Vivir Bien.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Vivir bien con la naturaleza: desarrollo sostenible',
    'Estudio del desarrollo sostenible, los ODS y el Vivir Bien con un plan de acciones sostenibles para la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El planeta se calienta: el cambio climático"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='El cambio climático';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre cambios que la gente mayor nota en el clima: lluvias más irregulares, más calor, glaciares que retroceden, incendios. Los estudiantes recogen percepciones de su comunidad sobre el clima de antes y de ahora. Recuperan la atmósfera y la contaminación del aire ya vistas y descubren el cambio climático y sus impactos en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el EFECTO INVERNADERO natural y su INTENSIFICACIÓN, y el CAMBIO CLIMÁTICO global: sus CAUSAS (gases de efecto invernadero, deforestación) y evidencias. Estudiamos los IMPACTOS en Bolivia (retroceso de GLACIARES, sequías, inundaciones, incendios), la MITIGACIÓN y la ADAPTACIÓN, la RESILIENCIA de las comunidades y la acción climática local y los acuerdos internacionales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan un impacto del cambio climático en su región (sequía, retroceso glaciar, inundación, incendio) con datos y testimonios, y proponen medidas de mitigación (reducir emisiones, reforestar) y de adaptación (gestión del agua, cultivos resistentes). Elaboran una campaña o propuesta de acción climática local y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cambio climático? ¿Cómo lo aprendí? ¿Por qué Bolivia es vulnerable al cambio climático pese a contaminar poco? ¿Qué diferencia hay entre mitigar y adaptarse? ¿Qué acción asumo yo? Valoramos la responsabilidad y la acción frente al cambio climático como compromiso con la vida y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume la responsabilidad y la acción frente al cambio climático como compromiso con la vida y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el efecto invernadero, las causas y evidencias del cambio climático, sus impactos en Bolivia y la mitigación y adaptación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga un impacto climático en su región y propone medidas de mitigación y adaptación en una campaña de acción local.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta se calienta: el cambio climático',
    'Estudio del cambio climático y sus impactos en Bolivia con una campaña de mitigación y adaptación local.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Organizar el territorio y prevenir riesgos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='El ordenamiento territorial y los riesgos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo crece nuestra ciudad o comunidad y notamos casas en laderas, junto a ríos o sin servicios. Los estudiantes identifican zonas de riesgo cercanas (deslizamientos, inundaciones) y se preguntan cómo se decide dónde construir. Recuperan la geografía física y la población ya vistas y descubren el ordenamiento territorial y la gestión del riesgo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el ESPACIO GEOGRÁFICO como construcción social y el ORDENAMIENTO TERRITORIAL: el USO DEL SUELO (urbano, rural, productivo, de conservación) y la URBANIZACIÓN en Bolivia. Estudiamos la GESTIÓN DEL RIESGO de desastres (AMENAZA, VULNERABILIDAD, prevención) ante sismos, inundaciones, deslizamientos y heladas, los MAPAS DE RIESGO y la planificación territorial para el Vivir Bien con participación comunitaria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran un mapa de riesgos de su comunidad o escuela identificando amenazas y zonas vulnerables, y diseñan un plan de prevención y respuesta (rutas de evacuación, medidas de mitigación). Proponen criterios de ordenamiento territorial para un crecimiento seguro y sostenible, y presentan sus mapas y planes. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ordenamiento territorial y los riesgos? ¿Cómo lo aprendí? ¿Por qué algunos desastres se pueden prevenir? ¿Qué hace vulnerable a una comunidad? ¿Cómo aporto a un territorio más seguro? Valoramos la planificación del territorio y la gestión del riesgo como cuidado de la vida y la comunidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la planificación del territorio y la gestión del riesgo como cuidado de la vida y la comunidad y actúa con prevención.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el ordenamiento territorial, el uso del suelo y la gestión del riesgo de desastres (amenaza, vulnerabilidad, prevención).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa de riesgos de su comunidad y diseña un plan de prevención y criterios de ordenamiento territorial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Organizar el territorio y prevenir riesgos',
    'Estudio del ordenamiento territorial y la gestión del riesgo con un mapa de riesgos y un plan de prevención de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia en el mundo: geopolítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=3 AND titulo='Bolivia en el mundo: geopolítica e integración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa de Sudamérica y ubicamos a Bolivia, sus países vecinos y sus recursos estratégicos (gas, litio, agua, biodiversidad). Los estudiantes conversan sobre por qué esos recursos despiertan interés en el mundo y qué significa no tener salida al mar. Recuperan la geografía de América y la economía de Bolivia y descubren la geopolítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOPOLÍTICA (territorio, fronteras e intereses de los Estados) y la posición de Bolivia en Sudamérica y el mundo. Analizamos la condición MEDITERRÁNEA y la reivindicación MARÍTIMA desde la geografía, los RECURSOS ESTRATÉGICOS (gas, LITIO, agua, biodiversidad) y su importancia geopolítica, la INTEGRACIÓN REGIONAL (CAN, MERCOSUR, UNASUR/CELAC) y la SOBERANÍA territorial y la cooperación entre los pueblos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa geopolítico de Bolivia (recursos estratégicos, fronteras, vías de integración) y analizan un tema geopolítico (el litio, el gas, la salida al mar, la integración) con sus implicaciones para el país. Debaten cómo Bolivia puede aprovechar sus recursos con soberanía y presentan sus análisis y propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geopolítica de Bolivia? ¿Cómo lo aprendí? ¿Por qué nuestros recursos son estratégicos para el mundo? ¿Cómo aprovecharlos con soberanía y beneficio para el pueblo? ¿Por qué importa la integración entre los pueblos? Valoramos la soberanía territorial, los recursos estratégicos y la integración solidaria como base del futuro de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la soberanía territorial, los recursos estratégicos y la integración solidaria como base del futuro de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la geopolítica de Bolivia, la condición mediterránea, los recursos estratégicos y la integración regional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa geopolítico de Bolivia y analiza un tema geopolítico con sus implicaciones de soberanía e integración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el mundo: geopolítica',
    'Estudio de la geopolítica de Bolivia (recursos estratégicos, mediterraneidad, integración) con un mapa geopolítico y el análisis de un tema.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '3°' AND c.trimestre = 3;


-- ─────────── iteracion-3at-secundaria-fisica-3grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3at — Secundaria · Física · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (cinemática y dinámica 1D) → el movimiento
--   circular, el movimiento parabólico, la dinámica circular y la
--   gravitación universal, y la cantidad de movimiento y el impulso.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','3°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio del movimiento circular y parabólico, la gravitación universal y la cantidad de movimiento, a través de la experimentación y la resolución de problemas, para comprender las leyes que rigen el movimiento de los cuerpos y los astros.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en movimiento 2D, gravitación y momento lineal. Verbo: Desarrollamos.'),
('Secundaria','Física','3°',1,1,
 'Investigamos el movimiento circular y de proyectiles, la ley de gravitación universal y la conservación de la cantidad de movimiento, mediante experimentos y la resolución de problemas, para relacionar la física con la tecnología, los astros y la vida cotidiana.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a astros y tecnología. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','3°',1,
 'El movimiento circular',
 'El movimiento circular uniforme (MCU). Las magnitudes angulares: ángulo (radián), período, frecuencia y velocidad angular. La velocidad tangencial y su relación con la velocidad angular (v = ω·r). La aceleración centrípeta. La transmisión del movimiento (poleas, engranajes). Aplicaciones cotidianas (ruedas, ventiladores, relojes). Resolución de problemas del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',1,
 'El movimiento parabólico',
 'La composición de movimientos: un movimiento horizontal uniforme (MRU) y uno vertical de caída libre (MRUV) simultáneos. El movimiento de proyectiles: lanzamiento horizontal y lanzamiento oblicuo. La trayectoria parabólica. El alcance, la altura máxima y el tiempo de vuelo. La independencia de los movimientos. Aplicaciones (deportes, chorros de agua, balística). Resolución de problemas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',1,
 'La dinámica circular y la gravitación universal',
 'La fuerza centrípeta como causa del movimiento circular (Fc = m·v²/r). Ejemplos: curvas, satélites, centrifugado. La ley de gravitación universal de Newton (F = G·m₁·m₂/r²). El peso como fuerza gravitatoria. El movimiento de los planetas y los satélites (las leyes de Kepler, noción). La gravedad en la Tierra y en otros cuerpos. La importancia de la gravitación en el universo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',1,
 'La cantidad de movimiento y el impulso',
 'La cantidad de movimiento o momento lineal (p = m·v). El impulso de una fuerza (I = F·t) y su relación con el cambio de la cantidad de movimiento. El principio de conservación de la cantidad de movimiento en sistemas aislados. Los choques (elásticos e inelásticos, nociones). Aplicaciones: seguridad (cinturón, airbag), deportes, propulsión a reacción. Resolución de problemas del contexto.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Dar vueltas: el movimiento circular"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='El movimiento circular';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos girar un objeto atado a una cuerda y observamos las aspas de un ventilador y las ruedas de una bicicleta. Los estudiantes notan que un punto cerca del centro y otro en el borde giran "juntos" pero recorren distancias distintas. Recuperan el movimiento y la velocidad de 2° y descubren el movimiento circular y sus magnitudes angulares. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO CIRCULAR UNIFORME (MCU) y las magnitudes ANGULARES: ángulo (RADIÁN), PERÍODO, FRECUENCIA y VELOCIDAD ANGULAR. Relacionamos la VELOCIDAD TANGENCIAL con la angular (v = ω·r) y definimos la ACELERACIÓN CENTRÍPETA. Estudiamos la TRANSMISIÓN del movimiento (poleas, engranajes) y sus aplicaciones (ruedas, ventiladores, relojes). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de MCU calculando período, frecuencia, velocidad angular y tangencial y aceleración centrípeta. Analizan un sistema de transmisión real (los platos y piñones de una bicicleta, un sistema de poleas) relacionando los radios con las velocidades, y presentan sus cálculos explicando el funcionamiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento circular? ¿Cómo lo aprendí? ¿Por qué dos puntos de una rueda giran juntos pero a distinta rapidez? ¿Dónde veo movimiento circular en las máquinas y la vida? ¿Cómo me ayuda a entender una bicicleta o un reloj? Valoramos la física para comprender el funcionamiento de las máquinas que usamos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad científica por el funcionamiento de las máquinas y valora la física como explicación de la tecnología cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento circular uniforme, las magnitudes angulares, la velocidad tangencial y la aceleración centrípeta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de MCU y analiza un sistema de transmisión relacionando radios, velocidades angular y tangencial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Dar vueltas: el movimiento circular',
    'Estudio del movimiento circular uniforme y sus magnitudes con el análisis de un sistema de transmisión real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Lanzamientos: el movimiento parabólico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='El movimiento parabólico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Lanzamos una pelota hacia adelante y observamos su trayectoria curva al caer; comparamos con dejar caer otra al mismo tiempo. Los estudiantes notan que el movimiento de un proyectil combina un avance horizontal con una caída. Recuperan el MRU y la caída libre (MRUV) de 2° y descubren el movimiento parabólico como composición de ambos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO PARABÓLICO como COMPOSICIÓN de un movimiento horizontal UNIFORME (MRU) y uno vertical de CAÍDA LIBRE (MRUV) simultáneos e INDEPENDIENTES. Estudiamos el lanzamiento HORIZONTAL y el OBLICUO, la trayectoria PARABÓLICA y el cálculo del ALCANCE, la ALTURA MÁXIMA y el TIEMPO DE VUELO, con aplicaciones a los deportes, los chorros de agua y la balística. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de lanzamiento horizontal y oblicuo calculando alcance, altura y tiempo de vuelo, descomponiendo el movimiento en sus componentes. Realizan una experiencia (lanzar un proyectil con un ángulo y medir su alcance) y comparan el resultado con el cálculo teórico, presentando su análisis del movimiento parabólico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento parabólico? ¿Cómo lo aprendí? ¿Por qué el movimiento horizontal y el vertical son independientes? ¿Cómo me ayuda esto a entender un tiro en el deporte? ¿Qué ángulo da el mayor alcance? Valoramos la capacidad de la física para descomponer fenómenos complejos en partes más simples. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el método físico de descomponer fenómenos complejos en partes simples y demuestra rigor en el análisis del movimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento parabólico como composición de MRU y caída libre y la independencia de los movimientos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de proyectiles descomponiendo el movimiento y compara el alcance teórico con el medido en un experimento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lanzamientos: el movimiento parabólico',
    'Estudio del movimiento parabólico de proyectiles con problemas y una experiencia de medición de alcance.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La fuerza que mueve los astros: gravitación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='La dinámica circular y la gravitación universal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos girar un objeto atado a una cuerda y sentimos cómo tira hacia el centro; soltamos y sale disparado en línea recta. Los estudiantes se preguntan qué fuerza mantiene a la Luna girando alrededor de la Tierra sin caer ni escapar. Recuperan las leyes de Newton de 2° y descubren la fuerza centrípeta y la gravitación universal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la FUERZA CENTRÍPETA (Fc = m·v²/r) como causa del movimiento circular, con ejemplos (curvas, satélites, centrifugado). Enunciamos la LEY DE GRAVITACIÓN UNIVERSAL de Newton (F = G·m₁·m₂/r²) y explicamos el PESO como fuerza gravitatoria. Estudiamos el movimiento de los PLANETAS y SATÉLITES (leyes de KEPLER, noción) y la gravedad en la Tierra y otros cuerpos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de fuerza centrípeta y de gravitación universal (la fuerza entre dos cuerpos, el peso en otro planeta). Investigan cómo se mantienen en órbita los satélites o la Estación Espacial y elaboran un esquema del sistema solar con la gravitación, presentando sus cálculos y explicaciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la fuerza centrípeta y la gravitación? ¿Cómo lo aprendí? ¿Por qué la misma fuerza hace caer una manzana y mantiene a la Luna en órbita? ¿Qué significa que la gravedad sea universal? ¿Cómo cambia mi visión del universo? Valoramos la física como una de las grandes claves para comprender el cosmos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro ante el universo y valora la física como clave para comprender el cosmos y unificar fenómenos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la fuerza centrípeta, la ley de gravitación universal, el peso como fuerza gravitatoria y el movimiento de los astros.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de fuerza centrípeta y gravitación universal y explica el movimiento de satélites y planetas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza que mueve los astros: gravitación',
    'Estudio de la fuerza centrípeta y la gravitación universal con problemas y la explicación del movimiento de los astros.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Choques e impulso: la cantidad de movimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=1 AND titulo='La cantidad de movimiento y el impulso';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos un choque de bolas (billar, canicas) y cómo el cinturón y el airbag protegen en una frenada brusca. Los estudiantes notan que un cuerpo pesado y rápido "golpea" más y que alargar el tiempo del impacto reduce el daño. Recuperan las leyes de Newton de 2° y descubren la cantidad de movimiento y el impulso. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CANTIDAD DE MOVIMIENTO o momento lineal (p = m·v) y el IMPULSO de una fuerza (I = F·t) y su relación con el cambio de la cantidad de movimiento. Enunciamos el principio de CONSERVACIÓN de la cantidad de movimiento en sistemas aislados y estudiamos los CHOQUES (elásticos e inelásticos). Aplicamos todo a la SEGURIDAD (cinturón, airbag), los deportes y la propulsión a reacción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de cantidad de movimiento e impulso y aplican la conservación del momento a choques sencillos (dos cuerpos que chocan y quedan unidos). Analizan cómo el airbag y el cinturón aplican el concepto de impulso para reducir lesiones, y presentan sus cálculos y conclusiones sobre la seguridad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cantidad de movimiento y el impulso? ¿Cómo lo aprendí? ¿Por qué alargar el tiempo de un impacto reduce el daño? ¿Cómo se conserva el momento en un choque? ¿Cómo se relaciona con mi seguridad en un vehículo? Valoramos la física aplicada a la seguridad y al cuidado de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física aplicada a la seguridad y el cuidado de la vida y asume actitudes responsables (uso del cinturón).',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cantidad de movimiento, el impulso, su relación y el principio de conservación del momento en los choques.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de cantidad de movimiento e impulso y aplica la conservación del momento a choques del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Choques e impulso: la cantidad de movimiento',
    'Estudio de la cantidad de movimiento, el impulso y su conservación con problemas de choques y aplicaciones a la seguridad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '3°' AND c.trimestre = 1;


-- ─────────── iteracion-3au-secundaria-fisica-3grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3au — Secundaria · Física · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (movimiento 2D y gravitación) → el trabajo, la
--   energía y la potencia, la hidrodinámica, la termodinámica y los gases,
--   y las máquinas térmicas y la energía.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','3°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del trabajo y la energía, la hidrodinámica, la termodinámica y las máquinas térmicas, a través de la experimentación y la resolución de problemas, para comprender las transformaciones de la energía y su aplicación en la tecnología y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en energía, fluidos y termodinámica. Verbo: Desarrollamos.'),
('Secundaria','Física','3°',2,1,
 'Investigamos la conservación de la energía, el movimiento de los fluidos, las leyes de los gases y la termodinámica y el funcionamiento de las máquinas térmicas, mediante experimentos, para relacionar la física con la tecnología, el uso eficiente de la energía y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y uso eficiente de la energía. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','3°',2,
 'Trabajo, energía y potencia',
 'Repaso y profundización del trabajo mecánico (W = F·d) y la potencia (P = W/t). La energía cinética (½m·v²) y la energía potencial gravitatoria (m·g·h) y elástica. El teorema del trabajo y la energía. El principio de conservación de la energía mecánica y su aplicación a sistemas reales (con rozamiento). El rendimiento de las máquinas. El uso eficiente de la energía y las fuentes de energía de Bolivia.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','3°',2,
 'La hidrodinámica',
 'Los fluidos en movimiento. El caudal y la ecuación de continuidad (a menor sección, mayor velocidad). El principio de Bernoulli (relación entre presión y velocidad de un fluido) y sus aplicaciones (el vuelo de un avión, el atomizador, las tuberías). La viscosidad (noción). La aplicación de la hidrodinámica al riego, el agua potable y la producción. Resolución de problemas del contexto.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','3°',2,
 'La termodinámica y los gases',
 'La teoría cinético-molecular y la temperatura. Las variables de estado de un gas (presión, volumen, temperatura). Las leyes de los gases (Boyle, Charles, Gay-Lussac) y la ley general de los gases ideales (noción). La primera ley de la termodinámica (conservación de la energía: calor, trabajo y energía interna). La segunda ley de la termodinámica (noción) y la dirección de los procesos. Aplicaciones.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',2,
 'Las máquinas térmicas y la energía',
 'La conversión de calor en trabajo: las máquinas térmicas (motor de combustión, máquina de vapor). El rendimiento y las pérdidas de energía. Las fuentes de energía: renovables (solar, eólica, hidroeléctrica, biomasa) y no renovables (combustibles fósiles). La matriz energética de Bolivia. El impacto ambiental de la energía y la transición energética. El uso eficiente y el ahorro de energía.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La energía no se pierde, se transforma"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='Trabajo, energía y potencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos una montaña rusa o un péndulo: la energía pasa de altura a velocidad y viceversa, y poco a poco se "pierde" por el rozamiento. Los estudiantes describen estas transformaciones. Recuperan el trabajo y la energía mecánica de 2° y profundizan en la conservación de la energía en sistemas reales y el rendimiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Profundizamos el TRABAJO (W = F·d) y la POTENCIA (P = W/t), la energía CINÉTICA (½m·v²) y POTENCIAL (m·g·h y elástica). Aplicamos el TEOREMA DEL TRABAJO Y LA ENERGÍA y el principio de CONSERVACIÓN de la energía mecánica a sistemas reales (con ROZAMIENTO, donde parte se disipa como calor). Estudiamos el RENDIMIENTO de las máquinas y el uso eficiente de la energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de conservación de la energía con y sin rozamiento y calculan el rendimiento de una máquina sencilla. Analizan un caso real de transformación de energía (una hidroeléctrica, una bicicleta) siguiendo la energía y sus pérdidas, y proponen mejoras de eficiencia, presentando sus cálculos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo, la energía y la potencia? ¿Cómo lo aprendí? ¿Por qué la energía se conserva pero parte se "pierde" como calor? ¿Por qué importa el rendimiento y la eficiencia? ¿Cómo ahorro energía? Valoramos la conservación de la energía como principio fundamental y el uso eficiente como responsabilidad ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la conservación de la energía como principio fundamental y asume el uso eficiente y el ahorro de energía como responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo, la potencia, las formas de energía mecánica, su conservación en sistemas reales y el rendimiento.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de conservación de la energía con rozamiento, calcula el rendimiento y propone mejoras de eficiencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía no se pierde, se transforma',
    'Estudio del trabajo, la energía y el rendimiento con la conservación de la energía en sistemas reales y mejoras de eficiencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los fluidos en movimiento: hidrodinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='La hidrodinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Tapamos parcialmente la salida de una manguera y vemos que el agua sale con más fuerza y llega más lejos. Soplamos entre dos hojas de papel y, en lugar de separarse, se juntan. Los estudiantes se sorprenden y conversan sobre estos efectos. Recuperan la hidrostática de 2° y descubren la hidrodinámica: los fluidos en movimiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos los FLUIDOS EN MOVIMIENTO: el CAUDAL y la ECUACIÓN DE CONTINUIDAD (a menor sección, mayor velocidad) y el PRINCIPIO DE BERNOULLI (a mayor velocidad de un fluido, menor presión) con sus aplicaciones (el vuelo de un avión, el atomizador, las tuberías). Presentamos la VISCOSIDAD y aplicamos la hidrodinámica al riego, el agua potable y la producción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de caudal y continuidad (cómo cambia la velocidad al variar la sección de una tubería) y explican con Bernoulli fenómenos cotidianos (por qué un techo puede volar con viento fuerte). Analizan un sistema real de su entorno (el riego, una red de agua) aplicando la hidrodinámica y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la hidrodinámica? ¿Cómo lo aprendí? ¿Por qué el agua sale más rápido por una abertura más pequeña? ¿Cómo explica Bernoulli el vuelo o el viento? ¿Cómo se aplica al agua y al riego de mi comunidad? Valoramos la física de los fluidos para comprender y mejorar el manejo del agua, vital para la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de los fluidos para el manejo del agua como recurso vital y demuestra curiosidad experimental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el caudal, la ecuación de continuidad y el principio de Bernoulli y sus aplicaciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de caudal y continuidad y explica con Bernoulli fenómenos y sistemas hidráulicos del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los fluidos en movimiento: hidrodinámica',
    'Estudio de la hidrodinámica (caudal, continuidad, Bernoulli) con el análisis de un sistema hidráulico del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Calor, gases y termodinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='La termodinámica y los gases';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos cómo se infla un globo al calentarlo, cómo sube la tapa de una olla con vapor y cómo una jeringa tapada cuesta más comprimir. Los estudiantes relacionan presión, volumen y temperatura de un gas. Recuperan el calor y la temperatura de 2° y profundizan en las leyes de los gases y la termodinámica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la TEORÍA CINÉTICO-MOLECULAR y la TEMPERATURA, y las VARIABLES DE ESTADO de un gas (presión, volumen, temperatura). Estudiamos las LEYES DE LOS GASES (Boyle, Charles, Gay-Lussac) y la ley general de los gases ideales. Enunciamos la PRIMERA LEY de la termodinámica (calor, trabajo y energía interna) y la SEGUNDA LEY (dirección de los procesos) con sus aplicaciones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con las leyes de los gases (cómo cambia el volumen o la presión al variar la temperatura) y explican con la primera ley una transformación de energía (calor en trabajo). Realizan una experiencia sencilla con gases (un globo, una jeringa) y la interpretan con las leyes estudiadas, presentando su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los gases y la termodinámica? ¿Cómo lo aprendí? ¿Cómo se relacionan la presión, el volumen y la temperatura? ¿Qué dice la primera ley sobre la energía? ¿Dónde veo estas leyes (ollas, motores, neumáticos)? Valoramos las leyes de la termodinámica como fundamento de muchas tecnologías de la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor científico y valora las leyes de la termodinámica como fundamento de las tecnologías cotidianas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de los gases, las variables de estado y la primera y segunda ley de la termodinámica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con las leyes de los gases e interpreta una experiencia con la primera ley de la termodinámica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Calor, gases y termodinámica',
    'Estudio de las leyes de los gases y la termodinámica con problemas y una experiencia con gases del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Máquinas térmicas y energía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=2 AND titulo='Las máquinas térmicas y la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Pensamos cómo el calor mueve cosas: el vapor que empuja la tapa de una olla, el motor de un auto que quema combustible para avanzar. Los estudiantes conversan sobre de dónde viene la energía que usamos y qué problemas trae quemar combustibles. Recuperan la termodinámica y enlazan con las máquinas térmicas y las fuentes de energía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las MÁQUINAS TÉRMICAS (conversión de calor en trabajo: motor de combustión, máquina de vapor), su RENDIMIENTO y las pérdidas de energía. Estudiamos las FUENTES DE ENERGÍA renovables (solar, eólica, hidroeléctrica, biomasa) y no renovables (combustibles fósiles), la MATRIZ ENERGÉTICA de Bolivia, el IMPACTO AMBIENTAL de la energía, la TRANSICIÓN ENERGÉTICA y el ahorro. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes investigan una fuente de energía (la hidroeléctrica, la solar, el gas) y su importancia para Bolivia, analizando ventajas, desventajas e impacto ambiental. Comparan las fuentes renovables y no renovables y proponen, en un afiche o informe, ideas para una matriz energética más limpia y eficiente, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las máquinas térmicas y la energía? ¿Cómo lo aprendí? ¿Por qué ninguna máquina aprovecha el 100 % de la energía? ¿Por qué conviene transitar a energías limpias? ¿Cómo ahorro energía en mi vida? Valoramos las energías renovables y el uso eficiente como compromiso con el ambiente y el futuro de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora las energías renovables y el uso eficiente como compromiso con el ambiente y el futuro energético de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las máquinas térmicas, su rendimiento y las fuentes de energía renovables y no renovables y su impacto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga una fuente de energía, compara fuentes renovables y no renovables y propone ideas para una matriz energética limpia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas térmicas y energía',
    'Estudio de las máquinas térmicas y las fuentes de energía con la investigación de una fuente y propuestas de energía limpia para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '3°' AND c.trimestre = 2;


-- ─────────── iteracion-3av-secundaria-fisica-3grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3av — Secundaria · Física · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la electrostática, la electrodinámica y los circuitos,
--   el electromagnetismo y las ondas electromagnéticas y la tecnología.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','3°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la electrostática, los circuitos eléctricos, el electromagnetismo y las ondas electromagnéticas, a través de la experimentación y el montaje de circuitos, para comprender los fenómenos eléctricos y su aplicación responsable en la tecnología.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electricidad, electromagnetismo y ondas EM. Verbo: Desarrollamos.'),
('Secundaria','Física','3°',3,1,
 'Investigamos las cargas y los campos eléctricos, los circuitos, la relación entre electricidad y magnetismo y las ondas electromagnéticas, mediante experimentos y montajes, para relacionar la física con la tecnología, las comunicaciones y el uso responsable de la energía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','3°',3,
 'La electrostática',
 'La carga eléctrica: positiva y negativa, conservación y cuantización (noción). La electrización (por frotamiento, contacto e inducción). Los conductores y aislantes. La ley de Coulomb (fuerza entre cargas, F = k·q₁·q₂/r²). El campo eléctrico y las líneas de campo (noción). El potencial eléctrico (noción). Las aplicaciones (el pararrayos, la fotocopiadora) y los riesgos de la electricidad estática.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',3,
 'La electrodinámica y los circuitos',
 'La corriente eléctrica y su sentido. Las magnitudes: voltaje, intensidad y resistencia (repaso) y la Ley de Ohm (V = I·R). La resistividad y los factores de la resistencia. Los circuitos en serie, en paralelo y mixtos: cálculo de la resistencia equivalente, la corriente y el voltaje. La potencia eléctrica (P = V·I) y la energía consumida. El uso seguro y eficiente de la electricidad en el hogar.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','3°',3,
 'El electromagnetismo',
 'La relación entre la electricidad y el magnetismo. El campo magnético creado por una corriente (Oersted) y el electroimán. La fuerza magnética sobre una corriente. El motor eléctrico (transformación de energía eléctrica en mecánica). La inducción electromagnética (Faraday): generación de corriente por un campo magnético variable. El generador y el alternador. El transformador. Las aplicaciones tecnológicas del electromagnetismo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','3°',3,
 'Las ondas electromagnéticas y la tecnología',
 'Las ondas electromagnéticas: la unión de los campos eléctrico y magnético que se propagan sin medio. El espectro electromagnético (ondas de radio, microondas, infrarrojo, luz visible, ultravioleta, rayos X, gamma). La luz como onda electromagnética. Las aplicaciones: las telecomunicaciones (radio, TV, celular, internet), la medicina y la tecnología. El uso responsable de las tecnologías y la física al servicio de la sociedad.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cargas y campos: la electrostática"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='La electrostática';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Frotamos un globo o una regla en el cabello y atraemos papelitos o desviamos un chorro de agua. Sentimos un chispazo al tocar algo tras caminar sobre una alfombra. Los estudiantes experimentan la atracción y repulsión eléctrica. Recuperan la carga eléctrica de 1° y profundizan en la electrostática, la ley de Coulomb y el campo eléctrico. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CARGA ELÉCTRICA (positiva y negativa, conservación) y la ELECTRIZACIÓN (por frotamiento, contacto e INDUCCIÓN), y los CONDUCTORES y AISLANTES. Enunciamos la LEY DE COULOMB (F = k·q₁·q₂/r²) y presentamos el CAMPO ELÉCTRICO y sus líneas y el POTENCIAL eléctrico. Estudiamos aplicaciones (el PARARRAYOS, la fotocopiadora) y los riesgos de la electricidad estática. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la ley de Coulomb (fuerza entre cargas) y realizan experiencias de electrización (un electroscopio casero) interpretando los resultados. Investigan una aplicación de la electrostática (el pararrayos, la pintura electrostática) y la explican con los conceptos estudiados, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electrostática? ¿Cómo lo aprendí? ¿Por qué los cuerpos se atraen o se repelen al electrizarse? ¿Cómo protege un pararrayos? ¿Qué riesgos tiene la electricidad estática? Valoramos la física para comprender y aprovechar con seguridad los fenómenos eléctricos de la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad experimental y valora la física para comprender y aprovechar con seguridad los fenómenos eléctricos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la carga eléctrica, la electrización, la ley de Coulomb y la noción de campo y potencial eléctrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la ley de Coulomb, realiza experiencias de electrización y explica una aplicación de la electrostática.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cargas y campos: la electrostática',
    'Estudio de la electrostática y la ley de Coulomb con experiencias de electrización y una aplicación del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El camino de la corriente: los circuitos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='La electrodinámica y los circuitos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Armamos circuitos con pila, cables y focos y probamos qué pasa al conectarlos en serie y en paralelo (cómo cambia el brillo, qué ocurre si uno se quema). Los estudiantes observan y registran. Recuperan la electricidad y la Ley de Ohm de 2° y profundizan en el cálculo de circuitos en serie, paralelo y mixtos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CORRIENTE eléctrica y las magnitudes (VOLTAJE, INTENSIDAD, RESISTENCIA) y la LEY DE OHM (V = I·R), la RESISTIVIDAD y los factores de la resistencia. Estudiamos los CIRCUITOS en SERIE, en PARALELO y MIXTOS: el cálculo de la resistencia EQUIVALENTE, la corriente y el voltaje en cada parte, la POTENCIA eléctrica (P = V·I) y la ENERGÍA consumida, y el uso seguro y eficiente en el hogar. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven circuitos en serie, paralelo y mixtos calculando la resistencia equivalente, la corriente y el voltaje, y verifican con un montaje real cuando es posible. Calculan el consumo y el costo de energía de aparatos del hogar a partir de su potencia, y elaboran un plan de ahorro y seguridad eléctrica que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los circuitos eléctricos? ¿Cómo lo aprendí? ¿Qué diferencia hay entre serie y paralelo? ¿Por qué las casas se conectan en paralelo? ¿Cómo uso la electricidad con seguridad y ahorro? Valoramos la electricidad como recurso valioso que debemos usar con seguridad, eficiencia y conciencia ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Asume el uso seguro, eficiente y responsable de la electricidad en el hogar con conciencia ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la Ley de Ohm, los circuitos en serie, paralelo y mixtos y la potencia y la energía eléctrica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve circuitos en serie, paralelo y mixtos, calcula el consumo de energía y elabora un plan de ahorro y seguridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El camino de la corriente: los circuitos',
    'Estudio de los circuitos en serie, paralelo y mixtos con su cálculo, el montaje y un plan de ahorro y seguridad eléctrica.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Electricidad y magnetismo unidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='El electromagnetismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Acercamos una brújula a un cable con corriente y vemos que la aguja se mueve; movemos un imán dentro de una bobina conectada a un foco y este parpadea. Los estudiantes se asombran al ver que la electricidad y el magnetismo se influyen. Recuperan el magnetismo y el electroimán de 1° y descubren el electromagnetismo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la relación entre ELECTRICIDAD y MAGNETISMO: el CAMPO MAGNÉTICO creado por una corriente (OERSTED) y el ELECTROIMÁN, y la FUERZA magnética sobre una corriente (el MOTOR eléctrico). Estudiamos la INDUCCIÓN ELECTROMAGNÉTICA (FARADAY): la generación de corriente por un campo magnético variable, el GENERADOR, el alternador y el TRANSFORMADOR, con sus aplicaciones tecnológicas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen un electroimán y/o un motor eléctrico sencillo (con pila, cable e imán) y explican su funcionamiento con el electromagnetismo. Investigan cómo se genera la electricidad que llega a sus casas (la inducción en una central) y elaboran un esquema del camino de la energía desde la central hasta el hogar, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el electromagnetismo? ¿Cómo lo aprendí? ¿Por qué la electricidad y el magnetismo están unidos? ¿Cómo se genera la electricidad que uso? ¿Qué tecnologías dependen del electromagnetismo (motores, generadores)? Valoramos el electromagnetismo como uno de los grandes descubrimientos que transformaron la vida moderna. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el electromagnetismo como descubrimiento que transformó la vida moderna y demuestra interés por la innovación tecnológica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la relación entre electricidad y magnetismo, el motor eléctrico, la inducción electromagnética y el generador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye un electroimán o motor sencillo y explica la generación de electricidad mediante la inducción electromagnética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Electricidad y magnetismo unidos',
    'Estudio del electromagnetismo y la inducción con la construcción de un electroimán o motor y el esquema de la generación eléctrica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ondas que conectan el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='3°'
      AND trimestre=3 AND titulo='Las ondas electromagnéticas y la tecnología';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Pensamos cómo llega la señal al celular, la radio o el control remoto sin cables. Los estudiantes mencionan ondas que no vemos (radio, wifi, infrarrojo) y la luz que sí vemos. Recuperan las ondas, el sonido y la luz de 2° y el electromagnetismo recién visto, y descubren las ondas electromagnéticas que conectan el mundo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las ONDAS ELECTROMAGNÉTICAS (campos eléctrico y magnético que se propagan sin medio) y el ESPECTRO ELECTROMAGNÉTICO (ondas de radio, microondas, infrarrojo, LUZ VISIBLE, ultravioleta, rayos X, gamma). Explicamos la LUZ como onda electromagnética y las APLICACIONES: las TELECOMUNICACIONES (radio, TV, celular, internet), la medicina y la tecnología, junto al uso responsable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes elaboran un esquema del espectro electromagnético con las aplicaciones de cada tipo de onda (la radio, el microondas, los rayos X). Investigan cómo funciona una tecnología de comunicación (el celular, el wifi) basada en ondas electromagnéticas y reflexionan sobre su uso responsable, presentando un informe o exposición. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ondas electromagnéticas? ¿Cómo lo aprendí? ¿Cómo viajan las señales sin cables? ¿Qué tienen en común la luz, la radio y los rayos X? ¿Cómo uso responsablemente la tecnología? Valoramos la física de las ondas electromagnéticas como base de las comunicaciones y la tecnología que conecta a la humanidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de las ondas electromagnéticas como base de las comunicaciones y asume un uso responsable de la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las ondas electromagnéticas, el espectro electromagnético y la luz como onda y sus aplicaciones tecnológicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Representa el espectro electromagnético con sus aplicaciones e investiga una tecnología de comunicación basada en ondas EM.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ondas que conectan el mundo',
    'Estudio de las ondas electromagnéticas y el espectro con un esquema de aplicaciones y la investigación de una tecnología de comunicación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '3°' AND c.trimestre = 3;


-- ─────────── iteracion-3aw-secundaria-quimica-3grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aw — Secundaria · Química · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (reacciones, mol, estequiometría) → las reacciones
--   químicas y la energía, las reacciones de óxido-reducción, la cinética y
--   el equilibrio químico, y los ácidos, las bases y el pH.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','3°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las reacciones químicas y la energía, las reacciones redox, la cinética y el equilibrio químico y los ácidos y bases, a través de la experimentación y la resolución de problemas, para comprender las transformaciones de la materia y su aplicación.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en reacciones, redox, cinética y ácido-base. Verbo: Desarrollamos.'),
('Secundaria','Química','3°',1,1,
 'Investigamos la energía de las reacciones, los procesos de óxido-reducción, la velocidad y el equilibrio de las reacciones y el comportamiento de los ácidos y las bases, mediante experimentos, para relacionar la química con la industria, la salud y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','3°',1,
 'Las reacciones químicas y la energía',
 'Repaso de la reacción química y el balanceo. La clasificación de las reacciones (síntesis, descomposición, sustitución simple y doble). La energía en las reacciones: reacciones exotérmicas (liberan energía) y endotérmicas (absorben energía). La entalpía (noción) y los diagramas de energía. La combustión como reacción exotérmica. Las reacciones cotidianas y su energía. Resolución de problemas del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',1,
 'Las reacciones de óxido-reducción (redox)',
 'La oxidación (pérdida de electrones) y la reducción (ganancia de electrones). El número de oxidación y su variación en una reacción. El agente oxidante y el agente reductor. El balanceo de ecuaciones redox sencillas (por el método del número de oxidación). Las reacciones redox cotidianas: la corrosión, la combustión, la respiración, la fotosíntesis y las pilas. Aplicaciones e importancia.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',1,
 'La cinética y el equilibrio químico',
 'La velocidad de las reacciones químicas. Los factores que afectan la velocidad (concentración, temperatura, superficie de contacto, catalizadores). El equilibrio químico: las reacciones reversibles y el estado de equilibrio (noción). El principio de Le Chatelier (cómo se desplaza el equilibrio, noción). Las aplicaciones a la industria y a los procesos biológicos. Experiencias sobre la velocidad de reacción.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',1,
 'Ácidos, bases y pH',
 'Las teorías ácido-base (Arrhenius y Brønsted-Lowry, nociones). Las propiedades de los ácidos y las bases. La escala de pH y el pOH. La medición del pH con indicadores y con instrumentos. La reacción de neutralización y la titulación (noción). Las aplicaciones: el pH en el cuerpo, los suelos, el agua y los alimentos. La lluvia ácida. El manejo seguro de ácidos y bases.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las reacciones y su energía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='Las reacciones químicas y la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos reacciones que liberan calor (la combustión de un fósforo, la mezcla que se calienta) con otras que lo absorben y se enfrían (algunas disoluciones). Los estudiantes tocan los recipientes y registran si se calientan o enfrían. Recuperan las reacciones y el balanceo de 2° y descubren que toda reacción implica un intercambio de energía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la CLASIFICACIÓN de las reacciones (síntesis, descomposición, sustitución simple y doble) y la ENERGÍA en las reacciones: las EXOTÉRMICAS (liberan energía) y las ENDOTÉRMICAS (absorben energía). Presentamos la ENTALPÍA y los DIAGRAMAS DE ENERGÍA, y la COMBUSTIÓN como reacción exotérmica, relacionando todo con reacciones cotidianas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican reacciones dadas según su tipo y según sean exotérmicas o endotérmicas, y dibujan su diagrama de energía. Realizan una experiencia sencilla midiendo el cambio de temperatura de una reacción y la interpretan, presentando sus resultados y relacionándolos con procesos de la vida (cocción, respiración, combustión). (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones y su energía? ¿Cómo lo aprendí? ¿Por qué unas reacciones liberan calor y otras lo absorben? ¿Dónde aprovecho la energía de las reacciones (cocción, combustibles)? ¿Cómo se conecta con la conservación de la energía? Valoramos la química para comprender y aprovechar la energía de las transformaciones de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química para comprender y aprovechar la energía de las transformaciones de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la clasificación de las reacciones y la energía en las reacciones exotérmicas y endotérmicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica reacciones y su energía, dibuja diagramas de energía e interpreta el cambio de temperatura de una reacción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las reacciones y su energía',
    'Estudio de la clasificación y la energía de las reacciones (exo/endotérmicas) con una experiencia de medición de temperatura.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Ganar y perder electrones: las reacciones redox"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='Las reacciones de óxido-reducción (redox)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos un clavo que se oxida, una manzana cortada que se oscurece y una pila que da energía. Los estudiantes notan que en todos algo cambia químicamente. Recuperan el número de oxidación de 2° y descubren que detrás de la oxidación, la combustión y las pilas hay un intercambio de electrones: las reacciones redox. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la OXIDACIÓN (pérdida de electrones) y la REDUCCIÓN (ganancia de electrones) y la variación del NÚMERO DE OXIDACIÓN en una reacción. Definimos el AGENTE OXIDANTE y el AGENTE REDUCTOR y el BALANCEO de ecuaciones REDOX sencillas (por el número de oxidación). Reconocemos reacciones redox cotidianas: corrosión, combustión, respiración, fotosíntesis y pilas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican la oxidación y la reducción en ecuaciones dadas, reconocen los agentes oxidante y reductor y balancean reacciones redox sencillas. Analizan una reacción redox de la vida (la corrosión del hierro o una pila casera) explicando el flujo de electrones, y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones redox? ¿Cómo lo aprendí? ¿Por qué la oxidación y la reducción ocurren siempre juntas? ¿Dónde veo redox en la vida (corrosión, pilas, respiración)? ¿Cómo se relaciona con la energía? Valoramos la química redox como base de procesos vitales y tecnológicos fundamentales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora las reacciones redox como base de procesos vitales y tecnológicos fundamentales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la oxidación, la reducción, los agentes oxidante y reductor y el balanceo de reacciones redox sencillas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica la oxidación y la reducción, reconoce los agentes y balancea reacciones redox sencillas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ganar y perder electrones: las reacciones redox',
    'Estudio de las reacciones de óxido-reducción con el balanceo redox y el análisis de una reacción redox cotidiana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Rapidez y equilibrio de las reacciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='La cinética y el equilibrio químico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos cuánto tarda en disolverse un comprimido efervescente entero y triturado, en agua fría y caliente. Los estudiantes ven que la reacción es más rápida al triturar y al calentar. Recuperan las reacciones químicas y descubren la cinética (la velocidad de reacción) y la idea de equilibrio en reacciones reversibles. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la VELOCIDAD de las reacciones y los FACTORES que la afectan (CONCENTRACIÓN, TEMPERATURA, SUPERFICIE de contacto, CATALIZADORES). Presentamos el EQUILIBRIO QUÍMICO: las reacciones REVERSIBLES y el estado de equilibrio, y el principio de LE CHATELIER (cómo se desplaza el equilibrio). Relacionamos todo con la industria y los procesos biológicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes diseñan y realizan una experiencia para comprobar cómo un factor (temperatura, superficie o concentración) afecta la velocidad de una reacción, registran los tiempos y concluyen. Explican con sus resultados un proceso del contexto (la conservación de alimentos en frío, la cocción) y presentan su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la velocidad y el equilibrio de las reacciones? ¿Cómo lo aprendí? ¿Por qué la comida se conserva mejor en frío? ¿Cómo aceleramos o frenamos una reacción? ¿Qué es el equilibrio químico? Valoramos la química para controlar las reacciones en beneficio de la vida y la producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra actitud investigativa y valora la química para controlar las reacciones en beneficio de la vida y la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la velocidad de reacción, los factores que la afectan y la noción de equilibrio químico y principio de Le Chatelier.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Diseña y realiza una experiencia sobre un factor que afecta la velocidad de reacción y explica un proceso del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Rapidez y equilibrio de las reacciones',
    'Estudio de la cinética y el equilibrio químico con una experiencia sobre los factores que afectan la velocidad de reacción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ácidos, bases y el pH"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=1 AND titulo='Ácidos, bases y pH';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Medimos con papel indicador o col morada el pH de varias sustancias (limón, agua, jabón, leche, vinagre, bicarbonato). Los estudiantes ordenan las sustancias de más ácida a más básica. Recuperan los ácidos, bases y la escala de pH de 1° y 2° y los abordan ahora de forma más cuantitativa con las teorías ácido-base. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las TEORÍAS ÁCIDO-BASE (Arrhenius y Brønsted-Lowry) y las PROPIEDADES de ácidos y bases. Estudiamos la escala de pH y el pOH y la MEDICIÓN del pH con indicadores e instrumentos, la NEUTRALIZACIÓN y la TITULACIÓN. Aplicamos el pH al cuerpo, los suelos, el agua y los alimentos, abordamos la LLUVIA ÁCIDA y el manejo seguro de ácidos y bases. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una escala de pH con las sustancias medidas y elaboran su propio indicador natural (col morada). Investigan la importancia del pH en un contexto (el suelo para la agricultura, el agua, el cuerpo) y proponen medidas (corregir el pH de un suelo, manejar con seguridad un producto), presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ácidos, las bases y el pH? ¿Cómo lo aprendí? ¿Por qué es importante el pH en el suelo, el agua y el cuerpo? ¿Cómo manejo con seguridad ácidos y bases? ¿Qué es la lluvia ácida y cómo se evita? Valoramos la química del pH para cuidar la salud, la agricultura y el ambiente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química del pH para cuidar la salud, la agricultura y el ambiente y asume el manejo seguro de ácidos y bases.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las teorías ácido-base, la escala de pH y pOH, la neutralización y la importancia del pH en distintos contextos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Mide y ordena el pH de sustancias, elabora un indicador natural e investiga la importancia del pH en un contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos, bases y el pH',
    'Estudio de los ácidos, las bases y el pH con la medición con indicadores naturales y la importancia del pH en el contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '3°' AND c.trimestre = 1;


-- ─────────── iteracion-3ax-secundaria-quimica-3grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ax — Secundaria · Química · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (reacciones, redox, ácido-base) → la QUÍMICA
--   DEL CARBONO: el carbono y la química orgánica, los hidrocarburos, los
--   grupos funcionales y los polímeros.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','3°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del carbono y la química orgánica, los hidrocarburos, los grupos funcionales y los polímeros, a través de la experimentación, para comprender los compuestos del carbono y su aplicación en la vida, la industria y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en química orgánica, hidrocarburos y polímeros. Verbo: Desarrollamos.'),
('Secundaria','Química','3°',2,1,
 'Investigamos las propiedades del carbono, los hidrocarburos y los grupos funcionales orgánicos y los polímeros, mediante el estudio de fórmulas y experimentos, para relacionar la química orgánica con los combustibles, los materiales y el cuidado del ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a combustibles y materiales. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','3°',2,
 'El carbono y la química orgánica',
 'La química orgánica como la química de los compuestos del carbono. Las propiedades del átomo de carbono: la tetravalencia y la capacidad de formar cadenas (lineales, ramificadas y cíclicas) y enlaces simples, dobles y triples. Las fórmulas en química orgánica (molecular, semidesarrollada, desarrollada). La gran cantidad y diversidad de compuestos orgánicos. La importancia del carbono para la vida y los materiales.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',2,
 'Los hidrocarburos',
 'Los hidrocarburos: compuestos de carbono e hidrógeno. Los alcanos (enlaces simples), alquenos (un doble enlace) y alquinos (un triple enlace): características, nomenclatura básica y fórmulas. Las propiedades y los usos de los hidrocarburos. El petróleo y el gas natural: origen, composición, refinación y derivados. Los hidrocarburos en Bolivia (gas natural) y su importancia económica. La combustión y el impacto ambiental.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',2,
 'Los grupos funcionales orgánicos',
 'El grupo funcional como el rasgo que define las propiedades de un compuesto orgánico. Las principales funciones: alcoholes, aldehídos y cetonas, ácidos carboxílicos, ésteres, éteres y aminas (introducción, nomenclatura y ejemplos cotidianos). El reconocimiento de grupos funcionales en sustancias de la vida diaria (alcohol, vinagre, aromas, jabones). La relación entre la estructura y las propiedades de los compuestos orgánicos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',2,
 'Los polímeros y la química orgánica en la vida',
 'Los polímeros: grandes moléculas formadas por la unión de unidades repetidas (monómeros). Los polímeros naturales (almidón, celulosa, proteínas, caucho) y sintéticos (plásticos, fibras, PVC). La polimerización (noción). Los usos de los polímeros y los plásticos. El problema de los plásticos y los residuos. Las alternativas: biodegradables, reciclaje. La química orgánica al servicio de la vida con responsabilidad ambiental.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El carbono: el átomo de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='El carbono y la química orgánica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos una lista de cosas hechas de compuestos de carbono: alimentos, combustibles, plásticos, telas, medicamentos, nuestro propio cuerpo. Los estudiantes se asombran de cuánto del mundo está hecho de carbono. Recuperan el enlace covalente de 2° y descubren por qué el carbono forma tantos compuestos: la química orgánica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA ORGÁNICA (la química de los compuestos del CARBONO) y las propiedades del átomo de carbono: la TETRAVALENCIA y la capacidad de formar CADENAS (lineales, ramificadas, cíclicas) y enlaces SIMPLES, DOBLES y TRIPLES. Estudiamos las FÓRMULAS orgánicas (molecular, semidesarrollada, desarrollada) y explicamos la enorme diversidad de los compuestos del carbono. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes representan, con modelos o dibujos, distintas cadenas de carbono y escriben sus fórmulas en las tres formas. Construyen modelos moleculares de compuestos sencillos mostrando la tetravalencia del carbono y los distintos enlaces, y presentan sus modelos explicando por qué el carbono origina tantos compuestos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el carbono y la química orgánica? ¿Cómo lo aprendí? ¿Por qué el carbono forma tantos compuestos distintos? ¿Cuánto de mi vida diaria está hecho de carbono? ¿Por qué se llama "la química de la vida"? Valoramos la química orgánica para comprender los materiales y la vida misma. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra asombro y rigor ante la diversidad de la materia y valora la química orgánica para comprender los materiales y la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las propiedades del carbono (tetravalencia, cadenas, tipos de enlace) y las fórmulas de los compuestos orgánicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Representa cadenas de carbono, escribe fórmulas orgánicas y construye modelos moleculares de compuestos sencillos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El carbono: el átomo de la vida',
    'Estudio del carbono y la química orgánica con la representación de cadenas y modelos moleculares de compuestos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los hidrocarburos: energía del carbono"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='Los hidrocarburos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos del gas de la cocina, la gasolina, el diésel y el GLP: ¿de dónde vienen y qué tienen en común? Los estudiantes reconocen que son combustibles derivados del petróleo y el gas. Recuperan el carbono y sus enlaces y descubren los hidrocarburos, base de los combustibles y de la economía del gas en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los HIDROCARBUROS (carbono e hidrógeno): los ALCANOS (enlaces simples), ALQUENOS (un doble enlace) y ALQUINOS (un triple enlace), con su nomenclatura básica y sus fórmulas. Estudiamos sus propiedades y usos, el PETRÓLEO y el GAS NATURAL (origen, refinación y derivados), los hidrocarburos en BOLIVIA y su importancia económica, y la COMBUSTIÓN y su impacto ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes escriben y nombran fórmulas de alcanos, alquenos y alquinos sencillos y los clasifican. Elaboran un esquema de la refinación del petróleo y sus derivados (gasolina, diésel, GLP, asfalto) e investigan la importancia del gas natural para Bolivia, presentando sus trabajos con una reflexión sobre el impacto ambiental de la combustión. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los hidrocarburos? ¿Cómo lo aprendí? ¿Por qué el gas y el petróleo son tan importantes para Bolivia? ¿Qué impacto ambiental tiene quemarlos? ¿Por qué conviene industrializarlos y diversificar la energía? Valoramos los recursos hidrocarburíferos de Bolivia y la responsabilidad ambiental en su uso. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora los recursos hidrocarburíferos de Bolivia y asume la responsabilidad ambiental en el uso de los combustibles.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los hidrocarburos (alcanos, alquenos, alquinos), su nomenclatura básica y el petróleo y el gas natural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Nombra y formula hidrocarburos sencillos y elabora un esquema de la refinación del petróleo y los derivados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los hidrocarburos: energía del carbono',
    'Estudio de los hidrocarburos, el petróleo y el gas con su nomenclatura y la importancia del gas natural para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los grupos funcionales orgánicos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='Los grupos funcionales orgánicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Identificamos sustancias cotidianas: el alcohol de la farmacia, el ácido del vinagre, el aroma de una fruta (éster), el jabón. Los estudiantes notan que cada una tiene propiedades distintas (olor, sabor, función). Recuperan la química orgánica y descubren que un "grupo funcional" determina las propiedades de cada compuesto. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el GRUPO FUNCIONAL como el rasgo que define las propiedades de un compuesto orgánico, y las principales funciones: ALCOHOLES, ALDEHÍDOS y CETONAS, ÁCIDOS CARBOXÍLICOS, ÉSTERES, ÉTERES y AMINAS, con su nomenclatura básica y ejemplos cotidianos. Aprendemos a RECONOCER grupos funcionales en sustancias de la vida diaria y relacionamos la estructura con las propiedades. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican el grupo funcional de varias fórmulas y de sustancias cotidianas (alcohol, vinagre, un aroma, un jabón) y los clasifican. Elaboran una "tabla de grupos funcionales" con la fórmula del grupo, un ejemplo cotidiano y su uso, y la presentan relacionando la estructura química con las propiedades observadas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los grupos funcionales? ¿Cómo lo aprendí? ¿Por qué un pequeño grupo de átomos define las propiedades de toda la molécula? ¿Qué grupos funcionales reconozco en mi vida diaria? ¿Cómo se relaciona la estructura con las propiedades? Valoramos la química orgánica para comprender las sustancias que usamos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y curiosidad científica y valora la química orgánica para comprender las sustancias de la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los principales grupos funcionales orgánicos, su nomenclatura básica y la relación entre estructura y propiedades.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica y clasifica grupos funcionales en fórmulas y sustancias cotidianas y los relaciona con sus propiedades.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los grupos funcionales orgánicos',
    'Estudio de los grupos funcionales orgánicos con su identificación en sustancias cotidianas y una tabla de funciones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Polímeros: de la naturaleza al plástico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='Los polímeros y la química orgánica en la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos objetos de plástico, telas sintéticas, una bolsa, y también el almidón de la papa y la celulosa del papel. Los estudiantes notan que muchos materiales son grandes moléculas repetidas. Recuperan los grupos funcionales y descubren los polímeros, naturales y sintéticos, y el problema ambiental de los plásticos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los POLÍMEROS: grandes moléculas formadas por unidades repetidas (MONÓMEROS). Distinguimos los polímeros NATURALES (almidón, celulosa, proteínas, caucho) y SINTÉTICOS (plásticos, fibras, PVC) y la POLIMERIZACIÓN. Estudiamos los usos de los plásticos, el PROBLEMA de los plásticos y los residuos, y las ALTERNATIVAS (biodegradables, reciclaje), con responsabilidad ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican objetos según el tipo de polímero (natural o sintético) y elaboran o documentan un bioplástico sencillo (a partir de almidón). Investigan el problema de los plásticos en su comunidad y proponen una campaña de reducción y reciclaje (las 3R), que presentan con compromiso ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los polímeros? ¿Cómo lo aprendí? ¿Por qué los plásticos son tan útiles pero tan problemáticos? ¿Qué alternativas hay (biodegradables, reciclaje)? ¿Cómo reduzco mi consumo de plásticos? Valoramos la química orgánica al servicio de la vida con responsabilidad ambiental y compromiso con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el consumo responsable de plásticos y el compromiso con el reciclaje y el cuidado de la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los polímeros naturales y sintéticos, la polimerización y el problema ambiental de los plásticos y sus alternativas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica polímeros, elabora o documenta un bioplástico y propone una campaña de reducción y reciclaje de plásticos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Polímeros: de la naturaleza al plástico',
    'Estudio de los polímeros naturales y sintéticos con un bioplástico y una campaña de reducción y reciclaje de plásticos.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '3°' AND c.trimestre = 2;


-- ─────────── iteracion-3ay-secundaria-quimica-3grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ay — Secundaria · Química · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: las biomoléculas (bioquímica), la electroquímica (pilas,
--   baterías, litio), la química y la industria y los recursos de Bolivia, y
--   la química, el ambiente y la salud.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','3°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las biomoléculas, la electroquímica, la química en la industria y la química ambiental, a través de la investigación, para comprender la química de la vida y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en bioquímica, electroquímica e industria. Verbo: Desarrollamos.'),
('Secundaria','Química','3°',3,1,
 'Investigamos las biomoléculas de la vida, las pilas y la electroquímica del litio, la química industrial y los recursos de Bolivia y los problemas ambientales, mediante experimentos, para relacionar la química con la salud, la producción y el cuidado del medio ambiente al concluir el tercer grado.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','3°',3,
 'Las biomoléculas y la química de la vida',
 'La bioquímica como la química de los seres vivos. Las biomoléculas y su estructura química: los carbohidratos (mono, di y polisacáridos), los lípidos (grasas, aceites), las proteínas (aminoácidos) y los ácidos nucleicos (ADN, ARN). Las vitaminas y las enzimas. La función de cada biomolécula en el organismo. Los alimentos de Bolivia y su composición. La alimentación saludable desde la química.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','3°',3,
 'La electroquímica: pilas, baterías y litio',
 'La electroquímica: la relación entre las reacciones químicas (redox) y la electricidad. La pila o celda galvánica (generación de corriente a partir de una reacción). Las baterías recargables. La electrólisis (uso de electricidad para producir reacciones, como el galvanizado). El litio y las baterías de litio: importancia y futuro. El litio de Bolivia (salar de Uyuni) y su industrialización. La electroquímica en la tecnología.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',3,
 'La química en la industria y los recursos de Bolivia',
 'La química aplicada a la industria: los procesos químicos en la producción de alimentos, materiales, medicamentos, fertilizantes y combustibles. La industria química y la transformación de las materias primas. Los recursos de Bolivia y su industrialización (gas, litio, minerales, biodiversidad). El valor agregado y la soberanía productiva. La química al servicio del desarrollo con responsabilidad social y ambiental.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',3,
 'La química, el ambiente y la salud',
 'La química y el cuidado del ambiente. La contaminación química del agua, el aire y el suelo y sus efectos en la salud. Los residuos peligrosos y su manejo. La química verde y los procesos sostenibles. La química en los alimentos (aditivos, conservantes) y en los medicamentos: uso responsable. La automedicación y sus riesgos. La química al servicio de la salud y el Vivir Bien con conciencia crítica.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La química de la vida: las biomoléculas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='Las biomoléculas y la química de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Leemos la etiqueta nutricional de alimentos bolivianos (quinua, papa, leche) y clasificamos los nutrientes. Los estudiantes hacen pruebas sencillas (el yodo con el almidón, la grasa que mancha el papel) para detectar biomoléculas. Recuperan la química orgánica de 3° T2 y la bioquímica de Bio-Geo, y profundizan en las biomoléculas como química de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la BIOQUÍMICA y las BIOMOLÉCULAS y su estructura: los CARBOHIDRATOS (mono, di y polisacáridos), los LÍPIDOS (grasas, aceites), las PROTEÍNAS (aminoácidos) y los ÁCIDOS NUCLEICOS (ADN, ARN), además de las VITAMINAS y las ENZIMAS. Relacionamos la FUNCIÓN de cada biomolécula con el organismo, la composición de los alimentos de Bolivia y la alimentación saludable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan pruebas de identificación de biomoléculas en alimentos (almidón, grasas, proteínas) y registran sus resultados. Analizan la composición química de alimentos nativos de Bolivia (quinua, amaranto, tarwi) y su valor nutritivo, y proponen una dieta equilibrada basada en la química de las biomoléculas, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las biomoléculas? ¿Cómo lo aprendí? ¿Cómo se relaciona lo que como con la química de mi cuerpo? ¿Por qué los alimentos nativos de Bolivia son tan valiosos? ¿Qué cambiaré en mi alimentación? Valoramos la química de la vida y los alimentos de nuestros pueblos para cuidar la salud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química de la vida y los alimentos nativos de Bolivia y asume hábitos de alimentación saludable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las biomoléculas (carbohidratos, lípidos, proteínas, ácidos nucleicos) y su función en los seres vivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica biomoléculas en alimentos, analiza la composición de alimentos nativos y propone una dieta equilibrada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la vida: las biomoléculas',
    'Estudio de las biomoléculas con pruebas de identificación en alimentos y el análisis de alimentos nativos de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Química y electricidad: pilas y litio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='La electroquímica: pilas, baterías y litio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Conectamos electrodos a una fruta ácida o a una solución y encendemos un LED, observando que una reacción química produce electricidad. Hablamos de las baterías del celular y del litio de Bolivia. Los estudiantes recuperan las reacciones redox de 3° T1 y descubren la electroquímica: la química convertida en electricidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ELECTROQUÍMICA: la relación entre las reacciones REDOX y la electricidad. Estudiamos la PILA o celda galvánica (genera corriente a partir de una reacción), las BATERÍAS recargables y la ELECTRÓLISIS (usa electricidad para producir reacciones, como el galvanizado). Destacamos el LITIO y las baterías de litio, el litio del SALAR DE UYUNI y su industrialización, y la electroquímica en la tecnología. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una pila casera (con frutas o metales y una solución) y miden o comprueban la corriente que genera, explicando la reacción redox que ocurre. Investigan la importancia del litio de Bolivia para las baterías y la transición energética, analizando los desafíos de su industrialización, y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electroquímica y el litio? ¿Cómo lo aprendí? ¿Cómo una reacción química produce electricidad? ¿Por qué el litio de Bolivia es tan importante para el mundo? ¿Por qué conviene industrializarlo? Valoramos la electroquímica y el litio como oportunidad para el desarrollo soberano y sostenible de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el litio y la electroquímica como oportunidad para el desarrollo soberano y sostenible de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la electroquímica, la pila galvánica, las baterías, la electrólisis y la importancia del litio de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye una pila casera explicando su reacción redox e investiga la industrialización del litio de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química y electricidad: pilas y litio',
    'Estudio de la electroquímica con la construcción de una pila casera y la investigación del litio de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química en la industria de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='La química en la industria y los recursos de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Seguimos la transformación de una materia prima en un producto: de la caña al azúcar, del gas a la urea (fertilizante), del litio a la batería. Los estudiantes conversan sobre la diferencia entre exportar materia prima e industrializarla. Recuperan los recursos de Bolivia ya vistos y descubren el papel de la química industrial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA aplicada a la INDUSTRIA: los procesos químicos en la producción de alimentos, materiales, medicamentos, FERTILIZANTES y combustibles, y la transformación de las MATERIAS PRIMAS. Analizamos los RECURSOS de Bolivia y su INDUSTRIALIZACIÓN (gas, litio, minerales, biodiversidad), el VALOR AGREGADO y la SOBERANÍA PRODUCTIVA, con responsabilidad social y ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un proceso de la industria química en Bolivia (la planta de urea, la de litio, una industria de alimentos) y elaboran un diagrama de la transformación de la materia prima en producto, con su valor agregado. Analizan los beneficios y los retos ambientales de industrializar un recurso y presentan sus propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química en la industria de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviene dar valor agregado a nuestras materias primas? ¿Cómo equilibrar producción y cuidado ambiental? ¿Qué papel puede tener la química en el desarrollo de Bolivia? Valoramos la química como motor del desarrollo productivo y soberano con responsabilidad ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química como motor del desarrollo productivo y soberano de Bolivia con responsabilidad social y ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química industrial, la transformación de materias primas, el valor agregado y la industrialización de los recursos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un proceso de la industria química de Bolivia y elabora un diagrama de transformación con su valor agregado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química en la industria de Bolivia',
    'Estudio de la química industrial y la industrialización de los recursos de Bolivia con un diagrama de transformación y valor agregado.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Química, ambiente y salud"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=3 AND titulo='La química, el ambiente y la salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Revisamos las etiquetas de productos cotidianos (alimentos con aditivos, medicamentos, productos de limpieza) y casos de contaminación química de la región (minería, agroquímicos, residuos). Los estudiantes conversan sobre los beneficios y los riesgos de la química. Cierran el año relacionando la química con el ambiente y la salud de manera crítica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la relación entre la QUÍMICA, el AMBIENTE y la SALUD: la CONTAMINACIÓN química del agua, el aire y el suelo y sus efectos, los RESIDUOS PELIGROSOS y su manejo, y la QUÍMICA VERDE y los procesos sostenibles. Estudiamos la química en los ALIMENTOS (aditivos, conservantes) y en los MEDICAMENTOS (uso responsable, riesgos de la AUTOMEDICACIÓN), con conciencia crítica al servicio de la salud y el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes investigan un problema de química y salud o ambiente de su comunidad (contaminación minera, agroquímicos, mal manejo de medicamentos o residuos) y elaboran una campaña informativa o una propuesta de solución con criterios de química verde y uso responsable, que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química, el ambiente y la salud? ¿Cómo lo aprendí? ¿Por qué la química puede ayudar o dañar según cómo se use? ¿Por qué es peligrosa la automedicación? ¿Cómo uso los productos químicos con responsabilidad? Valoramos la química al servicio de la salud y el ambiente con conciencia crítica y responsabilidad al cerrar el tercer grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el uso responsable de los productos químicos y medicamentos y el compromiso con la química verde y el cuidado de la salud y el ambiente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la contaminación química, la química verde y el uso responsable de los aditivos y medicamentos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un problema de química y salud o ambiente de su comunidad y elabora una campaña o propuesta de solución responsable.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química, ambiente y salud',
    'Estudio de la química ambiental y de la salud con una campaña sobre un problema de química y salud o ambiente de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '3°' AND c.trimestre = 3;


-- ─────────── iteracion-3az-secundaria-cienciassociales-3grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3az — Secundaria · Ciencias Sociales · 3° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (historia mundial y de Bolivia) → enfoque
--   conceptual: las ciencias sociales y el estudio de la sociedad, la
--   estructura social, la cultura y la identidad, y la sociedad boliviana.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',1,1,
 'Desarrollamos la conciencia social y crítica mediante el estudio de las ciencias sociales, la estructura de la sociedad, la cultura y la identidad y la sociedad boliviana, a través de la investigación, para comprender la realidad social y fortalecer la identidad intercultural y descolonizadora.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en sociedad, cultura e identidad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','3°',1,1,
 'Analizamos la sociedad y sus estructuras, la cultura y la interculturalidad y las características de la sociedad boliviana, valorando la diversidad y los saberes de los pueblos, para construir una identidad crítica, intercultural y descolonizadora.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis social e identidad descolonizadora. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',1,
 'Las ciencias sociales y el estudio de la sociedad',
 'Las ciencias sociales y su objeto de estudio: la sociedad humana. Las disciplinas: la sociología, la antropología, la ciencia política, la economía, la historia y la geografía. Los métodos de investigación social (observación, encuesta, entrevista). El pensamiento crítico frente a la realidad social. Los hechos y fenómenos sociales. La importancia de comprender la sociedad para transformarla. La objetividad y los valores en las ciencias sociales.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',1,
 'La estructura y la organización social',
 'La sociedad como sistema. Los grupos sociales (primarios y secundarios) y las instituciones sociales (familia, escuela, comunidad, Estado). La estratificación social: clases sociales, estatus y movilidad social. La desigualdad social y sus causas. Los roles y las normas sociales. El cambio social y los movimientos sociales. La cohesión y los conflictos sociales. La construcción de una sociedad más justa.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',1,
 'Cultura, identidad e interculturalidad',
 'El concepto de cultura: material e inmaterial. La diversidad cultural del mundo y de Bolivia. La identidad cultural personal y colectiva. Los pueblos indígena originario campesinos y sus cosmovisiones, saberes y lenguas. El etnocentrismo y el relativismo cultural. La interculturalidad y la descolonización. La discriminación, el racismo y su prevención. El patrimonio cultural y su valoración.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','3°',1,
 'La sociedad boliviana hoy',
 'La composición y la dinámica de la sociedad boliviana actual. La población: diversidad étnica, lingüística y regional. La urbanización y los cambios en la vida social. La familia y la juventud en Bolivia. Las desigualdades sociales (económicas, de género, regionales) y los avances en derechos. Los movimientos sociales en Bolivia. La sociedad plurinacional y los desafíos de la convivencia y la equidad.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Comprender la sociedad: las ciencias sociales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='Las ciencias sociales y el estudio de la sociedad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de una pregunta social cercana: ¿por qué hay personas que migran del campo a la ciudad? Los estudiantes proponen explicaciones y notan que para responder bien hace falta investigar la realidad social. Recuperan lo que estudiaron en historia y geografía y descubren las ciencias sociales y sus métodos para comprender la sociedad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos las CIENCIAS SOCIALES y su objeto (la SOCIEDAD humana) y sus DISCIPLINAS: SOCIOLOGÍA, ANTROPOLOGÍA, ciencia política, economía, historia y geografía. Estudiamos los MÉTODOS de investigación social (observación, encuesta, entrevista), el PENSAMIENTO CRÍTICO ante la realidad y los hechos y fenómenos sociales, reflexionando sobre la objetividad y los valores en las ciencias sociales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes realizan una mini-investigación social sobre un tema de su comunidad (un problema, una costumbre): formulan una pregunta, eligen un método (una breve encuesta o entrevista), recogen datos y los analizan. Presentan sus hallazgos en un informe, valorando el aporte de las ciencias sociales para comprender la realidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ciencias sociales? ¿Cómo lo aprendí? ¿Por qué necesitamos investigar la sociedad y no solo opinar? ¿Qué disciplina me interesó más? ¿Cómo me ayuda el pensamiento crítico a entender mi entorno? Valoramos las ciencias sociales como herramienta para comprender la realidad y transformarla con justicia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las ciencias sociales como herramienta para comprender y transformar la realidad y asume una actitud crítica y rigurosa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el objeto, las disciplinas y los métodos de investigación de las ciencias sociales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Realiza una mini-investigación social aplicando un método (encuesta o entrevista) y analiza y presenta sus hallazgos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comprender la sociedad: las ciencias sociales',
    'Estudio de las ciencias sociales y sus métodos con una mini-investigación social sobre un tema de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cómo se organiza la sociedad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='La estructura y la organización social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Dibujamos el "mapa" de los grupos a los que pertenecemos (familia, curso, comunidad, equipo) y conversamos sobre cómo nos influyen y qué normas tiene cada uno. Los estudiantes notan que la sociedad está organizada en grupos e instituciones, pero también que hay desigualdades. Recuperan la sociedad estamental y de clases de la historia y descubren la estructura social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la sociedad como SISTEMA: los GRUPOS sociales (primarios y secundarios) y las INSTITUCIONES (familia, escuela, comunidad, Estado). Estudiamos la ESTRATIFICACIÓN social (CLASES, estatus, MOVILIDAD) y la DESIGUALDAD social y sus causas, los ROLES y las NORMAS, el CAMBIO social y los MOVIMIENTOS SOCIALES, y la cohesión y los conflictos en la construcción de una sociedad más justa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan una desigualdad social concreta de Bolivia (económica, de género, regional o de acceso a la educación) con datos, identificando sus causas y consecuencias. Investigan un movimiento social que haya luchado por mayor justicia y elaboran una propuesta o reflexión sobre cómo construir una sociedad más equitativa, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estructura social? ¿Cómo lo aprendí? ¿Por qué existen desigualdades sociales? ¿Cómo influyen los grupos e instituciones en mi vida? ¿Qué puedo hacer por una sociedad más justa? Valoramos el compromiso con la justicia social y la construcción de una sociedad equitativa y solidaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume el compromiso con la justicia social y la equidad y rechaza las desigualdades y la discriminación social.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los grupos e instituciones sociales, la estratificación, la movilidad y la desigualdad social y el cambio social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza una desigualdad social de Bolivia con datos e investiga un movimiento social, proponiendo ideas de equidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se organiza la sociedad',
    'Estudio de la estructura y la desigualdad social con el análisis de una desigualdad de Bolivia y un movimiento social.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cultura, identidad e interculturalidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='Cultura, identidad e interculturalidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Compartimos elementos de nuestra cultura (idioma, comida, música, fiestas, valores) y la diversidad que hay en el curso. Los estudiantes reconocen lo propio y lo distinto y conversan sobre experiencias de discriminación. Recuperan las culturas de Abya Yala y el Estado Plurinacional de 1° y profundizan en la cultura, la identidad y la interculturalidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el concepto de CULTURA (material e inmaterial), la DIVERSIDAD cultural del mundo y de Bolivia y la IDENTIDAD personal y colectiva. Estudiamos los PUEBLOS INDÍGENA ORIGINARIO CAMPESINOS y sus cosmovisiones, saberes y lenguas, el ETNOCENTRISMO y el relativismo cultural, la INTERCULTURALIDAD y la DESCOLONIZACIÓN, y la prevención de la DISCRIMINACIÓN y el RACISMO y la valoración del patrimonio cultural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un aspecto de la cultura de un pueblo de Bolivia (una cosmovisión, un saber, una práctica) y lo comparten con respeto en una feria o exposición intercultural. Analizan un caso de discriminación o racismo y elaboran una propuesta o campaña por el respeto a la diversidad y contra el racismo, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cultura y la interculturalidad? ¿Cómo lo aprendí? ¿Por qué ninguna cultura es superior a otra? ¿Cómo valoro mi identidad y respeto la de los demás? ¿Cómo combato el racismo y la discriminación? Valoramos la diversidad cultural y la interculturalidad como riqueza y fundamento de la convivencia en el Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la diversidad cultural y la interculturalidad como riqueza y rechaza el racismo y toda forma de discriminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los conceptos de cultura, identidad, interculturalidad y descolonización y la diversidad de los pueblos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un aspecto cultural de un pueblo de Bolivia y elabora una campaña por el respeto a la diversidad y contra el racismo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cultura, identidad e interculturalidad',
    'Estudio de la cultura y la interculturalidad con una feria intercultural y una campaña contra el racismo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La sociedad boliviana hoy"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=1 AND titulo='La sociedad boliviana hoy';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre cómo es hoy la sociedad boliviana: ciudades que crecen, jóvenes con celular, familias diversas, muchas lenguas y culturas, pero también desigualdades. Los estudiantes describen los cambios que ven en su comunidad. Integran lo aprendido sobre estructura, cultura e identidad para analizar la sociedad boliviana actual. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la COMPOSICIÓN y la DINÁMICA de la sociedad boliviana actual: la POBLACIÓN (diversidad étnica, lingüística y regional), la URBANIZACIÓN y los cambios sociales, la FAMILIA y la JUVENTUD. Analizamos las DESIGUALDADES (económicas, de GÉNERO, regionales) y los avances en derechos, los MOVIMIENTOS SOCIALES y los desafíos de la convivencia y la EQUIDAD en la sociedad plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un "retrato" de la sociedad boliviana actual con datos sobre población, diversidad y desigualdades, e identifican un desafío social (la juventud, la equidad de género, la migración). Proponen acciones para mejorar la convivencia y la equidad en su comunidad y las presentan con compromiso social. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la sociedad boliviana hoy? ¿Cómo lo aprendí? ¿Qué cambios y qué problemas vive nuestra sociedad? ¿Cómo aporto a una convivencia equitativa? ¿Qué papel tiene la juventud? Valoramos la sociedad plurinacional, diversa y en cambio, y el compromiso juvenil con su transformación justa y solidaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la sociedad plurinacional diversa y asume el compromiso juvenil con una convivencia justa, equitativa y solidaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la composición, la dinámica, las desigualdades y los desafíos de la sociedad boliviana actual.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un retrato con datos de la sociedad boliviana actual y propone acciones de convivencia y equidad para su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La sociedad boliviana hoy',
    'Estudio de la sociedad boliviana actual con un retrato con datos y propuestas de convivencia y equidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '3°' AND c.trimestre = 1;


-- ─────────── iteracion-3ba-secundaria-cienciassociales-3grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ba — Secundaria · Ciencias Sociales · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (sociedad y cultura) → el Estado y la política,
--   la democracia y la participación, la economía y el desarrollo, y los
--   derechos humanos y la ciudadanía.
-- Tras la serie 3az, la doble letra avanza a 3ba, 3bb… (estilo hoja de cálculo).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',2,1,
 'Desarrollamos la conciencia ciudadana mediante el estudio del Estado y la política, la democracia y la participación, la economía y el desarrollo y los derechos humanos, a través del análisis crítico, para fortalecer el ejercicio de la ciudadanía y el compromiso democrático.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante A: énfasis en Estado, democracia, economía y derechos. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','3°',2,1,
 'Analizamos la organización del Estado y la democracia, el funcionamiento de la economía y la vigencia de los derechos humanos, valorando la participación y la justicia social, para ejercer una ciudadanía activa, crítica y comprometida.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en ciudadanía activa y justicia social. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',2,
 'El Estado, el poder y la organización política',
 'El Estado: definición, elementos (territorio, población, gobierno, soberanía) y funciones. Las formas de Estado y de gobierno. El poder político y su legitimidad. El Estado Plurinacional de Bolivia (CPE 2009): los cuatro órganos del poder público y sus funciones, las autonomías y la división de poderes. La diferencia entre Estado, gobierno y nación. La importancia de las instituciones del Estado para la convivencia.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',2,
 'La democracia y la participación ciudadana',
 'La democracia: origen, principios y tipos (directa, representativa, comunitaria). La democracia intercultural en Bolivia. Los partidos políticos, las elecciones y el voto. El Órgano Electoral. El control social y la participación ciudadana. La cultura democrática, el diálogo y la resolución pacífica de conflictos. La transparencia y la lucha contra la corrupción. El rol de la juventud en la democracia.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',2,
 'La economía y el desarrollo',
 'La economía: necesidades, recursos, producción, distribución y consumo. Los factores y los agentes económicos. Los sistemas económicos. La economía plural de Bolivia (CPE): comunitaria, estatal, privada y social cooperativa. El mercado, la oferta y la demanda (nociones). El desarrollo y los indicadores (PIB, IDH). El desarrollo sostenible y el Vivir Bien. La economía familiar y el emprendimiento.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','3°',2,
 'Los derechos humanos y la ciudadanía',
 'Los derechos humanos: fundamento, características y generaciones (civiles y políticos, económicos-sociales-culturales, de los pueblos y el ambiente). La Declaración Universal de DDHH y los derechos en la CPE 2009. Los derechos de las mujeres, la niñez, los pueblos indígenas y los grupos vulnerables. Los mecanismos de protección (Defensoría del Pueblo). La ciudadanía: derechos, deberes y ciudadanía global. La cultura de paz y de derechos.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El Estado y el poder político"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='El Estado, el poder y la organización política';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de servicios y decisiones que afectan nuestra vida: las leyes, la escuela pública, la policía, los impuestos. Los estudiantes se preguntan quién organiza todo esto y cómo se toman las decisiones. Recuperan el Estado Plurinacional de 1° y profundizan en qué es el Estado, el poder político y la organización del poder público. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el ESTADO: definición, ELEMENTOS (territorio, población, gobierno, SOBERANÍA) y funciones, y las FORMAS de Estado y de gobierno. Estudiamos el PODER POLÍTICO y su legitimidad y el ESTADO PLURINACIONAL de Bolivia (CPE 2009): los CUATRO ÓRGANOS del poder público y sus funciones, las AUTONOMÍAS y la división de poderes, distinguiendo Estado, gobierno y nación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un esquema del Estado Plurinacional con sus cuatro órganos, sus funciones y su relación, y analizan un caso concreto (cómo se hace una ley, qué hace cada órgano ante un problema). Investigan las funciones de una institución del Estado cercana a su vida y presentan su análisis sobre el rol del Estado en la convivencia. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado y el poder político? ¿Cómo lo aprendí? ¿Por qué necesitamos un Estado y la división de poderes? ¿Cómo me afectan las decisiones del Estado? ¿Por qué importan instituciones sólidas? Valoramos las instituciones del Estado y la división de poderes como base de la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las instituciones del Estado y la división de poderes como base de la convivencia democrática y el bien común.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el Estado, sus elementos y funciones, las formas de gobierno y la organización del poder público en el Estado Plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un esquema de los órganos del Estado Plurinacional y analiza el rol de una institución estatal en la convivencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Estado y el poder político',
    'Estudio del Estado y la organización del poder público con un esquema de los órganos del Estado Plurinacional.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La democracia y la participación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='La democracia y la participación ciudadana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Recordamos cómo se toman decisiones en el curso o la comunidad (elegir delegados, una asamblea) y lo comparamos con las elecciones nacionales. Los estudiantes conversan sobre qué hace fuerte o débil a una democracia. Recuperan la democracia intercultural de 1° y la profundizan, valorando la participación ciudadana. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la DEMOCRACIA: origen, principios y TIPOS (DIRECTA, REPRESENTATIVA, COMUNITARIA) y la DEMOCRACIA INTERCULTURAL de Bolivia. Estudiamos los PARTIDOS políticos, las ELECCIONES y el VOTO, el ÓRGANO ELECTORAL, el CONTROL SOCIAL y la participación, la cultura democrática y la resolución pacífica de conflictos, la TRANSPARENCIA y la lucha contra la corrupción y el rol de la JUVENTUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes organizan un ejercicio democrático real en el aula o la escuela (una elección de representantes con sus reglas, o una asamblea para decidir sobre un tema común) aplicando los principios democráticos. Reflexionan sobre la importancia del voto y el control social, y elaboran propuestas para fortalecer la participación juvenil, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la democracia y la participación? ¿Cómo lo aprendí? ¿Por qué el voto y la participación son importantes? ¿Cómo se ejerce el control social? ¿Cómo puedo participar desde ahora? Valoramos la democracia y la participación ciudadana como ejercicio cotidiano de derechos y construcción del bien común. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia y la participación ciudadana y asume una actitud de diálogo, control social y compromiso democrático.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la democracia, sus tipos, la democracia intercultural, las elecciones y los mecanismos de participación y control social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Organiza un ejercicio democrático aplicando sus principios y propone acciones para fortalecer la participación juvenil.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La democracia y la participación',
    'Estudio de la democracia y la participación ciudadana con un ejercicio democrático real en el aula o la escuela.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cómo funciona la economía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='La economía y el desarrollo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Seguimos el recorrido de un producto desde que se produce hasta que lo consumimos, y conversamos sobre el presupuesto familiar (ingresos y gastos). Los estudiantes reconocen conceptos económicos en su vida diaria. Recuperan la economía plural y la geografía económica ya vistas y profundizan en cómo funciona la economía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ECONOMÍA: necesidades, recursos, PRODUCCIÓN, distribución y CONSUMO, los FACTORES y AGENTES económicos y los SISTEMAS económicos. Estudiamos la ECONOMÍA PLURAL de Bolivia (comunitaria, estatal, privada y social cooperativa), el MERCADO (oferta y demanda), el DESARROLLO y sus INDICADORES (PIB, IDH), el desarrollo sostenible y el Vivir Bien, y la economía familiar y el EMPRENDIMIENTO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un presupuesto familiar o escolar (ingresos, gastos, ahorro) y analizan los agentes y factores económicos de un emprendimiento de su comunidad. Comparan indicadores de desarrollo y proponen una idea de emprendimiento sostenible para su contexto, que presentan con criterios de economía responsable. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía y el desarrollo? ¿Cómo lo aprendí? ¿Cómo manejo un presupuesto con responsabilidad? ¿Qué significa el desarrollo más allá del dinero (IDH, Vivir Bien)? ¿Cómo sería una economía justa y sostenible? Valoramos una economía al servicio de las personas, solidaria, productiva y sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una economía al servicio de las personas, solidaria y sostenible y asume el manejo responsable de los recursos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los conceptos económicos básicos, la economía plural de Bolivia, el mercado y los indicadores de desarrollo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un presupuesto, analiza los agentes económicos de un emprendimiento y propone una idea de emprendimiento sostenible.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo funciona la economía',
    'Estudio de la economía, la economía plural y el desarrollo con un presupuesto y una idea de emprendimiento sostenible.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Derechos humanos y ciudadanía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=2 AND titulo='Los derechos humanos y la ciudadanía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de situaciones reales: un derecho respetado (educación, salud) y uno vulnerado (discriminación, violencia). Los estudiantes identifican derechos en su vida diaria y casos de su comunidad. Recuperan los DDHH de 1° y los profundizan en sus generaciones, su protección y la ciudadanía global. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los DERECHOS HUMANOS: fundamento, características y GENERACIONES (civiles y políticos; económicos, sociales y culturales; de los pueblos y el ambiente). Estudiamos la DECLARACIÓN UNIVERSAL y los derechos en la CPE 2009, los derechos de las MUJERES, la NIÑEZ, los PUEBLOS INDÍGENAS y los grupos vulnerables, los MECANISMOS de protección (Defensoría del Pueblo) y la CIUDADANÍA (derechos, deberes y ciudadanía global). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un derecho humano y un caso de su vulneración o defensa, identifican a qué generación pertenece y qué mecanismos lo protegen, y elaboran una campaña por los derechos humanos (un mural, una carta de derechos del aula, una dramatización) que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los derechos humanos y la ciudadanía? ¿Cómo lo aprendí? ¿Por qué los derechos humanos son de todas las personas? ¿Qué derechos veo vulnerados en mi entorno? ¿Cómo los defiendo y ejerzo mi ciudadanía? Valoramos los derechos humanos y la ciudadanía activa como base de una convivencia justa y una cultura de paz. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora y defiende los derechos humanos, ejerce una ciudadanía activa y promueve la cultura de paz y la no discriminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los derechos humanos, sus generaciones, su protección y la ciudadanía con sus derechos y deberes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un derecho humano y un caso de su vulneración o defensa y elabora una campaña por los derechos humanos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Derechos humanos y ciudadanía',
    'Estudio de los derechos humanos y la ciudadanía con la investigación de un caso y una campaña por los derechos humanos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '3°' AND c.trimestre = 2;


-- ─────────── iteracion-3bb-secundaria-cienciassociales-3grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bb — Secundaria · Ciencias Sociales · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la Bolivia contemporánea (1982–presente), el mundo
--   contemporáneo y la globalización, los problemas sociales globales y los
--   desafíos del futuro y el proyecto de vida ciudadano.
-- ¡Con esto 3° CORE queda COMPLETO (6/6) y 1°-2°-3° de Secundaria cerrados!
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',3,1,
 'Desarrollamos la conciencia histórica y ciudadana mediante el estudio de la Bolivia contemporánea, el mundo actual y la globalización, los problemas sociales globales y los desafíos del futuro, para fortalecer el pensamiento crítico, la identidad y el compromiso con la transformación de la realidad.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en Bolivia y el mundo contemporáneo y los desafíos. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','3°',3,1,
 'Analizamos la Bolivia contemporánea y el mundo globalizado, los problemas sociales globales y los desafíos del futuro, asumiendo un proyecto de vida y un compromiso ciudadano crítico, intercultural y solidario al concluir el tercer grado de secundaria.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en compromiso ciudadano y proyecto de vida. Verbo: Analizamos y asumimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',3,
 'La Bolivia contemporánea (1982 al presente)',
 'La recuperación de la democracia (1982) y la etapa neoliberal. Las luchas sociales de inicios del siglo XXI (Guerra del Agua 2000, Guerra del Gas 2003). La Asamblea Constituyente y la nueva CPE (2009): el Estado Plurinacional. El proceso de cambio y sus transformaciones (nacionalización, derechos, inclusión). Los logros, las tensiones y los desafíos actuales de Bolivia. La interpretación crítica del presente.',
 1, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','3°',3,
 'El mundo contemporáneo y la globalización',
 'El mundo después de la Guerra Fría. La globalización: económica, tecnológica y cultural; sus oportunidades y riesgos. La sociedad de la información y las nuevas tecnologías. Los bloques y organismos internacionales (ONU, y la integración latinoamericana). Los conflictos y las migraciones del mundo actual. La interdependencia global. El lugar de América Latina y Bolivia en el mundo contemporáneo.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',3,
 'Los problemas sociales globales',
 'Los grandes problemas del mundo actual: la pobreza y la desigualdad, el hambre y el acceso al agua. Las migraciones forzadas y los refugiados. La violencia, los conflictos y el terrorismo (nociones). La desigualdad de género y las violencias. La crisis ambiental y climática como problema social. La trata de personas y los derechos vulnerados. La búsqueda de soluciones globales y la solidaridad internacional.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',3,
 'Los desafíos del futuro y el proyecto de vida ciudadano',
 'Los desafíos del siglo XXI: la tecnología y la sociedad, la inteligencia artificial y el trabajo del futuro (nociones), la sostenibilidad y el cuidado del planeta. La ciudadanía global y digital responsable. El proyecto de vida personal con sentido social. El compromiso con la comunidad, la patria y la humanidad. Los valores sociocomunitarios y el Vivir Bien. El rol transformador de la juventud.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Bolivia contemporánea: democracia y cambio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='La Bolivia contemporánea (1982 al presente)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos con la memoria viva: ¿qué recuerdan nuestras familias de la Guerra del Agua, la Guerra del Gas o la nueva Constitución de 2009? Los estudiantes recogen testimonios y noticias recientes. Recuperan la Bolivia del siglo XX de 2° y la enlazan con la Bolivia contemporánea que ellos mismos están viviendo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BOLIVIA CONTEMPORÁNEA: la recuperación de la DEMOCRACIA (1982) y la etapa NEOLIBERAL, las luchas sociales del siglo XXI (GUERRA DEL AGUA 2000, GUERRA DEL GAS 2003), la ASAMBLEA CONSTITUYENTE y la CPE de 2009 (el Estado Plurinacional) y el PROCESO DE CAMBIO y sus transformaciones. Analizamos críticamente los logros, las tensiones y los desafíos actuales del país. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo de la Bolivia contemporánea (1982 al presente) con sus hitos, y sistematizan los testimonios recogidos en una historia oral del proceso reciente. Analizan un logro y un desafío actual del país con sentido crítico y equilibrado, y presentan sus conclusiones valorando la memoria reciente. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Bolivia contemporánea? ¿Cómo lo aprendí? ¿Por qué es importante conocer la historia reciente que estoy viviendo? ¿Qué logros y desafíos tiene hoy Bolivia? ¿Cómo me ayuda a comprender mi presente? Valoramos la democracia, la memoria reciente y el compromiso con el futuro de Bolivia con pensamiento crítico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia y la memoria reciente de Bolivia y asume un compromiso crítico y constructivo con el futuro del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Bolivia contemporánea: la democracia, las luchas sociales del siglo XXI, la CPE de 2009 y el proceso de cambio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo de la Bolivia contemporánea y analiza críticamente un logro y un desafío actual del país.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia contemporánea: democracia y cambio',
    'Estudio de la Bolivia contemporánea (1982–presente) con una línea de tiempo y una historia oral del proceso reciente.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mundo globalizado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='El mundo contemporáneo y la globalización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Revisamos cuánto del mundo está en nuestras manos: un celular con piezas de muchos países, música y modas globales, noticias de todo el planeta al instante. Los estudiantes reconocen la globalización en su vida. Recuperan el imperialismo y las guerras mundiales de 2° y descubren el mundo contemporáneo tras la Guerra Fría y la globalización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el mundo después de la GUERRA FRÍA y la GLOBALIZACIÓN (económica, tecnológica y cultural), sus OPORTUNIDADES y RIESGOS, y la SOCIEDAD DE LA INFORMACIÓN y las nuevas tecnologías. Estudiamos los BLOQUES y ORGANISMOS internacionales (ONU, integración latinoamericana), los CONFLICTOS y las MIGRACIONES actuales, la INTERDEPENDENCIA global y el lugar de América Latina y Bolivia en el mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un fenómeno de la globalización (un producto global, una red social, un organismo internacional) identificando sus oportunidades y riesgos para países como Bolivia. Elaboran un mapa o esquema de la interdependencia global y debaten cómo aprovechar la globalización sin perder la identidad, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el mundo globalizado? ¿Cómo lo aprendí? ¿Qué oportunidades y riesgos trae la globalización? ¿Cómo me conecta con el mundo y cómo cuido mi identidad? ¿Qué papel juega Bolivia? Valoramos una mirada crítica y abierta al mundo, que aprovecha lo global sin renunciar a la identidad y la soberanía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una mirada crítica y abierta al mundo que aprovecha lo global sin renunciar a la identidad y la soberanía.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la globalización, la sociedad de la información, los organismos internacionales y la interdependencia global.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un fenómeno de la globalización con sus oportunidades y riesgos y representa la interdependencia global.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo globalizado',
    'Estudio del mundo contemporáneo y la globalización con el análisis de un fenómeno global y la interdependencia mundial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los grandes problemas del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='Los problemas sociales globales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Vemos imágenes y datos de problemas que afectan a la humanidad: pobreza, hambre, refugiados, violencia de género, crisis climática. Los estudiantes expresan cómo les afectan estos problemas y cuáles ven en su comunidad. Integran lo aprendido sobre sociedad, derechos y globalización para analizar los problemas sociales globales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los GRANDES PROBLEMAS del mundo actual: la POBREZA y la DESIGUALDAD, el HAMBRE y el acceso al AGUA, las MIGRACIONES forzadas y los REFUGIADOS, la VIOLENCIA y los conflictos, la desigualdad de GÉNERO y las violencias, la CRISIS AMBIENTAL y climática como problema social, y la TRATA de personas. Reflexionamos sobre la búsqueda de soluciones globales y la SOLIDARIDAD internacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un problema social global y su expresión en Bolivia o su comunidad (causas, consecuencias, datos) y lo relacionan con los Objetivos de Desarrollo Sostenible. Elaboran una propuesta de acción o una campaña de sensibilización y solidaridad sobre ese problema, que presentan a la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los problemas sociales globales? ¿Cómo lo aprendí? ¿Por qué problemas lejanos también nos afectan? ¿Qué puedo hacer yo frente a ellos? ¿Cómo se construye la solidaridad global? Valoramos la empatía, la solidaridad y el compromiso con la justicia social a escala local y global. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Demuestra empatía y solidaridad y asume un compromiso con la justicia social frente a los problemas locales y globales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los grandes problemas sociales globales (pobreza, migraciones, género, crisis ambiental) y la búsqueda de soluciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un problema social global y su expresión local y elabora una propuesta o campaña de sensibilización y solidaridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los grandes problemas del mundo',
    'Estudio de los problemas sociales globales con la investigación de un problema y una campaña de sensibilización y solidaridad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mi proyecto de vida y el futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='Los desafíos del futuro y el proyecto de vida ciudadano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Imaginamos cómo será el mundo en 20 años: la tecnología, el trabajo, el ambiente. Los estudiantes conversan sobre sus sueños y sobre qué tipo de sociedad quieren construir. Integran todo lo aprendido en el año para pensar su lugar en el futuro y los desafíos del siglo XXI, cerrando el tercer grado con una mirada al porvenir. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los DESAFÍOS del siglo XXI: la TECNOLOGÍA y la sociedad, la INTELIGENCIA ARTIFICIAL y el TRABAJO del futuro, la SOSTENIBILIDAD y el cuidado del planeta. Estudiamos la CIUDADANÍA GLOBAL y DIGITAL responsable, el PROYECTO DE VIDA personal con sentido social, el COMPROMISO con la comunidad, la patria y la humanidad, los VALORES SOCIOCOMUNITARIOS y el Vivir Bien y el rol transformador de la JUVENTUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Cada estudiante elabora su PROYECTO DE VIDA con sentido social: sus metas personales, de estudio y de aporte a la comunidad, vinculándolas con los valores sociocomunitarios y los desafíos del futuro. En grupos, construyen una "carta al futuro" o un manifiesto juvenil con sus compromisos como ciudadanos, que comparten en un acto de cierre. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí en ciencias sociales este año y cómo me ayuda a proyectarme? ¿Cómo lo aprendí? ¿Qué tipo de ciudadano quiero ser? ¿Cómo aporto a mi comunidad y al mundo? ¿Qué compromisos asumo? Valoramos el proyecto de vida con sentido social y el compromiso ciudadano, intercultural y solidario al concluir el tercer grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume un proyecto de vida con sentido social y un compromiso ciudadano, intercultural y solidario con la comunidad y la humanidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los desafíos del siglo XXI, la ciudadanía global y digital y el sentido del proyecto de vida con compromiso social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora su proyecto de vida con sentido social y construye un manifiesto juvenil con compromisos ciudadanos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi proyecto de vida y el futuro',
    'Estudio de los desafíos del futuro con la elaboración del proyecto de vida con sentido social y un manifiesto juvenil ciudadano.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '3°' AND c.trimestre = 3;

