-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3br — Secundaria · Ciencias Sociales · 4° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec (sociedad, Estado, economía) → la geografía
--   mundial y la geopolítica: la geografía política del mundo, los
--   continentes y culturas, la geopolítica y los recursos, y América Latina
--   y Bolivia en el mundo.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',1,1,
 'Desarrollamos la conciencia social y crítica mediante el estudio de la geografía política del mundo, los continentes y sus culturas, la geopolítica y los recursos y el lugar de América Latina y Bolivia en el mundo, a través de la investigación, para comprender la organización mundial y fortalecer una mirada crítica y soberana.',
 1, ARRAY['Educación productiva territorial','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en geografía mundial, geopolítica y posición de Bolivia. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','4°',1,1,
 'Analizamos la organización política del mundo, la diversidad de los continentes, las relaciones de poder geopolítico y la posición de América Latina y Bolivia, valorando la soberanía y la integración de los pueblos, para construir una mirada crítica y descolonizadora del mundo.',
 2, ARRAY['Educación productiva territorial','Educación descolonizadora'],
 'Variante B: énfasis en análisis geopolítico y soberanía. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','4°',1,
 'La geografía política del mundo',
 'La organización política del mundo: los Estados, las fronteras y los territorios. El mapa político mundial y su evolución. Los tipos de Estados (por extensión, organización, desarrollo). Las capitales y las grandes ciudades del mundo. Los organismos internacionales (ONU y otros). Las fronteras y los conflictos territoriales. La cartografía política y la lectura e interpretación de mapas del mundo. La complejidad de la división política del planeta.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','4°',1,
 'Los continentes y sus culturas',
 'Los grandes conjuntos geográficos y culturales del mundo. Características de cada continente: Asia, África, Europa, América y Oceanía (geografía, población, economía, culturas). La diversidad cultural, religiosa y lingüística del mundo. Las grandes civilizaciones y culturas actuales. Los contrastes entre regiones. El respeto y la valoración de la diversidad cultural mundial. La interculturalidad a escala global.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','4°',1,
 'La geopolítica, los recursos y las relaciones internacionales',
 'La geopolítica: el poder, el territorio y los intereses de los Estados. Las grandes potencias y los bloques de poder mundial. Los recursos estratégicos (energía, agua, minerales, alimentos) y su disputa. Las relaciones internacionales y la diplomacia. Los conflictos geopolíticos contemporáneos. El comercio mundial y las desigualdades entre el norte y el sur. La interpretación crítica del orden mundial.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','4°',1,
 'América Latina y Bolivia en el mundo',
 'América Latina como región: su geografía, su unidad y su diversidad. La identidad latinoamericana y la patria grande. Los procesos de integración regional (CAN, MERCOSUR, UNASUR, CELAC, ALBA). El lugar de Bolivia en América Latina y el mundo. Los recursos estratégicos de Bolivia (gas, litio, agua, biodiversidad) y su importancia geopolítica. La mediterraneidad y la causa marítima. La soberanía y la cooperación entre los pueblos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mapa político del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='La geografía política del mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un planisferio político y notamos cuántos países existen, cómo cambian de tamaño y forma y cómo algunas fronteras son rectas y otras siguen ríos o montañas. Los estudiantes conversan sobre por qué el mundo está dividido así. Recuperan la geografía y el Estado de 3° y profundizan en la geografía política del mundo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ORGANIZACIÓN POLÍTICA del mundo: los ESTADOS, las FRONTERAS y los territorios, el MAPA POLÍTICO mundial y su evolución, los TIPOS DE ESTADOS y las grandes ciudades. Estudiamos los ORGANISMOS INTERNACIONALES (ONU y otros), los CONFLICTOS territoriales y la CARTOGRAFÍA política, con la lectura e interpretación crítica de mapas del mundo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes rotulan un mapa político mundial (continentes, países clave, capitales, organismos) e investigan un conflicto territorial o fronterizo del mundo, analizando sus causas e implicaciones. Elaboran una ficha o exposición sobre la complejidad de la división política del planeta y la presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía política del mundo? ¿Cómo lo aprendí? ¿Por qué cambian las fronteras y los países a lo largo de la historia? ¿Qué papel tienen los organismos internacionales? ¿Cómo leo críticamente un mapa? Valoramos la comprensión del mundo y sus fronteras para una ciudadanía global informada y crítica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la comprensión del mundo y sus fronteras para una ciudadanía global informada y crítica.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la organización política del mundo, los Estados, las fronteras, los organismos internacionales y la cartografía política.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Rotula e interpreta un mapa político mundial e investiga un conflicto territorial con sus causas e implicaciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mapa político del mundo',
    'Estudio de la geografía política del mundo con el rotulado de un mapa y la investigación de un conflicto territorial.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los rostros del mundo: continentes y culturas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='Los continentes y sus culturas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Compartimos lo que sabemos de distintos continentes: la diversidad de Asia, las culturas de África, las ciudades de Europa, los pueblos de América y Oceanía. Los estudiantes reconocen la enorme diversidad cultural del mundo. Recuperan la población mundial de 2° y la cultura de 3° y amplían la mirada a los continentes y sus culturas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos los grandes CONJUNTOS GEOGRÁFICOS y CULTURALES del mundo: las características de cada CONTINENTE (Asia, África, Europa, América, Oceanía) en su geografía, población, economía y culturas. Estudiamos la DIVERSIDAD cultural, religiosa y lingüística del mundo, las grandes culturas actuales, los CONTRASTES entre regiones y la INTERCULTURALIDAD a escala global. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un continente o una región cultural del mundo (su geografía, su población, sus culturas y desafíos) y elaboran una exposición, un mapa cultural o una "feria de los continentes". Comparan dos regiones del mundo valorando su diversidad y presentan sus trabajos con respeto intercultural. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los continentes y sus culturas? ¿Cómo lo aprendí? ¿Por qué es tan diverso el mundo? ¿Qué tienen en común y en qué se diferencian las regiones? ¿Cómo valoro otras culturas sin prejuicios? Valoramos la diversidad cultural del mundo como riqueza de la humanidad y promovemos el respeto intercultural global. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la diversidad cultural del mundo como riqueza de la humanidad y promueve el respeto intercultural a escala global.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las características geográficas, económicas y culturales de los continentes y la diversidad del mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un continente o región cultural, elabora un mapa o exposición y compara regiones valorando su diversidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los rostros del mundo: continentes y culturas',
    'Estudio de los continentes y la diversidad cultural del mundo con una feria de los continentes y la comparación de regiones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El poder en el mundo: geopolítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='La geopolítica, los recursos y las relaciones internacionales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre por qué algunos países son más poderosos que otros y por qué muchos conflictos se relacionan con el petróleo, el agua o los minerales. Los estudiantes mencionan noticias de tensiones internacionales. Recuperan la globalización y el desarrollo desigual de 2°-3° y descubren la geopolítica y la disputa por los recursos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOPOLÍTICA (el poder, el territorio y los intereses de los Estados), las grandes POTENCIAS y los BLOQUES de poder, los RECURSOS ESTRATÉGICOS (energía, agua, minerales, alimentos) y su disputa, las RELACIONES INTERNACIONALES y la diplomacia, los CONFLICTOS geopolíticos contemporáneos, el comercio mundial y las DESIGUALDADES norte-sur, con una interpretación crítica del orden mundial. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un conflicto o tensión geopolítica actual identificando los intereses, las potencias y los recursos en juego, y elaboran un mapa o esquema de las relaciones de poder mundial. Reflexionan sobre cómo los recursos estratégicos influyen en la política mundial y presentan sus análisis con sentido crítico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geopolítica y los recursos? ¿Cómo lo aprendí? ¿Por qué muchos conflictos giran en torno a los recursos? ¿Cómo se ejerce el poder entre los Estados? ¿Cómo afecta esto a países como Bolivia? Valoramos una mirada crítica del orden mundial y el compromiso con la soberanía, la paz y la justicia entre los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una mirada crítica del orden mundial y se compromete con la soberanía, la paz y la justicia entre los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la geopolítica, los bloques de poder, la disputa por los recursos estratégicos y las desigualdades norte-sur.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un conflicto geopolítico actual identificando intereses y recursos y representa las relaciones de poder mundial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El poder en el mundo: geopolítica',
    'Estudio de la geopolítica y los recursos con el análisis de un conflicto geopolítico actual y un mapa de las relaciones de poder.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia y América Latina en el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='4°'
      AND trimestre=1 AND titulo='América Latina y Bolivia en el mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de América Latina y conversamos sobre lo que nos une (la historia, la lengua, las luchas) y lo que nos diversifica. Hablamos de los recursos de Bolivia (gas, litio) y de la falta de salida al mar. Recuperan la geopolítica de Bolivia de Bio-Geo 3° y la integración de 1° y la profundizan. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos AMÉRICA LATINA como región: su geografía, su unidad y diversidad, la IDENTIDAD latinoamericana y la PATRIA GRANDE. Estudiamos los procesos de INTEGRACIÓN REGIONAL (CAN, MERCOSUR, UNASUR, CELAC, ALBA), el lugar de BOLIVIA en la región y el mundo, sus RECURSOS ESTRATÉGICOS (gas, litio, agua, biodiversidad) y su importancia geopolítica, la MEDITERRANEIDAD y la causa marítima y la SOBERANÍA y la cooperación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un mapa de la integración latinoamericana (organismos, países) y analizan un tema de la posición de Bolivia en el mundo (el litio, la salida al mar, la integración) con sus implicaciones. Debaten cómo América Latina y Bolivia pueden fortalecer su soberanía e integración, y presentan sus propuestas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre América Latina y Bolivia en el mundo? ¿Cómo lo aprendí? ¿Por qué la integración fortalece a nuestros pueblos? ¿Qué importancia tienen los recursos de Bolivia? ¿Cómo veo la causa marítima? Valoramos la identidad latinoamericana, la soberanía de Bolivia y la integración solidaria de los pueblos como camino de futuro. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la identidad latinoamericana, la soberanía de Bolivia y la integración solidaria de los pueblos como camino de futuro.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la identidad latinoamericana, los procesos de integración regional y la posición geopolítica de Bolivia y sus recursos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora un mapa de la integración latinoamericana y analiza un tema de la posición de Bolivia en el mundo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia y América Latina en el mundo',
    'Estudio de América Latina y la posición de Bolivia con un mapa de la integración regional y el análisis de un tema geopolítico.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '4°' AND c.trimestre = 1;
