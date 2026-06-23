-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bh — Secundaria · Comunicación y Lenguajes · 4° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 4° Sec: la literatura latinoamericana, la literatura boliviana,
--   la sociolingüística y la identidad, y un proyecto de creación literaria.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',3,1,
 'Desarrollamos las capacidades comunicativas mediante el estudio de la literatura latinoamericana y boliviana, la sociolingüística y la identidad y un proyecto de creación literaria, para fortalecer la apreciación literaria, la identidad cultural y la expresión creativa.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante A: énfasis en literatura latinoamericana-boliviana, sociolingüística y creación. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','4°',3,1,
 'Valoramos la literatura latinoamericana y boliviana y la diversidad lingüística, y producimos una obra de creación literaria, asumiendo la lengua y la literatura como expresión de la identidad y el pensamiento crítico al concluir el cuarto grado.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación comunitaria'],
 'Variante B: énfasis en identidad cultural y producción creativa. Verbo: Valoramos y producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','4°',3,
 'La literatura latinoamericana',
 'El panorama de la literatura latinoamericana. La literatura precolombina y de la Colonia. El modernismo (Rubén Darío). Las vanguardias latinoamericanas (César Vallejo, Pablo Neruda, Gabriela Mistral). El "boom" y el realismo mágico (García Márquez, Cortázar, Vargas Llosa, Juan Rulfo). La literatura contemporánea y las nuevas voces. Los temas latinoamericanos (la identidad, lo social, lo real maravilloso). La lectura y el análisis crítico de obras representativas.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',3,
 'La literatura boliviana',
 'El panorama de la literatura boliviana. La literatura oral de los pueblos indígena originarios. Los autores clásicos (Adela Zamudio, Franz Tamayo, Ricardo Jaimes Freyre, Alcides Arguedas, Óscar Alfaro). La novela del Chaco y la narrativa social (Augusto Céspedes, Néstor Taboada Terán). La poesía boliviana. Los autores y las voces contemporáneas. Los temas de la literatura boliviana. La lectura y la valoración de obras nacionales.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',3,
 'Lengua, sociolingüística e identidad',
 'La sociolingüística: la relación entre la lengua y la sociedad. La diversidad lingüística de Bolivia: el castellano y los idiomas oficiales. El bilingüismo y el plurilingüismo. Las actitudes lingüísticas, el prestigio y la discriminación lingüística. La normalización y la revitalización de las lenguas originarias. La descolonización lingüística. La lengua como derecho y como parte de la identidad cultural. La política lingüística del Estado Plurinacional.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','4°',3,
 'Proyecto de creación literaria',
 'La integración de la apreciación y la producción literaria en un proyecto creativo. La planificación de una obra de creación: un poemario, una colección de cuentos, una pieza teatral, una crónica o una antología. El proceso de escritura creativa: la idea, el borrador, la revisión y la edición. Los recursos literarios al servicio de la expresión. La identidad y la voz propia. La difusión de la obra (recital, publicación, muestra) y la valoración del proceso creativo.',
 6, 6, 'Educación comunitaria', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El realismo mágico y la voz de América Latina"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='La literatura latinoamericana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un fragmento del realismo mágico y un poema de Neruda o Vallejo y conversamos sobre cómo la literatura latinoamericana mira nuestra realidad con voz propia. Los estudiantes reconocen autores y obras de nuestro continente. Recuperan la literatura latinoamericana de 3° y la sistematizan en un panorama más completo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el panorama de la LITERATURA LATINOAMERICANA: la precolombina y de la Colonia, el MODERNISMO (Rubén Darío), las VANGUARDIAS (César Vallejo, Pablo Neruda, Gabriela Mistral), el BOOM y el REALISMO MÁGICO (García Márquez, Cortázar, Vargas Llosa, Juan Rulfo) y la literatura contemporánea. Identificamos los TEMAS latinoamericanos (identidad, lo social, lo real maravilloso) y analizamos obras representativas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Cada estudiante o grupo elige un autor u obra de la literatura latinoamericana, la lee y elabora un análisis literario o una reseña crítica (contexto, temas, estilo, valoración). Comparten sus lecturas en una "tertulia latinoamericana" del aula, recomendando obras y reconociendo la voz propia de nuestro continente. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura latinoamericana? ¿Cómo lo aprendí? ¿Cómo expresa nuestra identidad y realidad esta literatura? ¿Qué autor u obra me marcó? ¿Por qué es valiosa la voz propia de América Latina? Valoramos la literatura latinoamericana como expresión de la identidad, la memoria y la creatividad de Nuestra América. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura latinoamericana como expresión de la identidad de Nuestra América y cultiva el hábito lector crítico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de la literatura latinoamericana (modernismo, vanguardias, boom, realismo mágico) y sus temas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Lee y analiza críticamente una obra latinoamericana y elabora una reseña o análisis literario con su valoración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El realismo mágico y la voz de América Latina',
    'Estudio del panorama de la literatura latinoamericana con el análisis crítico de una obra y una tertulia literaria.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las letras de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='La literatura boliviana';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Leemos un poema de Adela Zamudio y un fragmento de una novela del Chaco, y escuchamos un relato de la tradición oral de un pueblo. Los estudiantes reconocen la riqueza de la literatura boliviana. Recuperan los autores bolivianos vistos en 2° y 3° y los integran en un panorama más completo de las letras nacionales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el panorama de la LITERATURA BOLIVIANA: la literatura ORAL de los pueblos indígena originarios, los autores CLÁSICOS (Adela ZAMUDIO, Franz TAMAYO, Ricardo Jaimes Freyre, Alcides ARGUEDAS, Óscar Alfaro), la NOVELA DEL CHACO y la narrativa social (Augusto Céspedes, Néstor Taboada Terán), la POESÍA y las voces CONTEMPORÁNEAS. Identificamos los temas de la literatura boliviana y leemos y valoramos obras nacionales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan un autor o una obra de la literatura boliviana y elaboran un análisis o reseña, y recopilan o registran un texto de la literatura oral de su región (un mito, una leyenda, un canto). Organizan una "antología de las letras de Bolivia" del aula y la presentan, valorando el patrimonio literario nacional. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la literatura boliviana? ¿Cómo lo aprendí? ¿Por qué es importante conocer y valorar a nuestros autores? ¿Qué obra boliviana me gustaría leer? ¿Cómo preservamos la literatura oral de nuestros pueblos? Valoramos la literatura boliviana como patrimonio, memoria e identidad de nuestro Estado Plurinacional. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la literatura boliviana como patrimonio, memoria e identidad y aprecia la literatura oral de los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el panorama de la literatura boliviana, sus autores, géneros y temas y la literatura oral de los pueblos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un autor u obra boliviana y recopila y registra un texto de la literatura oral de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las letras de Bolivia',
    'Estudio del panorama de la literatura boliviana con una antología del aula y la recopilación de literatura oral de la región.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Lengua, identidad y diversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='Lengua, sociolingüística e identidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre las lenguas que se hablan en nuestras familias y comunidades, y sobre experiencias en que una lengua fue valorada o despreciada. Los estudiantes comparten palabras en lenguas originarias y reflexionan sobre por qué algunas lenguas pierden hablantes. Recuperan las variedades de la lengua de 2° y profundizan en la sociolingüística. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la SOCIOLINGÜÍSTICA (lengua y sociedad): la DIVERSIDAD LINGÜÍSTICA de Bolivia (el castellano y los idiomas oficiales), el BILINGÜISMO y el PLURILINGÜISMO, las ACTITUDES lingüísticas, el prestigio y la DISCRIMINACIÓN LINGÜÍSTICA, la NORMALIZACIÓN y la REVITALIZACIÓN de las lenguas originarias, la DESCOLONIZACIÓN LINGÜÍSTICA y la lengua como DERECHO e identidad en la política lingüística del Estado Plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan la situación de una lengua originaria de Bolivia (número de hablantes, vitalidad, esfuerzos de revitalización) y elaboran un perfil o un mapa lingüístico. Proponen acciones para valorar y revitalizar las lenguas originarias (un glosario, una campaña, registrar saberes de los abuelos) y las presentan, rechazando la discriminación lingüística. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la lengua, la sociedad y la identidad? ¿Cómo lo aprendí? ¿Por qué cada lengua es un tesoro que debemos cuidar? ¿Por qué existe discriminación lingüística y cómo la combato? ¿Cómo valoro las lenguas originarias? Valoramos la diversidad lingüística como riqueza, derecho e identidad y nos comprometemos con la revitalización de las lenguas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la diversidad lingüística como riqueza, derecho e identidad, rechaza la discriminación lingüística y apoya la revitalización de las lenguas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la sociolingüística, la diversidad lingüística de Bolivia, la discriminación lingüística y la revitalización de las lenguas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga la situación de una lengua originaria de Bolivia y propone acciones para su valoración y revitalización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Lengua, identidad y diversidad',
    'Estudio de la sociolingüística y la diversidad lingüística de Bolivia con la investigación y propuestas de revitalización de una lengua originaria.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Crear con palabras: proyecto literario"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='4°'
      AND trimestre=3 AND titulo='Proyecto de creación literaria';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Conversamos sobre qué nos gustaría crear: poemas, cuentos, una obra de teatro, crónicas de nuestra comunidad. Los estudiantes comparten ideas y temas que quieren expresar con su propia voz. Integran toda la apreciación literaria del año y eligen, de forma democrática, un proyecto de creación literaria para cerrar el cuarto grado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la PLANIFICACIÓN de una OBRA DE CREACIÓN (un poemario, una colección de cuentos, una pieza teatral, una crónica o una antología) y el PROCESO DE ESCRITURA CREATIVA: la idea, el BORRADOR, la REVISIÓN y la EDICIÓN. Estudiamos los RECURSOS LITERARIOS al servicio de la expresión, la IDENTIDAD y la VOZ PROPIA, y las formas de DIFUSIÓN de la obra (recital, publicación, muestra). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes desarrollan su proyecto de creación literaria: planifican, escriben un primer borrador, lo revisan con retroalimentación de pares y lo editan, aplicando los recursos literarios y cuidando su voz propia. Reúnen las obras en una antología, un recital o una muestra literaria y la difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al crear mi obra literaria? ¿Cómo lo aprendí? ¿Cómo encontré mi voz propia? ¿Qué recursos literarios usé y cómo mejoré con la revisión? ¿Qué sentí al compartir mi creación? Valoramos la escritura creativa como expresión de la identidad, la sensibilidad y la voz propia al cerrar el cuarto grado de secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la escritura creativa como expresión de la identidad y la voz propia y disfruta y respeta la creación literaria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la planificación de una obra de creación y el proceso de escritura creativa (idea, borrador, revisión, edición).',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, escribe, revisa y difunde una obra de creación literaria aplicando recursos literarios con voz propia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Crear con palabras: proyecto literario',
    'Proyecto de creación literaria (poemario, cuentos, teatro o crónica) con el proceso completo de escritura creativa y su difusión.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación y Lenguajes 4° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '4°' AND c.trimestre = 3;
