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
