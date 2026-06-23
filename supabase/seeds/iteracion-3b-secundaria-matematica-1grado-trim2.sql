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
