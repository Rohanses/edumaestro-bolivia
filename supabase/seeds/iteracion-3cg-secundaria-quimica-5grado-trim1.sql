-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cg — Secundaria · Química · 5° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la QUÍMICA ORGÁNICA en profundidad: el carbono
--   y la isomería, los hidrocarburos y la nomenclatura IUPAC, las funciones
--   oxigenadas y las funciones nitrogenadas y las reacciones orgánicas.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','5°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio del carbono y la isomería, los hidrocarburos y su nomenclatura, las funciones oxigenadas y nitrogenadas y las reacciones orgánicas, a través de la experimentación, para comprender la química del carbono y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en química orgánica, isomería y funciones. Verbo: Desarrollamos.'),
('Secundaria','Química','5°',1,1,
 'Investigamos la estructura y la isomería del carbono, la nomenclatura de los hidrocarburos y las funciones orgánicas y sus reacciones, mediante el estudio de fórmulas y experimentos, para relacionar la química orgánica con los combustibles, los materiales y la vida.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación productiva. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','5°',1,
 'El carbono y la isomería',
 'El átomo de carbono: la hibridación (sp³, sp², sp) y los tipos de enlace (simple, doble, triple). Las cadenas carbonadas y la representación de las moléculas orgánicas (fórmulas). El concepto de isomería: la isomería estructural (de cadena, de posición, de función) y la estereoisomería (geométrica cis-trans y óptica, nociones). La importancia de la isomería en las propiedades de los compuestos y en la vida (moléculas biológicas).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',1,
 'Los hidrocarburos y la nomenclatura IUPAC',
 'Los hidrocarburos alifáticos: alcanos, alquenos y alquinos. Los hidrocarburos cíclicos y los aromáticos (el benceno). La nomenclatura IUPAC sistemática de los hidrocarburos. Las propiedades físicas y químicas. Las reacciones de los hidrocarburos (combustión, sustitución, adición). El petróleo, el gas natural y sus derivados; los hidrocarburos de Bolivia. La importancia de los hidrocarburos como combustibles y materias primas.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','5°',1,
 'Las funciones orgánicas oxigenadas',
 'Las funciones orgánicas con oxígeno: alcoholes, fenoles, éteres, aldehídos, cetonas, ácidos carboxílicos y ésteres. El grupo funcional, la nomenclatura IUPAC y las propiedades de cada función. Las reacciones características (oxidación, esterificación). El reconocimiento de estas funciones en sustancias cotidianas (alcohol, vinagre, aromas, azúcares). La importancia de las funciones oxigenadas en la industria, los alimentos y la vida.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',1,
 'Las funciones nitrogenadas y las reacciones orgánicas',
 'Las funciones orgánicas con nitrógeno: aminas, amidas y nitrilos (nociones), y los aminoácidos. El grupo funcional, la nomenclatura y las propiedades. Los principales tipos de reacciones orgánicas: sustitución, adición, eliminación, oxidación-reducción y condensación. Los mecanismos de reacción (noción). La síntesis orgánica y su importancia (fármacos, colorantes). La química orgánica al servicio de la producción y la salud.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El carbono y la isomería"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='El carbono y la isomería';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Construimos con modelos dos moléculas con la misma fórmula pero distinta estructura y vemos que son sustancias diferentes. Los estudiantes se sorprenden de que el mismo "conteo" de átomos dé compuestos distintos. Recuperan el carbono y la química orgánica de 3°-4° y descubren la hibridación y la isomería. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el átomo de CARBONO: la HIBRIDACIÓN (sp³, sp², sp) y los tipos de ENLACE, las CADENAS carbonadas y las FÓRMULAS. Estudiamos la ISOMERÍA: ESTRUCTURAL (de cadena, posición, función) y la ESTEREOISOMERÍA (geométrica cis-trans y ÓPTICA), y su importancia en las PROPIEDADES de los compuestos y en las moléculas biológicas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes representan moléculas orgánicas con sus fórmulas y construyen modelos de isómeros estructurales de un compuesto, identificando sus diferencias. Investigan un caso real donde la isomería importa (un fármaco, un aroma, una molécula biológica) y explican por qué, presentando sus modelos y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el carbono y la isomería? ¿Cómo lo aprendí? ¿Por qué la misma fórmula puede dar sustancias distintas? ¿Por qué importa la isomería en la vida y los fármacos? ¿Qué me sorprendió? Valoramos la riqueza y la precisión de la química del carbono como base de la diversidad de la materia y la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y asombro ante la química del carbono y valora la precisión de la estructura molecular en la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la hibridación del carbono, las fórmulas y la isomería estructural y la estereoisomería.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Representa moléculas orgánicas, construye isómeros e investiga un caso real donde la isomería es determinante.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El carbono y la isomería',
    'Estudio del carbono, la hibridación y la isomería con modelos de isómeros y un caso real donde la isomería es clave.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Hidrocarburos: nombrar el mundo del carbono"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='Los hidrocarburos y la nomenclatura IUPAC';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de los combustibles y derivados del petróleo y el gas que usamos, y de cómo se nombran químicamente. Los estudiantes ven la necesidad de un sistema universal de nombres. Recuperan los hidrocarburos de 3° y los profundizan con la nomenclatura IUPAC sistemática y los hidrocarburos aromáticos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los HIDROCARBUROS ALIFÁTICOS (ALCANOS, ALQUENOS, ALQUINOS), los CÍCLICOS y los AROMÁTICOS (el BENCENO), la NOMENCLATURA IUPAC sistemática, las propiedades físicas y químicas y las REACCIONES (combustión, sustitución, adición). Destacamos el PETRÓLEO, el GAS NATURAL y sus derivados y los hidrocarburos de BOLIVIA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes nombran hidrocarburos con la nomenclatura IUPAC (incluyendo ramificados) y, a la inversa, escriben fórmulas a partir del nombre. Clasifican reacciones de hidrocarburos e investigan la importancia del gas natural de Bolivia y su industrialización, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los hidrocarburos y la nomenclatura IUPAC? ¿Cómo lo aprendí? ¿Por qué es importante un sistema universal de nombres en química? ¿Por qué es estratégico el gas de Bolivia? ¿Qué impacto ambiental tienen los combustibles? Valoramos el lenguaje universal de la química y los recursos hidrocarburíferos de Bolivia con responsabilidad ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el lenguaje universal de la química y los recursos hidrocarburíferos de Bolivia con responsabilidad ambiental.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los hidrocarburos alifáticos, cíclicos y aromáticos, la nomenclatura IUPAC y sus reacciones.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Nombra y formula hidrocarburos con la nomenclatura IUPAC y clasifica sus reacciones.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Hidrocarburos: nombrar el mundo del carbono',
    'Estudio de los hidrocarburos y la nomenclatura IUPAC con la formulación sistemática y la importancia del gas de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Las funciones oxigenadas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='Las funciones orgánicas oxigenadas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Identificamos sustancias cotidianas: el alcohol, el vinagre (ácido), el aroma de una fruta (éster), el azúcar. Los estudiantes notan que cada una tiene un grupo de átomos característico. Recuperan los grupos funcionales de 3° y los profundizan con las funciones oxigenadas, su nomenclatura IUPAC y sus reacciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las FUNCIONES OXIGENADAS: ALCOHOLES, fenoles, ÉTERES, ALDEHÍDOS, CETONAS, ÁCIDOS CARBOXÍLICOS y ÉSTERES, con su GRUPO FUNCIONAL, su NOMENCLATURA IUPAC y sus propiedades. Estudiamos las REACCIONES características (OXIDACIÓN, ESTERIFICACIÓN) y el reconocimiento de estas funciones en sustancias cotidianas, con su importancia en la industria, los alimentos y la vida. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican y nombran funciones oxigenadas en fórmulas y en sustancias cotidianas, y realizan o documentan una reacción (la esterificación para obtener un aroma, la oxidación de un alcohol). Elaboran una tabla de las funciones oxigenadas con ejemplos y usos, y la presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones oxigenadas? ¿Cómo lo aprendí? ¿Por qué el grupo funcional define las propiedades? ¿Qué funciones reconozco en mi vida diaria? ¿Cómo se forma un aroma o un ácido? Valoramos la química orgánica para comprender las sustancias que usamos y consumimos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y curiosidad científica y valora la química orgánica para comprender las sustancias de la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las funciones orgánicas oxigenadas, su nomenclatura IUPAC, sus propiedades y sus reacciones características.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica y nombra funciones oxigenadas y realiza o documenta una reacción característica (esterificación, oxidación).',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las funciones oxigenadas',
    'Estudio de las funciones orgánicas oxigenadas con su nomenclatura IUPAC y una reacción de esterificación u oxidación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Funciones nitrogenadas y reacciones orgánicas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=1 AND titulo='Las funciones nitrogenadas y las reacciones orgánicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de las proteínas (formadas por aminoácidos con nitrógeno) y de medicamentos y colorantes. Los estudiantes ven que el nitrógeno está en moléculas clave para la vida y la industria. Recuperan las funciones oxigenadas y completan con las funciones nitrogenadas y los grandes tipos de reacciones orgánicas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las FUNCIONES NITROGENADAS: AMINAS, AMIDAS y nitrilos y los AMINOÁCIDOS, con su grupo funcional, nomenclatura y propiedades. Estudiamos los principales TIPOS DE REACCIONES orgánicas (SUSTITUCIÓN, ADICIÓN, ELIMINACIÓN, oxidación-reducción, CONDENSACIÓN), los MECANISMOS de reacción y la SÍNTESIS ORGÁNICA y su importancia (fármacos, colorantes). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican funciones nitrogenadas (incluido el grupo amino de los aminoácidos) y clasifican reacciones orgánicas dadas según su tipo. Investigan la síntesis de un producto orgánico de importancia (un fármaco, un colorante, un jabón) y explican las reacciones implicadas, presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las funciones nitrogenadas y las reacciones orgánicas? ¿Cómo lo aprendí? ¿Por qué el nitrógeno es clave en las proteínas y los fármacos? ¿Cómo se sintetizan los compuestos orgánicos? Valoramos la química orgánica como base de la síntesis de medicamentos, materiales y moléculas de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor científico y valora la química orgánica como base de la síntesis de medicamentos, materiales y moléculas de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las funciones nitrogenadas, los aminoácidos y los principales tipos de reacciones orgánicas y la síntesis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica funciones nitrogenadas, clasifica reacciones orgánicas e investiga la síntesis de un producto orgánico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Funciones nitrogenadas y reacciones orgánicas',
    'Estudio de las funciones nitrogenadas y los tipos de reacciones orgánicas con la investigación de la síntesis de un producto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '5°' AND c.trimestre = 1;
