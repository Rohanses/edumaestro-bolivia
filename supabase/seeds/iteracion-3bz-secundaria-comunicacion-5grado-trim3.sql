-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bz — Secundaria · Comunicación y Lenguajes · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la literatura boliviana en profundidad, la investigación
--   lingüística y literaria, las lenguas de Bolivia y la planificación
--   lingüística, y un proyecto de investigación o producción.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',3,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura boliviana, la investigación lingüística y literaria, las lenguas de Bolivia y un proyecto de investigación, para fortalecer la identidad cultural, el pensamiento crítico y la producción rigurosa del conocimiento.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura boliviana, investigación y lenguas. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','5°',3,1,
 'Valoramos la literatura y las lenguas de Bolivia y producimos una investigación lingüística o literaria, asumiendo la lengua y la literatura como expresión de la identidad y herramienta del conocimiento al concluir el quinto grado.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en identidad cultural y producción investigativa. Verbo: Valoramos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','5°',3,
 'La literatura boliviana en profundidad',
 'La historia de la literatura boliviana: la época colonial, la literatura del siglo XIX (el costumbrismo, el romanticismo), el modernismo (Ricardo Jaimes Freyre, Franz Tamayo), la novela del siglo XX (la novela del Chaco, el indigenismo: Alcides Arguedas, la narrativa social), la poesía boliviana y la literatura contemporánea. La literatura oral de los pueblos indígena originarios. Los grandes temas de la literatura nacional. La lectura crítica de obras representativas.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',3,
 'La investigación lingüística y literaria',
 'La investigación en el campo del lenguaje y la literatura. El método de investigación: la pregunta, el objeto de estudio, las hipótesis, la recolección y el análisis de datos. Las fuentes y la bibliografía. La monografía y el ensayo de investigación. La cita, la referencia y las normas de presentación (APA, nociones). La ética de la investigación y el respeto a las fuentes. La elaboración de un trabajo de investigación lingüística o literaria.',
 2, 6, 'Educación comunitaria', ''),
('Secundaria','Comunicación y Lenguajes','5°',3,
 'Las lenguas de Bolivia y la planificación lingüística',
 'El panorama de las lenguas de Bolivia: el castellano y los idiomas indígena originarios oficiales. La situación, la vitalidad y la diversidad de las lenguas. La planificación lingüística y la política lingüística del Estado Plurinacional (Ley 269 de Derechos Lingüísticos). La normalización, la normativización y la revitalización de las lenguas originarias. La educación intracultural, intercultural y plurilingüe. El bilingüismo y el plurilingüismo como derecho y patrimonio.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','5°',3,
 'Proyecto de investigación o producción comunicativa',
 'La integración de las competencias del año en un proyecto de investigación o producción. La elección y delimitación del tema (literario, lingüístico o comunicativo). La planificación, el desarrollo y la presentación del proyecto. La investigación con rigor o la producción de una obra comunicativa de calidad. El trabajo individual o en equipo. La presentación pública o la publicación. La autoevaluación del proceso. El aporte del proyecto a la comunidad y al conocimiento.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El gran panorama de las letras bolivianas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='La literatura boliviana en profundidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento de una novela del Chaco y de un poema de Tamayo, y comentamos cómo la literatura boliviana cuenta nuestra historia y nuestra alma. Los estudiantes reconocen autores vistos en grados anteriores. Recuperan la literatura boliviana de 2°-4° y la organizan en un panorama histórico completo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la HISTORIA de la LITERATURA BOLIVIANA: la época COLONIAL, el siglo XIX (COSTUMBRISMO, romanticismo), el MODERNISMO (Jaimes Freyre, TAMAYO), la novela del siglo XX (la novela del CHACO, el INDIGENISMO de ARGUEDAS, la narrativa social), la POESÍA y la literatura CONTEMPORÁNEA y la literatura ORAL de los pueblos. Identificamos los grandes TEMAS nacionales con lectura crítica de obras. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes elaboran una línea de tiempo o un panorama crítico de la literatura boliviana con sus etapas, autores y obras, y profundizan en una obra o un autor mediante un análisis literario. Organizan una antología comentada o una exposición de las letras bolivianas y la presentan valorando el patrimonio literario nacional. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana? ¿Cómo lo aprendí? ¿Cómo refleja nuestra literatura la historia y la identidad de Bolivia? ¿Qué etapa o autor me marcó? ¿Por qué valorar a nuestros escritores? Valoramos la literatura boliviana como patrimonio, memoria e identidad del Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como patrimonio, memoria e identidad del Estado Plurinacional y cultiva el hábito lector crítico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la historia de la literatura boliviana, sus etapas, autores, obras y temas y la literatura oral de los pueblos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Elabora un panorama crítico de la literatura boliviana y profundiza en una obra o autor con un análisis literario.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El gran panorama de las letras bolivianas',
    'Estudio en profundidad de la literatura boliviana con un panorama crítico y el análisis de una obra o autor.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Investigar el lenguaje y la literatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='La investigación lingüística y literaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Partimos de una pregunta sobre el lenguaje o la literatura de nuestro entorno: ¿cómo hablan los jóvenes de mi barrio?, ¿qué temas trata un autor local? Los estudiantes ven que se puede investigar con método. Recuperan los textos académicos de 3° y la monografía y aprenden la investigación lingüística y literaria. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la INVESTIGACIÓN en lenguaje y literatura: el MÉTODO (la pregunta, el objeto de estudio, las HIPÓTESIS, la recolección y el análisis de datos), las FUENTES y la bibliografía, la MONOGRAFÍA y el ensayo de investigación, la CITA y la REFERENCIA y las normas de presentación (APA), y la ÉTICA de la investigación y el respeto a las fuentes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes formulan una pregunta de investigación sobre un tema lingüístico o literario de su contexto, diseñan un plan (objeto, hipótesis, fuentes, método), recogen y analizan datos y redactan un breve trabajo de investigación con citas y referencias correctas. Lo presentan, valorando el rigor y la honestidad intelectual. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la investigación lingüística y literaria? ¿Cómo lo aprendí? ¿Cómo se investiga con método un tema del lenguaje o la literatura? ¿Por qué debo citar y respetar las fuentes? ¿Cómo me servirá para mi futuro académico? Valoramos la investigación rigurosa y honesta como camino para construir conocimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Demuestra honestidad intelectual y rigor y valora la investigación como camino para construir conocimiento.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el método de investigación lingüística y literaria, la monografía y las normas de cita y referencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Diseña y desarrolla un trabajo de investigación lingüística o literaria con método, citas y referencias correctas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Investigar el lenguaje y la literatura',
    'Estudio de la investigación lingüística y literaria con el desarrollo de un breve trabajo de investigación con método y citas.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las lenguas de Bolivia: derecho y patrimonio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='Las lenguas de Bolivia y la planificación lingüística';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre cuántas lenguas se hablan en Bolivia, cuáles conocen los estudiantes y cuáles están en peligro. Reflexionamos sobre por qué el Estado promueve las lenguas originarias. Recuperan la sociolingüística de 4° y profundizan en las lenguas de Bolivia y su planificación lingüística como política del Estado Plurinacional. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el panorama de las LENGUAS DE BOLIVIA (el castellano y los idiomas indígena originarios oficiales), su situación, VITALIDAD y diversidad. Estudiamos la PLANIFICACIÓN y la POLÍTICA LINGÜÍSTICA del Estado Plurinacional (Ley 269 de Derechos Lingüísticos), la NORMALIZACIÓN, normativización y REVITALIZACIÓN de las lenguas, la EDUCACIÓN intracultural, intercultural y plurilingüe y el bilingüismo como DERECHO y PATRIMONIO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan la situación de una lengua originaria de Bolivia (hablantes, vitalidad, esfuerzos de revitalización, normativización) y elaboran un informe o un mapa lingüístico. Proponen y ejecutan una acción concreta de valoración o revitalización (registrar saberes orales, un glosario bilingüe, una campaña) y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las lenguas de Bolivia y su planificación? ¿Cómo lo aprendí? ¿Por qué cada lengua es un derecho y un patrimonio? ¿Cómo se revitaliza una lengua en peligro? ¿Cómo aporto a la diversidad lingüística? Valoramos las lenguas de Bolivia como derecho, identidad y patrimonio, y nos comprometemos con su preservación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora las lenguas de Bolivia como derecho, identidad y patrimonio y se compromete con su preservación y revitalización.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de las lenguas de Bolivia, la planificación y política lingüística y la revitalización de las lenguas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga la situación de una lengua originaria y ejecuta una acción concreta de valoración o revitalización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las lenguas de Bolivia: derecho y patrimonio',
    'Estudio de las lenguas de Bolivia y la planificación lingüística con una acción de valoración o revitalización de una lengua.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mi proyecto de investigación o producción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°'
      AND trimestre=3 AND titulo='Proyecto de investigación o producción comunicativa';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre qué nos gustaría investigar o crear: un estudio sobre el habla de nuestra comunidad, una antología de relatos locales, un documental, una revista. Los estudiantes proponen ideas. Integran todas las competencias del año y eligen un proyecto de investigación o producción comunicativa para cerrar el quinto grado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la PLANIFICACIÓN de un PROYECTO de investigación o producción: la ELECCIÓN y DELIMITACIÓN del tema (literario, lingüístico o comunicativo), las FASES (planificación, desarrollo, presentación), la investigación con RIGOR o la producción de una obra de CALIDAD, el trabajo individual o en EQUIPO, la PRESENTACIÓN pública o publicación y la AUTOEVALUACIÓN del proceso. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes desarrollan su proyecto integrador: planifican, ejecutan (investigan o producen) y elaboran el producto final (una investigación, una antología, un producto audiovisual, una revista). Lo presentan públicamente o lo publican en la comunidad educativa, integrando todas las competencias comunicativas del año, y evalúan el proceso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al realizar mi proyecto? ¿Cómo lo aprendí? ¿Cómo integré la investigación, la escritura y la comunicación? ¿Cómo trabajé en equipo? ¿De qué manera mi proyecto aporta a la comunidad o al conocimiento? Valoramos la capacidad de investigar, crear y comunicar con autonomía y rigor al concluir el quinto grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la capacidad de investigar, crear y comunicar con autonomía y rigor y demuestra responsabilidad y colaboración.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la planificación de un proyecto de investigación o producción y la integración de las competencias comunicativas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, desarrolla y presenta un proyecto de investigación o producción comunicativa integrando las competencias del año.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi proyecto de investigación o producción',
    'Proyecto integrador de investigación o producción comunicativa que articula las competencias del año con presentación pública.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '5°' AND c.trimestre = 3;
