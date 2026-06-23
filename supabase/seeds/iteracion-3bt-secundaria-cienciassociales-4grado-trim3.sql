-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bt — Secundaria · Ciencias Sociales · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: los sistemas económicos y los modelos de desarrollo, la
--   economía plural de Bolivia, el pensamiento social y descolonizador, y la
--   ciudadanía global, la ética y el proyecto de vida.
-- ¡Con esto 4° CORE queda COMPLETO (6/6) y 1°-4° de Secundaria cerrados!
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',3,1,
 'Desarrollamos la conciencia social, económica y ciudadana mediante el estudio de los sistemas económicos, la economía plural de Bolivia, el pensamiento social y descolonizador y la ciudadanía global, para fortalecer el pensamiento crítico, la identidad y el compromiso con un proyecto de vida y de sociedad transformador.',
 1, ARRAY['Educación productiva territorial','Educación descolonizadora'],
 'Variante A: énfasis en economía, pensamiento social y ciudadanía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','4°',3,1,
 'Analizamos los sistemas económicos y la economía plural de Bolivia, el pensamiento social y descolonizador y la ciudadanía global, y asumimos un proyecto de vida y de sociedad con valores sociocomunitarios, para construir una ciudadanía crítica, soberana y transformadora al concluir el cuarto grado.',
 2, ARRAY['Educación productiva territorial','Educación descolonizadora'],
 'Variante B: énfasis en pensamiento crítico y proyecto de sociedad. Verbo: Analizamos y asumimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',3,
 'Los sistemas económicos y los modelos de desarrollo',
 'La economía y la organización de la producción. Los grandes sistemas económicos: el capitalismo (mercado), el socialismo (planificación) y los modelos mixtos. El neoliberalismo y sus efectos. Los modelos de desarrollo en América Latina. El subdesarrollo y la dependencia. El desarrollo humano y sostenible frente al crecimiento económico. La crítica a los modelos extractivistas. El Vivir Bien como propuesta alternativa de desarrollo. El análisis crítico de los modelos económicos.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','4°',3,
 'La economía plural de Bolivia',
 'El modelo económico boliviano y la economía plural (CPE 2009): comunitaria, estatal, privada y social cooperativa. La nacionalización de los recursos estratégicos. La industrialización con valor agregado (gas, litio, alimentos). La economía comunitaria y los saberes productivos de los pueblos. La redistribución y los programas sociales. Los desafíos de la economía boliviana (diversificación, soberanía alimentaria). El emprendimiento y la producción local con identidad.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','4°',3,
 'El pensamiento social, político y descolonizador',
 'Las grandes ideas que transformaron las sociedades. El liberalismo, el socialismo y otras corrientes del pensamiento. El pensamiento social y político latinoamericano. El indianismo y el katarismo. El pensamiento descolonizador y la crítica a la colonialidad del poder y del saber. La cosmovisión de los pueblos y el Vivir Bien como pensamiento. La importancia de pensar la sociedad con ideas propias. La construcción de un pensamiento crítico, descolonizador e intercultural.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','4°',3,
 'La ciudadanía global, la ética y el proyecto de vida',
 'La ciudadanía en el siglo XXI: local, nacional y global. La ética y los valores sociocomunitarios para la convivencia. Los derechos humanos y la responsabilidad global. La participación democrática y el compromiso social y político de la juventud. La cultura de paz y la resolución de conflictos. El proyecto de vida personal con sentido social y el proyecto de sociedad y de país. El Vivir Bien como horizonte. El rol transformador de la juventud al concluir el cuarto grado.',
 6, 6, 'Educación para la convivencia con valores sociocomunitarios', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Cómo se organiza la economía: sistemas y modelos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='Los sistemas económicos y los modelos de desarrollo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre cómo se decide qué se produce y para quién: ¿lo decide el mercado, el Estado o la comunidad? Los estudiantes comparan ejemplos (una empresa privada, una empresa estatal, una cooperativa, un ayllu). Recuperan la economía de 3° y profundizan en los sistemas económicos y los modelos de desarrollo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los SISTEMAS ECONÓMICOS: el CAPITALISMO (mercado), el SOCIALISMO (planificación) y los modelos MIXTOS, el NEOLIBERALISMO y sus efectos. Estudiamos los MODELOS DE DESARROLLO en América Latina, el SUBDESARROLLO y la DEPENDENCIA, el DESARROLLO HUMANO y SOSTENIBLE frente al crecimiento, la crítica al EXTRACTIVISMO y el VIVIR BIEN como propuesta alternativa de desarrollo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo de los sistemas económicos (quién decide, ventajas, desventajas) y analizan un modelo de desarrollo concreto (el neoliberal, el extractivista, el del Vivir Bien) con sus efectos sociales y ambientales. Debaten qué modelo de desarrollo necesita Bolivia y presentan sus conclusiones con sentido crítico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los sistemas económicos y los modelos de desarrollo? ¿Cómo lo aprendí? ¿Quién debería decidir qué se produce y para quién? ¿Por qué el crecimiento no es lo mismo que el desarrollo humano? ¿Qué propone el Vivir Bien? Valoramos una economía al servicio de las personas y la naturaleza y el pensamiento crítico sobre los modelos de desarrollo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una economía al servicio de las personas y la naturaleza y demuestra pensamiento crítico sobre los modelos de desarrollo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los sistemas económicos, los modelos de desarrollo, la dependencia y el Vivir Bien como propuesta alternativa.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara los sistemas económicos y analiza críticamente un modelo de desarrollo con sus efectos sociales y ambientales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se organiza la economía: sistemas y modelos',
    'Estudio de los sistemas económicos y los modelos de desarrollo con un cuadro comparativo y el análisis crítico de un modelo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La economía plural de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='La economía plural de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos en nuestra comunidad distintas formas de economía: una empresa privada, una empresa estatal, una cooperativa minera, una organización comunitaria de productores. Los estudiantes ven que en Bolivia conviven varias economías. Recuperan la economía plural de 3° y la profundizan en el modelo económico boliviano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el MODELO ECONÓMICO boliviano y la ECONOMÍA PLURAL (CPE 2009): comunitaria, estatal, privada y social cooperativa. Estudiamos la NACIONALIZACIÓN de los recursos estratégicos, la INDUSTRIALIZACIÓN con valor agregado (gas, LITIO, alimentos), la ECONOMÍA COMUNITARIA y los saberes productivos de los pueblos, la REDISTRIBUCIÓN y los programas sociales, y los desafíos (diversificación, SOBERANÍA ALIMENTARIA) y el emprendimiento local con identidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan una experiencia de la economía plural de su región (una cooperativa, una empresa comunitaria, un emprendimiento local) e investigan su funcionamiento y su aporte. Elaboran una propuesta de emprendimiento productivo con identidad y valor agregado para su comunidad, basada en los recursos locales, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía plural de Bolivia? ¿Cómo lo aprendí? ¿Por qué conviven distintas formas de economía? ¿Por qué industrializar con valor agregado? ¿Cómo puedo aportar a la economía de mi comunidad? Valoramos la economía plural, comunitaria y productiva de Bolivia y el emprendimiento con identidad y soberanía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la economía plural, comunitaria y productiva de Bolivia y el emprendimiento con identidad, soberanía y responsabilidad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la economía plural de Bolivia, la nacionalización, la industrialización con valor agregado y la economía comunitaria.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza una experiencia de la economía plural y elabora una propuesta de emprendimiento con identidad y valor agregado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía plural de Bolivia',
    'Estudio de la economía plural de Bolivia con el análisis de una experiencia local y una propuesta de emprendimiento con identidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Pensar con ideas propias: pensamiento descolonizador"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='El pensamiento social, político y descolonizador';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Reflexionamos sobre frases que guían a las sociedades: "todos somos iguales", "la tierra es de quien la trabaja", "ama sua, ama llulla, ama qhella". Los estudiantes reconocen que las ideas mueven la historia. Recuperan la Ilustración y los movimientos sociales y descubren el pensamiento social, político y descolonizador. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos las grandes IDEAS que transformaron las sociedades: el LIBERALISMO, el SOCIALISMO y otras corrientes, y el PENSAMIENTO social y político LATINOAMERICANO. Estudiamos el INDIANISMO y el KATARISMO, el PENSAMIENTO DESCOLONIZADOR y la crítica a la COLONIALIDAD del poder y del saber, la cosmovisión de los pueblos y el VIVIR BIEN como pensamiento, y la importancia de pensar la sociedad con IDEAS PROPIAS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan una corriente de pensamiento o un pensador (latinoamericano, indianista, descolonizador) y sus ideas centrales, y elaboran una exposición o un ensayo breve. Reflexionan sobre cómo el pensamiento descolonizador ayuda a comprender y transformar la realidad de Bolivia, y comparten sus análisis valorando las ideas propias. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el pensamiento social y descolonizador? ¿Cómo lo aprendí? ¿Por qué es importante pensar la sociedad con ideas propias y no solo copiadas? ¿Qué aporta el pensamiento descolonizador? ¿Qué ideas quiero defender? Valoramos el pensamiento crítico, descolonizador e intercultural como herramienta para comprender y transformar el mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el pensamiento crítico, descolonizador e intercultural como herramienta para comprender y transformar el mundo.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las corrientes del pensamiento social y político, el indianismo, el katarismo y el pensamiento descolonizador.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una corriente de pensamiento o un pensador y reflexiona sobre el aporte del pensamiento descolonizador a Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Pensar con ideas propias: pensamiento descolonizador',
    'Estudio del pensamiento social, político y descolonizador con la investigación de una corriente o pensador y su aporte a Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Ciudadanos del mundo: ética y proyecto de vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=3 AND titulo='La ciudadanía global, la ética y el proyecto de vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre qué tipo de personas y de sociedad queremos ser: ¿qué valores nos guían?, ¿cómo aportamos a la comunidad, al país y al mundo? Los estudiantes comparten sus sueños y preocupaciones. Integran todo lo aprendido en el año para pensar su ciudadanía y su proyecto de vida, cerrando el cuarto grado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CIUDADANÍA del siglo XXI (local, nacional y GLOBAL), la ÉTICA y los VALORES SOCIOCOMUNITARIOS, los DERECHOS HUMANOS y la responsabilidad global, la PARTICIPACIÓN democrática y el compromiso social y político de la juventud, la CULTURA DE PAZ y la resolución de conflictos, el PROYECTO DE VIDA con sentido social y el proyecto de SOCIEDAD y de país, con el VIVIR BIEN como horizonte y el rol transformador de la juventud. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Cada estudiante elabora su PROYECTO DE VIDA con sentido social, vinculando sus metas personales con el aporte a su comunidad y al país, los valores sociocomunitarios y los desafíos del mundo actual. En grupos, construyen una propuesta de "país que soñamos" o un manifiesto de ciudadanía global, que comparten en un acto de cierre del cuarto grado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí en ciencias sociales este año y cómo me ayuda a proyectarme? ¿Cómo lo aprendí? ¿Qué tipo de ciudadano del mundo quiero ser? ¿Cómo aporto a mi comunidad, mi país y la humanidad? ¿Qué compromisos asumo? Valoramos el proyecto de vida con sentido social y la ciudadanía global, ética y transformadora al concluir el cuarto grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume un proyecto de vida con sentido social y una ciudadanía global, ética y transformadora con valores sociocomunitarios.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ciudadanía global, la ética y los valores sociocomunitarios y el sentido del proyecto de vida y de sociedad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora su proyecto de vida con sentido social y construye una propuesta de país o un manifiesto de ciudadanía global.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Ciudadanos del mundo: ética y proyecto de vida',
    'Estudio de la ciudadanía global y la ética con la elaboración del proyecto de vida con sentido social y un manifiesto ciudadano.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '4°' AND c.trimestre = 3;
