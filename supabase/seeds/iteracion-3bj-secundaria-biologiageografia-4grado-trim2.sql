-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3bj — Secundaria · Biología-Geografía · 4° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 4° Sec T1 (biología molecular) → las ciencias de la
--   Tierra: la geología y la tectónica, los minerales y las rocas, la
--   historia de la Tierra y la dinámica externa (atmósfera, hidrosfera, clima).
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','4°',2,1,
 'Desarrollamos la comprensión científica del planeta mediante el estudio de la geología y la tectónica de placas, los minerales y las rocas, la historia de la Tierra y la dinámica de la atmósfera y la hidrosfera, a través de la investigación, para fortalecer el pensamiento científico y el cuidado del territorio.',
 1, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante A: énfasis en geología, recursos, historia de la Tierra y clima. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','4°',2,1,
 'Investigamos la dinámica interna y externa de la Tierra, los minerales y las rocas, el tiempo geológico y los procesos atmosféricos y climáticos, relacionando las ciencias de la Tierra con los recursos y el territorio de Bolivia, para asumir una conciencia científica y ambiental.',
 2, ARRAY['Educación productiva territorial','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y relación ciencia-territorio. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','4°',2,
 'La geología y la tectónica de placas',
 'La geología como ciencia de la Tierra. La estructura interna de la Tierra (corteza, manto, núcleo). La teoría de la tectónica de placas y la deriva continental. Los bordes de placas (divergentes, convergentes, transformantes). La dinámica interna: los terremotos (sismología, escalas) y los volcanes. La formación de las montañas (orogénesis): los Andes. El riesgo sísmico y volcánico en Bolivia y los Andes.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',2,
 'Los minerales, las rocas y los recursos',
 'Los minerales: definición, propiedades y clasificación. Las rocas: ígneas, sedimentarias y metamórficas. El ciclo de las rocas. Los recursos minerales y energéticos del subsuelo. La geología de Bolivia y su riqueza mineral (estaño, plata, zinc, litio) e hidrocarburífera (gas). La explotación responsable de los recursos geológicos. La relación entre la geología, los recursos y el desarrollo productivo de Bolivia.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','4°',2,
 'La historia de la Tierra y los fósiles',
 'El origen y la edad de la Tierra. El tiempo geológico y su escala (eones, eras, períodos). Los grandes acontecimientos de la historia de la Tierra (la aparición de la vida, las grandes extinciones). Los fósiles y la paleontología: cómo se forman y qué nos dicen. La datación de las rocas y los estratos. Los fósiles de Bolivia (las huellas de dinosaurios de Cal Orck''o). La Tierra como un planeta en constante cambio.',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','4°',2,
 'La atmósfera, la hidrosfera y el clima',
 'La dinámica externa de la Tierra. La atmósfera: capas, composición y fenómenos. La hidrosfera: el ciclo del agua y las masas de agua. La energía solar y la circulación atmosférica. El tiempo y el clima: los factores y los elementos. Los grandes climas del mundo y los biomas. La meteorología y la predicción. La modelación del relieve por los agentes externos (erosión). El clima de Bolivia y sus pisos ecológicos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "La Tierra en movimiento: tectónica de placas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='La geología y la tectónica de placas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa del mundo y notamos que las costas de África y Sudamérica "encajan" como un rompecabezas. Hablamos de terremotos y volcanes recientes y de cómo se formó la cordillera de los Andes. Los estudiantes recuperan la estructura de la Tierra de 1° y descubren la tectónica de placas que explica la dinámica del planeta. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOLOGÍA y la ESTRUCTURA INTERNA de la Tierra (corteza, manto, núcleo). Estudiamos la TECTÓNICA DE PLACAS y la DERIVA CONTINENTAL, los BORDES de placas (divergentes, convergentes, transformantes), la dinámica interna (los TERREMOTOS, su sismología y escalas, y los VOLCANES) y la formación de las MONTAÑAS (orogénesis de los ANDES), con el riesgo sísmico y volcánico en Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa o esquema de las placas tectónicas y los bordes, señalando dónde se ubican Bolivia y los Andes, y explican con la tectónica un fenómeno real (un terremoto, un volcán, la formación de los Andes). Investigan el riesgo sísmico de su región y proponen medidas de prevención, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la tectónica de placas? ¿Cómo lo aprendí? ¿Cómo explica una sola teoría los terremotos, los volcanes y las montañas? ¿Por qué los Andes existen? ¿Cómo me preparo ante el riesgo sísmico? Valoramos las ciencias de la Tierra para comprender nuestro planeta y prevenir desastres. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora las ciencias de la Tierra para comprender el planeta y asume actitudes de prevención ante el riesgo sísmico y volcánico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la estructura interna de la Tierra, la tectónica de placas, los terremotos, los volcanes y la orogénesis.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa de placas tectónicas, explica un fenómeno geológico e investiga el riesgo sísmico de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La Tierra en movimiento: tectónica de placas',
    'Estudio de la geología y la tectónica de placas con un mapa de placas y el análisis del riesgo sísmico de la región.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Minerales y rocas: la riqueza del subsuelo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='Los minerales, las rocas y los recursos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos muestras de rocas y minerales (o imágenes) y conversamos sobre la histórica riqueza minera de Bolivia: la plata del Cerro Rico, el estaño, el litio. Los estudiantes distinguen rocas y minerales del entorno. Recuperan la tectónica y los recursos de Bolivia ya vistos y profundizan en los minerales, las rocas y su aprovechamiento. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los MINERALES (definición, propiedades y clasificación) y las ROCAS (ÍGNEAS, SEDIMENTARIAS y METAMÓRFICAS) y el CICLO DE LAS ROCAS. Estudiamos los RECURSOS minerales y energéticos del subsuelo y la geología de BOLIVIA y su riqueza mineral (estaño, plata, zinc, LITIO) e hidrocarburífera (gas), con la explotación RESPONSABLE y su relación con el desarrollo productivo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes clasifican rocas y minerales por sus propiedades y elaboran un esquema del ciclo de las rocas. Investigan un recurso geológico de Bolivia (su origen geológico, su explotación, su importancia económica y su impacto ambiental) y proponen criterios de aprovechamiento responsable, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los minerales, las rocas y los recursos? ¿Cómo lo aprendí? ¿Por qué Bolivia es rica en minerales? ¿Cómo se forman a lo largo de millones de años? ¿Cómo aprovecharlos de forma responsable y sostenible? Valoramos la riqueza geológica de Bolivia y el compromiso con su aprovechamiento responsable para las futuras generaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la riqueza geológica de Bolivia y asume el compromiso con su aprovechamiento responsable y sostenible.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los minerales, los tipos de rocas, el ciclo de las rocas y los recursos geológicos de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica rocas y minerales, esquematiza el ciclo de las rocas e investiga un recurso geológico de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Minerales y rocas: la riqueza del subsuelo',
    'Estudio de los minerales, las rocas y el ciclo de las rocas con la investigación de un recurso geológico de Bolivia.',
    'productiva', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El libro de la Tierra: tiempo geológico y fósiles"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='La historia de la Tierra y los fósiles';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hablamos de las huellas de dinosaurios de Cal Orck''o en Sucre y de los fósiles. Los estudiantes se preguntan cómo sabemos qué pasó hace millones de años, si nadie estuvo allí. Recuperan la evolución de 3° y descubren que las rocas y los fósiles son el "libro" que guarda la historia de la Tierra y de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el ORIGEN y la EDAD de la Tierra y el TIEMPO GEOLÓGICO y su escala (eones, ERAS, períodos). Estudiamos los grandes ACONTECIMIENTOS de la historia de la Tierra (la aparición de la vida, las grandes EXTINCIONES), los FÓSILES y la PALEONTOLOGÍA (cómo se forman y qué nos dicen), la DATACIÓN de las rocas y los ESTRATOS, y los fósiles de Bolivia (Cal Orck''o), como un planeta en cambio constante. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen una línea de tiempo geológico a escala (donde la historia humana ocupa apenas un instante) ubicando los grandes acontecimientos. Investigan un fósil o un sitio paleontológico de Bolivia y elaboran una ficha explicando qué nos enseña sobre el pasado, que presentan valorando el patrimonio paleontológico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la historia de la Tierra y los fósiles? ¿Cómo lo aprendí? ¿Qué tan reciente es la humanidad en la historia del planeta? ¿Qué nos enseñan los fósiles? ¿Por qué cuidar el patrimonio paleontológico? Valoramos la inmensidad del tiempo geológico y el patrimonio fósil de Bolivia como memoria de la vida en la Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la inmensidad del tiempo geológico y el patrimonio fósil de Bolivia como memoria de la vida en la Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el tiempo geológico, las eras, las grandes extinciones, los fósiles y la datación de las rocas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Construye una línea de tiempo geológico a escala e investiga un fósil o sitio paleontológico de Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El libro de la Tierra: tiempo geológico y fósiles',
    'Estudio de la historia de la Tierra y los fósiles con una línea de tiempo geológico y la investigación de un sitio paleontológico de Bolivia.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Aire, agua y clima: la dinámica externa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°'
      AND trimestre=2 AND titulo='La atmósfera, la hidrosfera y el clima';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos el estado del tiempo de la semana y conversamos sobre por qué el altiplano es frío y los llanos cálidos, aunque estén en el mismo país. Los estudiantes relacionan el Sol, el aire, el agua y el relieve con el clima. Recuperan la atmósfera y los climas de Bolivia ya vistos y profundizan en la dinámica externa de la Tierra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la DINÁMICA EXTERNA: la ATMÓSFERA (capas, composición, fenómenos), la HIDROSFERA (el CICLO DEL AGUA y las masas de agua), la ENERGÍA SOLAR y la CIRCULACIÓN ATMOSFÉRICA. Distinguimos el TIEMPO y el CLIMA (factores y elementos), los grandes CLIMAS del mundo y los BIOMAS, la METEOROLOGÍA, la EROSIÓN y el modelado del relieve, y el clima de Bolivia y sus PISOS ECOLÓGICOS. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes interpretan climogramas o mapas climáticos y explican el clima de una región de Bolivia según sus factores (latitud, altitud, relieve). Realizan un registro meteorológico sencillo de varios días (temperatura, viento, nubosidad) y lo analizan, relacionando el clima con la vida y la producción, y presentan sus resultados. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la atmósfera, la hidrosfera y el clima? ¿Cómo lo aprendí? ¿Por qué el clima varía tanto en Bolivia? ¿Cuál es la diferencia entre tiempo y clima? ¿Cómo influye el clima en la vida y la producción? Valoramos la comprensión del clima para adaptarnos, producir y cuidar el equilibrio de la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la comprensión del clima para adaptarse y producir y asume el cuidado del equilibrio de la atmósfera y la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la atmósfera, la hidrosfera, el ciclo del agua, la diferencia entre tiempo y clima y los climas del mundo y de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta climogramas, explica el clima de una región de Bolivia y realiza y analiza un registro meteorológico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Aire, agua y clima: la dinámica externa',
    'Estudio de la atmósfera, la hidrosfera y el clima con la interpretación de climogramas y un registro meteorológico del contexto.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 4° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '4°' AND c.trimestre = 2;
