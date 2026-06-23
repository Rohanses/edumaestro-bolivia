-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aj — Secundaria · Ciencias Sociales · 2° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 2° Sec: la historia republicana de Bolivia (s. XIX y s. XX,
--   vacío que 1° no cubrió), la economía y la geografía de Bolivia, y la
--   ciudadanía y la democracia. ¡Con esto 2° core queda COMPLETO (6/6)!
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',3,1,
 'Desarrollamos la conciencia histórica y ciudadana mediante el estudio de la historia republicana de Bolivia en los siglos XIX y XX, la economía y la geografía del país y la ciudadanía democrática, para fortalecer la identidad, la memoria y el compromiso con la comunidad.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante A: énfasis en Bolivia republicana, economía-geografía y ciudadanía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','2°',3,1,
 'Analizamos los procesos de la Bolivia republicana, la Guerra del Pacífico y del Chaco, la Revolución de 1952 y la democracia, y ejercemos la ciudadanía valorando la geografía y la economía del país, para asumir un compromiso democrático, soberano y descolonizador.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en memoria histórica y ciudadanía soberana. Verbo: Analizamos y ejercemos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',3,
 'La Bolivia del siglo XIX',
 'La Bolivia republicana tras 1825: los caudillos y la inestabilidad política. La economía de la plata y el auge del estaño. La situación de los pueblos indígenas y el despojo de tierras comunales. La Guerra del Pacífico (1879) y la pérdida del litoral y el mar; sus causas y consecuencias hasta hoy. La construcción del Estado liberal y la modernización a fines de siglo. La demanda marítima boliviana.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','2°',3,
 'La Bolivia del siglo XX',
 'La Guerra del Chaco (1932-1935) y sus consecuencias en la conciencia nacional. La Revolución Nacional de 1952: el voto universal, la reforma agraria, la nacionalización de las minas y la educación. Los gobiernos posteriores y las dictaduras militares. La recuperación de la democracia en 1982. Las luchas sociales recientes (Guerra del Agua, Guerra del Gas) y el camino al Estado Plurinacional (2009).',
 2, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','2°',3,
 'La economía y la geografía de Bolivia',
 'La geografía económica de Bolivia: las regiones productivas y sus actividades. Los recursos naturales y su aprovechamiento (minería, hidrocarburos, litio, agropecuaria, forestal). La economía plural (CPE): comunitaria, estatal, privada y social cooperativa. La industrialización y la soberanía económica. El comercio y la integración. La relación entre la geografía, la economía y el desarrollo de las regiones de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','2°',3,
 'Ciudadanía, democracia y derechos',
 'La ciudadanía: derechos y deberes en el Estado Plurinacional. La democracia intercultural (representativa, directa y comunitaria) y la participación. Los valores sociocomunitarios y la cultura de paz. La equidad de género y la lucha contra la violencia y la discriminación. La prevención de la corrupción y la transparencia. El compromiso juvenil con la comunidad y el Vivir Bien. La construcción de una ciudadanía activa y crítica.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Bolivia en el siglo XIX y el mar perdido"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='La Bolivia del siglo XIX';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de Bolivia con su antiguo litoral en el Pacífico y conversamos sobre el "Día del Mar". Los estudiantes comparten lo que saben sobre la pérdida del mar y se preguntan qué pasó en los primeros años de la república. Recuperan la fundación de Bolivia (1825) vista en 1° y descubren la convulsa Bolivia del siglo XIX. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BOLIVIA republicana tras 1825: los CAUDILLOS y la inestabilidad, la economía de la PLATA y el auge del ESTAÑO, y el despojo de las tierras comunales indígenas. Estudiamos la GUERRA DEL PACÍFICO (1879) y la PÉRDIDA DEL LITORAL: sus causas y consecuencias hasta hoy, y la DEMANDA MARÍTIMA boliviana, junto con la construcción del Estado liberal a fines de siglo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo de la Bolivia del siglo XIX con sus hitos y analizan, con un mapa, el territorio antes y después de la Guerra del Pacífico. Investigan las causas y consecuencias de la pérdida del mar y elaboran un texto o afiche sobre la demanda marítima y su importancia para Bolivia, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Bolivia del siglo XIX y la pérdida del mar? ¿Cómo lo aprendí? ¿Por qué la salida al mar sigue siendo importante para Bolivia? ¿Cómo influyó la inestabilidad y la economía minera en el país? ¿Qué aprendo de esa historia? Valoramos la memoria histórica y la identidad nacional, y el reclamo justo y pacífico de la causa marítima. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica y la identidad nacional y asume el reclamo justo y pacífico de la causa marítima boliviana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Bolivia republicana del siglo XIX, la economía minera y la Guerra del Pacífico y la pérdida del litoral.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo del siglo XIX, analiza mapas territoriales e investiga las consecuencias de la pérdida del mar.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el siglo XIX y el mar perdido',
    'Estudio de la Bolivia republicana del siglo XIX y la Guerra del Pacífico con el análisis de la pérdida del litoral y la demanda marítima.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La Bolivia del siglo XX y la democracia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='La Bolivia del siglo XX';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos con la memoria de la comunidad: ¿qué recuerdan los abuelos sobre la Guerra del Chaco, la reforma agraria o el regreso de la democracia? Los estudiantes recogen testimonios o anécdotas familiares. Recuperan el Estado Plurinacional de 1° y descubren el largo y difícil camino del siglo XX que condujo hasta la Bolivia de hoy. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BOLIVIA del siglo XX: la GUERRA DEL CHACO (1932-1935) y su impacto en la conciencia nacional; la REVOLUCIÓN NACIONAL DE 1952 (voto universal, REFORMA AGRARIA, nacionalización de las minas, educación); las DICTADURAS militares y la RECUPERACIÓN DE LA DEMOCRACIA en 1982. Estudiamos las luchas sociales recientes (Guerra del Agua, Guerra del Gas) y el camino al ESTADO PLURINACIONAL (2009). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo del siglo XX boliviano con sus hitos y analizan los logros de la Revolución de 1952 (voto universal, reforma agraria) y su impacto en la vida de la gente. Sistematizan los testimonios recogidos en una breve historia oral de la comunidad y la presentan, valorando la democracia y los derechos conquistados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Bolivia del siglo XX? ¿Cómo lo aprendí? ¿Por qué fueron importantes el voto universal y la reforma agraria? ¿Por qué debemos cuidar la democracia que costó tanto recuperar? ¿Qué aprendo de las luchas sociales? Valoramos la democracia, los derechos conquistados y la memoria de las luchas del pueblo boliviano. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la democracia y los derechos conquistados y honra la memoria de las luchas del pueblo boliviano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Guerra del Chaco, la Revolución de 1952, las dictaduras y la recuperación de la democracia hasta el Estado Plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo del siglo XX y elabora una historia oral de la comunidad a partir de testimonios.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La Bolivia del siglo XX y la democracia',
    'Estudio de la Bolivia del siglo XX (Chaco, Revolución de 1952, democracia) con una historia oral de la comunidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La economía y el territorio de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='La economía y la geografía de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos qué se produce en cada región de Bolivia: la quinua y la papa del altiplano, las frutas de los valles, la soya y la ganadería del oriente, el gas y los minerales. Los estudiantes relacionan lo que comen y usan con su origen regional. Recuperan las regiones geográficas de Bolivia de 1° y avanzan a comprender su economía. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOGRAFÍA ECONÓMICA de Bolivia: las REGIONES PRODUCTIVAS y sus actividades, y los RECURSOS NATURALES y su aprovechamiento (minería, hidrocarburos, LITIO, agropecuaria, forestal). Estudiamos la ECONOMÍA PLURAL de la CPE (comunitaria, estatal, privada y social cooperativa), la INDUSTRIALIZACIÓN y la soberanía económica, y la relación entre la geografía, la economía y el desarrollo de las regiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un mapa económico de Bolivia con las actividades y recursos de cada región, y analizan un recurso estratégico (el litio, el gas) discutiendo la importancia de industrializarlo en vez de solo exportarlo crudo. Proponen ideas para el desarrollo productivo de su región con identidad y sostenibilidad, y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía y la geografía de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviene industrializar nuestros recursos y no solo exportarlos crudos? ¿Cómo aporta mi región a la economía del país? ¿Qué desarrollo queremos? Valoramos los recursos y el trabajo de las regiones de Bolivia y el compromiso con un desarrollo soberano, productivo y sostenible. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora los recursos y el trabajo de las regiones de Bolivia y se compromete con un desarrollo soberano, productivo y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la geografía económica de Bolivia, sus recursos, la economía plural y la importancia de la industrialización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un mapa económico de Bolivia, analiza un recurso estratégico y propone ideas de desarrollo productivo para su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía y el territorio de Bolivia',
    'Estudio de la geografía económica de Bolivia con un mapa económico regional y el análisis de la industrialización de los recursos.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ser ciudadanos: democracia y derechos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=3 AND titulo='Ciudadanía, democracia y derechos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de problemas reales del curso o la comunidad (la basura, el respeto, la violencia, la discriminación) y conversamos sobre cómo se toman las decisiones que nos afectan. Los estudiantes reconocen sus derechos y deberes y proponen formas de participar. Recuperan los DDHH y el Estado Plurinacional de 1° y los llevan a la práctica como ciudadanía activa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIUDADANÍA (derechos y deberes en el Estado Plurinacional), la DEMOCRACIA INTERCULTURAL (representativa, directa y comunitaria) y la PARTICIPACIÓN. Estudiamos los VALORES SOCIOCOMUNITARIOS y la cultura de paz, la EQUIDAD DE GÉNERO y la lucha contra la violencia y la discriminación, la prevención de la CORRUPCIÓN y la transparencia, y el compromiso juvenil con la comunidad y el VIVIR BIEN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes eligen un problema de su comunidad educativa y diseñan un proyecto de participación ciudadana (una campaña contra la discriminación, por la equidad de género, por el cuidado del entorno o la transparencia). Organizan una asamblea o debate democrático para acordarlo y lo ejecutan o lo presentan como propuesta, ejerciendo la ciudadanía activa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ciudadanía y la democracia? ¿Cómo lo aprendí? ¿Cómo puedo participar y aportar a mi comunidad desde ahora? ¿Por qué la democracia necesita ciudadanos activos, críticos y honestos? ¿Qué compromiso asumo? Valoramos la ciudadanía activa, los valores sociocomunitarios y el compromiso con el Vivir Bien y la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una ciudadanía activa, crítica y honesta con valores sociocomunitarios y compromiso con el Vivir Bien y la convivencia democrática.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ciudadanía, la democracia intercultural, los valores sociocomunitarios y la lucha contra la violencia y la corrupción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Diseña y ejecuta un proyecto de participación ciudadana sobre un problema de su comunidad mediante acuerdos democráticos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ser ciudadanos: democracia y derechos',
    'Estudio de la ciudadanía y la democracia intercultural con un proyecto de participación ciudadana sobre un problema de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 2° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '2°' AND c.trimestre = 3;
