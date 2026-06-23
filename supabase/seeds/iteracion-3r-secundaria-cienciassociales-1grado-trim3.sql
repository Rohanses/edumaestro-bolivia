-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3r — Secundaria · Ciencias Sociales · 1° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 1° Sec: la independencia y el nacimiento de Bolivia, el Estado
--   Plurinacional, los derechos humanos y la ciudadanía, y Bolivia en el
--   mundo y la diversidad cultural.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',3,1,
 'Desarrollamos la conciencia histórica y ciudadana mediante el estudio de la independencia y el nacimiento de Bolivia, el Estado Plurinacional, los derechos humanos y la diversidad cultural, para fortalecer la identidad, la ciudadanía democrática y el compromiso con la comunidad.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en independencia, Estado, DDHH y diversidad. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','1°',3,1,
 'Analizamos el proceso de la independencia y la organización del Estado Plurinacional, y ejercemos los derechos humanos y la ciudadanía valorando la diversidad cultural de Bolivia y el mundo, para asumir un compromiso democrático y descolonizador.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en ciudadanía democrática y compromiso. Verbo: Analizamos y ejercemos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','1°',3,
 'La independencia y el nacimiento de Bolivia',
 'Las causas de la independencia (ideas ilustradas, crisis del imperio español, desigualdades). El Primer Grito Libertario de 1809 (Chuquisaca y La Paz). La guerra de la independencia (1809-1825) y las republiquetas; las heroínas y héroes (Juana Azurduy, Pedro Domingo Murillo). Bolívar y Sucre. La fundación de Bolivia el 6 de agosto de 1825 y la primera Constitución.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',3,
 'El Estado Plurinacional de Bolivia',
 'Bolivia como Estado Plurinacional (CPE 2009, Art. 1): reconocimiento de 36 naciones y pueblos indígena originario campesinos. La Constitución Política del Estado y el proceso constituyente. Los cuatro órganos del Estado (Ejecutivo, Legislativo, Judicial, Electoral). Las autonomías. La democracia intercultural (representativa, directa y comunitaria). Los símbolos del Estado Plurinacional.',
 2, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',3,
 'Derechos humanos y ciudadanía',
 'Los derechos humanos: características (universales, inalienables, indivisibles). Las generaciones de derechos. La Declaración Universal de DDHH (1948) y los derechos en la CPE 2009. Los derechos de la niñez y la adolescencia (CDN). La ciudadanía: derechos y deberes. La participación democrática y la cultura de paz. La equidad de género y la no discriminación.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','1°',3,
 'Bolivia en el mundo y la diversidad cultural',
 'Bolivia en América del Sur y el mundo: fronteras y países vecinos. La integración regional (CAN, MERCOSUR, UNASUR/CELAC, nociones). La diversidad cultural de Bolivia y del mundo: pueblos, lenguas y culturas. La interculturalidad y el respeto a la diversidad. La globalización y sus efectos (nociones). La identidad cultural en un mundo interconectado.',
 6, 6, 'Educación intracultural, intercultural y plurilingüe', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El nacimiento de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='La independencia y el nacimiento de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos sobre qué celebramos el 6 de agosto y el 16 de julio. Mostramos imágenes de los próceres y de Juana Azurduy. Los estudiantes recuperan lo aprendido en primaria y plantean cómo un territorio colonial llegó a ser un país libre. Reflexionan sobre el papel de las mujeres en la independencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos las CAUSAS de la independencia y el PRIMER GRITO LIBERTARIO de 1809 (Chuquisaca y La Paz). Conocemos la GUERRA de la independencia y las REPUBLIQUETAS, las HEROÍNAS y HÉROES (Juana Azurduy, Pedro Domingo Murillo), el papel de BOLÍVAR y SUCRE, y la FUNDACIÓN de Bolivia el 6 de agosto de 1825 y la primera Constitución. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran una línea de tiempo de la independencia (1809-1825) e investigan a un personaje, dando especial relevancia al papel de las mujeres. Preparan un "noticiero histórico" de un hecho clave (el primer grito, una batalla de Azurduy, la firma del Acta). Cada estudiante escribe una reflexión sobre el sentido de la libertad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la independencia y el nacimiento de Bolivia? ¿Cómo lo aprendí? ¿Qué heroína o héroe me inspira y por qué? ¿Cómo honro hoy la libertad conquistada? Valoramos la lucha por la libertad y la patria como un legado que debemos cuidar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la libertad y la independencia como conquistas del pueblo y honra a las heroínas y héroes de la patria.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las causas, el proceso y los protagonistas de la independencia y el significado del 6 de agosto de 1825.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Elabora una línea de tiempo de la independencia e investiga y presenta a un protagonista del proceso.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El nacimiento de Bolivia',
    'Estudio de la independencia con una línea de tiempo, un noticiero histórico y el papel de las heroínas y héroes.',
    'cultural', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Somos un Estado Plurinacional"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='El Estado Plurinacional de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Conversamos: ¿qué significa que Bolivia sea un "Estado Plurinacional"? Mostramos la wiphala junto a la bandera y los símbolos del Estado. Los estudiantes comentan qué autoridades conocen (presidente, gobernador, alcalde) y cómo se eligen. Plantean cómo se organiza nuestro país. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos a Bolivia como ESTADO PLURINACIONAL (CPE 2009): el reconocimiento de 36 naciones y pueblos. Conocemos la CONSTITUCIÓN y el proceso constituyente, los CUATRO ÓRGANOS del Estado (Ejecutivo, Legislativo, Judicial, Electoral), las AUTONOMÍAS y la DEMOCRACIA INTERCULTURAL (representativa, directa y comunitaria), y los símbolos del Estado Plurinacional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes elaboran un esquema de los cuatro órganos del Estado con sus funciones y un cuadro de los tipos de democracia. Investigan qué es una autonomía y cómo participa la ciudadanía. Simulan una "asamblea" para tomar una decisión por democracia directa. Presentan cómo funciona el Estado Plurinacional. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Estado Plurinacional? ¿Cómo lo aprendí? ¿Por qué es importante que se reconozcan las naciones y pueblos? ¿Cómo puedo participar en la democracia? Valoramos el Estado Plurinacional como expresión de la diversidad y la democracia intercultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el Estado Plurinacional, la democracia intercultural y el reconocimiento de las naciones y pueblos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el carácter plurinacional del Estado, la CPE 2009, los cuatro órganos del Estado y la democracia intercultural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Esquematiza los órganos del Estado y los tipos de democracia y participa en una simulación de democracia directa.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Somos un Estado Plurinacional',
    'Estudio del Estado Plurinacional, sus órganos y la democracia intercultural con una simulación de asamblea.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Derechos para todas y todos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='Derechos humanos y ciudadanía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Analizamos casos cotidianos donde se respetan o vulneran derechos (discriminación, falta de acceso a la educación o salud). Los estudiantes identifican qué derecho está en juego en cada caso. Conversamos sobre sus propios derechos y deberes como adolescentes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos los DERECHOS HUMANOS y sus características (universales, inalienables, indivisibles) y las GENERACIONES de derechos. Conocemos la DECLARACIÓN UNIVERSAL de DDHH (1948) y los derechos en la CPE 2009, los DERECHOS de la NIÑEZ y ADOLESCENCIA (CDN), la CIUDADANÍA (derechos y deberes), la participación democrática, la cultura de paz, la equidad de género y la no discriminación. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un derecho humano y elaboran una campaña de difusión (afiche, dramatización, mensaje). Analizan un caso de vulneración y proponen cómo defenderlo y a qué instituciones acudir. Cada estudiante redacta su "carta de derechos y deberes" como ciudadano y estudiante. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los derechos humanos y la ciudadanía? ¿Cómo lo aprendí? ¿Cómo ejerzo mis derechos y cumplo mis deberes? ¿Qué hago ante una injusticia o discriminación? Valoramos los derechos humanos y la ciudadanía activa como base de la convivencia democrática. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora y respeta los derechos humanos, ejerce la ciudadanía activa y rechaza la discriminación en todas sus formas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los derechos humanos y sus características, los derechos de la niñez y la ciudadanía con sus derechos y deberes.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un derecho humano, crea una campaña de difusión y propone cómo defender los derechos ante una vulneración.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Derechos para todas y todos',
    'Estudio de los derechos humanos y la ciudadanía con una campaña de difusión y el análisis de casos de vulneración.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia en el mundo diverso"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°'
      AND trimestre=3 AND titulo='Bolivia en el mundo y la diversidad cultural';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Ubicamos a Bolivia y sus vecinos en el mapa de Sudamérica. Los estudiantes conversan sobre qué compartimos con otros países (comidas, música, idioma) y qué nos hace únicos. Analizamos productos y noticias que muestran cómo el mundo está interconectado (globalización). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Estudiamos a BOLIVIA en América del Sur y el mundo: fronteras y países vecinos. Conocemos la INTEGRACIÓN regional (CAN, MERCOSUR, UNASUR/CELAC, nociones). Analizamos la DIVERSIDAD CULTURAL de Bolivia y del mundo (pueblos, lenguas, culturas), la INTERCULTURALIDAD y el respeto, y la GLOBALIZACIÓN y sus efectos, y la identidad cultural en un mundo interconectado. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan un país vecino o un organismo de integración y lo presentan. Elaboran un mural de la diversidad cultural (de Bolivia y del mundo) destacando la interculturalidad. Debaten sobre las ventajas y los riesgos de la globalización para nuestra identidad cultural. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos cerrando el año: ¿Qué aprendí sobre Bolivia en el mundo y la diversidad cultural? ¿Cómo lo aprendí? ¿Cómo cuido mi identidad cultural en un mundo globalizado? ¿Por qué es valiosa la integración y el respeto a la diversidad? Valoramos nuestra identidad plurinacional y la convivencia intercultural en el mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la identidad plurinacional, la integración regional y el respeto a la diversidad cultural en un mundo interconectado.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la ubicación de Bolivia en el mundo, la integración regional, la diversidad cultural y la globalización.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga un país vecino u organismo de integración y debate sobre la globalización y la identidad cultural.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el mundo diverso',
    'Estudio de Bolivia en el mundo, la integración regional y la diversidad cultural con un debate sobre la globalización.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 1° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '1°' AND c.trimestre = 3;
