-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cc — Secundaria · Biología-Geografía · 5° · Trimestre 3
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: el sistema inmunológico y las enfermedades, las
--   enfermedades y los estilos de vida, la salud pública y la epidemiología,
--   y la geografía económica de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','5°',3,1,
 'Desarrollamos la comprensión científica de la salud y del territorio mediante el estudio del sistema inmunológico, las enfermedades, la salud pública y la geografía económica de Bolivia, para fortalecer el autocuidado, la salud comunitaria y la valoración del desarrollo productivo.',
 1, ARRAY['Educación inclusiva','Educación productiva territorial'],
 'Variante A: énfasis en inmunología, salud pública y economía territorial. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','5°',3,1,
 'Investigamos el sistema inmunológico y la prevención de enfermedades, la salud pública y la epidemiología y la geografía económica de Bolivia, asumiendo el autocuidado, la salud comunitaria y el compromiso con el desarrollo al concluir el quinto grado.',
 2, ARRAY['Educación inclusiva','Educación productiva territorial'],
 'Variante B: énfasis en salud comunitaria y desarrollo. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','5°',3,
 'El sistema inmunológico y las enfermedades infecciosas',
 'El sistema inmunológico y las defensas del cuerpo (barreras, inmunidad innata y adquirida). Los agentes patógenos (bacterias, virus, hongos, parásitos) y las enfermedades infecciosas. Los mecanismos de transmisión y de contagio. La respuesta inmune y la memoria inmunológica. Las vacunas y la inmunización. Los antibióticos y la resistencia antimicrobiana. Las epidemias y las pandemias. La prevención de las enfermedades infecciosas en la comunidad.',
 1, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',3,
 'Las enfermedades y los estilos de vida',
 'Las enfermedades no transmisibles (cardiovasculares, diabetes, cáncer, respiratorias crónicas) y su relación con los estilos de vida. Los factores de riesgo (sedentarismo, mala alimentación, tabaco, alcohol, estrés). La salud mental y las enfermedades mentales. La nutrición y la actividad física como prevención. La detección temprana. La salud integral y el bienestar. La promoción de estilos de vida saludables en la adolescencia y la comunidad.',
 2, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',3,
 'La salud pública y la salud comunitaria',
 'La salud pública y el sistema de salud. La epidemiología: el estudio de las enfermedades en la población. Los determinantes sociales de la salud. La promoción de la salud y la prevención. El saneamiento básico, el agua segura y la salud ambiental. La medicina tradicional y los saberes de los pueblos. La salud comunitaria y la participación. El acceso a la salud como derecho. La salud pública en Bolivia y los desafíos sanitarios.',
 4, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',3,
 'La geografía económica de Bolivia',
 'Las actividades económicas de Bolivia: la agropecuaria, la minería, los hidrocarburos, la industria, el comercio y los servicios. Los recursos productivos y su distribución por regiones. Los polos de desarrollo y las desigualdades regionales. La economía plural y la producción comunitaria. La infraestructura y las vías de comunicación. El comercio interno y externo. La relación entre la geografía, la economía y el desarrollo regional y nacional.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las defensas del cuerpo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='El sistema inmunológico y las enfermedades infecciosas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre la experiencia de las pandemias y por qué las vacunas nos protegen. Los estudiantes comparten cómo el cuerpo combate una infección. Recuperan los microorganismos de 2° y descubren el sistema inmunológico, las defensas del cuerpo y la importancia de las vacunas, en el contexto de epidemias y pandemias. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el sistema INMUNOLÓGICO y las DEFENSAS (barreras, inmunidad INNATA y ADQUIRIDA), los AGENTES PATÓGENOS y las enfermedades infecciosas, los mecanismos de TRANSMISIÓN, la RESPUESTA INMUNE y la MEMORIA inmunológica, las VACUNAS y la inmunización, los ANTIBIÓTICOS y la RESISTENCIA antimicrobiana, las EPIDEMIAS y PANDEMIAS y la prevención en la comunidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de la respuesta inmune y de cómo actúa una vacuna, e investigan una enfermedad infecciosa relevante (su agente, transmisión, prevención, vacuna). Elaboran una campaña de prevención y de promoción de la vacunación para la comunidad, basada en evidencia, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema inmunológico? ¿Cómo lo aprendí? ¿Cómo defiende el cuerpo de las infecciones? ¿Por qué son importantes las vacunas? ¿Por qué no debo abusar de los antibióticos? Valoramos la inmunización y la prevención como pilares de la salud individual y colectiva basados en la ciencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la inmunización y la prevención basadas en la ciencia como pilares de la salud individual y colectiva.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el sistema inmunológico, la respuesta inmune, las vacunas, los antibióticos y la prevención de enfermedades infecciosas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa la respuesta inmune, investiga una enfermedad infecciosa y elabora una campaña de prevención y vacunación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las defensas del cuerpo',
    'Estudio del sistema inmunológico y las enfermedades infecciosas con una campaña de prevención y promoción de la vacunación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Vivir sano: enfermedades y estilos de vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='Las enfermedades y los estilos de vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre enfermedades cada vez más comunes (diabetes, hipertensión, obesidad) y su relación con cómo vivimos. Los estudiantes reflexionan sobre sus propios hábitos. Recuperan la salud integral de 2°-3° y profundizan en las enfermedades no transmisibles y su prevención mediante estilos de vida saludables. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las ENFERMEDADES NO TRANSMISIBLES (cardiovasculares, DIABETES, cáncer, respiratorias crónicas) y su relación con los ESTILOS DE VIDA, los FACTORES DE RIESGO (sedentarismo, mala alimentación, tabaco, alcohol, estrés), la SALUD MENTAL, la NUTRICIÓN y la actividad física como prevención, la DETECCIÓN TEMPRANA y la promoción de estilos de vida saludables en la adolescencia y la comunidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes evalúan sus propios hábitos de vida (alimentación, actividad física, descanso, estrés) con una rúbrica y elaboran un plan personal de estilo de vida saludable. En grupos, diseñan una campaña de promoción de la salud y prevención de enfermedades no transmisibles para la escuela y la comunidad, que ejecutan o presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las enfermedades y los estilos de vida? ¿Cómo lo aprendí? ¿Por qué muchas enfermedades dependen de cómo vivimos? ¿Qué hábitos voy a cambiar? ¿Cómo promuevo la salud en mi entorno? Valoramos los estilos de vida saludables y la prevención como decisiones que cuidan la vida propia y de la comunidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume estilos de vida saludables y la prevención como decisiones que cuidan la vida propia y de la comunidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las enfermedades no transmisibles, sus factores de riesgo y la prevención mediante estilos de vida saludables.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Evalúa sus hábitos, elabora un plan de vida saludable y diseña una campaña de promoción de la salud para la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Vivir sano: enfermedades y estilos de vida',
    'Estudio de las enfermedades no transmisibles y la prevención con un plan de vida saludable y una campaña de promoción de la salud.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La salud de todos: salud pública"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='La salud pública y la salud comunitaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Conversamos sobre cómo la salud no depende solo de cada persona: el agua segura, los centros de salud, el saneamiento, la pobreza. Los estudiantes reconocen que la salud es también colectiva. Recuperan la salud comunitaria y la medicina tradicional ya vistas y profundizan en la salud pública y la epidemiología. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la SALUD PÚBLICA y el sistema de salud, la EPIDEMIOLOGÍA (el estudio de las enfermedades en la población), los DETERMINANTES SOCIALES de la salud, la PROMOCIÓN de la salud y la prevención, el SANEAMIENTO básico, el agua segura y la SALUD AMBIENTAL, la MEDICINA TRADICIONAL y los saberes de los pueblos, la salud COMUNITARIA y la participación, y el acceso a la salud como DERECHO en Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes realizan un diagnóstico de salud de su comunidad (problemas, determinantes sociales, acceso a servicios, saneamiento) y proponen acciones de salud comunitaria. Valoran la articulación entre la medicina tradicional y la moderna y presentan su propuesta de mejora de la salud colectiva. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la salud pública? ¿Cómo lo aprendí? ¿Por qué la salud es también un asunto colectivo y social? ¿Cómo influyen el agua y el saneamiento en la salud? ¿Cómo se complementan la medicina tradicional y la moderna? Valoramos la salud como un derecho y un bien colectivo y la participación comunitaria en su cuidado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la salud como derecho y bien colectivo y la participación comunitaria, y respeta la medicina tradicional de los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la salud pública, la epidemiología, los determinantes sociales de la salud y el saneamiento y la salud comunitaria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Realiza un diagnóstico de salud de su comunidad y propone acciones de salud comunitaria articulando saberes.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La salud de todos: salud pública',
    'Estudio de la salud pública y la epidemiología con un diagnóstico de salud comunitaria y propuestas de mejora.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La economía del territorio boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=3 AND titulo='La geografía económica de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Identificamos qué produce y de qué vive cada región de Bolivia: la agricultura de los valles, la minería del occidente, el gas y la soya del oriente. Los estudiantes relacionan el territorio con la economía. Recuperan los recursos y las regiones de Bolivia de 3°-4° y profundizan en la geografía económica y el desarrollo regional. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las ACTIVIDADES ECONÓMICAS de Bolivia (AGROPECUARIA, MINERÍA, HIDROCARBUROS, industria, comercio, servicios), los RECURSOS productivos y su distribución por regiones, los POLOS de desarrollo y las DESIGUALDADES regionales, la ECONOMÍA PLURAL y la producción comunitaria, la INFRAESTRUCTURA y las vías de comunicación, el COMERCIO interno y externo y la relación entre geografía, economía y desarrollo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa económico de Bolivia (actividades y recursos por región) y analizan las desigualdades regionales y los polos de desarrollo. Investigan la economía de su región y proponen ideas de desarrollo productivo sostenible con identidad y valor agregado, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía económica de Bolivia? ¿Cómo lo aprendí? ¿Por qué hay desigualdades entre las regiones? ¿Cómo aporta mi región a la economía nacional? ¿Qué desarrollo necesitamos? Valoramos los recursos y el trabajo de las regiones de Bolivia y el compromiso con un desarrollo equilibrado, sostenible y soberano. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora los recursos y el trabajo de las regiones de Bolivia y se compromete con un desarrollo equilibrado y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las actividades económicas de Bolivia, su distribución regional, las desigualdades y la economía plural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa económico de Bolivia, analiza las desigualdades regionales y propone ideas de desarrollo sostenible.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía del territorio boliviano',
    'Estudio de la geografía económica de Bolivia con un mapa económico regional y propuestas de desarrollo sostenible.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '5°' AND c.trimestre = 3;
