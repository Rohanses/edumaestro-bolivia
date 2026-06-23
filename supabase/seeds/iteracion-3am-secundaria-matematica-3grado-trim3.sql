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
