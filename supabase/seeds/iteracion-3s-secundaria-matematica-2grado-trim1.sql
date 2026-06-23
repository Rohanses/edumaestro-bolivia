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
