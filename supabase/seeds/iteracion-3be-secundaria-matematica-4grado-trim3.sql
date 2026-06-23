-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3be — Secundaria · Matemática · 4° Grado · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: los números complejos, la combinatoria y el binomio de
--   Newton, la probabilidad y la estadística (correlación y regresión).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','4°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los números complejos, la combinatoria, la probabilidad y la estadística, aplicándolos al conteo, la predicción y el análisis de datos, para fortalecer el razonamiento, la abstracción y la interpretación crítica de la información.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en complejos, combinatoria, probabilidad y estadística. Verbo: Desarrollamos.'),
('Secundaria','Matemática','4°',3,1,
 'Aplicamos las operaciones con números complejos, las técnicas de conteo de la combinatoria, el cálculo de probabilidades y el análisis estadístico de datos en situaciones del contexto, desarrollando el razonamiento, el cálculo y la interpretación crítica de la información con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, conteo y análisis de datos. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','4°',3,
 'Los números complejos',
 'La necesidad de los números complejos: las raíces de números negativos. La unidad imaginaria i (i² = −1). El número complejo (forma binómica a + bi): parte real e imaginaria. La representación en el plano complejo (de Argand). Las operaciones: adición, sustracción, multiplicación y división de complejos. El conjugado y el módulo. La conexión con las ecuaciones de segundo grado sin solución real. Aplicaciones (nociones).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','4°',3,
 'La combinatoria y el binomio de Newton',
 'Las técnicas de conteo. El principio de multiplicación (regla del producto). El factorial de un número. Las permutaciones, las variaciones y las combinaciones: definición, fórmulas y diferencias. El triángulo de Pascal y los números combinatorios. El binomio de Newton (desarrollo de (a + b)^n). Las aplicaciones del conteo a la resolución de problemas y a la probabilidad.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','4°',3,
 'La probabilidad',
 'El experimento aleatorio, el espacio muestral y los sucesos. La probabilidad clásica (regla de Laplace) y la frecuencial. Las propiedades de la probabilidad. La probabilidad de la unión y de la intersección de sucesos. Los sucesos compatibles e incompatibles, dependientes e independientes. La probabilidad condicional (noción). El uso de la combinatoria en el cálculo de probabilidades. La probabilidad en la vida cotidiana y la toma de decisiones.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','4°',3,
 'La estadística: correlación y regresión',
 'Repaso de la estadística descriptiva (medidas de tendencia central y de dispersión). Las variables estadísticas bidimensionales. La tabla y el diagrama de dispersión (nube de puntos). La correlación entre dos variables: positiva, negativa o nula (noción). La recta de regresión o de ajuste (noción) y su uso para estimar. La interpretación crítica de la relación entre variables. Una investigación estadística completa del contexto.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Más allá de los reales: los números complejos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=3 AND titulo='Los números complejos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Retomamos una ecuación de segundo grado con discriminante negativo (vista en 3°): "no tiene solución real". Los estudiantes se preguntan si de verdad no hay solución o si falta un tipo de número. Recuperan los conjuntos numéricos y descubren que, así como antes se ampliaron los números, ahora aparecen los números complejos para resolver lo que los reales no pueden. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la unidad IMAGINARIA i (i² = −1) y el NÚMERO COMPLEJO en forma binómica (a + bi): parte REAL e IMAGINARIA, y su representación en el PLANO COMPLEJO (de Argand). Estudiamos las OPERACIONES (adición, sustracción, multiplicación y división), el CONJUGADO y el MÓDULO, y la conexión con las ECUACIONES de segundo grado sin solución real. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes operan con números complejos (suman, restan, multiplican y dividen), calculan conjugados y módulos y los representan en el plano de Argand. Resuelven ecuaciones de segundo grado con soluciones complejas y presentan sus procedimientos, comprendiendo cómo los complejos completan la resolución de las ecuaciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los números complejos? ¿Cómo lo aprendí? ¿Por qué la matemática "inventa" nuevos números cuando los que tiene no alcanzan? ¿Qué problema resuelven los complejos? ¿Cómo amplían mi idea de número? Valoramos la matemática como un saber que crece y se amplía para resolver nuevos problemas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática como un saber que crece para resolver nuevos problemas y demuestra apertura y rigor ante la abstracción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la unidad imaginaria, el número complejo, su representación en el plano y sus operaciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Opera con números complejos, calcula conjugado y módulo y resuelve ecuaciones de segundo grado con soluciones complejas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Más allá de los reales: los números complejos',
    'Estudio de los números complejos y sus operaciones con la resolución de ecuaciones de segundo grado con soluciones complejas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El arte de contar: combinatoria"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=3 AND titulo='La combinatoria y el binomio de Newton';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Nos preguntamos de cuántas formas podemos ordenar a 5 personas en una fila, cuántas claves de 4 dígitos existen o cuántos equipos distintos se pueden formar. Los estudiantes intentan contar y ven que enumerar uno por uno es imposible. Recuperan la probabilidad de 3° y descubren la combinatoria, el arte de contar sin enumerar. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las técnicas de CONTEO: el PRINCIPIO DE MULTIPLICACIÓN y el FACTORIAL. Estudiamos las PERMUTACIONES, las VARIACIONES y las COMBINACIONES (definición, fórmulas y diferencias, según importe o no el orden y la repetición). Presentamos el TRIÁNGULO DE PASCAL y los NÚMEROS COMBINATORIOS y el BINOMIO DE NEWTON (desarrollo de (a + b)^n), con aplicaciones a la probabilidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven problemas de conteo distinguiendo cuándo usar permutaciones, variaciones o combinaciones, y desarrollan potencias de binomios con el binomio de Newton y el triángulo de Pascal. Crean y resuelven un problema de conteo del contexto (claves, equipos, menús) y lo presentan justificando la técnica elegida. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la combinatoria? ¿Cómo lo aprendí? ¿Cómo decido si importa el orden o no en un conteo? ¿Por qué es útil contar sin enumerar? ¿Dónde uso esto (claves, juegos, probabilidad)? Valoramos la combinatoria como herramienta poderosa del razonamiento y base del cálculo de probabilidades. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra razonamiento ordenado y perseverancia y valora la combinatoria como herramienta del pensamiento y base de la probabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el principio de multiplicación, el factorial, las permutaciones, variaciones y combinaciones y el binomio de Newton.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve problemas de conteo eligiendo la técnica adecuada y desarrolla potencias de binomios con el binomio de Newton.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte de contar: combinatoria',
    'Estudio de la combinatoria (permutaciones, variaciones, combinaciones) y el binomio de Newton con problemas de conteo del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Medir la incertidumbre: la probabilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=3 AND titulo='La probabilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Jugamos con dados, monedas y barajas y nos preguntamos qué tan probable es cada resultado y si conviene apostar. Los estudiantes estiman probabilidades y las comparan con muchos lanzamientos. Recuperan la probabilidad básica de 3° y la combinatoria recién vista, y profundizan en el cálculo de probabilidades de sucesos más complejos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el EXPERIMENTO ALEATORIO, el ESPACIO MUESTRAL y los SUCESOS, la probabilidad CLÁSICA (Laplace) y FRECUENCIAL y sus PROPIEDADES. Estudiamos la probabilidad de la UNIÓN e INTERSECCIÓN de sucesos, los sucesos COMPATIBLES/INCOMPATIBLES y DEPENDIENTES/INDEPENDIENTES, la probabilidad CONDICIONAL y el uso de la COMBINATORIA en el cálculo de probabilidades, con aplicaciones a la toma de decisiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan probabilidades de sucesos simples y compuestos usando la regla de Laplace y la combinatoria, y distinguen sucesos independientes de dependientes. Analizan un caso real (un juego de azar, un sorteo, un test) calculando sus probabilidades y reflexionando sobre por qué los juegos de azar no son convenientes, y presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la probabilidad? ¿Cómo lo aprendí? ¿Cómo me ayuda a tomar decisiones ante la incertidumbre? ¿Por qué los juegos de azar están diseñados para que la casa gane? ¿Cómo evito dejarme engañar? Valoramos la probabilidad para decidir con fundamento y no caer en el engaño del azar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la probabilidad para decidir con fundamento ante la incertidumbre y asume una actitud crítica frente a los juegos de azar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la probabilidad clásica y frecuencial, la unión e intersección de sucesos y la probabilidad condicional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula probabilidades de sucesos simples y compuestos con Laplace y la combinatoria y analiza un caso real de azar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir la incertidumbre: la probabilidad',
    'Estudio de la probabilidad de sucesos compuestos con la combinatoria y el análisis crítico de un caso de azar.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Relacionar datos: correlación y regresión"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=3 AND titulo='La estadística: correlación y regresión';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Nos preguntamos: ¿a más horas de estudio, mejores notas? ¿a mayor altura, mayor peso? Recogemos datos de dos variables del curso y los graficamos como nube de puntos. Los estudiantes observan si hay una tendencia. Recuperan la estadística de 3° y descubren cómo medir y describir la relación entre dos variables: la correlación y la regresión. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos la estadística descriptiva e introducimos las VARIABLES BIDIMENSIONALES, la tabla y el DIAGRAMA DE DISPERSIÓN (nube de puntos). Estudiamos la CORRELACIÓN entre dos variables (positiva, negativa o nula) y la RECTA DE REGRESIÓN o de ajuste y su uso para ESTIMAR. Insistimos en la INTERPRETACIÓN CRÍTICA: la correlación no implica causalidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'En grupos, los estudiantes realizan una investigación estadística completa sobre dos variables de su contexto: recogen datos, los grafican en una nube de puntos, describen la correlación, trazan una recta de ajuste y la usan para estimar. Interpretan críticamente los resultados (distinguiendo correlación de causalidad) y presentan un informe con conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la correlación y la regresión? ¿Cómo lo aprendí? ¿Por qué que dos cosas estén correlacionadas no significa que una cause la otra? ¿Cómo me ayuda esto a interpretar estudios y noticias con datos? ¿Cómo evito conclusiones falsas? Valoramos el análisis estadístico crítico para una ciudadanía informada y no manipulable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora el análisis estadístico crítico para una ciudadanía informada y demuestra honestidad y rigor en el manejo de datos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las variables bidimensionales, el diagrama de dispersión, la correlación y la recta de regresión y sus límites.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Realiza una investigación estadística de dos variables, describe la correlación, traza la recta de ajuste e interpreta críticamente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Relacionar datos: correlación y regresión',
    'Estudio de la correlación y la regresión con una investigación estadística de dos variables del contexto e interpretación crítica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '4°' AND c.trimestre = 3;
