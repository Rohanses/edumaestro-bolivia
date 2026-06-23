-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bw — Secundaria · Matemática · 5° Grado · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: los vectores, la geometría analítica del espacio, las
--   sucesiones y los límites de sucesiones, y las series.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Matemática','5°',3,1,
 'Desarrollamos el pensamiento lógico-matemático mediante el estudio de los vectores, la geometría analítica del espacio, las sucesiones y las series, aplicándolos a la representación, la medición y el análisis de procesos infinitos, para fortalecer el razonamiento, la abstracción y la visión espacial.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en vectores, espacio, sucesiones y series. Verbo: Desarrollamos.'),
('Secundaria','Matemática','5°',3,1,
 'Aplicamos las operaciones con vectores, la geometría analítica del espacio y el análisis de sucesiones y series en la resolución de problemas del contexto, desarrollando el razonamiento, la visión espacial y la comprensión del infinito con autonomía.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en aplicación, visión espacial e infinito. Verbo: Aplicamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Matemática','5°',3,
 'Los vectores en el plano y el espacio',
 'El vector como magnitud con módulo, dirección y sentido. Los vectores en el plano (R²) y en el espacio (R³): componentes. Las operaciones con vectores: adición, sustracción, producto por un escalar. El módulo de un vector. El producto escalar y el ángulo entre vectores. La perpendicularidad y el paralelismo. Las aplicaciones de los vectores a la física (fuerzas, velocidades) y a la geometría. La representación vectorial de situaciones del contexto.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',3,
 'La geometría analítica del espacio',
 'El sistema de coordenadas en el espacio (tres dimensiones). La distancia entre dos puntos y el punto medio en el espacio. La ecuación vectorial y paramétrica de la recta en el espacio (noción). La ecuación del plano (noción). Las posiciones relativas de rectas y planos. La representación de figuras en el espacio. La aplicación de la geometría analítica del espacio a la modelización tridimensional y a la tecnología.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',3,
 'Las sucesiones y su límite',
 'Repaso de las sucesiones y las progresiones (aritmética y geométrica). El término general de una sucesión. La monotonía y el acotamiento de una sucesión. El límite de una sucesión: la noción de convergencia y divergencia. El cálculo de límites de sucesiones sencillas. El número e como límite. La aplicación de las sucesiones a la modelización de procesos discretos (crecimiento, ahorro, fenómenos repetitivos).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Matemática','5°',3,
 'Las series y el infinito',
 'La serie como suma de los términos de una sucesión. La suma de una progresión aritmética y geométrica. La serie geométrica y su suma cuando converge (|r| < 1). La idea de suma infinita y la convergencia. Las aplicaciones de las series (interés compuesto, fractales, aproximaciones). La paradoja del infinito y la reflexión matemática sobre lo infinito. La resolución de problemas con series del contexto.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Flechas con dirección: los vectores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Los vectores en el plano y el espacio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Recuperamos la idea de vector que vimos en Física (fuerzas, velocidades) y la llevamos al lenguaje matemático en el plano y el espacio. Los estudiantes representan desplazamientos y fuerzas con flechas y los operan. Profundizan en los vectores con sus componentes y operaciones, como puente entre la geometría y la física. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el VECTOR (módulo, dirección, sentido) en el PLANO (R²) y el ESPACIO (R³) con sus COMPONENTES. Estudiamos las OPERACIONES (adición, producto por un escalar), el MÓDULO, el PRODUCTO ESCALAR y el ÁNGULO entre vectores, la PERPENDICULARIDAD y el PARALELISMO, y las aplicaciones a la física (fuerzas, velocidades) y a la geometría. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes operan con vectores (suman, restan, multiplican por escalar), calculan módulos, productos escalares y ángulos, y determinan si dos vectores son perpendiculares o paralelos. Aplican los vectores a un problema de física o geometría (la resultante de fuerzas, el ángulo entre dos direcciones) y presentan su solución. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los vectores? ¿Cómo lo aprendí? ¿Cómo unen los vectores la geometría y la física? ¿Qué me dice el producto escalar? ¿Dónde uso vectores? Valoramos los vectores como lenguaje común de la matemática y la física para describir el mundo con dirección y sentido. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra precisión y rigor y valora los vectores como lenguaje común de la matemática y la física.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende los vectores en R² y R³, sus operaciones, el módulo, el producto escalar y el ángulo entre vectores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Opera con vectores, calcula módulos, productos escalares y ángulos y los aplica a un problema de física o geometría.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Flechas con dirección: los vectores',
    'Estudio de los vectores en el plano y el espacio con sus operaciones y su aplicación a la física y la geometría.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Geometría en tres dimensiones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='La geometría analítica del espacio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Pensamos cómo se ubica un punto en el espacio (no solo en una hoja): la posición de un dron, la esquina de una habitación, un objeto 3D en una computadora. Los estudiantes ven que hacen falta tres coordenadas. Recuperan la geometría analítica del plano de 3° y los vectores, y descubren la geometría analítica del espacio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos el sistema de COORDENADAS en el ESPACIO (tres dimensiones), la DISTANCIA entre dos puntos y el PUNTO MEDIO. Estudiamos la ecuación VECTORIAL y PARAMÉTRICA de la RECTA en el espacio y la ecuación del PLANO, las posiciones RELATIVAS de rectas y planos, y la aplicación de la geometría analítica del espacio a la modelización tridimensional y la tecnología (gráficos 3D). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes ubican puntos en el espacio, calculan distancias y puntos medios y escriben la ecuación de una recta o un plano a partir de datos. Modelan una situación tridimensional (la trayectoria de un dron, una estructura) con coordenadas y ecuaciones del espacio, y presentan su representación analizando las posiciones relativas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geometría analítica del espacio? ¿Cómo lo aprendí? ¿Cómo describo posiciones y figuras en 3D con números? ¿Dónde se usa (gráficos por computadora, drones, arquitectura)? ¿Qué me costó visualizar en el espacio? Valoramos la matemática para representar y manejar el espacio tridimensional, base de la tecnología 3D. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra visión espacial y rigor y valora la matemática para representar el espacio tridimensional y la tecnología 3D.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende las coordenadas en el espacio, la distancia, el punto medio y las ecuaciones de la recta y el plano.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Ubica puntos, calcula distancias y escribe ecuaciones en el espacio y modela una situación tridimensional del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Geometría en tres dimensiones',
    'Estudio de la geometría analítica del espacio con la modelización de una situación tridimensional del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Hacia dónde van las sucesiones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Las sucesiones y su límite';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Observamos sucesiones que se acercan a un valor: 1, 1/2, 1/3, 1/4… que se aproxima a 0, o un ahorro que tiende a un tope. Los estudiantes calculan más términos y notan la tendencia. Recuperan las progresiones de 3° y el límite de funciones de 5° T1 y descubren el límite de una sucesión y la idea de convergencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Repasamos las SUCESIONES y las PROGRESIONES y el TÉRMINO GENERAL, e introducimos la MONOTONÍA y el ACOTAMIENTO. Sistematizamos el LÍMITE de una sucesión: la CONVERGENCIA y la DIVERGENCIA, el cálculo de límites de sucesiones sencillas y el NÚMERO e como límite. Aplicamos las sucesiones a la modelización de procesos discretos (crecimiento, ahorro, fenómenos repetitivos). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes analizan sucesiones determinando si son monótonas y acotadas y calculan límites de sucesiones sencillas, decidiendo si convergen o divergen. Modelan un proceso discreto del contexto (un ahorro que se aproxima a un tope, un crecimiento) con una sucesión y analizan su tendencia, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las sucesiones y su límite? ¿Cómo lo aprendí? ¿Qué significa que una sucesión converja? ¿Cómo modelo un proceso que se acerca a un tope? ¿Qué relación hay con el límite de funciones? Valoramos la matemática para describir y predecir procesos que se aproximan a un valor con el paso del tiempo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra rigor analítico y valora la matemática para describir y predecir procesos que tienden a un valor.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la monotonía, el acotamiento y el límite de una sucesión y la convergencia y la divergencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Analiza la monotonía y el acotamiento, calcula límites de sucesiones y modela un proceso discreto del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hacia dónde van las sucesiones',
    'Estudio del límite de las sucesiones (convergencia) con la modelización de un proceso discreto del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Sumar infinito: las series"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°'
      AND trimestre=3 AND titulo='Las series y el infinito';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Práctica',
   'Planteamos una paradoja: si avanzo la mitad de la distancia, luego la mitad de lo que falta, y así infinitamente, ¿llego alguna vez? Los estudiantes suman 1/2 + 1/4 + 1/8 + … y se sorprenden de que el total se acerca a 1. Recuperan las progresiones geométricas y descubren las series y la suma infinita. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Teoría',
   'Sistematizamos la SERIE como suma de los términos de una sucesión, la SUMA de una progresión aritmética y geométrica, y la SERIE GEOMÉTRICA y su suma cuando CONVERGE (|r| < 1). Estudiamos la idea de SUMA INFINITA y la CONVERGENCIA, las aplicaciones (interés compuesto, fractales, aproximaciones) y la reflexión matemática sobre lo INFINITO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Producción',
   'Los estudiantes calculan la suma de progresiones y de series geométricas convergentes, y determinan si una serie geométrica converge o diverge. Aplican las series a un caso real (el valor de una inversión, una aproximación, un patrón fractal) y presentan su análisis, reflexionando sobre cómo una suma de infinitos términos puede dar un valor finito. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Matemática','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las series y el infinito? ¿Cómo lo aprendí? ¿Cómo puede una suma de infinitos términos dar un resultado finito? ¿Qué aplicaciones tiene? ¿Qué me hizo pensar la idea de infinito? Valoramos la matemática como un saber capaz de dominar y comprender el infinito, una de las ideas más profundas del pensamiento humano. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SER',
   'Demuestra asombro intelectual ante el infinito y valora la matemática como saber capaz de comprenderlo y dominarlo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','SABER',
   'Comprende la serie, la suma de progresiones, la serie geométrica y su convergencia y la idea de suma infinita.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Matemática','HACER',
   'Calcula sumas de series geométricas convergentes, decide su convergencia y las aplica a un caso real del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Sumar infinito: las series',
    'Estudio de las series y la convergencia con el cálculo de sumas infinitas y su aplicación a un caso real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Matemática 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Matemática' AND c.grado = '5°' AND c.trimestre = 3;
