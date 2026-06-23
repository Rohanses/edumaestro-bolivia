-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ac — Secundaria · Física · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1 (cinemática) → DINÁMICA y ESTÁTICA: las leyes
--   de Newton, la aplicación de fuerzas, el equilibrio y el momento de una
--   fuerza, y el trabajo, la potencia y la energía mecánica.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','2°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las leyes de Newton, las fuerzas, el equilibrio y el momento de una fuerza y la energía mecánica, a través de la experimentación y la resolución de problemas, para comprender las causas del movimiento y su aplicación en la tecnología y la producción.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en dinámica, estática y energía mecánica. Verbo: Desarrollamos.'),
('Secundaria','Física','2°',2,1,
 'Investigamos las causas del movimiento aplicando las leyes de Newton, los diagramas de fuerzas, el momento de una fuerza y la conservación de la energía mecánica, mediante experimentos, para relacionar la física con las máquinas, la tecnología y la vida productiva.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','2°',2,
 'Las leyes de Newton',
 'La dinámica como estudio de las causas del movimiento. La primera ley de Newton (inercia). La segunda ley de Newton: la relación entre fuerza, masa y aceleración (F = m·a) y su unidad (newton). La tercera ley de Newton (acción y reacción). La masa como medida de la inercia. Aplicación de las leyes de Newton a situaciones del entorno (transporte, deporte, caídas).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',2,
 'Fuerzas y diagramas de cuerpo libre',
 'Las fuerzas que actúan sobre un cuerpo: peso, normal, fricción o rozamiento y tensión. El diagrama de cuerpo libre. La fuerza neta o resultante. La aplicación de la segunda ley de Newton al cálculo de la aceleración de un cuerpo. El rozamiento y su efecto en el movimiento. Resolución de problemas de cuerpos sobre superficies y planos del contexto productivo.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','2°',2,
 'El equilibrio y el momento de una fuerza',
 'La estática y el equilibrio de los cuerpos. Las condiciones de equilibrio. El momento o torque de una fuerza (M = F·d) y su efecto de rotación. La palanca y la ley de la palanca como aplicación del momento. El centro de gravedad y la estabilidad. Las aplicaciones del equilibrio en construcciones, herramientas y máquinas del contexto.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','2°',2,
 'Trabajo, potencia y energía mecánica',
 'El trabajo mecánico (W = F·d) y su unidad (joule). La potencia (P = W/t) y su unidad (watt). La energía mecánica: energía cinética (½m·v²) y energía potencial gravitatoria (m·g·h). El teorema del trabajo y la energía. La conservación de la energía mecánica. Aplicaciones a máquinas, caídas y movimientos del contexto y el uso eficiente de la energía.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las leyes que gobiernan el movimiento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='Las leyes de Newton';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Experimentamos: tiramos bruscamente de un papel bajo un objeto, empujamos cuerpos de distinta masa con la misma fuerza y observamos cómo al saltar nos impulsamos contra el suelo. Los estudiantes conversan sobre por qué un cuerpo en reposo tiende a seguir en reposo y por qué cuesta más mover lo más pesado. Recuperan las fuerzas de 1° y buscan las leyes que rigen el movimiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las TRES LEYES DE NEWTON: la PRIMERA (INERCIA), la SEGUNDA (F = m·a, con su unidad el NEWTON) que relaciona fuerza, masa y aceleración, y la TERCERA (ACCIÓN y REACCIÓN). Explicamos la MASA como medida de la inercia y aplicamos cada ley a situaciones del entorno (el cinturón de seguridad, empujar un carro, el retroceso de un arma o el impulso al caminar). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas con la segunda ley (calcular fuerza, masa o aceleración) y explican situaciones cotidianas identificando qué ley de Newton interviene. En grupos, diseñan una demostración sencilla (un globo-cohete para la tercera ley, un experimento de inercia) y la presentan explicando la ley que ilustra. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de Newton? ¿Cómo lo aprendí? ¿Cómo explican estas leyes lo que veo cada día? ¿Por qué el cinturón de seguridad se relaciona con la inercia? ¿Qué ley me costó más comprender? Valoramos el poder de la física para explicar con pocas leyes una enorme variedad de fenómenos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el poder explicativo de las leyes físicas y asume una actitud científica de curiosidad y argumentación con evidencias.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las tres leyes de Newton, la relación F = m·a y la masa como medida de la inercia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas con la segunda ley de Newton y explica fenómenos cotidianos identificando la ley que interviene.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las leyes que gobiernan el movimiento',
    'Estudio de las tres leyes de Newton con la resolución de problemas y demostraciones experimentales de cada ley.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las fuerzas en acción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='Fuerzas y diagramas de cuerpo libre';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Arrastramos una caja por el piso y sobre una rampa, primero rugosa y luego más lisa. Los estudiantes sienten que cuesta distinto y enumeran las fuerzas que actúan: la que aplican, el peso, el piso que sostiene, el rozamiento. Recuperan los vectores de la cinemática y descubren la necesidad de "dibujar" todas las fuerzas sobre un cuerpo para analizarlo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las FUERZAS sobre un cuerpo: PESO, NORMAL, FRICCIÓN o rozamiento y TENSIÓN. Aprendemos a trazar el DIAGRAMA DE CUERPO LIBRE y a calcular la FUERZA NETA o resultante. Aplicamos la SEGUNDA LEY DE NEWTON para hallar la aceleración de un cuerpo a partir de la fuerza neta, y estudiamos el efecto del ROZAMIENTO en el movimiento. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes trazan diagramas de cuerpo libre de distintas situaciones (un cuerpo arrastrado, un objeto colgado, un cuerpo en un plano) y calculan la fuerza neta y la aceleración. Investigan cómo el rozamiento ayuda (caminar, frenar) o estorba (desgaste) y proponen ejemplos del contexto productivo, presentando sus análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las fuerzas y los diagramas de cuerpo libre? ¿Cómo lo aprendí? ¿Por qué dibujar las fuerzas ayuda a entender y calcular el movimiento? ¿El rozamiento es siempre un estorbo? ¿Dónde veo estas fuerzas en el trabajo y la producción? Valoramos el análisis ordenado y sistemático como método para resolver problemas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra orden y método en el análisis de las fuerzas y valora el procedimiento sistemático para resolver problemas físicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las fuerzas peso, normal, fricción y tensión, el diagrama de cuerpo libre y la fuerza neta.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Traza diagramas de cuerpo libre, calcula la fuerza neta y la aceleración y analiza el efecto del rozamiento en el contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las fuerzas en acción',
    'Estudio de las fuerzas y los diagramas de cuerpo libre con el cálculo de la fuerza neta y el análisis del rozamiento.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El arte del equilibrio y la palanca"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='El equilibrio y el momento de una fuerza';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Jugamos con un subibaja o una regla apoyada en un lápiz, equilibrando objetos de distinto peso a distintas distancias. Los estudiantes descubren que un objeto liviano lejos del apoyo puede equilibrar a uno pesado cerca. Recuperan la palanca vista en 1° y se preguntan qué hace girar a un cuerpo. Descubren el momento de una fuerza. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la ESTÁTICA y las CONDICIONES DE EQUILIBRIO. Definimos el MOMENTO o TORQUE de una fuerza (M = F·d) y su efecto de ROTACIÓN. Estudiamos la LEY DE LA PALANCA como aplicación del equilibrio de momentos, y el CENTRO DE GRAVEDAD y la ESTABILIDAD. Relacionamos todo con construcciones, herramientas y máquinas (balanzas, grúas, tijeras) del contexto. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de equilibrio de palancas calculando fuerzas o distancias con la ley de la palanca, y construyen una balanza o un móvil equilibrado verificando el equilibrio de momentos. Analizan herramientas cotidianas (carretilla, pinza, balanza) identificando el apoyo, la fuerza y la resistencia, y presentan sus modelos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el equilibrio y el momento de una fuerza? ¿Cómo lo aprendí? ¿Por qué la distancia al apoyo es tan importante como la fuerza? ¿Cómo aplican esto las herramientas y las construcciones? ¿Dónde veo el equilibrio en la vida y en la naturaleza? Valoramos la física como base del diseño de herramientas y máquinas que facilitan el trabajo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física como base del diseño de herramientas y máquinas y demuestra precisión y creatividad en la construcción de modelos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las condiciones de equilibrio, el momento de una fuerza, la ley de la palanca y el centro de gravedad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de equilibrio con la ley de la palanca, construye un modelo equilibrado y analiza herramientas del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El arte del equilibrio y la palanca',
    'Estudio del equilibrio y el momento de una fuerza con la construcción de una balanza y el análisis de herramientas del contexto.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Trabajo, energía y potencia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='2°'
      AND trimestre=2 AND titulo='Trabajo, potencia y energía mecánica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Comparamos subir una carga por una escalera rápido o despacio, y dejar caer un objeto desde distintas alturas observando el "golpe" que produce. Los estudiantes notan que mover cosas "cuesta" y que un cuerpo en altura o en movimiento puede producir efectos. Recuperan el trabajo y la energía de 1° y los abordan ahora de forma cuantitativa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el TRABAJO mecánico (W = F·d, en JOULE) y la POTENCIA (P = W/t, en WATT). Definimos la ENERGÍA MECÁNICA: la energía CINÉTICA (½m·v²) y la POTENCIAL gravitatoria (m·g·h). Enunciamos el TEOREMA DEL TRABAJO Y LA ENERGÍA y la CONSERVACIÓN de la energía mecánica, y los aplicamos a caídas, péndulos y máquinas, vinculándolos con el uso eficiente de la energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas calculando trabajo, potencia, energía cinética y potencial, y aplican la conservación de la energía a un cuerpo que cae o a un péndulo (transformación de potencial en cinética). Realizan una experiencia (medir la potencia al subir una escalera) y la calculan, presentando sus resultados y reflexionando sobre el ahorro de energía. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo, la potencia y la energía mecánica? ¿Cómo lo aprendí? ¿Cómo se transforma la energía sin perderse? ¿Por qué importa el uso eficiente de la energía? ¿Cómo calculé mi propia potencia y qué significó? Valoramos la conservación de la energía como principio fundamental y el ahorro energético como responsabilidad con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la conservación de la energía y asume el ahorro energético como responsabilidad con la comunidad y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo, la potencia, la energía cinética y potencial y el principio de conservación de la energía mecánica.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Calcula trabajo, potencia y energía y aplica la conservación de la energía mecánica a caídas, péndulos y experiencias del contexto.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Trabajo, energía y potencia',
    'Estudio cuantitativo del trabajo, la potencia y la energía mecánica con la conservación de la energía y una medición de potencia propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '2°' AND c.trimestre = 2;
