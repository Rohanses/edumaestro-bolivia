-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3dc — Secundaria · Ciencias Sociales · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (ciencia política) → la HISTORIA INTEGRAL de
--   Bolivia: la síntesis histórica, la historia contemporánea del siglo XX,
--   el proceso de cambio del siglo XXI y la memoria histórica.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',2,1,
 'Desarrollamos la conciencia histórica mediante el estudio de la síntesis de la historia de Bolivia, la historia contemporánea del siglo XX, el proceso de cambio del siglo XXI y la memoria histórica, a través del análisis, para comprender los procesos que nos formaron y fortalecer la identidad y el compromiso con la patria.',
 1, ARRAY['Educación descolonizadora','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en historia integral y procesos contemporáneos. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','6°',2,1,
 'Analizamos la historia de Bolivia desde los pueblos originarios hasta el Estado Plurinacional, los procesos del siglo XX y XXI y la memoria histórica, valorando los aportes de los pueblos, para comprender el presente y construir el futuro de Bolivia con identidad.',
 2, ARRAY['Educación descolonizadora','Educación para la convivencia con valores sociocomunitarios'],
 'Variante B: énfasis en la comprensión del presente desde la historia. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','6°',2,
 'Síntesis de la historia de Bolivia',
 'Una mirada integral a la historia de Bolivia. Los pueblos y las culturas precolombinas (Tiwanaku, los señoríos, el Tawantinsuyu). La colonia y el sistema colonial. La independencia y la fundación de Bolivia. El siglo XIX: la república oligárquica, las guerras y las pérdidas territoriales. Las grandes etapas y los procesos de larga duración. La interpretación de la historia desde los pueblos y la descolonización. La comprensión de los procesos históricos que dieron forma a Bolivia.',
 1, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','6°',2,
 'La historia contemporánea de Bolivia (siglo XX)',
 'La Guerra del Chaco y sus consecuencias. La Revolución Nacional de 1952 y sus transformaciones (voto universal, reforma agraria, nacionalización de minas). El nacionalismo revolucionario y sus límites. Las dictaduras militares y la resistencia. La recuperación de la democracia (1982). El periodo neoliberal y sus efectos. Las luchas sociales de fin de siglo (la Guerra del Agua, la Guerra del Gas). Los procesos que prepararon la transformación del Estado.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','6°',2,
 'El proceso de cambio y el Estado Plurinacional (siglo XXI)',
 'El proceso de cambio en Bolivia. La Asamblea Constituyente y la nueva Constitución (2009). La fundación del Estado Plurinacional. Las transformaciones económicas, sociales y políticas. La nacionalización de los recursos y el modelo económico. La inclusión de los pueblos indígena originario campesinos. Los logros, las tensiones y los debates del proceso. Bolivia en el siglo XXI y sus desafíos. El análisis crítico y plural de los procesos contemporáneos.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','6°',2,
 'La memoria histórica, el patrimonio y la identidad',
 'La memoria histórica y su importancia. La historia oficial y las historias silenciadas. La memoria de los pueblos, las mujeres y los sectores populares. Los lugares de memoria y las conmemoraciones. El patrimonio histórico y cultural de Bolivia (material e inmaterial). La identidad nacional plurinacional y su construcción. La relación entre la memoria, la identidad y el futuro. La valoración de la memoria histórica como fundamento de la identidad y la dignidad de los pueblos.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "De Tiwanaku a la república: síntesis histórica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='Síntesis de la historia de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Recorremos en una línea de tiempo las grandes etapas de Bolivia: de Tiwanaku al Tawantinsuyu, la colonia, la independencia y el siglo XIX. Los estudiantes integran lo aprendido en una visión de conjunto. Recuperan la historia de Bolivia de 4° y la sintetizan con mirada de larga duración y descolonizadora. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos una mirada INTEGRAL de la historia de Bolivia: los pueblos PRECOLOMBINOS (TIWANAKU, señoríos, TAWANTINSUYU), la COLONIA y el sistema colonial, la INDEPENDENCIA y la FUNDACIÓN de Bolivia, el SIGLO XIX (república OLIGÁRQUICA, guerras y PÉRDIDAS TERRITORIALES), las grandes ETAPAS y los procesos de LARGA DURACIÓN y la interpretación desde los PUEBLOS y la DESCOLONIZACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo integral de la historia de Bolivia con sus grandes procesos y rupturas, e interpretan un proceso de larga duración (la cuestión de la tierra, la exclusión de los pueblos) desde la colonia hasta hoy. Presentan su síntesis con mirada crítica y descolonizadora. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí al sintetizar la historia de Bolivia? ¿Cómo lo aprendí? ¿Qué procesos de larga duración marcan nuestra historia? ¿Cómo se ve la historia desde los pueblos? ¿Cómo el pasado explica el presente? Valoramos la historia integral de Bolivia para comprender nuestras raíces y los procesos que nos formaron como nación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la historia integral de Bolivia para comprender sus raíces y los procesos que la formaron, desde los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las grandes etapas de la historia de Bolivia y los procesos de larga duración desde una mirada descolonizadora.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo integral de Bolivia e interpreta un proceso de larga duración desde la colonia hasta hoy.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'De Tiwanaku a la república: síntesis histórica',
    'Síntesis integral de la historia de Bolivia con una línea de tiempo y la interpretación de un proceso de larga duración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El siglo XX boliviano: revolución y democracia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='La historia contemporánea de Bolivia (siglo XX)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos con la generación de nuestros abuelos sobre la Revolución del 52, las dictaduras y la recuperación de la democracia. Los estudiantes conectan la historia con la memoria viva. Recuperan el siglo XX de 4° y lo profundizan como historia contemporánea de Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GUERRA DEL CHACO y sus consecuencias, la REVOLUCIÓN NACIONAL DE 1952 (VOTO UNIVERSAL, REFORMA AGRARIA, NACIONALIZACIÓN de minas), el NACIONALISMO REVOLUCIONARIO y sus límites, las DICTADURAS militares y la RESISTENCIA, la RECUPERACIÓN de la DEMOCRACIA (1982), el periodo NEOLIBERAL y las luchas sociales de fin de siglo (GUERRA DEL AGUA, GUERRA DEL GAS). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan un proceso del siglo XX boliviano (la Revolución del 52, una dictadura, la Guerra del Agua o del Gas) con fuentes y testimonios, analizando sus causas y consecuencias. Elaboran un trabajo histórico (ensayo, documental, exposición) que recoge también la memoria oral, y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el siglo XX boliviano? ¿Cómo lo aprendí? ¿Qué transformó la Revolución del 52? ¿Qué significaron las dictaduras y la lucha por la democracia? ¿Cómo prepararon las luchas el cambio? Valoramos las luchas del pueblo boliviano por la democracia, la justicia y la soberanía a lo largo del siglo XX. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las luchas del pueblo boliviano por la democracia, la justicia y la soberanía a lo largo del siglo XX.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Revolución de 1952, las dictaduras, la recuperación de la democracia, el neoliberalismo y las luchas sociales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un proceso del siglo XX boliviano con fuentes y testimonios y elabora un trabajo histórico que recoge la memoria oral.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El siglo XX boliviano: revolución y democracia',
    'Estudio de la historia contemporánea del siglo XX con una investigación histórica que recoge fuentes y memoria oral.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia en el siglo XXI: el proceso de cambio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='El proceso de cambio y el Estado Plurinacional (siglo XXI)';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos los cambios que vivió Bolivia en el siglo XXI: la Asamblea Constituyente, la nueva Constitución y el Estado Plurinacional. Los estudiantes reconocen que viven un proceso histórico. Recuperan el Estado Plurinacional de T1 y lo analizan en su contexto histórico contemporáneo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el PROCESO DE CAMBIO en Bolivia, la ASAMBLEA CONSTITUYENTE y la nueva CONSTITUCIÓN (2009), la fundación del ESTADO PLURINACIONAL, las TRANSFORMACIONES económicas, sociales y políticas, la NACIONALIZACIÓN de los recursos, la INCLUSIÓN de los pueblos indígena originario campesinos y los LOGROS, TENSIONES y DEBATES del proceso, con análisis crítico y plural. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes investigan una transformación del proceso de cambio (la nueva Constitución, la nacionalización, la inclusión de los pueblos) y analizan sus logros y tensiones desde distintas perspectivas. Elaboran un análisis crítico y plural del proceso contemporáneo de Bolivia y lo presentan con argumentos y respeto a las diferencias. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el proceso de cambio y el Estado Plurinacional? ¿Cómo lo aprendí? ¿Qué transformó este proceso? ¿Qué logros y tensiones tiene? ¿Cómo analizo el presente con pluralidad? Valoramos el análisis crítico y plural de los procesos que vivimos para comprender el presente y participar en la construcción del futuro de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume el análisis crítico y plural de los procesos contemporáneos con respeto a las diferentes perspectivas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el proceso de cambio, la Asamblea Constituyente, el Estado Plurinacional y sus transformaciones y debates.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga una transformación del proceso de cambio y elabora un análisis crítico y plural del Bolivia contemporáneo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el siglo XXI: el proceso de cambio',
    'Estudio del proceso de cambio y el Estado Plurinacional con un análisis crítico y plural del Bolivia contemporáneo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Memoria, patrimonio e identidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='6°'
      AND trimestre=2 AND titulo='La memoria histórica, el patrimonio y la identidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Nos preguntamos qué historias se cuentan y cuáles se silencian, y quién decide qué recordamos. Los estudiantes descubren la memoria histórica y las voces ausentes. Recuperan la identidad y la descolonización de 5° y las profundizan con la memoria, el patrimonio y la identidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la MEMORIA HISTÓRICA y su importancia, la HISTORIA OFICIAL y las HISTORIAS SILENCIADAS, la memoria de los PUEBLOS, las MUJERES y los sectores POPULARES, los LUGARES DE MEMORIA y las CONMEMORACIONES, el PATRIMONIO histórico y cultural (MATERIAL e INMATERIAL), la IDENTIDAD nacional PLURINACIONAL y la relación entre MEMORIA, IDENTIDAD y FUTURO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes realizan un trabajo de recuperación de la memoria histórica de su comunidad (una historia silenciada, un personaje popular, un lugar de memoria, un patrimonio) mediante testimonios y fuentes. Elaboran un producto de memoria (archivo, exposición, mural, audiovisual) que valora la identidad local y lo comparten. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la memoria, el patrimonio y la identidad? ¿Cómo lo aprendí? ¿Por qué importan las historias silenciadas? ¿Qué patrimonio debemos cuidar? ¿Cómo se vincula la memoria con la identidad? Valoramos la memoria histórica como fundamento de la identidad y la dignidad de los pueblos y nos comprometemos a preservarla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica como fundamento de la identidad y la dignidad de los pueblos y se compromete a preservarla.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la memoria histórica, las historias silenciadas, el patrimonio cultural y la identidad nacional plurinacional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Recupera la memoria histórica de su comunidad con testimonios y fuentes y elabora un producto de memoria que valora la identidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Memoria, patrimonio e identidad',
    'Estudio de la memoria histórica y el patrimonio con un trabajo de recuperación de la memoria de la comunidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '6°' AND c.trimestre = 2;
