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
