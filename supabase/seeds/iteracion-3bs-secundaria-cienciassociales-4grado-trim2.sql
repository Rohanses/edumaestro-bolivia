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
