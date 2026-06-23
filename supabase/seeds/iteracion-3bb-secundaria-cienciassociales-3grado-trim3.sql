-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bb — Secundaria · Ciencias Sociales · 3° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 3° Sec: la Bolivia contemporánea (1982–presente), el mundo
--   contemporáneo y la globalización, los problemas sociales globales y los
--   desafíos del futuro y el proyecto de vida ciudadano.
-- ¡Con esto 3° CORE queda COMPLETO (6/6) y 1°-2°-3° de Secundaria cerrados!
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',3,1,
 'Desarrollamos la conciencia histórica y ciudadana mediante el estudio de la Bolivia contemporánea, el mundo actual y la globalización, los problemas sociales globales y los desafíos del futuro, para fortalecer el pensamiento crítico, la identidad y el compromiso con la transformación de la realidad.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en Bolivia y el mundo contemporáneo y los desafíos. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','3°',3,1,
 'Analizamos la Bolivia contemporánea y el mundo globalizado, los problemas sociales globales y los desafíos del futuro, asumiendo un proyecto de vida y un compromiso ciudadano crítico, intercultural y solidario al concluir el tercer grado de secundaria.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en compromiso ciudadano y proyecto de vida. Verbo: Analizamos y asumimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','3°',3,
 'La Bolivia contemporánea (1982 al presente)',
 'La recuperación de la democracia (1982) y la etapa neoliberal. Las luchas sociales de inicios del siglo XXI (Guerra del Agua 2000, Guerra del Gas 2003). La Asamblea Constituyente y la nueva CPE (2009): el Estado Plurinacional. El proceso de cambio y sus transformaciones (nacionalización, derechos, inclusión). Los logros, las tensiones y los desafíos actuales de Bolivia. La interpretación crítica del presente.',
 1, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','3°',3,
 'El mundo contemporáneo y la globalización',
 'El mundo después de la Guerra Fría. La globalización: económica, tecnológica y cultural; sus oportunidades y riesgos. La sociedad de la información y las nuevas tecnologías. Los bloques y organismos internacionales (ONU, y la integración latinoamericana). Los conflictos y las migraciones del mundo actual. La interdependencia global. El lugar de América Latina y Bolivia en el mundo contemporáneo.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',3,
 'Los problemas sociales globales',
 'Los grandes problemas del mundo actual: la pobreza y la desigualdad, el hambre y el acceso al agua. Las migraciones forzadas y los refugiados. La violencia, los conflictos y el terrorismo (nociones). La desigualdad de género y las violencias. La crisis ambiental y climática como problema social. La trata de personas y los derechos vulnerados. La búsqueda de soluciones globales y la solidaridad internacional.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','3°',3,
 'Los desafíos del futuro y el proyecto de vida ciudadano',
 'Los desafíos del siglo XXI: la tecnología y la sociedad, la inteligencia artificial y el trabajo del futuro (nociones), la sostenibilidad y el cuidado del planeta. La ciudadanía global y digital responsable. El proyecto de vida personal con sentido social. El compromiso con la comunidad, la patria y la humanidad. Los valores sociocomunitarios y el Vivir Bien. El rol transformador de la juventud.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Bolivia contemporánea: democracia y cambio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='La Bolivia contemporánea (1982 al presente)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos con la memoria viva: ¿qué recuerdan nuestras familias de la Guerra del Agua, la Guerra del Gas o la nueva Constitución de 2009? Los estudiantes recogen testimonios y noticias recientes. Recuperan la Bolivia del siglo XX de 2° y la enlazan con la Bolivia contemporánea que ellos mismos están viviendo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BOLIVIA CONTEMPORÁNEA: la recuperación de la DEMOCRACIA (1982) y la etapa NEOLIBERAL, las luchas sociales del siglo XXI (GUERRA DEL AGUA 2000, GUERRA DEL GAS 2003), la ASAMBLEA CONSTITUYENTE y la CPE de 2009 (el Estado Plurinacional) y el PROCESO DE CAMBIO y sus transformaciones. Analizamos críticamente los logros, las tensiones y los desafíos actuales del país. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo de la Bolivia contemporánea (1982 al presente) con sus hitos, y sistematizan los testimonios recogidos en una historia oral del proceso reciente. Analizan un logro y un desafío actual del país con sentido crítico y equilibrado, y presentan sus conclusiones valorando la memoria reciente. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Bolivia contemporánea? ¿Cómo lo aprendí? ¿Por qué es importante conocer la historia reciente que estoy viviendo? ¿Qué logros y desafíos tiene hoy Bolivia? ¿Cómo me ayuda a comprender mi presente? Valoramos la democracia, la memoria reciente y el compromiso con el futuro de Bolivia con pensamiento crítico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia y la memoria reciente de Bolivia y asume un compromiso crítico y constructivo con el futuro del país.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Bolivia contemporánea: la democracia, las luchas sociales del siglo XXI, la CPE de 2009 y el proceso de cambio.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo de la Bolivia contemporánea y analiza críticamente un logro y un desafío actual del país.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia contemporánea: democracia y cambio',
    'Estudio de la Bolivia contemporánea (1982–presente) con una línea de tiempo y una historia oral del proceso reciente.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El mundo globalizado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='El mundo contemporáneo y la globalización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Revisamos cuánto del mundo está en nuestras manos: un celular con piezas de muchos países, música y modas globales, noticias de todo el planeta al instante. Los estudiantes reconocen la globalización en su vida. Recuperan el imperialismo y las guerras mundiales de 2° y descubren el mundo contemporáneo tras la Guerra Fría y la globalización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el mundo después de la GUERRA FRÍA y la GLOBALIZACIÓN (económica, tecnológica y cultural), sus OPORTUNIDADES y RIESGOS, y la SOCIEDAD DE LA INFORMACIÓN y las nuevas tecnologías. Estudiamos los BLOQUES y ORGANISMOS internacionales (ONU, integración latinoamericana), los CONFLICTOS y las MIGRACIONES actuales, la INTERDEPENDENCIA global y el lugar de América Latina y Bolivia en el mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un fenómeno de la globalización (un producto global, una red social, un organismo internacional) identificando sus oportunidades y riesgos para países como Bolivia. Elaboran un mapa o esquema de la interdependencia global y debaten cómo aprovechar la globalización sin perder la identidad, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el mundo globalizado? ¿Cómo lo aprendí? ¿Qué oportunidades y riesgos trae la globalización? ¿Cómo me conecta con el mundo y cómo cuido mi identidad? ¿Qué papel juega Bolivia? Valoramos una mirada crítica y abierta al mundo, que aprovecha lo global sin renunciar a la identidad y la soberanía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una mirada crítica y abierta al mundo que aprovecha lo global sin renunciar a la identidad y la soberanía.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la globalización, la sociedad de la información, los organismos internacionales y la interdependencia global.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un fenómeno de la globalización con sus oportunidades y riesgos y representa la interdependencia global.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo globalizado',
    'Estudio del mundo contemporáneo y la globalización con el análisis de un fenómeno global y la interdependencia mundial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los grandes problemas del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='Los problemas sociales globales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Vemos imágenes y datos de problemas que afectan a la humanidad: pobreza, hambre, refugiados, violencia de género, crisis climática. Los estudiantes expresan cómo les afectan estos problemas y cuáles ven en su comunidad. Integran lo aprendido sobre sociedad, derechos y globalización para analizar los problemas sociales globales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los GRANDES PROBLEMAS del mundo actual: la POBREZA y la DESIGUALDAD, el HAMBRE y el acceso al AGUA, las MIGRACIONES forzadas y los REFUGIADOS, la VIOLENCIA y los conflictos, la desigualdad de GÉNERO y las violencias, la CRISIS AMBIENTAL y climática como problema social, y la TRATA de personas. Reflexionamos sobre la búsqueda de soluciones globales y la SOLIDARIDAD internacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un problema social global y su expresión en Bolivia o su comunidad (causas, consecuencias, datos) y lo relacionan con los Objetivos de Desarrollo Sostenible. Elaboran una propuesta de acción o una campaña de sensibilización y solidaridad sobre ese problema, que presentan a la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los problemas sociales globales? ¿Cómo lo aprendí? ¿Por qué problemas lejanos también nos afectan? ¿Qué puedo hacer yo frente a ellos? ¿Cómo se construye la solidaridad global? Valoramos la empatía, la solidaridad y el compromiso con la justicia social a escala local y global. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Demuestra empatía y solidaridad y asume un compromiso con la justicia social frente a los problemas locales y globales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los grandes problemas sociales globales (pobreza, migraciones, género, crisis ambiental) y la búsqueda de soluciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un problema social global y su expresión local y elabora una propuesta o campaña de sensibilización y solidaridad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los grandes problemas del mundo',
    'Estudio de los problemas sociales globales con la investigación de un problema y una campaña de sensibilización y solidaridad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mi proyecto de vida y el futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='3°'
      AND trimestre=3 AND titulo='Los desafíos del futuro y el proyecto de vida ciudadano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Imaginamos cómo será el mundo en 20 años: la tecnología, el trabajo, el ambiente. Los estudiantes conversan sobre sus sueños y sobre qué tipo de sociedad quieren construir. Integran todo lo aprendido en el año para pensar su lugar en el futuro y los desafíos del siglo XXI, cerrando el tercer grado con una mirada al porvenir. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los DESAFÍOS del siglo XXI: la TECNOLOGÍA y la sociedad, la INTELIGENCIA ARTIFICIAL y el TRABAJO del futuro, la SOSTENIBILIDAD y el cuidado del planeta. Estudiamos la CIUDADANÍA GLOBAL y DIGITAL responsable, el PROYECTO DE VIDA personal con sentido social, el COMPROMISO con la comunidad, la patria y la humanidad, los VALORES SOCIOCOMUNITARIOS y el Vivir Bien y el rol transformador de la JUVENTUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Cada estudiante elabora su PROYECTO DE VIDA con sentido social: sus metas personales, de estudio y de aporte a la comunidad, vinculándolas con los valores sociocomunitarios y los desafíos del futuro. En grupos, construyen una "carta al futuro" o un manifiesto juvenil con sus compromisos como ciudadanos, que comparten en un acto de cierre. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí en ciencias sociales este año y cómo me ayuda a proyectarme? ¿Cómo lo aprendí? ¿Qué tipo de ciudadano quiero ser? ¿Cómo aporto a mi comunidad y al mundo? ¿Qué compromisos asumo? Valoramos el proyecto de vida con sentido social y el compromiso ciudadano, intercultural y solidario al concluir el tercer grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume un proyecto de vida con sentido social y un compromiso ciudadano, intercultural y solidario con la comunidad y la humanidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los desafíos del siglo XXI, la ciudadanía global y digital y el sentido del proyecto de vida con compromiso social.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora su proyecto de vida con sentido social y construye un manifiesto juvenil con compromisos ciudadanos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi proyecto de vida y el futuro',
    'Estudio de los desafíos del futuro con la elaboración del proyecto de vida con sentido social y un manifiesto juvenil ciudadano.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 3° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '3°' AND c.trimestre = 3;
