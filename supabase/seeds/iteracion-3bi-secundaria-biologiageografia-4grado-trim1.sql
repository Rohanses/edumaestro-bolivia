-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bi — Secundaria · Biología-Geografía · 4° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 3° Sec (genética, evolución, geografía de Bolivia) →
--   biología celular y molecular: el metabolismo, la genética molecular, la
--   biotecnología y la genómica, y la biodiversidad y la clasificación.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','4°',1,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio del metabolismo celular, la genética molecular, la biotecnología y la biodiversidad, a través de la investigación, para fortalecer el pensamiento científico y la valoración de la vida en sus distintas escalas.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en metabolismo, genética molecular y biodiversidad. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','4°',1,1,
 'Investigamos los procesos del metabolismo celular, la base molecular de la herencia, los avances de la biotecnología y la diversidad de la vida, relacionando la biología con la conservación y el cuidado de la Madre Tierra, para asumir una conciencia científica y ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y conciencia científica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','4°',1,
 'El metabolismo celular y la energía',
 'El metabolismo: anabolismo (construcción) y catabolismo (degradación). El ATP como moneda energética de la célula. La respiración celular: la obtención de energía a partir de la glucosa (glucólisis y respiración aeróbica, panorama). La fotosíntesis en detalle: las fases y la transformación de la energía luminosa en química. La relación entre fotosíntesis y respiración. El flujo de energía en los seres vivos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',1,
 'La genética molecular',
 'La estructura del ADN (doble hélice, nucleótidos, bases nitrogenadas). La replicación del ADN. El dogma central de la biología molecular. La síntesis de proteínas: la transcripción (ADN → ARN) y la traducción (ARN → proteína). El código genético. La relación entre genes y proteínas y el control de los caracteres. Las mutaciones a nivel molecular. La importancia de la información genética para la vida.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',1,
 'La biotecnología y la genómica',
 'La biotecnología moderna basada en la genética molecular. La ingeniería genética y el ADN recombinante. Los organismos genéticamente modificados (transgénicos): usos y debates. El Proyecto Genoma Humano y la genómica. Las aplicaciones en la medicina (terapia génica, vacunas), la agricultura y la industria. La bioética y los límites de la manipulación genética. Los debates informados sobre la biotecnología y la vida.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',1,
 'La biodiversidad y la clasificación de la vida',
 'La biodiversidad: genética, de especies y de ecosistemas. La clasificación moderna de los seres vivos: los dominios y los reinos. Los criterios de clasificación (la sistemática y la filogenia). La nomenclatura científica (binomial). La megadiversidad de Bolivia y sus ecorregiones. Las especies endémicas y en peligro. La importancia de conservar la biodiversidad para la vida y el equilibrio del planeta.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La energía de la célula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='El metabolismo celular y la energía';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Nos preguntamos: cuando corremos, ¿de dónde sacamos energía?, ¿por qué respiramos más rápido?, ¿cómo "fabrica" su alimento una planta? Los estudiantes relacionan el alimento, el oxígeno y la energía. Recuperan la célula y la fotosíntesis de 2° y profundizan en el metabolismo celular y la energía a nivel molecular. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el METABOLISMO: ANABOLISMO y CATABOLISMO, y el ATP como moneda energética de la célula. Estudiamos la RESPIRACIÓN CELULAR (obtención de energía de la glucosa: glucólisis y respiración aeróbica) y la FOTOSÍNTESIS en detalle (sus fases y la transformación de la energía luminosa en química). Analizamos la RELACIÓN entre fotosíntesis y respiración y el FLUJO DE ENERGÍA en los seres vivos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema que compare la fotosíntesis y la respiración celular (reactivos, productos, energía) mostrando cómo se complementan en el flujo de energía. Realizan o documentan una experiencia sencilla (la liberación de O₂ por una planta acuática a la luz) y la interpretan, presentando sus conclusiones sobre la energía de la vida. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el metabolismo celular? ¿Cómo lo aprendí? ¿Por qué fotosíntesis y respiración son procesos complementarios? ¿De dónde viene, en el fondo, la energía de mi cuerpo (del Sol)? ¿Cómo se conecta con el flujo de energía de los ecosistemas? Valoramos la maravilla de los procesos de la vida y su conexión con la energía del Sol y la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro y rigor ante los procesos de la vida y valora la conexión de la energía celular con el Sol y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el metabolismo, el ATP, la respiración celular y la fotosíntesis y su relación en el flujo de energía.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Compara la fotosíntesis y la respiración celular en un esquema e interpreta una experiencia sobre la energía de la vida.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía de la célula',
    'Estudio del metabolismo celular (respiración y fotosíntesis) con un esquema comparativo y una experiencia sobre la energía de la vida.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El código de la vida: genética molecular"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='La genética molecular';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de la doble hélice del ADN y conversamos sobre cómo una molécula puede contener "las instrucciones" de un ser vivo. Los estudiantes recuperan los genes y la herencia de 3° y se preguntan cómo el ADN determina nuestras características. Descubren la genética molecular: el lenguaje químico de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la estructura del ADN (DOBLE HÉLICE, nucleótidos, BASES NITROGENADAS) y su REPLICACIÓN. Estudiamos el DOGMA CENTRAL y la SÍNTESIS DE PROTEÍNAS: la TRANSCRIPCIÓN (ADN → ARN) y la TRADUCCIÓN (ARN → proteína), y el CÓDIGO GENÉTICO. Relacionamos los GENES con las PROTEÍNAS y el control de los caracteres, y las MUTACIONES a nivel molecular. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen un modelo del ADN (con materiales o un esquema) y simulan la transcripción y la traducción de una secuencia sencilla usando el código genético para obtener una "proteína". Explican cómo una mutación en el ADN puede cambiar la proteína, y presentan sus modelos comprendiendo el flujo de la información genética. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la genética molecular? ¿Cómo lo aprendí? ¿Cómo una molécula guarda las instrucciones de la vida? ¿Cómo se traduce el ADN en proteínas? ¿Qué implica entender el código genético? Valoramos el conocimiento de la base molecular de la vida con asombro y responsabilidad científica. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra asombro y responsabilidad científica ante la base molecular de la vida y el poder de la información genética.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la estructura del ADN, su replicación, la síntesis de proteínas (transcripción y traducción) y el código genético.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye un modelo del ADN y simula la transcripción y la traducción de una secuencia con el código genético.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El código de la vida: genética molecular',
    'Estudio de la genética molecular (ADN, síntesis de proteínas) con un modelo del ADN y la simulación de transcripción y traducción.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Editar la vida: biotecnología y genómica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='La biotecnología y la genómica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de noticias actuales: insulina producida por bacterias, cultivos transgénicos, pruebas de ADN, terapias génicas. Los estudiantes conversan sobre lo asombroso y lo inquietante de poder "editar" la vida. Recuperan la genética molecular y la biotecnología de 3° y profundizan en la biotecnología moderna y la genómica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOTECNOLOGÍA moderna basada en la genética molecular: la INGENIERÍA GENÉTICA y el ADN RECOMBINANTE, los organismos TRANSGÉNICOS (usos y debates), el PROYECTO GENOMA HUMANO y la GENÓMICA. Estudiamos las aplicaciones en la MEDICINA (terapia génica, vacunas), la agricultura y la industria, y la BIOÉTICA y los límites de la manipulación genética. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan una aplicación de la biotecnología (una vacuna, un cultivo transgénico, una terapia génica) con sus beneficios y riesgos, y organizan un debate sobre un dilema bioético (la edición genética, los transgénicos, la clonación) defendiendo posturas con argumentos científicos y éticos. Elaboran conclusiones equilibradas y las presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biotecnología y la genómica? ¿Cómo lo aprendí? ¿Hasta dónde debe llegar la ciencia al manipular la vida? ¿Cómo sopeso los beneficios y los riesgos? ¿Cómo formo una opinión informada? Valoramos la ciencia al servicio de la vida con responsabilidad ética y respeto por la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la ciencia al servicio de la vida con responsabilidad ética y asume una posición informada ante los dilemas bioéticos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la ingeniería genética, el ADN recombinante, los transgénicos, la genómica y sus aplicaciones y la bioética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una aplicación biotecnológica y argumenta en un debate bioético sopesando beneficios, riesgos y ética.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Editar la vida: biotecnología y genómica',
    'Estudio de la biotecnología moderna y la genómica con la investigación de una aplicación y un debate bioético.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El árbol de la vida: biodiversidad y clasificación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=1 AND titulo='La biodiversidad y la clasificación de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hacemos una lista de seres vivos muy distintos (una bacteria, un hongo, un helecho, un cóndor, una llama) y tratamos de agruparlos según su parentesco. Los estudiantes notan la enorme diversidad de la vida y la riqueza de Bolivia. Recuperan los reinos de 2° y la evolución de 3° y profundizan en la biodiversidad y la clasificación moderna. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIODIVERSIDAD (genética, de especies y de ecosistemas) y la CLASIFICACIÓN moderna de los seres vivos: los DOMINIOS y los REINOS. Estudiamos los criterios de clasificación (la SISTEMÁTICA y la FILOGENIA) y la NOMENCLATURA CIENTÍFICA binomial. Destacamos la MEGADIVERSIDAD de Bolivia, sus ecorregiones, las especies ENDÉMICAS y en peligro y la importancia de conservar la biodiversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un árbol o esquema de clasificación de un grupo de seres vivos usando criterios científicos y la nomenclatura binomial. Investigan la biodiversidad de su ecorregión o una especie endémica de Bolivia (su clasificación, su estado de conservación) y proponen acciones de conservación, que presentan valorando la megadiversidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biodiversidad y la clasificación? ¿Cómo lo aprendí? ¿Por qué clasificar a los seres vivos nos ayuda a entender la vida? ¿Por qué Bolivia es un país megadiverso? ¿Cómo protejo esa diversidad? Valoramos la biodiversidad de Bolivia como patrimonio de la humanidad y asumimos su conservación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la megadiversidad de Bolivia como patrimonio de la humanidad y asume compromisos para su conservación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biodiversidad, la clasificación moderna (dominios y reinos), la filogenia y la nomenclatura binomial.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un esquema de clasificación con nomenclatura binomial e investiga la biodiversidad de su ecorregión proponiendo su conservación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El árbol de la vida: biodiversidad y clasificación',
    'Estudio de la biodiversidad y la clasificación moderna con un esquema de clasificación y la investigación de la megadiversidad de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 4° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '4°' AND c.trimestre = 1;
