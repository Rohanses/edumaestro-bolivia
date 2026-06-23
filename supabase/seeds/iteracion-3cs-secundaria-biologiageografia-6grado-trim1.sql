-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cs — Secundaria · Biología-Geografía · 6° · Trimestre 1
-- MONO-ÁREA (área integrada). Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec → la GENÉTICA y la HERENCIA: el ADN y el código
--   genético, las leyes de Mendel, la genética humana y las enfermedades
--   hereditarias, y las mutaciones y la variabilidad. (Año de culminación.)
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','6°',1,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio del ADN y el código genético, las leyes de la herencia, la genética humana y las mutaciones, a través de la investigación, para comprender la base molecular de la herencia y valorar la diversidad genética y la salud.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en ADN, genética mendeliana y humana. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','6°',1,1,
 'Investigamos la base molecular de la herencia, las leyes de Mendel, la genética humana y la variabilidad genética, mediante el análisis de casos y problemas, para comprender cómo se transmite la vida y asumir el cuidado de la salud y el respeto a la diversidad.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en la transmisión de la vida y la diversidad. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','6°',1,
 'El ADN y el código genético',
 'La base molecular de la herencia. La estructura del ADN (la doble hélice, los nucleótidos, las bases nitrogenadas). La replicación del ADN. El gen y el cromosoma. El código genético y la síntesis de proteínas (transcripción y traducción). La expresión génica. La relación entre el ADN, los genes, las proteínas y los caracteres. El genoma y el Proyecto Genoma Humano. La importancia del ADN como molécula de la vida y la información genética.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',1,
 'Las leyes de Mendel y la herencia',
 'Gregor Mendel y los fundamentos de la genética. Los conceptos básicos: gen, alelo, genotipo, fenotipo, homocigoto, heterocigoto, dominante y recesivo. La primera y la segunda ley de Mendel. Los cruces monohíbridos y dihíbridos y el cuadro de Punnett. Las proporciones genéticas. La herencia y la probabilidad. La resolución de problemas de genética mendeliana. La aplicación de las leyes de la herencia en la agricultura, la ganadería y la comprensión de la vida.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','6°',1,
 'La genética humana y la salud',
 'La genética humana y la herencia de los caracteres. La herencia ligada al sexo y los cromosomas sexuales. Los grupos sanguíneos y la herencia (alelos múltiples). Las enfermedades genéticas y hereditarias (nociones). El árbol genealógico y el asesoramiento genético. La predisposición genética y la interacción con el ambiente. La ética de la genética. La importancia de la genética para la salud, la prevención y la comprensión de la diversidad humana.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',1,
 'Las mutaciones y la variabilidad genética',
 'La variabilidad genética y su origen. Las mutaciones: génicas, cromosómicas y genómicas. Las causas de las mutaciones (agentes mutágenos). Los efectos de las mutaciones (neutras, perjudiciales, beneficiosas). La recombinación genética y la reproducción sexual como fuente de variabilidad. La relación entre la variabilidad, la adaptación y la evolución. La importancia de la variabilidad genética para la supervivencia de las especies y la biodiversidad.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La molécula de la vida: el ADN"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='El ADN y el código genético';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Nos preguntamos cómo cabe en una célula la información que nos hace ser como somos. Extraemos ADN de una fruta con materiales caseros y lo observamos. Los estudiantes se maravillan ante la molécula de la herencia. Recuperan la célula y la reproducción de 4°-5° y descubren el ADN y el código genético. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ESTRUCTURA del ADN (DOBLE HÉLICE, NUCLEÓTIDOS, BASES nitrogenadas), la REPLICACIÓN, el GEN y el CROMOSOMA, el CÓDIGO GENÉTICO y la SÍNTESIS DE PROTEÍNAS (TRANSCRIPCIÓN y TRADUCCIÓN), la EXPRESIÓN GÉNICA, la relación ADN-genes-proteínas-caracteres y el GENOMA y el Proyecto Genoma Humano. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen un modelo del ADN y representan la síntesis de proteínas (de la transcripción a la traducción) a partir de una secuencia, usando una tabla del código genético. Realizan la extracción de ADN y elaboran un esquema que explica cómo el ADN determina los caracteres, presentándolo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el ADN y el código genético? ¿Cómo lo aprendí? ¿Cómo guarda el ADN la información de la vida? ¿Cómo se traduce un gen en una proteína? ¿Qué significó descifrar el genoma humano? Valoramos el ADN como la molécula que guarda la información de la vida con asombro ante la unidad de todos los seres vivos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro ante el ADN como molécula de la vida y valora la unidad de todos los seres vivos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la estructura y la replicación del ADN, el código genético y la síntesis de proteínas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye un modelo del ADN, representa la síntesis de proteínas y realiza la extracción de ADN.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La molécula de la vida: el ADN',
    'Estudio del ADN y el código genético con un modelo del ADN, la síntesis de proteínas y la extracción de ADN.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las leyes de la herencia: Mendel"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='Las leyes de Mendel y la herencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo unos rasgos pasan de padres a hijos (color de ojos, de flores, de semillas) y nos preguntamos por las reglas. Los estudiantes redescubren el trabajo de Mendel con guisantes. Aplican el ADN y los genes de C1 a las leyes de la herencia y los cruces. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos a MENDEL y los conceptos básicos (GEN, ALELO, GENOTIPO, FENOTIPO, HOMOCIGOTO, HETEROCIGOTO, DOMINANTE, RECESIVO), la PRIMERA y SEGUNDA LEY de Mendel, los cruces MONOHÍBRIDOS y DIHÍBRIDOS y el CUADRO DE PUNNETT, las PROPORCIONES genéticas, la herencia y la PROBABILIDAD y la aplicación en la AGRICULTURA y la GANADERÍA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes resuelven problemas de genética mendeliana (cruces monohíbridos y dihíbridos) con el cuadro de Punnett, calculando genotipos, fenotipos y proporciones. Aplican las leyes a un caso de mejoramiento agrícola o ganadero de Bolivia y presentan la resolución y su interpretación. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de Mendel? ¿Cómo lo aprendí? ¿Cómo predigo la herencia con el cuadro de Punnett? ¿Cómo se relacionan la genética y la probabilidad? ¿Cómo se aplica en el campo? Valoramos las leyes de la herencia como un descubrimiento que explica la transmisión de la vida y mejora la producción agropecuaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra rigor y valora las leyes de la herencia para explicar la transmisión de la vida y mejorar la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los conceptos genéticos, las leyes de Mendel, los cruces y la relación entre la herencia y la probabilidad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Resuelve problemas de genética mendeliana con el cuadro de Punnett y los aplica a un caso agropecuario de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las leyes de la herencia: Mendel',
    'Estudio de las leyes de Mendel con la resolución de problemas con el cuadro de Punnett y un caso agropecuario de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La genética y nuestra salud"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='La genética humana y la salud';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos por qué el daltonismo o la hemofilia afectan más a varones, y cómo se heredan los grupos sanguíneos. Los estudiantes ven que la genética explica la salud y la diversidad humana. Aplican las leyes de Mendel a la genética humana, la herencia ligada al sexo y los árboles genealógicos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GENÉTICA HUMANA, la HERENCIA LIGADA AL SEXO y los cromosomas sexuales, los GRUPOS SANGUÍNEOS y los ALELOS MÚLTIPLES, las ENFERMEDADES genéticas y HEREDITARIAS, el ÁRBOL GENEALÓGICO y el ASESORAMIENTO genético, la PREDISPOSICIÓN genética y el AMBIENTE, y la ÉTICA de la genética, con su importancia para la salud y la prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes resuelven problemas de herencia ligada al sexo y de grupos sanguíneos, y analizan un árbol genealógico para rastrear un carácter. Investigan una enfermedad genética y el rol del asesoramiento genético, reflexionando sobre la ética, y presentan su trabajo con respeto a la diversidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la genética humana y la salud? ¿Cómo lo aprendí? ¿Cómo se heredan los caracteres ligados al sexo y los grupos sanguíneos? ¿Para qué sirve el asesoramiento genético? ¿Qué dilemas éticos plantea la genética? Valoramos la genética para cuidar la salud y respetamos la diversidad humana sin discriminación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la genética para cuidar la salud y respeta la diversidad humana sin discriminación, con sentido ético.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la genética humana, la herencia ligada al sexo, los grupos sanguíneos y las enfermedades hereditarias.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Resuelve problemas de herencia ligada al sexo y grupos sanguíneos y analiza un árbol genealógico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La genética y nuestra salud',
    'Estudio de la genética humana con problemas de herencia ligada al sexo, grupos sanguíneos y el análisis de un árbol genealógico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Mutaciones y variabilidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=1 AND titulo='Las mutaciones y la variabilidad genética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Nos preguntamos por qué no hay dos individuos iguales y de dónde viene la variedad de la vida. Analizamos casos de mutaciones (resistencia bacteriana, variedades). Los estudiantes descubren las mutaciones y la variabilidad. Conectan la genética de C1-C3 con el origen de la diversidad y la evolución. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la VARIABILIDAD genética y su origen, las MUTACIONES (GÉNICAS, CROMOSÓMICAS, GENÓMICAS), las CAUSAS (agentes MUTÁGENOS), los EFECTOS (neutras, perjudiciales, BENEFICIOSAS), la RECOMBINACIÓN genética y la REPRODUCCIÓN SEXUAL como fuente de variabilidad y la relación entre VARIABILIDAD, ADAPTACIÓN y EVOLUCIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes clasifican tipos de mutaciones y analizan un caso real (la resistencia a antibióticos, una variedad agrícola, una enfermedad cromosómica) explicando su origen y efecto. Elaboran un esquema que relaciona la variabilidad genética con la adaptación y la biodiversidad, y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las mutaciones y la variabilidad? ¿Cómo lo aprendí? ¿Por qué somos todos distintos? ¿Cómo surgen las mutaciones y qué efectos tienen? ¿Por qué la variabilidad es clave para la vida? Valoramos la variabilidad genética como la base de la biodiversidad y de la capacidad de las especies para adaptarse y evolucionar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la variabilidad genética como base de la biodiversidad y de la adaptación de las especies a la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las mutaciones, sus causas y efectos, la recombinación y la relación entre variabilidad, adaptación y evolución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica mutaciones, analiza un caso real y relaciona la variabilidad genética con la adaptación y la biodiversidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mutaciones y variabilidad',
    'Estudio de las mutaciones y la variabilidad genética con el análisis de un caso real y su relación con la biodiversidad.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 6° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '6°' AND c.trimestre = 1;
