-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cr — Secundaria · Comunicación y Lenguajes · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de la Comunicación de Secundaria: el texto académico y el ensayo,
--   la investigación documental y la citación, la creación literaria propia
--   y el proyecto comunicacional final.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',3,1,
 'Desarrollamos la competencia comunicativa y productiva mediante la producción del texto académico y el ensayo, la investigación documental, la creación literaria propia y un proyecto comunicacional, a través de la escritura y la creación, para comunicar el conocimiento y la sensibilidad con rigor y autonomía al culminar la secundaria.',
 1, ARRAY['Educación productiva territorial','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en producción académica, creativa y proyecto. Verbo: Desarrollamos.'),
('Secundaria','Comunicación y Lenguajes','6°',3,1,
 'Producimos textos académicos, ensayos e investigaciones documentales con normas de citación, una creación literaria propia y un proyecto comunicacional, valorando la palabra como herramienta de conocimiento y creación, para ejercer una comunicación autónoma, ética y rigurosa.',
 2, ARRAY['Educación productiva territorial','Educación intracultural, intercultural y plurilingüe'],
 'Variante B: énfasis en autonomía y rigor en la producción. Verbo: Producimos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Comunicación y Lenguajes','6°',3,
 'El texto académico y el ensayo',
 'El texto académico y sus características (objetividad, rigor, estructura). Los tipos de texto académico: el informe, el artículo, la monografía y el ensayo. El ensayo: la tesis, el desarrollo argumentativo y la conclusión. La estructura y la coherencia del texto académico. El registro formal y la precisión léxica. La redacción clara y cohesionada. La planificación, la textualización y la revisión del texto académico. La producción de un ensayo académico riguroso sobre un tema relevante.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',3,
 'La investigación documental y la citación',
 'El proceso de investigación documental. La búsqueda, la selección y la evaluación de fuentes confiables. La lectura crítica y la toma de notas. La síntesis y la integración de fuentes. La paráfrasis y la cita textual. Las normas de citación y referencia (APA, nociones). La honestidad académica y la prevención del plagio. La elaboración de un marco teórico y una bibliografía. La integración de la investigación documental en la producción académica.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Comunicación y Lenguajes','6°',3,
 'La creación literaria propia',
 'La creación literaria como expresión personal y estética. La elección del género (cuento, poema, microrrelato, ensayo literario, dramaturgia). Los recursos literarios y el estilo propio. El proceso creativo: la inspiración, la escritura, la revisión y la edición. La voz y la identidad del autor. La relación entre la creación y la tradición literaria boliviana y universal. La producción y la edición de una obra literaria propia y su difusión en una antología o recital.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Comunicación y Lenguajes','6°',3,
 'El proyecto comunicacional final',
 'El proyecto comunicacional integrador. La identificación de una necesidad comunicativa de la comunidad. La planificación del proyecto (objetivos, público, mensaje, medios, formato). La integración de las competencias comunicativas (lectura, escritura, oralidad, lenguajes audiovisuales y digitales). La producción del producto comunicacional (revista, periódico escolar, programa, campaña, podcast, video). La difusión y la evaluación del proyecto. La comunicación al servicio de la comunidad como cierre de la formación.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Escribir con rigor: el ensayo académico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='El texto académico y el ensayo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Comparamos un texto de opinión informal con un ensayo académico y notamos las diferencias en rigor, estructura y registro. Los estudiantes reconocen las exigencias del texto académico, esenciales para la universidad. Recuperan el texto argumentativo y el ensayo de años previos y los formalizan. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el TEXTO ACADÉMICO y sus características (OBJETIVIDAD, RIGOR, ESTRUCTURA), sus TIPOS (INFORME, ARTÍCULO, MONOGRAFÍA, ENSAYO), el ENSAYO (TESIS, DESARROLLO argumentativo, CONCLUSIÓN), la COHERENCIA y la COHESIÓN, el REGISTRO FORMAL y la precisión léxica, y el proceso de PLANIFICACIÓN, TEXTUALIZACIÓN y REVISIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes planifican y redactan un ensayo académico sobre un tema relevante: formulan una tesis, la desarrollan con argumentos y concluyen, cuidando la estructura, la coherencia y el registro formal. Revisan el texto entre pares con una rúbrica y producen una versión final corregida. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el texto académico y el ensayo? ¿Cómo lo aprendí? ¿Qué distingue al texto académico? ¿Cómo formulo y defiendo una tesis? ¿Por qué importa la revisión? Valoramos la escritura académica rigurosa como una herramienta clave para comunicar el conocimiento y prepararnos para la educación superior. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la escritura académica rigurosa para comunicar el conocimiento y demuestra autoexigencia y honestidad intelectual.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el texto académico, sus tipos, la estructura del ensayo y el proceso de planificación, textualización y revisión.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, redacta y revisa un ensayo académico riguroso con tesis, desarrollo argumentativo y conclusión.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Escribir con rigor: el ensayo académico',
    'Estudio del texto académico y el ensayo con la planificación, redacción y revisión de un ensayo riguroso.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Investigar y citar con honestidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='La investigación documental y la citación';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Reflexionamos sobre cómo distinguir una fuente confiable de una dudosa, y por qué copiar sin citar es plagio. Los estudiantes valoran la honestidad académica. Recuperan la búsqueda de información de años previos y la formalizan como investigación documental con citación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el proceso de INVESTIGACIÓN DOCUMENTAL, la BÚSQUEDA, SELECCIÓN y EVALUACIÓN de FUENTES confiables, la LECTURA CRÍTICA y la TOMA DE NOTAS, la SÍNTESIS e integración de fuentes, la PARÁFRASIS y la CITA TEXTUAL, las NORMAS de CITACIÓN (APA), la HONESTIDAD ACADÉMICA y la prevención del PLAGIO y la elaboración del MARCO TEÓRICO y la BIBLIOGRAFÍA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes investigan un tema buscando y evaluando fuentes confiables, toman notas, parafrasean y citan correctamente, y elaboran un breve marco teórico con su bibliografía en normas APA. Integran esta investigación documental para enriquecer y fundamentar el ensayo académico iniciado, evitando el plagio. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la investigación documental y la citación? ¿Cómo lo aprendí? ¿Cómo evalúo una fuente confiable? ¿Cómo cito y evito el plagio? ¿Por qué importa la honestidad académica? Valoramos la investigación rigurosa y la honestidad académica como bases del conocimiento y del respeto a la autoría ajena. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la investigación rigurosa y la honestidad académica y respeta la autoría ajena evitando el plagio.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la investigación documental, la evaluación de fuentes, la paráfrasis, la cita y las normas de citación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Investiga un tema evaluando fuentes, parafrasea y cita correctamente y elabora un marco teórico con bibliografía APA.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Investigar y citar con honestidad',
    'Estudio de la investigación documental y la citación con la elaboración de un marco teórico y bibliografía en normas APA.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Mi voz de autor: creación literaria"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='La creación literaria propia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Recordamos las obras que nos marcaron a lo largo de la secundaria y nos animamos a crear las nuestras. Los estudiantes eligen un género y exploran su voz como autores. Integran toda su formación literaria para crear una obra propia con estilo e identidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos la CREACIÓN LITERARIA como expresión personal y estética, la elección del GÉNERO (CUENTO, POEMA, MICRORRELATO, ENSAYO LITERARIO, DRAMATURGIA), los RECURSOS literarios y el ESTILO propio, el PROCESO CREATIVO (inspiración, escritura, REVISIÓN, EDICIÓN), la VOZ y la IDENTIDAD del autor y la relación entre la creación y la TRADICIÓN literaria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'Los estudiantes crean una obra literaria propia en el género elegido, trabajando los recursos, el estilo y la voz personal. Revisan y editan su obra con apoyo de pares y docente, y la reúnen en una antología del curso o la comparten en un recital literario, valorando la creación de cada compañero. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí al crear mi obra literaria? ¿Cómo lo aprendí? ¿Cuál es mi voz como autor? ¿Qué recursos elegí y por qué? ¿Qué sentí al compartir mi creación? Valoramos la creación literaria como una forma profunda de expresión personal y de aporte a la cultura, y reconocemos nuestra voz creadora. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la creación literaria como expresión personal y aporte a la cultura y reconoce y cuida su voz creadora.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende la creación literaria, los géneros, los recursos, el estilo y el proceso creativo de escritura y edición.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Crea, revisa y edita una obra literaria propia con estilo y voz personal y la comparte en una antología o recital.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mi voz de autor: creación literaria',
    'Estudio de la creación literaria con la producción, edición y difusión de una obra literaria propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Comunicar para la comunidad: proyecto final"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='6°'
      AND trimestre=3 AND titulo='El proyecto comunicacional final';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Práctica',
   'Identificamos una necesidad comunicativa real de nuestra comunidad o escuela (informar, sensibilizar, dar voz a alguien) y decidimos crear un producto comunicacional para responderla. Los estudiantes integran todo lo aprendido en la secundaria en un proyecto final con sentido social. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Teoría',
   'Sistematizamos el PROYECTO COMUNICACIONAL integrador: la identificación de una NECESIDAD comunicativa, la PLANIFICACIÓN (OBJETIVOS, PÚBLICO, MENSAJE, MEDIOS, FORMATO), la INTEGRACIÓN de las competencias (lectura, escritura, ORALIDAD, lenguajes AUDIOVISUALES y DIGITALES), la PRODUCCIÓN del producto (REVISTA, PERIÓDICO escolar, programa, CAMPAÑA, PODCAST, VIDEO) y su DIFUSIÓN y EVALUACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Producción',
   'En equipos, los estudiantes planifican, producen y difunden un proyecto comunicacional (revista, periódico escolar, podcast, campaña, video) que responde a una necesidad real de la comunidad, integrando todas sus competencias comunicativas. Evalúan el impacto del proyecto y presentan los resultados como cierre de su formación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Comunicación y Lenguajes','Valoración',
   'Reflexionamos: ¿Qué aprendí con el proyecto comunicacional? ¿Cómo lo aprendí? ¿Cómo integré todas mis competencias? ¿Qué impacto tuvo en la comunidad? ¿Cómo me preparó la comunicación para la vida? Valoramos la comunicación como una herramienta poderosa al servicio de la comunidad y celebramos el cierre de nuestra formación comunicativa. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SER',
   'Valora la comunicación como herramienta al servicio de la comunidad y demuestra compromiso, trabajo en equipo y ética.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','SABER',
   'Comprende el proyecto comunicacional, su planificación y la integración de las competencias comunicativas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Comunicación y Lenguajes','HACER',
   'Planifica, produce y difunde un proyecto comunicacional que responde a una necesidad real de la comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Comunicar para la comunidad: proyecto final',
    'Proyecto comunicacional integrador que responde a una necesidad real de la comunidad como cierre de la formación.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Comunicación 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Comunicación y Lenguajes' AND c.grado = '6°' AND c.trimestre = 3;
