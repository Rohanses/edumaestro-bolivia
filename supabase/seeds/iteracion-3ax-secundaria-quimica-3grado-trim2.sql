-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ax — Secundaria · Química · 3° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec T1 (reacciones, redox, ácido-base) → la QUÍMICA
--   DEL CARBONO: el carbono y la química orgánica, los hidrocarburos, los
--   grupos funcionales y los polímeros.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','3°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del carbono y la química orgánica, los hidrocarburos, los grupos funcionales y los polímeros, a través de la experimentación, para comprender los compuestos del carbono y su aplicación en la vida, la industria y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en química orgánica, hidrocarburos y polímeros. Verbo: Desarrollamos.'),
('Secundaria','Química','3°',2,1,
 'Investigamos las propiedades del carbono, los hidrocarburos y los grupos funcionales orgánicos y los polímeros, mediante el estudio de fórmulas y experimentos, para relacionar la química orgánica con los combustibles, los materiales y el cuidado del ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación a combustibles y materiales. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','3°',2,
 'El carbono y la química orgánica',
 'La química orgánica como la química de los compuestos del carbono. Las propiedades del átomo de carbono: la tetravalencia y la capacidad de formar cadenas (lineales, ramificadas y cíclicas) y enlaces simples, dobles y triples. Las fórmulas en química orgánica (molecular, semidesarrollada, desarrollada). La gran cantidad y diversidad de compuestos orgánicos. La importancia del carbono para la vida y los materiales.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',2,
 'Los hidrocarburos',
 'Los hidrocarburos: compuestos de carbono e hidrógeno. Los alcanos (enlaces simples), alquenos (un doble enlace) y alquinos (un triple enlace): características, nomenclatura básica y fórmulas. Las propiedades y los usos de los hidrocarburos. El petróleo y el gas natural: origen, composición, refinación y derivados. Los hidrocarburos en Bolivia (gas natural) y su importancia económica. La combustión y el impacto ambiental.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','3°',2,
 'Los grupos funcionales orgánicos',
 'El grupo funcional como el rasgo que define las propiedades de un compuesto orgánico. Las principales funciones: alcoholes, aldehídos y cetonas, ácidos carboxílicos, ésteres, éteres y aminas (introducción, nomenclatura y ejemplos cotidianos). El reconocimiento de grupos funcionales en sustancias de la vida diaria (alcohol, vinagre, aromas, jabones). La relación entre la estructura y las propiedades de los compuestos orgánicos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','3°',2,
 'Los polímeros y la química orgánica en la vida',
 'Los polímeros: grandes moléculas formadas por la unión de unidades repetidas (monómeros). Los polímeros naturales (almidón, celulosa, proteínas, caucho) y sintéticos (plásticos, fibras, PVC). La polimerización (noción). Los usos de los polímeros y los plásticos. El problema de los plásticos y los residuos. Las alternativas: biodegradables, reciclaje. La química orgánica al servicio de la vida con responsabilidad ambiental.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El carbono: el átomo de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='El carbono y la química orgánica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos una lista de cosas hechas de compuestos de carbono: alimentos, combustibles, plásticos, telas, medicamentos, nuestro propio cuerpo. Los estudiantes se asombran de cuánto del mundo está hecho de carbono. Recuperan el enlace covalente de 2° y descubren por qué el carbono forma tantos compuestos: la química orgánica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA ORGÁNICA (la química de los compuestos del CARBONO) y las propiedades del átomo de carbono: la TETRAVALENCIA y la capacidad de formar CADENAS (lineales, ramificadas, cíclicas) y enlaces SIMPLES, DOBLES y TRIPLES. Estudiamos las FÓRMULAS orgánicas (molecular, semidesarrollada, desarrollada) y explicamos la enorme diversidad de los compuestos del carbono. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes representan, con modelos o dibujos, distintas cadenas de carbono y escriben sus fórmulas en las tres formas. Construyen modelos moleculares de compuestos sencillos mostrando la tetravalencia del carbono y los distintos enlaces, y presentan sus modelos explicando por qué el carbono origina tantos compuestos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el carbono y la química orgánica? ¿Cómo lo aprendí? ¿Por qué el carbono forma tantos compuestos distintos? ¿Cuánto de mi vida diaria está hecho de carbono? ¿Por qué se llama "la química de la vida"? Valoramos la química orgánica para comprender los materiales y la vida misma. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra asombro y rigor ante la diversidad de la materia y valora la química orgánica para comprender los materiales y la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las propiedades del carbono (tetravalencia, cadenas, tipos de enlace) y las fórmulas de los compuestos orgánicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Representa cadenas de carbono, escribe fórmulas orgánicas y construye modelos moleculares de compuestos sencillos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El carbono: el átomo de la vida',
    'Estudio del carbono y la química orgánica con la representación de cadenas y modelos moleculares de compuestos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Los hidrocarburos: energía del carbono"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='Los hidrocarburos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos del gas de la cocina, la gasolina, el diésel y el GLP: ¿de dónde vienen y qué tienen en común? Los estudiantes reconocen que son combustibles derivados del petróleo y el gas. Recuperan el carbono y sus enlaces y descubren los hidrocarburos, base de los combustibles y de la economía del gas en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los HIDROCARBUROS (carbono e hidrógeno): los ALCANOS (enlaces simples), ALQUENOS (un doble enlace) y ALQUINOS (un triple enlace), con su nomenclatura básica y sus fórmulas. Estudiamos sus propiedades y usos, el PETRÓLEO y el GAS NATURAL (origen, refinación y derivados), los hidrocarburos en BOLIVIA y su importancia económica, y la COMBUSTIÓN y su impacto ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes escriben y nombran fórmulas de alcanos, alquenos y alquinos sencillos y los clasifican. Elaboran un esquema de la refinación del petróleo y sus derivados (gasolina, diésel, GLP, asfalto) e investigan la importancia del gas natural para Bolivia, presentando sus trabajos con una reflexión sobre el impacto ambiental de la combustión. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los hidrocarburos? ¿Cómo lo aprendí? ¿Por qué el gas y el petróleo son tan importantes para Bolivia? ¿Qué impacto ambiental tiene quemarlos? ¿Por qué conviene industrializarlos y diversificar la energía? Valoramos los recursos hidrocarburíferos de Bolivia y la responsabilidad ambiental en su uso. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora los recursos hidrocarburíferos de Bolivia y asume la responsabilidad ambiental en el uso de los combustibles.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los hidrocarburos (alcanos, alquenos, alquinos), su nomenclatura básica y el petróleo y el gas natural.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Nombra y formula hidrocarburos sencillos y elabora un esquema de la refinación del petróleo y los derivados.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los hidrocarburos: energía del carbono',
    'Estudio de los hidrocarburos, el petróleo y el gas con su nomenclatura y la importancia del gas natural para Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Los grupos funcionales orgánicos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='Los grupos funcionales orgánicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Identificamos sustancias cotidianas: el alcohol de la farmacia, el ácido del vinagre, el aroma de una fruta (éster), el jabón. Los estudiantes notan que cada una tiene propiedades distintas (olor, sabor, función). Recuperan la química orgánica y descubren que un "grupo funcional" determina las propiedades de cada compuesto. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el GRUPO FUNCIONAL como el rasgo que define las propiedades de un compuesto orgánico, y las principales funciones: ALCOHOLES, ALDEHÍDOS y CETONAS, ÁCIDOS CARBOXÍLICOS, ÉSTERES, ÉTERES y AMINAS, con su nomenclatura básica y ejemplos cotidianos. Aprendemos a RECONOCER grupos funcionales en sustancias de la vida diaria y relacionamos la estructura con las propiedades. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes identifican el grupo funcional de varias fórmulas y de sustancias cotidianas (alcohol, vinagre, un aroma, un jabón) y los clasifican. Elaboran una "tabla de grupos funcionales" con la fórmula del grupo, un ejemplo cotidiano y su uso, y la presentan relacionando la estructura química con las propiedades observadas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los grupos funcionales? ¿Cómo lo aprendí? ¿Por qué un pequeño grupo de átomos define las propiedades de toda la molécula? ¿Qué grupos funcionales reconozco en mi vida diaria? ¿Cómo se relaciona la estructura con las propiedades? Valoramos la química orgánica para comprender las sustancias que usamos cada día. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y curiosidad científica y valora la química orgánica para comprender las sustancias de la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los principales grupos funcionales orgánicos, su nomenclatura básica y la relación entre estructura y propiedades.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica y clasifica grupos funcionales en fórmulas y sustancias cotidianas y los relaciona con sus propiedades.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los grupos funcionales orgánicos',
    'Estudio de los grupos funcionales orgánicos con su identificación en sustancias cotidianas y una tabla de funciones.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Polímeros: de la naturaleza al plástico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='3°'
      AND trimestre=2 AND titulo='Los polímeros y la química orgánica en la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos objetos de plástico, telas sintéticas, una bolsa, y también el almidón de la papa y la celulosa del papel. Los estudiantes notan que muchos materiales son grandes moléculas repetidas. Recuperan los grupos funcionales y descubren los polímeros, naturales y sintéticos, y el problema ambiental de los plásticos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los POLÍMEROS: grandes moléculas formadas por unidades repetidas (MONÓMEROS). Distinguimos los polímeros NATURALES (almidón, celulosa, proteínas, caucho) y SINTÉTICOS (plásticos, fibras, PVC) y la POLIMERIZACIÓN. Estudiamos los usos de los plásticos, el PROBLEMA de los plásticos y los residuos, y las ALTERNATIVAS (biodegradables, reciclaje), con responsabilidad ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican objetos según el tipo de polímero (natural o sintético) y elaboran o documentan un bioplástico sencillo (a partir de almidón). Investigan el problema de los plásticos en su comunidad y proponen una campaña de reducción y reciclaje (las 3R), que presentan con compromiso ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los polímeros? ¿Cómo lo aprendí? ¿Por qué los plásticos son tan útiles pero tan problemáticos? ¿Qué alternativas hay (biodegradables, reciclaje)? ¿Cómo reduzco mi consumo de plásticos? Valoramos la química orgánica al servicio de la vida con responsabilidad ambiental y compromiso con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el consumo responsable de plásticos y el compromiso con el reciclaje y el cuidado de la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los polímeros naturales y sintéticos, la polimerización y el problema ambiental de los plásticos y sus alternativas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica polímeros, elabora o documenta un bioplástico y propone una campaña de reducción y reciclaje de plásticos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Polímeros: de la naturaleza al plástico',
    'Estudio de los polímeros naturales y sintéticos con un bioplástico y una campaña de reducción y reciclaje de plásticos.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 3° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '3°' AND c.trimestre = 2;
