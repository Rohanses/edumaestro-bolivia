-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3n — Secundaria · Química · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: cambios físicos y químicos, los compuestos
--   químicos, la química del agua y el aire y los gases.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Química','1°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio de los cambios físicos y químicos, los compuestos químicos, la química del agua y el aire, a través de la experimentación, para comprender las transformaciones de la materia y su cuidado en el entorno.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en cambios, compuestos, agua y aire. Verbo: Desarrollamos.'),
('Secundaria','Química','1°',2,1,
 'Investigamos las reacciones químicas, la composición de los compuestos y la química del agua y el aire, mediante experimentos, para relacionar la química con la salud, el ambiente y el cuidado de los recursos de Bolivia.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis experimental y cuidado del ambiente. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Química','1°',2,
 'Cambios físicos y químicos',
 'Los cambios físicos (no cambian la sustancia: romper, derretir, disolver) y los cambios químicos o reacciones (forman nuevas sustancias). Los indicadores de una reacción química: cambio de color, formación de gas, precipitado, cambio de temperatura, emisión de luz. Las reacciones cotidianas: combustión, oxidación, fermentación. Los reactivos y los productos.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',2,
 'Los compuestos químicos',
 'Los átomos se unen para formar moléculas y compuestos. Los enlaces químicos (noción: iónico y covalente). Las fórmulas químicas y su lectura (H₂O, CO₂, NaCl). Los elementos y compuestos más comunes en la vida diaria. Nociones de nomenclatura sencilla (óxidos, sales comunes). La importancia de los compuestos en los alimentos, los materiales y el cuerpo.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Química','1°',2,
 'La química del agua',
 'El agua: su composición química (H₂O) y sus propiedades (disolvente universal, tensión superficial, estados). La importancia del agua para la vida. El agua potable y su tratamiento (potabilización). La contaminación del agua y sus causas y consecuencias. El cuidado del agua dulce en Bolivia. La calidad del agua y la salud.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Química','1°',2,
 'El aire y los gases',
 'El aire como mezcla de gases (nitrógeno, oxígeno, dióxido de carbono y otros). Las propiedades de los gases. El oxígeno y la combustión; el dióxido de carbono. La oxidación (formación de óxidos, la corrosión del hierro). La contaminación del aire y el efecto invernadero. El cuidado del aire y la importancia de las plantas. La química en la atmósfera.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Reacciones que transforman"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='Cambios físicos y químicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Mostramos varios procesos: doblar un papel, derretir hielo, oxidar un clavo, mezclar bicarbonato con vinagre, quemar un fósforo. Los estudiantes observan cuáles producen una sustancia nueva y cuáles no. Plantean cómo distinguir un cambio físico de uno químico. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Distinguimos el CAMBIO FÍSICO (no cambia la sustancia) del CAMBIO QUÍMICO o REACCIÓN (forma nuevas sustancias). Estudiamos los INDICADORES de una reacción (cambio de color, gas, precipitado, cambio de temperatura, luz) y los REACTIVOS y PRODUCTOS. Conocemos reacciones cotidianas: COMBUSTIÓN, OXIDACIÓN y FERMENTACIÓN. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan experimentos seguros (bicarbonato + vinagre, oxidación de un clavo, disolución de sal) y clasifican cada proceso como cambio físico o químico, identificando los indicadores de reacción. Registran todo en una bitácora científica y reconocen reactivos y productos. Presentan sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los cambios físicos y químicos? ¿Cómo lo aprendí experimentando? ¿Cómo sé que ocurrió una reacción química? ¿Qué reacciones veo al cocinar o en la naturaleza? Valoramos la observación cuidadosa y el método científico. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra rigor, cuidado y seguridad en los experimentos y valora la observación como base del trabajo científico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la diferencia entre cambio físico y químico, los indicadores de reacción y los reactivos y productos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Realiza experimentos, clasifica procesos en cambios físicos y químicos e identifica los indicadores de reacción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reacciones que transforman',
    'Estudio de los cambios físicos y químicos con experimentos seguros y la identificación de indicadores de reacción.',
    'investigativa', 6, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Cómo se unen los átomos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='Los compuestos químicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Mostramos sustancias cotidianas y sus fórmulas: agua (H₂O), sal (NaCl), gas de la respiración (CO₂). Los estudiantes observan que las fórmulas indican de qué átomos están hechas. Plantean: ¿cómo se unen los átomos para formar estas sustancias? Recuperan lo aprendido sobre el átomo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos cómo los ÁTOMOS se unen para formar MOLÉCULAS y COMPUESTOS mediante ENLACES químicos (noción de iónico y covalente). Aprendemos a leer las FÓRMULAS QUÍMICAS (H₂O, CO₂, NaCl) y conocemos compuestos comunes de la vida diaria. Vemos nociones de NOMENCLATURA sencilla (óxidos, sales) y la importancia de los compuestos en los alimentos, los materiales y el cuerpo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen modelos moleculares sencillos (con plastilina o esferas) de compuestos comunes (agua, dióxido de carbono, sal) e interpretan sus fórmulas indicando qué átomos y cuántos los forman. En grupos investigan un compuesto presente en la vida diaria (la sal, el azúcar, el bicarbonato) y su uso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los compuestos químicos? ¿Cómo lo aprendí? ¿Qué me dice una fórmula química? ¿Qué compuestos uso cada día? Valoramos la química para comprender de qué están hechas las cosas que nos rodean. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Demuestra interés por comprender la composición de la materia y valora la química en la vida cotidiana.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende cómo se unen los átomos en moléculas y compuestos, los enlaces (noción) y la lectura de fórmulas químicas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye modelos moleculares, interpreta fórmulas químicas e investiga un compuesto de la vida diaria.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cómo se unen los átomos',
    'Estudio de los compuestos químicos y las fórmulas con la construcción de modelos moleculares de sustancias comunes.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El agua, molécula de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='La química del agua';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Disolvemos distintas sustancias en agua (sal, azúcar, aceite) y observamos qué pasa. Comprobamos la tensión superficial (una aguja que flota, gotas que se juntan). Conversamos sobre el agua que consumimos y su calidad. Los estudiantes plantean por qué el agua es tan especial para la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos el AGUA: su composición (H₂O) y propiedades (disolvente universal, tensión superficial, sus estados). Comprendemos su importancia para la VIDA. Conocemos el agua POTABLE y su TRATAMIENTO (potabilización), la CONTAMINACIÓN del agua (causas y consecuencias) y el cuidado del agua dulce en Bolivia, y la relación entre la calidad del agua y la SALUD. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes construyen un filtro casero de agua (con arena, grava, carbón) y observan cómo mejora el agua turbia, explicando el proceso. Investigan un problema real del agua en Bolivia (contaminación minera, falta de agua potable) y proponen acciones de cuidado en una campaña. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la química del agua? ¿Cómo lo aprendí construyendo el filtro? ¿Por qué el agua es la molécula de la vida? ¿Cómo cuido el agua y evito contaminarla? Valoramos el agua como recurso vital y nuestra responsabilidad de protegerla. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el agua como recurso vital y asume compromisos para su cuidado y la prevención de la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la composición y propiedades del agua, su potabilización y los problemas de contaminación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Construye un filtro de agua, explica la potabilización e investiga un problema del agua de Bolivia con propuestas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El agua, molécula de la vida',
    'Estudio de la química del agua con un filtro casero y una campaña sobre el cuidado del agua en Bolivia.',
    'investigativa', 6, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El aire que respiramos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='1°'
      AND trimestre=2 AND titulo='El aire y los gases';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Práctica',
   'Encendemos una vela y la tapamos con un vaso para ver cómo se apaga al acabarse el oxígeno. Inflamos un globo para "atrapar" aire. Observamos un clavo oxidado. Los estudiantes plantean de qué está hecho el aire y qué papel cumple el oxígeno en la combustión y la oxidación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Teoría',
   'Estudiamos el AIRE como MEZCLA de gases (nitrógeno, oxígeno, dióxido de carbono y otros) y las propiedades de los GASES. Profundizamos en el OXÍGENO y la COMBUSTIÓN y en el DIÓXIDO DE CARBONO. Estudiamos la OXIDACIÓN (óxidos, corrosión del hierro), la CONTAMINACIÓN del aire y el EFECTO INVERNADERO, y el cuidado del aire y el papel de las plantas. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Producción',
   'Los estudiantes realizan el experimento de la vela y el vaso midiendo el tiempo, y observan la oxidación de clavos en distintas condiciones (seco, húmedo) durante varios días. Registran los resultados y los explican químicamente. En grupos investigan la contaminación del aire en su ciudad y proponen acciones para mejorarla. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Química','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el aire y los gases? ¿Cómo lo aprendí experimentando? ¿Qué papel cumple el oxígeno en la combustión y la oxidación? ¿Cómo cuido el aire que respiro? Valoramos el aire limpio como esencial para la vida y la importancia de las plantas y el cuidado ambiental. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SER',
   'Valora el aire limpio como esencial para la vida y asume actitudes de cuidado del ambiente y prevención de la contaminación.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','SABER',
   'Comprende la composición del aire, las propiedades de los gases, la combustión, la oxidación y la contaminación del aire.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Química','HACER',
   'Experimenta con la combustión y la oxidación, registra y explica los resultados e investiga la contaminación del aire.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El aire que respiramos',
    'Estudio del aire y los gases con experimentos de combustión y oxidación y una investigación sobre la contaminación del aire.',
    'investigativa', 6, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Química 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Química' AND c.grado = '1°' AND c.trimestre = 2;
