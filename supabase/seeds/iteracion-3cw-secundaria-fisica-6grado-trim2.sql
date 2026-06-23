-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cw — Secundaria · Física · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (termodinámica) → las ONDAS, el SONIDO y la LUZ:
--   el movimiento ondulatorio, el sonido y la acústica, la óptica geométrica
--   y la óptica física y los instrumentos.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','6°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del movimiento ondulatorio, el sonido y la acústica, la óptica geométrica y la óptica física, a través de la experimentación y la resolución de problemas, para comprender las ondas y la luz y su aplicación en la tecnología y la comunicación.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en ondas, sonido y óptica. Verbo: Desarrollamos.'),
('Secundaria','Física','6°',2,1,
 'Investigamos las ondas, el sonido y la luz mediante experimentos y problemas de óptica y acústica, para comprender los fenómenos ondulatorios y luminosos y relacionarlos con los instrumentos, la salud auditiva y visual y las comunicaciones.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','6°',2,
 'El movimiento ondulatorio',
 'El movimiento armónico simple (el péndulo y el resorte). Las ondas y su naturaleza. Los tipos de ondas (mecánicas y electromagnéticas; longitudinales y transversales). Los elementos de una onda (amplitud, longitud de onda, frecuencia, período, velocidad). La ecuación de la onda (v = λ·f). Los fenómenos ondulatorios: reflexión, refracción, difracción e interferencia. Las ondas estacionarias. La resolución de problemas de ondas y la comprensión de los fenómenos ondulatorios.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',2,
 'El sonido y la acústica',
 'El sonido como onda mecánica longitudinal. La producción y la propagación del sonido. Las cualidades del sonido (intensidad, tono y timbre). La velocidad del sonido en distintos medios. Los fenómenos acústicos (eco, reverberación, resonancia). El efecto Doppler. El nivel de intensidad sonora (decibeles) y la contaminación acústica. La salud auditiva. Las aplicaciones del sonido (música, ecografía, sonar). La resolución de problemas de acústica del contexto.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',2,
 'La luz y la óptica geométrica',
 'La naturaleza de la luz y su velocidad. La óptica geométrica: la propagación rectilínea de la luz. La reflexión de la luz y los espejos (planos y esféricos). La refracción de la luz y la ley de Snell. Las lentes (convergentes y divergentes) y la formación de imágenes. Los instrumentos ópticos (lupa, microscopio, telescopio). El ojo humano y los defectos de la visión y su corrección. La resolución de problemas de espejos y lentes.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','6°',2,
 'La óptica física y la luz como onda',
 'La luz como onda electromagnética. El espectro electromagnético y la luz visible. Los fenómenos de la óptica física: la dispersión de la luz (el arcoíris). La interferencia y la difracción de la luz. La polarización. El color y la visión del color. Las aplicaciones (láser, fibra óptica, fotografía, pantallas). Las ondas electromagnéticas y las comunicaciones. La valoración de la óptica en la ciencia, la tecnología y la comunicación moderna.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El movimiento de las ondas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='El movimiento ondulatorio';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Generamos ondas en una cuerda y en el agua y observamos cómo se propagan, se reflejan y se cruzan. Los estudiantes identifican los elementos de una onda. Recuperan el sonido y las ondas de 3° y los retoman con rigor: el movimiento armónico simple y los fenómenos ondulatorios. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el MOVIMIENTO ARMÓNICO SIMPLE (péndulo, resorte), las ONDAS y su naturaleza, los TIPOS (MECÁNICAS y ELECTROMAGNÉTICAS; LONGITUDINALES y TRANSVERSALES), los ELEMENTOS (AMPLITUD, LONGITUD DE ONDA, FRECUENCIA, PERÍODO, velocidad), la ECUACIÓN (v = λ·f), los FENÓMENOS (REFLEXIÓN, REFRACCIÓN, DIFRACCIÓN, INTERFERENCIA) y las ONDAS ESTACIONARIAS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de ondas (relacionando velocidad, longitud de onda, frecuencia y período) e identifican los fenómenos ondulatorios en situaciones reales. Realizan una experiencia con ondas (en una cuerda o el agua) observando reflexión, interferencia u ondas estacionarias, y presentan su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento ondulatorio? ¿Cómo lo aprendí? ¿Qué elementos describen una onda? ¿Cómo se relacionan? ¿Qué fenómenos ondulatorios reconozco? Valoramos el modelo ondulatorio por describir fenómenos tan diversos como el sonido, la luz y las comunicaciones con un mismo lenguaje. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora el modelo ondulatorio por describir el sonido, la luz y las comunicaciones con un mismo lenguaje.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento armónico simple, los tipos y elementos de las ondas y los fenómenos ondulatorios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de ondas, identifica fenómenos ondulatorios y realiza una experiencia con ondas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El movimiento de las ondas',
    'Estudio del movimiento ondulatorio con problemas de ondas y una experiencia de reflexión, interferencia u ondas estacionarias.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El sonido y la acústica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='El sonido y la acústica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Experimentamos con sonidos graves y agudos, fuertes y suaves, y con el eco y la resonancia de instrumentos. Los estudiantes relacionan las cualidades del sonido con las ondas. Aplican el modelo ondulatorio de C1 al sonido y la acústica, incluido el efecto Doppler. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el SONIDO como onda MECÁNICA LONGITUDINAL, su PRODUCCIÓN y PROPAGACIÓN, las CUALIDADES (INTENSIDAD, TONO, TIMBRE), la VELOCIDAD del sonido en distintos medios, los FENÓMENOS ACÚSTICOS (ECO, REVERBERACIÓN, RESONANCIA), el EFECTO DOPPLER, el nivel de intensidad sonora (DECIBELES) y la CONTAMINACIÓN ACÚSTICA, la SALUD AUDITIVA y las aplicaciones (música, ECOGRAFÍA, SONAR). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de acústica (velocidad del sonido, eco, frecuencia, decibeles) y relacionan las cualidades del sonido con sus magnitudes. Realizan una medición del nivel de ruido de su entorno o un análisis de la salud auditiva, y proponen medidas contra la contaminación acústica, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sonido y la acústica? ¿Cómo lo aprendí? ¿Qué determina el tono, la intensidad y el timbre? ¿Qué es el efecto Doppler? ¿Cómo cuido mi salud auditiva? Valoramos la física del sonido para comprender la música, la comunicación y para cuidar la salud auditiva frente a la contaminación acústica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física del sonido para comprender la música y la comunicación y cuida la salud auditiva ante el ruido.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el sonido, sus cualidades, los fenómenos acústicos, el efecto Doppler y la contaminación acústica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de acústica y mide o analiza el ruido del entorno proponiendo medidas contra la contaminación acústica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El sonido y la acústica',
    'Estudio del sonido y la acústica con problemas y una medición del ruido del entorno y medidas contra la contaminación acústica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La luz: espejos y lentes"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='La luz y la óptica geométrica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos cómo un espejo y una lente forman imágenes, cómo una cuchara en el agua parece quebrada y cómo una lupa aumenta. Los estudiantes exploran la reflexión y la refracción. Recuperan la luz de 3° y la retoman con rigor: la óptica geométrica, los espejos y las lentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la naturaleza de la LUZ y su velocidad, la ÓPTICA GEOMÉTRICA y la PROPAGACIÓN RECTILÍNEA, la REFLEXIÓN y los ESPEJOS (planos y ESFÉRICOS), la REFRACCIÓN y la LEY DE SNELL, las LENTES (CONVERGENTES y DIVERGENTES) y la FORMACIÓN DE IMÁGENES, los INSTRUMENTOS ÓPTICOS (lupa, MICROSCOPIO, TELESCOPIO) y el OJO HUMANO y los DEFECTOS de la visión. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen diagramas de rayos y resuelven problemas de espejos y lentes (posición, tamaño y naturaleza de la imagen) y aplican la ley de Snell. Analizan un instrumento óptico o un defecto visual y su corrección, y construyen un instrumento óptico sencillo (cámara oscura, periscopio), presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la luz y la óptica geométrica? ¿Cómo lo aprendí? ¿Cómo forman imágenes los espejos y las lentes? ¿Qué dice la ley de Snell? ¿Cómo se corrigen los defectos visuales? Valoramos la óptica para comprender la visión, diseñar instrumentos y cuidar la salud visual. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor y valora la óptica para comprender la visión, diseñar instrumentos y cuidar la salud visual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la reflexión, los espejos, la refracción, la ley de Snell, las lentes y la formación de imágenes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye diagramas de rayos, resuelve problemas de espejos y lentes y construye un instrumento óptico sencillo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz: espejos y lentes',
    'Estudio de la óptica geométrica con diagramas de rayos, problemas de espejos y lentes y la construcción de un instrumento óptico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La luz como onda: óptica física"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='6°'
      AND trimestre=2 AND titulo='La óptica física y la luz como onda';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Descomponemos la luz blanca con un prisma y vemos los colores del arcoíris, y observamos los reflejos irisados de un CD. Los estudiantes descubren que la luz se comporta como onda. Conectan la óptica geométrica de C3 con la naturaleza ondulatoria y electromagnética de la luz. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la LUZ como ONDA ELECTROMAGNÉTICA, el ESPECTRO ELECTROMAGNÉTICO y la luz VISIBLE, los fenómenos de la ÓPTICA FÍSICA (DISPERSIÓN — el ARCOÍRIS, INTERFERENCIA, DIFRACCIÓN, POLARIZACIÓN), el COLOR y la VISIÓN del color, las aplicaciones (LÁSER, FIBRA ÓPTICA, fotografía, pantallas) y las ondas electromagnéticas y las COMUNICACIONES. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan experiencias de óptica física (dispersión con un prisma, difracción con un CD, mezcla de colores) y las explican con la naturaleza ondulatoria de la luz. Investigan una aplicación tecnológica (el láser, la fibra óptica, las pantallas) y elaboran un esquema del espectro electromagnético, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la óptica física y la luz como onda? ¿Cómo lo aprendí? ¿Por qué la luz es una onda electromagnética? ¿Cómo se forma el arcoíris? ¿Cómo funciona la fibra óptica? Valoramos la óptica física por revelar la naturaleza de la luz y sustentar tecnologías clave de la comunicación moderna. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la óptica física por revelar la naturaleza de la luz y sustentar tecnologías clave de la comunicación moderna.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la luz como onda electromagnética, el espectro, la dispersión, la interferencia, la difracción y la polarización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Realiza experiencias de óptica física, las explica con el modelo ondulatorio e investiga una aplicación tecnológica de la luz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz como onda: óptica física',
    'Estudio de la óptica física con experiencias de dispersión y difracción y la investigación de una aplicación tecnológica de la luz.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '6°' AND c.trimestre = 2;
