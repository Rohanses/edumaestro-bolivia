-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ca — Secundaria · Biología-Geografía · 5° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec → la anatomía y fisiología humana I (la nutrición:
--   digestivo, respiratorio, circulatorio y excretor) y la geografía física
--   de Bolivia en profundidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','5°',1,1,
 'Desarrollamos la comprensión científica del cuerpo humano y del territorio mediante el estudio de los sistemas de nutrición y la geografía física de Bolivia, a través de la investigación, para fortalecer el autocuidado, el pensamiento científico y la valoración del territorio.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en los sistemas de nutrición y la geografía de Bolivia. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','5°',1,1,
 'Investigamos la anatomía y la fisiología de los sistemas de nutrición del cuerpo humano y la geografía física del territorio boliviano, relacionando la biología y la geografía con la salud y la identidad territorial, para asumir una conciencia científica y del cuidado de la vida.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis en investigación, salud y territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','5°',1,
 'El sistema digestivo y la nutrición',
 'La nutrición humana y los nutrientes. La anatomía del sistema digestivo: la boca, el esófago, el estómago, el intestino delgado y grueso, y las glándulas anexas (hígado, páncreas). La fisiología de la digestión: la digestión mecánica y química y la absorción de los nutrientes. El metabolismo. Los trastornos digestivos y la alimentación saludable. La nutrición y los alimentos de Bolivia. El cuidado del sistema digestivo.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',1,
 'El sistema respiratorio y el intercambio gaseoso',
 'La anatomía del sistema respiratorio: las vías respiratorias, los pulmones y los alvéolos. La fisiología de la respiración: la ventilación pulmonar (inspiración y espiración) y el intercambio gaseoso (hematosis). El transporte de oxígeno y dióxido de carbono. La respiración celular y su relación con la respiración pulmonar. La adaptación a la altura (el altiplano boliviano). Las enfermedades respiratorias y el cuidado de los pulmones (el tabaco).',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','5°',1,
 'El sistema circulatorio y el excretor',
 'La anatomía del sistema circulatorio: el corazón, los vasos sanguíneos (arterias, venas, capilares) y la sangre. La fisiología de la circulación: el ciclo cardíaco, la circulación mayor y menor y la presión arterial. Los grupos sanguíneos y la transfusión. El sistema excretor: los riñones y la formación de la orina; la homeostasis. Las enfermedades cardiovasculares y renales y su prevención. El cuidado de la salud cardiovascular.',
 4, 6, 'Educación inclusiva', ''),
('Secundaria','Biología-Geografía','5°',1,
 'La geografía física de Bolivia',
 'El territorio boliviano: ubicación, límites y extensión. El relieve de Bolivia (cordilleras, Altiplano, valles, llanos, escudo precámbrico). La hidrografía: las cuencas (del Amazonas, del Plata y endorreica). Los climas y los pisos ecológicos. Las ecorregiones y la megadiversidad de Bolivia. La relación entre el medio físico, la vida y las actividades humanas. La interpretación de mapas físicos del país y el uso de tecnologías geográficas (SIG, nociones).',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Del alimento a la energía: el sistema digestivo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='El sistema digestivo y la nutrición';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Seguimos el recorrido de un alimento desde la boca hasta su absorción y nos preguntamos cómo el cuerpo "deshace" la comida y aprovecha sus nutrientes. Los estudiantes reconocen los órganos digestivos. Recuperan la nutrición de 2°-3° y la profundizan en la anatomía y la fisiología detallada del sistema digestivo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la NUTRICIÓN humana y la ANATOMÍA del sistema DIGESTIVO (boca, esófago, ESTÓMAGO, intestino delgado y grueso, glándulas anexas: HÍGADO, PÁNCREAS). Estudiamos la FISIOLOGÍA de la digestión (mecánica y QUÍMICA) y la ABSORCIÓN de nutrientes, el METABOLISMO, los trastornos digestivos y la alimentación saludable con los alimentos de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema o modelo del sistema digestivo señalando la función de cada órgano y el destino de cada nutriente. Analizan una dieta real y proponen mejoras para cuidar el sistema digestivo, relacionando la nutrición con los alimentos nativos de Bolivia, y presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema digestivo y la nutrición? ¿Cómo lo aprendí? ¿Cómo transforma el cuerpo el alimento en nutrientes? ¿Qué hábitos cuidan mi digestión? ¿Cómo me alimento mejor con productos de Bolivia? Valoramos el conocimiento del cuerpo para el autocuidado y una alimentación saludable. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento del cuerpo para el autocuidado y asume hábitos de alimentación saludable con productos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y la fisiología del sistema digestivo, la digestión, la absorción de nutrientes y el metabolismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema digestivo y sus funciones y analiza una dieta proponiendo mejoras de autocuidado.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Del alimento a la energía: el sistema digestivo',
    'Estudio de la anatomía y fisiología del sistema digestivo con un modelo y el análisis de una dieta saludable.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El aliento de la vida: el sistema respiratorio"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='El sistema respiratorio y el intercambio gaseoso';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Medimos cuántas respiraciones damos por minuto en reposo y tras correr, y conversamos sobre por qué nos cuesta respirar en el altiplano. Los estudiantes relacionan el aire, los pulmones y la energía. Recuperan la hidrósfera-atmósfera y la respiración de 1°-2° y profundizan en la fisiología respiratoria y la adaptación a la altura. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ANATOMÍA del sistema RESPIRATORIO (vías respiratorias, PULMONES, ALVÉOLOS) y la FISIOLOGÍA de la respiración: la VENTILACIÓN (inspiración y espiración) y el INTERCAMBIO GASEOSO (hematosis), el TRANSPORTE de O₂ y CO₂ y la relación con la respiración CELULAR. Estudiamos la ADAPTACIÓN A LA ALTURA (el altiplano), las enfermedades respiratorias y el cuidado de los pulmones (el tabaco). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema del sistema respiratorio y explican el intercambio gaseoso en los alvéolos. Investigan cómo el cuerpo de los habitantes del altiplano se adapta a la altura (más glóbulos rojos) y elaboran recomendaciones de cuidado respiratorio (contra el tabaco y la contaminación), que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el sistema respiratorio? ¿Cómo lo aprendí? ¿Cómo llega el oxígeno del aire a mis células? ¿Cómo nos adaptamos a la altura del altiplano? ¿Cómo cuido mis pulmones? Valoramos el conocimiento de la respiración para el autocuidado y la admiración por la adaptación de los pueblos andinos a la altura. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el autocuidado respiratorio y admira la adaptación de los pueblos andinos a la altura como expresión de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y fisiología del sistema respiratorio, el intercambio gaseoso y la adaptación a la altura.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa el sistema respiratorio, explica el intercambio gaseoso e investiga la adaptación a la altura.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El aliento de la vida: el sistema respiratorio',
    'Estudio del sistema respiratorio y el intercambio gaseoso con la investigación de la adaptación a la altura del altiplano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El río de la vida: circulación y excreción"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='El sistema circulatorio y el excretor';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Tomamos nuestro pulso y sentimos los latidos del corazón, y conversamos sobre cómo la sangre llega a todo el cuerpo y cómo se eliminan los desechos. Los estudiantes reconocen el corazón, los vasos y los riñones. Recuperan la nutrición y el transporte de 2°-3° y profundizan en la fisiología circulatoria y excretora. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ANATOMÍA del sistema CIRCULATORIO (CORAZÓN, arterias, venas, capilares, SANGRE) y la FISIOLOGÍA: el CICLO CARDÍACO, la circulación MAYOR y MENOR y la PRESIÓN ARTERIAL, los GRUPOS SANGUÍNEOS y la transfusión. Estudiamos el sistema EXCRETOR (RIÑONES, formación de la orina, HOMEOSTASIS), las enfermedades cardiovasculares y renales y su prevención. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de la circulación mayor y menor y de la función de los riñones, y miden e interpretan la frecuencia cardíaca y la presión (si es posible). Investigan un factor de riesgo cardiovascular (sedentarismo, sal, estrés) y proponen hábitos de prevención cardiovascular y renal, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la circulación y la excreción? ¿Cómo lo aprendí? ¿Cómo llega la sangre y se eliminan los desechos? ¿Qué cuida mi corazón y mis riñones? ¿Por qué es importante donar sangre? Valoramos el conocimiento del cuerpo para prevenir enfermedades y la solidaridad de la donación de sangre. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la prevención de enfermedades cardiovasculares y la solidaridad de la donación de sangre y asume hábitos saludables.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la anatomía y fisiología del sistema circulatorio y el excretor, la circulación, los grupos sanguíneos y la homeostasis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Representa la circulación y la función renal e investiga un factor de riesgo cardiovascular proponiendo prevención.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El río de la vida: circulación y excreción',
    'Estudio de los sistemas circulatorio y excretor con la medición de signos vitales y la prevención cardiovascular.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El territorio boliviano en profundidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='5°'
      AND trimestre=1 AND titulo='La geografía física de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa físico de Bolivia e imágenes de sus paisajes (cordilleras, altiplano, valles, llanos, escudo precámbrico). Los estudiantes ubican su región y comentan la diversidad del país. Recuperan la geografía física de Bolivia de 3° y la profundizan con las cuencas, los pisos ecológicos y las herramientas geográficas. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA FÍSICA de Bolivia: ubicación, límites y extensión, el RELIEVE (cordilleras, ALTIPLANO, valles, llanos, ESCUDO PRECÁMBRICO), la HIDROGRAFÍA (cuencas del AMAZONAS, del PLATA y ENDORREICA), los CLIMAS y PISOS ECOLÓGICOS y las ECORREGIONES y la MEGADIVERSIDAD. Analizamos la relación entre el medio físico, la vida y las actividades humanas con mapas y tecnologías geográficas (SIG). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa físico temático de Bolivia (relieve, cuencas, ecorregiones) y una caracterización detallada de su ecorregión, relacionando el medio físico con la vida y las actividades productivas. Investigan el uso de tecnologías geográficas (mapas digitales, SIG) y presentan sus trabajos valorando el territorio. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia tiene una geografía tan diversa? ¿Cómo influye el medio físico en la vida y la producción? ¿Cómo me ayudan las tecnologías geográficas? Valoramos la diversidad geográfica de Bolivia como riqueza natural y base de la identidad y la producción territorial. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad geográfica de Bolivia como riqueza natural y base de la identidad y la producción territorial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el relieve, la hidrografía, los pisos ecológicos y las ecorregiones de Bolivia y las tecnologías geográficas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa físico temático de Bolivia y caracteriza su ecorregión relacionando el medio físico con la producción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El territorio boliviano en profundidad',
    'Estudio de la geografía física de Bolivia con un mapa temático y la caracterización detallada de la ecorregión propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 5° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '5°' AND c.trimestre = 1;
