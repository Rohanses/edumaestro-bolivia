-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3m — Secundaria · Química · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: la química y la materia, mezclas y sustancias puras,
--   el átomo, y los elementos químicos y la tabla periódica.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','1°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la química y la materia, las mezclas y sustancias puras, el átomo y los elementos químicos, a través de la observación y la experimentación, para comprender la composición de la materia y su aplicación en la vida y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en materia, mezclas, átomo y elementos. Verbo: Desarrollamos.'),
('Secundaria','Química','1°',1,1,
 'Investigamos la composición de la materia, los métodos de separación de mezclas, la estructura del átomo y la organización de los elementos en la tabla periódica, mediante experimentos, para fortalecer el método científico y relacionar la química con el entorno y los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y en los recursos de Bolivia. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','1°',1,
 'La química y la materia',
 'La química como ciencia que estudia la materia, su composición, propiedades y transformaciones. El método científico en química y las normas de seguridad en el laboratorio. La materia y sus propiedades (generales y específicas). Los estados de la materia y la teoría cinética (las partículas en movimiento). Los cambios de estado y su explicación a nivel de partículas.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',1,
 'Mezclas y sustancias puras',
 'Sustancias puras (elementos y compuestos) y mezclas (homogéneas y heterogéneas). Las disoluciones: soluto y solvente; concentración (noción). Los métodos de separación de mezclas: filtración, decantación, evaporación, destilación, tamizado, imantación, cromatografía. La aplicación de la separación de mezclas en la vida cotidiana y la producción.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Química','1°',1,
 'El átomo',
 'La idea de átomo a lo largo de la historia (Demócrito, Dalton, modelos atómicos). La estructura del átomo: el núcleo (protones y neutrones) y la corteza (electrones). El número atómico (Z) y el número másico (A). Los iones (cationes y aniones) y los isótopos (nociones). El átomo como unidad básica de la materia y de los elementos químicos.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',1,
 'Los elementos químicos y la tabla periódica',
 'Los elementos químicos y sus símbolos. La organización de la tabla periódica: grupos y períodos. Los metales, no metales y metaloides. Las propiedades periódicas (noción). Los elementos más comunes y su importancia (oxígeno, hidrógeno, carbono, hierro). Los elementos y recursos minerales de Bolivia (litio, estaño, plata, zinc).',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La ciencia de la materia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='La química y la materia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Observamos la materia en sus estados (un hielo derritiéndose, agua hirviendo, un globo con aire) y conversamos sobre qué es la química y qué estudia. Los estudiantes notan que la materia cambia. Establecemos las normas de seguridad para trabajar con cuidado. Plantean qué hace que la materia cambie de estado. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Definimos la QUÍMICA como ciencia de la materia, su composición, propiedades y transformaciones, y el MÉTODO CIENTÍFICO y las NORMAS DE SEGURIDAD. Estudiamos la MATERIA y sus PROPIEDADES (generales y específicas), los ESTADOS y la TEORÍA CINÉTICA (las partículas en movimiento), y explicamos los CAMBIOS DE ESTADO a nivel de partículas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan un experimento de cambios de estado (calentar y enfriar agua) y registran la temperatura, explicando lo que ocurre con las partículas. Elaboran un esquema de los estados de la materia con el modelo de partículas y un cartel de normas de seguridad en el laboratorio. Presentan sus observaciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química y la materia? ¿Cómo lo aprendí? ¿Cómo explica la teoría cinética los cambios de estado? ¿Por qué son importantes las normas de seguridad? Valoramos la química para comprender la materia que nos rodea. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor, cuidado y respeto por las normas de seguridad y valora la química para comprender la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende qué estudia la química, las propiedades y estados de la materia y la teoría cinética de los cambios de estado.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Experimenta con los cambios de estado, registra datos y explica los estados de la materia con el modelo de partículas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La ciencia de la materia',
    'Estudio de la química, la materia y la teoría cinética con experimentos de cambios de estado y normas de seguridad.',
    'investigativa', 6, 'mixto', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Separar para conocer"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='Mezclas y sustancias puras';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Preparamos distintas mezclas: agua con sal (se ve uniforme), agua con arena, agua con aceite. Los estudiantes las observan y las clasifican según si se distinguen o no sus componentes. Plantean: ¿cómo podríamos separar cada mezcla y recuperar sus componentes? (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Distinguimos las SUSTANCIAS PURAS (elementos y compuestos) de las MEZCLAS (homogéneas y heterogéneas). Estudiamos las DISOLUCIONES (soluto y solvente) y la concentración (noción). Conocemos los MÉTODOS DE SEPARACIÓN de mezclas (filtración, decantación, evaporación, destilación, tamizado, imantación, cromatografía) y cuándo usar cada uno. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes separan una mezcla de agua, sal y arena aplicando filtración y evaporación, y observan otros métodos (decantación de agua y aceite, imantación de limaduras). Registran el procedimiento y los resultados en un informe. Cada grupo relaciona un método de separación con un proceso de la vida o la producción (potabilización del agua, minería). (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las mezclas y su separación? ¿Cómo lo aprendí experimentando? ¿En qué se diferencian una mezcla y una sustancia pura? ¿Dónde se aplican los métodos de separación en la vida y la producción de Bolivia? Valoramos la química aplicada a procesos cotidianos y productivos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor experimental y valora la química aplicada a procesos de separación de la vida y la producción.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la diferencia entre sustancias puras y mezclas, las disoluciones y los métodos de separación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Clasifica mezclas, aplica métodos de separación en el laboratorio y los relaciona con procesos productivos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Separar para conocer',
    'Estudio de mezclas y sustancias puras con experimentos de separación y su relación con procesos productivos.',
    'investigativa', 6, 'mixto', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El mundo del átomo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='El átomo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Partimos un papel por la mitad varias veces y preguntamos: ¿hasta cuándo se puede dividir la materia? Los estudiantes imaginan la partícula más pequeña. Mostramos imágenes de los modelos atómicos a lo largo de la historia y conversamos cómo la idea del átomo fue cambiando con la ciencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos la idea de ÁTOMO en la historia (Demócrito, Dalton, modelos atómicos) y su ESTRUCTURA: el NÚCLEO (protones y neutrones) y la corteza (electrones). Definimos el NÚMERO ATÓMICO (Z) y el NÚMERO MÁSICO (A). Conocemos los IONES (cationes y aniones) y los ISÓTOPOS (nociones) y entendemos el átomo como unidad de los elementos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen modelos de átomos sencillos (con plastilina, semillas o dibujos) ubicando protones, neutrones y electrones, y determinan Z y A de elementos dados. En grupos elaboran una línea de tiempo de los modelos atómicos. Cada estudiante representa el átomo de un elemento e indica sus partículas. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el átomo? ¿Cómo lo aprendí? ¿Cómo cambió la idea del átomo con la ciencia? ¿Qué representan el número atómico y el másico? Valoramos cómo la ciencia construye y mejora sus modelos para explicar la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la construcción histórica del conocimiento científico y demuestra interés por comprender la estructura de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la estructura del átomo, las partículas subatómicas y el número atómico y másico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye modelos de átomos, determina el número atómico y másico y elabora una línea de tiempo de los modelos atómicos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo del átomo',
    'Estudio de la estructura del átomo y los modelos atómicos con la construcción de modelos y una línea de tiempo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La tabla periódica y los elementos de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=1 AND titulo='Los elementos químicos y la tabla periódica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Mostramos objetos hechos de distintos elementos (hierro, aluminio, cobre, grafito) y preguntamos de qué están hechos. Presentamos la tabla periódica y los estudiantes la exploran: ¿qué orden tiene?, ¿qué significan los símbolos? Conversan sobre los minerales y recursos que se extraen en Bolivia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos los ELEMENTOS QUÍMICOS y sus SÍMBOLOS, y la organización de la TABLA PERIÓDICA (grupos y períodos). Distinguimos METALES, NO METALES y METALOIDES y conocemos las propiedades periódicas (noción). Estudiamos los elementos más comunes (oxígeno, hidrógeno, carbono, hierro) y los ELEMENTOS y RECURSOS MINERALES de Bolivia (litio, estaño, plata, zinc) y su importancia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes ubican elementos en la tabla periódica e identifican su grupo, período y si son metales o no metales. En grupos investigan un elemento o mineral importante de Bolivia (el litio del Salar de Uyuni, el estaño, la plata de Potosí): dónde se encuentra, para qué sirve y su valor económico. Presentan una ficha del elemento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los elementos y la tabla periódica? ¿Cómo lo aprendí? ¿Cómo está organizada la tabla periódica? ¿Por qué son importantes los recursos minerales de Bolivia? Valoramos la riqueza mineral del país y la importancia de su aprovechamiento responsable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora la riqueza mineral de Bolivia y la importancia de su aprovechamiento responsable y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende los elementos químicos, sus símbolos, la organización de la tabla periódica y los recursos minerales de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Ubica elementos en la tabla periódica e investiga un elemento o mineral importante de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La tabla periódica y los elementos de Bolivia',
    'Estudio de los elementos y la tabla periódica con la investigación de un mineral o recurso estratégico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '1°' AND c.trimestre = 1;
