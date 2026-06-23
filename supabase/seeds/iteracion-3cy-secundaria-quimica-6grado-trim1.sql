-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cy — Secundaria · Química · 6° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la QUÍMICA FÍSICA: la termoquímica, la cinética
--   química, el equilibrio químico y el equilibrio iónico. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','6°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la termoquímica, la cinética química, el equilibrio químico y el equilibrio iónico, a través de la experimentación y la resolución de problemas, para comprender la energía, la velocidad y el equilibrio de las reacciones y su aplicación productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en termoquímica, cinética y equilibrio. Verbo: Desarrollamos.'),
('Secundaria','Química','6°',1,1,
 'Investigamos la energía de las reacciones, la velocidad y los factores que la afectan y el equilibrio químico e iónico, mediante experimentos y cálculos, para comprender el comportamiento de las reacciones y aplicarlo a los procesos industriales y ambientales.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a procesos. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','6°',1,
 'La termoquímica',
 'La energía en las reacciones químicas. Las reacciones exotérmicas y endotérmicas. La entalpía y la variación de entalpía de reacción. Los diagramas de energía. La ley de Hess y el cálculo de entalpías. La entalpía de formación, de combustión y de enlace. La energía de los combustibles y los alimentos. La espontaneidad de las reacciones (entropía y energía libre, nociones). La resolución de problemas de termoquímica y su aplicación a la energía y la producción.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','6°',1,
 'La cinética química',
 'La velocidad de reacción y su medición. La teoría de las colisiones y la energía de activación. Los factores que afectan la velocidad de reacción (concentración, temperatura, superficie de contacto, catalizadores). Los catalizadores y la catálisis. Los mecanismos de reacción (noción). La ley de velocidad (noción). La cinética en los procesos biológicos e industriales. La resolución de problemas y la experimentación sobre la velocidad de las reacciones del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','6°',1,
 'El equilibrio químico',
 'Las reacciones reversibles y el estado de equilibrio. La constante de equilibrio (Kc, Kp) y su significado. El cociente de reacción. El principio de Le Chatelier y el desplazamiento del equilibrio (efecto de la concentración, la presión y la temperatura). El equilibrio en los procesos industriales (la síntesis del amoníaco, nociones). El equilibrio en los sistemas naturales. La resolución de problemas de equilibrio químico y la predicción del comportamiento de las reacciones.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','6°',1,
 'El equilibrio iónico: ácidos, bases y solubilidad',
 'El equilibrio iónico en disolución. Las teorías ácido-base (Arrhenius, Brønsted-Lowry). La autoionización del agua y el producto iónico. El pH y el pOH y su cálculo. Los ácidos y bases fuertes y débiles y sus constantes (Ka, Kb). La hidrólisis de sales. Las disoluciones reguladoras (buffer) y su importancia biológica. El equilibrio de solubilidad y el producto de solubilidad. La resolución de problemas de pH y equilibrio iónico.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La energía de las reacciones: termoquímica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='La termoquímica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comprobamos que unas reacciones liberan calor (una combustión, una disolución) y otras lo absorben (una mezcla que se enfría). Los estudiantes miden los cambios de temperatura. Recuperan las reacciones químicas y la energía de 4°-5° y las retoman con rigor: la termoquímica y la entalpía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ENERGÍA en las reacciones, las reacciones EXOTÉRMICAS y ENDOTÉRMICAS, la ENTALPÍA y su VARIACIÓN, los DIAGRAMAS DE ENERGÍA, la LEY DE HESS y el cálculo de entalpías, la entalpía de FORMACIÓN, COMBUSTIÓN y ENLACE, la energía de los COMBUSTIBLES y la ESPONTANEIDAD (ENTROPÍA y ENERGÍA LIBRE), con su aplicación a la energía y la producción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan la variación de entalpía de reacciones aplicando la ley de Hess y las entalpías de formación, y construyen diagramas de energía. Realizan una experiencia de medición del calor de una reacción (calorimetría sencilla) y comparan combustibles por su energía, presentando sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la termoquímica? ¿Cómo lo aprendí? ¿Qué es la entalpía? ¿Cómo aplico la ley de Hess? ¿Qué hace espontánea a una reacción? Valoramos la termoquímica para comprender y aprovechar la energía de las reacciones químicas en los combustibles, los alimentos y la industria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora la termoquímica para comprender y aprovechar la energía de las reacciones químicas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la entalpía, los diagramas de energía, la ley de Hess y la espontaneidad de las reacciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula entalpías de reacción con la ley de Hess, construye diagramas de energía y mide el calor de una reacción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía de las reacciones: termoquímica',
    'Estudio de la termoquímica con el cálculo de entalpías por la ley de Hess y una experiencia de medición del calor de reacción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La velocidad de las reacciones: cinética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='La cinética química';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos cómo una pastilla efervescente se disuelve más rápido en agua caliente o triturada, y cómo un catalizador acelera una reacción. Los estudiantes identifican los factores de la velocidad. Recuperan la cinética y los catalizadores de 4° y los retoman con rigor: la teoría de las colisiones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la VELOCIDAD de reacción y su medición, la TEORÍA DE LAS COLISIONES y la ENERGÍA DE ACTIVACIÓN, los FACTORES que afectan la velocidad (CONCENTRACIÓN, TEMPERATURA, SUPERFICIE de contacto, CATALIZADORES), la CATÁLISIS, los MECANISMOS de reacción y la LEY DE VELOCIDAD, con la cinética en los procesos biológicos e industriales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes diseñan y ejecutan un experimento que mide cómo un factor (temperatura, concentración, superficie, catalizador) afecta la velocidad de una reacción, registran datos y los grafican. Explican los resultados con la teoría de las colisiones y la energía de activación, presentando su informe. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cinética química? ¿Cómo lo aprendí? ¿Qué factores controlan la velocidad de una reacción? ¿Qué es la energía de activación? ¿Cómo actúa un catalizador? Valoramos la cinética química para controlar las reacciones en la industria, la biología y la vida cotidiana con base experimental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor experimental y valora la cinética química para controlar las reacciones en la industria y la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la velocidad de reacción, la teoría de las colisiones, la energía de activación y los factores y la catálisis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Diseña y ejecuta un experimento sobre un factor de la velocidad de reacción y explica los resultados con la teoría de colisiones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La velocidad de las reacciones: cinética',
    'Estudio de la cinética química con un experimento sobre un factor de la velocidad de reacción explicado por la teoría de colisiones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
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
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='El equilibrio químico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos una reacción reversible que cambia de color al añadir un reactivo o calentar, y vuelve al cambiar las condiciones. Los estudiantes descubren el equilibrio dinámico. Aplican la cinética de C2 para comprender el estado de equilibrio y el principio de Le Chatelier. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las reacciones REVERSIBLES y el ESTADO DE EQUILIBRIO, la CONSTANTE DE EQUILIBRIO (Kc, Kp) y su significado, el COCIENTE de reacción, el principio de LE CHATELIER y el DESPLAZAMIENTO del equilibrio (CONCENTRACIÓN, PRESIÓN, TEMPERATURA), el equilibrio en procesos INDUSTRIALES (síntesis del AMONÍACO) y en los sistemas NATURALES. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes resuelven problemas de equilibrio (cálculo de la constante, del cociente y de concentraciones en equilibrio) y predicen, con Le Chatelier, cómo se desplaza un equilibrio al cambiar las condiciones. Analizan la optimización de un proceso industrial mediante el equilibrio y presentan su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio químico? ¿Cómo lo aprendí? ¿Qué significa que una reacción está en equilibrio? ¿Qué dice la constante de equilibrio? ¿Cómo predigo un desplazamiento con Le Chatelier? Valoramos el equilibrio químico para entender y optimizar las reacciones en la industria y la naturaleza. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora el equilibrio químico para entender y optimizar las reacciones en la industria y la naturaleza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el estado de equilibrio, la constante de equilibrio, el cociente de reacción y el principio de Le Chatelier.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Resuelve problemas de equilibrio y predice el desplazamiento con Le Chatelier aplicándolo a un proceso industrial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El equilibrio químico',
    'Estudio del equilibrio químico y el principio de Le Chatelier con la resolución de problemas y la optimización de un proceso industrial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ácidos, bases y solubilidad: equilibrio iónico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='6°'
      AND trimestre=1 AND titulo='El equilibrio iónico: ácidos, bases y solubilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Medimos el pH de distintas sustancias y observamos cómo una disolución reguladora resiste los cambios de pH. Los estudiantes profundizan en la acidez como un equilibrio. Recuperan los ácidos, las bases y el pH de 4° y los retoman con rigor: el equilibrio iónico y el cálculo de pH. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el EQUILIBRIO IÓNICO en disolución, las TEORÍAS ácido-base (ARRHENIUS, BRØNSTED-LOWRY), la AUTOIONIZACIÓN del agua y el PRODUCTO IÓNICO, el pH y el pOH y su CÁLCULO, los ácidos y bases FUERTES y DÉBILES y sus constantes (Ka, Kb), la HIDRÓLISIS de sales, las disoluciones REGULADORAS (BUFFER) y el EQUILIBRIO DE SOLUBILIDAD y el producto de solubilidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes calculan el pH de disoluciones de ácidos y bases fuertes y débiles y analizan el comportamiento de una disolución reguladora. Realizan una experiencia midiendo el pH y resolviendo problemas de equilibrio iónico, y explican la importancia de los buffer en la sangre o el ambiente, presentando su trabajo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio iónico? ¿Cómo lo aprendí? ¿Cómo calculo el pH de una disolución? ¿Qué diferencia a un ácido fuerte de uno débil? ¿Por qué son importantes las disoluciones reguladoras? Valoramos el equilibrio iónico para comprender la acidez, la salud (el pH de la sangre) y los procesos ambientales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y valora el equilibrio iónico para comprender la acidez, la salud y los procesos ambientales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las teorías ácido-base, el cálculo de pH, los ácidos y bases débiles, los buffer y el equilibrio de solubilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Calcula el pH de disoluciones, analiza una disolución reguladora y resuelve problemas de equilibrio iónico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ácidos, bases y solubilidad: equilibrio iónico',
    'Estudio del equilibrio iónico con el cálculo de pH, el análisis de disoluciones reguladoras y problemas de solubilidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '6°' AND c.trimestre = 1;
