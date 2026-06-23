-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3j — Secundaria · Física · 1° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: la física y la medición, la materia y sus propiedades,
--   el movimiento y las fuerzas.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','1°',1,1,
 'Desarrollamos el pensamiento científico mediante el estudio de la física y la medición, las propiedades de la materia, el movimiento y las fuerzas, a través de la observación y la experimentación, para comprender los fenómenos del entorno y su aplicación en la vida productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en medición, materia, movimiento y fuerzas. Verbo: Desarrollamos.'),
('Secundaria','Física','1°',1,1,
 'Investigamos los fenómenos físicos del entorno aplicando la medición, el análisis del movimiento y las fuerzas, mediante experimentos sencillos, para fortalecer el método científico y relacionar la física con la tecnología y la producción.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','1°',1,
 'La física y la medición',
 'La física como ciencia que estudia la materia, la energía y sus interacciones. El método científico. Las magnitudes físicas fundamentales y derivadas. El Sistema Internacional de Unidades (SI). Los instrumentos de medición (regla, balanza, cronómetro, probeta). La precisión, la exactitud y el error. La notación científica y las conversiones de unidades.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',1,
 'La materia y sus propiedades',
 'La materia: todo lo que tiene masa y ocupa un lugar. Propiedades generales (masa, volumen, peso) y específicas (densidad, dureza, punto de fusión). Los estados de la materia y sus cambios. La densidad como propiedad característica (d = m/V) y su cálculo. La medición de masa y volumen. Aplicaciones de la densidad (flotación).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',1,
 'El movimiento',
 'El movimiento como cambio de posición. El sistema de referencia. La trayectoria y la distancia recorrida. La rapidez y la velocidad (con dirección). El movimiento rectilíneo uniforme (MRU) y su fórmula (v = d/t). Las gráficas del movimiento. La aceleración (noción). Resolución de problemas de movimiento del contexto (transporte, deporte).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',1,
 'Las fuerzas',
 'La fuerza como interacción que produce o modifica el movimiento o deforma los cuerpos. Tipos de fuerzas (contacto y a distancia). Los efectos de las fuerzas. La fuerza de gravedad y el peso (diferencia entre masa y peso). La fricción o rozamiento. La representación de fuerzas con vectores (noción). El equilibrio de fuerzas. Aplicaciones en la vida cotidiana.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Medir es conocer"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='La física y la medición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Medimos objetos del aula con distintos instrumentos (regla, balanza, cronómetro) y comparamos resultados. Los estudiantes notan que medir bien requiere unidades comunes e instrumentos adecuados. Conversamos: ¿qué fenómenos del entorno estudia la física? Recogemos ejemplos de la vida diaria (el movimiento, la luz, el calor). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos la FÍSICA y el MÉTODO CIENTÍFICO. Estudiamos las MAGNITUDES físicas (fundamentales y derivadas) y el SISTEMA INTERNACIONAL de unidades (SI). Conocemos los INSTRUMENTOS de medición y los conceptos de precisión, exactitud y ERROR. Aprendemos la NOTACIÓN CIENTÍFICA y las conversiones de unidades. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan mediciones de longitud, masa y tiempo de objetos reales, registran los datos con sus unidades y calculan promedios para reducir el error. Resuelven conversiones de unidades y expresan cantidades en notación científica. Cada grupo elabora un "informe de laboratorio" de sus mediciones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la física y la medición? ¿Cómo lo aprendí? ¿Por qué es importante medir con unidades comunes y reducir el error? ¿Dónde se usa la medición en la ciencia y el trabajo? Valoramos la medición como base del conocimiento científico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor, precisión y honestidad en la medición y valora el método científico como forma de conocer.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende qué estudia la física, las magnitudes, el Sistema Internacional de Unidades y los conceptos de error y notación científica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Realiza mediciones con instrumentos, registra datos con sus unidades, calcula promedios y convierte unidades.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Medir es conocer',
    'Estudio de la física y la medición con prácticas de medición real, cálculo de error y un informe de laboratorio.',
    'investigativa', 6, 'mixto', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La materia bajo la lupa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='La materia y sus propiedades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comparamos objetos del mismo tamaño pero distinto peso (una pelota de tecnopor y una de metal) y preguntamos por qué. Sumergimos objetos en agua y observamos cuáles flotan y cuáles se hunden. Los estudiantes plantean hipótesis sobre qué propiedad explica esto. Surge la idea de densidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la MATERIA y sus PROPIEDADES generales (masa, volumen, peso) y específicas (densidad, dureza, punto de fusión). Repasamos los ESTADOS de la materia y sus cambios. Definimos la DENSIDAD como propiedad característica (d = m/V) y aprendemos a calcularla midiendo masa y volumen, y a explicar la FLOTACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes miden la masa y el volumen de varios objetos (por desplazamiento de agua) y calculan su densidad, ordenándolos de mayor a menor. Predicen y comprueban cuáles flotan. Cada grupo elabora una tabla de densidades y explica por qué un barco de metal flota. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la materia y la densidad? ¿Cómo lo aprendí experimentando? ¿Por qué algunos objetos flotan y otros no? ¿Dónde se aplica la densidad (barcos, globos)? Valoramos la experimentación como camino para entender las propiedades de la materia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad y rigor experimental y valora la indagación para comprender las propiedades de la materia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las propiedades de la materia, los estados y sus cambios y la densidad como propiedad característica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Mide masa y volumen, calcula la densidad de objetos y predice y explica la flotación.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La materia bajo la lupa',
    'Estudio de las propiedades de la materia y la densidad con experimentos de medición y flotación.',
    'investigativa', 6, 'mixto', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Todo se mueve"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='El movimiento';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Salimos al patio y cronometramos el tiempo que tarda un compañero en recorrer una distancia conocida. Calculamos cuántos metros recorre por segundo. Conversamos: ¿qué es más rápido y por qué? ¿el movimiento depende de desde dónde lo miramos? Surge la idea de sistema de referencia y rapidez. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos el MOVIMIENTO como cambio de posición respecto a un SISTEMA DE REFERENCIA. Distinguimos TRAYECTORIA y DISTANCIA, y RAPIDEZ y VELOCIDAD (con dirección). Estudiamos el MOVIMIENTO RECTILÍNEO UNIFORME (MRU) y su fórmula v = d/t, las GRÁFICAS del movimiento y la noción de ACELERACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de MRU (calcular velocidad, distancia o tiempo) del contexto (transporte, deporte) y construyen e interpretan gráficas de movimiento. Con los datos del patio, calculan velocidades y las comparan. Cada grupo crea un problema de movimiento real y lo resuelve. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el movimiento? ¿Cómo lo aprendí? ¿Por qué el movimiento depende del sistema de referencia? ¿En qué se diferencian rapidez y velocidad? ¿Dónde aplico esto (viajes, deportes)? Valoramos la física para describir y predecir el movimiento. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor en la toma de datos y el cálculo y valora la física para comprender el movimiento del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el movimiento, el sistema de referencia, la rapidez y la velocidad, el MRU y sus gráficas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de MRU, construye e interpreta gráficas del movimiento y calcula velocidades con datos reales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Todo se mueve',
    'Estudio del movimiento y el MRU con mediciones en el patio, gráficas y resolución de problemas del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Las fuerzas que nos rodean"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=1 AND titulo='Las fuerzas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Empujamos y jalamos objetos, estiramos una liga, dejamos caer una pelota. Los estudiantes observan los efectos: mover, deformar, detener. Comparan cuánto cuesta arrastrar un objeto sobre distintas superficies (lisa y rugosa). Plantean qué es una fuerza y qué la causa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la FUERZA como interacción que produce o modifica el movimiento o deforma los cuerpos. Distinguimos fuerzas de CONTACTO y a DISTANCIA y sus EFECTOS. Estudiamos la GRAVEDAD y el PESO (y su diferencia con la masa), y la FRICCIÓN. Aprendemos a representar fuerzas con VECTORES (noción) y el EQUILIBRIO de fuerzas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes experimentan con la fricción (medir el esfuerzo en distintas superficies) y con un dinamómetro casero (liga) para comparar fuerzas. Diferencian masa y peso con ejemplos. Representan con flechas las fuerzas que actúan sobre objetos en situaciones dadas. Cada grupo explica un ejemplo de fuerza de la vida cotidiana. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fuerzas? ¿Cómo lo aprendí? ¿En qué se diferencian masa y peso? ¿Por qué la fricción a veces ayuda y a veces estorba? ¿Dónde veo fuerzas en la vida y la tecnología? Valoramos la física para comprender las interacciones del mundo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad e indagación al estudiar las fuerzas y valora la física para entender las interacciones del entorno.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la fuerza y sus efectos, los tipos de fuerza, la gravedad, el peso, la masa y la fricción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Experimenta con la fricción y las fuerzas, diferencia masa y peso y representa fuerzas con vectores.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las fuerzas que nos rodean',
    'Estudio de las fuerzas, la gravedad, el peso y la fricción con experimentos y la representación de fuerzas con vectores.',
    'investigativa', 6, 'mixto', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '1°' AND c.trimestre = 1;
