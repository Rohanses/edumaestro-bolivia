-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Cosmovisiones, Filosofía y Psicología · 4° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Cosmovisiones, Filosofía y Psicología, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Filosofia oriental de la India: Vedas, hinduismo y budismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Filosofia oriental de la India: Vedas, hinduismo y budismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Filosofia oriental de la India: Vedas, hinduismo y budismo',
      'Filosofia oriental de la India: Vedas y Upanishads como textos sagrados, hinduismo (Brahma, atman, maya, karma, samsara) y budismo (Siddhartha Gautama, cuatro nobles verdades, nirvana) como caminos de salvacion.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Leemos un aforismo del Bhagavad Gita y conversamos sobre su significado para nuestra vida (deber, perfeccion), anotando nuestras reflexiones en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA DE LA INDIA: Vedas, Upanishads, hinduismo (Brahma, atman, karma), budismo (Siddhartha, nobles verdades, nirvana), para comprender la salvacion oriental. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre la filosofia de la India, con sus textos y diferencias entre hinduismo y budismo, socializando con participacion respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia de la India? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos las filosofias orientales como caminos de sabiduria universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las filosofias orientales como caminos de sabiduria universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia de la India: Vedas, hinduismo, budismo y sus conceptos clave.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre la filosofia de la India con textos y conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La sabiduria de la India: del Vedas al budismo.',
      'Analizamos la filosofia oriental de la India: Vedas, hinduismo y budismo.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Filosofia china: confucianismo, taoismo y yin-yang
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Filosofia china: confucianismo, taoismo y yin-yang';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Filosofia china: confucianismo, taoismo y yin-yang',
      'Filosofia china: confucianismo (Confucio, moralidad, armonia social), taoismo (Lao-Tse, Tao, flujo natural), moismo (Mozi, amor universal) y el principio del yin-yang como equilibrio de fuerzas complementarias.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Observamos el simbolo del yin-yang e identificamos dos opuestos complementarios en nuestra vida (estudio/descanso, trabajo/familia), anotando como los equilibramos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA CHINA: confucianismo (Confucio), taoismo (Lao-Tse, Tao), moismo (amor universal), yin-yang (equilibrio), para comprender el pensamiento oriental. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En parejas elaboramos un cuadro comparativo de confucianismo y taoismo con sus fundadores, ideas y aplicacion actual, y lo socializamos en clase con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia china? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el equilibrio yin-yang como modelo de complementariedad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el principio del yin-yang como modelo de equilibrio y complementariedad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia china: confucianismo, taoismo, moismo y el principio yin-yang.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos sobre confucianismo y taoismo con fundadores e ideas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Equilibrio y armonia: la sabiduria china.',
      'Analizamos la filosofia china: confucianismo, taoismo y el principio yin-yang.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Filosofias del Abya Yala: Maya, Inca y Tawantinsuyo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Filosofias del Abya Yala: Maya, Inca y Tawantinsuyo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Filosofias del Abya Yala: Maya, Inca y Tawantinsuyo',
      'Filosofias del Abya Yala: civilizacion Maya (astronomia, calendario, Teotihuacan), filosofia Inca (Tawantinsuyo, cuatro suyus, Pacha, tres dimensiones: Janaqpacha, Kaypacha, Ukhupacha) y principios eticos (ama suwa, ama llulla).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un principio etico inca (ama suwa, ama llulla, ama qhella) que practiquemos en nuestra familia y registramos como lo vivimos en el cuaderno con ejemplos concretos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las FILOSOFIAS DE ABYA YALA: Maya (astronomia, calendario), Inca (Tawantinsuyo, suyus, Pacha, ama suwa, ama llulla), para valorar nuestra sabiduria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa del Tawantinsuyo con sus suyus y principios eticos, comparandolo con nuestra comunidad actual, y lo socializamos con participacion orgullosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las filosofias del Abya Yala? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la sabiduria de nuestros abuelos como patrimonio vivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la sabiduria de los pueblos Maya e Inca como patrimonio vivo de America.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las filosofias Maya e Inca, el Tawantinsuyo y sus principios eticos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas del Tawantinsuyo con suyus y principios eticos comparados con su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La sabiduria de nuestros abuelos: Mayas e Incas.',
      'Analizamos las filosofias Maya e Inca del Abya Yala y su cosmovision.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Saberes, epistemologia y tecnologia indigena originaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Saberes, epistemologia y tecnologia indigena originaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Saberes, epistemologia y tecnologia indigena originaria',
      'Saberes y conocimientos de los pueblos originarios: amawta/yatiri como sabios, epistemologia indigena (amuyu, chuyma, qamasa), y tecnologias: agricultura (camellones), astronomia (Puerta del Sol), matematica (quipus), medicina (kallawayas).',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Investigamos una tecnologia indigena que se use aun en nuestra region (quipus, camellones, medicina kallawaya) y registramos como funciona y por que es importante en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los SABERES INDIGENAS: amawta, yatiri, epistemologia (amuyu, chuyma), tecnologias (camellones, quipus, medicina kallawaya), para valorar la ciencia indigena. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un catalogo ilustrado de tecnologias indigenas con su funcionamiento y uso actual, y lo socializamos con participacion investigativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los saberes indigenas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la ciencia indigena como aporte al conocimiento universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la ciencia indigena como aporte al conocimiento universal de la humanidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los saberes indigenas, la epistemologia y las tecnologias originarias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora catalogos ilustrados de tecnologias indigenas con funcionamiento y uso actual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La ciencia de nuestros abuelos: saberes y tecnologias indigenas.',
      'Analizamos la epistemologia y las tecnologias indigena originarias del Abya Yala.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Escuelas presocraticas: pluralistas y atomistas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Escuelas presocraticas: pluralistas y atomistas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Escuelas presocraticas: pluralistas y atomistas',
      'Escuelas presocraticas: pluralistas (Parmenides, cuatro elementos: aire, agua, fuego, tierra, amor y odio) y atomistas (Democrito, Leucipo, atomos indivisibles) como busqueda del principio fundamental de la realidad.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre de que esta hecho el mundo segun nuestra vista y registramos nuestra opinion en el cuaderno, comparandola con las ideas de pluralistas y atomistas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las ESCUELAS PRESOCRATICAS: pluralistas (Parmenides, aire, agua, fuego, tierra), atomistas (Democrito, atomos), para comprender la busqueda del principio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En parejas elaboramos un cuadro comparativo entre pluralistas y atomistas con representantes e ideas, y lo socializamos con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las escuelas presocraticas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la busqueda racional como inicio del pensamiento filosofico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la busqueda racional de los presocraticos como inicio del pensamiento filosofico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las escuelas presocraticas: pluralistas y atomistas y sus propuestas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre pluralistas y atomistas con representantes e ideas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De que esta hecho todo: pluralistas y atomistas.',
      'Analizamos las escuelas presocraticas y sus explicaciones sobre la realidad.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Socrates y la vida filosofica: mayeutica y autoconocimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Socrates y la vida filosofica: mayeutica y autoconocimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Socrates y la vida filosofica: mayeutica y autoconocimiento',
      'Socrates (470-399 a.C.): metodo de la mayeutica (preguntas para descubrir verdad), «conocete a ti mismo», sabiduria como reconocer la ignorancia, virtud como conocimiento del bien, y la felicidad como fin de la vida.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre que significa para nosotros «conocete a ti mismo» y registramos tres cosas que sabemos de nosotros y tres que no sabemos bien en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a SOCRATES: mayeutica (preguntas, dialogo), conocete a ti mismo, sabiduria como reconocer ignorancia, virtud como bien, para practicar el autoconocimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos practicamos la mayeutica: formulamos cinco preguntas sobre un tema etico (justicia, amistad) y debatimos, socializando con participacion dialogica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Socrates y la mayeutica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el autoconocimiento como camino hacia la sabiduria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el autoconocimiento como camino hacia la sabiduria y la virtud personal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el metodo socratico, la mayeutica, el autoconocimiento y la virtud como conocimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Practica la mayeutica formulando preguntas profundas sobre temas eticos en grupo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocete a ti mismo: Socrates y la busqueda de la verdad.',
      'Analizamos el metodo socratico, el autoconocimiento y la virtud como conocimiento.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Platón: dialéctica, mundo de las ideas y mito de la caverna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Platón: dialéctica, mundo de las ideas y mito de la caverna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Platón: dialéctica, mundo de las ideas y mito de la caverna',
      'Platón (429-347 a.C.): dialéctica como metodo de dialogo, teoria de las dos realidades (mundo ideal eterno y mundo fisico cambiante), mito de la caverna como alegoria del conocimiento y dualismo antropologico (alma y cuerpo).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Leemos el mito de la caverna de Platón y reflexionamos sobre que «sombras» vemos en nuestra vida (mentiras, prejuicios) y como buscar la luz, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a PLATON: dialectica (dialogo), mundo ideal (eterno), mundo fisico, mito de la caverna (sombras, luz), dualismo (alma, cuerpo), para comprender el idealismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos una ilustracion del mito de la caverna con sus elementos y significado filosofico, socializando en clase con participacion creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Platón y la caverna? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la verdad como liberacion de nuestras cadenas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la busqueda de la verdad como liberacion de prejuicios y creencias limitantes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia de Platón: dialéctica, mundo de las ideas, mito de la caverna y dualismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora ilustraciones del mito de la caverna con elementos y significado filosofico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las sombras y la luz: Platón y el mundo de las ideas.',
      'Analizamos la filosofia de Platón: dialéctica, mundo de las ideas y mito de la caverna.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Aristoteles: etica, eudaimonia, virtud y causas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=1
      AND titulo='Aristoteles: etica, eudaimonia, virtud y causas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',1,
      'Aristoteles: etica, eudaimonia, virtud y causas',
      'Aristoteles (384-322 a.C.): etica como busqueda de la felicidad (eudaimonia), virtud como termino medio entre extremos, animal politico, y conceptos metafisicos: sustancia, accidente, esencia y las cuatro causas (material, formal, eficiente, final).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una virtud que practicamos (valentia entre cobardia y temeridad) y registramos como la vivimos en el cuaderno con un ejemplo concreto de nuestra vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a ARISTOTELES: etica, eudaimonia (felicidad), virtud (termino medio), animal politico, cuatro causas (material, formal, final), para comprender su filosofia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En parejas elaboramos un cuadro de las cuatro causas con un ejemplo y un esquema de virtudes como termino medio, socializando con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Aristoteles y su etica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la virtud como equilibrio en nuestra vida cotidiana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la virtud como equilibrio y termino medio en su vida cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la etica de Aristoteles, eudaimonia, virtud, sustancia y las cuatro causas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros de las cuatro causas y esquemas de virtudes como termino medio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La felicidad y la virtud: Aristoteles y el termino medio.',
      'Analizamos la etica de Aristoteles: eudaimonia, virtud, sustancia y las cuatro causas.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Idealismo y materialismo: dos perspectivas filosoficas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='Idealismo y materialismo: dos perspectivas filosoficas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'Idealismo y materialismo: dos perspectivas filosoficas',
      'Idealismo (Platón, Descartes, Kant, Hegel: la mente y las ideas como primarias) y materialismo (Democrito, Marx, Engels: la materia como primaria y el pensamiento como producto del cerebro) como dos respuestas filosoficas fundamentales.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos si nos consideramos mas idealistas (ideas primero) o materialistas (materia primero) y registramos nuestra postura con dos argumentos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos el IDEALISMO Y MATERIALISMO: idealismo (Platón, Descartes, mente), materialismo (Democrito, Marx, materia, cerebro), para comparar dos perspectivas filosoficas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un cuadro comparativo entre idealismo y materialismo con representantes, ideas clave y ejemplos, y debatimos en clase con participacion critica y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre el idealismo y materialismo? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el debate como herramienta de pensamiento critico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el debate filosofico como herramienta de pensamiento critico y reflexivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el idealismo y el materialismo, sus representantes y diferencias fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre idealismo y materialismo con representantes y ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ideas o materia: el gran debate filosofico.',
      'Comparamos el idealismo y el materialismo como perspectivas filosoficas.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Edad Media: teocentrismo, fe y razon
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='Edad Media: teocentrismo, fe y razon';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'Edad Media: teocentrismo, fe y razon',
      'Edad Media (V-XV): teocentrismo (Dios como centro), escolasticismo (conciliar fe y razon), Alta Edad Media (Boecio, Escoto, Anselmo) y Baja Edad Media (Duns Escoto, Ockham, universidades, Cruzadas, Maquiavelo).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una idea de la Edad Media que aun influye en nuestra comunidad (religion, valores, educacion) y registramos como la vemos en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA MEDIEVAL: teocentrismo, escolasticismo, fe y razon, Alta (Boecio, Anselmo), Baja (Ockham, universidades, Maquiavelo), para comprender la epoca. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos investigamos un filosofo medieval (Boecio, Anselmo, Ockham) y elaboramos un informe con sus ideas, socializando con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia medieval? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el esfuerzo medieval por conciliar fe y razon. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el esfuerzo de los filosofos medievales por conciliar fe y razon.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia medieval: teocentrismo, escolasticismo y sus representantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora informes sobre filosofos medievales con sus ideas principales y contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dios como centro: la filosofia medieval.',
      'Analizamos la filosofia medieval: teocentrismo, fe, razon y sus representantes.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · San Agustin y Santo Tomás de Aquino: teocentrismo medieval
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='San Agustin y Santo Tomás de Aquino: teocentrismo medieval';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'San Agustin y Santo Tomás de Aquino: teocentrismo medieval',
      'San Agustin de Hipona (fe como punto de partida, el mal como ausencia de bien, La Ciudad de Dios) y Santo Tomás de Aquino (conciliar fe y razon, Summa Theologica, las Cinco Vias para demostrar la existencia de Dios).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Leemos una de las Cinco Vias de Santo Tomás y reflexionamos si nos parece convincente, registrando nuestra opinion y argumentos en el cuaderno con sinceridad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a SAN AGUSTIN Y SANTO TOMAS: Agustin (fe, razon, mal, Ciudad de Dios), Tomás (Summa, Cinco Vias: movimiento, causalidad, contingencia), para comprender. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un cuadro comparativo entre San Agustin y Santo Tomás con ideas y diferencias, socializando con participacion analitica y respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre San Agustin y Santo Tomás? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el esfuerzo por demostrar la existencia de Dios con razon. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el esfuerzo intelectual por conciliar fe y razon en la busqueda de la verdad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las ideas de San Agustin y Santo Tomás de Aquino y las Cinco Vias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre San Agustin y Santo Tomás con ideas y diferencias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Fe y razon: San Agustin y Santo Tomás de Aquino.',
      'Analizamos las ideas de San Agustin y Santo Tomás de Aquino sobre Dios.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Filosofia del Abya Yala: origen y caracteristicas del pensamiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='Filosofia del Abya Yala: origen y caracteristicas del pensamiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'Filosofia del Abya Yala: origen y caracteristicas del pensamiento',
      'Abya Yala (tierra madura, pueblo kuna), origen del termino frente a «America», caracteristicas del pensamiento: cosmovision holistica, relacion con naturaleza, espiritualidad, oralidad, resistencia y revalorizacion cultural.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre que significa para nosotros llamarnos parte de Abya Yala y registramos tres caracteristicas de nuestra cultura que reflejan este pensamiento en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA DE ABYA YALA: origen (kuna, tierra madura), cosmovision holistica, relacion con naturaleza, oralidad, resistencia, para valorar nuestro pensamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre las caracteristicas del pensamiento de Abya Yala con ejemplos comunitarios, socializando con participacion orgullosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia de Abya Yala? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos nuestro pensamiento ancestral como aporte al mundo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el pensamiento ancestral de Abya Yala como aporte unico al mundo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el origen y las caracteristicas del pensamiento filosofico de Abya Yala.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre caracteristicas de Abya Yala con ejemplos comunitarios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Abya Yala: nuestra tierra, nuestro pensamiento.',
      'Analizamos el origen y las caracteristicas del pensamiento filosofico del Abya Yala.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Principios filosoficos de Abya Yala: complementariedad y reciprocidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='Principios filosoficos de Abya Yala: complementariedad y reciprocidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'Principios filosoficos de Abya Yala: complementariedad y reciprocidad',
      'Principios filosoficos fundamentales de Abya Yala: complementariedad (todo necesita a algo para estar completo), reciprocidad (dar y recibir), correspondencia (interrelacion armonica), relacionalidad (interconexion) y ciclidad (tiempo cíclico).',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un principio de Abya Yala que practicamos en nuestra comunidad (ayni=reciprocidad, complementariedad) y registramos como lo vivimos en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los PRINCIPIOS DE ABYA YALA: complementariedad, reciprocidad (dar y recibir), correspondencia, relacionalidad, ciclidad (tiempo ciclico), para guiar nuestra vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En parejas elaboramos un ensayo breve sobre como un principio de Abya Yala (reciprocidad, complementariedad) se aplica en nuestra vida, socializando con participacion reflexiva. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los principios de Abya Yala? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos los principios de Abya Yala como guia para Vivir Bien. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume los principios de Abya Yala como guia para Vivir Bien en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los principios filosoficos de Abya Yala: complementariedad, reciprocidad, correspondencia, relacionalidad y ciclidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre aplicacion de principios de Abya Yala en su vida y comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los principios que nos guian: complementariedad y reciprocidad.',
      'Analizamos los principios filosoficos fundamentales del Abya Yala.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Filosofia mitocratica y Vivir Bien del Abya Yala
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='Filosofia mitocratica y Vivir Bien del Abya Yala';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'Filosofia mitocratica y Vivir Bien del Abya Yala',
      'Filosofia mitocratica de Abya Yala: armonia de los contrarios, mitos fundacionales como explicacion del mundo, transmision de valores sociocomunitarios, y el Vivir Bien (Sumaq Qawsay) como paradigma de equilibrio con la naturaleza.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un mito de nuestra comunidad que enseñe un valor (respeto, reciprocidad) y registramos que enseñanza nos deja para Vivir Bien en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA MITOCRATICA: armonia de contrarios, mitos fundacionales, transmision de valores, Vivir Bien (equilibrio), para comprender nuestra cosmovision. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un ensayo sobre como el Vivir Bien se aplica en nuestra sociedad actual (ecologia, economia) con ejemplos, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia mitocratica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el Vivir Bien como alternativa al individualismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el Vivir Bien como alternativa al individualismo y el consumismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia mitocratica, los mitos fundacionales y el concepto de Vivir Bien.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos argumentativos sobre aplicacion del Vivir Bien en la sociedad actual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los mitos como filosofia: armonia y Vivir Bien.',
      'Analizamos la filosofia mitocratica y el Vivir Bien del Abya Yala.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Filosofia moderna y giro antropocentrico: Descartes y Kant
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='Filosofia moderna y giro antropocentrico: Descartes y Kant';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'Filosofia moderna y giro antropocentrico: Descartes y Kant',
      'Filosofia moderna (XV-XVIII): giro antropocentrico (ser humano como centro), Renacimiento, Ilustracion, Descartes (duda metodica, «pienso luego existo», metodo cartesiano) y Kant (razon pura, imperativo categorico, etica universal).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre la frase «pienso luego existo» de Descartes y registramos que significa para nosotros en el cuaderno, relacionandola con nuestra experiencia personal. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA MODERNA: giro antropocentrico, Descartes (duda, pienso luego existo), Kant (razon, imperativo categorico), para comprender el pensamiento moderno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre el giro antropocentrico con Descartes y Kant, sus ideas y aplicacion actual, y lo socializamos en clase con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia moderna? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la razon como herramienta para la autonomia del pensamiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la razon como herramienta para la autonomia del pensamiento humano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia moderna, el giro antropocentrico, Descartes y Kant.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre el giro antropocentrico con Descartes y Kant.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ser humano como centro: Descartes y Kant.',
      'Analizamos la filosofia moderna: el giro antropocentrico, Descartes y Kant.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Filosofias orientales y de Abya Yala en la epoca moderna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=2
      AND titulo='Filosofias orientales y de Abya Yala en la epoca moderna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',2,
      'Filosofias orientales y de Abya Yala en la epoca moderna',
      'Desarrollo de las filosofias orientales en la modernidad (hinduismo, budismo, confucianismo, taoismo, zen) y de la filosofia de Abya Yala (colonialidad, resistencia cultural, revalorizacion, Vivir Bien como alternativa al desarrollo occidental).',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos como la filosofia de Abya Yala (Vivir Bien, Pachamama) se mantiene viva en nuestra comunidad a pesar de la colonizacion, anotando dos ejemplos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las FILOSOFIAS EN LA MODERNIDAD: orientales (hinduismo, budismo, zen), Abya Yala (colonialidad, resistencia, Vivir Bien), para valorar perspectivas no eurocentricas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre las filosofias orientales y de Abya Yala modernas, comparandolas con la occidental, socializando con participacion respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las filosofias no occidentales? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la resistencia cultural como acto de dignidad filosofica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la resistencia cultural de los pueblos como acto de dignidad filosofica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el desarrollo de las filosofias orientales y de Abya Yala en la epoca moderna.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre filosofias orientales y de Abya Yala modernas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Oriente y Abya Yala en la modernidad: resistencia y sabiduria.',
      'Analizamos las filosofias orientales y de Abya Yala en el contexto moderno.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Filosofia contemporanea: pluralidad y critica a las certezas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Filosofia contemporanea: pluralidad y critica a las certezas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Filosofia contemporanea: pluralidad y critica a las certezas',
      'Filosofia contemporanea (XIX-actualidad): pluralidad de ideas, critica a las certezas absolutas y metarrelatos, descentramiento del pensamiento, e influencia de filosofias orientales (budismo, taoismo) en el pensamiento occidental actual.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una «certeza» que teniamos y que cambiamos al reflexionar (idea sobre amistad, estudio, vida) y registramos que nos hizo cambiar en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA CONTEMPORANEA: pluralidad, critica a certezas, descentramiento, influencia oriental (budismo, taoismo), para comprender el pensamiento actual. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un ensayo sobre como la filosofia contemporanea cuestiona una certeza tradicional (progreso, razon) con ejemplos, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia contemporanea? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el cuestionamiento como motor del pensamiento libre. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el cuestionamiento como motor del pensamiento libre y autonomo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia contemporanea, su pluralidad y la critica a las certezas absolutas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre como la filosofia contemporanea cuestiona certezas tradicionales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Desafiar las certezas: la filosofia contemporanea.',
      'Analizamos la filosofia contemporanea y su critica a las certezas absolutas.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Nietzsche: superhombre, nihilismo y muerte de Dios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Nietzsche: superhombre, nihilismo y muerte de Dios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Nietzsche: superhombre, nihilismo y muerte de Dios',
      'Friedrich Nietzsche (1844-1900): critica a la moral judeocristiana, «Dios ha muerto» como perdida de certezas, nihilismo como vacio de sentido, y el superhombre como individuo que crea sus propios valores y supera el nihilismo.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre que valores tradicionales cuestionamos y que valores propios queremos crear, registrando tres valores personales en el cuaderno con argumentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a NIETZSCHE: critica a moral judeocristiana, Dios ha muerto, nihilismo (vacio), superhombre (crear valores), para comprender el pensamiento critico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual sobre Nietzsche (superhombre, nihilismo, muerte de Dios) y debatimos su relevancia actual, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Nietzsche? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la creacion de valores propios como ejercicio de libertad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la creacion de valores propios como ejercicio de libertad y responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia de Nietzsche: critica moral, nihilismo, superhombre y muerte de Dios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre Nietzsche y debate su relevancia actual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crear nuestros propios valores: Nietzsche y el superhombre.',
      'Analizamos la filosofia de Nietzsche: critica moral, nihilismo y superhombre.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Hannah Arendt: totalitarismo y banalidad del mal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Hannah Arendt: totalitarismo y banalidad del mal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Hannah Arendt: totalitarismo y banalidad del mal',
      'Hannah Arendt (1906-1975): analisis del totalitarismo (control absoluto, propaganda, terror), la banalidad del mal (personas comunes que obedecen sin pensar, caso Eichmann) y la importancia de la accion politica y la libertad.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre una situacion donde obedecimos sin cuestionar y que consecuencias tuvo, registrando nuestra experiencia y que aprendimos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a ARENDT: totalitarismo (control, propaganda, terror), banalidad del mal (obediencia sin pensar, Eichmann), accion politica, para defender la democracia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un analisis del caso Eichmann desde Arendt y lo relacionamos con situaciones actuales de obediencia ciega, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Arendt? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el pensamiento critico como defensa contra la obediencia ciega. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el pensamiento critico como defensa contra la obediencia ciega y el totalitarismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia de Arendt: totalitarismo, banalidad del mal y accion politica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora analisis del caso Eichmann relacionados con situaciones actuales de obediencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar para no obedecer ciegamente: Arendt y el mal.',
      'Analizamos la filosofia de Hannah Arendt: totalitarismo, banalidad del mal y libertad.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Adela Cortina: etica civica y ciudadania global
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Adela Cortina: etica civica y ciudadania global';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Adela Cortina: etica civica y ciudadania global',
      'Adela Cortina (1947): etica civica como principios comunes para convivir en sociedades plurales, ciudadania global (responsabilidad mas alla de fronteras), derechos humanos, no discriminacion, justicia social y proteccion del medio ambiente.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un problema global que nos afecta como comunidad (cambio climatico, pobreza) y registramos como podemos actuar con etica civica en el cuaderno con tres acciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a ADELA CORTINA: etica civica (principios comunes), ciudadania global, derechos humanos, no discriminacion, justicia social, para convivir en pluralismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un codigo de etica civica para nuestra clase con principios (respeto, justicia, medio ambiente) y lo socializamos con participacion comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la etica de Cortina? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la ciudadania global como compromiso con la justicia y el planeta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la ciudadania global como compromiso con la justicia social y el planeta.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la etica civica de Cortina, la ciudadania global y sus principios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora codigos de etica civica para la clase con principios y valores compartidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Etica para un mundo diverso: Cortina y la ciudadania global.',
      'Analizamos la etica civica de Adela Cortina y la ciudadania global.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Hegel y Marx: dialectica, materialismo historico y lucha de clases
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Hegel y Marx: dialectica, materialismo historico y lucha de clases';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Hegel y Marx: dialectica, materialismo historico y lucha de clases',
      'Hegel (dialéctica: tesis, antitesis, sintesis; idealismo absoluto; espiritu y libertad) y Marx (materialismo historico, lucha de clases: burguesia vs proletariado, alienacion, comunismo) como dos perspectivas sobre la historia y la sociedad.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un conflicto social en nuestra comunidad (desigualdad, discriminacion) y lo analizamos como lucha entre grupos, registrando en el cuaderno con la perspectiva de Marx. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a HEGEL Y MARX: Hegel (dialectica, tesis-antitesis-sintesis, idealismo), Marx (materialismo historico, lucha de clases, alienacion), para analizar la historia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un cuadro comparativo entre Hegel (idealismo) y Marx (materialismo) con conceptos clave y debatimos su relevancia, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Hegel y Marx? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la dialectica como herramienta para analizar la historia y la sociedad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la dialectica como herramienta para analizar la historia y las desigualdades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la dialéctica de Hegel y el materialismo historico de Marx y sus conceptos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre Hegel y Marx con conceptos y debate su relevancia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La historia en movimiento: Hegel y Marx.',
      'Analizamos la dialéctica de Hegel y el materialismo historico de Marx.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Filosofia latinoamericana: Zea y Salazar Bondy
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Filosofia latinoamericana: Zea y Salazar Bondy';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Filosofia latinoamericana: Zea y Salazar Bondy',
      'Filosofia latinoamericana como pensamiento propio: Leopoldo Zea (descolonizacion, identidad, critica al eurocentrismo) y Augusto Salazar Bondy (filosofia inautentica, dependencia cultural, filosofia como herramienta de liberacion).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre si nuestra educacion es dependiente de ideas europeas o si tenemos pensamiento propio, registrando nuestra opinion con ejemplos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a ZEA Y SALAZAR BONDY: Zea (descolonizacion, identidad), Salazar Bondy (filosofia inautentica, dependencia, liberacion), para pensar desde Latinoamerica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un ensayo sobre si existe una filosofia boliviana propia y como construirse desde nuestras realidades, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Zea y Salazar Bondy? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la construccion de un pensamiento latinoamericano autentico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la construccion de un pensamiento latinoamericano autentico como compromiso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia latinoamericana de Zea y Salazar Bondy y sus conceptos clave.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre la existencia de una filosofia boliviana propia y autentica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar desde America Latina: Zea y Salazar Bondy.',
      'Analizamos la filosofia latinoamericana de Zea y Salazar Bondy.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Kusch y Dussel: pensamiento decolonial y etica de la liberacion
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Kusch y Dussel: pensamiento decolonial y etica de la liberacion';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Kusch y Dussel: pensamiento decolonial y etica de la liberacion',
      'Rodolfo Kusch (filosofia del «estar» frente al «ser», cultura popular, cosmovision indigena) y Enrique Dussel (pensamiento decolonial, critica al eurocentrismo, etica de la liberacion centrada en los oprimidos).',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre la diferencia entre «ser» y «estar» e identificamos como vivimos el «estar» en nuestra comunidad, anotando en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a KUSCH Y DUSSEL: Kusch (estar vs ser, cultura popular), Dussel (decolonial, etica de la liberacion, oprimidos), para pensar desde nuestra realidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos elaboramos un mapa conceptual comparando a Kusch y Dussel con ejemplos de nuestra realidad latinoamericana, socializando con participacion critica y orgullosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre Kusch y Dussel? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el pensamiento decolonial como herramienta de liberacion cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el pensamiento decolonial como herramienta de liberacion cultural y social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las filosofias de Kusch (estar vs ser) y Dussel (decolonial, etica de la liberacion).','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales comparando Kusch y Dussel con ejemplos latinoamericanos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Estar y liberar: Kusch y Dussel desde America Latina.',
      'Analizamos el pensamiento decolonial de Kusch y la etica de la liberacion de Dussel.',
      'cultural',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Filosofia de la liberacion: emancipacion y justicia social
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='4°' AND trimestre=3
      AND titulo='Filosofia de la liberacion: emancipacion y justicia social';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','4°',3,
      'Filosofia de la liberacion: emancipacion y justicia social',
      'Filosofia de la liberacion (años 60-70): origen como respuesta a desigualdades latinoamericanas, emancipacion de los oprimidos, descolonizacion del pensamiento, etica y politica en contexto latinoamericano, e impacto en movimientos sociales actuales.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una injusticia en nuestra comunidad (discriminacion, desigualdad) y registramos como la filosofia de la liberacion podria ayudarnos a combatirla en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la FILOSOFIA DE LA LIBERACION: origen, emancipacion, oprimidos, descolonizacion del pensamiento, justicia social, impacto en movimientos sociales, para transformar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','En grupos identificamos un problema de nuestra comunidad y proponemos soluciones desde la filosofia de la liberacion (justicia, igualdad), socializando con participacion. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia de la liberacion? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la justicia social como compromiso con los oprimidos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la justicia social como compromiso con los oprimidos de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la filosofia de la liberacion, sus origenes, principios y impacto social.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Propone soluciones a problemas comunitarios desde la filosofia de la liberacion.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Liberar a los oprimidos: la filosofia de la liberacion.',
      'Analizamos la filosofia de la liberacion y su compromiso con la justicia social.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
