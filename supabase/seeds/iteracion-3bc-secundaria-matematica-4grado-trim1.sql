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
