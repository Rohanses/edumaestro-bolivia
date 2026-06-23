-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ch — Secundaria · Química · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 (química orgánica) → la BIOQUÍMICA y los
--   MATERIALES: las biomoléculas, las enzimas y el metabolismo, los polímeros
--   y los materiales, y la química, la salud y los medicamentos.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','5°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las biomoléculas, las enzimas y el metabolismo, los polímeros y los materiales y la química de los medicamentos, a través de la investigación, para comprender la química de la vida y los materiales y su aplicación en la salud y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en bioquímica, materiales y química de la salud. Verbo: Desarrollamos.'),
('Secundaria','Química','5°',2,1,
 'Investigamos la estructura y la función de las biomoléculas, las enzimas y el metabolismo, los polímeros y los medicamentos, mediante experimentos, para relacionar la química con la vida, la salud, los materiales y el cuidado del ambiente.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y aplicación a la salud y los materiales. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','5°',2,
 'Las biomoléculas',
 'La bioquímica y las biomoléculas. Los carbohidratos (monosacáridos, disacáridos, polisacáridos): estructura y función. Los lípidos (grasas, aceites, fosfolípidos): estructura y función. Las proteínas: los aminoácidos, el enlace peptídico y los niveles de estructura (primaria a cuaternaria). Los ácidos nucleicos (ADN y ARN): estructura y función. La relación entre la estructura química y la función biológica de cada biomolécula.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',2,
 'Las enzimas y el metabolismo',
 'Las enzimas como catalizadores biológicos: su naturaleza proteica, el sitio activo y el modelo de acción. Los factores que afectan la actividad enzimática (temperatura, pH). El metabolismo: el anabolismo y el catabolismo. Las rutas metabólicas (la glucólisis, la respiración celular, la fotosíntesis a nivel químico, nociones). El ATP y la energía. La bioquímica de la nutrición. La importancia de las enzimas en la vida, la salud y la industria (fermentación, biotecnología).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','5°',2,
 'Los polímeros y los materiales',
 'Los polímeros: monómeros, polimerización (por adición y condensación) y macromoléculas. Los polímeros naturales (celulosa, almidón, caucho, proteínas) y sintéticos (plásticos, fibras, resinas). Las propiedades y los usos de los polímeros. Los nuevos materiales (biomateriales, materiales inteligentes, nanomateriales, nociones). El problema de los plásticos y los residuos. Los polímeros biodegradables y el reciclaje. La química de los materiales y la sostenibilidad.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','5°',2,
 'La química, la salud y los medicamentos',
 'La química farmacéutica y los medicamentos. El principio activo y el mecanismo de acción (noción). Los grupos de medicamentos (analgésicos, antibióticos, antiinflamatorios). El desarrollo de un medicamento y los ensayos clínicos. El uso racional de los medicamentos y los riesgos de la automedicación. La resistencia a los antibióticos. Las plantas medicinales y la fitoquímica de Bolivia. La química al servicio de la salud con responsabilidad.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las moléculas de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='Las biomoléculas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Hacemos pruebas en alimentos (almidón con yodo, proteínas, grasas) y conversamos sobre cómo unas pocas clases de moléculas forman toda la vida. Los estudiantes relacionan la química orgánica con la biología. Recuperan las biomoléculas de 3°-4° y las profundizan en su estructura química y su función biológica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las BIOMOLÉCULAS y su estructura química: los CARBOHIDRATOS (mono, di, polisacáridos), los LÍPIDOS (grasas, aceites, fosfolípidos), las PROTEÍNAS (AMINOÁCIDOS, enlace PEPTÍDICO, niveles de ESTRUCTURA primaria a cuaternaria) y los ÁCIDOS NUCLEICOS (ADN, ARN). Analizamos la relación entre la ESTRUCTURA química y la FUNCIÓN biológica de cada biomolécula. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes elaboran un cuadro o modelo de las biomoléculas (estructura, función, ejemplos, alimentos) y realizan pruebas de identificación en alimentos. Analizan la composición bioquímica de un alimento nativo de Bolivia y relacionan la estructura de una biomolécula con su función, presentando sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las biomoléculas? ¿Cómo lo aprendí? ¿Cómo la estructura química de una molécula define su función en la vida? ¿Por qué pocas clases de moléculas forman toda la vida? ¿Cómo se relaciona con mi alimentación? Valoramos la química de la vida con asombro y como base del cuidado de la salud. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra asombro ante la química de la vida y la valora como base del cuidado de la salud y la alimentación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la estructura química y la función de los carbohidratos, lípidos, proteínas y ácidos nucleicos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Identifica biomoléculas en alimentos y relaciona la estructura química de una biomolécula con su función biológica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las moléculas de la vida',
    'Estudio de las biomoléculas (estructura y función) con pruebas en alimentos y el análisis de un alimento nativo de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las enzimas y el metabolismo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='Las enzimas y el metabolismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos cómo la saliva descompone el almidón o cómo la levadura fermenta, y cómo el calor o el ácido "estropean" estas reacciones. Los estudiantes descubren que unas moléculas aceleran las reacciones de la vida: las enzimas. Recuperan la cinética y los catalizadores de 4° y la respiración celular y profundizan en las enzimas y el metabolismo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos las ENZIMAS como CATALIZADORES BIOLÓGICOS (naturaleza proteica, SITIO ACTIVO, modelo de acción) y los FACTORES que afectan su actividad (temperatura, pH). Estudiamos el METABOLISMO (ANABOLISMO y CATABOLISMO), las RUTAS metabólicas (glucólisis, respiración celular, fotosíntesis a nivel químico), el ATP y la energía, la bioquímica de la NUTRICIÓN y la importancia de las enzimas en la salud y la industria. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan una experiencia sobre la actividad enzimática (la acción de la catalasa en el peróxido, o la digestión del almidón por la saliva) variando un factor (temperatura, pH) y la interpretan. Elaboran un esquema de una ruta metabólica o de la acción enzimática y lo presentan relacionándolo con la nutrición y la fermentación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las enzimas y el metabolismo? ¿Cómo lo aprendí? ¿Cómo aceleran las enzimas las reacciones de la vida? ¿Por qué la temperatura y el pH las afectan? ¿Cómo se relaciona con mi alimentación y la fermentación? Valoramos la bioquímica para comprender y cuidar los procesos de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor experimental y valora la bioquímica para comprender y cuidar los procesos de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende las enzimas como catalizadores, los factores de su actividad, el metabolismo y las rutas metabólicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza una experiencia sobre la actividad enzimática y esquematiza una ruta metabólica o la acción enzimática.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las enzimas y el metabolismo',
    'Estudio de las enzimas y el metabolismo con una experiencia de actividad enzimática y el esquema de una ruta metabólica.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Polímeros y materiales del futuro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='Los polímeros y los materiales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Clasificamos objetos según su material (plásticos, fibras, naturales) y hablamos de nuevos materiales (biomateriales, nanomateriales) y del problema de los residuos plásticos. Los estudiantes reconocen las macromoléculas. Recuperan los polímeros de 3° y los profundizan con la polimerización y los nuevos materiales sostenibles. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos los POLÍMEROS: MONÓMEROS, POLIMERIZACIÓN (por ADICIÓN y CONDENSACIÓN) y MACROMOLÉCULAS. Distinguimos los polímeros NATURALES (celulosa, almidón, caucho, proteínas) y SINTÉTICOS (plásticos, fibras, resinas), sus propiedades y usos, los NUEVOS MATERIALES (biomateriales, materiales inteligentes, NANOMATERIALES), el problema de los plásticos y las ALTERNATIVAS (biodegradables, reciclaje) y la sostenibilidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes clasifican polímeros según su tipo y polimerización, y elaboran o documentan un bioplástico (a partir de almidón). Investigan un nuevo material (un biomaterial, un nanomaterial, un plástico biodegradable) y su aplicación, y proponen alternativas sostenibles a los plásticos para su comunidad, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los polímeros y los materiales? ¿Cómo lo aprendí? ¿Cómo se forman las macromoléculas? ¿Qué nuevos materiales transforman la tecnología? ¿Cómo reduzco el impacto de los plásticos? Valoramos la química de los materiales con responsabilidad ambiental y compromiso con la sostenibilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume la responsabilidad ambiental ante los plásticos y valora la química de los materiales sostenibles.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los polímeros, la polimerización, los polímeros naturales y sintéticos y los nuevos materiales.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica polímeros, elabora un bioplástico e investiga un nuevo material proponiendo alternativas sostenibles.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Polímeros y materiales del futuro',
    'Estudio de los polímeros y los nuevos materiales con un bioplástico y propuestas de materiales sostenibles.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La química de la salud: los medicamentos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°'
      AND trimestre=2 AND titulo='La química, la salud y los medicamentos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Revisamos prospectos de medicamentos comunes (su principio activo, dosis, advertencias) y hablamos de las plantas medicinales de Bolivia. Los estudiantes reflexionan sobre los riesgos de la automedicación. Recuperan la química y la salud de 3° y profundizan en la química farmacéutica y el uso racional de los medicamentos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la QUÍMICA FARMACÉUTICA y los MEDICAMENTOS: el PRINCIPIO ACTIVO y el mecanismo de acción, los GRUPOS de medicamentos (analgésicos, ANTIBIÓTICOS, antiinflamatorios), el DESARROLLO de un medicamento y los ENSAYOS CLÍNICOS, el USO RACIONAL y los riesgos de la AUTOMEDICACIÓN, la RESISTENCIA a los antibióticos y las PLANTAS MEDICINALES y la fitoquímica de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes investigan un medicamento (su principio activo, su grupo, su uso correcto) o una planta medicinal de Bolivia y sus compuestos activos. Elaboran una campaña de uso racional de los medicamentos y de prevención de la automedicación y la resistencia a los antibióticos, que difunden en la comunidad educativa. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química de los medicamentos? ¿Cómo lo aprendí? ¿Por qué es peligrosa la automedicación? ¿Por qué no debo abusar de los antibióticos? ¿Qué valor tienen las plantas medicinales? Valoramos la química al servicio de la salud con un uso responsable de los medicamentos y el respeto a los saberes medicinales de los pueblos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Asume el uso responsable de los medicamentos, rechaza la automedicación y valora los saberes medicinales de los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la química farmacéutica, el principio activo, los grupos de medicamentos, el uso racional y la fitoquímica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Investiga un medicamento o una planta medicinal y elabora una campaña de uso racional de los medicamentos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La química de la salud: los medicamentos',
    'Estudio de la química farmacéutica con la investigación de un medicamento o planta medicinal y una campaña de uso racional.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '5°' AND c.trimestre = 2;
