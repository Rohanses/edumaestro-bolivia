-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ce — Secundaria · Física · 5° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 5° Sec T1 (cinemática) → la DINÁMICA y la ENERGÍA: las
--   leyes de Newton, la dinámica circular y la gravitación, el trabajo y la
--   energía, y la cantidad de movimiento.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','5°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de las leyes de Newton, la dinámica circular y la gravitación, el trabajo y la energía y la cantidad de movimiento, a través de la experimentación y la resolución rigurosa de problemas, para comprender las causas y las leyes de conservación del movimiento.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en dinámica, energía y conservación. Verbo: Desarrollamos.'),
('Secundaria','Física','5°',2,1,
 'Investigamos las causas del movimiento aplicando las leyes de Newton, la gravitación universal, la conservación de la energía y de la cantidad de movimiento, mediante experimentos y problemas, para relacionar la física con la tecnología, los astros y la seguridad.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y leyes de conservación. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','5°',2,
 'Las leyes de Newton y la dinámica',
 'Las tres leyes de Newton y su tratamiento vectorial. Las fuerzas: peso, normal, tensión, fricción (estática y cinética). El diagrama de cuerpo libre. La segunda ley de Newton aplicada a sistemas de cuerpos. El plano inclinado. Los sistemas de poleas y cuerpos enlazados. La fuerza de rozamiento y el coeficiente de fricción. La resolución rigurosa de problemas de dinámica del contexto productivo y tecnológico.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',2,
 'La dinámica circular y la gravitación universal',
 'La fuerza centrípeta (Fc = m·v²/r) y la dinámica del movimiento circular (curvas, peraltes, rotación). La ley de gravitación universal de Newton y el campo gravitatorio. El peso y la gravedad. Las leyes de Kepler del movimiento planetario. Los satélites y la velocidad orbital. El movimiento de los planetas y los astros. Las aplicaciones de la gravitación a la astronáutica y la comprensión del universo.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','5°',2,
 'El trabajo, la energía y la potencia',
 'El trabajo de una fuerza (incluido el trabajo de fuerzas variables, noción). La energía cinética y el teorema del trabajo y la energía. La energía potencial gravitatoria y elástica. La energía mecánica y su conservación. Las fuerzas conservativas y no conservativas (el rozamiento y la disipación). La potencia y el rendimiento. La resolución de problemas de energía y la aplicación al uso eficiente de la energía.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','5°',2,
 'La cantidad de movimiento y los choques',
 'La cantidad de movimiento o momento lineal y el impulso de una fuerza. La relación entre el impulso y el cambio de la cantidad de movimiento. El principio de conservación de la cantidad de movimiento en sistemas aislados. Los choques elásticos e inelásticos. La aplicación a la seguridad (airbag, cinturón), los deportes y la propulsión a reacción. La resolución de problemas de colisiones y conservación del momento.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las causas del movimiento: dinámica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='Las leyes de Newton y la dinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Arrastramos cuerpos sobre distintas superficies y por un plano inclinado, midiendo el esfuerzo. Los estudiantes identifican todas las fuerzas en juego. Recuperan las leyes de Newton de 2° y la dinámica, y las retoman con rigor vectorial, resolviendo sistemas de cuerpos con diagramas de cuerpo libre. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos las TRES LEYES DE NEWTON con tratamiento VECTORIAL y las FUERZAS (peso, normal, tensión, FRICCIÓN estática y cinética). Estudiamos el DIAGRAMA DE CUERPO LIBRE, la segunda ley aplicada a SISTEMAS DE CUERPOS, el PLANO INCLINADO, los sistemas de POLEAS y cuerpos enlazados y el COEFICIENTE DE FRICCIÓN, con resolución rigurosa de problemas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes trazan diagramas de cuerpo libre y resuelven problemas de dinámica con varios cuerpos (plano inclinado, poleas, cuerpos enlazados, fricción), calculando aceleraciones y tensiones. Diseñan o analizan un sistema mecánico real (una rampa, un montacargas) aplicando las leyes de Newton y presentan su solución. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las leyes de Newton y la dinámica? ¿Cómo lo aprendí? ¿Por qué el diagrama de cuerpo libre es clave? ¿Cómo influye el rozamiento? ¿Cómo aplico esto a máquinas y rampas? Valoramos el método riguroso y sistemático de la física para analizar y diseñar sistemas mecánicos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra orden y método y valora el procedimiento riguroso de la física para analizar y diseñar sistemas mecánicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende las leyes de Newton, las fuerzas, el diagrama de cuerpo libre, el plano inclinado y la fricción.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Traza diagramas de cuerpo libre y resuelve problemas de dinámica con varios cuerpos, plano inclinado, poleas y fricción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las causas del movimiento: dinámica',
    'Estudio riguroso de las leyes de Newton y la dinámica con diagramas de cuerpo libre y sistemas de cuerpos.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La fuerza de los astros: gravitación"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='La dinámica circular y la gravitación universal';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos por qué un auto derrapa en una curva, por qué las carreteras tienen peralte y cómo se mantiene un satélite en órbita. Los estudiantes relacionan el giro con una fuerza hacia el centro. Recuperan la fuerza centrípeta y la gravitación de 3° y las retoman con rigor, incluidas las leyes de Kepler. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la FUERZA CENTRÍPETA (Fc = m·v²/r) y la DINÁMICA del movimiento circular (curvas, PERALTES, rotación). Estudiamos la LEY DE GRAVITACIÓN UNIVERSAL y el CAMPO GRAVITATORIO, el peso y la gravedad, las LEYES DE KEPLER, los SATÉLITES y la VELOCIDAD ORBITAL y el movimiento de los planetas, con aplicaciones a la astronáutica y la comprensión del universo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de fuerza centrípeta (la velocidad máxima en una curva con peralte) y de gravitación (la fuerza entre cuerpos, la velocidad orbital de un satélite). Analizan con las leyes de Kepler el movimiento planetario y elaboran una explicación de cómo orbitan los satélites, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la dinámica circular y la gravitación? ¿Cómo lo aprendí? ¿Por qué una curva necesita peralte? ¿Cómo se mantiene un satélite en órbita? ¿Cómo unifica la gravitación la caída y el movimiento de los planetas? Valoramos la física como clave para comprender el cosmos y diseñar tecnología espacial. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra asombro ante el universo y valora la física como clave para comprender el cosmos y la tecnología espacial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la fuerza centrípeta, la dinámica circular, la gravitación universal, las leyes de Kepler y el movimiento orbital.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de fuerza centrípeta y gravitación y explica el movimiento orbital con las leyes de Kepler.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La fuerza de los astros: gravitación',
    'Estudio de la dinámica circular y la gravitación universal con las leyes de Kepler y el movimiento de los satélites.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Energía que se transforma y se conserva"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='El trabajo, la energía y la potencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos una montaña rusa o un péndulo y seguimos cómo la energía pasa de potencial a cinética y cómo el rozamiento la disipa. Los estudiantes describen las transformaciones. Recuperan el trabajo y la energía de 2°-3° y los retoman con rigor, distinguiendo fuerzas conservativas y no conservativas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos el TRABAJO de una fuerza (incluido el de fuerzas variables), la ENERGÍA CINÉTICA y el TEOREMA del trabajo y la energía, la energía POTENCIAL gravitatoria y ELÁSTICA, la ENERGÍA MECÁNICA y su CONSERVACIÓN, las fuerzas CONSERVATIVAS y NO CONSERVATIVAS (el rozamiento y la disipación) y la POTENCIA y el RENDIMIENTO, con el uso eficiente de la energía. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de conservación de la energía (con y sin rozamiento) y aplican el teorema del trabajo y la energía. Analizan un sistema real (una montaña rusa, una hidroeléctrica, un salto) siguiendo las transformaciones de energía y calculando su rendimiento, y presentan sus análisis con propuestas de eficiencia. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo, la energía y la potencia? ¿Cómo lo aprendí? ¿Por qué la energía se conserva aunque parte se disipe? ¿Qué diferencia hay entre fuerzas conservativas y no conservativas? ¿Por qué importa el rendimiento? Valoramos la conservación de la energía como principio fundamental y el ahorro energético como responsabilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la conservación de la energía como principio fundamental y asume el uso eficiente y el ahorro de energía.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo, el teorema trabajo-energía, la energía potencial, la conservación de la energía y la potencia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de conservación de la energía con rozamiento y analiza el rendimiento de un sistema real.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Energía que se transforma y se conserva',
    'Estudio riguroso del trabajo, la energía y su conservación con el análisis del rendimiento de un sistema real.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Choques y conservación del momento"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°'
      AND trimestre=2 AND titulo='La cantidad de movimiento y los choques';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Analizamos choques de bolas y el retroceso de un arma o un cohete, y cómo el airbag protege. Los estudiantes ven que el momento total se conserva. Recuperan la cantidad de movimiento de 3° y la retoman con rigor, aplicándola a choques elásticos e inelásticos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Sistematizamos la CANTIDAD DE MOVIMIENTO y el IMPULSO de una fuerza y su RELACIÓN, el principio de CONSERVACIÓN del momento lineal en sistemas AISLADOS y los CHOQUES ELÁSTICOS e INELÁSTICOS. Aplicamos todo a la SEGURIDAD (airbag, cinturón), los deportes y la PROPULSIÓN A REACCIÓN, con la resolución de problemas de colisiones. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes resuelven problemas de choques elásticos e inelásticos aplicando la conservación del momento (y de la energía en los elásticos). Analizan un caso real de colisión o de propulsión (un choque de vehículos, un cohete) y explican cómo el principio de conservación y el impulso protegen o impulsan, presentando sus cálculos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la cantidad de movimiento y los choques? ¿Cómo lo aprendí? ¿Por qué se conserva el momento en un choque? ¿Cómo protege el airbag mediante el impulso? ¿Cómo se impulsa un cohete? Valoramos la física aplicada a la seguridad y a la tecnología y las leyes de conservación como principios universales. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física aplicada a la seguridad y la tecnología y las leyes de conservación como principios universales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la cantidad de movimiento, el impulso, su conservación y los choques elásticos e inelásticos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Resuelve problemas de choques aplicando la conservación del momento y analiza un caso real de colisión o propulsión.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Choques y conservación del momento',
    'Estudio de la cantidad de movimiento y los choques con la conservación del momento y el análisis de una colisión o propulsión.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 5° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '5°' AND c.trimestre = 2;
