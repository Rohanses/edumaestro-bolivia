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
