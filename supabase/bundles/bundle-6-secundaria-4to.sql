-- ===================================================================
-- EduMaestro · Catalogo SEP · Secundaria 4 (6 areas x 3 trimestres)
-- Bundle regenerado 2026-06-19 (fix apostrofo Cal Orcko en 3bj).
-- PRERREQUISITO: schema-v2.sql ya ejecutado.
-- ===================================================================

-- ----------- iteracion-3bc-secundaria-matematica-4grado-trim1.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bc — Secundaria · Matemática · 4° Grado · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec (trigonometría del triángulo rectángulo) →
--   trigonometría avanzada: el círculo trigonométrico, las identidades y
--   ecuaciones, los triángulos oblicuángulos y las funciones trigonométricas.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','4°',1,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio del círculo trigonométrico, las identidades y ecuaciones trigonométricas, la resolución de triángulos oblicuángulos y las funciones trigonométricas, aplicándolos a la modelización de fenómenos del contexto, para fortalecer el razonamiento, la abstracción y la representación gráfica.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en trigonometría avanzada y funciones periódicas. Verbo: Desarrollamos.'),
('Secundaria','Matemática','4°',1,1,
 'Aplicamos las razones y funciones trigonométricas, las identidades y ecuaciones y las leyes de senos y cosenos en la resolución de problemas y la modelización de fenómenos periódicos del contexto, desarrollando el cálculo, la argumentación y la interpretación de gráficas con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, modelización y gráficas. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','4°',1,
 'El círculo trigonométrico y las funciones de cualquier ángulo',
 'El círculo trigonométrico (radio unitario). La medida de ángulos en grados y radianes y su conversión. Los ángulos en los cuatro cuadrantes y el signo de las razones trigonométricas. Las razones trigonométricas de ángulos notables y de cualquier ángulo (ángulos de referencia). Los ángulos coterminales y negativos. La generalización de seno, coseno y tangente a cualquier ángulo. La representación en el círculo unitario.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','4°',1,
 'Identidades y ecuaciones trigonométricas',
 'Las identidades trigonométricas fundamentales (recíprocas, por cociente y pitagóricas: sen²x + cos²x = 1). La demostración y la verificación de identidades sencillas. La simplificación de expresiones trigonométricas. Las ecuaciones trigonométricas básicas y su resolución (hallar los ángulos que las satisfacen). Las soluciones en un intervalo. La aplicación a la resolución de problemas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','4°',1,
 'La resolución de triángulos oblicuángulos',
 'Los triángulos oblicuángulos (sin ángulo recto). La ley o teorema de los senos. La ley o teorema de los cosenos. El cálculo de lados y ángulos desconocidos en triángulos cualesquiera. El área de un triángulo con datos trigonométricos. Las aplicaciones a la topografía, la navegación, la construcción y la medición indirecta de distancias y ángulos del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','4°',1,
 'Las funciones trigonométricas y los fenómenos periódicos',
 'Las funciones trigonométricas como funciones (seno, coseno, tangente). Sus gráficas y características: dominio, rango, período y amplitud. Las transformaciones (amplitud, período, desfase). La función seno y coseno como modelo de fenómenos periódicos (las mareas, las estaciones, las ondas, los ciclos). La interpretación y la modelización de fenómenos cíclicos del contexto natural y productivo.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El círculo trigonométrico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='El círculo trigonométrico y las funciones de cualquier ángulo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos el giro de las manecillas de un reloj o de una rueda y nos preguntamos cómo medir las razones trigonométricas cuando el ángulo pasa de 90°, 180° o da una vuelta completa. Los estudiantes recuperan las razones trigonométricas del triángulo rectángulo de 3° y descubren que el círculo trigonométrico permite extenderlas a cualquier ángulo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el CÍRCULO TRIGONOMÉTRICO (radio unitario), la medida de ángulos en GRADOS y RADIANES y su conversión. Estudiamos los ángulos en los cuatro CUADRANTES y el SIGNO de las razones, los ángulos de REFERENCIA, COTERMINALES y NEGATIVOS, y la generalización de SENO, COSENO y TANGENTE a cualquier ángulo, representándolos en el círculo unitario. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes convierten ángulos entre grados y radianes y determinan el signo y el valor de las razones trigonométricas de ángulos en los distintos cuadrantes usando los ángulos de referencia. Construyen un círculo trigonométrico con los ángulos notables y sus razones, y resuelven ejercicios variados, presentando sus procedimientos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el círculo trigonométrico? ¿Cómo lo aprendí? ¿Por qué necesitamos extender la trigonometría a cualquier ángulo? ¿Qué ventaja tiene medir en radianes? ¿Cómo me ayuda el círculo unitario a recordar los signos? Valoramos la matemática por su capacidad de generalizar y ampliar lo que ya sabemos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y perseverancia en el trabajo trigonométrico y valora la matemática por su capacidad de generalizar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el círculo trigonométrico, los radianes y las razones trigonométricas de un ángulo cualquiera en los cuatro cuadrantes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Convierte ángulos entre grados y radianes y determina el signo y el valor de las razones trigonométricas de cualquier ángulo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El círculo trigonométrico',
    'Estudio del círculo trigonométrico y las razones de cualquier ángulo con la conversión grados-radianes y los ángulos de referencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Identidades y ecuaciones trigonométricas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Identidades y ecuaciones trigonométricas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Comprobamos con varios ángulos que sen²x + cos²x siempre da 1. Los estudiantes verifican esta y otras relaciones y se preguntan por qué se cumplen siempre. Recuperan las razones trigonométricas del círculo y descubren las identidades trigonométricas, igualdades que valen para todo ángulo, y las ecuaciones trigonométricas, que solo se cumplen para ciertos ángulos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las IDENTIDADES TRIGONOMÉTRICAS fundamentales (RECÍPROCAS, por COCIENTE y PITAGÓRICAS, como sen²x + cos²x = 1) y aprendemos a DEMOSTRAR y VERIFICAR identidades sencillas y a SIMPLIFICAR expresiones trigonométricas. Estudiamos las ECUACIONES TRIGONOMÉTRICAS básicas y su resolución (hallar los ángulos que las satisfacen) y las soluciones en un intervalo dado. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes verifican y demuestran identidades trigonométricas sencillas paso a paso y simplifican expresiones. Resuelven ecuaciones trigonométricas básicas hallando todas las soluciones en un intervalo, y crean y resuelven un ejercicio que intercambian con un compañero para su verificación, presentando sus procedimientos justificados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las identidades y ecuaciones trigonométricas? ¿Cómo lo aprendí? ¿Qué diferencia hay entre una identidad y una ecuación? ¿Por qué una identidad vale para todo ángulo? ¿Qué estrategia me ayudó a demostrar? Valoramos el rigor de la demostración matemática como camino hacia la certeza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor lógico y perseverancia y valora la demostración matemática como camino hacia la certeza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las identidades trigonométricas fundamentales y las ecuaciones trigonométricas básicas y su resolución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Verifica y demuestra identidades, simplifica expresiones y resuelve ecuaciones trigonométricas en un intervalo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Identidades y ecuaciones trigonométricas',
    'Estudio de las identidades y ecuaciones trigonométricas con la demostración de identidades y la resolución de ecuaciones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Triángulos cualesquiera: senos y cosenos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='La resolución de triángulos oblicuángulos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos medir la distancia entre dos puntos separados por un río o un obstáculo, formando un triángulo que no tiene ángulo recto. Los estudiantes ven que la trigonometría del triángulo rectángulo de 3° no basta. Descubren la necesidad de leyes que funcionen en triángulos cualesquiera: las leyes de los senos y de los cosenos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos los TRIÁNGULOS OBLICUÁNGULOS (sin ángulo recto) y enunciamos la LEY DE LOS SENOS y la LEY DE LOS COSENOS. Aprendemos a calcular LADOS y ÁNGULOS desconocidos en cualquier triángulo según los datos disponibles, y a calcular el ÁREA de un triángulo con datos trigonométricos. Estudiamos las aplicaciones a la topografía, la navegación y la construcción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes resuelven triángulos oblicuángulos eligiendo la ley adecuada (senos o cosenos) según los datos, y calculan áreas. Realizan una medición indirecta real (la distancia entre dos puntos inaccesibles, formando un triángulo y midiendo ángulos y un lado) aplicando las leyes, y presentan el procedimiento y el resultado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la resolución de triángulos oblicuángulos? ¿Cómo lo aprendí? ¿Cómo decido si usar la ley de senos o la de cosenos? ¿Cómo me permite medir lo inaccesible? ¿En qué oficios se usa (topografía, navegación)? Valoramos la trigonometría como herramienta poderosa para medir y resolver problemas reales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la trigonometría como herramienta práctica para medir y resolver problemas reales y demuestra precisión en la medición.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los triángulos oblicuángulos y las leyes de los senos y de los cosenos y su aplicación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Resuelve triángulos oblicuángulos con las leyes de senos y cosenos y realiza una medición indirecta del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Triángulos cualesquiera: senos y cosenos',
    'Estudio de la resolución de triángulos oblicuángulos con las leyes de senos y cosenos y una medición indirecta real.',
    'productiva', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ondas matemáticas: funciones trigonométricas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=1 AND titulo='Las funciones trigonométricas y los fenómenos periódicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos fenómenos que se repiten con regularidad: el día y la noche, las estaciones, las mareas, el latido del corazón, una onda de sonido. Los estudiantes notan que suben y bajan en ciclos. Recuperan las funciones de 3° y el círculo trigonométrico, y descubren que las funciones seno y coseno modelan estos fenómenos periódicos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos las FUNCIONES TRIGONOMÉTRICAS (seno, coseno, tangente) como funciones, sus GRÁFICAS y características: DOMINIO, RANGO, PERÍODO y AMPLITUD. Estudiamos las TRANSFORMACIONES (amplitud, período, desfase) y cómo las funciones seno y coseno MODELAN FENÓMENOS PERIÓDICOS (mareas, estaciones, ondas, ciclos), interpretando y modelando fenómenos cíclicos del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes grafican funciones seno y coseno identificando su período y amplitud y el efecto de las transformaciones. Modelan un fenómeno periódico real (las horas de luz a lo largo del año, una onda) con una función trigonométrica y la usan para predecir valores, presentando su modelo y su interpretación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones trigonométricas y los fenómenos periódicos? ¿Cómo lo aprendí? ¿Por qué tantos fenómenos de la naturaleza son periódicos? ¿Cómo modela una función seno una onda o un ciclo? ¿Qué me dicen el período y la amplitud? Valoramos la matemática para describir y predecir los ritmos y ciclos de la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática para describir y predecir los ritmos y ciclos de la naturaleza y demuestra rigor en el análisis gráfico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las funciones trigonométricas, sus gráficas (período, amplitud, desfase) y su uso como modelo de fenómenos periódicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Grafica funciones trigonométricas con sus transformaciones y modela un fenómeno periódico del contexto con una función seno o coseno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ondas matemáticas: funciones trigonométricas',
    'Estudio de las funciones trigonométricas y su gráfica con la modelización de un fenómeno periódico del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '4°' AND c.trimestre = 1;


-- ----------- iteracion-3bd-secundaria-matematica-4grado-trim2.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bd — Secundaria · Matemática · 4° Grado · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 (trigonometría) → la función exponencial, los
--   logaritmos y la función logarítmica, y la geometría analítica de las
--   cónicas (circunferencia, parábola, elipse e hipérbola).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','4°',2,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de la función exponencial, los logaritmos y la geometría analítica de las cónicas, aplicándolos a la modelización de fenómenos de crecimiento y a la representación de curvas, para fortalecer la abstracción, el cálculo y la interpretación gráfica.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en funciones exponenciales/logarítmicas y cónicas. Verbo: Desarrollamos.'),
('Secundaria','Matemática','4°',2,1,
 'Aplicamos la función exponencial y logarítmica al estudio del crecimiento y el decaimiento y la geometría analítica de las cónicas a la representación de curvas en situaciones del contexto, desarrollando el cálculo, la modelización y la interpretación gráfica con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, modelización y gráficas. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','4°',2,
 'La función exponencial',
 'La función exponencial (y = a^x) y su gráfica. El crecimiento y el decaimiento exponencial. Las características: dominio, rango y comportamiento. El número e (noción). Las aplicaciones: el crecimiento poblacional, el interés compuesto, la desintegración radiactiva y la propagación. Las ecuaciones exponenciales sencillas. La modelización de fenómenos de crecimiento y decaimiento del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','4°',2,
 'Los logaritmos y la función logarítmica',
 'El logaritmo como operación inversa de la potenciación. La definición y las propiedades de los logaritmos (producto, cociente, potencia). Los logaritmos decimales y naturales. El cálculo de logaritmos. La función logarítmica (y = log_a x) como inversa de la exponencial y su gráfica. Las ecuaciones logarítmicas sencillas. Las aplicaciones (escalas logarítmicas: pH, Richter, decibeles). La resolución de problemas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','4°',2,
 'Geometría analítica: la circunferencia y la parábola',
 'Las secciones cónicas (panorama). La circunferencia como lugar geométrico: su ecuación canónica y general; el centro y el radio. La parábola como lugar geométrico: su ecuación, el vértice, el foco, la directriz y el eje. La construcción y el análisis de estas curvas en el plano cartesiano. Las aplicaciones (antenas parabólicas, faros, trayectorias, arcos). La resolución de problemas del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Matemática','4°',2,
 'Geometría analítica: la elipse y la hipérbola',
 'La elipse como lugar geométrico: su ecuación canónica, los focos, los ejes y los vértices, y la excentricidad (noción). La hipérbola como lugar geométrico: su ecuación, los focos, los ejes y las asíntotas. La construcción y el análisis de ambas curvas. Las aplicaciones de las cónicas (las órbitas de los planetas, la arquitectura, la óptica). El reconocimiento de las cónicas en la naturaleza y la tecnología.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El poder del crecimiento exponencial"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=2 AND titulo='La función exponencial';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Analizamos cómo se duplica una bacteria, cómo crece un ahorro a interés compuesto o cómo se propaga un rumor o una enfermedad. Los estudiantes elaboran tablas y notan que las cantidades crecen cada vez más rápido. Recuperan las progresiones geométricas de 3° y descubren la función exponencial y su crecimiento explosivo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la FUNCIÓN EXPONENCIAL (y = a^x) y su GRÁFICA, el CRECIMIENTO y el DECAIMIENTO exponencial y sus características (dominio, rango, comportamiento), con una noción del número e. Estudiamos las APLICACIONES (crecimiento poblacional, interés compuesto, desintegración radiactiva, propagación) y la resolución de ECUACIONES EXPONENCIALES sencillas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes grafican funciones exponenciales de crecimiento y de decaimiento y resuelven ecuaciones exponenciales sencillas. Modelan un fenómeno real (el crecimiento de una población, la propagación de algo, el interés de un ahorro) con una función exponencial y la usan para hacer predicciones, presentando su modelo y su interpretación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la función exponencial? ¿Cómo lo aprendí? ¿Por qué el crecimiento exponencial es tan rápido y a veces peligroso (epidemias, deudas)? ¿Dónde lo veo en la naturaleza y la economía? ¿Cómo me ayuda a predecir? Valoramos la matemática para comprender y anticipar los fenómenos de crecimiento del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la matemática para comprender y anticipar fenómenos de crecimiento y demuestra rigor en la modelización.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la función exponencial, su gráfica, el crecimiento y decaimiento y sus aplicaciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Grafica funciones exponenciales, resuelve ecuaciones exponenciales sencillas y modela un fenómeno de crecimiento del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder del crecimiento exponencial',
    'Estudio de la función exponencial y el crecimiento/decaimiento con la modelización de un fenómeno real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los logaritmos: la operación inversa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=2 AND titulo='Los logaritmos y la función logarítmica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Nos preguntamos: si una población se duplica cada año, ¿en cuántos años se hará diez veces mayor? Para responder, necesitamos "deshacer" la exponencial. Los estudiantes recuperan la función exponencial y descubren su operación inversa: el logaritmo. Observan escalas conocidas como el pH o la de Richter, que son logarítmicas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el LOGARITMO como operación INVERSA de la potenciación: su definición y sus PROPIEDADES (producto, cociente, potencia), los logaritmos DECIMALES y NATURALES y su cálculo. Estudiamos la FUNCIÓN LOGARÍTMICA (y = log_a x) como inversa de la exponencial y su gráfica, las ECUACIONES logarítmicas sencillas y las ESCALAS LOGARÍTMICAS (pH, Richter, decibeles). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan logaritmos aplicando sus propiedades, resuelven ecuaciones logarítmicas y exponenciales sencillas con ayuda de los logaritmos, y grafican la función logarítmica. Investigan una escala logarítmica real (la de Richter de los sismos o el pH) y explican por qué es logarítmica, presentando sus cálculos y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los logaritmos? ¿Cómo lo aprendí? ¿Por qué el logaritmo "deshace" la exponencial? ¿Por qué usamos escalas logarítmicas para los sismos o el sonido? ¿Qué propiedad me resultó más útil? Valoramos los logaritmos como herramienta para manejar magnitudes muy grandes y resolver problemas de crecimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor y perseverancia en el cálculo logarítmico y valora los logaritmos para manejar magnitudes muy grandes.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende el logaritmo como inverso de la potenciación, sus propiedades, la función logarítmica y las escalas logarítmicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula logaritmos con sus propiedades, resuelve ecuaciones logarítmicas y exponenciales y analiza una escala logarítmica real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los logaritmos: la operación inversa',
    'Estudio de los logaritmos y la función logarítmica con sus propiedades y el análisis de una escala logarítmica real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Circunferencia y parábola en el plano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=2 AND titulo='Geometría analítica: la circunferencia y la parábola';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Cortamos un cono (con plastilina o una imagen) en distintos ángulos y obtenemos un círculo, una elipse, una parábola y una hipérbola. Los estudiantes observan estas "secciones cónicas" en antenas, faros, arcos y trayectorias. Recuperan la geometría analítica de la recta de 3° y descubren cómo describir curvas con ecuaciones: la circunferencia y la parábola. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Presentamos las SECCIONES CÓNICAS. Sistematizamos la CIRCUNFERENCIA como lugar geométrico: su ECUACIÓN canónica y general, el CENTRO y el RADIO. Estudiamos la PARÁBOLA como lugar geométrico: su ECUACIÓN, el VÉRTICE, el FOCO, la DIRECTRIZ y el eje. Aprendemos a construir y analizar estas curvas en el plano y sus aplicaciones (antenas parabólicas, faros, arcos, trayectorias). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes escriben la ecuación de circunferencias y parábolas a partir de sus elementos, las grafican y, dada una ecuación, identifican su centro, radio o vértice y foco. Analizan una aplicación real (la forma parabólica de una antena o de un arco) explicando la propiedad geométrica que la hace útil, y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la circunferencia y la parábola? ¿Cómo lo aprendí? ¿Cómo se unen el álgebra y la geometría para describir curvas? ¿Por qué las antenas y los faros son parabólicos? ¿Dónde veo cónicas en la tecnología? Valoramos la geometría analítica para describir y aprovechar las curvas en la ciencia y la tecnología. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Valora la unión del álgebra y la geometría para describir curvas y demuestra precisión y orden en el trabajo en el plano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la circunferencia y la parábola como lugares geométricos, sus ecuaciones y sus elementos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Escribe, grafica y analiza ecuaciones de circunferencias y parábolas y explica una aplicación real de estas cónicas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Circunferencia y parábola en el plano',
    'Estudio de la circunferencia y la parábola como cónicas con sus ecuaciones, su graficado y aplicaciones tecnológicas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Elipse e hipérbola: las cónicas del cosmos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°'
      AND trimestre=2 AND titulo='Geometría analítica: la elipse y la hipérbola';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Dibujamos una elipse con dos chinchetas y un hilo, y observamos que los planetas giran alrededor del Sol en órbitas elípticas. Hablamos de las trayectorias hiperbólicas de algunos cometas. Los estudiantes recuperan la circunferencia y la parábola y completan las cónicas con la elipse y la hipérbola, presentes en el cosmos y la tecnología. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la ELIPSE como lugar geométrico: su ECUACIÓN canónica, los FOCOS, los EJES, los VÉRTICES y la EXCENTRICIDAD. Estudiamos la HIPÉRBOLA como lugar geométrico: su ECUACIÓN, los FOCOS, los ejes y las ASÍNTOTAS. Aprendemos a construir y analizar ambas curvas y sus APLICACIONES (las órbitas planetarias, la arquitectura, la óptica), reconociendo las cónicas en la naturaleza y la tecnología. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes escriben y grafican ecuaciones de elipses e hipérbolas e identifican sus focos, ejes y asíntotas. Investigan una aplicación real de estas cónicas (las órbitas de los planetas según Kepler, una cúpula elíptica) y elaboran un "catálogo de las cónicas" con su ecuación, su forma y un ejemplo real, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la elipse y la hipérbola? ¿Cómo lo aprendí? ¿Por qué los planetas se mueven en elipses? ¿Cómo se unen la matemática y el cosmos en las cónicas? ¿Dónde más veo estas curvas? Valoramos la matemática como lenguaje que describe desde el movimiento de los planetas hasta las obras humanas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra asombro ante la presencia de la matemática en el cosmos y valora las cónicas como lenguaje de la ciencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la elipse y la hipérbola como lugares geométricos, sus ecuaciones, sus elementos y sus aplicaciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Escribe, grafica y analiza ecuaciones de elipses e hipérbolas e investiga una aplicación real de las cónicas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Elipse e hipérbola: las cónicas del cosmos',
    'Estudio de la elipse y la hipérbola con sus ecuaciones y un catálogo de las cónicas con aplicaciones reales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '4°' AND c.trimestre = 2;


-- ----------- iteracion-3be-secundaria-matematica-4grado-trim3.sql -----------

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


-- ----------- iteracion-3bf-secundaria-comunicacion-4grado-trim1.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bf — Secundaria · Comunicación y Lenguajes · 4° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec → la lingüística y los niveles de la lengua, la
--   literatura universal antigua y medieval, el discurso y la pragmática, y
--   los textos discontinuos y multimodales.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',1,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la lingüística, la literatura universal antigua y medieval, el discurso y la pragmática y los textos multimodales, para fortalecer el pensamiento crítico, la expresión y la apreciación de la cultura literaria universal.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en lingüística, literatura universal y discurso. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','4°',1,1,
 'Analizamos la estructura de la lengua y el discurso, la literatura universal clásica y medieval y los textos multimodales, valorando la lengua como sistema y la literatura como patrimonio de la humanidad, para comunicarnos con criterio crítico e intercultural.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis lingüístico y literario. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',1,
 'La lingüística y los niveles de la lengua',
 'La lingüística como ciencia del lenguaje. El lenguaje, la lengua y el habla. Los niveles de análisis de la lengua: fonético-fonológico (sonidos), morfológico (palabras y su formación), sintáctico (oración), léxico-semántico (significado) y pragmático (uso). La formación de palabras (derivación, composición). El signo lingüístico y el sistema de la lengua. La lengua como construcción social y en evolución.',
 1, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','4°',1,
 'Los orígenes de la literatura universal',
 'La literatura universal y sus grandes épocas. La literatura de la Antigüedad: la mitología, la épica (la Ilíada, la Odisea, el Mahabharata, el Popol Vuh) y la tragedia clásica. La literatura medieval (los cantares de gesta, la poesía trovadoresca, la Divina Comedia). Los temas universales (el viaje, el héroe, el amor, la muerte). La lectura y el comentario de fragmentos representativos. El valor de los clásicos.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',1,
 'El discurso y la pragmática',
 'El discurso como uso del lenguaje en contexto. La pragmática: la enunciación, el emisor, el receptor y la situación. Los actos de habla (afirmar, preguntar, ordenar, prometer). La intención comunicativa y el significado según el contexto. La cortesía y la ironía. El sobreentendido, la presuposición y la inferencia. La coherencia y la cohesión del discurso. El análisis pragmático de textos de la vida cotidiana.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','4°',1,
 'Los textos discontinuos y multimodales',
 'Los textos discontinuos: tablas, gráficos, esquemas, mapas, infografías, formularios. Los textos multimodales que combinan palabra, imagen y diseño. La lectura e interpretación de la información presentada de forma no lineal. La relación entre el texto verbal y el visual. La producción de textos multimodales (una infografía, un afiche) para comunicar información con claridad. La alfabetización visual y de datos.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La ciencia del lenguaje"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='La lingüística y los niveles de la lengua';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Tomamos una sola frase y la "desarmamos": sus sonidos, sus palabras y cómo se forman, su estructura, su significado y su uso según quién la diga. Los estudiantes descubren que la lengua se puede estudiar en varios niveles. Recuperan la semiótica de 3° y se acercan a la lingüística como la ciencia que estudia el lenguaje. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LINGÜÍSTICA como ciencia del lenguaje y la distinción LENGUAJE-LENGUA-HABLA. Estudiamos los NIVELES de análisis: FONÉTICO-FONOLÓGICO (sonidos), MORFOLÓGICO (palabras y su formación: derivación y composición), SINTÁCTICO (oración), LÉXICO-SEMÁNTICO (significado) y PRAGMÁTICO (uso). Reflexionamos sobre el SIGNO LINGÜÍSTICO, el sistema de la lengua y su evolución como construcción social. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan palabras y oraciones en los distintos niveles (forman palabras por derivación y composición, identifican estructuras, exploran significados). Investigan cómo cambia la lengua (palabras nuevas, préstamos, regionalismos) y elaboran un breve estudio o glosario sobre un fenómeno lingüístico de su entorno, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lingüística y los niveles de la lengua? ¿Cómo lo aprendí? ¿Por qué el lenguaje se puede estudiar científicamente? ¿Qué nivel me resultó más interesante? ¿Cómo cambia y vive la lengua? Valoramos la lengua como un sistema complejo y vivo y la lingüística como herramienta para comprenderlo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la lengua como un sistema complejo y vivo y demuestra interés y rigor en el estudio científico del lenguaje.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la lingüística, la distinción lengua-habla y los niveles de análisis de la lengua (fonológico, morfológico, sintáctico, semántico, pragmático).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza palabras y oraciones en los distintos niveles e investiga un fenómeno lingüístico de su entorno.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La ciencia del lenguaje',
    'Estudio de la lingüística y los niveles de la lengua con el análisis lingüístico y un estudio de un fenómeno del entorno.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los orígenes de la literatura universal"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Los orígenes de la literatura universal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un mito o un fragmento de una gran epopeya (la Odisea, el Popol Vuh) y conversamos sobre por qué estas historias se cuentan desde hace miles de años. Los estudiantes reconocen temas que siguen vigentes (el viaje, el héroe, la lucha). Recuperan las corrientes literarias de 3° y se remontan a los orígenes de la literatura universal. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA UNIVERSAL y sus grandes épocas. La ANTIGÜEDAD: la MITOLOGÍA, la ÉPICA (la Ilíada, la Odisea, el Mahabharata, el POPOL VUH) y la TRAGEDIA clásica. La literatura MEDIEVAL (cantares de gesta, poesía trovadoresca, la Divina Comedia). Identificamos los TEMAS UNIVERSALES (el viaje, el héroe, el amor, la muerte) y leemos y comentamos fragmentos representativos, valorando los clásicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes leen y analizan un fragmento de una obra clásica (origen, contexto, tema universal, personajes) y lo comparan con un relato de la tradición de los pueblos de Bolivia que comparta un tema similar. Elaboran un comentario o una exposición sobre la vigencia de los clásicos y la universalidad de ciertos temas, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los orígenes de la literatura universal? ¿Cómo lo aprendí? ¿Por qué historias tan antiguas nos siguen hablando hoy? ¿Qué temas universales reconozco también en nuestra cultura? ¿Por qué leer a los clásicos? Valoramos la literatura universal como patrimonio de la humanidad y puente entre las culturas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura universal como patrimonio de la humanidad y puente entre culturas y aprecia los clásicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los orígenes de la literatura universal (mitología, épica, tragedia y literatura medieval) y sus temas universales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un fragmento de una obra clásica y lo compara con un relato de la tradición de los pueblos de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los orígenes de la literatura universal',
    'Estudio de la literatura universal antigua y medieval con el análisis de un clásico y su comparación con la tradición boliviana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El discurso y la intención: la pragmática"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='El discurso y la pragmática';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Analizamos frases cuyo significado depende del contexto: "¡Qué frío hace aquí!" puede ser una observación o un pedido de cerrar la ventana. Los estudiantes notan que decimos más de lo que las palabras dicen. Recuperan las funciones del lenguaje y la semiótica y descubren la pragmática: el estudio del lenguaje en uso. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el DISCURSO como uso del lenguaje en CONTEXTO y la PRAGMÁTICA: la ENUNCIACIÓN (emisor, receptor, situación), los ACTOS DE HABLA (afirmar, preguntar, ordenar, prometer) y la INTENCIÓN comunicativa según el contexto. Estudiamos la CORTESÍA y la IRONÍA, el SOBREENTENDIDO, la PRESUPOSICIÓN y la INFERENCIA, y la coherencia y la cohesión del discurso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan pragmáticamente textos y diálogos reales (una conversación, un chiste, una publicidad, un mensaje irónico) identificando la intención, los actos de habla, los sobreentendidos y la cortesía. Crean diálogos donde el significado dependa del contexto y los representan, explicando el análisis pragmático, y los presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el discurso y la pragmática? ¿Cómo lo aprendí? ¿Por qué a veces decimos algo y queremos decir otra cosa? ¿Cómo influye el contexto en el significado? ¿Cómo me ayuda esto a comunicarme y entender mejor? Valoramos la comunicación consciente del contexto y la intención para entendernos mejor y con respeto. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación consciente del contexto y la intención y demuestra respeto y cortesía en sus interacciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el discurso, la pragmática, los actos de habla, la intención según el contexto y los sobreentendidos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza pragmáticamente textos y diálogos identificando la intención, los actos de habla y los sobreentendidos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El discurso y la intención: la pragmática',
    'Estudio del discurso y la pragmática con el análisis de la intención y los actos de habla en textos y diálogos reales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Leer el mundo: textos multimodales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=1 AND titulo='Los textos discontinuos y multimodales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos una infografía, un gráfico de barras, un mapa y un afiche y notamos que comunican mucha información sin ser un texto "corrido". Los estudiantes interpretan estos formatos y comentan dónde los encuentran (noticias, redes, manuales). Recuperan el análisis del discurso mediático de 3° y descubren los textos discontinuos y multimodales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos los TEXTOS DISCONTINUOS (tablas, gráficos, esquemas, mapas, INFOGRAFÍAS, formularios) y los MULTIMODALES (que combinan PALABRA, IMAGEN y DISEÑO). Estudiamos la LECTURA e interpretación de la información no lineal, la relación entre el texto VERBAL y el VISUAL, la producción de textos multimodales para comunicar con claridad y la ALFABETIZACIÓN VISUAL y de datos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes interpretan y extraen información de textos discontinuos (un gráfico, una infografía, una tabla) respondiendo preguntas y detectando posibles distorsiones visuales. Luego producen su propio texto multimodal (una infografía o un afiche) sobre un tema de interés comunitario, cuidando la relación entre texto e imagen, y lo presentan y difunden. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los textos multimodales? ¿Cómo lo aprendí? ¿Por qué hoy es importante saber leer gráficos e infografías? ¿Cómo puede un gráfico engañar? ¿Cómo combino texto e imagen para comunicar mejor? Valoramos la alfabetización visual y de datos como competencia clave para informarse y comunicar en el mundo actual. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la alfabetización visual y de datos como competencia para informarse críticamente y comunicar con responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende los textos discontinuos y multimodales, la relación entre texto e imagen y la lectura de información no lineal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Interpreta textos discontinuos detectando distorsiones y produce un texto multimodal (infografía o afiche) para la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Leer el mundo: textos multimodales',
    'Estudio de los textos discontinuos y multimodales con la interpretación de gráficos y la producción de una infografía.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '4°' AND c.trimestre = 1;


-- ----------- iteracion-3bg-secundaria-comunicacion-4grado-trim2.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bg — Secundaria · Comunicación y Lenguajes · 4° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 → la literatura universal moderna, la
--   literatura del siglo XX y las vanguardias, la comunicación social y los
--   medios, y el discurso, la retórica y la oratoria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',2,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura universal moderna y del siglo XX, la comunicación social y los medios y el discurso y la retórica, para fortalecer el pensamiento crítico, la expresión y la apreciación de la cultura literaria.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura moderna y contemporánea y comunicación. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','4°',2,1,
 'Analizamos la literatura universal moderna y del siglo XX, los medios y la opinión pública y el discurso retórico, valorando la literatura como expresión humana y la comunicación como ejercicio crítico y democrático.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en análisis literario y comunicación crítica. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',2,
 'La literatura universal moderna',
 'La literatura moderna: del Renacimiento al siglo XIX. El Renacimiento y el Siglo de Oro español (Cervantes, el Quijote). El Barroco. El Neoclasicismo y la Ilustración. El Romanticismo y el Realismo en Europa. Los grandes autores y obras universales. La relación entre la literatura y las grandes transformaciones históricas. La lectura y el comentario de fragmentos representativos.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',2,
 'La literatura del siglo XX y las vanguardias',
 'La literatura del siglo XX. Las vanguardias literarias (futurismo, surrealismo, creacionismo). La renovación de la narrativa (el flujo de conciencia, la ruptura del tiempo). La poesía contemporánea. El teatro moderno. La literatura comprometida y la de posguerra. Los grandes autores universales del siglo XX. La diversidad de voces y la apertura del canon. La lectura crítica de textos contemporáneos.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',2,
 'La comunicación social, los medios y la opinión pública',
 'La comunicación social y los procesos de comunicación masiva. La teoría de la comunicación (emisor, mensaje, medio, audiencia). Los medios de comunicación y su rol social. La opinión pública y su formación. La agenda mediática y el poder de los medios. La comunicación digital, las redes y las plataformas. La desinformación, las noticias falsas y la posverdad. El derecho a la información y la responsabilidad comunicativa.',
 4, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','4°',2,
 'El discurso, la retórica y la oratoria',
 'El discurso persuasivo y la retórica clásica y moderna. Las partes del discurso y la estructura del mensaje persuasivo. Los recursos retóricos y las figuras de persuasión. El ethos, el pathos y el logos (la credibilidad, la emoción y la razón). La oratoria y el discurso público. La preparación y la exposición de un discurso. La argumentación ética frente a la manipulación. La palabra como herramienta de liderazgo y participación.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Del Quijote al Realismo: la literatura moderna"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='La literatura universal moderna';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento del Quijote y comentamos cómo, hace siglos, ya hablaba de ideales, locura y realidad de una forma muy moderna. Los estudiantes reconocen obras universales que han escuchado nombrar. Recuperan los orígenes de la literatura universal de 4° T1 y avanzan a la literatura moderna, del Renacimiento al siglo XIX. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA MODERNA (del Renacimiento al siglo XIX): el RENACIMIENTO y el SIGLO DE ORO español (CERVANTES y el Quijote), el BARROCO, el Neoclasicismo y la ILUSTRACIÓN, y el ROMANTICISMO y el REALISMO europeos, con sus grandes autores y obras. Analizamos la relación entre la literatura y las grandes transformaciones históricas y leemos fragmentos representativos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes investigan un movimiento o autor de la literatura moderna (su contexto, su obra, su aporte) y elaboran una exposición o línea de tiempo. Analizan un fragmento de una obra representativa relacionándola con su época, y presentan sus trabajos valorando la riqueza de la literatura moderna universal. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura universal moderna? ¿Cómo lo aprendí? ¿Cómo refleja la literatura las transformaciones de su época? ¿Qué obra o autor me gustaría leer? ¿Por qué siguen siendo universales? Valoramos la literatura moderna universal como expresión del pensamiento y la sensibilidad de la humanidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura moderna universal como expresión del pensamiento humano y cultiva el gusto por la lectura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura universal moderna (Renacimiento, Barroco, Romanticismo, Realismo) y su relación con la historia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un movimiento o autor de la literatura moderna y analiza un fragmento relacionándolo con su época.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Del Quijote al Realismo: la literatura moderna',
    'Estudio de la literatura universal moderna con la investigación de un movimiento o autor y el análisis de un fragmento.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Romper las reglas: el siglo XX y las vanguardias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='La literatura del siglo XX y las vanguardias';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema vanguardista (un caligrama, un poema surrealista) que rompe con la forma tradicional. Los estudiantes reaccionan ante lo inusual y conversan sobre por qué los artistas del siglo XX quisieron romper las reglas. Recuperan las vanguardias de 3° y la literatura moderna de 4° y profundizan en la literatura del siglo XX. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la LITERATURA DEL SIGLO XX y las VANGUARDIAS (futurismo, SURREALISMO, creacionismo), la renovación de la NARRATIVA (flujo de conciencia, ruptura del tiempo), la POESÍA contemporánea, el TEATRO moderno y la literatura COMPROMETIDA y de posguerra. Reconocemos a los grandes autores universales del siglo XX y la apertura del canon a nuevas voces, con lectura crítica de textos contemporáneos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes analizan un texto vanguardista o contemporáneo identificando su ruptura con la tradición y su propuesta. Crean su propio texto vanguardista (un caligrama, un poema surrealista, un microrrelato experimental) inspirándose en un movimiento, y lo comparten en una muestra creativa del aula, explicando su intención. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura del siglo XX y las vanguardias? ¿Cómo lo aprendí? ¿Por qué los artistas quisieron romper con las formas tradicionales? ¿Qué sentí al crear un texto experimental? ¿Cómo amplía esto mi idea de literatura? Valoramos la creatividad, la innovación y la libertad de la expresión artística. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la creatividad, la innovación y la libertad de la expresión artística y disfruta de la creación literaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la literatura del siglo XX, las vanguardias y la renovación de los géneros literarios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza un texto vanguardista o contemporáneo y crea un texto experimental inspirado en un movimiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Romper las reglas: el siglo XX y las vanguardias',
    'Estudio de la literatura del siglo XX y las vanguardias con el análisis y la creación de un texto experimental.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los medios y la opinión pública"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='La comunicación social, los medios y la opinión pública';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Observamos qué temas son "tendencia" en redes y noticias en un día y conversamos sobre por qué algunos asuntos ocupan toda la atención y otros no. Los estudiantes reflexionan sobre cómo se forma lo que "todos opinan". Recuperan el análisis del discurso mediático de 3° y profundizan en la comunicación social y la opinión pública. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la COMUNICACIÓN SOCIAL y la comunicación masiva, la TEORÍA de la comunicación (emisor, mensaje, MEDIO, AUDIENCIA) y el ROL SOCIAL de los medios. Estudiamos la OPINIÓN PÚBLICA y su formación, la AGENDA MEDIÁTICA y el poder de los medios, la comunicación DIGITAL y las redes, la DESINFORMACIÓN y la POSVERDAD, y el derecho a la información y la responsabilidad comunicativa. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En grupos, los estudiantes analizan cómo distintos medios y redes cubren un mismo tema y cómo construyen la opinión pública, detectando sesgos, agenda y posibles desinformaciones. Elaboran un decálogo de consumo crítico de medios o una campaña contra la desinformación, que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los medios y la opinión pública? ¿Cómo lo aprendí? ¿Cómo se forma lo que "todos piensan"? ¿Qué poder tienen los medios y las redes? ¿Cómo me protejo de la desinformación? Valoramos el consumo crítico de los medios y el derecho a una información veraz como pilares de la democracia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Asume un consumo crítico de los medios y valora el derecho a una información veraz como pilar de la democracia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la comunicación social, la formación de la opinión pública, la agenda mediática y la desinformación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Analiza la cobertura mediática de un tema detectando sesgos y desinformación y elabora una campaña de consumo crítico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los medios y la opinión pública',
    'Estudio de la comunicación social y la opinión pública con el análisis de la cobertura mediática y una campaña de consumo crítico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El poder de la palabra: retórica y oratoria"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=2 AND titulo='El discurso, la retórica y la oratoria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Escuchamos o leemos un gran discurso histórico (de un líder social, un fragmento célebre) y analizamos qué lo hace tan poderoso: las ideas, las emociones, la credibilidad del orador. Los estudiantes identifican esos ingredientes. Recuperan la oratoria y la argumentación de 2° y 3° y profundizan en la retórica como arte de persuadir. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el DISCURSO PERSUASIVO y la RETÓRICA clásica y moderna: las PARTES del discurso, la estructura del mensaje persuasivo y los RECURSOS y FIGURAS de persuasión. Estudiamos el ETHOS, el PATHOS y el LOGOS (credibilidad, emoción y razón), la ORATORIA y el discurso público, su preparación y exposición, y la ARGUMENTACIÓN ÉTICA frente a la MANIPULACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes preparan y pronuncian un discurso persuasivo sobre un tema de interés social, aplicando conscientemente el ethos, el pathos y el logos y los recursos retóricos, con una estructura clara. Se evalúan con una pauta entre pares, distinguiendo la persuasión ética de la manipulación, y reflexionan sobre su desempeño. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la retórica y la oratoria? ¿Cómo lo aprendí? ¿Qué hace persuasivo a un discurso (ethos, pathos, logos)? ¿Cómo distingo persuadir de manipular? ¿Cómo uso la palabra con responsabilidad y liderazgo? Valoramos la palabra como herramienta de liderazgo, participación y transformación usada con ética. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la palabra como herramienta de liderazgo y participación y asume la argumentación ética frente a la manipulación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la retórica, la estructura del discurso persuasivo y el ethos, el pathos y el logos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Prepara y pronuncia un discurso persuasivo aplicando el ethos, el pathos, el logos y los recursos retóricos con ética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder de la palabra: retórica y oratoria',
    'Estudio de la retórica y la oratoria con la preparación y pronunciación de un discurso persuasivo ético.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '4°' AND c.trimestre = 2;


-- ----------- iteracion-3bh-secundaria-comunicacion-4grado-trim3.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bh — Secundaria · Comunicación y Lenguajes · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la literatura latinoamericana, la literatura boliviana,
--   la sociolingüística y la identidad, y un proyecto de creación literaria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',3,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura latinoamericana y boliviana, la sociolingüística y la identidad y un proyecto de creación literaria, para fortalecer la apreciación literaria, la identidad cultural y la expresión creativa.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura latinoamericana-boliviana, sociolingüística y creación. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','4°',3,1,
 'Valoramos la literatura latinoamericana y boliviana y la diversidad lingüística, y producimos una obra de creación literaria, asumiendo la lengua y la literatura como expresión de la identidad y el pensamiento crítico al concluir el cuarto grado.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en identidad cultural y producción creativa. Verbo: Valoramos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',3,
 'La literatura latinoamericana',
 'El panorama de la literatura latinoamericana. La literatura precolombina y de la Colonia. El modernismo (Rubén Darío). Las vanguardias latinoamericanas (César Vallejo, Pablo Neruda, Gabriela Mistral). El "boom" y el realismo mágico (García Márquez, Cortázar, Vargas Llosa, Juan Rulfo). La literatura contemporánea y las nuevas voces. Los temas latinoamericanos (la identidad, lo social, lo real maravilloso). La lectura y el análisis crítico de obras representativas.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',3,
 'La literatura boliviana',
 'El panorama de la literatura boliviana. La literatura oral de los pueblos indígena originarios. Los autores clásicos (Adela Zamudio, Franz Tamayo, Ricardo Jaimes Freyre, Alcides Arguedas, Óscar Alfaro). La novela del Chaco y la narrativa social (Augusto Céspedes, Néstor Taboada Terán). La poesía boliviana. Los autores y las voces contemporáneas. Los temas de la literatura boliviana. La lectura y la valoración de obras nacionales.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',3,
 'Lengua, sociolingüística e identidad',
 'La sociolingüística: la relación entre la lengua y la sociedad. La diversidad lingüística de Bolivia: el castellano y los idiomas oficiales. El bilingüismo y el plurilingüismo. Las actitudes lingüísticas, el prestigio y la discriminación lingüística. La normalización y la revitalización de las lenguas originarias. La descolonización lingüística. La lengua como derecho y como parte de la identidad cultural. La política lingüística del Estado Plurinacional.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',3,
 'Proyecto de creación literaria',
 'La integración de la apreciación y la producción literaria en un proyecto creativo. La planificación de una obra de creación: un poemario, una colección de cuentos, una pieza teatral, una crónica o una antología. El proceso de escritura creativa: la idea, el borrador, la revisión y la edición. Los recursos literarios al servicio de la expresión. La identidad y la voz propia. La difusión de la obra (recital, publicación, muestra) y la valoración del proceso creativo.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El realismo mágico y la voz de América Latina"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='La literatura latinoamericana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento del realismo mágico y un poema de Neruda o Vallejo y conversamos sobre cómo la literatura latinoamericana mira nuestra realidad con voz propia. Los estudiantes reconocen autores y obras de nuestro continente. Recuperan la literatura latinoamericana de 3° y la sistematizan en un panorama más completo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el panorama de la LITERATURA LATINOAMERICANA: la precolombina y de la Colonia, el MODERNISMO (Rubén Darío), las VANGUARDIAS (César Vallejo, Pablo Neruda, Gabriela Mistral), el BOOM y el REALISMO MÁGICO (García Márquez, Cortázar, Vargas Llosa, Juan Rulfo) y la literatura contemporánea. Identificamos los TEMAS latinoamericanos (identidad, lo social, lo real maravilloso) y analizamos obras representativas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante o grupo elige un autor u obra de la literatura latinoamericana, la lee y elabora un análisis literario o una reseña crítica (contexto, temas, estilo, valoración). Comparten sus lecturas en una "tertulia latinoamericana" del aula, recomendando obras y reconociendo la voz propia de nuestro continente. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura latinoamericana? ¿Cómo lo aprendí? ¿Cómo expresa nuestra identidad y realidad esta literatura? ¿Qué autor u obra me marcó? ¿Por qué es valiosa la voz propia de América Latina? Valoramos la literatura latinoamericana como expresión de la identidad, la memoria y la creatividad de Nuestra América. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura latinoamericana como expresión de la identidad de Nuestra América y cultiva el hábito lector crítico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de la literatura latinoamericana (modernismo, vanguardias, boom, realismo mágico) y sus temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee y analiza críticamente una obra latinoamericana y elabora una reseña o análisis literario con su valoración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El realismo mágico y la voz de América Latina',
    'Estudio del panorama de la literatura latinoamericana con el análisis crítico de una obra y una tertulia literaria.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las letras de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='La literatura boliviana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema de Adela Zamudio y un fragmento de una novela del Chaco, y escuchamos un relato de la tradición oral de un pueblo. Los estudiantes reconocen la riqueza de la literatura boliviana. Recuperan los autores bolivianos vistos en 2° y 3° y los integran en un panorama más completo de las letras nacionales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el panorama de la LITERATURA BOLIVIANA: la literatura ORAL de los pueblos indígena originarios, los autores CLÁSICOS (Adela ZAMUDIO, Franz TAMAYO, Ricardo Jaimes Freyre, Alcides ARGUEDAS, Óscar Alfaro), la NOVELA DEL CHACO y la narrativa social (Augusto Céspedes, Néstor Taboada Terán), la POESÍA y las voces CONTEMPORÁNEAS. Identificamos los temas de la literatura boliviana y leemos y valoramos obras nacionales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan un autor o una obra de la literatura boliviana y elaboran un análisis o reseña, y recopilan o registran un texto de la literatura oral de su región (un mito, una leyenda, un canto). Organizan una "antología de las letras de Bolivia" del aula y la presentan, valorando el patrimonio literario nacional. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana? ¿Cómo lo aprendí? ¿Por qué es importante conocer y valorar a nuestros autores? ¿Qué obra boliviana me gustaría leer? ¿Cómo preservamos la literatura oral de nuestros pueblos? Valoramos la literatura boliviana como patrimonio, memoria e identidad de nuestro Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como patrimonio, memoria e identidad y aprecia la literatura oral de los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de la literatura boliviana, sus autores, géneros y temas y la literatura oral de los pueblos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un autor u obra boliviana y recopila y registra un texto de la literatura oral de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las letras de Bolivia',
    'Estudio del panorama de la literatura boliviana con una antología del aula y la recopilación de literatura oral de la región.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Lengua, identidad y diversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='Lengua, sociolingüística e identidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre las lenguas que se hablan en nuestras familias y comunidades, y sobre experiencias en que una lengua fue valorada o despreciada. Los estudiantes comparten palabras en lenguas originarias y reflexionan sobre por qué algunas lenguas pierden hablantes. Recuperan las variedades de la lengua de 2° y profundizan en la sociolingüística. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la SOCIOLINGÜÍSTICA (lengua y sociedad): la DIVERSIDAD LINGÜÍSTICA de Bolivia (el castellano y los idiomas oficiales), el BILINGÜISMO y el PLURILINGÜISMO, las ACTITUDES lingüísticas, el prestigio y la DISCRIMINACIÓN LINGÜÍSTICA, la NORMALIZACIÓN y la REVITALIZACIÓN de las lenguas originarias, la DESCOLONIZACIÓN LINGÜÍSTICA y la lengua como DERECHO e identidad en la política lingüística del Estado Plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan la situación de una lengua originaria de Bolivia (número de hablantes, vitalidad, esfuerzos de revitalización) y elaboran un perfil o un mapa lingüístico. Proponen acciones para valorar y revitalizar las lenguas originarias (un glosario, una campaña, registrar saberes de los abuelos) y las presentan, rechazando la discriminación lingüística. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lengua, la sociedad y la identidad? ¿Cómo lo aprendí? ¿Por qué cada lengua es un tesoro que debemos cuidar? ¿Por qué existe discriminación lingüística y cómo la combato? ¿Cómo valoro las lenguas originarias? Valoramos la diversidad lingüística como riqueza, derecho e identidad y nos comprometemos con la revitalización de las lenguas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la diversidad lingüística como riqueza, derecho e identidad, rechaza la discriminación lingüística y apoya la revitalización de las lenguas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la sociolingüística, la diversidad lingüística de Bolivia, la discriminación lingüística y la revitalización de las lenguas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga la situación de una lengua originaria de Bolivia y propone acciones para su valoración y revitalización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lengua, identidad y diversidad',
    'Estudio de la sociolingüística y la diversidad lingüística de Bolivia con la investigación y propuestas de revitalización de una lengua originaria.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Crear con palabras: proyecto literario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='Proyecto de creación literaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre qué nos gustaría crear: poemas, cuentos, una obra de teatro, crónicas de nuestra comunidad. Los estudiantes comparten ideas y temas que quieren expresar con su propia voz. Integran toda la apreciación literaria del año y eligen, de forma democrática, un proyecto de creación literaria para cerrar el cuarto grado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la PLANIFICACIÓN de una OBRA DE CREACIÓN (un poemario, una colección de cuentos, una pieza teatral, una crónica o una antología) y el PROCESO DE ESCRITURA CREATIVA: la idea, el BORRADOR, la REVISIÓN y la EDICIÓN. Estudiamos los RECURSOS LITERARIOS al servicio de la expresión, la IDENTIDAD y la VOZ PROPIA, y las formas de DIFUSIÓN de la obra (recital, publicación, muestra). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes desarrollan su proyecto de creación literaria: planifican, escriben un primer borrador, lo revisan con retroalimentación de pares y lo editan, aplicando los recursos literarios y cuidando su voz propia. Reúnen las obras en una antología, un recital o una muestra literaria y la difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al crear mi obra literaria? ¿Cómo lo aprendí? ¿Cómo encontré mi voz propia? ¿Qué recursos literarios usé y cómo mejoré con la revisión? ¿Qué sentí al compartir mi creación? Valoramos la escritura creativa como expresión de la identidad, la sensibilidad y la voz propia al cerrar el cuarto grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la escritura creativa como expresión de la identidad y la voz propia y disfruta y respeta la creación literaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la planificación de una obra de creación y el proceso de escritura creativa (idea, borrador, revisión, edición).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, escribe, revisa y difunde una obra de creación literaria aplicando recursos literarios con voz propia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Crear con palabras: proyecto literario',
    'Proyecto de creación literaria (poemario, cuentos, teatro o crónica) con el proceso completo de escritura creativa y su difusión.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '4°' AND c.trimestre = 3;


-- ----------- iteracion-3bi-secundaria-biologiageografia-4grado-trim1.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bi — Secundaria · Biología-Geografía · 4° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec (genética, evolución, geografía de Bolivia) →
--   biología celular y molecular: el metabolismo, la genética molecular, la
--   biotecnología y la genómica, y la biodiversidad y la clasificación.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','4°',1,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio del metabolismo celular, la genética molecular, la biotecnología y la biodiversidad, a través de la investigación, para fortalecer el pensamiento científico y la valoración de la vida en sus distintas escalas.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en metabolismo, genética molecular y biodiversidad. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','4°',1,1,
 'Investigamos los procesos del metabolismo celular, la base molecular de la herencia, los avances de la biotecnología y la diversidad de la vida, relacionando la biología con la conservación y el cuidado de la Madre Tierra, para asumir una conciencia científica y ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y conciencia científica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','4°',1,
 'El metabolismo celular y la energía',
 'El metabolismo: anabolismo (construcción) y catabolismo (degradación). El ATP como moneda energética de la célula. La respiración celular: la obtención de energía a partir de la glucosa (glucólisis y respiración aeróbica, panorama). La fotosíntesis en detalle: las fases y la transformación de la energía luminosa en química. La relación entre fotosíntesis y respiración. El flujo de energía en los seres vivos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',1,
 'La genética molecular',
 'La estructura del ADN (doble hélice, nucleótidos, bases nitrogenadas). La replicación del ADN. El dogma central de la biología molecular. La síntesis de proteínas: la transcripción (ADN → ARN) y la traducción (ARN → proteína). El código genético. La relación entre genes y proteínas y el control de los caracteres. Las mutaciones a nivel molecular. La importancia de la información genética para la vida.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',1,
 'La biotecnología y la genómica',
 'La biotecnología moderna basada en la genética molecular. La ingeniería genética y el ADN recombinante. Los organismos genéticamente modificados (transgénicos): usos y debates. El Proyecto Genoma Humano y la genómica. Las aplicaciones en la medicina (terapia génica, vacunas), la agricultura y la industria. La bioética y los límites de la manipulación genética. Los debates informados sobre la biotecnología y la vida.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',1,
 'La biodiversidad y la clasificación de la vida',
 'La biodiversidad: genética, de especies y de ecosistemas. La clasificación moderna de los seres vivos: los dominios y los reinos. Los criterios de clasificación (la sistemática y la filogenia). La nomenclatura científica (binomial). La megadiversidad de Bolivia y sus ecorregiones. Las especies endémicas y en peligro. La importancia de conservar la biodiversidad para la vida y el equilibrio del planeta.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La energía de la célula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='El metabolismo celular y la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Nos preguntamos: cuando corremos, ¿de dónde sacamos energía?, ¿por qué respiramos más rápido?, ¿cómo "fabrica" su alimento una planta? Los estudiantes relacionan el alimento, el oxígeno y la energía. Recuperan la célula y la fotosíntesis de 2° y profundizan en el metabolismo celular y la energía a nivel molecular. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el METABOLISMO: ANABOLISMO y CATABOLISMO, y el ATP como moneda energética de la célula. Estudiamos la RESPIRACIÓN CELULAR (obtención de energía de la glucosa: glucólisis y respiración aeróbica) y la FOTOSÍNTESIS en detalle (sus fases y la transformación de la energía luminosa en química). Analizamos la RELACIÓN entre fotosíntesis y respiración y el FLUJO DE ENERGÍA en los seres vivos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema que compare la fotosíntesis y la respiración celular (reactivos, productos, energía) mostrando cómo se complementan en el flujo de energía. Realizan o documentan una experiencia sencilla (la liberación de O₂ por una planta acuática a la luz) y la interpretan, presentando sus conclusiones sobre la energía de la vida. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el metabolismo celular? ¿Cómo lo aprendí? ¿Por qué fotosíntesis y respiración son procesos complementarios? ¿De dónde viene, en el fondo, la energía de mi cuerpo (del Sol)? ¿Cómo se conecta con el flujo de energía de los ecosistemas? Valoramos la maravilla de los procesos de la vida y su conexión con la energía del Sol y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro y rigor ante los procesos de la vida y valora la conexión de la energía celular con el Sol y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el metabolismo, el ATP, la respiración celular y la fotosíntesis y su relación en el flujo de energía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Compara la fotosíntesis y la respiración celular en un esquema e interpreta una experiencia sobre la energía de la vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía de la célula',
    'Estudio del metabolismo celular (respiración y fotosíntesis) con un esquema comparativo y una experiencia sobre la energía de la vida.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El código de la vida: genética molecular"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='La genética molecular';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de la doble hélice del ADN y conversamos sobre cómo una molécula puede contener "las instrucciones" de un ser vivo. Los estudiantes recuperan los genes y la herencia de 3° y se preguntan cómo el ADN determina nuestras características. Descubren la genética molecular: el lenguaje químico de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la estructura del ADN (DOBLE HÉLICE, nucleótidos, BASES NITROGENADAS) y su REPLICACIÓN. Estudiamos el DOGMA CENTRAL y la SÍNTESIS DE PROTEÍNAS: la TRANSCRIPCIÓN (ADN → ARN) y la TRADUCCIÓN (ARN → proteína), y el CÓDIGO GENÉTICO. Relacionamos los GENES con las PROTEÍNAS y el control de los caracteres, y las MUTACIONES a nivel molecular. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen un modelo del ADN (con materiales o un esquema) y simulan la transcripción y la traducción de una secuencia sencilla usando el código genético para obtener una "proteína". Explican cómo una mutación en el ADN puede cambiar la proteína, y presentan sus modelos comprendiendo el flujo de la información genética. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la genética molecular? ¿Cómo lo aprendí? ¿Cómo una molécula guarda las instrucciones de la vida? ¿Cómo se traduce el ADN en proteínas? ¿Qué implica entender el código genético? Valoramos el conocimiento de la base molecular de la vida con asombro y responsabilidad científica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro y responsabilidad científica ante la base molecular de la vida y el poder de la información genética.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la estructura del ADN, su replicación, la síntesis de proteínas (transcripción y traducción) y el código genético.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye un modelo del ADN y simula la transcripción y la traducción de una secuencia con el código genético.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El código de la vida: genética molecular',
    'Estudio de la genética molecular (ADN, síntesis de proteínas) con un modelo del ADN y la simulación de transcripción y traducción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Editar la vida: biotecnología y genómica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='La biotecnología y la genómica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de noticias actuales: insulina producida por bacterias, cultivos transgénicos, pruebas de ADN, terapias génicas. Los estudiantes conversan sobre lo asombroso y lo inquietante de poder "editar" la vida. Recuperan la genética molecular y la biotecnología de 3° y profundizan en la biotecnología moderna y la genómica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOTECNOLOGÍA moderna basada en la genética molecular: la INGENIERÍA GENÉTICA y el ADN RECOMBINANTE, los organismos TRANSGÉNICOS (usos y debates), el PROYECTO GENOMA HUMANO y la GENÓMICA. Estudiamos las aplicaciones en la MEDICINA (terapia génica, vacunas), la agricultura y la industria, y la BIOÉTICA y los límites de la manipulación genética. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan una aplicación de la biotecnología (una vacuna, un cultivo transgénico, una terapia génica) con sus beneficios y riesgos, y organizan un debate sobre un dilema bioético (la edición genética, los transgénicos, la clonación) defendiendo posturas con argumentos científicos y éticos. Elaboran conclusiones equilibradas y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biotecnología y la genómica? ¿Cómo lo aprendí? ¿Hasta dónde debe llegar la ciencia al manipular la vida? ¿Cómo sopeso los beneficios y los riesgos? ¿Cómo formo una opinión informada? Valoramos la ciencia al servicio de la vida con responsabilidad ética y respeto por la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la ciencia al servicio de la vida con responsabilidad ética y asume una posición informada ante los dilemas bioéticos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la ingeniería genética, el ADN recombinante, los transgénicos, la genómica y sus aplicaciones y la bioética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una aplicación biotecnológica y argumenta en un debate bioético sopesando beneficios, riesgos y ética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Editar la vida: biotecnología y genómica',
    'Estudio de la biotecnología moderna y la genómica con la investigación de una aplicación y un debate bioético.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El árbol de la vida: biodiversidad y clasificación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='La biodiversidad y la clasificación de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hacemos una lista de seres vivos muy distintos (una bacteria, un hongo, un helecho, un cóndor, una llama) y tratamos de agruparlos según su parentesco. Los estudiantes notan la enorme diversidad de la vida y la riqueza de Bolivia. Recuperan los reinos de 2° y la evolución de 3° y profundizan en la biodiversidad y la clasificación moderna. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIODIVERSIDAD (genética, de especies y de ecosistemas) y la CLASIFICACIÓN moderna de los seres vivos: los DOMINIOS y los REINOS. Estudiamos los criterios de clasificación (la SISTEMÁTICA y la FILOGENIA) y la NOMENCLATURA CIENTÍFICA binomial. Destacamos la MEGADIVERSIDAD de Bolivia, sus ecorregiones, las especies ENDÉMICAS y en peligro y la importancia de conservar la biodiversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un árbol o esquema de clasificación de un grupo de seres vivos usando criterios científicos y la nomenclatura binomial. Investigan la biodiversidad de su ecorregión o una especie endémica de Bolivia (su clasificación, su estado de conservación) y proponen acciones de conservación, que presentan valorando la megadiversidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biodiversidad y la clasificación? ¿Cómo lo aprendí? ¿Por qué clasificar a los seres vivos nos ayuda a entender la vida? ¿Por qué Bolivia es un país megadiverso? ¿Cómo protejo esa diversidad? Valoramos la biodiversidad de Bolivia como patrimonio de la humanidad y asumimos su conservación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la megadiversidad de Bolivia como patrimonio de la humanidad y asume compromisos para su conservación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biodiversidad, la clasificación moderna (dominios y reinos), la filogenia y la nomenclatura binomial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un esquema de clasificación con nomenclatura binomial e investiga la biodiversidad de su ecorregión proponiendo su conservación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El árbol de la vida: biodiversidad y clasificación',
    'Estudio de la biodiversidad y la clasificación moderna con un esquema de clasificación y la investigación de la megadiversidad de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '4°' AND c.trimestre = 1;


-- ----------- iteracion-3bj-secundaria-biologiageografia-4grado-trim2.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bj — Secundaria · Biología-Geografía · 4° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 (biología molecular) → las ciencias de la
--   Tierra: la geología y la tectónica, los minerales y las rocas, la
--   historia de la Tierra y la dinámica externa (atmósfera, hidrosfera, clima).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','4°',2,1,
 'Desarrollamos la comprensión científica del planeta mediante el estudio de la geología y la tectónica de placas, los minerales y las rocas, la historia de la Tierra y la dinámica de la atmósfera y la hidrosfera, a través de la investigación, para fortalecer el pensamiento científico y el cuidado del territorio.',
 1, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante A: énfasis en geología, recursos, historia de la Tierra y clima. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','4°',2,1,
 'Investigamos la dinámica interna y externa de la Tierra, los minerales y las rocas, el tiempo geológico y los procesos atmosféricos y climáticos, relacionando las ciencias de la Tierra con los recursos y el territorio de Bolivia, para asumir una conciencia científica y ambiental.',
 2, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y relación ciencia-territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','4°',2,
 'La geología y la tectónica de placas',
 'La geología como ciencia de la Tierra. La estructura interna de la Tierra (corteza, manto, núcleo). La teoría de la tectónica de placas y la deriva continental. Los bordes de placas (divergentes, convergentes, transformantes). La dinámica interna: los terremotos (sismología, escalas) y los volcanes. La formación de las montañas (orogénesis): los Andes. El riesgo sísmico y volcánico en Bolivia y los Andes.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',2,
 'Los minerales, las rocas y los recursos',
 'Los minerales: definición, propiedades y clasificación. Las rocas: ígneas, sedimentarias y metamórficas. El ciclo de las rocas. Los recursos minerales y energéticos del subsuelo. La geología de Bolivia y su riqueza mineral (estaño, plata, zinc, litio) e hidrocarburífera (gas). La explotación responsable de los recursos geológicos. La relación entre la geología, los recursos y el desarrollo productivo de Bolivia.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','4°',2,
 'La historia de la Tierra y los fósiles',
 'El origen y la edad de la Tierra. El tiempo geológico y su escala (eones, eras, períodos). Los grandes acontecimientos de la historia de la Tierra (la aparición de la vida, las grandes extinciones). Los fósiles y la paleontología: cómo se forman y qué nos dicen. La datación de las rocas y los estratos. Los fósiles de Bolivia (las huellas de dinosaurios de Cal Orck''o). La Tierra como un planeta en constante cambio.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',2,
 'La atmósfera, la hidrosfera y el clima',
 'La dinámica externa de la Tierra. La atmósfera: capas, composición y fenómenos. La hidrosfera: el ciclo del agua y las masas de agua. La energía solar y la circulación atmosférica. El tiempo y el clima: los factores y los elementos. Los grandes climas del mundo y los biomas. La meteorología y la predicción. La modelación del relieve por los agentes externos (erosión). El clima de Bolivia y sus pisos ecológicos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La Tierra en movimiento: tectónica de placas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='La geología y la tectónica de placas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa del mundo y notamos que las costas de África y Sudamérica "encajan" como un rompecabezas. Hablamos de terremotos y volcanes recientes y de cómo se formó la cordillera de los Andes. Los estudiantes recuperan la estructura de la Tierra de 1° y descubren la tectónica de placas que explica la dinámica del planeta. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOLOGÍA y la ESTRUCTURA INTERNA de la Tierra (corteza, manto, núcleo). Estudiamos la TECTÓNICA DE PLACAS y la DERIVA CONTINENTAL, los BORDES de placas (divergentes, convergentes, transformantes), la dinámica interna (los TERREMOTOS, su sismología y escalas, y los VOLCANES) y la formación de las MONTAÑAS (orogénesis de los ANDES), con el riesgo sísmico y volcánico en Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa o esquema de las placas tectónicas y los bordes, señalando dónde se ubican Bolivia y los Andes, y explican con la tectónica un fenómeno real (un terremoto, un volcán, la formación de los Andes). Investigan el riesgo sísmico de su región y proponen medidas de prevención, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la tectónica de placas? ¿Cómo lo aprendí? ¿Cómo explica una sola teoría los terremotos, los volcanes y las montañas? ¿Por qué los Andes existen? ¿Cómo me preparo ante el riesgo sísmico? Valoramos las ciencias de la Tierra para comprender nuestro planeta y prevenir desastres. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora las ciencias de la Tierra para comprender el planeta y asume actitudes de prevención ante el riesgo sísmico y volcánico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la estructura interna de la Tierra, la tectónica de placas, los terremotos, los volcanes y la orogénesis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa de placas tectónicas, explica un fenómeno geológico e investiga el riesgo sísmico de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La Tierra en movimiento: tectónica de placas',
    'Estudio de la geología y la tectónica de placas con un mapa de placas y el análisis del riesgo sísmico de la región.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Minerales y rocas: la riqueza del subsuelo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='Los minerales, las rocas y los recursos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos muestras de rocas y minerales (o imágenes) y conversamos sobre la histórica riqueza minera de Bolivia: la plata del Cerro Rico, el estaño, el litio. Los estudiantes distinguen rocas y minerales del entorno. Recuperan la tectónica y los recursos de Bolivia ya vistos y profundizan en los minerales, las rocas y su aprovechamiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los MINERALES (definición, propiedades y clasificación) y las ROCAS (ÍGNEAS, SEDIMENTARIAS y METAMÓRFICAS) y el CICLO DE LAS ROCAS. Estudiamos los RECURSOS minerales y energéticos del subsuelo y la geología de BOLIVIA y su riqueza mineral (estaño, plata, zinc, LITIO) e hidrocarburífera (gas), con la explotación RESPONSABLE y su relación con el desarrollo productivo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes clasifican rocas y minerales por sus propiedades y elaboran un esquema del ciclo de las rocas. Investigan un recurso geológico de Bolivia (su origen geológico, su explotación, su importancia económica y su impacto ambiental) y proponen criterios de aprovechamiento responsable, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los minerales, las rocas y los recursos? ¿Cómo lo aprendí? ¿Por qué Bolivia es rica en minerales? ¿Cómo se forman a lo largo de millones de años? ¿Cómo aprovecharlos de forma responsable y sostenible? Valoramos la riqueza geológica de Bolivia y el compromiso con su aprovechamiento responsable para las futuras generaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la riqueza geológica de Bolivia y asume el compromiso con su aprovechamiento responsable y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los minerales, los tipos de rocas, el ciclo de las rocas y los recursos geológicos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica rocas y minerales, esquematiza el ciclo de las rocas e investiga un recurso geológico de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Minerales y rocas: la riqueza del subsuelo',
    'Estudio de los minerales, las rocas y el ciclo de las rocas con la investigación de un recurso geológico de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El libro de la Tierra: tiempo geológico y fósiles"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='La historia de la Tierra y los fósiles';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hablamos de las huellas de dinosaurios de Cal Orck''o en Sucre y de los fósiles. Los estudiantes se preguntan cómo sabemos qué pasó hace millones de años, si nadie estuvo allí. Recuperan la evolución de 3° y descubren que las rocas y los fósiles son el "libro" que guarda la historia de la Tierra y de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el ORIGEN y la EDAD de la Tierra y el TIEMPO GEOLÓGICO y su escala (eones, ERAS, períodos). Estudiamos los grandes ACONTECIMIENTOS de la historia de la Tierra (la aparición de la vida, las grandes EXTINCIONES), los FÓSILES y la PALEONTOLOGÍA (cómo se forman y qué nos dicen), la DATACIÓN de las rocas y los ESTRATOS, y los fósiles de Bolivia (Cal Orck''o), como un planeta en cambio constante. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen una línea de tiempo geológico a escala (donde la historia humana ocupa apenas un instante) ubicando los grandes acontecimientos. Investigan un fósil o un sitio paleontológico de Bolivia y elaboran una ficha explicando qué nos enseña sobre el pasado, que presentan valorando el patrimonio paleontológico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la historia de la Tierra y los fósiles? ¿Cómo lo aprendí? ¿Qué tan reciente es la humanidad en la historia del planeta? ¿Qué nos enseñan los fósiles? ¿Por qué cuidar el patrimonio paleontológico? Valoramos la inmensidad del tiempo geológico y el patrimonio fósil de Bolivia como memoria de la vida en la Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la inmensidad del tiempo geológico y el patrimonio fósil de Bolivia como memoria de la vida en la Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el tiempo geológico, las eras, las grandes extinciones, los fósiles y la datación de las rocas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye una línea de tiempo geológico a escala e investiga un fósil o sitio paleontológico de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El libro de la Tierra: tiempo geológico y fósiles',
    'Estudio de la historia de la Tierra y los fósiles con una línea de tiempo geológico y la investigación de un sitio paleontológico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Aire, agua y clima: la dinámica externa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='La atmósfera, la hidrosfera y el clima';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos el estado del tiempo de la semana y conversamos sobre por qué el altiplano es frío y los llanos cálidos, aunque estén en el mismo país. Los estudiantes relacionan el Sol, el aire, el agua y el relieve con el clima. Recuperan la atmósfera y los climas de Bolivia ya vistos y profundizan en la dinámica externa de la Tierra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la DINÁMICA EXTERNA: la ATMÓSFERA (capas, composición, fenómenos), la HIDROSFERA (el CICLO DEL AGUA y las masas de agua), la ENERGÍA SOLAR y la CIRCULACIÓN ATMOSFÉRICA. Distinguimos el TIEMPO y el CLIMA (factores y elementos), los grandes CLIMAS del mundo y los BIOMAS, la METEOROLOGÍA, la EROSIÓN y el modelado del relieve, y el clima de Bolivia y sus PISOS ECOLÓGICOS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes interpretan climogramas o mapas climáticos y explican el clima de una región de Bolivia según sus factores (latitud, altitud, relieve). Realizan un registro meteorológico sencillo de varios días (temperatura, viento, nubosidad) y lo analizan, relacionando el clima con la vida y la producción, y presentan sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la atmósfera, la hidrosfera y el clima? ¿Cómo lo aprendí? ¿Por qué el clima varía tanto en Bolivia? ¿Cuál es la diferencia entre tiempo y clima? ¿Cómo influye el clima en la vida y la producción? Valoramos la comprensión del clima para adaptarnos, producir y cuidar el equilibrio de la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la comprensión del clima para adaptarse y producir y asume el cuidado del equilibrio de la atmósfera y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la atmósfera, la hidrosfera, el ciclo del agua, la diferencia entre tiempo y clima y los climas del mundo y de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta climogramas, explica el clima de una región de Bolivia y realiza y analiza un registro meteorológico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Aire, agua y clima: la dinámica externa',
    'Estudio de la atmósfera, la hidrosfera y el clima con la interpretación de climogramas y un registro meteorológico del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '4°' AND c.trimestre = 2;


-- ----------- iteracion-3bk-secundaria-biologiageografia-4grado-trim3.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bk — Secundaria · Biología-Geografía · 4° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la Tierra en el universo (astronomía), la biosfera y los
--   biomas mundiales, los ciclos biogeoquímicos, y la crisis ambiental global
--   y la sostenibilidad planetaria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','4°',3,1,
 'Desarrollamos la comprensión científica del cosmos y la biosfera mediante el estudio de la Tierra en el universo, los biomas mundiales, los ciclos biogeoquímicos y la crisis ambiental global, para fortalecer el pensamiento científico y el compromiso con la sostenibilidad de la vida y la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en astronomía, biomas, ciclos y sostenibilidad. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','4°',3,1,
 'Investigamos el universo y la posición de la Tierra, los grandes biomas y los ciclos de la materia y la crisis ambiental planetaria, asumiendo compromisos de conservación y sostenibilidad en armonía con la Madre Tierra al concluir el cuarto grado.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en sostenibilidad y compromiso planetario. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','4°',3,
 'La Tierra en el universo',
 'El universo y su origen (el Big Bang, noción). Las galaxias, las estrellas y el sistema solar. El Sol y los planetas. La Tierra como planeta: sus movimientos (rotación y traslación) y sus consecuencias (el día y la noche, las estaciones, las zonas climáticas). La Luna y sus fases; los eclipses y las mareas. La astronomía y su historia. La observación del cielo y la cosmovisión astronómica de los pueblos andinos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',3,
 'La biosfera y los biomas del mundo',
 'La biosfera como el conjunto de la vida en el planeta. Los grandes biomas terrestres (selva, sabana, desierto, bosque templado, taiga, tundra, pradera) y acuáticos. Los factores que determinan los biomas (clima, latitud, altitud). La distribución de la vida en la Tierra. Los biomas de América y de Bolivia. La adaptación de los seres vivos a cada bioma. La biodiversidad como expresión de la biosfera.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','4°',3,
 'Los ciclos biogeoquímicos y el equilibrio del planeta',
 'El flujo de la materia en la biosfera. Los ciclos biogeoquímicos: el ciclo del agua, del carbono, del nitrógeno, del oxígeno y del fósforo. La interconexión de los ciclos y el equilibrio de los ecosistemas. La importancia de los ciclos para la vida. La alteración humana de los ciclos (el exceso de CO₂, la contaminación con nitrógeno). La relación entre los ciclos y los problemas ambientales globales. El planeta como un sistema integrado.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','4°',3,
 'La crisis ambiental global y la sostenibilidad planetaria',
 'Los grandes problemas ambientales planetarios: el cambio climático, la pérdida de biodiversidad, la deforestación, la contaminación de los océanos y la crisis del agua. Los límites del planeta y la huella ecológica. El desarrollo sostenible y los Objetivos de Desarrollo Sostenible (ODS). La acción climática y los acuerdos internacionales. El Vivir Bien y los derechos de la Madre Tierra. El compromiso de la juventud con la sostenibilidad y el futuro del planeta.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Un punto azul: la Tierra en el universo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='La Tierra en el universo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Miramos imágenes del cosmos y de la Tierra vista desde el espacio (el "punto azul"). Conversamos sobre por qué hay día y noche, por qué cambian las estaciones y qué saberes astronómicos tenían los pueblos andinos. Los estudiantes recuperan la estructura de la Tierra y la geografía ya vistas y amplían la mirada al universo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el UNIVERSO y su origen (el BIG BANG), las GALAXIAS, las ESTRELLAS y el SISTEMA SOLAR (el Sol y los planetas). Estudiamos la TIERRA como planeta: sus MOVIMIENTOS (rotación y traslación) y sus consecuencias (día y noche, ESTACIONES, zonas climáticas), la LUNA y sus FASES, los ECLIPSES y las mareas, la ASTRONOMÍA y la COSMOVISIÓN astronómica de los pueblos andinos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen un modelo del sistema solar o una maqueta que explique los movimientos de la Tierra y el origen de las estaciones, el día y la noche. Investigan la astronomía de los pueblos andinos (la Cruz del Sur, las Pléyades/Qutu, el solsticio y el Año Nuevo Andino) y la relacionan con la ciencia, presentando sus modelos y hallazgos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Tierra en el universo? ¿Cómo lo aprendí? ¿Por qué hay estaciones y fases de la Luna? ¿Qué significa que la Tierra sea un pequeño punto en el cosmos? ¿Qué sabían los pueblos andinos del cielo? Valoramos la astronomía, el asombro ante el universo y los saberes astronómicos de nuestros pueblos, y el cuidado de nuestro único hogar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro ante el universo, valora los saberes astronómicos de los pueblos andinos y el cuidado de la Tierra como único hogar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el universo, el sistema solar y los movimientos de la Tierra y sus consecuencias (estaciones, día y noche, fases lunares).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye un modelo de los movimientos de la Tierra e investiga la astronomía de los pueblos andinos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Un punto azul: la Tierra en el universo',
    'Estudio del universo y los movimientos de la Tierra con un modelo del sistema solar y la astronomía de los pueblos andinos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los grandes paisajes vivos: los biomas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='La biosfera y los biomas del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Comparamos paisajes muy distintos: la selva amazónica, el desierto, la tundra, el altiplano. Los estudiantes notan que en cada uno viven plantas y animales adaptados a su clima. Recuperan los ecosistemas y la biodiversidad ya vistos y descubren la biosfera y los grandes biomas del mundo, donde se distribuye la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOSFERA y los grandes BIOMAS terrestres (selva, sabana, desierto, bosque templado, taiga, TUNDRA, pradera) y acuáticos. Estudiamos los FACTORES que los determinan (clima, LATITUD, ALTITUD) y la distribución de la vida en la Tierra. Analizamos los biomas de AMÉRICA y de BOLIVIA, las ADAPTACIONES de los seres vivos a cada bioma y la biodiversidad como expresión de la biosfera. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa de los biomas del mundo o de Bolivia y una ficha de un bioma (clima, vegetación, fauna, adaptaciones). En grupos, comparan dos biomas muy distintos y explican cómo el clima y la latitud/altitud determinan la vida, relacionándolo con los pisos ecológicos de Bolivia, y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biosfera y los biomas? ¿Cómo lo aprendí? ¿Por qué la vida se distribuye en grandes biomas? ¿Cómo se adaptan los seres vivos a cada uno? ¿Por qué Bolivia tiene tantos biomas? Valoramos la biosfera y la diversidad de los grandes paisajes vivos del planeta y de Bolivia como riqueza que debemos cuidar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biosfera y la diversidad de los biomas del planeta y de Bolivia como riqueza que debemos conocer y cuidar.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biosfera, los grandes biomas, los factores que los determinan y la adaptación de los seres vivos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa de biomas y una ficha de un bioma y compara biomas explicando la relación clima-vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los grandes paisajes vivos: los biomas',
    'Estudio de la biosfera y los biomas del mundo con un mapa de biomas y la comparación de la relación clima-vida.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los ciclos que sostienen la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='Los ciclos biogeoquímicos y el equilibrio del planeta';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Seguimos el viaje de una molécula de agua o de carbono: del aire a una planta, de la planta a un animal, de nuevo al suelo y al aire. Los estudiantes notan que la materia circula sin perderse. Recuperan los ciclos biogeoquímicos vistos en 2°-3° y los profundizan, comprendiendo cómo sostienen el equilibrio del planeta. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el FLUJO DE LA MATERIA en la biosfera y los CICLOS BIOGEOQUÍMICOS: el del AGUA, el del CARBONO, el del NITRÓGENO, el del OXÍGENO y el del fósforo, y su INTERCONEXIÓN. Estudiamos su importancia para el EQUILIBRIO de los ecosistemas y la vida, la ALTERACIÓN HUMANA de los ciclos (exceso de CO₂, contaminación con nitrógeno) y su relación con los problemas ambientales globales, viendo el planeta como un SISTEMA INTEGRADO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de un ciclo biogeoquímico (el del carbono o el del agua) mostrando cómo circula la materia y dónde interviene el ser humano alterándolo. Relacionan la alteración de un ciclo con un problema ambiental concreto (el exceso de CO₂ con el cambio climático) y proponen acciones para restablecer el equilibrio, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los ciclos biogeoquímicos? ¿Cómo lo aprendí? ¿Por qué la materia circula y nunca se pierde? ¿Cómo altera el ser humano estos ciclos? ¿Cómo se conecta esto con los problemas ambientales? Valoramos el equilibrio de los ciclos del planeta y la responsabilidad de no romperlos para sostener la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el equilibrio de los ciclos del planeta y asume la responsabilidad de no romperlos para sostener la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los ciclos biogeoquímicos, su interconexión, su importancia para el equilibrio y la alteración humana de los ciclos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza un ciclo biogeoquímico, relaciona su alteración con un problema ambiental y propone acciones de equilibrio.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los ciclos que sostienen la vida',
    'Estudio de los ciclos biogeoquímicos y el equilibrio del planeta con un esquema de un ciclo y su relación con un problema ambiental.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Salvar el planeta: crisis y sostenibilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=3 AND titulo='La crisis ambiental global y la sostenibilidad planetaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Vemos datos e imágenes de la crisis ambiental global: glaciares que desaparecen, océanos con plástico, especies que se extinguen, incendios. Los estudiantes expresan cómo les afecta y qué ven en Bolivia. Integran todo lo aprendido (biomas, ciclos, clima) para comprender la crisis ambiental planetaria y el camino de la sostenibilidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los grandes PROBLEMAS AMBIENTALES planetarios: el CAMBIO CLIMÁTICO, la pérdida de BIODIVERSIDAD, la DEFORESTACIÓN, la contaminación de los OCÉANOS y la crisis del AGUA. Estudiamos los LÍMITES del planeta y la HUELLA ECOLÓGICA, el DESARROLLO SOSTENIBLE y los ODS, la ACCIÓN CLIMÁTICA y los acuerdos internacionales, el VIVIR BIEN y los DERECHOS DE LA MADRE TIERRA y el compromiso de la juventud. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes investigan un problema ambiental global y su expresión en Bolivia (con datos), lo relacionan con los ODS y diseñan un proyecto de acción ambiental concreto para su comunidad o escuela (reforestación, gestión de residuos, ahorro de agua o energía). Lo ejecutan o lo presentan como propuesta, asumiendo un compromiso con la sostenibilidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la crisis ambiental y la sostenibilidad? ¿Cómo lo aprendí? ¿Por qué el planeta tiene límites? ¿Qué puedo hacer yo y mi generación? ¿Cómo se relaciona el Vivir Bien con la sostenibilidad? Valoramos el compromiso con la sostenibilidad del planeta y el cuidado de la Madre Tierra como responsabilidad de toda la humanidad y de la juventud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume un compromiso activo con la sostenibilidad del planeta y el cuidado de la Madre Tierra como responsabilidad de la juventud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la crisis ambiental global, los límites del planeta, la huella ecológica, el desarrollo sostenible y los ODS.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga un problema ambiental global y su expresión en Bolivia y diseña y ejecuta un proyecto de acción ambiental.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Salvar el planeta: crisis y sostenibilidad',
    'Estudio de la crisis ambiental global y la sostenibilidad planetaria con un proyecto de acción ambiental para la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '4°' AND c.trimestre = 3;


-- ----------- iteracion-3bl-secundaria-fisica-4grado-trim1.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bl — Secundaria · Física · 4° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec → el movimiento oscilatorio y las ondas: el
--   movimiento armónico simple, las ondas mecánicas y sus fenómenos, el
--   sonido y la acústica, y las ondas en la tecnología y la naturaleza.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','4°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio del movimiento armónico simple, las ondas mecánicas y sus fenómenos y el sonido, a través de la experimentación y la resolución de problemas, para comprender los fenómenos oscilatorios y ondulatorios y su aplicación en la tecnología.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en oscilaciones, ondas y sonido. Verbo: Desarrollamos.'),
('Secundaria','Física','4°',1,1,
 'Investigamos el movimiento armónico, la propagación y los fenómenos de las ondas y el sonido y sus aplicaciones, mediante experimentos, para relacionar la física con la tecnología, la música, las comunicaciones y la salud.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','4°',1,
 'El movimiento armónico simple (MAS)',
 'El movimiento oscilatorio o vibratorio. El movimiento armónico simple (MAS): el péndulo simple y el sistema masa-resorte. Las magnitudes del MAS: amplitud, período, frecuencia y elongación. La ley de Hooke en el resorte. La relación del MAS con el movimiento circular. La energía en el MAS. El amortiguamiento (noción). Las aplicaciones de las oscilaciones (relojes, suspensiones, sismógrafos). Resolución de problemas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',1,
 'Las ondas mecánicas y sus fenómenos',
 'La onda como propagación de una perturbación que transporta energía sin transportar materia. Las ondas mecánicas: transversales y longitudinales. Los elementos de la onda (amplitud, longitud de onda, frecuencia, período, velocidad: v = λ·f). Los fenómenos ondulatorios: la reflexión, la refracción, la difracción y la interferencia. Las ondas estacionarias (noción). La resonancia. La aplicación a distintos tipos de ondas.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',1,
 'El sonido y la acústica',
 'El sonido como onda mecánica longitudinal. La producción y la propagación del sonido y su velocidad en distintos medios. Las cualidades del sonido: intensidad, tono y timbre, y su relación con las magnitudes de la onda. El eco, la reverberación y la resonancia acústica. El efecto Doppler. La intensidad sonora y los decibeles. La contaminación acústica y el cuidado del oído. La acústica en la música y la arquitectura.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',1,
 'Las ondas en la tecnología y la naturaleza',
 'Las aplicaciones de las ondas. Las ondas sísmicas y los sismógrafos. El ultrasonido en la medicina (ecografía) y la industria. El sonar y la ecolocalización. Los instrumentos musicales y la generación de sonidos (cuerdas, vientos, percusión). Las ondas en las comunicaciones. La física de las ondas al servicio de la salud, la ciencia y la producción. La innovación tecnológica basada en las ondas.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Ir y venir: el movimiento armónico simple"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=1 AND titulo='El movimiento armónico simple (MAS)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos oscilar un péndulo y un objeto colgado de un resorte y observamos su vaivén regular. Medimos cuánto tarda cada oscilación. Los estudiantes notan que el movimiento se repite con un ritmo constante. Recuperan el movimiento circular de 3° y descubren el movimiento armónico simple, base de relojes, columpios y sismógrafos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO OSCILATORIO y el MOVIMIENTO ARMÓNICO SIMPLE (MAS): el PÉNDULO simple y el sistema MASA-RESORTE. Definimos las magnitudes (AMPLITUD, PERÍODO, FRECUENCIA, ELONGACIÓN), la LEY DE HOOKE, la relación del MAS con el MOVIMIENTO CIRCULAR y la ENERGÍA en el MAS. Estudiamos el AMORTIGUAMIENTO y las aplicaciones (relojes, suspensiones, sismógrafos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes miden el período de un péndulo variando su longitud y su masa, y descubren experimentalmente de qué depende. Resuelven problemas de MAS (período, frecuencia) y construyen un péndulo o un sistema masa-resorte para verificar las relaciones, presentando sus datos, gráficas y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento armónico simple? ¿Cómo lo aprendí? ¿De qué depende el período de un péndulo? ¿Por qué este movimiento es tan común en la naturaleza y la tecnología? ¿Dónde lo veo (relojes, columpios, sismógrafos)? Valoramos la física para descubrir los ritmos y las regularidades del movimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor experimental y valora la física para descubrir los ritmos y las regularidades del movimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento armónico simple, sus magnitudes, la ley de Hooke y su relación con el movimiento circular.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Mide el período de un péndulo, resuelve problemas de MAS y construye un oscilador para verificar las relaciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ir y venir: el movimiento armónico simple',
    'Estudio del MAS (péndulo y resorte) con la medición experimental del período y la construcción de un oscilador.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las ondas y sus fenómenos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=1 AND titulo='Las ondas mecánicas y sus fenómenos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos olas en una cubeta de agua y vibrar una cuerda; observamos cómo las ondas rebotan en un obstáculo, bordean una esquina o se cruzan. Los estudiantes notan que algo se propaga sin que el agua viaje. Recuperan las ondas de 2°-3° y profundizan en los fenómenos ondulatorios (reflexión, refracción, difracción, interferencia). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la ONDA como propagación de una perturbación que transporta ENERGÍA sin transportar MATERIA, las ondas MECÁNICAS (TRANSVERSALES y LONGITUDINALES) y sus elementos (amplitud, longitud de onda, frecuencia, período y v = λ·f). Estudiamos los FENÓMENOS ondulatorios: REFLEXIÓN, REFRACCIÓN, DIFRACCIÓN e INTERFERENCIA, las ondas ESTACIONARIAS y la RESONANCIA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la ecuación de la onda (relacionar velocidad, frecuencia y longitud de onda) e identifican y demuestran fenómenos ondulatorios con una cuerda o una cubeta de ondas (reflexión, interferencia). Elaboran un esquema de cada fenómeno con un ejemplo real y lo presentan, relacionándolo con el sonido y la luz. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ondas y sus fenómenos? ¿Cómo lo aprendí? ¿Por qué una onda transporta energía pero no materia? ¿Qué tienen en común las olas, el sonido y la luz? ¿Dónde veo reflexión o interferencia? Valoramos la física de las ondas como una idea unificadora que explica fenómenos muy diversos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de las ondas como idea unificadora de la naturaleza y demuestra rigor en la experimentación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la onda, sus tipos y elementos y los fenómenos ondulatorios (reflexión, refracción, difracción, interferencia, resonancia).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la ecuación de la onda y demuestra y esquematiza los fenómenos ondulatorios con ejemplos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las ondas y sus fenómenos',
    'Estudio de las ondas mecánicas y sus fenómenos con la ecuación de la onda y la demostración de reflexión, refracción e interferencia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El sonido y la acústica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=1 AND titulo='El sonido y la acústica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos vibrar reglas, cuerdas y vasos con agua y escuchamos sonidos graves y agudos, fuertes y débiles. Notamos cómo cambia el sonido de un auto que pasa (efecto Doppler). Los estudiantes relacionan el sonido con la vibración. Recuperan el sonido de 1°-2° y profundizan en la acústica de forma cuantitativa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el SONIDO como onda mecánica LONGITUDINAL, su producción, propagación y VELOCIDAD en distintos medios. Estudiamos las CUALIDADES del sonido (INTENSIDAD, TONO y TIMBRE) y su relación con las magnitudes de la onda, el ECO, la REVERBERACIÓN y la RESONANCIA, el EFECTO DOPPLER, la intensidad sonora y los DECIBELES, la CONTAMINACIÓN ACÚSTICA y el cuidado del oído, y la acústica en la música y la arquitectura. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes relacionan las cualidades del sonido con las magnitudes de la onda mediante experimentos (cambiar la tensión o longitud de una cuerda y oír el cambio de tono) y miden o estiman niveles de ruido en decibeles en su entorno. Elaboran un diagnóstico de la contaminación acústica de su comunidad con propuestas de mitigación, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sonido y la acústica? ¿Cómo lo aprendí? ¿Cómo se relacionan el tono y la intensidad con la onda? ¿Por qué debo cuidar mi oído de la contaminación acústica? ¿Cómo se aplica la acústica en la música? Valoramos la física del sonido para disfrutar la música y cuidar nuestra salud auditiva. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física del sonido para la música y asume el cuidado de la salud auditiva frente a la contaminación acústica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el sonido como onda longitudinal, sus cualidades, el efecto Doppler y la intensidad sonora en decibeles.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Relaciona las cualidades del sonido con la onda mediante experimentos y diagnostica la contaminación acústica de su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El sonido y la acústica',
    'Estudio del sonido y la acústica con experimentos sobre las cualidades del sonido y un diagnóstico de la contaminación acústica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Las ondas al servicio de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=1 AND titulo='Las ondas en la tecnología y la naturaleza';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Pensamos en tecnologías que usan ondas: la ecografía que ve un bebé, el sonar de los barcos, los sismógrafos que detectan temblores, un instrumento musical. Los estudiantes reconocen cuántas aplicaciones tienen las ondas. Recuperan las ondas y el sonido vistos y descubren cómo la física de las ondas sirve a la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las APLICACIONES de las ondas: las ONDAS SÍSMICAS y los SISMÓGRAFOS, el ULTRASONIDO en la medicina (ECOGRAFÍA) y la industria, el SONAR y la ECOLOCALIZACIÓN, los INSTRUMENTOS MUSICALES y la generación de sonidos (cuerdas, vientos, percusión) y las ondas en las COMUNICACIONES. Reconocemos la física de las ondas al servicio de la salud, la ciencia y la producción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'En grupos, los estudiantes investigan una aplicación de las ondas (la ecografía, el sonar, los sismógrafos, un instrumento musical) y explican cómo funciona con la física estudiada, o construyen un instrumento musical sencillo relacionando su sonido con las ondas. Presentan sus trabajos valorando la física de las ondas en la tecnología. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las ondas en la tecnología y la naturaleza? ¿Cómo lo aprendí? ¿Cómo nos ayudan las ondas en la medicina y la ciencia? ¿Cómo producen sonido los instrumentos musicales? ¿Qué innovaciones se basan en las ondas? Valoramos la física de las ondas como base de tecnologías que cuidan la salud, exploran la Tierra y crean música. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física de las ondas como base de tecnologías para la salud, la ciencia y la música y demuestra interés por la innovación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las aplicaciones de las ondas (sísmicas, ultrasonido, sonar, instrumentos musicales, comunicaciones).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga una aplicación tecnológica de las ondas o construye un instrumento musical explicando su funcionamiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las ondas al servicio de la vida',
    'Estudio de las aplicaciones de las ondas con la investigación de una tecnología o la construcción de un instrumento musical.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '4°' AND c.trimestre = 1;


-- ----------- iteracion-3bm-secundaria-fisica-4grado-trim2.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bm — Secundaria · Física · 4° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 (ondas) → la ÓPTICA: la reflexión y los espejos,
--   la refracción y las lentes, los instrumentos ópticos y el ojo, y la
--   naturaleza de la luz (óptica física, color, láser).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','4°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la reflexión y los espejos, la refracción y las lentes, los instrumentos ópticos y la naturaleza de la luz, a través de la experimentación y la construcción de imágenes, para comprender los fenómenos luminosos y su aplicación en la tecnología y la salud visual.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en óptica geométrica, instrumentos y naturaleza de la luz. Verbo: Desarrollamos.'),
('Secundaria','Física','4°',2,1,
 'Investigamos la reflexión, la refracción y la formación de imágenes en espejos y lentes, el funcionamiento de los instrumentos ópticos y la naturaleza de la luz, mediante experimentos, para relacionar la física con la tecnología, la visión y la salud.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a la visión y la tecnología. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','4°',2,
 'La óptica geométrica: la reflexión y los espejos',
 'La luz y la óptica geométrica. La propagación rectilínea de la luz y los rayos. Las leyes de la reflexión. Los espejos planos y la formación de imágenes (virtuales). Los espejos esféricos (cóncavos y convexos): el centro de curvatura, el foco y la distancia focal. La formación de imágenes en espejos esféricos (rayos principales). Las aplicaciones de los espejos (retrovisores, telescopios, espejos de seguridad). Resolución de problemas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',2,
 'La refracción y las lentes',
 'La refracción de la luz y el índice de refracción. La ley de Snell (noción). La reflexión total interna y la fibra óptica. Las lentes convergentes y divergentes: elementos y distancia focal. La formación de imágenes en lentes (rayos principales). El aumento. Las aplicaciones de las lentes (lupas, anteojos, cámaras). La descomposición de la luz por un prisma. Resolución de problemas de formación de imágenes.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',2,
 'Los instrumentos ópticos y el ojo humano',
 'Los instrumentos ópticos: la lupa, el microscopio, el telescopio, la cámara fotográfica y el proyector. El ojo humano como sistema óptico: sus partes y la formación de la imagen en la retina. Los defectos de la visión (miopía, hipermetropía, astigmatismo, presbicia) y su corrección con lentes. El cuidado de la salud visual. La importancia de los instrumentos ópticos en la ciencia y la vida cotidiana.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','4°',2,
 'La naturaleza de la luz',
 'La naturaleza de la luz: el debate histórico (onda o partícula) y la dualidad onda-corpúsculo (noción). La luz como onda electromagnética y su velocidad. El espectro visible y la descomposición de la luz blanca. El color: la mezcla aditiva y sustractiva; por qué vemos los colores. Los fenómenos luminosos en la naturaleza (el arcoíris, el cielo azul). El láser y sus aplicaciones. La luz al servicio de la ciencia y la tecnología.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Reflejos: espejos e imágenes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='La óptica geométrica: la reflexión y los espejos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos nuestra imagen en un espejo plano, en una cuchara por sus dos lados y en un espejo de retrovisor. Los estudiantes notan que la imagen cambia (derecha, invertida, agrandada). Recuperan la reflexión de la luz de 1°-2° y profundizan en la óptica geométrica y la formación de imágenes en los espejos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la ÓPTICA GEOMÉTRICA, la propagación rectilínea de la luz y los RAYOS, y las LEYES DE LA REFLEXIÓN. Estudiamos los ESPEJOS PLANOS y la formación de imágenes virtuales, y los ESPEJOS ESFÉRICOS (cóncavos y convexos): el centro de curvatura, el FOCO y la distancia focal, y la formación de imágenes con los RAYOS PRINCIPALES. Vemos las aplicaciones (retrovisores, telescopios, espejos de seguridad). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen mediante trazado de rayos las imágenes formadas por espejos planos y esféricos para distintas posiciones del objeto, y las caracterizan (real/virtual, derecha/invertida, mayor/menor). Verifican con un espejo real (cóncavo o convexo) y resuelven problemas, presentando sus diagramas de rayos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la reflexión y los espejos? ¿Cómo lo aprendí? ¿Por qué un espejo cóncavo agranda y uno convexo achica? ¿Cómo predigo una imagen con rayos? ¿Dónde uso los espejos (retrovisores, telescopios)? Valoramos la óptica para comprender y aprovechar la luz en la tecnología cotidiana. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y precisión en el trazado de rayos y valora la óptica para comprender y aprovechar la luz en la tecnología.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de la reflexión y la formación de imágenes en espejos planos y esféricos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye imágenes por trazado de rayos en espejos, las caracteriza y verifica con espejos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reflejos: espejos e imágenes',
    'Estudio de la reflexión y los espejos con el trazado de rayos para construir imágenes y su verificación con espejos reales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "A través del cristal: refracción y lentes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='La refracción y las lentes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Sumergimos un lápiz en un vaso con agua y lo vemos "quebrado"; miramos a través de una lupa y de unos anteojos. Los estudiantes notan que la luz se desvía al pasar de un medio a otro y que las lentes forman imágenes. Recuperan la refracción de 1°-2° y profundizan en la formación de imágenes con lentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la REFRACCIÓN de la luz y el ÍNDICE DE REFRACCIÓN, la LEY DE SNELL y la REFLEXIÓN TOTAL INTERNA y la FIBRA ÓPTICA. Estudiamos las LENTES CONVERGENTES y DIVERGENTES (elementos, distancia focal), la formación de imágenes con los RAYOS PRINCIPALES y el AUMENTO, las aplicaciones (lupas, anteojos, cámaras) y la descomposición de la luz por un PRISMA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen por trazado de rayos las imágenes formadas por lentes convergentes y divergentes para distintas posiciones del objeto y las caracterizan. Verifican con una lupa real (proyectar una imagen en una pared) y resuelven problemas de formación de imágenes, presentando sus diagramas y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la refracción y las lentes? ¿Cómo lo aprendí? ¿Por qué el lápiz se ve "quebrado" en el agua? ¿Cómo forma una lente una imagen? ¿Dónde uso lentes (lupas, anteojos, cámaras)? ¿Cómo funciona la fibra óptica? Valoramos la óptica de las lentes como base de instrumentos que amplían nuestra visión del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor en el trazado de rayos y valora la óptica de las lentes como base de instrumentos que amplían la visión.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la refracción, la ley de Snell, la reflexión total y la formación de imágenes en lentes convergentes y divergentes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye imágenes por trazado de rayos en lentes, las caracteriza y las verifica con una lente real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'A través del cristal: refracción y lentes',
    'Estudio de la refracción y las lentes con el trazado de rayos para construir imágenes y su verificación con una lupa real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ver mejor: instrumentos ópticos y el ojo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='Los instrumentos ópticos y el ojo humano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Conversamos sobre cómo vemos y por qué algunas personas usan anteojos. Observamos cómo una lupa o un microscopio amplía lo pequeño y un telescopio acerca lo lejano. Los estudiantes relacionan estos instrumentos con las lentes y se preguntan cómo funciona el ojo. Recuperan las lentes y descubren los instrumentos ópticos y el ojo humano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos los INSTRUMENTOS ÓPTICOS (la LUPA, el MICROSCOPIO, el TELESCOPIO, la CÁMARA fotográfica, el proyector) y el OJO HUMANO como sistema óptico (sus partes y la formación de la imagen en la RETINA). Estudiamos los DEFECTOS de la visión (MIOPÍA, HIPERMETROPÍA, astigmatismo, presbicia) y su CORRECCIÓN con lentes, y el cuidado de la SALUD VISUAL. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes elaboran un esquema del ojo humano como sistema óptico y explican, con lentes, cómo se corrigen la miopía y la hipermetropía. Construyen un instrumento óptico sencillo (un telescopio o microscopio con dos lentes) o un modelo del ojo, y elaboran recomendaciones de cuidado de la salud visual, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los instrumentos ópticos y el ojo? ¿Cómo lo aprendí? ¿Cómo funciona el ojo como una cámara? ¿Cómo corrigen los anteojos los defectos visuales? ¿Cómo cuido mi vista? Valoramos la óptica al servicio de la visión y la salud y la importancia de cuidar nuestros ojos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la óptica al servicio de la visión y la salud y asume el cuidado de la salud visual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende los instrumentos ópticos, el ojo humano como sistema óptico y los defectos de la visión y su corrección.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Esquematiza el ojo, explica la corrección de defectos visuales y construye un instrumento óptico sencillo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ver mejor: instrumentos ópticos y el ojo',
    'Estudio de los instrumentos ópticos y el ojo humano con la construcción de un instrumento óptico y recomendaciones de salud visual.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La luz y el color"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=2 AND titulo='La naturaleza de la luz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos pasar luz blanca por un prisma o un CD y vemos aparecer los colores del arcoíris. Nos preguntamos qué es la luz y por qué vemos colores. Los estudiantes conversan sobre el arcoíris y el cielo azul. Recuperan la luz como onda electromagnética de 3° y profundizan en la naturaleza de la luz y el color. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la NATURALEZA de la luz: el debate histórico (onda o partícula) y la DUALIDAD ONDA-CORPÚSCULO, la luz como onda ELECTROMAGNÉTICA y su velocidad. Estudiamos el ESPECTRO VISIBLE y la DESCOMPOSICIÓN de la luz blanca, el COLOR (mezcla aditiva y sustractiva, por qué vemos los colores), los fenómenos luminosos naturales (ARCOÍRIS, cielo azul) y el LÁSER y sus aplicaciones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes experimentan con la descomposición de la luz (prisma, CD) y con la mezcla de colores (aditiva con luces, sustractiva con pigmentos), y explican por qué un objeto se ve de cierto color. Investigan una aplicación de la luz (el láser, la fibra óptica, las pantallas) y elaboran una explicación o demostración, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la naturaleza de la luz y el color? ¿Cómo lo aprendí? ¿Por qué vemos colores? ¿Cómo se forma el arcoíris? ¿Por qué la luz es a la vez onda y partícula? ¿Qué tecnologías usan la luz (láser, fibra óptica)? Valoramos la física de la luz como una de las grandes claves de la ciencia y la tecnología modernas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro y curiosidad científica ante la luz y el color y valora la física de la luz como clave de la tecnología moderna.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la naturaleza de la luz (dualidad onda-corpúsculo), el espectro visible, el color y los fenómenos luminosos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Experimenta con la descomposición y la mezcla de colores e investiga una aplicación tecnológica de la luz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz y el color',
    'Estudio de la naturaleza de la luz y el color con experimentos de descomposición y mezcla y una aplicación tecnológica de la luz.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '4°' AND c.trimestre = 2;


-- ----------- iteracion-3bn-secundaria-fisica-4grado-trim3.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bn — Secundaria · Física · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la FÍSICA MODERNA — la física cuántica, la física atómica
--   y nuclear, la relatividad, y la física moderna, el cosmos y la tecnología
--   del futuro.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','4°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la física cuántica, la física atómica y nuclear, la relatividad y la física moderna, a través de la investigación, para comprender las grandes ideas de la física del siglo XX y su impacto en la ciencia, la tecnología y la sociedad.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en cuántica, física nuclear, relatividad y tecnología. Verbo: Desarrollamos.'),
('Secundaria','Física','4°',3,1,
 'Investigamos las ideas de la física cuántica, la estructura del átomo y el núcleo, la radiactividad y la energía nuclear y la relatividad, mediante el análisis de modelos y aplicaciones, para relacionar la física moderna con la tecnología, la energía y los desafíos éticos de la ciencia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en análisis de modelos y aplicaciones y ética de la ciencia. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','4°',3,
 'Introducción a la física cuántica',
 'La crisis de la física clásica a inicios del siglo XX. La radiación del cuerpo negro y la idea de cuanto (Planck). El efecto fotoeléctrico y el fotón (Einstein). La dualidad onda-partícula de la luz y de la materia (De Broglie). El modelo atómico de Bohr y los niveles de energía. El principio de incertidumbre (noción). La física cuántica como base de la tecnología moderna (electrónica, láser, paneles solares). El cambio de paradigma en la física.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',3,
 'La física atómica y nuclear',
 'La estructura del átomo y el núcleo (protones y neutrones, fuerza nuclear). La radiactividad: los tipos de radiación (alfa, beta, gamma). La desintegración radiactiva y el período de semidesintegración (vida media). La fisión nuclear y la fusión nuclear. La energía nuclear: las centrales nucleares y sus ventajas y riesgos. Las aplicaciones de la radiactividad (medicina, datación, industria). Los riesgos de la radiación y la seguridad. La energía nuclear y la sociedad.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',3,
 'La teoría de la relatividad',
 'La física de Einstein. La teoría de la relatividad especial (nociones): la constancia de la velocidad de la luz y la relatividad del tiempo y el espacio. La dilatación del tiempo y la contracción de la longitud (ideas conceptuales). La equivalencia entre masa y energía (E = mc²) y sus consecuencias. Una mirada a la relatividad general y la gravedad como curvatura del espacio-tiempo (noción). El impacto de la relatividad en nuestra comprensión del universo.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','4°',3,
 'La física moderna, el cosmos y la tecnología',
 'La física moderna y su impacto en la tecnología: la electrónica, los semiconductores, las computadoras, los láseres, las telecomunicaciones y la energía. La astrofísica y la cosmología (nociones): el origen y la evolución del universo, las estrellas, los agujeros negros. Las fronteras de la física actual. La física, la ética y la responsabilidad social de la ciencia (la energía nuclear, las armas). La ciencia y la tecnología al servicio de la humanidad.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo cuántico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='Introducción a la física cuántica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Partimos de algo cotidiano: un panel solar genera electricidad con la luz, y los focos LED y los celulares funcionan gracias a fenómenos que la física clásica no podía explicar. Los estudiantes se sorprenden al saber que en el mundo de lo muy pequeño las reglas cambian. Recuperan la dualidad de la luz de 4° T2 y descubren la física cuántica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CRISIS de la física clásica y el nacimiento de la cuántica: la idea de CUANTO (PLANCK), el EFECTO FOTOELÉCTRICO y el FOTÓN (EINSTEIN), la DUALIDAD ONDA-PARTÍCULA de la luz y la materia (De Broglie), el modelo atómico de BOHR y los niveles de energía y el PRINCIPIO DE INCERTIDUMBRE. Reconocemos la física cuántica como base de la tecnología moderna (electrónica, láser, paneles solares). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes investigan una tecnología basada en la física cuántica (el panel solar, el LED, el láser, el transistor) y elaboran una explicación o infografía de cómo la cuántica la hace posible. Comparan las ideas de la física clásica con las cuánticas en un cuadro, y presentan sus trabajos comprendiendo el cambio de paradigma. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física cuántica? ¿Cómo lo aprendí? ¿Por qué en el mundo de lo muy pequeño las reglas son distintas? ¿Cómo cambió la cuántica nuestra visión de la naturaleza? ¿Qué tecnologías dependen de ella? Valoramos la física cuántica como una revolución del pensamiento y base de la tecnología que usamos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra apertura intelectual ante nuevas ideas y valora la física cuántica como revolución del pensamiento y base tecnológica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la idea de cuanto, el efecto fotoeléctrico, la dualidad onda-partícula, el modelo de Bohr y el cambio de paradigma cuántico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga una tecnología basada en la física cuántica y compara las ideas de la física clásica con las cuánticas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo cuántico',
    'Estudio de la introducción a la física cuántica con la investigación de una tecnología cuántica y la comparación con la física clásica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El átomo, el núcleo y la energía nuclear"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='La física atómica y nuclear';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hablamos de hechos conocidos: la energía del Sol, las centrales nucleares, las radiografías y radioterapias, los relojes atómicos. Los estudiantes se preguntan qué poder hay en el núcleo del átomo. Recuperan el átomo de Química y el modelo de Bohr y descubren la física atómica y nuclear y la enorme energía del núcleo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la estructura del ÁTOMO y el NÚCLEO (protones, neutrones, FUERZA NUCLEAR), la RADIACTIVIDAD y sus tipos (ALFA, BETA, GAMMA), la DESINTEGRACIÓN radiactiva y la VIDA MEDIA, la FISIÓN y la FUSIÓN nuclear, y la ENERGÍA NUCLEAR (centrales, ventajas y riesgos). Estudiamos las APLICACIONES (medicina, DATACIÓN, industria), los riesgos de la radiación y la seguridad, y la energía nuclear y la sociedad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes investigan una aplicación de la radiactividad (la radioterapia, la datación con carbono-14, la generación de energía) y elaboran una ficha explicando la física y los cuidados de seguridad. Organizan un debate sobre la energía nuclear (ventajas, riesgos, alternativas) defendiendo posturas con argumentos científicos y éticos, y presentan conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física atómica y nuclear? ¿Cómo lo aprendí? ¿De dónde sale la enorme energía del núcleo? ¿Cómo se usa la radiactividad para curar y para investigar? ¿Qué riesgos tiene y cómo se controla? Valoramos el poder de la física nuclear y la responsabilidad ética y la seguridad en su uso al servicio de la humanidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el poder de la física nuclear y asume la responsabilidad ética y la seguridad en el uso de la energía y la radiación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la estructura del núcleo, la radiactividad, la fisión y la fusión y la energía nuclear con sus aplicaciones y riesgos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga una aplicación de la radiactividad y argumenta en un debate sobre la energía nuclear con criterios científicos y éticos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El átomo, el núcleo y la energía nuclear',
    'Estudio de la física atómica y nuclear con la investigación de una aplicación de la radiactividad y un debate sobre la energía nuclear.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Einstein y la relatividad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='La teoría de la relatividad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Planteamos ideas asombrosas: el tiempo puede pasar más lento, la masa puede convertirse en energía, la gravedad curva el espacio. Los estudiantes reaccionan ante lo contraintuitivo y conocen que el GPS necesita la relatividad para funcionar. Recuperan la gravitación de 3° y la energía, y se acercan a la revolución de Einstein. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la RELATIVIDAD ESPECIAL (nociones): la constancia de la VELOCIDAD DE LA LUZ y la relatividad del TIEMPO y el ESPACIO, la DILATACIÓN del tiempo y la CONTRACCIÓN de la longitud, y la equivalencia entre MASA y ENERGÍA (E = mc²) y sus consecuencias. Damos una mirada a la RELATIVIDAD GENERAL y la gravedad como CURVATURA del espacio-tiempo, y al impacto de la relatividad en la comprensión del universo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes explican con sus palabras y con esquemas las ideas centrales de la relatividad (la dilatación del tiempo, E = mc²) y dan ejemplos de su comprobación o aplicación (el GPS, la energía del Sol y las estrellas, las partículas). Elaboran una infografía o exposición divulgativa sobre Einstein y la relatividad, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la relatividad? ¿Cómo lo aprendí? ¿Por qué el tiempo y el espacio no son absolutos? ¿Qué significa E = mc²? ¿Cómo cambió Einstein nuestra visión del universo? Valoramos la audacia del pensamiento científico capaz de transformar nuestra comprensión más profunda de la realidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la audacia del pensamiento científico y demuestra asombro y apertura ante las ideas que transforman la comprensión del mundo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las ideas centrales de la relatividad especial, la equivalencia masa-energía (E = mc²) y la noción de relatividad general.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Explica las ideas centrales de la relatividad con ejemplos y elabora una infografía o exposición divulgativa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Einstein y la relatividad',
    'Estudio de la teoría de la relatividad con una infografía o exposición divulgativa sobre Einstein y E = mc².',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La física, el cosmos y el futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°'
      AND trimestre=3 AND titulo='La física moderna, el cosmos y la tecnología';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Hacemos una lista de tecnologías que dependen de la física moderna (el celular, internet, las computadoras, los paneles solares, las imágenes médicas) y conversamos sobre los grandes misterios del universo (los agujeros negros, el origen del cosmos). Los estudiantes integran toda la física del año para mirar el presente y el futuro de la ciencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el impacto de la FÍSICA MODERNA en la TECNOLOGÍA (electrónica, SEMICONDUCTORES, computadoras, láseres, telecomunicaciones, energía). Damos una mirada a la ASTROFÍSICA y la COSMOLOGÍA (el origen y la evolución del universo, las estrellas, los AGUJEROS NEGROS) y a las fronteras de la física actual. Reflexionamos sobre la física, la ÉTICA y la responsabilidad social de la ciencia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'En grupos, los estudiantes investigan un tema de frontera de la física o de la tecnología moderna (la astrofísica, la electrónica, la energía, la inteligencia artificial) y elaboran una exposición sobre su importancia y sus implicaciones éticas y sociales. Reflexionan sobre cómo la física puede servir a la humanidad y al desarrollo de Bolivia, y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física moderna, el cosmos y la tecnología? ¿Cómo lo aprendí? ¿Cómo transforma la física moderna nuestra vida? ¿Qué misterios del universo siguen abiertos? ¿Cómo debe usarse la ciencia con responsabilidad? Valoramos la física como aventura del conocimiento al servicio de la humanidad, con ética y responsabilidad, al cerrar el cuarto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física como aventura del conocimiento al servicio de la humanidad y asume la responsabilidad ética y social de la ciencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el impacto de la física moderna en la tecnología, las nociones de astrofísica y cosmología y la ética de la ciencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Investiga un tema de frontera de la física o la tecnología y expone su importancia e implicaciones éticas y sociales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La física, el cosmos y el futuro',
    'Estudio de la física moderna, el cosmos y la tecnología con una exposición sobre un tema de frontera y sus implicaciones éticas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '4°' AND c.trimestre = 3;


-- ----------- iteracion-3bo-secundaria-quimica-4grado-trim1.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bo — Secundaria · Química · 4° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec (mol, estequiometría básica, soluciones) →
--   química cuantitativa: los gases ideales, las soluciones y la
--   concentración, las propiedades coligativas y la estequiometría avanzada.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','4°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los gases ideales, las soluciones y su concentración, las propiedades coligativas y la estequiometría avanzada, a través de la experimentación y la resolución de problemas, para comprender cuantitativamente la materia y su aplicación en la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en gases, soluciones cuantitativas y estequiometría. Verbo: Desarrollamos.'),
('Secundaria','Química','4°',1,1,
 'Investigamos el comportamiento de los gases, la concentración de las soluciones, las propiedades coligativas y los cálculos estequiométricos con reactivo limitante y rendimiento, mediante experimentos, para relacionar la química cuantitativa con la industria, la salud y el ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','4°',1,
 'El estado gaseoso y los gases ideales',
 'La teoría cinético-molecular de los gases. Las variables de estado (presión, volumen, temperatura, cantidad de sustancia). Las leyes de los gases (Boyle, Charles, Gay-Lussac y la ley combinada). La ley de Avogadro y el volumen molar. La ecuación de estado de los gases ideales (PV = nRT) y la constante R. Las mezclas de gases y las presiones parciales (noción). La resolución de problemas con gases en condiciones normales y del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',1,
 'Las soluciones y la concentración',
 'Las soluciones y el proceso de disolución. La solubilidad y los factores que la afectan. Las unidades de concentración: porcentaje en masa (% m/m) y en volumen (% m/V), partes por millón (ppm), molaridad (M), molalidad (m) y normalidad (N, noción). La preparación de soluciones de concentración conocida y la dilución. Las soluciones en la salud, la industria y el ambiente. La resolución de problemas de concentración.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','4°',1,
 'Las propiedades coligativas',
 'Las propiedades coligativas de las soluciones: dependen de la cantidad de soluto, no de su naturaleza. El descenso de la presión de vapor. El aumento del punto de ebullición (ascenso ebulloscópico). El descenso del punto de congelación (descenso crioscópico). La presión osmótica y la ósmosis. Las aplicaciones: los anticongelantes, la conservación de alimentos (salazón), la diálisis, el suero fisiológico. Resolución de problemas sencillos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',1,
 'La estequiometría avanzada',
 'Repaso de los cálculos estequiométricos. El reactivo limitante y el reactivo en exceso. El rendimiento de una reacción (teórico, real y porcentual). La pureza de los reactivos y su efecto en los cálculos. Los cálculos estequiométricos con masas, moles, volúmenes de gases y soluciones. La aplicación de la estequiometría a la producción industrial (dosificación, eficiencia, costos). La resolución de problemas integrados del contexto.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Los gases y sus leyes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='El estado gaseoso y los gases ideales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos cómo se infla un globo con aire caliente, cómo cuesta comprimir una jeringa tapada y cómo una lata sellada se deforma al cambiar la temperatura. Los estudiantes relacionan presión, volumen y temperatura de un gas. Recuperan las leyes de los gases de Física 3° y las profundizan con la ecuación de estado de los gases ideales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la TEORÍA CINÉTICO-MOLECULAR y las VARIABLES DE ESTADO (presión, volumen, temperatura, cantidad de sustancia). Estudiamos las LEYES DE LOS GASES (Boyle, Charles, Gay-Lussac y la ley combinada), la LEY DE AVOGADRO y el VOLUMEN MOLAR, la ECUACIÓN DE ESTADO de los gases ideales (PV = nRT) y la constante R, y las PRESIONES PARCIALES. Aplicamos todo a problemas en condiciones normales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas con las leyes de los gases y con la ecuación PV = nRT (calcular presión, volumen, temperatura o moles). Realizan una experiencia sencilla con un gas (un globo, una jeringa, la producción de CO₂ con bicarbonato y vinagre) y la interpretan con las leyes estudiadas, presentando sus cálculos y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los gases ideales? ¿Cómo lo aprendí? ¿Cómo se relacionan la presión, el volumen y la temperatura? ¿Qué me dice la ecuación PV = nRT? ¿Dónde aplico esto (neumáticos, globos, gas)? Valoramos la química cuantitativa para describir y predecir el comportamiento de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y precisión en el cálculo y valora la química cuantitativa para describir y predecir el comportamiento de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las leyes de los gases, la ley de Avogadro, el volumen molar y la ecuación de estado de los gases ideales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas con las leyes de los gases y la ecuación PV = nRT e interpreta una experiencia con gases.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los gases y sus leyes',
    'Estudio de los gases ideales y la ecuación PV = nRT con problemas y una experiencia con gases del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Soluciones: medir la concentración"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='Las soluciones y la concentración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Leemos etiquetas que indican concentraciones: un suero "al 0,9 %", un desinfectante, un fertilizante con ppm. Los estudiantes notan que la concentración se mide de varias maneras y que importa mucho (un medicamento mal dosificado es peligroso). Recuperan las soluciones de 3° y profundizan en las unidades de concentración cuantitativas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las SOLUCIONES, el proceso de DISOLUCIÓN y la SOLUBILIDAD. Estudiamos las UNIDADES DE CONCENTRACIÓN: porcentaje en MASA (% m/m) y en VOLUMEN (% m/V), PARTES POR MILLÓN (ppm), MOLARIDAD (M), MOLALIDAD (m) y NORMALIDAD (N). Aprendemos a PREPARAR soluciones de concentración conocida y a realizar DILUCIONES, con aplicaciones en la salud, la industria y el ambiente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas de concentración (calcular molaridad, % m/m, ppm) y de dilución, y preparan en el laboratorio o el aula una solución de molaridad conocida midiendo el soluto y el solvente. Investigan la concentración de una solución de uso real (un suero, un desinfectante) y verifican los cálculos, presentando su solución preparada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la concentración de las soluciones? ¿Cómo lo aprendí? ¿Por qué importa medir bien la concentración (en un medicamento, un suero)? ¿Qué unidad uso según el caso? ¿Cómo preparo una solución con precisión? Valoramos la química cuantitativa de las soluciones para la salud, la industria y el cuidado del ambiente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra precisión y responsabilidad al preparar soluciones y valora su importancia para la salud y la industria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las unidades de concentración (% m/m, ppm, molaridad, molalidad, normalidad) y la preparación y dilución de soluciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas de concentración y dilución y prepara una solución de molaridad conocida midiendo soluto y solvente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Soluciones: medir la concentración',
    'Estudio de las unidades de concentración con la resolución de problemas y la preparación de una solución de molaridad conocida.',
    'productiva', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las propiedades coligativas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='Las propiedades coligativas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Conversamos sobre por qué se echa sal a las calles con hielo en los países fríos, por qué el agua con sal hierve distinto y por qué se conservan los alimentos en salmuera. Los estudiantes notan que agregar un soluto cambia las propiedades del agua. Recuperan las soluciones y descubren las propiedades coligativas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las PROPIEDADES COLIGATIVAS (dependen de la CANTIDAD de soluto, no de su naturaleza): el descenso de la PRESIÓN DE VAPOR, el ASCENSO EBULLOSCÓPICO (aumento del punto de ebullición), el DESCENSO CRIOSCÓPICO (descenso del punto de congelación) y la PRESIÓN OSMÓTICA y la ÓSMOSIS. Estudiamos sus aplicaciones (anticongelantes, conservación por salazón, diálisis, suero fisiológico). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan o documentan una experiencia que muestre una propiedad coligativa (cómo cambia el punto de congelación o de ebullición del agua al agregar sal) y la interpretan. Investigan una aplicación real (la conservación de alimentos por salazón, el anticongelante, la ósmosis en las células) y la explican con las propiedades coligativas, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las propiedades coligativas? ¿Cómo lo aprendí? ¿Por qué agregar un soluto cambia el punto de ebullición o congelación? ¿Cómo aprovechan esto la conservación de alimentos y la medicina? ¿Qué relación tiene con las células? Valoramos la química para entender y aprovechar fenómenos cotidianos de las soluciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra curiosidad científica y valora la química para comprender y aprovechar fenómenos cotidianos de las soluciones.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las propiedades coligativas (ebulloscopía, crioscopía, presión osmótica) y su dependencia de la cantidad de soluto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza una experiencia sobre una propiedad coligativa y explica una aplicación real con base en ellas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las propiedades coligativas',
    'Estudio de las propiedades coligativas con una experiencia sobre el punto de congelación/ebullición y una aplicación real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Estequiometría avanzada: límite y rendimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=1 AND titulo='La estequiometría avanzada';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Usamos una analogía: para armar bicicletas necesitamos 2 ruedas por cuadro; si tenemos 10 cuadros y 12 ruedas, ¿cuántas bicicletas salen y qué sobra? Los estudiantes ven que un ingrediente "limita" la producción. Recuperan la estequiometría de 3° y la profundizan con el reactivo limitante, el rendimiento y la pureza. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ESTEQUIOMETRÍA avanzada: el REACTIVO LIMITANTE y el reactivo en EXCESO, el RENDIMIENTO de una reacción (teórico, real y PORCENTUAL) y la PUREZA de los reactivos y su efecto. Realizamos cálculos con masas, moles, VOLÚMENES DE GASES y SOLUCIONES, y aplicamos la estequiometría a la PRODUCCIÓN INDUSTRIAL (dosificación, eficiencia, costos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas estequiométricos avanzados (identificar el reactivo limitante, calcular el rendimiento porcentual, considerar la pureza) integrando masas, moles, gases y soluciones. Aplican la estequiometría a un caso de producción del contexto (cuánto producto se obtiene y cuánto reactivo se necesita), y presentan sus cálculos justificados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estequiometría avanzada? ¿Cómo lo aprendí? ¿Por qué un reactivo limita la cantidad de producto? ¿Por qué el rendimiento real suele ser menor al teórico? ¿Cómo ayuda esto a no desperdiciar en la producción? Valoramos la química cuantitativa para una producción eficiente, económica y responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química cuantitativa para una producción eficiente y responsable y demuestra rigor en la resolución de problemas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el reactivo limitante, el rendimiento (teórico, real, porcentual) y la pureza en los cálculos estequiométricos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas estequiométricos con reactivo limitante, rendimiento y pureza integrando masas, gases y soluciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Estequiometría avanzada: límite y rendimiento',
    'Estudio de la estequiometría avanzada (reactivo limitante, rendimiento, pureza) con problemas integrados de producción.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '4°' AND c.trimestre = 1;


-- ----------- iteracion-3bp-secundaria-quimica-4grado-trim2.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bp — Secundaria · Química · 4° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 (gases, soluciones, estequiometría) → la
--   fisicoquímica: la termoquímica, la cinética química, el equilibrio
--   químico y el equilibrio iónico y el pH.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','4°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la termoquímica, la cinética química, el equilibrio químico y el equilibrio iónico, a través de la experimentación y la resolución de problemas, para comprender la energía, la velocidad y el equilibrio de las reacciones y su aplicación.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en termoquímica, cinética y equilibrio. Verbo: Desarrollamos.'),
('Secundaria','Química','4°',2,1,
 'Investigamos la energía de las reacciones, los factores de la velocidad de reacción, el equilibrio químico y el equilibrio ácido-base, mediante experimentos y cálculos, para relacionar la fisicoquímica con la industria, la salud y los procesos biológicos.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a procesos. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','4°',2,
 'La termoquímica',
 'La energía en las reacciones químicas. El sistema, el entorno y los tipos de sistemas. La entalpía (H) y el cambio de entalpía (ΔH). Las reacciones exotérmicas (ΔH < 0) y endotérmicas (ΔH > 0). Las ecuaciones termoquímicas y los diagramas de energía. El calor de reacción, de formación y de combustión. La ley de Hess (noción y cálculo sencillo). La aplicación de la termoquímica a los combustibles y los procesos industriales y biológicos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',2,
 'La cinética química',
 'La velocidad de una reacción química y su medida. La teoría de las colisiones y la energía de activación. Los factores que afectan la velocidad: la concentración, la temperatura, la superficie de contacto y los catalizadores. Los catalizadores y las enzimas (biocatalizadores). La ley de velocidad (noción). La importancia de la cinética en la industria (acelerar o frenar reacciones), la conservación de alimentos y los procesos biológicos. Experiencias sobre la velocidad.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','4°',2,
 'El equilibrio químico',
 'Las reacciones reversibles y el estado de equilibrio dinámico. La constante de equilibrio (Keq) y su significado. El cociente de reacción. El principio de Le Chatelier: el efecto de la concentración, la presión, el volumen y la temperatura sobre el equilibrio. La predicción del desplazamiento del equilibrio. Las aplicaciones a la industria (la síntesis de amoníaco) y a los procesos biológicos. La resolución de problemas de equilibrio.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',2,
 'El equilibrio iónico y el pH',
 'La ionización del agua y el producto iónico del agua (Kw). El equilibrio ácido-base. Los ácidos y bases fuertes y débiles. Las constantes de acidez (Ka) y basicidad (Kb). El cálculo del pH y el pOH de soluciones. Las reacciones de neutralización y la titulación ácido-base. Las soluciones amortiguadoras (buffer) y su importancia (el pH de la sangre). El pH en la salud, la agricultura y el ambiente. La resolución de problemas de pH.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El calor de las reacciones: termoquímica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=2 AND titulo='La termoquímica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Medimos con un termómetro el cambio de temperatura de dos reacciones: una que libera calor (se calienta) y otra que lo absorbe (se enfría). Los estudiantes registran y comparan. Recuperan las reacciones exotérmicas y endotérmicas de 3° y las cuantifican con la termoquímica y la entalpía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la TERMOQUÍMICA: el SISTEMA y el ENTORNO, la ENTALPÍA (H) y el cambio de entalpía (ΔH), las reacciones EXOTÉRMICAS (ΔH < 0) y ENDOTÉRMICAS (ΔH > 0). Estudiamos las ECUACIONES TERMOQUÍMICAS y los diagramas de energía, el calor de REACCIÓN, de FORMACIÓN y de COMBUSTIÓN y la LEY DE HESS, con aplicaciones a los combustibles y los procesos industriales y biológicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes interpretan ecuaciones termoquímicas y diagramas de energía y resuelven cálculos sencillos de calor de reacción y con la ley de Hess. Realizan una experiencia de calorimetría sencilla (medir el calor liberado por una reacción) y la interpretan, relacionando la termoquímica con la energía de los combustibles, y presentan sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la termoquímica? ¿Cómo lo aprendí? ¿Por qué unas reacciones liberan energía y otras la absorben? ¿Cómo se mide el calor de una reacción? ¿Cómo se relaciona con los combustibles y la energía? Valoramos la química de la energía para aprovechar mejor los recursos energéticos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química de la energía para aprovechar mejor los recursos energéticos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la entalpía, las reacciones exo/endotérmicas, las ecuaciones termoquímicas y la ley de Hess.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Interpreta ecuaciones termoquímicas, resuelve cálculos con la ley de Hess y realiza una experiencia de calorimetría.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El calor de las reacciones: termoquímica',
    'Estudio de la termoquímica (entalpía, ley de Hess) con cálculos y una experiencia de calorimetría.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "¿Rápido o lento? La cinética química"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=2 AND titulo='La cinética química';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos cuánto tarda un comprimido efervescente entero y triturado, en agua fría y caliente, y cómo el hierro se oxida lento pero arde rápido si está en polvo. Los estudiantes identifican factores que cambian la velocidad. Recuperan la cinética cualitativa de 3° y la profundizan con la teoría de las colisiones y la energía de activación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la VELOCIDAD de reacción y su medida, la TEORÍA DE LAS COLISIONES y la ENERGÍA DE ACTIVACIÓN. Estudiamos los FACTORES que afectan la velocidad (CONCENTRACIÓN, TEMPERATURA, SUPERFICIE de contacto, CATALIZADORES), los CATALIZADORES y las ENZIMAS (biocatalizadores) y la LEY DE VELOCIDAD, con aplicaciones a la industria, la conservación de alimentos y los procesos biológicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes diseñan y realizan una experiencia controlada para medir cómo un factor (temperatura, concentración o superficie) afecta la velocidad de una reacción, registran los tiempos, grafican y concluyen. Explican con la teoría de las colisiones sus resultados y los relacionan con un proceso real (la conservación en frío, la digestión con enzimas), presentándolos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cinética química? ¿Cómo lo aprendí? ¿Por qué la temperatura y la superficie cambian la velocidad? ¿Cómo actúan los catalizadores y las enzimas? ¿Cómo se controla la velocidad en la industria y la vida? Valoramos la química para controlar las reacciones en beneficio de la producción y la salud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra actitud investigativa y valora la química para controlar las reacciones en beneficio de la producción y la salud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la velocidad de reacción, la teoría de las colisiones, la energía de activación, los factores y los catalizadores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Diseña y realiza una experiencia sobre un factor de la velocidad de reacción, grafica y la explica con la teoría de las colisiones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    '¿Rápido o lento? La cinética química',
    'Estudio de la cinética química con una experiencia controlada sobre los factores de la velocidad de reacción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El equilibrio químico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=2 AND titulo='El equilibrio químico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos una reacción reversible que cambia de color al variar las condiciones (o su descripción). Los estudiantes notan que algunas reacciones no se completan, sino que llegan a un punto donde "parecen detenerse" sin que se agoten los reactivos. Recuperan el equilibrio químico cualitativo de 3° y lo profundizan con la constante de equilibrio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las reacciones REVERSIBLES y el EQUILIBRIO DINÁMICO, la CONSTANTE DE EQUILIBRIO (Keq) y su significado y el COCIENTE de reacción. Estudiamos el PRINCIPIO DE LE CHATELIER (el efecto de la concentración, la presión, el volumen y la temperatura) y la predicción del DESPLAZAMIENTO del equilibrio, con aplicaciones a la industria (la síntesis del amoníaco) y a los procesos biológicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas sencillos con la constante de equilibrio y predicen, con el principio de Le Chatelier, cómo se desplaza un equilibrio al cambiar las condiciones. Analizan un proceso industrial basado en el equilibrio (la síntesis del amoníaco) explicando cómo se optimizan las condiciones, y presentan sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio químico? ¿Cómo lo aprendí? ¿Qué significa que un equilibrio sea dinámico? ¿Cómo predigo el desplazamiento con Le Chatelier? ¿Cómo se aprovecha en la industria? Valoramos la química del equilibrio para optimizar los procesos productivos y comprender los procesos de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química del equilibrio para optimizar los procesos productivos y comprender la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el equilibrio dinámico, la constante de equilibrio (Keq) y el principio de Le Chatelier.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas con la constante de equilibrio, predice desplazamientos con Le Chatelier y analiza un proceso industrial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El equilibrio químico',
    'Estudio del equilibrio químico (Keq, Le Chatelier) con problemas y el análisis de un proceso industrial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El equilibrio iónico y el pH"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=2 AND titulo='El equilibrio iónico y el pH';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Medimos el pH de varias sustancias con indicador y conversamos sobre por qué la sangre mantiene un pH casi constante o por qué un suelo muy ácido daña los cultivos. Los estudiantes recuperan los ácidos, bases y el pH de 3° y los profundizan de forma cuantitativa con el equilibrio iónico y el cálculo del pH. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la IONIZACIÓN del agua y el PRODUCTO IÓNICO (Kw), el EQUILIBRIO ÁCIDO-BASE, los ácidos y bases FUERTES y DÉBILES y las constantes de ACIDEZ (Ka) y BASICIDAD (Kb). Aprendemos a calcular el pH y el pOH de soluciones, las reacciones de NEUTRALIZACIÓN y la TITULACIÓN, y las soluciones AMORTIGUADORAS (buffer) y su importancia (el pH de la sangre), en la salud, la agricultura y el ambiente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan el pH y el pOH de soluciones de ácidos y bases fuertes y realizan una titulación ácido-base sencilla (vinagre con una base, usando un indicador) para determinar una concentración. Investigan la importancia del pH y de los sistemas buffer en un contexto (la sangre, el suelo, el agua) y presentan sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio iónico y el pH? ¿Cómo lo aprendí? ¿Por qué es vital que la sangre mantenga su pH? ¿Cómo calculo el pH de una solución? ¿Cómo afecta el pH a los cultivos y al ambiente? Valoramos la química del pH para cuidar la salud, la agricultura y el ambiente con base científica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química del pH para cuidar la salud, la agricultura y el ambiente y demuestra precisión en la medición y el cálculo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el producto iónico del agua, las constantes Ka y Kb, el cálculo del pH y las soluciones amortiguadoras.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula el pH y el pOH de soluciones y realiza una titulación ácido-base para determinar una concentración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El equilibrio iónico y el pH',
    'Estudio del equilibrio iónico y el cálculo del pH con una titulación ácido-base y la importancia de los buffer.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '4°' AND c.trimestre = 2;


-- ----------- iteracion-3bq-secundaria-quimica-4grado-trim3.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bq — Secundaria · Química · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la electroquímica cuantitativa, las reacciones orgánicas,
--   la bioquímica y la química, la industria y la sostenibilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','4°',3,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la electroquímica, las reacciones orgánicas, la bioquímica y la química industrial sostenible, a través de la investigación, para comprender las transformaciones de la materia y promover su aprovechamiento responsable y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en electroquímica, química orgánica, bioquímica e industria. Verbo: Desarrollamos.'),
('Secundaria','Química','4°',3,1,
 'Investigamos las celdas y la electrólisis, las reacciones de los compuestos orgánicos, las biomoléculas y los procesos de la vida y la química industrial sostenible, mediante experimentos, para relacionar la química con la energía, la salud, la producción y el ambiente al concluir el cuarto grado.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación productiva y ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','4°',3,
 'La electroquímica',
 'La relación entre las reacciones redox y la electricidad. Las celdas galvánicas o pilas: los electrodos (ánodo y cátodo), el puente salino y la generación de corriente. Los potenciales de reducción y la espontaneidad de las reacciones (noción). La electrólisis y las celdas electrolíticas. Las leyes de Faraday (noción). Las aplicaciones: las baterías, el galvanizado, la electrometalurgia. El litio y las baterías de litio y su industrialización en Bolivia. La corrosión y su prevención.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','4°',3,
 'Las reacciones orgánicas',
 'La reactividad de los compuestos orgánicos. Los principales tipos de reacciones orgánicas: sustitución, adición, eliminación, oxidación y combustión. La esterificación (formación de ésteres) y la saponificación (los jabones). La polimerización y la formación de polímeros. La importancia de las reacciones orgánicas en la industria (plásticos, fármacos, alimentos, combustibles) y en los procesos de la vida. La química orgánica al servicio de la producción.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','4°',3,
 'La bioquímica y los procesos de la vida',
 'La bioquímica como la química de los seres vivos. Las biomoléculas y su estructura química: carbohidratos, lípidos, proteínas y ácidos nucleicos. Las enzimas como catalizadores biológicos. El metabolismo: el anabolismo y el catabolismo. La química de la respiración celular y la fotosíntesis. La nutrición desde la química. Las vitaminas y los minerales. La bioquímica de la salud y la alimentación con los alimentos de Bolivia.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','4°',3,
 'La química, la industria y la sostenibilidad',
 'La química industrial y los grandes procesos de producción. La química verde y los principios de la sostenibilidad: prevención, eficiencia, energías limpias, materiales renovables. La industrialización de los recursos de Bolivia con valor agregado (litio, gas, minerales, biodiversidad). La gestión de los residuos químicos y la economía circular. La química, la ética y la responsabilidad ambiental y social. La química al servicio del Vivir Bien y el desarrollo sostenible.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Química y electricidad: la electroquímica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='La electroquímica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Armamos una pila casera con metales y una fruta o solución y encendemos un LED; hablamos de las baterías del celular y del litio del salar de Uyuni. Los estudiantes ven que una reacción química genera electricidad y viceversa. Recuperan las reacciones redox y la electroquímica básica de 3° y las profundizan. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ELECTROQUÍMICA: la relación entre las reacciones REDOX y la electricidad, las CELDAS GALVÁNICAS o pilas (ÁNODO, CÁTODO, puente salino), los POTENCIALES de reducción y la ESPONTANEIDAD, la ELECTRÓLISIS y las celdas electrolíticas y las LEYES DE FARADAY. Estudiamos las aplicaciones (BATERÍAS, galvanizado, electrometalurgia), el LITIO de Bolivia y la CORROSIÓN y su prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen una celda galvánica e identifican el ánodo, el cátodo y el sentido de la corriente, explicando las semirreacciones redox. Investigan la electroquímica del litio y la importancia de su industrialización para Bolivia, o realizan un galvanizado/electrólisis sencillo, y presentan sus resultados y análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la electroquímica? ¿Cómo lo aprendí? ¿Cómo una reacción química produce electricidad? ¿Por qué el litio de Bolivia es tan estratégico para las baterías y la transición energética? ¿Cómo prevengo la corrosión? Valoramos la electroquímica y el litio como oportunidad para el desarrollo soberano y sostenible de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la electroquímica y el litio como oportunidad para el desarrollo soberano y sostenible de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las celdas galvánicas, los potenciales de reducción, la electrólisis, las leyes de Faraday y la importancia del litio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye una celda galvánica explicando sus semirreacciones e investiga la electroquímica e industrialización del litio de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química y electricidad: la electroquímica',
    'Estudio de la electroquímica (celdas, electrólisis, Faraday) con la construcción de una celda y la electroquímica del litio.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cuando el carbono reacciona: reacciones orgánicas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='Las reacciones orgánicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de procesos conocidos: la elaboración de jabón a partir de grasa, el aroma de un éster en una fruta, la fabricación de plásticos, la combustión de un combustible. Los estudiantes ven que los compuestos del carbono reaccionan de maneras características. Recuperan la química orgánica de 3° y profundizan en las reacciones orgánicas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la reactividad de los compuestos orgánicos y los tipos de REACCIONES ORGÁNICAS: SUSTITUCIÓN, ADICIÓN, ELIMINACIÓN, oxidación y COMBUSTIÓN. Estudiamos la ESTERIFICACIÓN (formación de ésteres), la SAPONIFICACIÓN (los jabones) y la POLIMERIZACIÓN. Reconocemos la importancia de estas reacciones en la industria (plásticos, fármacos, alimentos, combustibles) y en los procesos de la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican y clasifican reacciones orgánicas en ejemplos dados y realizan o documentan una reacción orgánica sencilla (la elaboración de un jabón por saponificación, o un éster aromático), explicando el proceso. Investigan un producto de la industria orgánica (un plástico, un fármaco, un biocombustible) y su química, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las reacciones orgánicas? ¿Cómo lo aprendí? ¿Cómo se transforma la materia orgánica en jabones, plásticos o medicamentos? ¿Qué reacciones orgánicas ocurren en mi cuerpo y en la industria? Valoramos la química orgánica como base de innumerables productos y procesos de la vida y la producción. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química orgánica como base de los productos y procesos de la vida y la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los tipos de reacciones orgánicas (sustitución, adición, eliminación, esterificación, saponificación, polimerización).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica reacciones orgánicas y realiza una reacción sencilla (jabón o éster) explicando el proceso químico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cuando el carbono reacciona: reacciones orgánicas',
    'Estudio de las reacciones orgánicas con la elaboración de un jabón o un éster y la investigación de un producto industrial.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La química de la vida: bioquímica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='La bioquímica y los procesos de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos pruebas sencillas en alimentos (el yodo con el almidón, la grasa que mancha el papel) y conversamos sobre cómo el cuerpo transforma la comida en energía. Los estudiantes relacionan la química con la vida. Recuperan las biomoléculas de Química 3° y de Biología 4° y las integran en la bioquímica de los procesos de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la BIOQUÍMICA y las BIOMOLÉCULAS y su estructura química (CARBOHIDRATOS, LÍPIDOS, PROTEÍNAS, ÁCIDOS NUCLEICOS), las ENZIMAS como BIOCATALIZADORES y el METABOLISMO (ANABOLISMO y CATABOLISMO). Estudiamos la química de la RESPIRACIÓN celular y la FOTOSÍNTESIS, la NUTRICIÓN desde la química, las VITAMINAS y minerales, y la bioquímica de la salud y los alimentos de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan pruebas de identificación de biomoléculas en alimentos y analizan la composición bioquímica de alimentos nativos de Bolivia (quinua, tarwi, cañahua) y su valor nutritivo. Investigan cómo actúa una enzima (la digestión de un alimento) y proponen una dieta equilibrada con base bioquímica, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la bioquímica? ¿Cómo lo aprendí? ¿Cómo la química explica los procesos de la vida? ¿Cómo se relaciona lo que como con mi metabolismo? ¿Por qué son valiosos los alimentos nativos de Bolivia? Valoramos la bioquímica para comprender y cuidar la vida y la salud con la riqueza alimentaria de nuestros pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la bioquímica para cuidar la vida y la salud y aprecia la riqueza alimentaria de los pueblos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las biomoléculas, las enzimas, el metabolismo y la química de la respiración y la fotosíntesis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica biomoléculas en alimentos, analiza la bioquímica de alimentos nativos y propone una dieta equilibrada.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la vida: bioquímica',
    'Estudio de la bioquímica y el metabolismo con pruebas en alimentos y el análisis bioquímico de alimentos nativos de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Química verde: industria y sostenibilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='4°'
      AND trimestre=3 AND titulo='La química, la industria y la sostenibilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos dos formas de producir: una que contamina y desperdicia y otra que reutiliza, ahorra energía y reduce residuos. Hablamos de la industrialización del litio y el gas de Bolivia. Los estudiantes integran toda la química del año para pensar una industria sostenible. Cierran el cuarto grado con la mirada en la química verde. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA INDUSTRIAL y los grandes procesos de producción, y la QUÍMICA VERDE y sus principios (prevención, EFICIENCIA, energías limpias, materiales renovables). Estudiamos la INDUSTRIALIZACIÓN de los recursos de Bolivia con VALOR AGREGADO (litio, gas, minerales, biodiversidad), la gestión de RESIDUOS químicos y la ECONOMÍA CIRCULAR, y la química, la ética y la responsabilidad para el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'En grupos, los estudiantes analizan un proceso productivo de su contexto o de Bolivia (la industrialización del litio, una industria local) y proponen mejoras según los principios de la química verde (reducir residuos, ahorrar energía, usar materiales renovables). Elaboran una propuesta de industria sostenible con valor agregado para Bolivia y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química industrial y la sostenibilidad? ¿Cómo lo aprendí? ¿Por qué la industria debe ser sostenible? ¿Cómo dar valor agregado a nuestros recursos cuidando el ambiente? ¿Qué papel puede tener la química en el futuro de Bolivia? Valoramos la química verde como camino para un desarrollo productivo, soberano y sostenible, al cerrar el cuarto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química verde como camino para un desarrollo productivo, soberano y sostenible y asume la responsabilidad ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química industrial, los principios de la química verde, la industrialización con valor agregado y la economía circular.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Analiza un proceso productivo y propone mejoras de química verde y una industria sostenible con valor agregado para Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Química verde: industria y sostenibilidad',
    'Estudio de la química industrial y la química verde con una propuesta de industria sostenible con valor agregado para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '4°' AND c.trimestre = 3;


-- ----------- iteracion-3br-secundaria-cienciassociales-4grado-trim1.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3br — Secundaria · Ciencias Sociales · 4° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec (sociedad, Estado, economía) → la geografía
--   mundial y la geopolítica: la geografía política del mundo, los
--   continentes y culturas, la geopolítica y los recursos, y América Latina
--   y Bolivia en el mundo.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',1,1,
 'Desarrollamos la conciencia social y crítica mediante el estudio de la geografía política del mundo, los continentes y sus culturas, la geopolítica y los recursos y el lugar de América Latina y Bolivia en el mundo, a través de la investigación, para comprender la organización mundial y fortalecer una mirada crítica y soberana.',
 1, ARRAY['Educación productiva territorial','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en geografía mundial, geopolítica y posición de Bolivia. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','4°',1,1,
 'Analizamos la organización política del mundo, la diversidad de los continentes, las relaciones de poder geopolítico y la posición de América Latina y Bolivia, valorando la soberanía y la integración de los pueblos, para construir una mirada crítica y descolonizadora del mundo.',
 2, ARRAY['Educación productiva territorial','Educación descolonizadora'],
 'Variante B: énfasis en análisis geopolítico y soberanía. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',1,
 'La geografía política del mundo',
 'La organización política del mundo: los Estados, las fronteras y los territorios. El mapa político mundial y su evolución. Los tipos de Estados (por extensión, organización, desarrollo). Las capitales y las grandes ciudades del mundo. Los organismos internacionales (ONU y otros). Las fronteras y los conflictos territoriales. La cartografía política y la lectura e interpretación de mapas del mundo. La complejidad de la división política del planeta.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','4°',1,
 'Los continentes y sus culturas',
 'Los grandes conjuntos geográficos y culturales del mundo. Características de cada continente: Asia, África, Europa, América y Oceanía (geografía, población, economía, culturas). La diversidad cultural, religiosa y lingüística del mundo. Las grandes civilizaciones y culturas actuales. Los contrastes entre regiones. El respeto y la valoración de la diversidad cultural mundial. La interculturalidad a escala global.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','4°',1,
 'La geopolítica, los recursos y las relaciones internacionales',
 'La geopolítica: el poder, el territorio y los intereses de los Estados. Las grandes potencias y los bloques de poder mundial. Los recursos estratégicos (energía, agua, minerales, alimentos) y su disputa. Las relaciones internacionales y la diplomacia. Los conflictos geopolíticos contemporáneos. El comercio mundial y las desigualdades entre el norte y el sur. La interpretación crítica del orden mundial.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','4°',1,
 'América Latina y Bolivia en el mundo',
 'América Latina como región: su geografía, su unidad y su diversidad. La identidad latinoamericana y la patria grande. Los procesos de integración regional (CAN, MERCOSUR, UNASUR, CELAC, ALBA). El lugar de Bolivia en América Latina y el mundo. Los recursos estratégicos de Bolivia (gas, litio, agua, biodiversidad) y su importancia geopolítica. La mediterraneidad y la causa marítima. La soberanía y la cooperación entre los pueblos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mapa político del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='La geografía política del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un planisferio político y notamos cuántos países existen, cómo cambian de tamaño y forma y cómo algunas fronteras son rectas y otras siguen ríos o montañas. Los estudiantes conversan sobre por qué el mundo está dividido así. Recuperan la geografía y el Estado de 3° y profundizan en la geografía política del mundo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ORGANIZACIÓN POLÍTICA del mundo: los ESTADOS, las FRONTERAS y los territorios, el MAPA POLÍTICO mundial y su evolución, los TIPOS DE ESTADOS y las grandes ciudades. Estudiamos los ORGANISMOS INTERNACIONALES (ONU y otros), los CONFLICTOS territoriales y la CARTOGRAFÍA política, con la lectura e interpretación crítica de mapas del mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes rotulan un mapa político mundial (continentes, países clave, capitales, organismos) e investigan un conflicto territorial o fronterizo del mundo, analizando sus causas e implicaciones. Elaboran una ficha o exposición sobre la complejidad de la división política del planeta y la presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía política del mundo? ¿Cómo lo aprendí? ¿Por qué cambian las fronteras y los países a lo largo de la historia? ¿Qué papel tienen los organismos internacionales? ¿Cómo leo críticamente un mapa? Valoramos la comprensión del mundo y sus fronteras para una ciudadanía global informada y crítica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la comprensión del mundo y sus fronteras para una ciudadanía global informada y crítica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la organización política del mundo, los Estados, las fronteras, los organismos internacionales y la cartografía política.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Rotula e interpreta un mapa político mundial e investiga un conflicto territorial con sus causas e implicaciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mapa político del mundo',
    'Estudio de la geografía política del mundo con el rotulado de un mapa y la investigación de un conflicto territorial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los rostros del mundo: continentes y culturas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='Los continentes y sus culturas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Compartimos lo que sabemos de distintos continentes: la diversidad de Asia, las culturas de África, las ciudades de Europa, los pueblos de América y Oceanía. Los estudiantes reconocen la enorme diversidad cultural del mundo. Recuperan la población mundial de 2° y la cultura de 3° y amplían la mirada a los continentes y sus culturas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los grandes CONJUNTOS GEOGRÁFICOS y CULTURALES del mundo: las características de cada CONTINENTE (Asia, África, Europa, América, Oceanía) en su geografía, población, economía y culturas. Estudiamos la DIVERSIDAD cultural, religiosa y lingüística del mundo, las grandes culturas actuales, los CONTRASTES entre regiones y la INTERCULTURALIDAD a escala global. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un continente o una región cultural del mundo (su geografía, su población, sus culturas y desafíos) y elaboran una exposición, un mapa cultural o una "feria de los continentes". Comparan dos regiones del mundo valorando su diversidad y presentan sus trabajos con respeto intercultural. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los continentes y sus culturas? ¿Cómo lo aprendí? ¿Por qué es tan diverso el mundo? ¿Qué tienen en común y en qué se diferencian las regiones? ¿Cómo valoro otras culturas sin prejuicios? Valoramos la diversidad cultural del mundo como riqueza de la humanidad y promovemos el respeto intercultural global. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la diversidad cultural del mundo como riqueza de la humanidad y promueve el respeto intercultural a escala global.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las características geográficas, económicas y culturales de los continentes y la diversidad del mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un continente o región cultural, elabora un mapa o exposición y compara regiones valorando su diversidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los rostros del mundo: continentes y culturas',
    'Estudio de los continentes y la diversidad cultural del mundo con una feria de los continentes y la comparación de regiones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El poder en el mundo: geopolítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='La geopolítica, los recursos y las relaciones internacionales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre por qué algunos países son más poderosos que otros y por qué muchos conflictos se relacionan con el petróleo, el agua o los minerales. Los estudiantes mencionan noticias de tensiones internacionales. Recuperan la globalización y el desarrollo desigual de 2°-3° y descubren la geopolítica y la disputa por los recursos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOPOLÍTICA (el poder, el territorio y los intereses de los Estados), las grandes POTENCIAS y los BLOQUES de poder, los RECURSOS ESTRATÉGICOS (energía, agua, minerales, alimentos) y su disputa, las RELACIONES INTERNACIONALES y la diplomacia, los CONFLICTOS geopolíticos contemporáneos, el comercio mundial y las DESIGUALDADES norte-sur, con una interpretación crítica del orden mundial. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un conflicto o tensión geopolítica actual identificando los intereses, las potencias y los recursos en juego, y elaboran un mapa o esquema de las relaciones de poder mundial. Reflexionan sobre cómo los recursos estratégicos influyen en la política mundial y presentan sus análisis con sentido crítico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geopolítica y los recursos? ¿Cómo lo aprendí? ¿Por qué muchos conflictos giran en torno a los recursos? ¿Cómo se ejerce el poder entre los Estados? ¿Cómo afecta esto a países como Bolivia? Valoramos una mirada crítica del orden mundial y el compromiso con la soberanía, la paz y la justicia entre los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una mirada crítica del orden mundial y se compromete con la soberanía, la paz y la justicia entre los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la geopolítica, los bloques de poder, la disputa por los recursos estratégicos y las desigualdades norte-sur.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un conflicto geopolítico actual identificando intereses y recursos y representa las relaciones de poder mundial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder en el mundo: geopolítica',
    'Estudio de la geopolítica y los recursos con el análisis de un conflicto geopolítico actual y un mapa de las relaciones de poder.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia y América Latina en el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='América Latina y Bolivia en el mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de América Latina y conversamos sobre lo que nos une (la historia, la lengua, las luchas) y lo que nos diversifica. Hablamos de los recursos de Bolivia (gas, litio) y de la falta de salida al mar. Recuperan la geopolítica de Bolivia de Bio-Geo 3° y la integración de 1° y la profundizan. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos AMÉRICA LATINA como región: su geografía, su unidad y diversidad, la IDENTIDAD latinoamericana y la PATRIA GRANDE. Estudiamos los procesos de INTEGRACIÓN REGIONAL (CAN, MERCOSUR, UNASUR, CELAC, ALBA), el lugar de BOLIVIA en la región y el mundo, sus RECURSOS ESTRATÉGICOS (gas, litio, agua, biodiversidad) y su importancia geopolítica, la MEDITERRANEIDAD y la causa marítima y la SOBERANÍA y la cooperación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un mapa de la integración latinoamericana (organismos, países) y analizan un tema de la posición de Bolivia en el mundo (el litio, la salida al mar, la integración) con sus implicaciones. Debaten cómo América Latina y Bolivia pueden fortalecer su soberanía e integración, y presentan sus propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre América Latina y Bolivia en el mundo? ¿Cómo lo aprendí? ¿Por qué la integración fortalece a nuestros pueblos? ¿Qué importancia tienen los recursos de Bolivia? ¿Cómo veo la causa marítima? Valoramos la identidad latinoamericana, la soberanía de Bolivia y la integración solidaria de los pueblos como camino de futuro. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la identidad latinoamericana, la soberanía de Bolivia y la integración solidaria de los pueblos como camino de futuro.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la identidad latinoamericana, los procesos de integración regional y la posición geopolítica de Bolivia y sus recursos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un mapa de la integración latinoamericana y analiza un tema de la posición de Bolivia en el mundo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia y América Latina en el mundo',
    'Estudio de América Latina y la posición de Bolivia con un mapa de la integración regional y el análisis de un tema geopolítico.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '4°' AND c.trimestre = 1;


-- ----------- iteracion-3bs-secundaria-cienciassociales-4grado-trim2.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bs — Secundaria · Ciencias Sociales · 4° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 (geografía mundial) → la historia contemporánea:
--   el mundo en el siglo XX, América Latina contemporánea, los movimientos
--   sociales y los desafíos globales del siglo XXI.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',2,1,
 'Desarrollamos la conciencia histórica y crítica mediante el estudio del mundo en el siglo XX, la América Latina contemporánea, los movimientos sociales y los desafíos globales del siglo XXI, a través del análisis de fuentes, para comprender el mundo actual y fortalecer el compromiso con la justicia y la transformación social.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en siglo XX, América Latina y movimientos sociales. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','4°',2,1,
 'Analizamos los grandes procesos del siglo XX, la historia contemporánea de América Latina, las luchas de los movimientos sociales y los desafíos del mundo actual, valorando las conquistas de los pueblos, para asumir una mirada crítica y comprometida con la transformación social.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en análisis crítico y compromiso transformador. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',2,
 'El mundo en el siglo XX',
 'El siglo XX como "siglo de los extremos". Las dos guerras mundiales y sus consecuencias. La Revolución Rusa y el comunismo. La crisis de 1929 y el fascismo. La Guerra Fría: el mundo bipolar (capitalismo y socialismo), la carrera armamentista y los conflictos. La descolonización de África y Asia. La caída del muro de Berlín y el fin de la Guerra Fría. Los grandes cambios sociales, científicos y tecnológicos del siglo XX. El análisis crítico del siglo.',
 1, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','4°',2,
 'América Latina contemporánea',
 'América Latina en el siglo XX y XXI. Las revoluciones (mexicana, cubana, boliviana de 1952). El populismo y los nacionalismos. Las dictaduras militares y las violaciones de derechos humanos (Plan Cóndor). Las luchas por la democracia y los derechos. Los procesos de cambio y los gobiernos progresistas del siglo XXI. La integración y los desafíos comunes. El pensamiento y los movimientos sociales latinoamericanos. La memoria histórica de la región.',
 2, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','4°',2,
 'Los movimientos sociales y las luchas por los derechos',
 'Los movimientos sociales como motores del cambio histórico. El movimiento obrero y sindical. El movimiento feminista y la lucha por la igualdad de género. Los movimientos indígenas y la descolonización. El movimiento ecologista y ambiental. Los movimientos por los derechos civiles y contra el racismo. Los movimientos estudiantiles y juveniles. Las conquistas históricas de derechos. Los movimientos sociales en Bolivia y su rol en la historia reciente.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','4°',2,
 'El mundo del siglo XXI y los desafíos globales',
 'El mundo actual: la globalización, la revolución tecnológica y la sociedad de la información. Los conflictos del siglo XXI y el terrorismo. Las migraciones y los refugiados. Las desigualdades globales y la pobreza. La crisis ambiental y climática como desafío global. Las pandemias y la salud global. Los avances tecnológicos y sus dilemas (inteligencia artificial). El papel de los organismos internacionales y la búsqueda de un mundo más justo y sostenible.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El siglo de los extremos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=2 AND titulo='El mundo en el siglo XX';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Vemos imágenes del siglo XX: las guerras mundiales, la llegada a la Luna, la caída del muro de Berlín, los grandes avances y las grandes tragedias. Los estudiantes conversan sobre por qué fue un siglo de extremos. Recuperan el imperialismo y las guerras mundiales de 2° y profundizan en el conjunto del siglo XX. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el SIGLO XX: las dos GUERRAS MUNDIALES y sus consecuencias, la REVOLUCIÓN RUSA y el comunismo, la CRISIS DE 1929 y el FASCISMO, la GUERRA FRÍA (el mundo bipolar, la carrera armamentista, los conflictos), la DESCOLONIZACIÓN de África y Asia, la CAÍDA DEL MURO de Berlín y el fin de la Guerra Fría, y los grandes cambios sociales, científicos y tecnológicos, con un análisis crítico del siglo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo del siglo XX con sus grandes hitos (guerras, revoluciones, descolonización, fin de la Guerra Fría) y analizan, a partir de fuentes, un proceso clave y su impacto en el mundo actual. Reflexionan sobre las luces y sombras del siglo y presentan sus conclusiones con sentido crítico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el siglo XX? ¿Cómo lo aprendí? ¿Por qué fue un siglo de tanto progreso y tanta tragedia? ¿Qué herencias del siglo XX vivimos hoy? ¿Qué aprendemos de sus errores? Valoramos la memoria histórica del siglo XX para comprender el presente y construir un futuro de paz y justicia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica del siglo XX para comprender el presente y se compromete con la paz, la justicia y los derechos humanos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los grandes procesos del siglo XX: las guerras mundiales, la Guerra Fría, la descolonización y los cambios del siglo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo del siglo XX y analiza con fuentes un proceso clave y su impacto en el mundo actual.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El siglo de los extremos',
    'Estudio del mundo en el siglo XX con una línea de tiempo de sus hitos y el análisis con fuentes de un proceso clave.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "América Latina: revoluciones y democracias"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=2 AND titulo='América Latina contemporánea';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre hechos que marcaron a América Latina: la Revolución Cubana, las dictaduras y los desaparecidos, el regreso de la democracia, los gobiernos indígenas y populares. Los estudiantes recogen lo que saben sus familias. Recuperan la Bolivia del siglo XX de 2° y la enmarcan en la América Latina contemporánea. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos AMÉRICA LATINA en los siglos XX-XXI: las REVOLUCIONES (mexicana, cubana, boliviana de 1952), el POPULISMO y los nacionalismos, las DICTADURAS militares y las violaciones de DDHH (Plan Cóndor), las LUCHAS por la democracia, los PROCESOS DE CAMBIO y los gobiernos progresistas del siglo XXI, la INTEGRACIÓN y los desafíos comunes y los MOVIMIENTOS SOCIALES latinoamericanos, con la memoria histórica. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un proceso de la América Latina contemporánea (una revolución, una dictadura, la lucha por la democracia, un proceso de cambio) y elaboran un análisis o una línea de tiempo comparada de la región y de Bolivia. Reflexionan sobre la memoria de las luchas y las dictaduras y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la América Latina contemporánea? ¿Cómo lo aprendí? ¿Por qué debemos recordar las dictaduras y a sus víctimas? ¿Qué nos une como latinoamericanos? ¿Qué luchas siguen vigentes? Valoramos la memoria histórica de América Latina y el compromiso con la democracia, los DDHH y la integración de los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica de América Latina y se compromete con la democracia, los DDHH y la integración de los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los procesos de la América Latina contemporánea: revoluciones, dictaduras, luchas democráticas y procesos de cambio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un proceso de la América Latina contemporánea y elabora un análisis o una línea de tiempo comparada con Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'América Latina: revoluciones y democracias',
    'Estudio de la América Latina contemporánea con la investigación de un proceso y una línea de tiempo comparada con Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El pueblo en marcha: los movimientos sociales"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=2 AND titulo='Los movimientos sociales y las luchas por los derechos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Pensamos en derechos que hoy parecen normales pero que costaron luchas: la jornada de 8 horas, el voto de las mujeres, los derechos de los pueblos indígenas. Los estudiantes identifican movimientos sociales que conocen. Recuperan el movimiento obrero de 2° y la Bolivia de las luchas sociales y profundizan en los movimientos sociales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los MOVIMIENTOS SOCIALES como motores del cambio: el movimiento OBRERO y sindical, el FEMINISTA y la lucha por la igualdad de género, los movimientos INDÍGENAS y la descolonización, el ECOLOGISTA, los movimientos por los DERECHOS CIVILES y contra el RACISMO y los ESTUDIANTILES y juveniles. Analizamos las CONQUISTAS históricas de derechos y los movimientos sociales en BOLIVIA y su rol reciente. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un movimiento social (mundial o boliviano) y las conquistas que logró, y elaboran una exposición, un mural o una línea de tiempo de las luchas por los derechos. Identifican una lucha social vigente en su comunidad o país y proponen cómo participar en ella, presentando sus trabajos con compromiso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los movimientos sociales? ¿Cómo lo aprendí? ¿Por qué los derechos que tengo son fruto de luchas? ¿Qué movimientos siguen luchando hoy? ¿Cómo puedo ser parte del cambio? Valoramos los movimientos sociales y la organización colectiva como motor de la justicia, los derechos y la transformación social. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora los movimientos sociales y la organización colectiva como motor de la justicia y la transformación social y asume un compromiso participativo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los movimientos sociales (obrero, feminista, indígena, ecologista) y sus conquistas históricas de derechos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un movimiento social y sus conquistas e identifica una lucha social vigente proponiendo formas de participación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El pueblo en marcha: los movimientos sociales',
    'Estudio de los movimientos sociales y sus conquistas con una línea de tiempo de las luchas por los derechos y una causa vigente.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El mundo del siglo XXI y sus desafíos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=2 AND titulo='El mundo del siglo XXI y los desafíos globales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Hacemos una lista de los grandes problemas que enfrenta el mundo hoy: el cambio climático, las migraciones, las pandemias, las guerras, la desigualdad, la inteligencia artificial. Los estudiantes comentan cómo les afectan. Recuperan la globalización y los problemas globales de 3° y los actualizan al mundo del siglo XXI. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el MUNDO ACTUAL: la GLOBALIZACIÓN, la revolución TECNOLÓGICA y la sociedad de la información, los CONFLICTOS del siglo XXI y el terrorismo, las MIGRACIONES y los refugiados, las DESIGUALDADES globales y la pobreza, la CRISIS AMBIENTAL y climática, las PANDEMIAS y la salud global, los avances tecnológicos y sus DILEMAS (inteligencia artificial) y el papel de los organismos internacionales en un mundo más justo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un desafío global del siglo XXI (el cambio climático, las migraciones, la desigualdad, la IA) y su expresión en Bolivia o su comunidad, lo relacionan con los ODS y elaboran una propuesta o campaña de concienciación y acción. La difunden en la comunidad educativa con compromiso ciudadano global. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el mundo del siglo XXI y sus desafíos? ¿Cómo lo aprendí? ¿Por qué los grandes problemas son globales y nos afectan a todos? ¿Qué puedo hacer yo y mi generación? ¿Cómo se construye un mundo más justo? Valoramos la conciencia global, la solidaridad y el compromiso con los grandes desafíos de la humanidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una conciencia global solidaria y un compromiso activo con los grandes desafíos de la humanidad y la sostenibilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los desafíos globales del siglo XXI (globalización, migraciones, crisis ambiental, tecnología) y su interdependencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un desafío global y su expresión local y elabora una propuesta o campaña de concienciación y acción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo del siglo XXI y sus desafíos',
    'Estudio de los desafíos globales del siglo XXI con la investigación de un desafío y una campaña de concienciación y acción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '4°' AND c.trimestre = 2;


-- ----------- iteracion-3bt-secundaria-cienciassociales-4grado-trim3.sql -----------

-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bt — Secundaria · Ciencias Sociales · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: los sistemas económicos y los modelos de desarrollo, la
--   economía plural de Bolivia, el pensamiento social y descolonizador, y la
--   ciudadanía global, la ética y el proyecto de vida.
-- ¡Con esto 4° CORE queda COMPLETO (6/6) y 1°-4° de Secundaria cerrados!
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',3,1,
 'Desarrollamos la conciencia social, económica y ciudadana mediante el estudio de los sistemas económicos, la economía plural de Bolivia, el pensamiento social y descolonizador y la ciudadanía global, para fortalecer el pensamiento crítico, la identidad y el compromiso con un proyecto de vida y de sociedad transformador.',
 1, ARRAY['Educación productiva territorial','Educación descolonizadora'],
 'Variante A: énfasis en economía, pensamiento social y ciudadanía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','4°',3,1,
 'Analizamos los sistemas económicos y la economía plural de Bolivia, el pensamiento social y descolonizador y la ciudadanía global, y asumimos un proyecto de vida y de sociedad con valores sociocomunitarios, para construir una ciudadanía crítica, soberana y transformadora al concluir el cuarto grado.',
 2, ARRAY['Educación productiva territorial','Educación descolonizadora'],
 'Variante B: énfasis en pensamiento crítico y proyecto de sociedad. Verbo: Analizamos y asumimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',3,
 'Los sistemas económicos y los modelos de desarrollo',
 'La economía y la organización de la producción. Los grandes sistemas económicos: el capitalismo (mercado), el socialismo (planificación) y los modelos mixtos. El neoliberalismo y sus efectos. Los modelos de desarrollo en América Latina. El subdesarrollo y la dependencia. El desarrollo humano y sostenible frente al crecimiento económico. La crítica a los modelos extractivistas. El Vivir Bien como propuesta alternativa de desarrollo. El análisis crítico de los modelos económicos.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','4°',3,
 'La economía plural de Bolivia',
 'El modelo económico boliviano y la economía plural (CPE 2009): comunitaria, estatal, privada y social cooperativa. La nacionalización de los recursos estratégicos. La industrialización con valor agregado (gas, litio, alimentos). La economía comunitaria y los saberes productivos de los pueblos. La redistribución y los programas sociales. Los desafíos de la economía boliviana (diversificación, soberanía alimentaria). El emprendimiento y la producción local con identidad.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','4°',3,
 'El pensamiento social, político y descolonizador',
 'Las grandes ideas que transformaron las sociedades. El liberalismo, el socialismo y otras corrientes del pensamiento. El pensamiento social y político latinoamericano. El indianismo y el katarismo. El pensamiento descolonizador y la crítica a la colonialidad del poder y del saber. La cosmovisión de los pueblos y el Vivir Bien como pensamiento. La importancia de pensar la sociedad con ideas propias. La construcción de un pensamiento crítico, descolonizador e intercultural.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','4°',3,
 'La ciudadanía global, la ética y el proyecto de vida',
 'La ciudadanía en el siglo XXI: local, nacional y global. La ética y los valores sociocomunitarios para la convivencia. Los derechos humanos y la responsabilidad global. La participación democrática y el compromiso social y político de la juventud. La cultura de paz y la resolución de conflictos. El proyecto de vida personal con sentido social y el proyecto de sociedad y de país. El Vivir Bien como horizonte. El rol transformador de la juventud al concluir el cuarto grado.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cómo se organiza la economía: sistemas y modelos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='Los sistemas económicos y los modelos de desarrollo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre cómo se decide qué se produce y para quién: ¿lo decide el mercado, el Estado o la comunidad? Los estudiantes comparan ejemplos (una empresa privada, una empresa estatal, una cooperativa, un ayllu). Recuperan la economía de 3° y profundizan en los sistemas económicos y los modelos de desarrollo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los SISTEMAS ECONÓMICOS: el CAPITALISMO (mercado), el SOCIALISMO (planificación) y los modelos MIXTOS, el NEOLIBERALISMO y sus efectos. Estudiamos los MODELOS DE DESARROLLO en América Latina, el SUBDESARROLLO y la DEPENDENCIA, el DESARROLLO HUMANO y SOSTENIBLE frente al crecimiento, la crítica al EXTRACTIVISMO y el VIVIR BIEN como propuesta alternativa de desarrollo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo de los sistemas económicos (quién decide, ventajas, desventajas) y analizan un modelo de desarrollo concreto (el neoliberal, el extractivista, el del Vivir Bien) con sus efectos sociales y ambientales. Debaten qué modelo de desarrollo necesita Bolivia y presentan sus conclusiones con sentido crítico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas económicos y los modelos de desarrollo? ¿Cómo lo aprendí? ¿Quién debería decidir qué se produce y para quién? ¿Por qué el crecimiento no es lo mismo que el desarrollo humano? ¿Qué propone el Vivir Bien? Valoramos una economía al servicio de las personas y la naturaleza y el pensamiento crítico sobre los modelos de desarrollo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una economía al servicio de las personas y la naturaleza y demuestra pensamiento crítico sobre los modelos de desarrollo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los sistemas económicos, los modelos de desarrollo, la dependencia y el Vivir Bien como propuesta alternativa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara los sistemas económicos y analiza críticamente un modelo de desarrollo con sus efectos sociales y ambientales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se organiza la economía: sistemas y modelos',
    'Estudio de los sistemas económicos y los modelos de desarrollo con un cuadro comparativo y el análisis crítico de un modelo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La economía plural de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='La economía plural de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos en nuestra comunidad distintas formas de economía: una empresa privada, una empresa estatal, una cooperativa minera, una organización comunitaria de productores. Los estudiantes ven que en Bolivia conviven varias economías. Recuperan la economía plural de 3° y la profundizan en el modelo económico boliviano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el MODELO ECONÓMICO boliviano y la ECONOMÍA PLURAL (CPE 2009): comunitaria, estatal, privada y social cooperativa. Estudiamos la NACIONALIZACIÓN de los recursos estratégicos, la INDUSTRIALIZACIÓN con valor agregado (gas, LITIO, alimentos), la ECONOMÍA COMUNITARIA y los saberes productivos de los pueblos, la REDISTRIBUCIÓN y los programas sociales, y los desafíos (diversificación, SOBERANÍA ALIMENTARIA) y el emprendimiento local con identidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan una experiencia de la economía plural de su región (una cooperativa, una empresa comunitaria, un emprendimiento local) e investigan su funcionamiento y su aporte. Elaboran una propuesta de emprendimiento productivo con identidad y valor agregado para su comunidad, basada en los recursos locales, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía plural de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviven distintas formas de economía? ¿Por qué industrializar con valor agregado? ¿Cómo puedo aportar a la economía de mi comunidad? Valoramos la economía plural, comunitaria y productiva de Bolivia y el emprendimiento con identidad y soberanía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la economía plural, comunitaria y productiva de Bolivia y el emprendimiento con identidad, soberanía y responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la economía plural de Bolivia, la nacionalización, la industrialización con valor agregado y la economía comunitaria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza una experiencia de la economía plural y elabora una propuesta de emprendimiento con identidad y valor agregado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía plural de Bolivia',
    'Estudio de la economía plural de Bolivia con el análisis de una experiencia local y una propuesta de emprendimiento con identidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Pensar con ideas propias: pensamiento descolonizador"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='El pensamiento social, político y descolonizador';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre frases que guían a las sociedades: "todos somos iguales", "la tierra es de quien la trabaja", "ama sua, ama llulla, ama qhella". Los estudiantes reconocen que las ideas mueven la historia. Recuperan la Ilustración y los movimientos sociales y descubren el pensamiento social, político y descolonizador. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos las grandes IDEAS que transformaron las sociedades: el LIBERALISMO, el SOCIALISMO y otras corrientes, y el PENSAMIENTO social y político LATINOAMERICANO. Estudiamos el INDIANISMO y el KATARISMO, el PENSAMIENTO DESCOLONIZADOR y la crítica a la COLONIALIDAD del poder y del saber, la cosmovisión de los pueblos y el VIVIR BIEN como pensamiento, y la importancia de pensar la sociedad con IDEAS PROPIAS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan una corriente de pensamiento o un pensador (latinoamericano, indianista, descolonizador) y sus ideas centrales, y elaboran una exposición o un ensayo breve. Reflexionan sobre cómo el pensamiento descolonizador ayuda a comprender y transformar la realidad de Bolivia, y comparten sus análisis valorando las ideas propias. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el pensamiento social y descolonizador? ¿Cómo lo aprendí? ¿Por qué es importante pensar la sociedad con ideas propias y no solo copiadas? ¿Qué aporta el pensamiento descolonizador? ¿Qué ideas quiero defender? Valoramos el pensamiento crítico, descolonizador e intercultural como herramienta para comprender y transformar el mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el pensamiento crítico, descolonizador e intercultural como herramienta para comprender y transformar el mundo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las corrientes del pensamiento social y político, el indianismo, el katarismo y el pensamiento descolonizador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una corriente de pensamiento o un pensador y reflexiona sobre el aporte del pensamiento descolonizador a Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pensar con ideas propias: pensamiento descolonizador',
    'Estudio del pensamiento social, político y descolonizador con la investigación de una corriente o pensador y su aporte a Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ciudadanos del mundo: ética y proyecto de vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='La ciudadanía global, la ética y el proyecto de vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre qué tipo de personas y de sociedad queremos ser: ¿qué valores nos guían?, ¿cómo aportamos a la comunidad, al país y al mundo? Los estudiantes comparten sus sueños y preocupaciones. Integran todo lo aprendido en el año para pensar su ciudadanía y su proyecto de vida, cerrando el cuarto grado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIUDADANÍA del siglo XXI (local, nacional y GLOBAL), la ÉTICA y los VALORES SOCIOCOMUNITARIOS, los DERECHOS HUMANOS y la responsabilidad global, la PARTICIPACIÓN democrática y el compromiso social y político de la juventud, la CULTURA DE PAZ y la resolución de conflictos, el PROYECTO DE VIDA con sentido social y el proyecto de SOCIEDAD y de país, con el VIVIR BIEN como horizonte y el rol transformador de la juventud. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Cada estudiante elabora su PROYECTO DE VIDA con sentido social, vinculando sus metas personales con el aporte a su comunidad y al país, los valores sociocomunitarios y los desafíos del mundo actual. En grupos, construyen una propuesta de "país que soñamos" o un manifiesto de ciudadanía global, que comparten en un acto de cierre del cuarto grado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí en ciencias sociales este año y cómo me ayuda a proyectarme? ¿Cómo lo aprendí? ¿Qué tipo de ciudadano del mundo quiero ser? ¿Cómo aporto a mi comunidad, mi país y la humanidad? ¿Qué compromisos asumo? Valoramos el proyecto de vida con sentido social y la ciudadanía global, ética y transformadora al concluir el cuarto grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume un proyecto de vida con sentido social y una ciudadanía global, ética y transformadora con valores sociocomunitarios.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ciudadanía global, la ética y los valores sociocomunitarios y el sentido del proyecto de vida y de sociedad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora su proyecto de vida con sentido social y construye una propuesta de país o un manifiesto de ciudadanía global.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudadanos del mundo: ética y proyecto de vida',
    'Estudio de la ciudadanía global y la ética con la elaboración del proyecto de vida con sentido social y un manifiesto ciudadano.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '4°' AND c.trimestre = 3;

