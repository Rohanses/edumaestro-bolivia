-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dd — Secundaria · Ciencias Sociales · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- CIERRE DEL CATÁLOGO SEP: la ética y los valores sociocomunitarios, los
--   derechos humanos y la cultura de paz, la ciudadanía activa y el proyecto
--   de vida y de sociedad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',3,1,
 'Desarrollamos la conciencia ética y ciudadana mediante el estudio de los valores sociocomunitarios, los derechos humanos y la cultura de paz, la ciudadanía activa y el proyecto de vida y de sociedad, a través de la reflexión y la acción, para asumir un compromiso transformador con la comunidad y la patria al culminar la secundaria.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante A: énfasis en ética, ciudadanía y proyecto de vida-sociedad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','6°',3,1,
 'Asumimos los valores sociocomunitarios, los derechos humanos y la cultura de paz y la ciudadanía activa, y elaboramos nuestro proyecto de vida y de sociedad, valorando el bien común, para egresar como ciudadanos comprometidos con la transformación de Bolivia.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación productiva territorial'],
 'Variante B: énfasis en el egreso como ciudadano comprometido. Verbo: Asumimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',3,
 'La ética y los valores sociocomunitarios',
 'La ética y la moral. La reflexión ética y los dilemas morales. Los valores sociocomunitarios (reciprocidad, complementariedad, solidaridad, respeto, responsabilidad). Los valores del Vivir Bien y de los pueblos. La ética en la vida pública y la lucha contra la corrupción. La ética del cuidado de la Madre Tierra. La toma de decisiones éticas. La construcción de un proyecto de vida ético y comprometido con el bien común y la comunidad.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',3,
 'Los derechos humanos y la cultura de paz',
 'Los derechos humanos: concepto, historia y generaciones. La Declaración Universal de los Derechos Humanos y el sistema internacional. Los derechos humanos en Bolivia. La dignidad humana como fundamento. La igualdad, la no discriminación y la equidad de género. La violencia y la cultura de paz. La resolución pacífica de conflictos. La defensa de los derechos humanos. El compromiso con una cultura de paz, de respeto y de no violencia en la convivencia.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',3,
 'La ciudadanía activa y la transformación social',
 'La ciudadanía y sus dimensiones (civil, política, social, cultural, ambiental). La ciudadanía activa y participativa. El compromiso social y la responsabilidad ciudadana. La participación en la comunidad y las organizaciones sociales. La incidencia en lo público y la transformación social. El liderazgo y el trabajo comunitario. La ciudadanía y los desafíos de Bolivia. El rol de la juventud en la construcción de una sociedad más justa, democrática e intercultural.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',3,
 'El proyecto de vida y de sociedad',
 'El proyecto de vida personal: el autoconocimiento, las metas y los valores. La vocación, la continuidad de estudios y el mundo del trabajo. El proyecto de vida en relación con la comunidad y el país. El proyecto de sociedad: la visión de la Bolivia y el mundo que queremos construir. La articulación entre el proyecto personal y el proyecto colectivo. El compromiso transformador. La síntesis de la formación: egresar como ciudadano y ciudadana con un proyecto de vida ético y comprometido con la sociedad.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Vivir con valores: la ética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='La ética y los valores sociocomunitarios';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Discutimos dilemas morales reales (la corrupción, la honestidad, el cuidado del otro y de la Madre Tierra) y nos preguntamos cómo decidir lo correcto. Los estudiantes reflexionan sobre sus valores. Recuperan los valores sociocomunitarios y el Vivir Bien de años previos y los profundizan como ética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ÉTICA y la MORAL, la reflexión ética y los DILEMAS morales, los VALORES SOCIOCOMUNITARIOS (RECIPROCIDAD, COMPLEMENTARIEDAD, SOLIDARIDAD, RESPETO, RESPONSABILIDAD), los valores del VIVIR BIEN, la ÉTICA en la vida pública y la lucha contra la CORRUPCIÓN, la ética del CUIDADO de la Madre Tierra y la TOMA DE DECISIONES éticas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un dilema ético real (la corrupción, una injusticia, un daño ambiental) aplicando los valores sociocomunitarios y argumentan una decisión ética. Elaboran un decálogo de valores para la convivencia y un compromiso ético personal, que comparten y asumen ante el curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ética y los valores? ¿Cómo lo aprendí? ¿Cómo decido lo correcto ante un dilema? ¿Qué valores sociocomunitarios guían mi vida? ¿Cómo combato la corrupción desde mis actos? Valoramos la ética y los valores sociocomunitarios como guía para una vida digna, honesta y comprometida con el bien común. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume la ética y los valores sociocomunitarios como guía para una vida digna, honesta y comprometida con el bien común.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ética, los dilemas morales, los valores sociocomunitarios y del Vivir Bien y la toma de decisiones éticas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un dilema ético aplicando los valores sociocomunitarios y elabora un compromiso ético personal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Vivir con valores: la ética',
    'Estudio de la ética y los valores sociocomunitarios con el análisis de un dilema ético y un compromiso ético personal.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Derechos humanos y cultura de paz"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='Los derechos humanos y la cultura de paz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos casos de respeto y de vulneración de derechos humanos y de violencia en nuestra sociedad. Los estudiantes reconocen la dignidad humana como fundamento. Recuperan los derechos y la equidad de 5° y T1, y los profundizan con los derechos humanos y la cultura de paz. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los DERECHOS HUMANOS (concepto, HISTORIA, GENERACIONES), la DECLARACIÓN UNIVERSAL y el sistema INTERNACIONAL, los derechos humanos en BOLIVIA, la DIGNIDAD HUMANA como fundamento, la IGUALDAD, la NO DISCRIMINACIÓN y la EQUIDAD DE GÉNERO, la VIOLENCIA y la CULTURA DE PAZ, la RESOLUCIÓN PACÍFICA de conflictos y la DEFENSA de los derechos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un derecho humano y un caso de su vigencia o vulneración en Bolivia, y aprenden técnicas de resolución pacífica de conflictos. Diseñan y ejecutan una campaña o acción de promoción de los derechos humanos, la equidad de género y la cultura de paz en su comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los derechos humanos y la cultura de paz? ¿Cómo lo aprendí? ¿Por qué la dignidad humana es el fundamento de los derechos? ¿Cómo resuelvo conflictos sin violencia? ¿Cómo defiendo los derechos? Valoramos los derechos humanos y la cultura de paz como base de una convivencia justa y nos comprometemos a defenderlos y promoverlos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora los derechos humanos y la cultura de paz como base de la convivencia justa y se compromete a defenderlos y promoverlos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los derechos humanos, la dignidad humana, la equidad de género, la cultura de paz y la resolución de conflictos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un derecho humano y un caso en Bolivia y ejecuta una campaña de promoción de los derechos y la cultura de paz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Derechos humanos y cultura de paz',
    'Estudio de los derechos humanos y la cultura de paz con una campaña de promoción de los derechos y la resolución pacífica de conflictos.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Ciudadanía activa y transformación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='La ciudadanía activa y la transformación social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Nos preguntamos qué significa ser ciudadanos más allá de tener derechos: participar, comprometernos, transformar. Los estudiantes se reconocen como agentes de cambio. Recuperan la participación democrática de T1 y los movimientos sociales de 5°, y los proyectan en una ciudadanía activa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIUDADANÍA y sus DIMENSIONES (CIVIL, POLÍTICA, SOCIAL, CULTURAL, AMBIENTAL), la CIUDADANÍA ACTIVA y PARTICIPATIVA, el COMPROMISO SOCIAL y la RESPONSABILIDAD ciudadana, la PARTICIPACIÓN en la comunidad y las ORGANIZACIONES, la INCIDENCIA en lo público y la TRANSFORMACIÓN SOCIAL, el LIDERAZGO y el TRABAJO COMUNITARIO y el rol de la JUVENTUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En equipos, los estudiantes identifican un problema de su comunidad y diseñan y ejecutan una acción de ciudadanía activa para abordarlo (un proyecto comunitario, una incidencia, una campaña). Documentan la experiencia, evalúan su impacto y reflexionan sobre su rol como jóvenes transformadores, presentándola. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ciudadanía activa? ¿Cómo lo aprendí? ¿Qué dimensiones tiene la ciudadanía? ¿Cómo incido en lo público? ¿Qué puedo transformar como joven? Valoramos la ciudadanía activa y el compromiso social como vías para transformar la realidad y construir una sociedad más justa, democrática e intercultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume la ciudadanía activa y el compromiso social como vías para transformar la realidad y construir una sociedad más justa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las dimensiones de la ciudadanía, la ciudadanía activa, la incidencia pública y la transformación social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Diseña y ejecuta una acción de ciudadanía activa para abordar un problema de su comunidad y evalúa su impacto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudadanía activa y transformación',
    'Estudio de la ciudadanía activa con el diseño y la ejecución de una acción comunitaria de transformación social.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mi proyecto de vida y de sociedad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=3 AND titulo='El proyecto de vida y de sociedad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Al cerrar la secundaria, nos preguntamos: ¿quién quiero ser?, ¿qué quiero estudiar o hacer?, ¿qué Bolivia y qué mundo quiero ayudar a construir? Los estudiantes proyectan su futuro. Integran toda su formación en un proyecto de vida articulado con un proyecto de sociedad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el PROYECTO DE VIDA personal (AUTOCONOCIMIENTO, METAS, VALORES), la VOCACIÓN, la continuidad de ESTUDIOS y el mundo del TRABAJO, el proyecto de vida en relación con la COMUNIDAD y el PAÍS, el PROYECTO DE SOCIEDAD (la Bolivia y el mundo que queremos), la ARTICULACIÓN entre lo PERSONAL y lo COLECTIVO y el COMPROMISO TRANSFORMADOR. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Como producción final de su formación, los estudiantes elaboran su proyecto de vida (autoconocimiento, vocación, metas de estudio y trabajo, valores) articulado con un proyecto de sociedad (su visión de la Bolivia que quieren construir y su aporte a ella). Lo presentan y comparten como cierre de la educación secundaria. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí al construir mi proyecto de vida y de sociedad? ¿Cómo lo aprendí? ¿Quién quiero ser y qué quiero aportar? ¿Cómo articulo mis metas con el bien común? ¿Qué Bolivia quiero construir? Valoramos egresar de la secundaria como ciudadanos y ciudadanas con un proyecto de vida ético, con identidad y comprometido con la transformación de la sociedad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Egresa con un proyecto de vida ético, con identidad y comprometido con la transformación de la sociedad y el bien común.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el proyecto de vida personal, su articulación con el proyecto de sociedad y el compromiso transformador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora su proyecto de vida articulado con un proyecto de sociedad y lo presenta como cierre de la formación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi proyecto de vida y de sociedad',
    'Elaboración del proyecto de vida personal articulado con un proyecto de sociedad como cierre de la educación secundaria.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '6°' AND c.trimestre = 3;
