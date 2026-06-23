-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3t — Secundaria · Matemática · 2° Grado · Trimestre 2
-- MONO-ÁREA (Secundaria: un PDC por materia/especialidad).
-- Patrón seeds/ (bloques DO $$ por secuencia, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1: el lenguaje algebraico — expresiones y
--   monomios, polinomios y sus operaciones, productos notables y
--   factorización.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','2°',2,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de las expresiones algebraicas, los polinomios y sus operaciones, los productos notables y la factorización, aplicándolos a la generalización y la resolución de problemas de la vida productiva y comunitaria, para fortalecer la abstracción, el razonamiento y la modelización matemática.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en el lenguaje algebraico y la abstracción. Verbo: Desarrollamos.'),
('Secundaria','Matemática','2°',2,1,
 'Aplicamos las operaciones con monomios y polinomios, los productos notables y los casos de factorización en la simplificación de expresiones y la resolución de situaciones del contexto, desarrollando el cálculo algebraico, la generalización y la argumentación matemática con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en la aplicación y el cálculo algebraico. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','2°',2,
 'Expresiones algebraicas y monomios',
 'Repaso del lenguaje algebraico: variables, constantes y términos. El monomio: coeficiente, parte literal y grado. Monomios semejantes. Valor numérico de una expresión algebraica. Operaciones con monomios: adición y sustracción de semejantes, multiplicación y división de monomios, potencia de un monomio. Traducción de enunciados del contexto al lenguaje algebraico.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',2,
 'Polinomios y sus operaciones',
 'El polinomio: términos, grado, ordenamiento y polinomio completo e incompleto. Valor numérico. Adición y sustracción de polinomios (reducción de términos semejantes). Multiplicación de polinomios (monomio por polinomio y polinomio por polinomio). División de un polinomio entre un monomio e introducción a la división entre polinomios. Aplicaciones a perímetros, áreas y modelos del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',2,
 'Productos notables',
 'Los productos notables como atajos del cálculo algebraico: cuadrado de un binomio (suma y diferencia), suma por diferencia (diferencia de cuadrados), cubo de un binomio y producto de dos binomios con un término común. Interpretación geométrica (áreas) de los productos notables. Aplicación al cálculo mental y a la simplificación de expresiones del contexto.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',2,
 'Factorización',
 'La factorización como proceso inverso a los productos notables: expresar un polinomio como producto de factores. Casos: factor común (monomio y por agrupación), diferencia de cuadrados, trinomio cuadrado perfecto y trinomio de la forma x²+bx+c. Combinación de casos. Aplicación a la simplificación de expresiones y a la resolución de problemas. Verificación del resultado.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las letras hablan: el monomio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Expresiones algebraicas y monomios';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Partimos de generalizar patrones: "el precio de n panes a 0,50 Bs", "el perímetro de un cuadrado de lado L", "lo que ahorro cada semana durante x semanas". Los estudiantes describen estas situaciones con palabras y luego con letras y notan que una sola expresión representa muchos casos. Recogemos lo que recuerdan del lenguaje algebraico de 1° y descubrimos el monomio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las EXPRESIONES ALGEBRAICAS (variables, constantes, términos) y el MONOMIO: coeficiente, parte literal y grado. Estudiamos los MONOMIOS SEMEJANTES y el VALOR NUMÉRICO de una expresión. Establecemos las OPERACIONES con monomios: adición y sustracción de semejantes, multiplicación y división de monomios y potencia de un monomio, apoyándonos en las propiedades de las potencias ya estudiadas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes traducen enunciados del contexto al lenguaje algebraico, calculan el valor numérico de expresiones y resuelven una batería de operaciones con monomios. En grupos, crean una "tabla de fórmulas" con monomios que modelen situaciones reales (costos, perímetros, ahorros), las evalúan para distintos valores y las presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las expresiones algebraicas y los monomios? ¿Cómo lo aprendí? ¿Por qué el álgebra nos permite generalizar y decir muchas cosas con una sola expresión? ¿Qué me costó al traducir del lenguaje común al algebraico? ¿Dónde uso fórmulas en la vida real? Valoramos el álgebra como lenguaje del pensamiento abstracto. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden y perseverancia en el trabajo algebraico y valora el álgebra como lenguaje para generalizar y modelar la realidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las expresiones algebraicas, el monomio (coeficiente, parte literal, grado), los términos semejantes y el valor numérico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Traduce enunciados al lenguaje algebraico, calcula valores numéricos y opera con monomios aplicando las propiedades de las potencias.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las letras hablan: el monomio',
    'Estudio de las expresiones algebraicas y los monomios con la traducción de enunciados y las operaciones con monomios en modelos del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Construyendo con polinomios"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Polinomios y sus operaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos el área de un terreno formado por varias parcelas rectangulares de lados expresados con letras, y el costo total de una producción con varios rubros. Los estudiantes escriben expresiones con varios términos y notan que para operarlas necesitan reglas claras. Surge el polinomio como suma de monomios y la necesidad de sumarlos, restarlos y multiplicarlos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos el POLINOMIO: términos, grado, ordenamiento y polinomio completo e incompleto, y su VALOR NUMÉRICO. Sistematizamos la ADICIÓN y SUSTRACCIÓN (reduciendo términos semejantes), la MULTIPLICACIÓN (monomio por polinomio y polinomio por polinomio aplicando la propiedad distributiva) y la DIVISIÓN de un polinomio entre un monomio, con una introducción a la división entre polinomios. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven operaciones con polinomios (sumas, restas, multiplicaciones y divisiones entre monomio) y obtienen expresiones para el perímetro y el área de figuras con lados algebraicos. Cada grupo modela con un polinomio una situación del contexto (ingresos menos gastos de un emprendimiento) y la evalúa para distintos valores, presentando su procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los polinomios y sus operaciones? ¿Cómo lo aprendí? ¿Por qué debo reducir términos semejantes y ordenar el polinomio? ¿Qué error cometí con los signos en la sustracción y cómo lo evito? ¿Dónde modelo con polinomios situaciones reales? Valoramos el orden y el cuidado en el cálculo algebraico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden, atención y autocorrección en el cálculo con polinomios y valora su utilidad para modelar situaciones del contexto.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el polinomio (grado, ordenamiento, términos) y las reglas de la adición, sustracción, multiplicación y división de polinomios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Suma, resta, multiplica y divide polinomios reduciendo términos semejantes y modela perímetros, áreas y situaciones del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Construyendo con polinomios',
    'Estudio de los polinomios y sus operaciones aplicados a perímetros, áreas y modelos del contexto productivo.',
    'productiva', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Atajos del álgebra: productos notables"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Productos notables';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Pedimos a los estudiantes multiplicar (a+b)·(a+b) y otros binomios que se repiten una y otra vez. Al resolver varios casos notan que siempre aparece el mismo patrón de resultados. Representamos (a+b)² como el área de un cuadrado dividido en partes y descubrimos que hay "atajos" que evitan multiplicar término a término: los productos notables. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los PRODUCTOS NOTABLES: el CUADRADO DE UN BINOMIO (suma y diferencia), la SUMA POR DIFERENCIA (diferencia de cuadrados), el CUBO DE UN BINOMIO y el producto de dos binomios con un término común. Damos su INTERPRETACIÓN GEOMÉTRICA con áreas y volúmenes, de modo que cada fórmula se comprenda y no solo se memorice, y mostramos su uso en el cálculo mental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes desarrollan productos notables y los usan para calcular mentalmente (por ejemplo 99² o 102·98) y para simplificar expresiones. En grupos, elaboran un "panel de productos notables" con la fórmula, su demostración geométrica con áreas y un ejemplo de cálculo mental de cada uno, y lo exponen al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los productos notables? ¿Cómo lo aprendí? ¿Por qué conviene reconocer estos patrones en vez de multiplicar todo? ¿Cómo me ayuda la interpretación geométrica a recordarlos? ¿Dónde uso el cálculo mental con productos notables? Valoramos la búsqueda de patrones y la elegancia del razonamiento matemático. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra curiosidad por los patrones algebraicos y valora los productos notables como herramienta para razonar con elegancia y rapidez.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los productos notables (cuadrado y cubo de un binomio, suma por diferencia) y su interpretación geométrica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Desarrolla productos notables, los aplica al cálculo mental y a la simplificación de expresiones y justifica el resultado geométricamente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Atajos del álgebra: productos notables',
    'Estudio de los productos notables y su interpretación geométrica aplicados al cálculo mental y la simplificación de expresiones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Desarmar para entender: factorización"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=2 AND titulo='Factorización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Retomamos los productos notables y planteamos el camino inverso: si (a+b)² = a²+2ab+b², ¿cómo vuelvo de a²+2ab+b² al producto (a+b)²? Los estudiantes intentan "desarmar" expresiones en factores, como se descompone un número en factores primos. Descubren que factorizar es expresar un polinomio como un producto y que ayuda a simplificar y resolver. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la FACTORIZACIÓN como proceso inverso a los productos notables. Estudiamos los casos: FACTOR COMÚN (monomio y por agrupación), DIFERENCIA DE CUADRADOS, TRINOMIO CUADRADO PERFECTO y TRINOMIO de la forma x²+bx+c, y cómo COMBINAR casos. Insistimos en reconocer la "forma" del polinomio para elegir el caso y en VERIFICAR el resultado multiplicando los factores. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes factorizan una colección de polinomios identificando el caso adecuado y verificando cada resultado, y los usan para simplificar fracciones algebraicas sencillas. En grupos, elaboran un "árbol de decisión de la factorización" (¿hay factor común? ¿es una diferencia de cuadrados? ¿es un trinomio?) con un ejemplo de cada caso y lo presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la factorización? ¿Cómo lo aprendí? ¿Cómo decido qué caso de factorización usar? ¿Por qué la factorización es el camino inverso de los productos notables? ¿Para qué me sirve factorizar al simplificar y resolver? Valoramos el análisis y la estrategia en la resolución de problemas algebraicos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra análisis, estrategia y perseverancia al factorizar y valora la verificación como hábito del trabajo matemático riguroso.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la factorización como proceso inverso a los productos notables y los casos de factor común, diferencia de cuadrados y trinomios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Reconoce el caso adecuado, factoriza polinomios, verifica el resultado y simplifica expresiones algebraicas sencillas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Desarmar para entender: factorización',
    'Estudio de los casos de factorización (factor común, diferencia de cuadrados y trinomios) aplicados a la simplificación de expresiones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '2°' AND c.trimestre = 2;
