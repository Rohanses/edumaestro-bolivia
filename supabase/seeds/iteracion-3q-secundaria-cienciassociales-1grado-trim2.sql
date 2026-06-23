-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3q — Secundaria · Ciencias Sociales · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: la conquista de América y los Andes, la Colonia,
--   las resistencias indígenas y la geografía del espacio y América.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',2,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de la conquista de América, la Colonia, las resistencias indígenas y la geografía del continente, a través del análisis crítico de fuentes, para valorar la lucha de los pueblos y fortalecer una identidad descolonizadora.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante A: énfasis en conquista, colonia, resistencias y geografía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','1°',2,1,
 'Analizamos los procesos de la conquista y la Colonia, las rebeliones indígenas y la geografía de América, valorando la memoria de las luchas de los pueblos, para construir una mirada crítica del pasado y del territorio.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis crítico y memoria de las luchas. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',2,
 'La conquista de América y de los Andes',
 'La expansión europea y los "descubrimientos" (siglo XV-XVI). La llegada de los españoles a América y al territorio andino. El encuentro/choque de dos mundos: las armas, los caballos y las enfermedades. La caída del Tawantinsuyu (Pizarro y Atahualpa). Las consecuencias demográficas, culturales y económicas para los pueblos originarios. La visión crítica de la conquista.',
 1, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','1°',2,
 'La Colonia y el sistema colonial',
 'La organización política y administrativa de la Colonia (virreinatos, audiencias). La sociedad colonial estamental (peninsulares, criollos, mestizos, indígenas, afrodescendientes). La economía colonial: el Cerro Rico de Potosí, la mita minera y la explotación. La encomienda y el tributo. La Iglesia, la evangelización y el sincretismo cultural. El legado colonial.',
 2, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','1°',2,
 'Resistencias y rebeliones indígenas',
 'La resistencia de los pueblos originarios desde la conquista. Las grandes sublevaciones del siglo XVIII: la Gran Rebelión de 1781 con Túpac Katari y Bartolina Sisa (cerco a La Paz) y Tomás Katari. Otros líderes y movimientos. El significado de la resistencia para la dignidad de los pueblos. La memoria de la lucha y su vigencia en la identidad plurinacional.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',2,
 'Geografía: el espacio y el continente americano',
 'La geografía como ciencia del espacio y el territorio. Los componentes del espacio geográfico (naturales y humanos). El continente americano: relieve, climas, hidrografía y regiones. Los países de América y su división. La ubicación de Bolivia en América del Sur. La relación entre la geografía y la historia de los pueblos. El uso de mapas temáticos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El choque de dos mundos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='La conquista de América y de los Andes';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Leemos dos relatos de la conquista: uno desde la mirada europea y otro desde la mirada indígena. Los estudiantes comparan las dos versiones de un mismo hecho. Conversamos: ¿por qué la historia se cuenta distinto según quién la narra? Recuperan lo aprendido sobre el Tawantinsuyu. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la EXPANSIÓN europea y la llegada de los españoles a América y a los Andes. Analizamos el ENCUENTRO/CHOQUE de dos mundos (armas, caballos, enfermedades) y la CAÍDA del Tawantinsuyu (Pizarro y Atahualpa). Comprendemos las CONSECUENCIAS demográficas, culturales y económicas para los pueblos originarios y construimos una visión CRÍTICA de la conquista. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un cuadro de causas y consecuencias de la conquista y una línea de tiempo de los hechos. Analizan fuentes desde ambas miradas (europea e indígena) y redactan un texto que contraste las dos versiones. Presentan una reflexión crítica sobre la conquista. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la conquista de América y los Andes? ¿Cómo lo aprendí? ¿Por qué es importante conocer las distintas miradas de la historia? ¿Qué consecuencias de la conquista perduran? Valoramos la memoria histórica y la mirada descolonizadora del pasado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la memoria histórica de los pueblos originarios y asume una mirada crítica y descolonizadora de la conquista.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el proceso de la conquista de América y los Andes, sus causas, hechos y consecuencias para los pueblos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza fuentes desde distintas miradas y elabora cuadros de causas-consecuencias y una reflexión crítica de la conquista.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El choque de dos mundos',
    'Estudio crítico de la conquista de América y los Andes contrastando las miradas europea e indígena.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La sombra del Cerro Rico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='La Colonia y el sistema colonial';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes del Cerro Rico de Potosí y de la sociedad colonial. Conversamos sobre la frase "valía un Potosí" y qué significa. Los estudiantes plantean cómo era la vida en la Colonia y quiénes trabajaban en las minas. Recuperan lo aprendido en primaria sobre la mita. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la ORGANIZACIÓN de la Colonia (virreinatos, audiencias) y la SOCIEDAD COLONIAL estamental (peninsulares, criollos, mestizos, indígenas, afrodescendientes). Analizamos la ECONOMÍA colonial: el CERRO RICO de Potosí, la MITA minera, la encomienda y el tributo. Estudiamos la IGLESIA, la evangelización y el SINCRETISMO cultural, y el legado colonial. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una pirámide de la sociedad colonial explicando cada grupo y un esquema de la economía colonial (de la plata de Potosí a Europa). En grupos investigan un aspecto (la mita, el sincretismo, Potosí) y lo presentan. Cada estudiante reflexiona por escrito sobre las injusticias del sistema colonial. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Colonia y el sistema colonial? ¿Cómo lo aprendí? ¿Por qué Potosí fue tan importante y a la vez tan trágico? ¿Qué herencias coloniales reconocemos hoy? Valoramos la comprensión crítica del pasado colonial para entender las desigualdades del presente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Analiza con sentido crítico las injusticias del sistema colonial y valora la memoria de los pueblos explotados.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la organización política, social y económica de la Colonia, la mita de Potosí y el sincretismo cultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora esquemas de la sociedad y la economía colonial e investiga un aspecto de la vida colonial.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La sombra del Cerro Rico',
    'Estudio del sistema colonial, la sociedad estamental y la economía de la plata de Potosí con análisis crítico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Voces de resistencia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='Resistencias y rebeliones indígenas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos imágenes de Túpac Katari y Bartolina Sisa y la frase "Volveré y seré millones". Preguntamos por qué hay calles, plazas y un satélite con esos nombres. Los estudiantes conversan sobre por qué los pueblos se rebelaron contra el sistema colonial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la RESISTENCIA de los pueblos originarios desde la conquista y las grandes SUBLEVACIONES del siglo XVIII: la GRAN REBELIÓN de 1781 con TÚPAC KATARI y BARTOLINA SISA (cerco a La Paz) y TOMÁS KATARI. Conocemos otros líderes y movimientos. Comprendemos el SIGNIFICADO de la resistencia para la dignidad de los pueblos y su vigencia en la identidad plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan a un líder o movimiento de la resistencia indígena y elaboran una "ficha biográfica histórica" (quién fue, qué hizo, por qué luchó, su legado). Montamos una galería "Voces de resistencia" y cada grupo expone. Cada estudiante escribe qué valor de estos líderes admira y por qué sigue vigente. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las resistencias y rebeliones indígenas? ¿Cómo lo aprendí? ¿Por qué Túpac Katari y Bartolina Sisa son símbolos hoy? ¿Qué injusticias actuales requieren que sigamos luchando? Valoramos la lucha por la dignidad como herencia viva de nuestros pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la lucha de los pueblos indígenas por la dignidad y la justicia y reconoce su legado en la identidad plurinacional.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las resistencias y rebeliones indígenas, en especial la Gran Rebelión de 1781, y su significado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga y presenta a un líder o movimiento de la resistencia indígena y su legado vigente.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Voces de resistencia',
    'Investigación de las rebeliones indígenas (Túpac Katari, Bartolina Sisa) con una galería de líderes y su legado.',
    'cultural', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El territorio americano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=2 AND titulo='Geografía: el espacio y el continente americano';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de América y ubicamos Bolivia y los países vecinos. Los estudiantes describen los grandes paisajes del continente (los Andes, el Amazonas, las llanuras). Conversamos cómo la geografía influyó en la historia de los pueblos (dónde se asentaron, qué producían). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos la GEOGRAFÍA como ciencia del espacio y los COMPONENTES del espacio geográfico (naturales y humanos). Conocemos el CONTINENTE AMERICANO: su relieve, climas, hidrografía y regiones, y los PAÍSES de América y su división. Ubicamos a Bolivia en América del Sur y analizamos la RELACIÓN entre la geografía y la historia de los pueblos, usando MAPAS TEMÁTICOS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran mapas temáticos de América (relieve, climas o países) y una ficha de una región del continente. Analizan cómo la geografía influyó en una cultura precolombina (por qué los incas se desarrollaron en los Andes). Presentan la relación entre el territorio y la vida de los pueblos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía de América? ¿Cómo lo aprendí? ¿Cómo influye la geografía en la historia y la vida de los pueblos? ¿Cómo se ubica Bolivia en el continente? Valoramos la geografía para comprender la relación entre los pueblos y su territorio. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la relación entre los pueblos y su territorio y muestra interés por conocer la geografía de América.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el espacio geográfico, la geografía del continente americano y la ubicación de Bolivia en él.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora mapas temáticos de América y analiza la influencia de la geografía en la historia de los pueblos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El territorio americano',
    'Estudio de la geografía de América con mapas temáticos y la relación entre el territorio y la historia de los pueblos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '1°' AND c.trimestre = 2;
