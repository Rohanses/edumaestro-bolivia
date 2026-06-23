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
