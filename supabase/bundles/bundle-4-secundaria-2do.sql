-- ════════════════════════════════════════════════════════════════════
-- BUNDLE: Secundaria 2° (6 áreas)
-- Generado automáticamente. EJECUTAR UNA SOLA VEZ en el SQL Editor de Supabase.
-- PRERREQUISITO: las tablas del catálogo ya existen (schema-v2.sql aplicado).
-- Si lo corres dos veces se duplican los datos (no hay ON CONFLICT).
-- ════════════════════════════════════════════════════════════════════


-- ─────────── iteracion-3s-secundaria-matematica-2grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3s — Secundaria · Matemática · 2° Grado · Trimestre 1
-- MONO-ÁREA (Secundaria: un PDC por materia/especialidad).
-- Patrón seeds/ (bloques DO $$ por secuencia, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec: los números reales (R), la potenciación con
--   exponentes enteros y notación científica, la radicación y radicales,
--   y la proporcionalidad, el porcentaje y el interés.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','2°',1,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los números reales, la potenciación con exponentes enteros, la radicación y la proporcionalidad, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer el razonamiento, el cálculo y la modelización matemática.',
 1, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante A: énfasis en los reales, las potencias y la proporcionalidad. Verbo: Desarrollamos.'),
('Secundaria','Matemática','2°',1,1,
 'Aplicamos las operaciones con números reales, las propiedades de las potencias y los radicales y la proporcionalidad, el porcentaje y el interés en la resolución de situaciones del contexto, desarrollando el cálculo, la abstracción y la argumentación matemática con autonomía.',
 2, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante B: énfasis en la aplicación y la argumentación matemática. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','2°',1,
 'Los números reales (R)',
 'El conjunto de los números reales como unión de los racionales (Q) y los irracionales (I). Reconocimiento de números irracionales (√2, π, …). La recta real y su densidad. Valor absoluto. Aproximaciones por defecto y por exceso, redondeo y truncamiento. Intervalos y su representación. Orden y comparación de números reales. Resolución de problemas de medición y estimación del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',1,
 'Potenciación con exponentes enteros y notación científica',
 'Potenciación con exponente natural, cero y negativo. Propiedades de las potencias (producto y cociente de igual base, potencia de potencia, potencia de un producto y de un cociente). Potencias de base 10. La notación científica para números muy grandes y muy pequeños. Operaciones en notación científica. Aplicaciones: distancias astronómicas, tamaños microscópicos y magnitudes científicas y tecnológicas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',1,
 'Radicación y operaciones con radicales',
 'La radicación como operación inversa de la potenciación. La raíz enésima: índice, radicando y raíz. Relación entre las potencias de exponente fraccionario y los radicales. Propiedades de los radicales. Simplificación de radicales y extracción de factores. Adición, sustracción y multiplicación de radicales semejantes. Racionalización sencilla de denominadores. Aplicaciones geométricas (diagonales, lados).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',1,
 'Proporcionalidad, porcentaje e interés',
 'Razones y proporciones. Magnitudes directa e inversamente proporcionales. Regla de tres simple y compuesta. El porcentaje y sus aplicaciones: aumentos, descuentos y variaciones porcentuales. Interés simple e introducción al interés compuesto. Repartos proporcionales. Resolución de problemas de la economía familiar, el comercio, la producción y las finanzas del contexto boliviano.',
 6, 6, 'Educación productiva', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El número y la recta real"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=1 AND titulo='Los números reales (R)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Partimos de mediciones reales que no dan números "exactos": la diagonal de una baldosa cuadrada de 1 m de lado, la relación entre la circunferencia y el diámetro de una rueda, la raíz cuadrada de 2 en la calculadora. Los estudiantes observan que estos números tienen infinitas cifras decimales no periódicas y conversan: ¿son racionales? Surge la necesidad de los números irracionales y del conjunto de los reales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el conjunto de los REALES (R) como unión de los RACIONALES (Q) y los IRRACIONALES (I), con un esquema de inclusión. Estudiamos cómo reconocer un irracional, la RECTA REAL y su densidad, el VALOR ABSOLUTO y los INTERVALOS y su representación. Aprendemos a aproximar por defecto y por exceso, a redondear y a truncar, y a ordenar y comparar números reales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'En grupos, los estudiantes ubican en una recta real una colección de números racionales e irracionales y los ordenan. Calculan aproximaciones de raíces y de π con distinto número de decimales y estiman medidas del contexto (longitudes, áreas) justificando el error. Cada grupo elabora un esquema del conjunto de los reales con ejemplos tomados de la realidad y lo presenta al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números reales y los irracionales? ¿Cómo lo aprendí? ¿Por qué no alcanzan los racionales para medir todo? ¿Para qué me sirve aproximar y estimar en la vida real? ¿Qué estrategia me ayudó a ubicar y comparar reales en la recta? Valoramos la precisión y la honestidad al estimar y aproximar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión, honestidad y rigor al estimar y aproximar y valora la utilidad de los números reales para medir la realidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el conjunto de los números reales, la diferencia entre racionales e irracionales, la recta real, el valor absoluto y los intervalos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Ubica y ordena números reales en la recta, aproxima y redondea con criterio y resuelve problemas de estimación y medición del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El número y la recta real',
    'Estudio de los números reales, los irracionales y la recta real con la ubicación, el orden y la aproximación de números en problemas de medición.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El lenguaje de lo muy grande y lo muy pequeño"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=1 AND titulo='Potenciación con exponentes enteros y notación científica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos números enormes y diminutos de la ciencia: la distancia de la Tierra al Sol (unos 150 000 000 km), el tamaño de un virus (cerca de 0,00000002 m), la cantidad de glóbulos rojos en la sangre. Los estudiantes intentan escribirlos y operarlos y notan lo incómodo de tantos ceros, descubriendo la necesidad de una notación más corta: las potencias de 10 y la notación científica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la POTENCIACIÓN con exponente natural, CERO y NEGATIVO, y sus PROPIEDADES (producto y cociente de igual base, potencia de potencia, potencia de un producto y de un cociente). Estudiamos las POTENCIAS DE BASE 10 y definimos la NOTACIÓN CIENTÍFICA, su escritura y las operaciones (multiplicación, división, suma y resta con igual orden de magnitud) con números muy grandes y muy pequeños. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven ejercicios aplicando las propiedades de las potencias con exponentes enteros y convierten números del contexto científico a notación científica y viceversa. Resuelven operaciones en notación científica y crean una "ficha de magnitudes" con datos reales (astronomía, biología, tecnología) expresados en notación científica, que presentan e interpretan ante el curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las potencias de exponente entero y la notación científica? ¿Cómo lo aprendí? ¿Por qué la notación científica facilita el trabajo con magnitudes extremas? ¿Qué propiedad me costó más y cómo la entendí? ¿Dónde aparece la notación científica en la ciencia y la tecnología? Valoramos la matemática como lenguaje de la ciencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y perseverancia al aplicar las propiedades de las potencias y valora la notación científica como lenguaje de la ciencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la potenciación con exponentes enteros y sus propiedades y el fundamento y el uso de la notación científica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Aplica las propiedades de las potencias, escribe números en notación científica y opera con magnitudes muy grandes y muy pequeñas del contexto científico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El lenguaje de lo muy grande y lo muy pequeño',
    'Estudio de la potenciación con exponentes enteros y la notación científica aplicadas a magnitudes de la ciencia y la tecnología.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Raíces y radicales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=1 AND titulo='Radicación y operaciones con radicales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos situaciones geométricas: "¿Cuánto mide la diagonal de una cancha rectangular?", "¿Cuál es el lado de un terreno cuadrado de 50 m² de superficie?". Los estudiantes, con el teorema de Pitágoras y la idea de raíz, obtienen resultados como √50 y descubren que conviene operar con esos radicales antes de aproximarlos. Surge la necesidad de manejar las raíces y los radicales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Definimos la RADICACIÓN como operación inversa de la potenciación y la RAÍZ ENÉSIMA (índice, radicando, raíz). Relacionamos las POTENCIAS DE EXPONENTE FRACCIONARIO con los radicales. Estudiamos las PROPIEDADES de los radicales, la SIMPLIFICACIÓN y la extracción de factores, la adición, sustracción y multiplicación de RADICALES SEMEJANTES y la RACIONALIZACIÓN sencilla de denominadores. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven una colección de ejercicios: simplifican radicales, extraen factores, suman y multiplican radicales semejantes y racionalizan denominadores. Aplican los radicales a problemas geométricos (diagonales, lados de cuadrados, alturas) del contexto. Cada grupo elabora un "formulario de radicales" con las propiedades y un ejemplo de cada operación y lo expone al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la radicación y las operaciones con radicales? ¿Cómo lo aprendí? ¿Por qué a veces conviene dejar el resultado como radical en vez de aproximarlo? ¿Qué propiedad me resultó más difícil y cómo la comprendí? ¿Dónde uso las raíces al medir y construir? Valoramos el rigor y la elegancia del cálculo con radicales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra orden, rigor y perseverancia en el cálculo con radicales y valora su utilidad para resolver problemas geométricos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la radicación como operación inversa, su relación con las potencias de exponente fraccionario y las propiedades de los radicales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Simplifica y opera con radicales semejantes, racionaliza denominadores y resuelve problemas geométricos del contexto con radicales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Raíces y radicales',
    'Estudio de la radicación y las operaciones con radicales (simplificación, suma, producto y racionalización) aplicadas a problemas geométricos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Proporciones que mueven la economía"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=1 AND titulo='Proporcionalidad, porcentaje e interés';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Partimos de situaciones de la economía cotidiana: una oferta del "20 % de descuento", un préstamo que cobra interés, una receta que hay que aumentar para más comensales, el reparto de una ganancia entre socios según su aporte. Los estudiantes estiman y conversan sobre cómo resolverlas y descubren que detrás de todas hay razones, proporciones y porcentajes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las RAZONES y PROPORCIONES y las magnitudes DIRECTA e INVERSAMENTE proporcionales. Estudiamos la REGLA DE TRES simple y compuesta, el PORCENTAJE y sus aplicaciones (aumentos, descuentos y variaciones porcentuales), el INTERÉS SIMPLE y una introducción al interés compuesto, y los REPARTOS PROPORCIONALES. Distinguimos cuándo una relación es directa o inversa para elegir el procedimiento correcto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven problemas reales de la economía familiar y el comercio: descuentos y recargos, interés de un ahorro o un préstamo, regla de tres compuesta en la producción y repartos proporcionales. Cada grupo investiga un caso del contexto (un emprendimiento, una compra a plazos) y elabora y presenta su solución con los cálculos justificados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la proporcionalidad, el porcentaje y el interés? ¿Cómo lo aprendí? ¿Cómo decido si una situación es de proporcionalidad directa o inversa? ¿Para qué me sirve entender el interés y los descuentos en mis decisiones económicas? ¿Cómo me ayuda esto a no ser engañado en una compra o un préstamo? Valoramos la matemática para una economía consciente y justa. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra responsabilidad y sentido crítico en las decisiones económicas y valora la proporcionalidad como herramienta para una economía justa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las razones y proporciones, la proporcionalidad directa e inversa, el porcentaje y el interés simple.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve problemas de regla de tres, porcentaje, interés y repartos proporcionales del contexto económico justificando el procedimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Proporciones que mueven la economía',
    'Estudio de la proporcionalidad, el porcentaje y el interés aplicados a problemas de la economía familiar, el comercio y la producción.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '2°' AND c.trimestre = 1;


-- ─────────── iteracion-3t-secundaria-matematica-2grado-trim2.sql ───────────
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


-- ─────────── iteracion-3u-secundaria-matematica-2grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3u — Secundaria · Matemática · 2° Grado · Trimestre 3
-- MONO-ÁREA (Secundaria: un PDC por materia/especialidad).
-- Patrón seeds/ (bloques DO $$ por secuencia, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: ecuaciones de primer grado y sistemas 2×2,
--   congruencia de triángulos y teorema de Pitágoras, cuerpos
--   geométricos (área y volumen) y estadística y probabilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','2°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante la resolución de ecuaciones de primer grado y sistemas de dos ecuaciones, el estudio de la congruencia y el teorema de Pitágoras, los cuerpos geométricos y la estadística, aplicándolos a la resolución de problemas de la vida productiva y comunitaria, para fortalecer la modelización, el razonamiento geométrico y el análisis de datos.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en álgebra, geometría del espacio y estadística. Verbo: Desarrollamos.'),
('Secundaria','Matemática','2°',3,1,
 'Aplicamos la resolución de sistemas de ecuaciones, el teorema de Pitágoras, el cálculo de áreas y volúmenes de cuerpos geométricos y el análisis estadístico y probabilístico en situaciones del contexto, desarrollando la modelización, el cálculo geométrico y la interpretación crítica de la información con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en la aplicación geométrica y el análisis de datos. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','2°',3,
 'Ecuaciones de primer grado y sistemas de dos ecuaciones',
 'Repaso de la ecuación de primer grado con una incógnita (con paréntesis y denominadores). Las inecuaciones de primer grado (introducción). Los sistemas de dos ecuaciones lineales con dos incógnitas: solución como par ordenado. Métodos de resolución: sustitución, igualación y reducción. Interpretación gráfica del sistema. Planteo y resolución de problemas del contexto mediante sistemas (modelización algebraica).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','2°',3,
 'Congruencia de triángulos y teorema de Pitágoras',
 'Congruencia de figuras y criterios de congruencia de triángulos (LLL, LAL, ALA). El triángulo rectángulo: catetos e hipotenusa. El teorema de Pitágoras: enunciado, demostración geométrica y verificación. Aplicación del teorema al cálculo de distancias, alturas y diagonales. Ternas pitagóricas. Resolución de problemas de medición y construcción del contexto.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','2°',3,
 'Cuerpos geométricos: área y volumen',
 'Los cuerpos geométricos: poliedros (prismas y pirámides) y cuerpos redondos (cilindro, cono y esfera). Elementos: caras, aristas, vértices y desarrollo plano. Área lateral y total de prismas, pirámides, cilindros y conos. Volumen de prismas, pirámides, cilindros y conos. Unidades de volumen y capacidad y sus conversiones. Resolución de problemas de envases, depósitos, construcción y producción.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','2°',3,
 'Estadística y probabilidad',
 'Repaso de la organización de datos y las medidas de tendencia central (media, mediana, moda). Las medidas de dispersión: rango, varianza y desviación estándar (noción y cálculo sencillo). Tablas de frecuencia con datos agrupados y gráficos estadísticos. Interpretación crítica de la información. Probabilidad: espacio muestral, sucesos, regla de Laplace y probabilidad de sucesos simples y compuestos sencillos. Uso de datos del contexto boliviano.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Dos incógnitas, una solución"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Ecuaciones de primer grado y sistemas de dos ecuaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos problemas con dos datos desconocidos: "En una feria se vendieron entradas de adulto y de niño; se vendieron 200 entradas y se recaudaron tantos bolivianos, ¿cuántas de cada tipo?". Los estudiantes intentan resolverlo con una sola incógnita y se les complica; descubren que conviene usar DOS incógnitas y DOS ecuaciones a la vez: nace el sistema de ecuaciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos la ECUACIÓN de primer grado e introducimos las INECUACIONES. Definimos el SISTEMA de dos ecuaciones lineales con dos incógnitas y su solución como par ordenado. Sistematizamos los métodos de SUSTITUCIÓN, IGUALACIÓN y REDUCCIÓN y la INTERPRETACIÓN GRÁFICA (dos rectas que se cortan en la solución). Establecemos los pasos para plantear un sistema a partir de un problema. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven sistemas por los tres métodos y verifican la solución, y la representan gráficamente en algunos casos. Plantean y resuelven problemas reales del contexto (mezclas, precios, edades, producción) mediante sistemas. Cada grupo crea un problema que se modele con un sistema 2×2, lo resuelve por el método que prefiera y lo intercambia con otro grupo para su verificación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas de ecuaciones? ¿Cómo lo aprendí? ¿Por qué a veces necesito dos ecuaciones para hallar dos incógnitas? ¿Qué método me resultó más cómodo y por qué? ¿Dónde modelo con sistemas situaciones de mi entorno? Valoramos el álgebra como herramienta para resolver problemas de la vida real. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra perseverancia y autonomía al modelar y resolver problemas y valora el álgebra como herramienta para decidir con fundamento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el sistema de dos ecuaciones con dos incógnitas, su solución y los métodos de sustitución, igualación y reducción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve sistemas 2×2 por distintos métodos, verifica la solución y plantea y resuelve problemas del contexto mediante sistemas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Dos incógnitas, una solución',
    'Estudio de los sistemas de dos ecuaciones lineales y sus métodos de resolución aplicados a la modelización de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El teorema que mide el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Congruencia de triángulos y teorema de Pitágoras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Pedimos calcular la longitud de una rampa, la altura de un poste a partir de su sombra y un punto, o la diagonal de una cancha, sin poder medir directamente. Los estudiantes, con escuadras y un terreno cuadriculado, comprueban con casos (3-4-5) que en el triángulo rectángulo los lados guardan una relación constante. Descubren empíricamente el teorema de Pitágoras. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la CONGRUENCIA de figuras y los CRITERIOS de congruencia de triángulos (LLL, LAL, ALA). Definimos el TRIÁNGULO RECTÁNGULO (catetos e hipotenusa) y enunciamos el TEOREMA DE PITÁGORAS con una DEMOSTRACIÓN GEOMÉTRICA con áreas. Estudiamos su aplicación para hallar un lado desconocido, las TERNAS PITAGÓRICAS y el cálculo de distancias, alturas y diagonales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes aplican el teorema de Pitágoras para calcular lados de triángulos rectángulos y resuelven problemas reales de medición (alturas, distancias, diagonales, escaleras y rampas) del contexto. En grupos, realizan una medición indirecta en la escuela o la comunidad (la altura de un árbol o un muro) usando Pitágoras y semejanza, documentan el procedimiento y presentan sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la congruencia y el teorema de Pitágoras? ¿Cómo lo aprendí? ¿Por qué el teorema de Pitágoras permite medir lo que no puedo medir directamente? ¿Cómo verifico que mi resultado tiene sentido? ¿Dónde veo triángulos rectángulos en construcciones y herramientas? Valoramos la geometría como saber práctico de los pueblos para construir y medir. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y trabajo colaborativo en la medición y valora la geometría como saber práctico de los pueblos para construir.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los criterios de congruencia de triángulos y el teorema de Pitágoras con su fundamento geométrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Aplica el teorema de Pitágoras para calcular lados y distancias y resuelve problemas de medición indirecta del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El teorema que mide el mundo',
    'Estudio de la congruencia de triángulos y el teorema de Pitágoras aplicados a la medición indirecta de distancias y alturas del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El espacio: cuerpos, área y volumen"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Cuerpos geométricos: área y volumen';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Llevamos al aula envases reales: una caja, una lata, un cono de papel, una pelota. Los estudiantes preguntan: ¿cuánto cartón se necesita para hacer la caja? ¿cuánto líquido cabe en la lata? Manipulan los cuerpos, los desarman en su desarrollo plano y descubren que el área (superficie) y el volumen (capacidad) son cosas distintas que se pueden calcular. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los CUERPOS GEOMÉTRICOS: poliedros (PRISMAS y PIRÁMIDES) y cuerpos redondos (CILINDRO, CONO y ESFERA), sus elementos y su DESARROLLO PLANO. Deducimos las fórmulas del ÁREA LATERAL y TOTAL y del VOLUMEN de prismas, pirámides, cilindros y conos, relacionándolas con las áreas de figuras planas ya conocidas. Estudiamos las UNIDADES de volumen y capacidad y sus conversiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan el área y el volumen de prismas, pirámides, cilindros y conos y resuelven problemas reales (material para un envase, capacidad de un depósito de agua, volumen de un silo). En grupos, construyen un cuerpo geométrico a partir de su desarrollo plano, miden sus dimensiones, calculan su área y volumen y presentan el procedimiento al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cuerpos geométricos, el área y el volumen? ¿Cómo lo aprendí? ¿Cuál es la diferencia entre el área (superficie) y el volumen (capacidad)? ¿Para qué me sirve calcular volúmenes en la producción y la construcción? ¿Cómo ayuda esto a no desperdiciar material? Valoramos la geometría del espacio como saber útil para producir y construir. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y cuidado del material en el trabajo geométrico y valora el cálculo de áreas y volúmenes para producir sin desperdicio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los cuerpos geométricos, su desarrollo plano y las fórmulas del área y el volumen de prismas, pirámides, cilindros y conos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula el área y el volumen de cuerpos geométricos, convierte unidades y resuelve problemas de envases, depósitos y construcción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El espacio: cuerpos, área y volumen',
    'Estudio de los cuerpos geométricos y el cálculo de su área y volumen aplicados a envases, depósitos y construcción del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Datos que cuentan: dispersión y azar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°'
      AND trimestre=3 AND titulo='Estadística y probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Comparamos dos cursos con la misma nota promedio pero notas muy distintas: en uno casi todos sacaron cerca del promedio y en otro hubo notas muy altas y muy bajas. Los estudiantes notan que la media no lo dice todo y se preguntan cómo medir cuán "dispersos" están los datos. También exploran juegos de azar (dados, monedas) y se preguntan qué tan probable es cada resultado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos la organización de datos y las MEDIDAS DE TENDENCIA CENTRAL e introducimos las MEDIDAS DE DISPERSIÓN: RANGO, VARIANZA y DESVIACIÓN ESTÁNDAR (noción y cálculo sencillo). Trabajamos TABLAS DE FRECUENCIA con datos agrupados y gráficos. En PROBABILIDAD definimos el espacio muestral y los sucesos, la REGLA DE LAPLACE y el cálculo de probabilidades de sucesos simples y compuestos sencillos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'En grupos, los estudiantes realizan una pequeña investigación estadística sobre un tema del contexto (consumo, transporte, deporte): recogen datos, los organizan en tablas, calculan medidas de tendencia central y de dispersión y los grafican. Además calculan probabilidades de experimentos sencillos (dados, monedas, sorteos). Presentan un informe con conclusiones e interpretación crítica. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la dispersión de los datos y la probabilidad? ¿Cómo lo aprendí? ¿Por qué dos conjuntos con la misma media pueden ser muy distintos? ¿Para qué me sirve interpretar datos y probabilidades en la vida y en las decisiones colectivas? ¿Cómo me ayuda esto a no dejarme engañar por estadísticas? Valoramos el análisis crítico de la información para una ciudadanía consciente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra honestidad y sentido crítico en el manejo de datos y valora la estadística para una ciudadanía consciente e informada.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las medidas de tendencia central y de dispersión y la probabilidad de sucesos mediante la regla de Laplace.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Organiza datos, calcula medidas de dispersión y probabilidades sencillas e interpreta críticamente la información del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Datos que cuentan: dispersión y azar',
    'Estudio de las medidas de dispersión y la probabilidad mediante una investigación estadística sobre datos del contexto boliviano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '2°' AND c.trimestre = 3;


-- ─────────── iteracion-3v-secundaria-comunicacion-2grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3v — Secundaria · Comunicación y Lenguajes · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec: la lengua y sus variedades, la narrativa
--   (cuento y novela), la sintaxis de la oración simple y la comprensión
--   lectora y la ortografía de grafías.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de las variedades de la lengua, la comprensión y producción de textos narrativos, el análisis sintáctico de la oración y la aplicación de la ortografía, para fortalecer la expresión, el pensamiento crítico y la identidad plurilingüe.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en variedades de la lengua, narrativa y sintaxis. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','2°',1,1,
 'Comprendemos y producimos textos narrativos, reconocemos las variedades de la lengua, analizamos la estructura sintáctica de la oración y aplicamos la ortografía de las grafías, valorando la lengua como medio de comunicación, conocimiento e identidad cultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y corrección lingüística. Verbo: Comprendemos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',1,
 'La lengua y sus variedades',
 'La lengua como sistema vivo y social. Las variedades de la lengua: geográficas (dialectos y regionalismos del castellano boliviano), sociales (sociolectos) y situacionales (registros formal e informal). La norma culta y el uso. La lengua estándar y las variedades de los pueblos. El plurilingüismo y los derechos lingüísticos en el Estado Plurinacional. La adecuación del lenguaje a la situación comunicativa.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',1,
 'El texto narrativo: cuento y novela',
 'Profundización en el texto narrativo. El cuento y la novela: características y diferencias (extensión, complejidad, personajes). Los subgéneros narrativos (realista, fantástico, policial, ciencia ficción). El narrador y el punto de vista (focalización). El tiempo narrativo: orden (saltos al pasado y al futuro), ritmo y duración. La estructura del relato. La comprensión y producción de un cuento propio.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',1,
 'La oración simple y su análisis sintáctico',
 'Repaso del sujeto y el predicado con sus núcleos. El sintagma nominal y el sintagma verbal. Los complementos del verbo: complemento directo, complemento indirecto y complementos circunstanciales. El atributo y el predicado nominal (verbos copulativos). El análisis sintáctico de la oración simple. La concordancia. La sintaxis como herramienta para escribir con claridad y precisión.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',1,
 'Comprensión lectora y ortografía de las grafías',
 'Estrategias de comprensión de textos complejos: tema, subtemas, idea principal, inferencias y resumen. El propósito del autor. La ortografía de las grafías: uso de b/v, g/j, h, c/s/z, ll/y, r/rr. El uso de las mayúsculas. La ortografía como cuidado de la comunicación escrita y como respeto al lector. La autocorrección de los textos propios.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La lengua y sus muchas voces"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='La lengua y sus variedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos cómo hablamos en distintas situaciones: con un amigo, con una autoridad, en un mensaje de chat o en una exposición en el aula. Escuchamos expresiones propias de distintas regiones de Bolivia (paceñismos, cambas, valluno). Los estudiantes notan que la lengua cambia según el lugar, la persona y la situación, y conversan sobre cuándo conviene un lenguaje formal o informal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las VARIEDADES DE LA LENGUA: geográficas (dialectos y regionalismos del castellano boliviano), sociales (sociolectos) y situacionales (REGISTROS formal e informal). Distinguimos la NORMA CULTA y el uso, y la lengua estándar frente a las variedades de los pueblos. Reflexionamos sobre el plurilingüismo y los DERECHOS LINGÜÍSTICOS en el Estado Plurinacional y sobre la ADECUACIÓN del lenguaje a la situación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes recogen expresiones y regionalismos de su comunidad y los clasifican según la variedad. Reescriben un mismo mensaje en registro formal e informal según el destinatario. Elaboran un "mapa de las voces de Bolivia" o un glosario de regionalismos con su significado y lo presentan al curso, valorando cada variedad sin discriminación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las variedades de la lengua? ¿Cómo lo aprendí? ¿Por qué ninguna variedad es "mejor" que otra? ¿Cómo adecuo mi lenguaje a cada situación? ¿Por qué importa respetar las formas de hablar de cada región y pueblo? Valoramos la riqueza de las variedades lingüísticas y rechazamos la discriminación por el modo de hablar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora las variedades de la lengua sin discriminación y reconoce la adecuación del lenguaje como respeto al interlocutor y al contexto.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las variedades geográficas, sociales y situacionales de la lengua, la norma culta y los registros formal e informal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Identifica y clasifica variedades lingüísticas y adecua sus textos al registro y al destinatario de la situación comunicativa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La lengua y sus muchas voces',
    'Estudio de las variedades de la lengua y los registros con un mapa de las voces de Bolivia y la adecuación del lenguaje al contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El arte de narrar: cuento y novela"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='El texto narrativo: cuento y novela';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un cuento breve y comentamos el fragmento de una novela. Los estudiantes comparan ambos textos: ¿cuál es más largo y complejo?, ¿quién cuenta la historia?, ¿la historia se cuenta en orden o salta en el tiempo? Recuperan lo que saben de la narración de 1° y descubren que hay distintos tipos de narrador y juegos con el tiempo del relato. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Profundizamos el TEXTO NARRATIVO: el CUENTO y la NOVELA (diferencias) y los SUBGÉNEROS (realista, fantástico, policial, ciencia ficción). Estudiamos el NARRADOR y el PUNTO DE VISTA (focalización: narrador omnisciente, testigo, protagonista) y el TIEMPO NARRATIVO (orden con saltos al pasado y al futuro, ritmo y duración). Analizamos la estructura del relato como herramienta del escritor. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un cuento identificando el tipo de narrador, el subgénero y el manejo del tiempo. Luego planifican y escriben un cuento propio eligiendo conscientemente un narrador y un subgénero, lo revisan con una pauta y lo comparten en una "ronda de cuentos" del curso o en una antología del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el cuento, la novela y el narrador? ¿Cómo lo aprendí? ¿Por qué el tipo de narrador cambia la forma en que vivimos la historia? ¿Qué me costó al escribir mi cuento y cómo lo mejoré? ¿Para qué me sirve leer y escribir narraciones? Valoramos la literatura como espacio de imaginación, identidad y disfrute. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Disfruta de la lectura literaria, valora la creación narrativa propia y ajena y cultiva el hábito lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las diferencias entre cuento y novela, los subgéneros narrativos, los tipos de narrador y el tiempo del relato.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza el narrador, el subgénero y el tiempo en un relato y planifica, escribe y revisa un cuento propio coherente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de narrar: cuento y novela',
    'Estudio del cuento y la novela, el narrador y el tiempo narrativo con la escritura de un cuento propio para una antología del aula.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La anatomía de la oración"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='La oración simple y su análisis sintáctico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos oraciones de textos reales y preguntamos: ¿de quién o de qué se habla?, ¿qué se dice?, ¿a quién afecta la acción?, ¿dónde y cuándo ocurre? Los estudiantes responden señalando partes de la oración y notan que cada parte cumple una función. Recuperan el sujeto y el predicado de 1° y descubren que el predicado tiene complementos que conviene reconocer. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el análisis de la ORACIÓN SIMPLE: el SUJETO y el PREDICADO con sus núcleos, el sintagma nominal y el verbal. Estudiamos los COMPLEMENTOS del verbo: complemento DIRECTO, INDIRECTO y CIRCUNSTANCIALES, y el ATRIBUTO con los verbos copulativos (predicado nominal). Aprendemos a reconocer cada función con preguntas y sustituciones y a respetar la CONCORDANCIA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan sintácticamente un conjunto de oraciones identificando el sujeto, el predicado y los complementos, y corrigen oraciones con errores de concordancia o de orden. Construyen oraciones propias que incluyan complementos directo, indirecto y circunstanciales sobre un tema del contexto y las analizan, presentando su trabajo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la sintaxis de la oración? ¿Cómo lo aprendí? ¿Por qué conocer la estructura de la oración me ayuda a escribir con claridad? ¿Qué función me costó más reconocer y cómo lo resolví? ¿Dónde me sirve la concordancia para no confundir al lector? Valoramos la gramática como herramienta para pensar y comunicar con precisión. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra rigor y cuidado en el uso de la lengua y valora la gramática como herramienta para comunicarse con claridad y precisión.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura sintáctica de la oración simple: sujeto, predicado, complementos verbales y atributo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza sintácticamente oraciones simples, reconoce los complementos y construye y corrige oraciones respetando la concordancia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La anatomía de la oración',
    'Estudio del análisis sintáctico de la oración simple y sus complementos con la construcción y corrección de oraciones propias.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leer bien, escribir correcto"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=1 AND titulo='Comprensión lectora y ortografía de las grafías';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un texto informativo de mediana dificultad y comprobamos cuánto comprendimos respondiendo preguntas literales e inferenciales. Observamos también palabras que solemos escribir con dudas (haber/a ver, b o v, g o j). Los estudiantes reconocen que comprender bien y escribir correctamente son destrezas que se entrenan y conversan sobre sus propias dificultades. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos las ESTRATEGIAS DE COMPRENSIÓN de textos complejos: tema y subtemas, idea principal, inferencias y resumen, y el propósito del autor. Estudiamos la ORTOGRAFÍA DE LAS GRAFÍAS: el uso de b/v, g/j, h, c/s/z, ll/y, r/rr, y el uso de las MAYÚSCULAS. Insistimos en la ortografía como respeto al lector y en el hábito de revisar y autocorregir los textos propios. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen un texto y elaboran su resumen jerarquizando las ideas y respondiendo preguntas inferenciales. Realizan ejercicios de ortografía de las grafías con palabras de uso frecuente y, sobre todo, revisan y corrigen un texto propio escrito antes, aplicando una lista de control ortográfico. Comparten sus textos corregidos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comprensión lectora y la ortografía? ¿Cómo lo aprendí? ¿Qué estrategia me ayuda más a entender un texto difícil? ¿Por qué escribir con corrección es un acto de respeto al lector? ¿Qué errores ortográficos voy a cuidar de ahora en adelante? Valoramos la lectura comprensiva y la escritura cuidada como herramientas para toda la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra hábito lector y cuidado en la escritura y valora la corrección ortográfica como respeto al lector.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende las estrategias de comprensión lectora y las reglas de ortografía de las grafías y el uso de las mayúsculas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Comprende y resume textos complejos, infiere información y revisa y corrige la ortografía de las grafías en sus propios textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer bien, escribir correcto',
    'Estudio de las estrategias de comprensión lectora y la ortografía de las grafías con el resumen y la autocorrección de textos propios.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '2°' AND c.trimestre = 1;


-- ─────────── iteracion-3w-secundaria-comunicacion-2grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3w — Secundaria · Comunicación y Lenguajes · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1: el texto expositivo y la investigación, el
--   texto argumentativo y el ensayo, el género lírico y la versificación,
--   y la oración compuesta.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',2,1,
 'Desarrollamos las capacidades comunicativas mediante la producción de textos expositivos e investigaciones, la argumentación escrita, la apreciación de la poesía y la reflexión sobre la oración compuesta, para fortalecer el pensamiento crítico, la expresión escrita y la sensibilidad estética.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en exposición, argumentación y lírica. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','2°',2,1,
 'Producimos textos expositivos y argumentativos a partir de la investigación, analizamos los recursos de la poesía y aplicamos la estructura de la oración compuesta, valorando la lengua como instrumento del conocimiento, el pensamiento crítico y la creación literaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en producción textual y análisis literario y sintáctico. Verbo: Producimos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',2,
 'El texto expositivo y la investigación',
 'El texto expositivo para divulgar el conocimiento. La investigación escolar: elección y delimitación del tema, búsqueda y selección de fuentes confiables, fichas y notas. La organización de la información: esquema y guion. El informe y la monografía escolar (estructura). El resumen y el parafraseo. La cita y la referencia de las fuentes (evitar el plagio). Los organizadores gráficos. La exposición de un tema investigado.',
 1, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',2,
 'El texto argumentativo y el ensayo',
 'La argumentación para defender una postura con razones. Estructura del texto argumentativo: tesis, argumentos, contraargumentos y conclusión. Los tipos de argumentos (autoridad, ejemplo, datos, causa). Las falacias más comunes. Los conectores argumentativos. El ensayo y el artículo de opinión como géneros argumentativos. La producción de un texto argumentativo sobre un tema del contexto social.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',2,
 'El género lírico y la versificación',
 'El género lírico y la voz poética (yo lírico). El verso, la estrofa y los poemas de forma fija (soneto, copla, décima). La métrica: medida del verso, sinalefa, rima consonante y asonante, ritmo. Las figuras literarias (metáfora, símil, hipérbole, personificación, anáfora, antítesis, metonimia). El lenguaje connotativo. La poesía boliviana e hispanoamericana. La lectura expresiva y la creación de poemas.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',2,
 'La oración compuesta',
 'De la oración simple a la oración compuesta. La proposición. Las oraciones compuestas por COORDINACIÓN (copulativas, adversativas, disyuntivas) y por YUXTAPOSICIÓN. Introducción a las oraciones por SUBORDINACIÓN (sustantivas, adjetivas y adverbiales: noción). Los nexos y conectores. El uso de la oración compuesta y de los conectores para escribir con cohesión y enlazar ideas con precisión.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Investigar para explicar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El texto expositivo y la investigación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Partimos de una pregunta real del interés del curso (un problema de la comunidad, un tema científico o cultural). Los estudiantes conversan sobre qué saben y dónde podrían averiguar más, y comparan una fuente confiable con una poco confiable de internet. Descubren que para explicar bien un tema primero hay que investigarlo y organizar la información. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el TEXTO EXPOSITIVO y la INVESTIGACIÓN escolar: delimitar el tema, BUSCAR y SELECCIONAR fuentes confiables, tomar fichas y notas, y organizar con un ESQUEMA o guion. Estudiamos la estructura del INFORME y la monografía, el RESUMEN y el parafraseo, y la CITA y la REFERENCIA de las fuentes para evitar el PLAGIO. Repasamos los conectores y los organizadores gráficos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes realizan una pequeña investigación: delimitan el tema, consultan al menos dos fuentes confiables, toman fichas, elaboran un esquema y redactan un texto expositivo o informe con introducción, desarrollo y conclusión, citando las fuentes. Lo exponen al curso con un organizador gráfico de apoyo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la investigación y el texto expositivo? ¿Cómo lo aprendí? ¿Cómo distingo una fuente confiable de una que no lo es? ¿Por qué debo citar las fuentes y no copiar (plagio)? ¿Para qué me sirve saber investigar y explicar? Valoramos la honestidad intelectual y la investigación como camino hacia el conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra honestidad intelectual al citar las fuentes y valora la investigación rigurosa como camino hacia el conocimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el texto expositivo y el proceso de investigación: selección de fuentes, organización de la información y cita de referencias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un tema con fuentes confiables, organiza la información y redacta y expone un texto expositivo o informe citando las fuentes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Investigar para explicar',
    'Estudio del texto expositivo y la investigación escolar con la redacción y exposición de un informe citando fuentes confiables.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Defender ideas con razones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El texto argumentativo y el ensayo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Planteamos un tema polémico cercano (el uso del celular en clase, el cuidado del medio ambiente, las redes sociales). Los estudiantes opinan a favor y en contra y notan que no basta con afirmar: hay que dar razones que convenzan. Analizamos un breve artículo de opinión y descubrimos cómo el autor defiende su postura con argumentos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el TEXTO ARGUMENTATIVO: su estructura (TESIS, ARGUMENTOS, CONTRAARGUMENTOS y CONCLUSIÓN) y los TIPOS DE ARGUMENTOS (de autoridad, de ejemplo, de datos, de causa). Identificamos las FALACIAS más comunes y los CONECTORES argumentativos. Presentamos el ENSAYO y el ARTÍCULO DE OPINIÓN como géneros argumentativos y la diferencia entre hecho y opinión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes eligen un tema del contexto social, formulan una tesis y redactan un texto argumentativo o un breve ensayo con argumentos sólidos, un contraargumento y una conclusión, usando conectores. Revisan el texto de un compañero verificando la fuerza de los argumentos y la ausencia de falacias, y publican los textos en un mural o blog del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la argumentación y el ensayo? ¿Cómo lo aprendí? ¿Por qué un buen argumento es más fuerte que una simple opinión? ¿Cómo reconozco una falacia? ¿Para qué me sirve argumentar con respeto en la vida y la democracia? Valoramos el diálogo argumentado y el respeto por las ideas distintas a las mías. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Argumenta con respeto, valora las ideas distintas a las propias y asume el diálogo argumentado como práctica democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura del texto argumentativo, los tipos de argumentos, las falacias y los géneros del ensayo y el artículo de opinión.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Formula una tesis y produce un texto argumentativo o ensayo con argumentos sólidos, contraargumento, conclusión y conectores.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Defender ideas con razones',
    'Estudio del texto argumentativo y el ensayo con la producción de un texto de opinión con tesis, argumentos y conectores.',
    'productiva', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La música de las palabras"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='El género lírico y la versificación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos y escuchamos poemas y coplas (también una canción conocida) y conversamos sobre lo que sentimos y sobre cómo "suenan". Los estudiantes marcan dónde rima y dónde hay un ritmo, e identifican imágenes que les llaman la atención. Recuperan lo aprendido de poesía en 1° y descubren que el poeta trabaja la forma del verso con cuidado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Profundizamos el GÉNERO LÍRICO y la voz poética (yo lírico). Estudiamos el VERSO, la ESTROFA y los poemas de forma fija (soneto, copla, décima), y la MÉTRICA: medida del verso, sinalefa, RIMA consonante y asonante y ritmo. Repasamos y ampliamos las FIGURAS LITERARIAS (metáfora, símil, hipérbole, personificación, anáfora, antítesis, metonimia) y el lenguaje connotativo, con poesía boliviana e hispanoamericana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un poema identificando el yo lírico, la medida y la rima de los versos y las figuras literarias. Luego crean su propio poema o copla sobre un tema de su entorno aplicando al menos dos figuras literarias, lo leen de forma expresiva ante el curso y participan en un recital o una antología poética del aula. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la poesía y la versificación? ¿Cómo lo aprendí? ¿Cómo logra el poeta transmitir emociones con la forma del verso? ¿Qué figura literaria me gustó más usar y por qué? ¿Para qué me sirve la poesía en mi vida? Valoramos la poesía como expresión de la sensibilidad y la identidad de los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Aprecia la poesía como expresión estética y de identidad, disfruta de la creación poética y participa con sensibilidad en la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género lírico, la métrica, la rima y las figuras literarias y el lenguaje connotativo de la poesía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza la versificación y las figuras de un poema y crea y lee expresivamente un poema propio aplicando recursos literarios.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La música de las palabras',
    'Estudio del género lírico, la versificación y las figuras literarias con la creación y lectura expresiva de un poema propio.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Enlazar ideas: la oración compuesta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=2 AND titulo='La oración compuesta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos dos formas de escribir lo mismo: varias oraciones cortas y sueltas frente a un texto donde las ideas se enlazan con "y", "pero", "porque", "aunque". Los estudiantes leen ambas versiones y notan que la segunda fluye mejor. Recuperan la oración simple de 2° T1 y descubren que se pueden unir proposiciones para expresar relaciones entre ideas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la ORACIÓN COMPUESTA y la PROPOSICIÓN. Estudiamos la COORDINACIÓN (copulativas, adversativas, disyuntivas) y la YUXTAPOSICIÓN, e introducimos la SUBORDINACIÓN (sustantivas, adjetivas y adverbiales: noción) con sus nexos. Relacionamos los CONECTORES con las relaciones lógicas (adición, oposición, causa, condición) y vemos cómo la oración compuesta da COHESIÓN al texto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes identifican y clasifican oraciones compuestas en textos reales y transforman series de oraciones simples en oraciones compuestas usando los conectores adecuados. Reescriben un párrafo propio enlazando mejor las ideas con coordinación y subordinación, y comparan la versión inicial con la mejorada, presentando el resultado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la oración compuesta y los conectores? ¿Cómo lo aprendí? ¿Por qué enlazar bien las ideas hace que mi texto se entienda mejor? ¿Qué conector me cuesta usar y cómo lo practico? ¿Dónde noto la diferencia entre coordinar y subordinar? Valoramos la sintaxis como herramienta para expresar el pensamiento con cohesión y claridad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra cuidado y precisión al enlazar ideas y valora la cohesión textual como medio para comunicar con claridad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la oración compuesta por coordinación, yuxtaposición y subordinación y la relación de los conectores con la cohesión.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Identifica y clasifica oraciones compuestas y enlaza proposiciones con los conectores adecuados para dar cohesión a sus textos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Enlazar ideas: la oración compuesta',
    'Estudio de la oración compuesta y los conectores con la transformación de oraciones simples y la mejora de la cohesión de textos propios.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '2°' AND c.trimestre = 2;


-- ─────────── iteracion-3x-secundaria-comunicacion-2grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3x — Secundaria · Comunicación y Lenguajes · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: el género dramático y el teatro, la literatura
--   boliviana e hispanoamericana, los medios y la comunicación digital,
--   y la comunicación oral y la oratoria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',3,1,
 'Desarrollamos las capacidades comunicativas mediante la dramatización del texto teatral, la apreciación de la literatura boliviana e hispanoamericana, la lectura crítica de los medios y la comunicación digital y la expresión oral, para fortalecer la expresión, el pensamiento crítico y la identidad cultural.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en teatro, literatura, medios y oratoria. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','2°',3,1,
 'Dramatizamos textos teatrales, valoramos la literatura boliviana e hispanoamericana, analizamos críticamente los medios y la comunicación digital y nos expresamos oralmente con claridad, para comunicarnos con criterio y sentido crítico al concluir el segundo grado de secundaria.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en dramatización, lectura crítica y expresión oral. Verbo: Dramatizamos y analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','2°',3,
 'El género dramático y el teatro',
 'El género dramático y sus subgéneros mayores: la tragedia, la comedia y el drama. La estructura de la obra teatral: actos, escenas, diálogo, monólogo, aparte y acotaciones. El conflicto y la tensión dramática. Los elementos de la representación: voz, gesto, movimiento, escenografía, vestuario e iluminación. El teatro boliviano y popular. La escritura de una escena y su dramatización.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',3,
 'Literatura boliviana e hispanoamericana',
 'La literatura como expresión de los pueblos. La literatura precolombina y oral de los pueblos indígena originarios. La literatura de la Colonia y la república. Autores y obras de la literatura boliviana (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán). Una mirada a la literatura hispanoamericana y sus grandes voces. La lectura, el comentario y la apreciación de textos y el fomento del hábito lector.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','2°',3,
 'Los medios y la comunicación digital',
 'Los medios de comunicación masiva y los medios digitales. Los géneros periodísticos (noticia, crónica, reportaje, entrevista, editorial y opinión). El análisis del discurso publicitario y sus estrategias de persuasión. La información veraz frente a la desinformación y las noticias falsas: verificación de fuentes. La ciudadanía digital: uso responsable, ético y seguro de internet y las redes sociales.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','2°',3,
 'La comunicación oral y la oratoria',
 'La comunicación oral formal. La exposición oral planificada: estructura, guion y apoyos visuales. La oratoria y el discurso: claridad, orden y persuasión. Los recursos verbales (dicción, vocabulario, ritmo) y no verbales (postura, gesto, mirada, manejo del espacio). El control de los nervios y la escucha activa. La conversación, el debate y la mesa redonda. La preparación y la presentación de una exposición oral.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo sobre el escenario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='El género dramático y el teatro';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos en voz alta y por roles una escena teatral breve y conversamos sobre cómo se cuenta una historia solo con diálogos y acotaciones, sin narrador. Los estudiantes recuerdan el teatro de 1° y prueban dar vida a un personaje con la voz y el gesto. Descubren las diferencias entre la tragedia, la comedia y el drama y el papel del conflicto. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el GÉNERO DRAMÁTICO y sus subgéneros (TRAGEDIA, COMEDIA y DRAMA) y la ESTRUCTURA de la obra teatral (actos, escenas, DIÁLOGO, monólogo, aparte y ACOTACIONES). Estudiamos el CONFLICTO y la tensión dramática y los ELEMENTOS de la representación (voz, gesto, movimiento, escenografía, vestuario, iluminación), con referencia al teatro boliviano y popular. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes escriben una escena teatral breve sobre un tema de su realidad, con diálogos, acotaciones y un conflicto claro, y la dramatizan ante el curso cuidando la voz, el gesto y el movimiento. Preparan un sencillo vestuario o escenografía con materiales disponibles y reflexionan sobre la puesta en escena. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el teatro y la dramatización? ¿Cómo lo aprendí? ¿Cómo se cuenta una historia sin narrador, solo con diálogos y acciones? ¿Qué sentí al representar un personaje? ¿Cómo trabajamos en equipo para la puesta en escena? Valoramos el teatro como arte colectivo y como espejo de la sociedad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Participa con compromiso y trabajo en equipo en la dramatización y valora el teatro como arte colectivo y reflejo de la sociedad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el género dramático, sus subgéneros, la estructura de la obra teatral y los elementos de la representación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Escribe una escena teatral con diálogos, acotaciones y conflicto y la dramatiza usando la voz, el gesto y el movimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo sobre el escenario',
    'Estudio del género dramático y el teatro con la escritura y dramatización de una escena teatral propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las voces de nuestra literatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='Literatura boliviana e hispanoamericana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema de Adela Zamudio y un relato de la tradición oral de un pueblo indígena originario. Los estudiantes comentan qué sienten y qué dicen estos textos sobre nuestra historia e identidad. Recuperan los autores vistos en 1° y se preguntan cómo ha sido la literatura en Bolivia y en Hispanoamérica a lo largo del tiempo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos un panorama de la LITERATURA: la literatura PRECOLOMBINA y ORAL de los pueblos indígena originarios, la literatura de la COLONIA y la REPÚBLICA, y autores y obras de la LITERATURA BOLIVIANA (Adela Zamudio, Franz Tamayo, Óscar Alfaro, Ricardo Jaimes Freyre, Néstor Taboada Terán). Damos una mirada a la LITERATURA HISPANOAMERICANA y sus grandes voces, ubicando obras y contextos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante o grupo elige un autor o un texto de la literatura boliviana o hispanoamericana, lo lee y elabora una ficha de lectura o una reseña con el comentario de la obra (tema, valor y opinión personal). Comparten sus lecturas en una "feria literaria" o club de lectura del aula, recomendando obras a sus compañeros. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana e hispanoamericana? ¿Cómo lo aprendí? ¿Por qué nuestra literatura es parte de nuestra identidad y memoria? ¿Qué autor u obra me marcó y por qué? ¿Cómo puedo cultivar el hábito de leer? Valoramos la literatura de nuestros pueblos como patrimonio cultural y fuente de identidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana e hispanoamericana como patrimonio cultural e identidad y cultiva el hábito y el gusto por la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de la literatura boliviana e hispanoamericana, sus épocas y sus autores y obras representativos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee y comenta textos de la literatura boliviana e hispanoamericana y elabora una reseña con su valoración personal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las voces de nuestra literatura',
    'Estudio de la literatura boliviana e hispanoamericana con la lectura, la reseña y una feria literaria del aula.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Leer los medios con ojo crítico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='Los medios y la comunicación digital';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Llevamos al aula una noticia, una publicidad y un mensaje que circuló en redes. Los estudiantes comparan: ¿cuál informa, cuál vende, cuál intenta convencer? Comentan alguna noticia falsa que hayan visto y cómo se dieron cuenta (o no). Descubren que los mensajes de los medios tienen intenciones y que conviene analizarlos con criterio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los MEDIOS masivos y DIGITALES y los GÉNEROS PERIODÍSTICOS (noticia, crónica, reportaje, entrevista, editorial y opinión). Analizamos el DISCURSO PUBLICITARIO y sus estrategias de persuasión, y la información veraz frente a la DESINFORMACIÓN y las noticias falsas (VERIFICACIÓN de fuentes). Reflexionamos sobre la CIUDADANÍA DIGITAL: uso responsable, ético y seguro de internet y las redes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan una noticia y una publicidad reales (intención, recursos, veracidad) y verifican una información dudosa contrastando fuentes. Luego producen su propio mensaje responsable: una noticia escolar, una campaña de bien común o un decálogo de ciudadanía digital, que difunden en el aula o la escuela. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y la comunicación digital? ¿Cómo lo aprendí? ¿Cómo distingo una información veraz de una falsa? ¿Por qué debo verificar antes de compartir? ¿Cómo uso las redes de manera responsable y segura? Valoramos el pensamiento crítico y la ciudadanía digital responsable frente a la información. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume una ciudadanía digital responsable y crítica, verifica la información antes de compartirla y usa las redes con ética y seguridad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los géneros periodísticos, las estrategias de la publicidad y la diferencia entre información veraz y desinformación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza críticamente mensajes de los medios, verifica fuentes y produce un mensaje comunicativo responsable para su entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer los medios con ojo crítico',
    'Estudio de los medios y la comunicación digital con el análisis crítico de mensajes y la producción de un mensaje responsable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Hablar en público con seguridad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='2°'
      AND trimestre=3 AND titulo='La comunicación oral y la oratoria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos un buen video de una exposición o discurso breve y conversamos sobre qué hace que alguien hable bien en público: la claridad, la mirada, el tono, la seguridad. Los estudiantes comentan qué sienten al exponer y qué les da nervios. Descubren que hablar en público es una habilidad que se prepara y se practica, no un don. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN ORAL formal: la EXPOSICIÓN oral planificada (estructura, guion y apoyos visuales) y la ORATORIA y el discurso (claridad, orden y persuasión). Estudiamos los recursos VERBALES (dicción, vocabulario, ritmo) y NO VERBALES (postura, gesto, mirada, manejo del espacio), el CONTROL de los nervios y la ESCUCHA ACTIVA, y formas como la conversación, el debate y la mesa redonda. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante prepara una exposición oral breve sobre un tema investigado durante el trimestre: elabora un guion y un apoyo visual sencillo, ensaya y la presenta ante el curso cuidando la voz, la mirada y la postura. Los compañeros escuchan activamente y dan una retroalimentación respetuosa con una pauta de coevaluación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la comunicación oral y la oratoria? ¿Cómo lo aprendí? ¿Qué hice bien al exponer y qué puedo mejorar? ¿Cómo manejé los nervios? ¿Por qué saber expresarme en público me sirve para la vida y la participación ciudadana? Valoramos la palabra hablada como herramienta de participación, liderazgo y convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Se expresa con seguridad y respeto, escucha activamente a los demás y valora la palabra hablada como medio de participación democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la estructura de la exposición oral y la oratoria y los recursos verbales y no verbales de la comunicación oral formal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, ensaya y presenta una exposición oral con guion y apoyo visual usando recursos verbales y no verbales y escucha activamente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hablar en público con seguridad',
    'Estudio de la comunicación oral y la oratoria con la preparación y presentación de una exposición oral planificada.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '2°' AND c.trimestre = 3;


-- ─────────── iteracion-3y-secundaria-biologiageografia-2grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3y — Secundaria · Biología-Geografía · 2° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec: la química de la vida (biomoléculas), la célula
--   y la división celular, la geografía física del mundo y la geografía
--   física de América.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','2°',1,1,
 'Desarrollamos la comprensión científica de la vida y del planeta mediante el estudio de la composición química de los seres vivos, la célula y su división, y la geografía física del mundo y de América, para fortalecer el pensamiento científico y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en biomoléculas, división celular y geografía física. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','2°',1,1,
 'Investigamos las biomoléculas de la vida, los procesos de la división celular y el relieve, la hidrografía y los climas del mundo y de América, relacionando la biología y la geografía con la conservación de la vida y el territorio, para asumir una conciencia ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y relación vida-territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','2°',1,
 'La composición química de los seres vivos',
 'La materia viva y los bioelementos (primarios y secundarios, oligoelementos). Las biomoléculas inorgánicas: el agua y sus propiedades para la vida, y las sales minerales. Las biomoléculas orgánicas: glúcidos (carbohidratos), lípidos, proteínas y ácidos nucleicos (ADN y ARN). La función de cada biomolécula en el organismo. La relación entre la alimentación y los nutrientes.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',1,
 'La célula y la división celular',
 'Repaso de la estructura celular y profundización en las funciones de los organelos. La membrana celular y el transporte (difusión, ósmosis, transporte activo). El ciclo celular. La división celular: la mitosis (fases y función de crecimiento y reparación) y la meiosis (formación de gametos y variabilidad). La importancia de la división celular para el crecimiento, la reproducción y la herencia.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',1,
 'La geografía física del mundo',
 'La geografía física y sus ramas. Los continentes y los océanos. El relieve mundial: las grandes cordilleras, mesetas y llanuras. La hidrografía mundial: los principales ríos, lagos y cuencas. Los grandes conjuntos climáticos del planeta (cálidos, templados, fríos) y los biomas. La representación cartográfica del mundo y la interpretación de mapas físicos.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','2°',1,
 'La geografía física de América',
 'América como continente: su ubicación, división (del Norte, Central, del Sur y el Caribe) y extensión. El relieve de América: las grandes cadenas montañosas (Rocosas y Andes), escudos, mesetas y llanuras. La hidrografía americana (Amazonas, Paraná, Misisipi). Los climas y las regiones naturales de América. La ubicación de Bolivia en el continente y su relación con los países vecinos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La química de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La composición química de los seres vivos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de una pregunta cotidiana: ¿de qué estamos hechos los seres vivos? Leemos la etiqueta nutricional de un alimento (carbohidratos, grasas, proteínas) y conversamos sobre por qué necesitamos cada nutriente. Los estudiantes recuperan lo que saben de la célula de 1° y descubren que la vida también se explica desde las sustancias químicas que la forman. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los BIOELEMENTOS y las BIOMOLÉCULAS. Estudiamos las inorgánicas: el AGUA y sus propiedades para la vida y las SALES MINERALES. Y las orgánicas: GLÚCIDOS (energía), LÍPIDOS (reserva y estructura), PROTEÍNAS (estructura y enzimas) y ÁCIDOS NUCLEICOS (ADN y ARN, información genética). Relacionamos cada biomolécula con su función en el organismo y con los nutrientes de la alimentación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran un cuadro o infografía de las biomoléculas (tipo, función, ejemplos y alimentos donde se encuentran). Analizan menús reales de su alimentación identificando qué biomoléculas aportan y proponen una dieta equilibrada para la adolescencia. Presentan sus trabajos relacionando la química de la vida con la salud. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las biomoléculas de la vida? ¿Cómo lo aprendí? ¿Por qué el agua es tan importante para los seres vivos? ¿Cómo se relaciona lo que como con las biomoléculas que mi cuerpo necesita? ¿Qué cambiaría en mi alimentación? Valoramos el conocimiento científico para cuidar la vida y la salud propia y comunitaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento científico de la vida para cuidar la salud propia y comunitaria y asume hábitos de alimentación saludable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los bioelementos y las biomoléculas inorgánicas y orgánicas y la función de cada una en los seres vivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica las biomoléculas según su función, las relaciona con los alimentos y propone una alimentación equilibrada con base científica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la vida',
    'Estudio de los bioelementos y las biomoléculas con una infografía y el análisis de la alimentación equilibrada en la adolescencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La célula que se multiplica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La célula y la división celular';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo cicatriza una herida, cómo crece una planta desde una semilla o cómo un niño se convierte en adolescente. Los estudiantes se preguntan: ¿de dónde salen las nuevas células? Recuperan la teoría celular de 1° ("toda célula proviene de otra célula") y descubren que las células se dividen, y que no todas las divisiones son iguales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Profundizamos las funciones de los ORGANELOS y la MEMBRANA y el TRANSPORTE (difusión, ósmosis, transporte activo). Estudiamos el CICLO CELULAR y la DIVISIÓN CELULAR: la MITOSIS (sus fases y su función de crecimiento y reparación, originando células idénticas) y la MEIOSIS (la formación de gametos y la variabilidad). Relacionamos la división celular con el crecimiento, la reproducción y la herencia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema o modelo (con plastilina, papel o dibujo) de las fases de la mitosis y comparan mitosis y meiosis en un cuadro (número de células, cromosomas, función). Relacionan la mitosis con la cicatrización y el crecimiento y la meiosis con la reproducción, y presentan sus modelos explicando el proceso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la célula y la división celular? ¿Cómo lo aprendí? ¿Por qué es importante que las células se dividan? ¿Qué diferencia hay entre la mitosis y la meiosis y para qué sirve cada una? ¿Cómo se relaciona esto con mi propio crecimiento? Valoramos la maravilla de los procesos de la vida y el conocimiento que nos ayuda a comprenderla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro y rigor científico ante los procesos de la vida y valora el conocimiento de la célula para comprender el cuerpo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el transporte de membrana, el ciclo celular y las diferencias y funciones de la mitosis y la meiosis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa y explica las fases de la mitosis, compara mitosis y meiosis y relaciona la división celular con el crecimiento y la herencia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La célula que se multiplica',
    'Estudio de la división celular (mitosis y meiosis) con modelos de las fases y la comparación de ambos procesos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El rostro físico del planeta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La geografía física del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapamundi físico y un planisferio. Los estudiantes localizan continentes y océanos, identifican zonas de montaña, desierto y selva por sus colores y se preguntan por qué el planeta tiene formas tan distintas. Recuperan lo aprendido sobre el relieve de Bolivia en 1° y amplían la mirada al mundo entero. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA FÍSICA y sus ramas. Estudiamos los CONTINENTES y OCÉANOS, el RELIEVE mundial (grandes cordilleras, mesetas y llanuras) y la HIDROGRAFÍA mundial (principales ríos, lagos y cuencas). Presentamos los grandes CONJUNTOS CLIMÁTICOS del planeta (cálidos, templados, fríos) y los BIOMAS, y la interpretación de los mapas físicos y la cartografía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes rotulan un mapamundi físico mudo con los continentes, océanos, principales cordilleras y ríos, y elaboran una ficha de un bioma o conjunto climático (ubicación, clima, vegetación, fauna). En grupos, comparan dos regiones del mundo muy diferentes y explican por qué el clima y el relieve condicionan la vida. Presentan sus mapas y fichas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física del mundo? ¿Cómo lo aprendí? ¿Por qué el relieve y el clima varían tanto en el planeta? ¿Cómo me ayuda saber leer un mapa físico? ¿Qué relación hay entre el medio físico y las formas de vida? Valoramos el planeta como nuestra casa común y la geografía para comprenderlo y cuidarlo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el planeta como casa común y la geografía como medio para comprender y cuidar la diversidad física de la Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los continentes y océanos, el relieve y la hidrografía mundial y los grandes conjuntos climáticos y biomas del planeta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Localiza y rotula elementos físicos en mapas mundiales, interpreta mapas físicos y relaciona el medio físico con las formas de vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El rostro físico del planeta',
    'Estudio de la geografía física del mundo (relieve, hidrografía y climas) con el rotulado de mapas y fichas de biomas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "América, nuestro continente"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=1 AND titulo='La geografía física de América';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa de América y ubicamos Bolivia. Los estudiantes trazan con el dedo la cordillera de los Andes desde Venezuela hasta el sur y el recorrido del río Amazonas, y conversan sobre la enorme variedad de paisajes del continente. Recuperan la ubicación de Bolivia en Sudamérica vista en 1° y amplían al conjunto de América. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la geografía de AMÉRICA: su ubicación, división (del Norte, Central, del Sur y el Caribe) y extensión. Estudiamos el RELIEVE americano (las Rocosas y los Andes, escudos, mesetas y llanuras), la HIDROGRAFÍA (Amazonas, Paraná, Misisipi) y los CLIMAS y REGIONES NATURALES de América. Situamos a BOLIVIA en el continente y su relación con los países vecinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa físico de América rotulando relieve, ríos y regiones naturales, y una ficha comparativa de dos regiones (por ejemplo la Amazonía y los Andes). Analizan cómo la posición de Bolivia (sin litoral, andino-amazónica) influye en su geografía y su producción, y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física de América? ¿Cómo lo aprendí? ¿Cómo influye el relieve y el clima de América en la vida de sus pueblos? ¿Qué significa para Bolivia su ubicación en el continente? ¿Por qué es importante conocer nuestro continente? Valoramos a América como espacio de unidad, diversidad y hermandad de los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora a América como espacio de diversidad y hermandad de los pueblos y reconoce la ubicación de Bolivia en el continente.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la división, el relieve, la hidrografía y las regiones naturales de América y la posición geográfica de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora mapas físicos de América, compara regiones naturales y analiza la influencia de la ubicación de Bolivia en su geografía.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'América, nuestro continente',
    'Estudio de la geografía física de América con mapas físicos y el análisis de la ubicación geográfica de Bolivia en el continente.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '2°' AND c.trimestre = 1;


-- ─────────── iteracion-3z-secundaria-biologiageografia-2grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3z — Secundaria · Biología-Geografía · 2° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1: los microorganismos (mónera, protista,
--   hongos), el reino vegetal, el reino animal y los recursos naturales y
--   la sostenibilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','2°',2,1,
 'Desarrollamos la comprensión científica de la diversidad de la vida mediante el estudio de los microorganismos, el reino vegetal, el reino animal y los recursos naturales, para fortalecer el pensamiento científico, la valoración de la biodiversidad y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en la diversidad de los reinos y los recursos. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','2°',2,1,
 'Investigamos los microorganismos, las plantas y los animales y el aprovechamiento sostenible de los recursos naturales, relacionando la biodiversidad con la conservación de la vida y el territorio, para asumir una conciencia ambiental crítica y productiva.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en investigación, biodiversidad y sostenibilidad. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','2°',2,
 'Los microorganismos: móneras, protistas y hongos',
 'La diversidad de los seres microscópicos. El reino MÓNERA: las bacterias (estructura, formas, reproducción) y su papel beneficioso y perjudicial. El reino PROTISTA: protozoos y algas. El reino de los HONGOS (fungi): mohos, levaduras y setas. La importancia de los microorganismos: en la salud (enfermedades y antibióticos), en la alimentación (fermentación: pan, yogur, chicha) y en el ambiente (descomponedores).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',2,
 'El reino vegetal: las plantas',
 'La clasificación de las plantas: sin semilla (musgos y helechos) y con semilla (gimnospermas y angiospermas). La morfología vegetal: raíz, tallo, hoja, flor, fruto y semilla y sus funciones. La fisiología de las plantas: la fotosíntesis (profundización), la respiración, la transpiración y el transporte de savia. La reproducción de las plantas (polinización, fecundación, dispersión). La importancia de las plantas y la flora de Bolivia.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','2°',2,
 'El reino animal: invertebrados y vertebrados',
 'La clasificación del reino animal. Los INVERTEBRADOS: poríferos, celentéreos, gusanos, moluscos, artrópodos (insectos, arácnidos, crustáceos) y equinodermos. Los VERTEBRADOS: peces, anfibios, reptiles, aves y mamíferos, con sus características y adaptaciones. La función de cada grupo en los ecosistemas. La fauna de Bolivia y las especies emblemáticas y en peligro.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','2°',2,
 'Los recursos naturales y la sostenibilidad',
 'Los recursos naturales: renovables (agua, suelo, bosques, flora, fauna) y no renovables (minerales, hidrocarburos). La distribución de los recursos en Bolivia (minería, gas, litio, biodiversidad, agua). El aprovechamiento racional y el manejo sostenible. La sobreexplotación y sus consecuencias. El desarrollo sostenible y el Vivir Bien. La responsabilidad intergeneracional en el uso de los recursos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo invisible de los microorganismos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='Los microorganismos: móneras, protistas y hongos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de hechos cotidianos: el pan que leuda, el yogur y la chicha que fermentan, el moho que aparece en la fruta, una infección que nos enferma. Los estudiantes conversan: ¿qué tienen en común? Descubren que hay seres vivos invisibles a simple vista —los microorganismos— que influyen en nuestra vida, a veces ayudándonos y a veces perjudicándonos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los REINOS de los microorganismos: MÓNERA (las BACTERIAS: estructura, formas, reproducción y su papel beneficioso y perjudicial), PROTISTA (protozoos y algas) y HONGOS (mohos, levaduras y setas). Estudiamos su IMPORTANCIA: en la salud (enfermedades y antibióticos), en la alimentación (FERMENTACIÓN: pan, yogur, chicha) y en el ambiente (descomponedores). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan un microorganismo y su importancia (una bacteria útil, un hongo de la fermentación, un protozoo causante de enfermedad) y elaboran una ficha o afiche. Realizan o documentan un proceso de fermentación casera (yogur o pan) explicando el papel del microorganismo, y proponen medidas de higiene para prevenir enfermedades. Presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los microorganismos? ¿Cómo lo aprendí? ¿Por qué no todos los microorganismos son "malos"? ¿Cómo aprovechamos los microbios en la alimentación de nuestros pueblos? ¿Qué hábitos de higiene me protegen de los dañinos? Valoramos el conocimiento científico para cuidar la salud y aprovechar la vida microscópica con responsabilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el papel de los microorganismos en la vida y la cultura y asume hábitos de higiene para el cuidado de la salud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los reinos mónera, protista y hongos y la importancia de los microorganismos en la salud, la alimentación y el ambiente.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga y explica microorganismos y procesos de fermentación y propone medidas de higiene para prevenir enfermedades.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo invisible de los microorganismos',
    'Estudio de móneras, protistas y hongos y su importancia con la documentación de un proceso de fermentación y medidas de higiene.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El reino de las plantas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='El reino vegetal: las plantas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos plantas reales del entorno (una hierba, un helecho, un árbol con flores y frutos) e identificamos sus partes. Los estudiantes se preguntan cómo se alimenta una planta, cómo "bebe" agua del suelo y cómo se reproduce. Recuperan la fotosíntesis vista en 1° y profundizan en cómo funcionan las plantas, base de la vida en la Tierra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la CLASIFICACIÓN de las plantas (sin semilla: musgos y helechos; con semilla: gimnospermas y angiospermas) y la MORFOLOGÍA vegetal (raíz, tallo, hoja, flor, fruto, semilla y sus funciones). Estudiamos la FISIOLOGÍA: la FOTOSÍNTESIS en profundidad, la respiración, la transpiración y el transporte de savia, y la REPRODUCCIÓN (polinización, fecundación, dispersión). Valoramos la flora de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un herbario sencillo o un esquema rotulado de una planta con sus partes y funciones, y explican el proceso de la fotosíntesis con un diagrama. Investigan una planta útil de su región (alimenticia, medicinal) y su importancia cultural, y presentan sus trabajos relacionando las plantas con la alimentación, la salud y el equilibrio ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el reino vegetal? ¿Cómo lo aprendí? ¿Por qué las plantas son la base de la vida y productoras de oxígeno? ¿Qué plantas útiles conozco en mi comunidad? ¿Cómo puedo cuidar y valorar la flora? Valoramos las plantas y la sabiduría de nuestros pueblos sobre ellas como patrimonio natural y cultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora las plantas como base de la vida y la sabiduría de los pueblos sobre la flora y asume el cuidado del patrimonio natural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la clasificación, la morfología y la fisiología de las plantas y su reproducción y su importancia para la vida.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Identifica y rotula las partes de las plantas, explica la fotosíntesis e investiga plantas útiles de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reino de las plantas',
    'Estudio de la morfología y la fisiología vegetal con un herbario y la investigación de plantas útiles de la región.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El reino animal y su diversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='El reino animal: invertebrados y vertebrados';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hacemos una lista de animales que conocemos (una hormiga, una lombriz, un pez, una rana, un cóndor, una llama) y tratamos de agruparlos. Los estudiantes notan que algunos tienen "huesos" y otros no, y que cada grupo vive y se mueve distinto. Descubren la enorme diversidad del reino animal y la necesidad de clasificarlo para estudiarlo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la CLASIFICACIÓN del reino animal. Los INVERTEBRADOS: poríferos, celentéreos, gusanos, moluscos, ARTRÓPODOS (insectos, arácnidos, crustáceos) y equinodermos. Los VERTEBRADOS: peces, anfibios, reptiles, aves y mamíferos, con sus características y ADAPTACIONES. Analizamos la función de cada grupo en los ecosistemas y la FAUNA de Bolivia, con especies emblemáticas y en peligro. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen una clave o cuadro de clasificación de animales con ejemplos de cada grupo, y elaboran una ficha de una especie de la fauna boliviana (hábitat, características, grupo, estado de conservación). En grupos, proponen acciones para proteger una especie en peligro de su región y presentan su campaña. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el reino animal y su diversidad? ¿Cómo lo aprendí? ¿Por qué es importante clasificar a los animales? ¿Qué papel cumple cada grupo en el equilibrio de la naturaleza? ¿Cómo puedo proteger la fauna de mi región? Valoramos la biodiversidad animal de Bolivia como patrimonio y asumimos su conservación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad animal de Bolivia como patrimonio y asume compromisos para la conservación de la fauna.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la clasificación de los invertebrados y vertebrados, sus características y adaptaciones y la fauna de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica animales según sus características, elabora fichas de especies bolivianas y propone acciones de conservación de la fauna.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reino animal y su diversidad',
    'Estudio de la clasificación de invertebrados y vertebrados con fichas de la fauna boliviana y una campaña de conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Los recursos de la Madre Tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='Los recursos naturales y la sostenibilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de productos que usamos a diario (el gas de la cocina, el agua, los minerales del celular, la madera, los alimentos) y rastreamos de dónde vienen. Los estudiantes conversan sobre cuáles se agotan y cuáles se renuevan, y sobre la riqueza natural de Bolivia (gas, litio, biodiversidad). Descubren la diferencia entre recursos renovables y no renovables. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los RECURSOS NATURALES: RENOVABLES (agua, suelo, bosques, flora, fauna) y NO RENOVABLES (minerales, hidrocarburos). Estudiamos la DISTRIBUCIÓN de los recursos en Bolivia (minería, gas, LITIO, biodiversidad, agua), el aprovechamiento RACIONAL y el MANEJO SOSTENIBLE, la SOBREEXPLOTACIÓN y sus consecuencias. Reflexionamos sobre el DESARROLLO SOSTENIBLE, el Vivir Bien y la responsabilidad intergeneracional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran un mapa de los recursos naturales de Bolivia por región y analizan un caso de aprovechamiento (la minería, el gas, el litio o un bosque) identificando beneficios, riesgos y medidas sostenibles. Proponen un decálogo de uso responsable de un recurso de su comunidad (el agua, el suelo) y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los recursos naturales y la sostenibilidad? ¿Cómo lo aprendí? ¿Por qué debo cuidar los recursos no renovables? ¿Qué significa aprovechar un recurso de manera sostenible? ¿Cómo cuido los recursos de mi comunidad pensando en las futuras generaciones? Valoramos los recursos como bienes de la Madre Tierra y asumimos un uso responsable y solidario. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el uso responsable y solidario de los recursos naturales con responsabilidad intergeneracional y compromiso con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los recursos renovables y no renovables, su distribución en Bolivia y los principios del desarrollo sostenible.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Mapea los recursos de Bolivia, analiza casos de aprovechamiento y propone medidas de uso sostenible de un recurso de su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los recursos de la Madre Tierra',
    'Estudio de los recursos naturales y la sostenibilidad con un mapa de recursos de Bolivia y un decálogo de uso responsable.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '2°' AND c.trimestre = 2;


-- ─────────── iteracion-3aa-secundaria-biologiageografia-2grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aa — Secundaria · Biología-Geografía · 2° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: anatomía y fisiología humana I (nutrición), anatomía y
--   fisiología humana II (relación y reproducción) y salud, la ecología y
--   la dinámica de los ecosistemas, y la geografía humana y económica.
-- Primer seed con la convención de doble letra (…3z → 3aa, 3ab…).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','2°',3,1,
 'Desarrollamos la comprensión científica del cuerpo humano y del territorio mediante el estudio de la anatomía y fisiología humana, la salud, la ecología y la geografía humana y económica, para fortalecer el autocuidado, la conciencia ambiental y el compromiso con la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en cuerpo humano, salud, ecología y geografía humana. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','2°',3,1,
 'Investigamos el funcionamiento de los sistemas del cuerpo humano y el cuidado de la salud, la dinámica de los ecosistemas y la geografía humana y económica del mundo, asumiendo el autocuidado y compromisos de conservación y desarrollo sostenible en armonía con la Madre Tierra.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en salud, conservación y desarrollo sostenible. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','2°',3,
 'Anatomía y fisiología humana I: la nutrición',
 'El cuerpo humano y la función de nutrición. El sistema digestivo: órganos, digestión y absorción de nutrientes. El sistema respiratorio: órganos e intercambio de gases. El sistema circulatorio: corazón, sangre y vasos, y el transporte de sustancias. El sistema excretor: riñones y eliminación de desechos. La relación entre los cuatro sistemas. Los hábitos para una nutrición saludable.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',3,
 'Anatomía y fisiología humana II: relación, reproducción y salud',
 'La función de relación: el sistema nervioso (neurona, encéfalo, actos voluntarios y reflejos), el sistema endocrino (hormonas) y los órganos de los sentidos. El sistema locomotor (huesos y músculos). La función de reproducción: los aparatos reproductores y los cambios de la adolescencia. La salud integral, la prevención (vacunas, higiene), la salud sexual y reproductiva responsable y la prevención de adicciones.',
 2, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','2°',3,
 'La ecología y la dinámica de los ecosistemas',
 'Profundización en la ecología. Los componentes del ecosistema y las relaciones entre los seres vivos (intraespecíficas e interespecíficas: depredación, competencia, simbiosis). Las cadenas y redes tróficas y las pirámides ecológicas. El flujo de energía y los ciclos biogeoquímicos (agua, carbono, nitrógeno). La sucesión ecológica. El impacto humano sobre los ecosistemas y la pérdida de equilibrio.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','2°',3,
 'Geografía humana y económica del mundo',
 'La población mundial: distribución, crecimiento, densidad y movimientos migratorios. La urbanización y las grandes ciudades. Las actividades económicas: sectores primario, secundario y terciario. El comercio mundial y la globalización. El desarrollo desigual: países desarrollados y en desarrollo. Los problemas socioambientales globales (pobreza, cambio climático). El lugar de Bolivia y América Latina en el mundo.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La máquina de la vida: nutrición"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='Anatomía y fisiología humana I: la nutrición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Seguimos el camino de un bocado de comida: desde que lo masticamos hasta que la energía llega a cada célula. Los estudiantes se preguntan cómo se transforma el alimento, cómo llega el oxígeno a la sangre y cómo se eliminan los desechos. Recuperan la nutrición de los seres vivos vista en 1° y la aplican ahora a su propio cuerpo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la función de NUTRICIÓN y los cuatro sistemas que la realizan: el DIGESTIVO (digestión y absorción), el RESPIRATORIO (intercambio de gases), el CIRCULATORIO (corazón, sangre, vasos y transporte) y el EXCRETOR (riñones y eliminación de desechos). Explicamos cómo los cuatro sistemas se RELACIONAN para llevar nutrientes y oxígeno a cada célula, y los hábitos para una nutrición saludable. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema o maqueta del recorrido de los nutrientes y el oxígeno por los sistemas digestivo, respiratorio, circulatorio y excretor, mostrando cómo se relacionan. Analizan hábitos saludables y dañinos (alimentación, sedentarismo, tabaco) y elaboran recomendaciones de autocuidado para la adolescencia, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la nutrición y los sistemas del cuerpo? ¿Cómo lo aprendí? ¿Por qué los cuatro sistemas deben trabajar juntos? ¿Qué hábitos cuidan mi cuerpo y cuáles lo dañan? ¿Qué voy a mejorar en mi autocuidado? Valoramos el conocimiento del cuerpo como base para cuidar nuestra salud y la de la comunidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento del cuerpo para el autocuidado y asume hábitos saludables de alimentación y actividad física.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los sistemas digestivo, respiratorio, circulatorio y excretor y su relación en la función de nutrición.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el recorrido de los nutrientes y el oxígeno por los sistemas del cuerpo y formula recomendaciones de autocuidado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La máquina de la vida: nutrición',
    'Estudio de los sistemas digestivo, respiratorio, circulatorio y excretor con una maqueta del recorrido de los nutrientes y el autocuidado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Sentir, pensar y crecer: relación y reproducción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='Anatomía y fisiología humana II: relación, reproducción y salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de experiencias cercanas: por qué retiramos la mano del fuego sin pensar, cómo el cuerpo cambia en la adolescencia, cómo nos afectan las emociones. Los estudiantes conversan con respeto sobre los cambios que viven y se preguntan qué sistemas del cuerpo los controlan. Descubren las funciones de relación y reproducción y la importancia de cuidarse. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la función de RELACIÓN: el sistema NERVIOSO (neurona, encéfalo, actos voluntarios y reflejos), el sistema ENDOCRINO (hormonas) y los órganos de los SENTIDOS, y el sistema LOCOMOTOR (huesos y músculos). Estudiamos la función de REPRODUCCIÓN: los aparatos reproductores y los cambios de la adolescencia. Abordamos la SALUD integral, la prevención (vacunas, higiene), la salud sexual y reproductiva responsable y la prevención de adicciones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del arco reflejo o del sistema nervioso y un cuadro de los cambios físicos y emocionales de la adolescencia. En grupos, preparan una campaña de salud para adolescentes (autocuidado, prevención de adicciones, salud sexual y reproductiva responsable con información veraz) y la comparten con respeto en el curso o la escuela. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones de relación y reproducción y la salud? ¿Cómo lo aprendí? ¿Por qué es importante conocer y cuidar mi cuerpo en la adolescencia? ¿Cómo tomo decisiones responsables sobre mi salud? ¿Por qué debo informarme con fuentes confiables? Valoramos el autocuidado, el respeto al propio cuerpo y al de los demás y la salud como derecho. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el autocuidado, el respeto al propio cuerpo y al de los demás y decisiones responsables sobre la salud en la adolescencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los sistemas nervioso, endocrino, locomotor y reproductor, los cambios de la adolescencia y la salud integral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Explica las funciones de relación y reproducción y elabora una campaña de salud y autocuidado para la adolescencia con información veraz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sentir, pensar y crecer: relación y reproducción',
    'Estudio de los sistemas nervioso, endocrino, locomotor y reproductor con una campaña de salud y autocuidado para la adolescencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El equilibrio de la naturaleza"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='La ecología y la dinámica de los ecosistemas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un ecosistema cercano (un río, un bosque, un campo de cultivo) y nos preguntamos quién come a quién, de dónde viene la energía y qué pasaría si desapareciera una especie. Los estudiantes recuperan las cadenas tróficas de 1° y profundizan en las relaciones entre los seres vivos y en cómo el ser humano altera ese equilibrio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Profundizamos la ECOLOGÍA: los componentes del ecosistema y las RELACIONES entre los seres vivos (intra e interespecíficas: depredación, competencia, simbiosis). Estudiamos las CADENAS y REDES tróficas y las PIRÁMIDES ecológicas, el FLUJO DE ENERGÍA y los CICLOS biogeoquímicos (agua, carbono, nitrógeno) y la SUCESIÓN ecológica. Analizamos el IMPACTO HUMANO sobre los ecosistemas y la pérdida de equilibrio. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen una red trófica y una pirámide ecológica de un ecosistema boliviano y representan un ciclo biogeoquímico (el del agua o el del carbono). Analizan un caso de alteración de un ecosistema de su región (contaminación, deforestación) prediciendo sus consecuencias y proponen acciones de restauración, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ecología y el equilibrio de los ecosistemas? ¿Cómo lo aprendí? ¿Por qué la desaparición de una especie afecta a todo el ecosistema? ¿Cómo altera el ser humano el equilibrio natural? ¿Qué puedo hacer para protegerlo? Valoramos el equilibrio de la naturaleza y asumimos el compromiso de cuidar la vida en comunidad con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el equilibrio de los ecosistemas y asume compromisos de cuidado de la vida en convivencia con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las relaciones entre los seres vivos, las redes tróficas, los ciclos biogeoquímicos y el impacto humano en los ecosistemas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye redes tróficas y ciclos biogeoquímicos, analiza alteraciones de un ecosistema y propone acciones de restauración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El equilibrio de la naturaleza',
    'Estudio de la dinámica de los ecosistemas (redes tróficas, ciclos e impacto humano) con el análisis de un ecosistema boliviano y acciones de restauración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El mundo y su gente"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=3 AND titulo='Geografía humana y económica del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de objetos cotidianos (un celular, una prenda de ropa) y rastreamos de qué países vienen. Los estudiantes observan mapas de población mundial y notan que la gente no se distribuye de forma pareja y que hay países muy ricos y otros muy pobres. Recuperan la geografía humana de Bolivia de 1° y amplían la mirada al mundo y su economía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA HUMANA y ECONÓMICA: la POBLACIÓN mundial (distribución, crecimiento, densidad, MIGRACIONES) y la URBANIZACIÓN. Estudiamos las ACTIVIDADES ECONÓMICAS (sectores primario, secundario y terciario), el COMERCIO mundial y la GLOBALIZACIÓN, y el DESARROLLO DESIGUAL (países desarrollados y en desarrollo). Analizamos los problemas socioambientales globales y el lugar de Bolivia y América Latina en el mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes interpretan mapas y gráficos de población y desarrollo mundial y elaboran un cuadro comparativo entre un país desarrollado y uno en desarrollo (indicadores, economía, calidad de vida). Analizan cómo la globalización afecta a Bolivia y proponen, con sentido crítico, ideas para un desarrollo más justo y sostenible, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía humana y económica del mundo? ¿Cómo lo aprendí? ¿Por qué existe tanta desigualdad entre los países? ¿Cómo nos afecta la globalización a los bolivianos? ¿Qué papel queremos que tenga Bolivia en el mundo? Valoramos una mirada crítica y solidaria sobre el mundo y el compromiso con un desarrollo justo y sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume una mirada crítica y solidaria sobre la desigualdad mundial y se compromete con un desarrollo justo y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la población mundial, las actividades económicas, la globalización y el desarrollo desigual y el lugar de Bolivia en el mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta mapas y datos de población y desarrollo, compara países y analiza críticamente los efectos de la globalización en Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo y su gente',
    'Estudio de la geografía humana y económica del mundo con la comparación de países y el análisis crítico de la globalización en Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '2°' AND c.trimestre = 3;


-- ─────────── iteracion-3ab-secundaria-fisica-2grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ab — Secundaria · Física · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec (panorama cualitativo) → CINEMÁTICA cuantitativa:
--   magnitudes y vectores, MRU, MRUV y caída libre. Aprovecha el álgebra
--   y las ecuaciones de Matemática 2°.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','2°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las magnitudes vectoriales y la cinemática del movimiento rectilíneo uniforme, uniformemente variado y la caída libre, a través de la experimentación y la resolución de problemas, para comprender y describir cuantitativamente los fenómenos del entorno.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en vectores y cinemática cuantitativa. Verbo: Desarrollamos.'),
('Secundaria','Física','2°',1,1,
 'Investigamos el movimiento de los cuerpos aplicando los vectores y las ecuaciones del MRU, el MRUV y la caída libre, mediante experimentos y la interpretación de gráficas, para fortalecer el método científico y relacionar la física con la tecnología y la vida productiva.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y resolución de problemas. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','2°',1,
 'Magnitudes físicas y vectores',
 'Repaso de las magnitudes físicas y el Sistema Internacional. Magnitudes escalares y vectoriales. El vector: módulo, dirección y sentido. Representación gráfica de vectores. Operaciones con vectores: suma (método del polígono y del paralelogramo) y diferencia. Componentes rectangulares de un vector (introducción con el triángulo rectángulo). Aplicación de los vectores a la descripción de desplazamientos y fuerzas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',1,
 'El movimiento rectilíneo uniforme (MRU)',
 'El movimiento y el sistema de referencia. Posición, desplazamiento, distancia y trayectoria. La velocidad como magnitud vectorial. El movimiento rectilíneo uniforme (MRU): velocidad constante. Las ecuaciones del MRU (x = x₀ + v·t). Las gráficas posición-tiempo y velocidad-tiempo y su interpretación. Resolución de problemas de encuentro y alcance del contexto (transporte).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',1,
 'El movimiento rectilíneo uniformemente variado (MRUV)',
 'La aceleración como cambio de la velocidad en el tiempo. El movimiento rectilíneo uniformemente variado (MRUV): aceleración constante. Las ecuaciones del MRUV (v = v₀ + a·t; x = x₀ + v₀·t + ½a·t²). Las gráficas del MRUV. El movimiento acelerado y retardado. Resolución de problemas (frenado de vehículos, arranque). La relación de la cinemática con la seguridad vial.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',1,
 'La caída libre y el lanzamiento vertical',
 'La caída libre como MRUV con aceleración de la gravedad (g ≈ 9,8 m/s²). La independencia de la masa en la caída (en el vacío). Las ecuaciones de la caída libre y del lanzamiento vertical hacia arriba. La altura máxima y el tiempo de vuelo. La resistencia del aire (noción). Resolución de problemas y experiencias de caída de cuerpos del entorno.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Medir y representar: magnitudes y vectores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='Magnitudes físicas y vectores';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comparamos instrucciones: "camina 5 metros" frente a "camina 5 metros hacia el norte". Los estudiantes notan que algunas cantidades necesitan una dirección para tener sentido. Empujamos un objeto desde dos direcciones distintas y observamos el resultado. Recuperan las magnitudes y la medición de 1° y descubren que hay magnitudes escalares y vectoriales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las MAGNITUDES ESCALARES (solo valor) y VECTORIALES (valor, dirección y sentido). Definimos el VECTOR: módulo, dirección y sentido, y su representación gráfica. Estudiamos las OPERACIONES: SUMA de vectores (método del polígono y del paralelogramo) y diferencia, y las COMPONENTES RECTANGULARES con el triángulo rectángulo (apoyándonos en Pitágoras de Matemática). Aplicamos los vectores a desplazamientos y fuerzas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven ejercicios de suma y resta de vectores de forma gráfica y calculan el módulo de un vector a partir de sus componentes. Representan a escala desplazamientos reales (un recorrido por el patio con cambios de dirección) y determinan el desplazamiento resultante. Presentan sus diagramas vectoriales explicando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las magnitudes y los vectores? ¿Cómo lo aprendí? ¿Por qué algunas cantidades necesitan dirección y sentido? ¿Cómo me ayuda la matemática (Pitágoras, triángulos) a trabajar con vectores? ¿Dónde veo vectores en la vida real? Valoramos la precisión y el lenguaje matemático de la física para describir el mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra precisión y rigor científico y valora el lenguaje matemático de la física para describir los fenómenos del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la diferencia entre magnitudes escalares y vectoriales y las operaciones y componentes de los vectores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Representa y opera con vectores de forma gráfica, calcula el módulo a partir de las componentes y modela desplazamientos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir y representar: magnitudes y vectores',
    'Estudio de las magnitudes vectoriales y las operaciones con vectores con la representación a escala de desplazamientos reales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "A velocidad constante: el MRU"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='El movimiento rectilíneo uniforme (MRU)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Medimos con cronómetro y cinta el tiempo que tarda un compañero en caminar a paso constante por el patio en tramos iguales. Los estudiantes registran datos y observan que en tiempos iguales recorre distancias iguales. Recuperan la noción de velocidad de 1° y descubren cómo describir matemáticamente un movimiento a velocidad constante. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el SISTEMA DE REFERENCIA y las magnitudes del movimiento (posición, DESPLAZAMIENTO, distancia, trayectoria). Definimos la VELOCIDAD como magnitud vectorial y el MOVIMIENTO RECTILÍNEO UNIFORME (MRU) de velocidad constante, con su ECUACIÓN (x = x₀ + v·t). Estudiamos e interpretamos las GRÁFICAS posición-tiempo y velocidad-tiempo. Planteamos problemas de encuentro y alcance. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen la gráfica posición-tiempo con los datos medidos y calculan la velocidad a partir de su pendiente. Resuelven problemas de MRU del contexto (dos vehículos que se encuentran o uno que alcanza a otro) usando las ecuaciones, y verifican con las gráficas. Presentan sus soluciones relacionando la fórmula con la gráfica. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el MRU? ¿Cómo lo aprendí? ¿Qué relación hay entre la fórmula y la gráfica del movimiento? ¿Cómo me sirve esto para entender el transporte y los viajes? ¿Qué cuidé al medir para que mis datos fueran confiables? Valoramos la física como herramienta para describir y predecir el movimiento de la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor en la medición y el registro de datos y valora la física para describir y predecir el movimiento cotidiano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las magnitudes del movimiento, el MRU, su ecuación y la interpretación de las gráficas posición-tiempo y velocidad-tiempo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Mide y grafica un movimiento, calcula la velocidad desde la pendiente y resuelve problemas de encuentro y alcance con las ecuaciones del MRU.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'A velocidad constante: el MRU',
    'Estudio del movimiento rectilíneo uniforme con la medición, el graficado y la resolución de problemas de encuentro y alcance.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cuando la velocidad cambia: el MRUV"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='El movimiento rectilíneo uniformemente variado (MRUV)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos un objeto que se desliza por una rampa o un vehículo que arranca y frena. Los estudiantes notan que la velocidad no es constante: aumenta o disminuye. Cronometran un móvil en una rampa y ven que recorre distancias cada vez mayores en tiempos iguales. Descubren la aceleración y la necesidad de describir el movimiento que cambia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos la ACELERACIÓN como el cambio de la velocidad en el tiempo y el MOVIMIENTO RECTILÍNEO UNIFORMEMENTE VARIADO (MRUV) de aceleración constante. Establecemos sus ECUACIONES (v = v₀ + a·t; x = x₀ + v₀·t + ½a·t²) y la interpretación de sus GRÁFICAS. Distinguimos el movimiento acelerado del retardado y aplicamos el MRUV al frenado y al arranque, relacionándolo con la SEGURIDAD VIAL. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de MRUV (un auto que frena hasta detenerse, un móvil que acelera) calculando aceleración, velocidad, tiempo o distancia con las ecuaciones. Analizan la distancia de frenado a distintas velocidades y elaboran una conclusión sobre la seguridad vial (por qué la velocidad excesiva es peligrosa), que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el MRUV y la aceleración? ¿Cómo lo aprendí? ¿Por qué un auto rápido necesita mucha más distancia para frenar? ¿Cómo se relaciona la física con la seguridad vial y el cuidado de la vida? ¿Qué ecuación me costó más aplicar? Valoramos la física como conocimiento útil para prevenir accidentes y cuidar la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física para prevenir accidentes y cuidar la vida y asume actitudes responsables frente a la seguridad vial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la aceleración, el MRUV, sus ecuaciones y sus gráficas y la diferencia entre movimiento acelerado y retardado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de MRUV con las ecuaciones y analiza la distancia de frenado relacionándola con la seguridad vial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuando la velocidad cambia: el MRUV',
    'Estudio del movimiento uniformemente variado y la aceleración con problemas de frenado y arranque y la seguridad vial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física de la caída"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=1 AND titulo='La caída libre y el lanzamiento vertical';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Dejamos caer al mismo tiempo una hoja extendida y una hoja arrugada, y luego dos objetos pesados distintos. Los estudiantes predicen y observan qué cae primero y se sorprenden con los resultados. Conversan sobre el papel del aire y se preguntan si todos los cuerpos caen igual. Descubren la caída libre como un caso especial de movimiento acelerado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CAÍDA LIBRE como un MRUV con la aceleración de la GRAVEDAD (g ≈ 9,8 m/s²) y la INDEPENDENCIA DE LA MASA en el vacío. Adaptamos las ecuaciones del MRUV a la caída libre y al LANZAMIENTO VERTICAL hacia arriba, y estudiamos la ALTURA MÁXIMA y el TIEMPO DE VUELO. Analizamos el papel de la RESISTENCIA DEL AIRE para explicar lo observado en la práctica. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de caída libre y lanzamiento vertical (tiempo de caída, velocidad de llegada, altura máxima) con las ecuaciones. Realizan una experiencia para estimar la altura de un objeto a partir del tiempo de caída y comparan el resultado teórico con el medido, discutiendo las diferencias por la resistencia del aire. Presentan su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la caída libre? ¿Cómo lo aprendí? ¿Por qué en el vacío todos los cuerpos caen igual sin importar su masa? ¿Qué papel juega el aire? ¿Cómo me ayudó comparar la teoría con el experimento? Valoramos la actitud científica de poner a prueba nuestras ideas con la observación y la medición. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra actitud científica al contrastar sus ideas con la observación y la medición y valora la honestidad en el reporte de datos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la caída libre como MRUV con aceleración de la gravedad, la independencia de la masa y el lanzamiento vertical.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de caída libre y lanzamiento vertical y compara los resultados teóricos con los medidos en un experimento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física de la caída',
    'Estudio de la caída libre y el lanzamiento vertical con la resolución de problemas y un experimento de estimación de alturas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '2°' AND c.trimestre = 1;


-- ─────────── iteracion-3ac-secundaria-fisica-2grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ac — Secundaria · Física · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1 (cinemática) → DINÁMICA y ESTÁTICA: las leyes
--   de Newton, la aplicación de fuerzas, el equilibrio y el momento de una
--   fuerza, y el trabajo, la potencia y la energía mecánica.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','2°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las leyes de Newton, las fuerzas, el equilibrio y el momento de una fuerza y la energía mecánica, a través de la experimentación y la resolución de problemas, para comprender las causas del movimiento y su aplicación en la tecnología y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en dinámica, estática y energía mecánica. Verbo: Desarrollamos.'),
('Secundaria','Física','2°',2,1,
 'Investigamos las causas del movimiento aplicando las leyes de Newton, los diagramas de fuerzas, el momento de una fuerza y la conservación de la energía mecánica, mediante experimentos, para relacionar la física con las máquinas, la tecnología y la vida productiva.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','2°',2,
 'Las leyes de Newton',
 'La dinámica como estudio de las causas del movimiento. La primera ley de Newton (inercia). La segunda ley de Newton: la relación entre fuerza, masa y aceleración (F = m·a) y su unidad (newton). La tercera ley de Newton (acción y reacción). La masa como medida de la inercia. Aplicación de las leyes de Newton a situaciones del entorno (transporte, deporte, caídas).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',2,
 'Fuerzas y diagramas de cuerpo libre',
 'Las fuerzas que actúan sobre un cuerpo: peso, normal, fricción o rozamiento y tensión. El diagrama de cuerpo libre. La fuerza neta o resultante. La aplicación de la segunda ley de Newton al cálculo de la aceleración de un cuerpo. El rozamiento y su efecto en el movimiento. Resolución de problemas de cuerpos sobre superficies y planos del contexto productivo.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',2,
 'El equilibrio y el momento de una fuerza',
 'La estática y el equilibrio de los cuerpos. Las condiciones de equilibrio. El momento o torque de una fuerza (M = F·d) y su efecto de rotación. La palanca y la ley de la palanca como aplicación del momento. El centro de gravedad y la estabilidad. Las aplicaciones del equilibrio en construcciones, herramientas y máquinas del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','2°',2,
 'Trabajo, potencia y energía mecánica',
 'El trabajo mecánico (W = F·d) y su unidad (joule). La potencia (P = W/t) y su unidad (watt). La energía mecánica: energía cinética (½m·v²) y energía potencial gravitatoria (m·g·h). El teorema del trabajo y la energía. La conservación de la energía mecánica. Aplicaciones a máquinas, caídas y movimientos del contexto y el uso eficiente de la energía.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las leyes que gobiernan el movimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='Las leyes de Newton';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Experimentamos: tiramos bruscamente de un papel bajo un objeto, empujamos cuerpos de distinta masa con la misma fuerza y observamos cómo al saltar nos impulsamos contra el suelo. Los estudiantes conversan sobre por qué un cuerpo en reposo tiende a seguir en reposo y por qué cuesta más mover lo más pesado. Recuperan las fuerzas de 1° y buscan las leyes que rigen el movimiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las TRES LEYES DE NEWTON: la PRIMERA (INERCIA), la SEGUNDA (F = m·a, con su unidad el NEWTON) que relaciona fuerza, masa y aceleración, y la TERCERA (ACCIÓN y REACCIÓN). Explicamos la MASA como medida de la inercia y aplicamos cada ley a situaciones del entorno (el cinturón de seguridad, empujar un carro, el retroceso de un arma o el impulso al caminar). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la segunda ley (calcular fuerza, masa o aceleración) y explican situaciones cotidianas identificando qué ley de Newton interviene. En grupos, diseñan una demostración sencilla (un globo-cohete para la tercera ley, un experimento de inercia) y la presentan explicando la ley que ilustra. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de Newton? ¿Cómo lo aprendí? ¿Cómo explican estas leyes lo que veo cada día? ¿Por qué el cinturón de seguridad se relaciona con la inercia? ¿Qué ley me costó más comprender? Valoramos el poder de la física para explicar con pocas leyes una enorme variedad de fenómenos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el poder explicativo de las leyes físicas y asume una actitud científica de curiosidad y argumentación con evidencias.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las tres leyes de Newton, la relación F = m·a y la masa como medida de la inercia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la segunda ley de Newton y explica fenómenos cotidianos identificando la ley que interviene.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las leyes que gobiernan el movimiento',
    'Estudio de las tres leyes de Newton con la resolución de problemas y demostraciones experimentales de cada ley.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las fuerzas en acción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='Fuerzas y diagramas de cuerpo libre';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Arrastramos una caja por el piso y sobre una rampa, primero rugosa y luego más lisa. Los estudiantes sienten que cuesta distinto y enumeran las fuerzas que actúan: la que aplican, el peso, el piso que sostiene, el rozamiento. Recuperan los vectores de la cinemática y descubren la necesidad de "dibujar" todas las fuerzas sobre un cuerpo para analizarlo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las FUERZAS sobre un cuerpo: PESO, NORMAL, FRICCIÓN o rozamiento y TENSIÓN. Aprendemos a trazar el DIAGRAMA DE CUERPO LIBRE y a calcular la FUERZA NETA o resultante. Aplicamos la SEGUNDA LEY DE NEWTON para hallar la aceleración de un cuerpo a partir de la fuerza neta, y estudiamos el efecto del ROZAMIENTO en el movimiento. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes trazan diagramas de cuerpo libre de distintas situaciones (un cuerpo arrastrado, un objeto colgado, un cuerpo en un plano) y calculan la fuerza neta y la aceleración. Investigan cómo el rozamiento ayuda (caminar, frenar) o estorba (desgaste) y proponen ejemplos del contexto productivo, presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fuerzas y los diagramas de cuerpo libre? ¿Cómo lo aprendí? ¿Por qué dibujar las fuerzas ayuda a entender y calcular el movimiento? ¿El rozamiento es siempre un estorbo? ¿Dónde veo estas fuerzas en el trabajo y la producción? Valoramos el análisis ordenado y sistemático como método para resolver problemas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra orden y método en el análisis de las fuerzas y valora el procedimiento sistemático para resolver problemas físicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las fuerzas peso, normal, fricción y tensión, el diagrama de cuerpo libre y la fuerza neta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Traza diagramas de cuerpo libre, calcula la fuerza neta y la aceleración y analiza el efecto del rozamiento en el contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las fuerzas en acción',
    'Estudio de las fuerzas y los diagramas de cuerpo libre con el cálculo de la fuerza neta y el análisis del rozamiento.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El arte del equilibrio y la palanca"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='El equilibrio y el momento de una fuerza';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Jugamos con un subibaja o una regla apoyada en un lápiz, equilibrando objetos de distinto peso a distintas distancias. Los estudiantes descubren que un objeto liviano lejos del apoyo puede equilibrar a uno pesado cerca. Recuperan la palanca vista en 1° y se preguntan qué hace girar a un cuerpo. Descubren el momento de una fuerza. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la ESTÁTICA y las CONDICIONES DE EQUILIBRIO. Definimos el MOMENTO o TORQUE de una fuerza (M = F·d) y su efecto de ROTACIÓN. Estudiamos la LEY DE LA PALANCA como aplicación del equilibrio de momentos, y el CENTRO DE GRAVEDAD y la ESTABILIDAD. Relacionamos todo con construcciones, herramientas y máquinas (balanzas, grúas, tijeras) del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de equilibrio de palancas calculando fuerzas o distancias con la ley de la palanca, y construyen una balanza o un móvil equilibrado verificando el equilibrio de momentos. Analizan herramientas cotidianas (carretilla, pinza, balanza) identificando el apoyo, la fuerza y la resistencia, y presentan sus modelos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio y el momento de una fuerza? ¿Cómo lo aprendí? ¿Por qué la distancia al apoyo es tan importante como la fuerza? ¿Cómo aplican esto las herramientas y las construcciones? ¿Dónde veo el equilibrio en la vida y en la naturaleza? Valoramos la física como base del diseño de herramientas y máquinas que facilitan el trabajo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física como base del diseño de herramientas y máquinas y demuestra precisión y creatividad en la construcción de modelos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las condiciones de equilibrio, el momento de una fuerza, la ley de la palanca y el centro de gravedad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de equilibrio con la ley de la palanca, construye un modelo equilibrado y analiza herramientas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte del equilibrio y la palanca',
    'Estudio del equilibrio y el momento de una fuerza con la construcción de una balanza y el análisis de herramientas del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Trabajo, energía y potencia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='Trabajo, potencia y energía mecánica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comparamos subir una carga por una escalera rápido o despacio, y dejar caer un objeto desde distintas alturas observando el "golpe" que produce. Los estudiantes notan que mover cosas "cuesta" y que un cuerpo en altura o en movimiento puede producir efectos. Recuperan el trabajo y la energía de 1° y los abordan ahora de forma cuantitativa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el TRABAJO mecánico (W = F·d, en JOULE) y la POTENCIA (P = W/t, en WATT). Definimos la ENERGÍA MECÁNICA: la energía CINÉTICA (½m·v²) y la POTENCIAL gravitatoria (m·g·h). Enunciamos el TEOREMA DEL TRABAJO Y LA ENERGÍA y la CONSERVACIÓN de la energía mecánica, y los aplicamos a caídas, péndulos y máquinas, vinculándolos con el uso eficiente de la energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas calculando trabajo, potencia, energía cinética y potencial, y aplican la conservación de la energía a un cuerpo que cae o a un péndulo (transformación de potencial en cinética). Realizan una experiencia (medir la potencia al subir una escalera) y la calculan, presentando sus resultados y reflexionando sobre el ahorro de energía. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo, la potencia y la energía mecánica? ¿Cómo lo aprendí? ¿Cómo se transforma la energía sin perderse? ¿Por qué importa el uso eficiente de la energía? ¿Cómo calculé mi propia potencia y qué significó? Valoramos la conservación de la energía como principio fundamental y el ahorro energético como responsabilidad con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la conservación de la energía y asume el ahorro energético como responsabilidad con la comunidad y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo, la potencia, la energía cinética y potencial y el principio de conservación de la energía mecánica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Calcula trabajo, potencia y energía y aplica la conservación de la energía mecánica a caídas, péndulos y experiencias del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Trabajo, energía y potencia',
    'Estudio cuantitativo del trabajo, la potencia y la energía mecánica con la conservación de la energía y una medición de potencia propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '2°' AND c.trimestre = 2;


-- ─────────── iteracion-3ad-secundaria-fisica-2grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ad — Secundaria · Física · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: la hidrostática (presión, Pascal, Arquímedes), el calor
--   y la calorimetría, las ondas, el sonido y la luz, y la electricidad y
--   los circuitos (Ley de Ohm).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','2°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la hidrostática, el calor y la calorimetría, las ondas, el sonido y la luz y la electricidad y los circuitos, a través de la experimentación y la resolución de problemas, para comprender los fenómenos físicos y su aplicación responsable en la tecnología.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en fluidos, calor, ondas y electricidad. Verbo: Desarrollamos.'),
('Secundaria','Física','2°',3,1,
 'Investigamos la presión en los fluidos, el intercambio de calor, los fenómenos ondulatorios y los circuitos eléctricos, mediante experimentos y montajes sencillos, para relacionar la física con la tecnología, el ahorro de energía y el cuidado del entorno.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','2°',3,
 'La hidrostática: presión y flotación',
 'La presión (P = F/A) y su unidad (pascal). La presión en los sólidos. La presión hidrostática en los líquidos y su dependencia de la profundidad. La presión atmosférica. El principio de Pascal y sus aplicaciones (prensa hidráulica, frenos). El principio de Arquímedes y el empuje: la flotación de los cuerpos. Resolución de problemas y experiencias de presión y flotación del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',3,
 'El calor y la calorimetría',
 'La diferencia entre calor y temperatura y las escalas termométricas (Celsius y Kelvin). El calor como energía en tránsito. El calor específico y la ecuación de la calorimetría (Q = m·c·ΔT). El equilibrio térmico. Los cambios de estado y el calor latente. La dilatación de sólidos, líquidos y gases. Aplicaciones: cocción, conservación de alimentos y aprovechamiento térmico en el contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',3,
 'Ondas, sonido y luz',
 'El movimiento ondulatorio: la onda y sus elementos (cresta, valle, amplitud, longitud de onda, frecuencia, período). Ondas mecánicas y electromagnéticas. La ecuación de la onda (v = λ·f). El sonido como onda mecánica: sus cualidades (intensidad, tono, timbre) y la contaminación acústica. La luz como onda electromagnética: reflexión y refracción (profundización). Aplicaciones del estudio de las ondas.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',3,
 'La electricidad y los circuitos',
 'La carga eléctrica y la corriente eléctrica. Las magnitudes eléctricas: voltaje (V), intensidad de corriente (I) y resistencia (R) con sus unidades. La Ley de Ohm (V = I·R) y su aplicación. Los circuitos en serie y en paralelo y sus características. La potencia eléctrica (P = V·I) y el consumo de energía. El uso seguro y eficiente de la electricidad y el ahorro de energía en el hogar.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La fuerza de los fluidos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='La hidrostática: presión y flotación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Experimentamos: hundimos la mano a distintas profundidades en un balde, observamos un objeto que flota y otro que se hunde, y perforamos una botella a distintas alturas para ver con qué fuerza sale el agua. Los estudiantes notan que el líquido "empuja" y que la presión cambia con la profundidad. Recuperan la densidad de 1° y descubren la hidrostática. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la PRESIÓN (P = F/A, en PASCAL), la presión en los SÓLIDOS y la presión HIDROSTÁTICA en los líquidos (que aumenta con la profundidad), y la presión ATMOSFÉRICA. Estudiamos el PRINCIPIO DE PASCAL y sus aplicaciones (prensa hidráulica, frenos) y el PRINCIPIO DE ARQUÍMEDES y el EMPUJE que explica la FLOTACIÓN de los cuerpos según su densidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de presión y de empuje y predicen si un cuerpo flotará comparando densidades. Realizan una experiencia (un "ludión" o barquito de plastilina) que demuestre la flotación y el principio de Arquímedes, explican por qué un barco de metal flota y presentan sus conclusiones relacionándolas con embarcaciones y la vida del lago. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la presión y la flotación? ¿Cómo lo aprendí? ¿Por qué un barco de metal flota y un clavo se hunde? ¿Cómo aprovechamos la presión de los fluidos en la tecnología (frenos, prensas)? ¿Dónde veo la hidrostática en mi entorno? Valoramos la física para comprender y aprovechar los fluidos en la vida y la producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad experimental y valora la física de los fluidos para comprender y aprovechar fenómenos de la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la presión, la presión hidrostática y atmosférica y los principios de Pascal y de Arquímedes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de presión y empuje, predice la flotación comparando densidades y demuestra el principio de Arquímedes con un experimento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza de los fluidos',
    'Estudio de la hidrostática (presión, Pascal y Arquímedes) con problemas y un experimento de flotación del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El calor y sus transformaciones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='El calor y la calorimetría';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Mezclamos agua caliente con agua fría y medimos la temperatura final con un termómetro; calentamos la misma cantidad de agua y de aceite y vemos cuál sube más rápido de temperatura. Los estudiantes observan el equilibrio térmico y notan que distintos materiales "guardan" el calor de manera diferente. Recuperan calor y temperatura de 1° y los cuantifican. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Distinguimos CALOR y TEMPERATURA y las escalas CELSIUS y KELVIN. Definimos el CALOR como energía en tránsito, el CALOR ESPECÍFICO y la ECUACIÓN DE LA CALORIMETRÍA (Q = m·c·ΔT) y el EQUILIBRIO TÉRMICO. Estudiamos los CAMBIOS DE ESTADO y el CALOR LATENTE y la DILATACIÓN de sólidos, líquidos y gases. Aplicamos todo a la cocción, la conservación de alimentos y el aprovechamiento térmico. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de calorimetría (calcular el calor para cambiar la temperatura de una masa, o la temperatura de equilibrio de una mezcla). Realizan una experiencia (medir cuánto se enfría el agua en distintos recipientes) y relacionan los resultados con el calor específico y el aislamiento, proponiendo un diseño de conservación de calor o frío que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el calor y la calorimetría? ¿Cómo lo aprendí? ¿Por qué el agua tarda más en calentarse que el aceite? ¿Cómo aprovecho el calor de manera eficiente al cocinar o conservar alimentos? ¿Qué relación hay con el ahorro de energía? Valoramos el conocimiento del calor para mejorar la vida cotidiana y usar la energía de forma responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el conocimiento del calor para mejorar la vida cotidiana y asume el uso responsable y eficiente de la energía térmica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la diferencia entre calor y temperatura, el calor específico, la calorimetría, los cambios de estado y la dilatación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de calorimetría, mide intercambios de calor y propone diseños de conservación térmica del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El calor y sus transformaciones',
    'Estudio cuantitativo del calor y la calorimetría con problemas y una experiencia de conservación térmica del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El mundo de las ondas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='Ondas, sonido y luz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Sacudimos una cuerda y lanzamos una piedra al agua para ver cómo se propagan las perturbaciones; hacemos vibrar una regla y escuchamos sonidos agudos y graves. Los estudiantes observan que algo se transmite sin que la materia viaje y relacionan el sonido con la vibración. Recuperan el sonido y la luz de 1° y descubren un patrón común: las ondas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO ONDULATORIO y los ELEMENTOS de la onda (cresta, valle, AMPLITUD, LONGITUD DE ONDA, FRECUENCIA, período). Distinguimos ondas MECÁNICAS y ELECTROMAGNÉTICAS y establecemos la ECUACIÓN de la onda (v = λ·f). Estudiamos el SONIDO como onda mecánica (intensidad, tono, timbre, contaminación acústica) y la LUZ como onda electromagnética (reflexión y refracción en profundidad). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la ecuación de la onda (relacionar velocidad, frecuencia y longitud de onda) y construyen un instrumento sencillo (un cordófono o una flauta de pan) variando el tono. Investigan una aplicación de las ondas (ecografía, radio, fibra óptica) y elaboran una ficha que presentan, relacionando las ondas con la tecnología. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ondas, el sonido y la luz? ¿Cómo lo aprendí? ¿Qué tienen en común el sonido, la luz y las olas del agua? ¿Cómo se aprovechan las ondas en la tecnología que uso? ¿Por qué debo cuidar mi oído de la contaminación acústica? Valoramos la física de las ondas como base de las comunicaciones y la tecnología moderna. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de las ondas como base de las comunicaciones y asume el cuidado del oído frente a la contaminación acústica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento ondulatorio, los elementos de la onda, la ecuación v = λ·f y la naturaleza del sonido y la luz.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la ecuación de la onda, construye un instrumento sonoro e investiga aplicaciones tecnológicas de las ondas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo de las ondas',
    'Estudio de las ondas, el sonido y la luz con la ecuación de la onda y la construcción de un instrumento sonoro.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Circuitos: la electricidad en acción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=3 AND titulo='La electricidad y los circuitos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Armamos un circuito simple con una pila, cables y un foco, y probamos qué pasa al agregar otro foco en serie o en paralelo. Los estudiantes observan que el brillo cambia y se preguntan por qué. Recuperan el circuito eléctrico de 1° y descubren la necesidad de medir y relacionar el voltaje, la corriente y la resistencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CARGA y la CORRIENTE eléctrica y las magnitudes: VOLTAJE (V), INTENSIDAD (I) y RESISTENCIA (R) con sus unidades. Establecemos la LEY DE OHM (V = I·R) y su aplicación. Comparamos los circuitos en SERIE y en PARALELO y sus características, y definimos la POTENCIA ELÉCTRICA (P = V·I) y el CONSUMO de energía, vinculándolos con el uso seguro y el ahorro de electricidad en el hogar. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la Ley de Ohm y calculan la potencia y el consumo de aparatos del hogar. Montan un circuito en serie y otro en paralelo y comparan su comportamiento. Analizan una factura de luz o el consumo de los electrodomésticos y elaboran un plan de ahorro de energía para su hogar, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electricidad y los circuitos? ¿Cómo lo aprendí? ¿Cómo se relacionan el voltaje, la corriente y la resistencia? ¿Por qué es importante usar la electricidad con seguridad? ¿Cómo puedo ahorrar energía en mi hogar? Valoramos la electricidad como recurso valioso que debemos usar con seguridad, responsabilidad y conciencia ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Asume el uso seguro y responsable de la electricidad y el ahorro de energía en el hogar con conciencia ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las magnitudes eléctricas, la Ley de Ohm, los circuitos en serie y paralelo y la potencia y el consumo eléctrico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la Ley de Ohm, monta circuitos en serie y paralelo y elabora un plan de ahorro de energía para el hogar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Circuitos: la electricidad en acción',
    'Estudio de la electricidad y los circuitos con la Ley de Ohm, el montaje de circuitos y un plan de ahorro de energía del hogar.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '2°' AND c.trimestre = 3;


-- ─────────── iteracion-3ae-secundaria-quimica-2grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ae — Secundaria · Química · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec (intro cualitativa) → estructura atómica formal:
--   los modelos atómicos, la configuración electrónica, la tabla periódica
--   y las propiedades periódicas, y el enlace químico.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','2°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los modelos atómicos, la configuración electrónica, la tabla periódica y el enlace químico, a través de la observación y la experimentación, para comprender la estructura de la materia y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en estructura atómica, tabla periódica y enlace. Verbo: Desarrollamos.'),
('Secundaria','Química','2°',1,1,
 'Investigamos la estructura del átomo, la distribución de los electrones, la organización de la tabla periódica y la formación de los enlaces químicos, mediante modelos y experimentos, para fortalecer el método científico y relacionar la química con los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y en los recursos de Bolivia. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','2°',1,
 'La estructura del átomo y los modelos atómicos',
 'Repaso de la estructura del átomo (protones, neutrones, electrones; Z y A). La evolución de los modelos atómicos: Dalton, Thomson, Rutherford y Bohr, y el modelo mecánico-cuántico actual (noción). Los niveles de energía. Los iones e isótopos. La masa atómica y la idea de masa atómica promedio. El átomo como base para explicar las propiedades de los elementos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',1,
 'La configuración electrónica',
 'La distribución de los electrones en el átomo. Los niveles y subniveles de energía (s, p, d, f). El principio de construcción (Aufbau) y el orden de llenado. La configuración electrónica de los elementos representativos. Los electrones de valencia y su relación con la posición en la tabla periódica. La regla del octeto (noción) y su relación con la reactividad.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',1,
 'La tabla periódica y las propiedades periódicas',
 'La organización de la tabla periódica: grupos, períodos, bloques. La relación entre la configuración electrónica y la posición en la tabla. Metales, no metales y metaloides. Las propiedades periódicas: radio atómico, energía de ionización, electronegatividad y su variación en grupos y períodos. Los elementos y recursos minerales de Bolivia (litio, estaño, plata, zinc).',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','2°',1,
 'El enlace químico',
 'Por qué se unen los átomos: la estabilidad y la regla del octeto. El enlace iónico (transferencia de electrones, metal + no metal) y los compuestos iónicos. El enlace covalente (compartición de electrones, no metales) simple, doble y triple, y las moléculas. El enlace metálico (noción). La relación entre el tipo de enlace y las propiedades de las sustancias. Aplicaciones del contexto.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El átomo por dentro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='La estructura del átomo y los modelos atómicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Planteamos una pregunta histórica: si nadie ha "visto" un átomo, ¿cómo sabemos cómo es por dentro? Los estudiantes observan imágenes de los distintos modelos atómicos y conversan sobre cómo la ciencia fue cambiando su idea del átomo con nuevas evidencias. Recuperan la estructura atómica de 1° y descubren que el modelo del átomo evolucionó con el tiempo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ESTRUCTURA del átomo (protones, neutrones, electrones; Z y A) y la EVOLUCIÓN de los MODELOS ATÓMICOS: DALTON, THOMSON, RUTHERFORD y BOHR, y el modelo MECÁNICO-CUÁNTICO actual (noción). Estudiamos los NIVELES DE ENERGÍA, los IONES e ISÓTOPOS y la idea de MASA ATÓMICA PROMEDIO. Mostramos cómo cada modelo explicó mejor las evidencias experimentales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes elaboran una línea de tiempo de los modelos atómicos (con el aporte y la limitación de cada uno) y construyen un modelo del átomo de un elemento sencillo identificando protones, neutrones y electrones y calculando Z y A. Presentan sus modelos explicando cómo la ciencia construye el conocimiento corrigiéndose con la evidencia. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el átomo y los modelos atómicos? ¿Cómo lo aprendí? ¿Por qué la ciencia cambia sus modelos con el tiempo? ¿Qué significa que el conocimiento científico se corrige con la evidencia? ¿Cómo me ayuda esto a pensar de forma crítica? Valoramos la ciencia como un saber abierto que se construye y mejora con la investigación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la ciencia como conocimiento abierto que se corrige con la evidencia y demuestra una actitud crítica y curiosa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la estructura del átomo, la evolución de los modelos atómicos y los conceptos de número atómico, másico, iones e isótopos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Elabora una línea de tiempo de los modelos atómicos y construye modelos de átomos calculando el número atómico y másico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El átomo por dentro',
    'Estudio de la estructura atómica y la evolución de los modelos con una línea de tiempo y modelos de átomos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El orden de los electrones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='La configuración electrónica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de una analogía: así como las personas ocupan los asientos de un teatro siguiendo un orden, los electrones se ubican en el átomo siguiendo reglas. Los estudiantes observan cómo distintos elementos reaccionan de forma diferente y se preguntan por qué. Recuperan los niveles de energía del átomo y descubren que la distribución de los electrones explica el comportamiento de cada elemento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la CONFIGURACIÓN ELECTRÓNICA: los NIVELES y SUBNIVELES de energía (s, p, d, f), el PRINCIPIO DE CONSTRUCCIÓN (Aufbau) y el orden de llenado. Aprendemos a escribir la configuración de los elementos representativos y a identificar los ELECTRONES DE VALENCIA y su relación con la posición en la tabla. Presentamos la REGLA DEL OCTETO y su relación con la reactividad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes escriben la configuración electrónica de varios elementos siguiendo el orden de llenado y determinan sus electrones de valencia. Relacionan la configuración con el grupo y el período de la tabla y predicen, con la regla del octeto, si un elemento tiende a ganar o perder electrones. Presentan sus configuraciones y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la configuración electrónica? ¿Cómo lo aprendí? ¿Por qué la distribución de los electrones explica el comportamiento de un elemento? ¿Cómo se relaciona con su lugar en la tabla periódica? ¿Qué me costó del orden de llenado? Valoramos el orden y la lógica que la química descubre detrás de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y orden en el trabajo científico y valora la lógica que la química descubre en la estructura de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los niveles y subniveles de energía, el orden de llenado, los electrones de valencia y la regla del octeto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Escribe configuraciones electrónicas, identifica los electrones de valencia y los relaciona con la posición en la tabla periódica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El orden de los electrones',
    'Estudio de la configuración electrónica y los electrones de valencia con su relación con la tabla periódica y la reactividad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La tabla periódica: el mapa de los elementos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='La tabla periódica y las propiedades periódicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos la tabla periódica como un "mapa" e identificamos elementos que conocemos (oxígeno, hierro, oro, litio). Los estudiantes notan que está ordenada y se preguntan qué significa cada fila y columna. Comparan elementos de un mismo grupo y descubren que tienen comportamientos parecidos. Recuperan la tabla periódica de 1° y la comprenden ahora desde la configuración electrónica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ORGANIZACIÓN de la TABLA PERIÓDICA (grupos, períodos, bloques) y su relación con la CONFIGURACIÓN ELECTRÓNICA. Distinguimos METALES, NO METALES y METALOIDES. Estudiamos las PROPIEDADES PERIÓDICAS: radio atómico, energía de ionización y ELECTRONEGATIVIDAD y su variación a lo largo de grupos y períodos. Destacamos los elementos y recursos minerales de Bolivia (litio, estaño, plata, zinc). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes ubican elementos en la tabla a partir de su configuración electrónica y comparan propiedades periódicas (cuál es más electronegativo, cuál tiene mayor radio). Investigan un elemento estratégico de Bolivia (el litio u otro mineral): su ubicación en la tabla, sus propiedades y su importancia económica, y presentan una ficha al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la tabla periódica y las propiedades periódicas? ¿Cómo lo aprendí? ¿Por qué los elementos de un mismo grupo se parecen? ¿Qué importancia tienen para Bolivia elementos como el litio? ¿Cómo me ayuda la tabla a predecir el comportamiento de un elemento? Valoramos la tabla periódica como una de las grandes síntesis del conocimiento y la riqueza mineral de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la tabla periódica como síntesis del conocimiento químico y reconoce la riqueza mineral de Bolivia y su aprovechamiento responsable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la organización de la tabla periódica, su relación con la configuración electrónica y las propiedades periódicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Ubica elementos en la tabla desde su configuración, compara propiedades periódicas e investiga un mineral estratégico de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La tabla periódica: el mapa de los elementos',
    'Estudio de la tabla periódica y las propiedades periódicas con la investigación de un mineral estratégico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Cómo se unen los átomos: el enlace químico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='El enlace químico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos la sal común (que se disuelve en agua y conduce electricidad disuelta) con el azúcar y con un trozo de metal. Los estudiantes observan que distintas sustancias tienen propiedades muy diferentes y se preguntan por qué. Recuperan los compuestos y los enlaces vistos en 1° y descubren que la forma en que se unen los átomos determina las propiedades de la sustancia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el ENLACE QUÍMICO y por qué se unen los átomos (estabilidad, REGLA DEL OCTETO). Estudiamos el enlace IÓNICO (transferencia de electrones, metal + no metal) y los compuestos iónicos; el enlace COVALENTE (compartición, entre no metales) simple, doble y triple y las moléculas; y el enlace METÁLICO (noción). Relacionamos el TIPO DE ENLACE con las PROPIEDADES de las sustancias (solubilidad, conductividad, punto de fusión). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes representan con esquemas de Lewis o modelos la formación de enlaces iónicos y covalentes de compuestos sencillos (NaCl, H₂O, O₂). Predicen el tipo de enlace de varias sustancias a partir de los elementos que las forman y relacionan el enlace con sus propiedades observadas. Presentan sus modelos explicando la relación enlace-propiedades. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el enlace químico? ¿Cómo lo aprendí? ¿Por qué la forma de unirse de los átomos cambia las propiedades de una sustancia? ¿Cómo explico ahora por qué la sal se disuelve y conduce electricidad? ¿Dónde veo enlaces químicos en mi vida? Valoramos la química para comprender de qué están hechos y cómo se comportan los materiales del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química para comprender la composición y el comportamiento de los materiales y demuestra rigor en la representación de modelos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el enlace iónico, covalente y metálico, la regla del octeto y la relación entre el tipo de enlace y las propiedades.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Representa la formación de enlaces con esquemas o modelos, predice el tipo de enlace y lo relaciona con las propiedades de la sustancia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se unen los átomos: el enlace químico',
    'Estudio del enlace iónico, covalente y metálico con modelos de formación de enlaces y la relación enlace-propiedades.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '2°' AND c.trimestre = 1;


-- ─────────── iteracion-3af-secundaria-quimica-2grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3af — Secundaria · Química · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1 (estructura/enlace) → FUNCIONES QUÍMICAS
--   INORGÁNICAS y NOMENCLATURA: números de oxidación y funciones, óxidos,
--   hidróxidos y ácidos, y sales.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','2°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los números de oxidación y las funciones químicas inorgánicas —óxidos, hidróxidos, ácidos y sales—, su formulación y nomenclatura, a través de la experimentación, para comprender la composición de la materia y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en funciones químicas y nomenclatura inorgánica. Verbo: Desarrollamos.'),
('Secundaria','Química','2°',2,1,
 'Investigamos las funciones químicas inorgánicas y aplicamos los números de oxidación a la formulación y nomenclatura de óxidos, hidróxidos, ácidos y sales, mediante experimentos, para relacionar la química con la salud, la industria y los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','2°',2,
 'Números de oxidación y funciones químicas',
 'El número o estado de oxidación: concepto y reglas para asignarlo. Los números de oxidación más comunes de los elementos. La valencia y su relación con el número de oxidación. Las funciones químicas inorgánicas como familias de compuestos con propiedades comunes. El panorama de las funciones: óxidos, hidróxidos, ácidos y sales. La importancia de la nomenclatura como lenguaje universal de la química.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',2,
 'Los óxidos',
 'La función óxido: combinación de un elemento con el oxígeno. Los óxidos básicos o metálicos (metal + oxígeno) y los óxidos ácidos o anhídridos (no metal + oxígeno). La formulación de óxidos a partir de los números de oxidación. La nomenclatura (tradicional y de uso común). Los óxidos en la vida cotidiana: la corrosión, la cal, el dióxido de carbono. La relación de los óxidos con el ambiente.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',2,
 'Hidróxidos y ácidos',
 'La función hidróxido o base: óxido básico + agua (grupo OH). La formulación y nomenclatura de los hidróxidos. La función ácido: los hidrácidos (H + no metal) y los oxácidos (óxido ácido + agua). La formulación y nomenclatura de los ácidos. Los ácidos y las bases en la vida diaria (ácido del estómago, jabones, limpieza). La escala de pH (repaso) y la seguridad en su manejo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',2,
 'Las sales',
 'La función sal: producto de la reacción de un ácido con una base (neutralización) o un metal. Las sales y su composición (catión metálico + anión). La formulación y nomenclatura de las sales más comunes. Las sales en la vida cotidiana: la sal de mesa (NaCl), el bicarbonato, los fertilizantes, el salar de Uyuni. La importancia de las sales en la salud, la alimentación y la producción de Bolivia.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El lenguaje de los compuestos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Números de oxidación y funciones químicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Leemos etiquetas de productos cotidianos (hidróxido de sodio en un destapador, ácido cítrico en un jugo, óxido de zinc en una crema) y notamos que los compuestos tienen nombres con un patrón. Los estudiantes se preguntan cómo se nombran las sustancias y por qué. Recuperan el enlace químico de 2° T1 y descubren que existe un "lenguaje" ordenado para nombrar los compuestos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el NÚMERO o ESTADO DE OXIDACIÓN: su concepto y las REGLAS para asignarlo, y los números de oxidación más comunes. Relacionamos la VALENCIA con el número de oxidación. Presentamos las FUNCIONES QUÍMICAS INORGÁNICAS como familias de compuestos con propiedades comunes (ÓXIDOS, HIDRÓXIDOS, ÁCIDOS y SALES) y destacamos la NOMENCLATURA como lenguaje universal de la química. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes determinan el número de oxidación de elementos en distintos compuestos aplicando las reglas, y clasifican una lista de compuestos cotidianos según su función química. Elaboran un esquema o mapa de las cuatro funciones inorgánicas con ejemplos del entorno y lo presentan, explicando para qué sirve la nomenclatura. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números de oxidación y las funciones químicas? ¿Cómo lo aprendí? ¿Por qué la química necesita un lenguaje universal para nombrar los compuestos? ¿Cómo me ayuda a entender las etiquetas de los productos? ¿Qué me costó de las reglas? Valoramos el lenguaje preciso de la química como herramienta para comunicarnos en la ciencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el lenguaje preciso de la química como herramienta de comunicación científica y demuestra rigor al aplicar las reglas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el número de oxidación, sus reglas y las cuatro funciones químicas inorgánicas como familias de compuestos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Determina números de oxidación aplicando las reglas y clasifica compuestos cotidianos según su función química.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El lenguaje de los compuestos',
    'Estudio de los números de oxidación y las funciones químicas inorgánicas con la clasificación de compuestos cotidianos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los óxidos: el oxígeno se combina"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Los óxidos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos un clavo oxidado, la cal de la construcción y el aire que exhalamos (con CO₂). Los estudiantes notan que en todos hay oxígeno combinado con otro elemento. Recuperan la oxidación vista en 1° y descubren la función óxido y la diferencia entre los que se forman con metales y con no metales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la función ÓXIDO (elemento + OXÍGENO). Distinguimos los ÓXIDOS BÁSICOS o metálicos (metal + oxígeno) y los ÓXIDOS ÁCIDOS o anhídridos (no metal + oxígeno). Aprendemos a FORMULAR óxidos a partir de los números de oxidación (cruzando valencias) y su NOMENCLATURA (tradicional y de uso común). Relacionamos los óxidos con la corrosión, la cal y el CO₂ y su efecto en el ambiente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes formulan y nombran óxidos básicos y ácidos a partir de distintos elementos y sus números de oxidación, y clasifican óxidos dados en básicos o ácidos. Investigan un óxido del contexto (el óxido de hierro de la corrosión o el CO₂ del efecto invernadero) y su impacto, y presentan sus formulaciones y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los óxidos? ¿Cómo lo aprendí? ¿Por qué se forman óxidos distintos con metales y no metales? ¿Cómo se relaciona la corrosión o el CO₂ con la química y el ambiente? ¿Qué me costó al formular? Valoramos la química para comprender fenómenos cotidianos y cuidar el ambiente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química para comprender fenómenos cotidianos y asume una actitud de cuidado ambiental frente a la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la función óxido, la diferencia entre óxidos básicos y ácidos y su formulación y nomenclatura.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Formula y nombra óxidos básicos y ácidos a partir de los números de oxidación y los relaciona con fenómenos del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los óxidos: el oxígeno se combina',
    'Estudio de los óxidos básicos y ácidos con su formulación y nomenclatura y la relación con la corrosión y el ambiente.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ácidos y bases: dos familias opuestas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Hidróxidos y ácidos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Probamos con un indicador natural (col morada o papel indicador) varias sustancias caseras: limón, vinagre, jabón, bicarbonato disuelto. Los estudiantes observan los cambios de color y agrupan las sustancias en dos familias: las ácidas y las básicas. Recuperan los ácidos y bases de 1° y avanzan hacia su formulación química. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la función HIDRÓXIDO o BASE (óxido básico + agua, grupo OH) y su formulación y NOMENCLATURA. Estudiamos la función ÁCIDO: los HIDRÁCIDOS (H + no metal) y los OXÁCIDOS (óxido ácido + agua) y su formulación y nomenclatura. Relacionamos ácidos y bases con la vida diaria (ácido estomacal, jabones, limpieza), repasamos la escala de pH y la SEGURIDAD en su manejo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes formulan y nombran hidróxidos y ácidos sencillos a partir de los elementos y sus números de oxidación, y construyen una escala de pH con los resultados de su prueba con indicadores. Relacionan cada sustancia probada con su función y su pH, y proponen recomendaciones de manejo seguro de ácidos y bases del hogar, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los hidróxidos y los ácidos? ¿Cómo lo aprendí? ¿Por qué es importante conocer si una sustancia es ácida o básica? ¿Cómo manejo con seguridad estos productos en casa? ¿Dónde están presentes en la salud y la limpieza? Valoramos la química para usar con seguridad y responsabilidad las sustancias de la vida cotidiana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el manejo seguro y responsable de ácidos y bases del hogar y valora la química para el cuidado de la salud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las funciones hidróxido y ácido (hidrácidos y oxácidos), su formulación, nomenclatura y la escala de pH.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Formula y nombra hidróxidos y ácidos, identifica sustancias ácidas y básicas con indicadores y construye una escala de pH.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos y bases: dos familias opuestas',
    'Estudio de los hidróxidos y los ácidos con indicadores naturales, la escala de pH y su formulación y nomenclatura.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Las sales: del laboratorio al salar"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=2 AND titulo='Las sales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de la sal de mesa, el bicarbonato y los fertilizantes, y de la imagen del salar de Uyuni. Los estudiantes conversan sobre el valor de las sales en la alimentación, la salud y la economía de Bolivia. Recuperan la neutralización ácido-base de 1° y descubren que de esa reacción nacen las sales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la función SAL como producto de la reacción de un ÁCIDO con una BASE (NEUTRALIZACIÓN: ácido + base → sal + agua) o de un metal con un ácido. Estudiamos la composición de las sales (catión metálico + anión) y su FORMULACIÓN y NOMENCLATURA. Destacamos las sales cotidianas (NaCl, bicarbonato, fertilizantes) y la importancia del SALAR DE UYUNI y el litio para Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes escriben ecuaciones de neutralización sencillas y formulan y nombran las sales resultantes, y realizan o documentan una neutralización casera (vinagre + bicarbonato) observando los productos. Investigan la importancia económica de las sales del salar de Uyuni para Bolivia y presentan sus formulaciones y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las sales? ¿Cómo lo aprendí? ¿Cómo se forma una sal a partir de un ácido y una base? ¿Por qué las sales del salar de Uyuni son tan importantes para Bolivia? ¿Dónde uso sales en mi vida diaria? Valoramos la química y los recursos de Bolivia como base para un desarrollo productivo con responsabilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora los recursos químicos de Bolivia (salar de Uyuni, litio) y su aprovechamiento para un desarrollo productivo responsable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la formación de las sales por neutralización, su composición y su formulación y nomenclatura.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Escribe ecuaciones de neutralización, formula y nombra sales e investiga la importancia de las sales de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las sales: del laboratorio al salar',
    'Estudio de las sales y la neutralización con su formulación y nomenclatura y la importancia del salar de Uyuni para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '2°' AND c.trimestre = 2;


-- ─────────── iteracion-3ag-secundaria-quimica-2grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ag — Secundaria · Química · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: las reacciones químicas y el balanceo de ecuaciones,
--   la cantidad de sustancia (el mol y la masa molar), la estequiometría y
--   las soluciones y la concentración.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','2°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las reacciones químicas y su balanceo, la cantidad de sustancia, la estequiometría y las soluciones, a través de la experimentación y la resolución de problemas, para comprender las transformaciones de la materia y su aplicación en la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en reacciones, mol, estequiometría y soluciones. Verbo: Desarrollamos.'),
('Secundaria','Química','2°',3,1,
 'Investigamos las reacciones químicas, el concepto de mol, los cálculos estequiométricos y la concentración de las soluciones, mediante experimentos y la resolución de problemas, para relacionar la química con la industria, la salud y los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','2°',3,
 'Las reacciones químicas y el balanceo',
 'La reacción química: reactivos y productos. La ecuación química y su significado. La ley de conservación de la masa (Lavoisier). El balanceo de ecuaciones por tanteo (igualar el número de átomos de cada elemento). Los tipos de reacciones: combinación, descomposición, sustitución y doble sustitución. Las reacciones en la vida cotidiana y la producción (combustión, fermentación, neutralización).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',3,
 'La cantidad de sustancia: el mol',
 'La necesidad de contar partículas muy pequeñas. El mol como unidad de cantidad de sustancia. El número de Avogadro (6,02 × 10²³). La masa atómica y la masa molecular. La masa molar (g/mol) y su cálculo a partir de la fórmula. La relación entre masa, mol y número de partículas. La aplicación de la notación científica (Matemática 2°) a las magnitudes químicas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',3,
 'Introducción a la estequiometría',
 'La estequiometría como cálculo de las cantidades en las reacciones. Las relaciones molares en una ecuación balanceada (coeficientes). Los cálculos sencillos: de mol a mol y de masa a masa. La interpretación cuantitativa de una reacción química. La importancia de la estequiometría en la industria y la producción (rendimiento, dosificación). Resolución de problemas del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','2°',3,
 'Las soluciones y la concentración',
 'Las soluciones: soluto y solvente. Soluciones diluidas, concentradas y saturadas. La solubilidad y los factores que la afectan (temperatura, agitación). La concentración de una solución: porcentaje en masa (% m/m) y la molaridad (noción y cálculo sencillo). La preparación de soluciones. Las soluciones en la vida cotidiana, la salud (sueros) y la industria. La dilución.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las ecuaciones de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='Las reacciones químicas y el balanceo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Realizamos o vemos una reacción sencilla (vinagre + bicarbonato, o la oxidación de un metal) y la describimos: qué había antes (reactivos) y qué se formó (productos). Pesamos, si es posible, antes y después en un sistema cerrado. Los estudiantes recuperan los cambios químicos de 1° y descubren que una reacción se puede escribir como una ecuación que debe "cuadrar". (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la REACCIÓN QUÍMICA (reactivos → productos) y la ECUACIÓN QUÍMICA. Enunciamos la LEY DE CONSERVACIÓN DE LA MASA (Lavoisier) y aprendemos el BALANCEO por TANTEO (igualar átomos de cada elemento ajustando coeficientes). Estudiamos los TIPOS DE REACCIONES (combinación, descomposición, sustitución y doble sustitución) con ejemplos cotidianos (combustión, fermentación, neutralización). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes balancean por tanteo una colección de ecuaciones químicas y clasifican cada reacción según su tipo. Escriben la ecuación de una reacción cotidiana observada y la balancean, verificando que se conserva el número de átomos. Presentan sus ecuaciones explicando cómo el balanceo refleja la conservación de la masa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones químicas y el balanceo? ¿Cómo lo aprendí? ¿Por qué la materia no se crea ni se destruye en una reacción? ¿Cómo me ayuda el balanceo a entender lo que ocurre? ¿Qué me costó al balancear? Valoramos las leyes de la química como expresión del orden de la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora las leyes de la química como expresión del orden de la naturaleza y demuestra rigor y perseverancia al balancear.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la reacción química, la ley de conservación de la masa, el balanceo por tanteo y los tipos de reacciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Balancea ecuaciones químicas por tanteo y clasifica las reacciones según su tipo verificando la conservación de los átomos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las ecuaciones de la materia',
    'Estudio de las reacciones químicas, la conservación de la masa y el balanceo por tanteo con ecuaciones de reacciones cotidianas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mol: contando lo invisible"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='La cantidad de sustancia: el mol';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de cómo contamos en grupos: una docena son 12, una resma 500 hojas. Los estudiantes se preguntan cómo contar átomos, que son tan pequeños e innumerables. Recuperan la notación científica de Matemática 2° y descubren que la química usa una "unidad de conteo" enorme para las partículas: el mol. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el MOL como unidad de cantidad de sustancia y el NÚMERO DE AVOGADRO (6,02 × 10²³). Distinguimos la MASA ATÓMICA y la MASA MOLECULAR y definimos la MASA MOLAR (g/mol) y su cálculo a partir de la fórmula. Establecemos la RELACIÓN entre masa, mol y número de partículas y aplicamos la notación científica a estas magnitudes muy grandes y muy pequeñas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan la masa molar de varios compuestos a partir de sus fórmulas y resuelven conversiones entre masa, mol y número de partículas (por ejemplo, cuántas moléculas hay en cierta masa de agua). Resuelven problemas del contexto y presentan sus cálculos explicando la relación entre el mundo de los átomos y las cantidades que podemos pesar. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el mol y la masa molar? ¿Cómo lo aprendí? ¿Por qué la química necesita el mol para contar partículas? ¿Cómo conecto la masa que peso con el número de átomos? ¿Cómo me sirvió la notación científica? Valoramos el ingenio de la ciencia para medir y contar lo que no podemos ver. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el ingenio de la ciencia para medir lo invisible y demuestra rigor y precisión en los cálculos químicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el mol, el número de Avogadro, la masa molar y la relación entre masa, mol y número de partículas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula masas molares y realiza conversiones entre masa, mol y número de partículas aplicando la notación científica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mol: contando lo invisible',
    'Estudio del mol, el número de Avogadro y la masa molar con conversiones entre masa, mol y número de partículas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las cuentas de las reacciones: estequiometría"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='Introducción a la estequiometría';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Usamos una analogía de cocina: para una receta necesitamos cantidades exactas de cada ingrediente; si falta uno, no alcanza para todo. Los estudiantes ven que una reacción química es como una "receta" con proporciones fijas. Recuperan el balanceo y el mol y descubren que los coeficientes de una ecuación indican en qué proporción reaccionan las sustancias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ESTEQUIOMETRÍA como el cálculo de las cantidades en las reacciones. Interpretamos las RELACIONES MOLARES en una ecuación balanceada (los COEFICIENTES como proporción). Aprendemos los cálculos sencillos de MOL A MOL y de MASA A MASA, usando la masa molar. Destacamos la importancia de la estequiometría en la industria y la producción (rendimiento, dosificación, no desperdiciar reactivos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas estequiométricos sencillos a partir de ecuaciones balanceadas (calcular cuántos mol o gramos de un producto se obtienen de cierta cantidad de reactivo). Aplican la estequiometría a un caso del contexto (la cantidad de un reactivo necesaria en una producción) y presentan sus cálculos justificando el procedimiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estequiometría? ¿Cómo lo aprendí? ¿Por qué las sustancias reaccionan en proporciones fijas? ¿Cómo ayuda este cálculo a no desperdiciar materiales en la producción? ¿Qué relación tiene con las proporciones de Matemática? Valoramos la química cuantitativa como herramienta para una producción eficiente y responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química cuantitativa para una producción eficiente y responsable y demuestra rigor en la resolución de problemas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las relaciones molares en una ecuación balanceada y los cálculos estequiométricos de mol a mol y de masa a masa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas estequiométricos sencillos a partir de ecuaciones balanceadas y los aplica a casos de producción del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las cuentas de las reacciones: estequiometría',
    'Estudio de la estequiometría con cálculos de mol a mol y de masa a masa aplicados a casos de producción del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Soluciones: la química disuelta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=3 AND titulo='Las soluciones y la concentración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Preparamos agua con poca y con mucha azúcar o sal y comparamos su sabor y cuánto soluto se disuelve. Probamos disolver en agua fría y caliente. Los estudiantes observan que hay soluciones más "fuertes" o "débiles" y que la temperatura influye. Recuperan las disoluciones de 1° y avanzan a medir la concentración de una solución. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las SOLUCIONES (soluto y solvente) y los tipos (DILUIDA, CONCENTRADA, SATURADA). Estudiamos la SOLUBILIDAD y los factores que la afectan (temperatura, agitación). Definimos la CONCENTRACIÓN: el PORCENTAJE EN MASA (% m/m) y la MOLARIDAD (noción y cálculo sencillo), la PREPARACIÓN de soluciones y la DILUCIÓN. Relacionamos las soluciones con la vida diaria, la salud (sueros) y la industria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan el porcentaje en masa y la concentración de soluciones a partir de datos, y preparan una solución de concentración conocida (por ejemplo, una solución salina) midiendo el soluto y el solvente. Investigan una solución de uso común (el suero fisiológico, un desinfectante) y su concentración, y presentan sus cálculos y la solución preparada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las soluciones y la concentración? ¿Cómo lo aprendí? ¿Por qué es importante conocer la concentración de una solución (en un medicamento, un suero, un producto de limpieza)? ¿Cómo preparo una solución con cuidado? ¿Dónde uso soluciones a diario? Valoramos la química de las soluciones para la salud, la higiene y la producción responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química de las soluciones para la salud y la higiene y demuestra cuidado y precisión al preparar soluciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las soluciones, la solubilidad y la concentración (porcentaje en masa y molaridad) y la preparación de soluciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula la concentración de soluciones y prepara una solución de concentración conocida midiendo soluto y solvente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Soluciones: la química disuelta',
    'Estudio de las soluciones y la concentración con el cálculo de concentraciones y la preparación de una solución de concentración conocida.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '2°' AND c.trimestre = 3;


-- ─────────── iteracion-3ah-secundaria-cienciassociales-2grado-trim1.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ah — Secundaria · Ciencias Sociales · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec (que saltó de la Antigüedad a la conquista):
--   llena el vacío de la historia mundial medieval y moderna — la Edad Media
--   y el feudalismo, las civilizaciones del mundo medieval, el Renacimiento
--   y el mundo moderno, y la geografía de la población mundial.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',1,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de la Edad Media, las civilizaciones del mundo medieval, el Renacimiento y el mundo moderno y la geografía de la población, a través de la investigación y el análisis de fuentes, para comprender la formación del mundo actual con pensamiento crítico.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en Edad Media, mundo moderno y población. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','2°',1,1,
 'Analizamos los procesos de la Edad Media, la diversidad de civilizaciones medievales, el Renacimiento y la formación del mundo moderno y la dinámica de la población mundial, valorando la diversidad cultural, para construir una mirada crítica y descolonizadora de la historia.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis histórico y mirada descolonizadora. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',1,
 'La Edad Media y el feudalismo',
 'La caída del Imperio Romano de Occidente y el inicio de la Edad Media. Los reinos germánicos. El feudalismo: la organización social (señores, vasallos, siervos), el feudo y la economía agraria. La sociedad estamental y las relaciones de servidumbre. El poder de la Iglesia en la Europa medieval. La vida cotidiana en el campo y el castillo. Una mirada crítica a la desigualdad feudal.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','2°',1,
 'Las civilizaciones del mundo medieval',
 'La diversidad de civilizaciones más allá de Europa. El mundo islámico: el surgimiento del islam, su expansión, su cultura, ciencia y aportes (matemáticas, medicina, álgebra). El Imperio Bizantino. Los grandes imperios y reinos de África (Mali, Songhai) y de Asia (China e India). Los intercambios culturales y comerciales (la Ruta de la Seda). Una visión no eurocéntrica de la historia.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','2°',1,
 'El Renacimiento y el mundo moderno',
 'La Baja Edad Media: el resurgir de las ciudades, el comercio y la burguesía, y la crisis del feudalismo. El Renacimiento y el Humanismo: el arte, la ciencia y una nueva visión del ser humano. Los avances técnicos (la imprenta) y los grandes viajes. La formación de los Estados modernos y las monarquías. La Reforma religiosa. El inicio de la expansión europea y el contexto de la llegada a América.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','2°',1,
 'La geografía de la población mundial',
 'La geografía de la población: distribución, densidad, crecimiento y estructura (pirámides de población). Los movimientos migratorios y sus causas y consecuencias. La población urbana y rural y la urbanización en el mundo. Los indicadores demográficos. La diversidad de los pueblos del mundo. La relación entre la población, los recursos y el territorio. La lectura e interpretación de mapas y gráficos de población.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Del fin de Roma al mundo feudal"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='La Edad Media y el feudalismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos imágenes de castillos, caballeros y campesinos medievales y vemos la pirámide social del feudalismo. Los estudiantes conversan: ¿quién tenía la tierra y el poder?, ¿quién trabajaba?, ¿se podía cambiar de posición social? Recuperan las civilizaciones antiguas de 1° y descubren cómo, tras la caída de Roma, Europa se organizó de una forma muy desigual. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CAÍDA del Imperio Romano de Occidente y el inicio de la EDAD MEDIA y los reinos germánicos. Estudiamos el FEUDALISMO: la organización social (señores, vasallos, siervos), el FEUDO y la economía agraria, la sociedad ESTAMENTAL y la servidumbre, y el poder de la IGLESIA. Analizamos críticamente la DESIGUALDAD del orden feudal y la vida cotidiana en el campo y el castillo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un esquema de la pirámide feudal con los derechos y obligaciones de cada grupo y comparan la situación del señor y del siervo. En grupos, analizan un texto o imagen de la época y discuten la desigualdad feudal, relacionándola con formas de desigualdad que persisten hoy. Presentan sus análisis al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Edad Media y el feudalismo? ¿Cómo lo aprendí? ¿Por qué era tan difícil cambiar de posición social en el feudalismo? ¿Qué desigualdades de aquella época me recuerdan a problemas actuales? ¿Cómo me ayuda la historia a entender las injusticias? Valoramos el estudio crítico de la historia para construir una sociedad más justa e igualitaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el estudio crítico de la historia para construir una sociedad más justa y rechaza las desigualdades y las injusticias sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la caída de Roma, el inicio de la Edad Media y la organización social y económica del feudalismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Representa la pirámide feudal, analiza fuentes de la época y relaciona críticamente la desigualdad feudal con problemas actuales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Del fin de Roma al mundo feudal',
    'Estudio de la Edad Media y el feudalismo con el análisis crítico de la desigualdad estamental y su relación con el presente.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las civilizaciones del mundo medieval"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='Las civilizaciones del mundo medieval';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos aportes que usamos hoy: los números "arábigos", el álgebra, el papel, la brújula. Los estudiantes se sorprenden al descubrir que muchos vienen de civilizaciones no europeas. Conversan sobre por qué la historia suele contarse solo desde Europa. Recuperan las primeras civilizaciones de 1° y descubren la riqueza del mundo medieval islámico, africano y asiático. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos las CIVILIZACIONES del mundo medieval más allá de Europa. El MUNDO ISLÁMICO: el surgimiento y la expansión del islam y sus aportes (matemáticas, ÁLGEBRA, medicina, astronomía). El Imperio BIZANTINO. Los grandes imperios y reinos de ÁFRICA (Mali, Songhai) y de ASIA (China e India) y los intercambios de la RUTA DE LA SEDA. Promovemos una visión NO EUROCÉNTRICA de la historia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una civilización medieval no europea (el mundo islámico, un imperio africano, China) y elaboran una ficha o exposición sobre su cultura, aportes e intercambios. Construyen un mapa de las grandes civilizaciones medievales y las rutas comerciales, y lo presentan valorando la diversidad de los pueblos del mundo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las civilizaciones del mundo medieval? ¿Cómo lo aprendí? ¿Por qué es importante conocer la historia de los pueblos no europeos? ¿Qué aportes de estas civilizaciones uso hoy? ¿Por qué debemos cuestionar una historia contada solo desde Europa? Valoramos la diversidad cultural de la humanidad y una historia descolonizada e inclusiva. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la diversidad cultural de la humanidad y asume una mirada descolonizada e inclusiva de la historia mundial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las civilizaciones medievales no europeas (mundo islámico, Bizancio, imperios de África y Asia) y sus aportes e intercambios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga y expone una civilización medieval no europea y representa en un mapa las civilizaciones y rutas comerciales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las civilizaciones del mundo medieval',
    'Estudio de las civilizaciones medievales no europeas con una investigación y un mapa de culturas y rutas comerciales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El Renacimiento y el mundo moderno"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='El Renacimiento y el mundo moderno';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos obras del Renacimiento y la primera imprenta, y conversamos sobre cómo habría cambiado el mundo cuando los libros dejaron de copiarse a mano. Los estudiantes notan un giro: el ser humano y la razón en el centro. Recuperan la conquista de América de 1° y descubren que ese hecho fue parte de un gran cambio: el paso del mundo medieval al moderno. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BAJA EDAD MEDIA (el resurgir de las CIUDADES, el comercio y la BURGUESÍA y la crisis del feudalismo). Estudiamos el RENACIMIENTO y el HUMANISMO (el arte, la ciencia y una nueva visión del ser humano), los avances técnicos (la IMPRENTA) y los grandes viajes, la formación de los ESTADOS MODERNOS y las monarquías, y la REFORMA religiosa, situando en este marco la expansión europea hacia América. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo de la transición del mundo medieval al moderno con sus hitos (caída de Constantinopla, imprenta, llegada a América, Reforma). Investigan un personaje o invento del Renacimiento y su impacto, y analizan cómo estos cambios prepararon el mundo moderno, incluida la conquista de América. Presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Renacimiento y el mundo moderno? ¿Cómo lo aprendí? ¿Por qué la imprenta cambió tanto la difusión del conocimiento? ¿Cómo se conecta este período con la llegada de los europeos a América? ¿Qué ideas de la modernidad seguimos viviendo? Valoramos la comprensión de los grandes cambios históricos para entender nuestro presente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la comprensión de los grandes cambios históricos para entender el presente y demuestra interés por el conocimiento y la cultura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la crisis del feudalismo, el Renacimiento, el Humanismo y la formación del mundo moderno y su relación con la expansión europea.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo de la transición a la modernidad e investiga un aporte del Renacimiento y su impacto histórico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Renacimiento y el mundo moderno',
    'Estudio del Renacimiento y la formación del mundo moderno con una línea de tiempo de la transición a la modernidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La población del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='La geografía de la población mundial';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de la población mundial y notamos que la gente se concentra en ciertas zonas y casi no habita otras. Los estudiantes conversan sobre por qué la gente migra del campo a la ciudad o de un país a otro, con ejemplos de su propia comunidad. Recuperan la geografía de América de 1° y amplían la mirada a la población del mundo entero. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOGRAFÍA DE LA POBLACIÓN: distribución, DENSIDAD, crecimiento y estructura (PIRÁMIDES DE POBLACIÓN). Estudiamos los MOVIMIENTOS MIGRATORIOS y sus causas y consecuencias, la población urbana y rural y la URBANIZACIÓN, y los principales INDICADORES demográficos. Reflexionamos sobre la relación entre la población, los recursos y el territorio y aprendemos a leer mapas y gráficos de población. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes interpretan pirámides de población y mapas de densidad y comparan la situación de dos países. Investigan un caso de migración (interna o internacional) que afecte a su comunidad, identificando causas y consecuencias, y elaboran un gráfico o informe con propuestas frente a sus efectos, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población mundial? ¿Cómo lo aprendí? ¿Por qué la gente migra y qué consecuencias tiene? ¿Cómo afecta la migración a mi comunidad? ¿Por qué debemos tratar con respeto a quienes migran? Valoramos la comprensión de la población para construir una convivencia solidaria y sin discriminación hacia los migrantes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la convivencia solidaria y el respeto hacia los migrantes y rechaza la discriminación por origen o procedencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la distribución, la estructura y los movimientos de la población mundial y los indicadores demográficos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Interpreta pirámides y mapas de población e investiga un caso de migración de su contexto con sus causas y consecuencias.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La población del mundo',
    'Estudio de la geografía de la población mundial con la interpretación de pirámides y mapas y una investigación sobre migración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '2°' AND c.trimestre = 1;


-- ─────────── iteracion-3ai-secundaria-cienciassociales-2grado-trim2.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ai — Secundaria · Ciencias Sociales · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1 (mundo moderno) → el mundo contemporáneo: la
--   Ilustración y las revoluciones liberales, la Revolución Industrial y la
--   cuestión social, el imperialismo y las guerras mundiales, y la geografía
--   económica y la globalización.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',2,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de la Ilustración y las revoluciones liberales, la Revolución Industrial, el imperialismo y las guerras mundiales y la geografía económica, a través del análisis crítico de fuentes, para comprender el mundo contemporáneo con pensamiento crítico.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en revoluciones, mundo contemporáneo y economía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','2°',2,1,
 'Analizamos los procesos de las revoluciones liberales e industrial, el imperialismo y los conflictos mundiales y la geografía económica del mundo, valorando las luchas por los derechos y la justicia social, para construir una mirada crítica del mundo contemporáneo.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en luchas por los derechos y justicia social. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',2,
 'La Ilustración y las revoluciones liberales',
 'La Ilustración: la razón, la libertad y la igualdad; pensadores (Montesquieu, Rousseau, Voltaire). La división de poderes y la soberanía popular. La independencia de los Estados Unidos. La Revolución Francesa (1789): causas, etapas, la Declaración de los Derechos del Hombre y del Ciudadano. El fin del absolutismo y el nacimiento del liberalismo. La influencia de estas ideas en la independencia de América Latina.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','2°',2,
 'La Revolución Industrial y la cuestión social',
 'La Revolución Industrial: la máquina de vapor, las fábricas y el paso de la producción artesanal a la industrial. El capitalismo industrial y la burguesía. Las nuevas condiciones de vida y trabajo: la clase obrera, la explotación, el trabajo infantil. La cuestión social y el surgimiento del movimiento obrero y los sindicatos. Las ideas sociales (liberalismo y socialismo, nociones). Los cambios en la sociedad y el ambiente.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','2°',2,
 'El imperialismo y las guerras mundiales',
 'El imperialismo y el colonialismo del siglo XIX: el reparto de África y Asia por las potencias europeas. La Primera Guerra Mundial: causas y consecuencias. La Revolución Rusa (noción). La crisis de 1929. La Segunda Guerra Mundial: el fascismo y el nazismo, el Holocausto, las consecuencias y la creación de la ONU. La Guerra Fría (noción). La descolonización del siglo XX.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','2°',2,
 'La geografía económica y la globalización',
 'La geografía económica: las actividades económicas (sectores primario, secundario y terciario). Los sistemas económicos y el mercado. El comercio mundial y la globalización. El desarrollo desigual: países desarrollados y en desarrollo, el norte y el sur. La división internacional del trabajo. Bolivia y América Latina en la economía mundial. El comercio justo y el desarrollo sostenible.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las ideas que cambiaron el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='La Ilustración y las revoluciones liberales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Leemos frases como "todos los seres humanos nacen libres e iguales" y "el poder reside en el pueblo". Los estudiantes reconocen ideas que hoy parecen obvias pero que en su época fueron revolucionarias. Recuperan el mundo moderno y las monarquías absolutas de 2° T1 y descubren cómo nuevas ideas desafiaron al absolutismo y encendieron grandes revoluciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ILUSTRACIÓN (la razón, la libertad y la igualdad; Montesquieu, Rousseau, Voltaire), la DIVISIÓN DE PODERES y la SOBERANÍA POPULAR. Estudiamos la INDEPENDENCIA DE ESTADOS UNIDOS y la REVOLUCIÓN FRANCESA (1789): causas, etapas y la DECLARACIÓN DE LOS DERECHOS DEL HOMBRE Y DEL CIUDADANO. Analizamos el fin del absolutismo, el nacimiento del LIBERALISMO y su influencia en la independencia de América Latina. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes comparan la Declaración de los Derechos del Hombre (1789) con los derechos de la CPE boliviana e identifican ideas heredadas de la Ilustración. En grupos, analizan cómo estas ideas influyeron en la independencia de América Latina y de Bolivia (vista en 1°), y presentan un mapa conceptual de las revoluciones liberales y su legado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Ilustración y las revoluciones liberales? ¿Cómo lo aprendí? ¿Por qué ideas como la libertad y la igualdad fueron revolucionarias? ¿Qué derechos actuales nacieron de esas luchas? ¿Cómo se conectan con la independencia de Bolivia? Valoramos las luchas históricas por la libertad y los derechos como herencia que debemos defender. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las luchas históricas por la libertad y los derechos como una herencia que se debe conocer y defender.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Ilustración, la división de poderes, la Revolución Francesa y su influencia en las independencias americanas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara declaraciones de derechos y analiza la influencia de las ideas ilustradas en la independencia de América Latina.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las ideas que cambiaron el mundo',
    'Estudio de la Ilustración y las revoluciones liberales con la comparación de declaraciones de derechos y su legado en América.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Máquinas, fábricas y trabajadores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='La Revolución Industrial y la cuestión social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Comparamos cómo se hacía la ropa antes (a mano, en el hogar) y después (en grandes fábricas con máquinas). Vemos imágenes de obreros, incluidos niños, trabajando largas jornadas. Los estudiantes conversan sobre lo que ganaron y lo que sufrieron las personas con la industria. Recuperan el mundo moderno de 2° T1 y descubren la gran transformación de la Revolución Industrial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la REVOLUCIÓN INDUSTRIAL (la máquina de vapor, las FÁBRICAS, el paso de lo artesanal a lo industrial) y el CAPITALISMO industrial y la burguesía. Estudiamos las nuevas condiciones de vida y trabajo: la CLASE OBRERA, la explotación y el TRABAJO INFANTIL. Analizamos la CUESTIÓN SOCIAL, el surgimiento del MOVIMIENTO OBRERO y los sindicatos y las ideas sociales (liberalismo y socialismo) y el impacto ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan testimonios o datos de las condiciones de trabajo en las fábricas y las comparan con los derechos laborales actuales (jornada de 8 horas, prohibición del trabajo infantil). Investigan cómo el movimiento obrero conquistó esos derechos y elaboran una línea de tiempo o afiche sobre las luchas laborales, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Revolución Industrial y la cuestión social? ¿Cómo lo aprendí? ¿Por qué los derechos laborales que hoy tenemos son fruto de luchas? ¿Qué injusticias laborales persisten? ¿Cómo valoro el trabajo digno? Valoramos las conquistas del movimiento obrero y el derecho a un trabajo digno y justo para todas las personas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las conquistas del movimiento obrero y el derecho a un trabajo digno y justo y rechaza la explotación laboral.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Revolución Industrial, el capitalismo, la cuestión social y el surgimiento del movimiento obrero.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza las condiciones de trabajo industriales, las compara con los derechos actuales e investiga las luchas del movimiento obrero.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas, fábricas y trabajadores',
    'Estudio de la Revolución Industrial y la cuestión social con el análisis de las luchas obreras y los derechos laborales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Imperios, guerras y el siglo XX"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='El imperialismo y las guerras mundiales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de África repartida entre potencias europeas y fotografías de las guerras mundiales. Los estudiantes se preguntan por qué unos países dominaron a otros y cómo el mundo llegó a guerras tan devastadoras. Recuperan la Revolución Industrial y descubren que la búsqueda de mercados y materias primas llevó al imperialismo y a grandes conflictos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el IMPERIALISMO y el COLONIALISMO del siglo XIX (el reparto de África y Asia). Estudiamos la PRIMERA GUERRA MUNDIAL (causas y consecuencias), la REVOLUCIÓN RUSA (noción), la CRISIS DE 1929 y la SEGUNDA GUERRA MUNDIAL (el fascismo y el nazismo, el HOLOCAUSTO, las consecuencias y la creación de la ONU). Presentamos la GUERRA FRÍA y la DESCOLONIZACIÓN del siglo XX. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo del siglo XX con sus grandes hitos y analizan, a partir de fuentes, las consecuencias de una guerra mundial o del Holocausto, reflexionando sobre los derechos humanos. Investigan la descolonización de un país de África o Asia y la relacionan con la lucha de los pueblos, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el imperialismo y las guerras mundiales? ¿Cómo lo aprendí? ¿Por qué debemos recordar tragedias como el Holocausto? ¿Qué nos enseñan las guerras sobre el valor de la paz? ¿Cómo se relaciona el imperialismo con las desigualdades actuales? Valoramos la paz, los derechos humanos y la condena de toda forma de dominación y violencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la paz y los derechos humanos y condena toda forma de dominación, discriminación y violencia entre los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el imperialismo, las dos guerras mundiales, el Holocausto, la Guerra Fría y la descolonización del siglo XX.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo del siglo XX, analiza fuentes sobre los conflictos mundiales e investiga un proceso de descolonización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Imperios, guerras y el siglo XX',
    'Estudio del imperialismo y las guerras mundiales con una línea de tiempo del siglo XX y la reflexión sobre la paz y los DDHH.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La economía del mundo globalizado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='La geografía económica y la globalización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Revisamos de dónde vienen los productos que usamos (la ropa, el celular, la comida) y notamos que el mundo está conectado por el comercio. Los estudiantes conversan sobre por qué unos países venden materias primas baratas y otros productos elaborados caros. Recuperan la geografía de la población de 2° T1 y descubren la geografía económica y la globalización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOGRAFÍA ECONÓMICA: las ACTIVIDADES ECONÓMICAS (sectores primario, secundario y terciario), los SISTEMAS ECONÓMICOS y el mercado. Estudiamos el COMERCIO MUNDIAL y la GLOBALIZACIÓN, el DESARROLLO DESIGUAL (países desarrollados y en desarrollo, norte y sur) y la división internacional del trabajo. Situamos a Bolivia y América Latina en la economía mundial y reflexionamos sobre el COMERCIO JUSTO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan la "ruta" de un producto desde la materia prima hasta el consumidor identificando qué países ganan más en la cadena. Comparan indicadores de un país desarrollado y uno en desarrollo, analizan el lugar de Bolivia (exportadora de materias primas) y proponen ideas para un comercio más justo y un desarrollo sostenible, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía económica y la globalización? ¿Cómo lo aprendí? ¿Por qué hay tanta desigualdad económica entre los países? ¿Qué significa que Bolivia exporte materias primas? ¿Cómo sería un comercio más justo? Valoramos una economía al servicio de las personas, el comercio justo y el desarrollo sostenible y soberano de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una economía al servicio de las personas y el comercio justo y asume el compromiso con el desarrollo sostenible y soberano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las actividades económicas, el comercio mundial, la globalización y el desarrollo desigual entre los países.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza la cadena económica de un producto, compara países y propone ideas de comercio justo y desarrollo sostenible para Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía del mundo globalizado',
    'Estudio de la geografía económica y la globalización con el análisis de la cadena de un producto y propuestas de comercio justo.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '2°' AND c.trimestre = 2;


-- ─────────── iteracion-3aj-secundaria-cienciassociales-2grado-trim3.sql ───────────
-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aj — Secundaria · Ciencias Sociales · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: la historia republicana de Bolivia (s. XIX y s. XX,
--   vacío que 1° no cubrió), la economía y la geografía de Bolivia, y la
--   ciudadanía y la democracia. ¡Con esto 2° core queda COMPLETO (6/6)!
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',3,1,
 'Desarrollamos la conciencia histórica y ciudadana mediante el estudio de la historia republicana de Bolivia en los siglos XIX y XX, la economía y la geografía del país y la ciudadanía democrática, para fortalecer la identidad, la memoria y el compromiso con la comunidad.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en Bolivia republicana, economía-geografía y ciudadanía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','2°',3,1,
 'Analizamos los procesos de la Bolivia republicana, la Guerra del Pacífico y del Chaco, la Revolución de 1952 y la democracia, y ejercemos la ciudadanía valorando la geografía y la economía del país, para asumir un compromiso democrático, soberano y descolonizador.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en memoria histórica y ciudadanía soberana. Verbo: Analizamos y ejercemos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',3,
 'La Bolivia del siglo XIX',
 'La Bolivia republicana tras 1825: los caudillos y la inestabilidad política. La economía de la plata y el auge del estaño. La situación de los pueblos indígenas y el despojo de tierras comunales. La Guerra del Pacífico (1879) y la pérdida del litoral y el mar; sus causas y consecuencias hasta hoy. La construcción del Estado liberal y la modernización a fines de siglo. La demanda marítima boliviana.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','2°',3,
 'La Bolivia del siglo XX',
 'La Guerra del Chaco (1932-1935) y sus consecuencias en la conciencia nacional. La Revolución Nacional de 1952: el voto universal, la reforma agraria, la nacionalización de las minas y la educación. Los gobiernos posteriores y las dictaduras militares. La recuperación de la democracia en 1982. Las luchas sociales recientes (Guerra del Agua, Guerra del Gas) y el camino al Estado Plurinacional (2009).',
 2, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','2°',3,
 'La economía y la geografía de Bolivia',
 'La geografía económica de Bolivia: las regiones productivas y sus actividades. Los recursos naturales y su aprovechamiento (minería, hidrocarburos, litio, agropecuaria, forestal). La economía plural (CPE): comunitaria, estatal, privada y social cooperativa. La industrialización y la soberanía económica. El comercio y la integración. La relación entre la geografía, la economía y el desarrollo de las regiones de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','2°',3,
 'Ciudadanía, democracia y derechos',
 'La ciudadanía: derechos y deberes en el Estado Plurinacional. La democracia intercultural (representativa, directa y comunitaria) y la participación. Los valores sociocomunitarios y la cultura de paz. La equidad de género y la lucha contra la violencia y la discriminación. La prevención de la corrupción y la transparencia. El compromiso juvenil con la comunidad y el Vivir Bien. La construcción de una ciudadanía activa y crítica.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Bolivia en el siglo XIX y el mar perdido"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='La Bolivia del siglo XIX';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de Bolivia con su antiguo litoral en el Pacífico y conversamos sobre el "Día del Mar". Los estudiantes comparten lo que saben sobre la pérdida del mar y se preguntan qué pasó en los primeros años de la república. Recuperan la fundación de Bolivia (1825) vista en 1° y descubren la convulsa Bolivia del siglo XIX. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BOLIVIA republicana tras 1825: los CAUDILLOS y la inestabilidad, la economía de la PLATA y el auge del ESTAÑO, y el despojo de las tierras comunales indígenas. Estudiamos la GUERRA DEL PACÍFICO (1879) y la PÉRDIDA DEL LITORAL: sus causas y consecuencias hasta hoy, y la DEMANDA MARÍTIMA boliviana, junto con la construcción del Estado liberal a fines de siglo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo de la Bolivia del siglo XIX con sus hitos y analizan, con un mapa, el territorio antes y después de la Guerra del Pacífico. Investigan las causas y consecuencias de la pérdida del mar y elaboran un texto o afiche sobre la demanda marítima y su importancia para Bolivia, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Bolivia del siglo XIX y la pérdida del mar? ¿Cómo lo aprendí? ¿Por qué la salida al mar sigue siendo importante para Bolivia? ¿Cómo influyó la inestabilidad y la economía minera en el país? ¿Qué aprendo de esa historia? Valoramos la memoria histórica y la identidad nacional, y el reclamo justo y pacífico de la causa marítima. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica y la identidad nacional y asume el reclamo justo y pacífico de la causa marítima boliviana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Bolivia republicana del siglo XIX, la economía minera y la Guerra del Pacífico y la pérdida del litoral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo del siglo XIX, analiza mapas territoriales e investiga las consecuencias de la pérdida del mar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el siglo XIX y el mar perdido',
    'Estudio de la Bolivia republicana del siglo XIX y la Guerra del Pacífico con el análisis de la pérdida del litoral y la demanda marítima.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La Bolivia del siglo XX y la democracia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='La Bolivia del siglo XX';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos con la memoria de la comunidad: ¿qué recuerdan los abuelos sobre la Guerra del Chaco, la reforma agraria o el regreso de la democracia? Los estudiantes recogen testimonios o anécdotas familiares. Recuperan el Estado Plurinacional de 1° y descubren el largo y difícil camino del siglo XX que condujo hasta la Bolivia de hoy. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BOLIVIA del siglo XX: la GUERRA DEL CHACO (1932-1935) y su impacto en la conciencia nacional; la REVOLUCIÓN NACIONAL DE 1952 (voto universal, REFORMA AGRARIA, nacionalización de las minas, educación); las DICTADURAS militares y la RECUPERACIÓN DE LA DEMOCRACIA en 1982. Estudiamos las luchas sociales recientes (Guerra del Agua, Guerra del Gas) y el camino al ESTADO PLURINACIONAL (2009). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo del siglo XX boliviano con sus hitos y analizan los logros de la Revolución de 1952 (voto universal, reforma agraria) y su impacto en la vida de la gente. Sistematizan los testimonios recogidos en una breve historia oral de la comunidad y la presentan, valorando la democracia y los derechos conquistados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Bolivia del siglo XX? ¿Cómo lo aprendí? ¿Por qué fueron importantes el voto universal y la reforma agraria? ¿Por qué debemos cuidar la democracia que costó tanto recuperar? ¿Qué aprendo de las luchas sociales? Valoramos la democracia, los derechos conquistados y la memoria de las luchas del pueblo boliviano. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia y los derechos conquistados y honra la memoria de las luchas del pueblo boliviano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Guerra del Chaco, la Revolución de 1952, las dictaduras y la recuperación de la democracia hasta el Estado Plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo del siglo XX y elabora una historia oral de la comunidad a partir de testimonios.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La Bolivia del siglo XX y la democracia',
    'Estudio de la Bolivia del siglo XX (Chaco, Revolución de 1952, democracia) con una historia oral de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La economía y el territorio de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='La economía y la geografía de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos qué se produce en cada región de Bolivia: la quinua y la papa del altiplano, las frutas de los valles, la soya y la ganadería del oriente, el gas y los minerales. Los estudiantes relacionan lo que comen y usan con su origen regional. Recuperan las regiones geográficas de Bolivia de 1° y avanzan a comprender su economía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOGRAFÍA ECONÓMICA de Bolivia: las REGIONES PRODUCTIVAS y sus actividades, y los RECURSOS NATURALES y su aprovechamiento (minería, hidrocarburos, LITIO, agropecuaria, forestal). Estudiamos la ECONOMÍA PLURAL de la CPE (comunitaria, estatal, privada y social cooperativa), la INDUSTRIALIZACIÓN y la soberanía económica, y la relación entre la geografía, la economía y el desarrollo de las regiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un mapa económico de Bolivia con las actividades y recursos de cada región, y analizan un recurso estratégico (el litio, el gas) discutiendo la importancia de industrializarlo en vez de solo exportarlo crudo. Proponen ideas para el desarrollo productivo de su región con identidad y sostenibilidad, y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía y la geografía de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviene industrializar nuestros recursos y no solo exportarlos crudos? ¿Cómo aporta mi región a la economía del país? ¿Qué desarrollo queremos? Valoramos los recursos y el trabajo de las regiones de Bolivia y el compromiso con un desarrollo soberano, productivo y sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora los recursos y el trabajo de las regiones de Bolivia y se compromete con un desarrollo soberano, productivo y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la geografía económica de Bolivia, sus recursos, la economía plural y la importancia de la industrialización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un mapa económico de Bolivia, analiza un recurso estratégico y propone ideas de desarrollo productivo para su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía y el territorio de Bolivia',
    'Estudio de la geografía económica de Bolivia con un mapa económico regional y el análisis de la industrialización de los recursos.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ser ciudadanos: democracia y derechos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='Ciudadanía, democracia y derechos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de problemas reales del curso o la comunidad (la basura, el respeto, la violencia, la discriminación) y conversamos sobre cómo se toman las decisiones que nos afectan. Los estudiantes reconocen sus derechos y deberes y proponen formas de participar. Recuperan los DDHH y el Estado Plurinacional de 1° y los llevan a la práctica como ciudadanía activa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIUDADANÍA (derechos y deberes en el Estado Plurinacional), la DEMOCRACIA INTERCULTURAL (representativa, directa y comunitaria) y la PARTICIPACIÓN. Estudiamos los VALORES SOCIOCOMUNITARIOS y la cultura de paz, la EQUIDAD DE GÉNERO y la lucha contra la violencia y la discriminación, la prevención de la CORRUPCIÓN y la transparencia, y el compromiso juvenil con la comunidad y el VIVIR BIEN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes eligen un problema de su comunidad educativa y diseñan un proyecto de participación ciudadana (una campaña contra la discriminación, por la equidad de género, por el cuidado del entorno o la transparencia). Organizan una asamblea o debate democrático para acordarlo y lo ejecutan o lo presentan como propuesta, ejerciendo la ciudadanía activa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ciudadanía y la democracia? ¿Cómo lo aprendí? ¿Cómo puedo participar y aportar a mi comunidad desde ahora? ¿Por qué la democracia necesita ciudadanos activos, críticos y honestos? ¿Qué compromiso asumo? Valoramos la ciudadanía activa, los valores sociocomunitarios y el compromiso con el Vivir Bien y la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una ciudadanía activa, crítica y honesta con valores sociocomunitarios y compromiso con el Vivir Bien y la convivencia democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ciudadanía, la democracia intercultural, los valores sociocomunitarios y la lucha contra la violencia y la corrupción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Diseña y ejecuta un proyecto de participación ciudadana sobre un problema de su comunidad mediante acuerdos democráticos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ser ciudadanos: democracia y derechos',
    'Estudio de la ciudadanía y la democracia intercultural con un proyecto de participación ciudadana sobre un problema de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '2°' AND c.trimestre = 3;

