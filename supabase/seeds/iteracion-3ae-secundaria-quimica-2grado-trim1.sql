-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ae — Secundaria · Química · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec (intro cualitativa) → estructura atómica formal:
--   los modelos atómicos, la configuración electrónica, la tabla periódica
--   y las propiedades periódicas, y el enlace químico.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','2°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los modelos atómicos, la configuración electrónica, la tabla periódica y el enlace químico, a través de la observación y la experimentación, para comprender la estructura de la materia y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en estructura atómica, tabla periódica y enlace. Verbo: Desarrollamos.'),
('Secundaria','Química','2°',1,1,
 'Investigamos la estructura del átomo, la distribución de los electrones, la organización de la tabla periódica y la formación de los enlaces químicos, mediante modelos y experimentos, para fortalecer el método científico y relacionar la química con los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y en los recursos de Bolivia. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','2°',1,
 'La estructura del átomo y los modelos atómicos',
 'Repaso de la estructura del átomo (protones, neutrones, electrones; Z y A). La evolución de los modelos atómicos: Dalton, Thomson, Rutherford y Bohr, y el modelo mecánico-cuántico actual (noción). Los niveles de energía. Los iones e isótopos. La masa atómica y la idea de masa atómica promedio. El átomo como base para explicar las propiedades de los elementos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',1,
 'La configuración electrónica',
 'La distribución de los electrones en el átomo. Los niveles y subniveles de energía (s, p, d, f). El principio de construcción (Aufbau) y el orden de llenado. La configuración electrónica de los elementos representativos. Los electrones de valencia y su relación con la posición en la tabla periódica. La regla del octeto (noción) y su relación con la reactividad.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','2°',1,
 'La tabla periódica y las propiedades periódicas',
 'La organización de la tabla periódica: grupos, períodos, bloques. La relación entre la configuración electrónica y la posición en la tabla. Metales, no metales y metaloides. Las propiedades periódicas: radio atómico, energía de ionización, electronegatividad y su variación en grupos y períodos. Los elementos y recursos minerales de Bolivia (litio, estaño, plata, zinc).',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','2°',1,
 'El enlace químico',
 'Por qué se unen los átomos: la estabilidad y la regla del octeto. El enlace iónico (transferencia de electrones, metal + no metal) y los compuestos iónicos. El enlace covalente (compartición de electrones, no metales) simple, doble y triple, y las moléculas. El enlace metálico (noción). La relación entre el tipo de enlace y las propiedades de las sustancias. Aplicaciones del contexto.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El átomo por dentro"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='La estructura del átomo y los modelos atómicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Planteamos una pregunta histórica: si nadie ha "visto" un átomo, ¿cómo sabemos cómo es por dentro? Los estudiantes observan imágenes de los distintos modelos atómicos y conversan sobre cómo la ciencia fue cambiando su idea del átomo con nuevas evidencias. Recuperan la estructura atómica de 1° y descubren que el modelo del átomo evolucionó con el tiempo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ESTRUCTURA del átomo (protones, neutrones, electrones; Z y A) y la EVOLUCIÓN de los MODELOS ATÓMICOS: DALTON, THOMSON, RUTHERFORD y BOHR, y el modelo MECÁNICO-CUÁNTICO actual (noción). Estudiamos los NIVELES DE ENERGÍA, los IONES e ISÓTOPOS y la idea de MASA ATÓMICA PROMEDIO. Mostramos cómo cada modelo explicó mejor las evidencias experimentales. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes elaboran una línea de tiempo de los modelos atómicos (con el aporte y la limitación de cada uno) y construyen un modelo del átomo de un elemento sencillo identificando protones, neutrones y electrones y calculando Z y A. Presentan sus modelos explicando cómo la ciencia construye el conocimiento corrigiéndose con la evidencia. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el átomo y los modelos atómicos? ¿Cómo lo aprendí? ¿Por qué la ciencia cambia sus modelos con el tiempo? ¿Qué significa que el conocimiento científico se corrige con la evidencia? ¿Cómo me ayuda esto a pensar de forma crítica? Valoramos la ciencia como un saber abierto que se construye y mejora con la investigación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la ciencia como conocimiento abierto que se corrige con la evidencia y demuestra una actitud crítica y curiosa.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la estructura del átomo, la evolución de los modelos atómicos y los conceptos de número atómico, másico, iones e isótopos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Elabora una línea de tiempo de los modelos atómicos y construye modelos de átomos calculando el número atómico y másico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El átomo por dentro',
    'Estudio de la estructura atómica y la evolución de los modelos con una línea de tiempo y modelos de átomos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El orden de los electrones"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='La configuración electrónica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos de una analogía: así como las personas ocupan los asientos de un teatro siguiendo un orden, los electrones se ubican en el átomo siguiendo reglas. Los estudiantes observan cómo distintos elementos reaccionan de forma diferente y se preguntan por qué. Recuperan los niveles de energía del átomo y descubren que la distribución de los electrones explica el comportamiento de cada elemento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la CONFIGURACIÓN ELECTRÓNICA: los NIVELES y SUBNIVELES de energía (s, p, d, f), el PRINCIPIO DE CONSTRUCCIÓN (Aufbau) y el orden de llenado. Aprendemos a escribir la configuración de los elementos representativos y a identificar los ELECTRONES DE VALENCIA y su relación con la posición en la tabla. Presentamos la REGLA DEL OCTETO y su relación con la reactividad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes escriben la configuración electrónica de varios elementos siguiendo el orden de llenado y determinan sus electrones de valencia. Relacionan la configuración con el grupo y el período de la tabla y predicen, con la regla del octeto, si un elemento tiende a ganar o perder electrones. Presentan sus configuraciones y conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la configuración electrónica? ¿Cómo lo aprendí? ¿Por qué la distribución de los electrones explica el comportamiento de un elemento? ¿Cómo se relaciona con su lugar en la tabla periódica? ¿Qué me costó del orden de llenado? Valoramos el orden y la lógica que la química descubre detrás de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor y orden en el trabajo científico y valora la lógica que la química descubre en la estructura de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los niveles y subniveles de energía, el orden de llenado, los electrones de valencia y la regla del octeto.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Escribe configuraciones electrónicas, identifica los electrones de valencia y los relaciona con la posición en la tabla periódica.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El orden de los electrones',
    'Estudio de la configuración electrónica y los electrones de valencia con su relación con la tabla periódica y la reactividad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "La tabla periódica: el mapa de los elementos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='La tabla periódica y las propiedades periódicas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos la tabla periódica como un "mapa" e identificamos elementos que conocemos (oxígeno, hierro, oro, litio). Los estudiantes notan que está ordenada y se preguntan qué significa cada fila y columna. Comparan elementos de un mismo grupo y descubren que tienen comportamientos parecidos. Recuperan la tabla periódica de 1° y la comprenden ahora desde la configuración electrónica. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos la ORGANIZACIÓN de la TABLA PERIÓDICA (grupos, períodos, bloques) y su relación con la CONFIGURACIÓN ELECTRÓNICA. Distinguimos METALES, NO METALES y METALOIDES. Estudiamos las PROPIEDADES PERIÓDICAS: radio atómico, energía de ionización y ELECTRONEGATIVIDAD y su variación a lo largo de grupos y períodos. Destacamos los elementos y recursos minerales de Bolivia (litio, estaño, plata, zinc). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes ubican elementos en la tabla a partir de su configuración electrónica y comparan propiedades periódicas (cuál es más electronegativo, cuál tiene mayor radio). Investigan un elemento estratégico de Bolivia (el litio u otro mineral): su ubicación en la tabla, sus propiedades y su importancia económica, y presentan una ficha al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la tabla periódica y las propiedades periódicas? ¿Cómo lo aprendí? ¿Por qué los elementos de un mismo grupo se parecen? ¿Qué importancia tienen para Bolivia elementos como el litio? ¿Cómo me ayuda la tabla a predecir el comportamiento de un elemento? Valoramos la tabla periódica como una de las grandes síntesis del conocimiento y la riqueza mineral de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la tabla periódica como síntesis del conocimiento químico y reconoce la riqueza mineral de Bolivia y su aprovechamiento responsable.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la organización de la tabla periódica, su relación con la configuración electrónica y las propiedades periódicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Ubica elementos en la tabla desde su configuración, compara propiedades periódicas e investiga un mineral estratégico de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La tabla periódica: el mapa de los elementos',
    'Estudio de la tabla periódica y las propiedades periódicas con la investigación de un mineral estratégico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Cómo se unen los átomos: el enlace químico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°'
      AND trimestre=1 AND titulo='El enlace químico';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Comparamos la sal común (que se disuelve en agua y conduce electricidad disuelta) con el azúcar y con un trozo de metal. Los estudiantes observan que distintas sustancias tienen propiedades muy diferentes y se preguntan por qué. Recuperan los compuestos y los enlaces vistos en 1° y descubren que la forma en que se unen los átomos determina las propiedades de la sustancia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Sistematizamos el ENLACE QUÍMICO y por qué se unen los átomos (estabilidad, REGLA DEL OCTETO). Estudiamos el enlace IÓNICO (transferencia de electrones, metal + no metal) y los compuestos iónicos; el enlace COVALENTE (compartición, entre no metales) simple, doble y triple y las moléculas; y el enlace METÁLICO (noción). Relacionamos el TIPO DE ENLACE con las PROPIEDADES de las sustancias (solubilidad, conductividad, punto de fusión). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes representan con esquemas de Lewis o modelos la formación de enlaces iónicos y covalentes de compuestos sencillos (NaCl, H₂O, O₂). Predicen el tipo de enlace de varias sustancias a partir de los elementos que las forman y relacionan el enlace con sus propiedades observadas. Presentan sus modelos explicando la relación enlace-propiedades. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el enlace químico? ¿Cómo lo aprendí? ¿Por qué la forma de unirse de los átomos cambia las propiedades de una sustancia? ¿Cómo explico ahora por qué la sal se disuelve y conduce electricidad? ¿Dónde veo enlaces químicos en mi vida? Valoramos la química para comprender de qué están hechos y cómo se comportan los materiales del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la química para comprender la composición y el comportamiento de los materiales y demuestra rigor en la representación de modelos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende el enlace iónico, covalente y metálico, la regla del octeto y la relación entre el tipo de enlace y las propiedades.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Representa la formación de enlaces con esquemas o modelos, predice el tipo de enlace y lo relaciona con las propiedades de la sustancia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se unen los átomos: el enlace químico',
    'Estudio del enlace iónico, covalente y metálico con modelos de formación de enlaces y la relación enlace-propiedades.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '2°' AND c.trimestre = 1;
