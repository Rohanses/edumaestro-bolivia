-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Biología-Geografía · 4° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Biología-Geografía, 4° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema óseo humano y la salud del esqueleto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='El sistema óseo humano y la salud del esqueleto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'El sistema óseo humano y la salud del esqueleto',
      'Estudia la estructura, composición y funciones del esqueleto humano, del esqueleto axial al apendicular. Sirve para comprender el soporte del cuerpo y cuidar la salud ósea desde la adolescencia.',
      1, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de situaciones cotidianas (una fractura jugando fútbol, el dolor de espalda al cargar bultos en la feria, la osteoporosis de las abuelas) y nos preguntamos cómo se forma y sostiene nuestro esqueleto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA ÓSEO: sus 206 huesos organizados en esqueleto axial y apendicular, el tejido compacto y esponjoso y su composición de calcio y colágeno, para comprender el soporte del cuerpo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una maqueta rotulada del esqueleto humano señalando huesos y regiones, y la exponemos al curso explicando su función de soporte y protección. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el esqueleto humano? ¿Cómo lo aprendí construyendo la maqueta? ¿Para qué me sirve en mi comunidad para cuidar mi salud ósea? ¿Qué dificultades tuve al ubicar los huesos? Concluimos que conocer nuestro esqueleto nos ayuda a valorarlo y protegerlo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el cuidado de nuestro esqueleto como base de la salud.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la estructura, composición y funciones del sistema óseo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos una maqueta rotulada del esqueleto humano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los huesos que nos sostienen y protegen.',
      'Investigamos la estructura y las funciones del esqueleto humano.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema articular y los movimientos del cuerpo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='El sistema articular y los movimientos del cuerpo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'El sistema articular y los movimientos del cuerpo',
      'Analiza las articulaciones, sus tipos y los movimientos que permiten al cuerpo humano. Sirve para comprender la movilidad y prevenir lesiones articulares en la actividad diaria y deportiva.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de movimientos que vivimos a diario (bailar caporales, girar la rodilla en el fútbol, doblar el codo al cargar) y jugamos a reconocer qué articulaciones y movimientos intervienen en cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la ARTROLOGÍA: las articulaciones móviles, semimóviles e inmóviles y los movimientos de flexión, extensión, abducción y rotación, para comprender cómo se articula el cuerpo humano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo articulado sencillo con cartón y broches que simula una articulación móvil, y lo demostramos al curso explicando sus movimientos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las articulaciones? ¿Cómo lo aprendí con el modelo y los juegos? ¿Para qué me sirve en mi comunidad para moverme con cuidado? ¿Qué dificultades tuve al clasificarlas? Concluimos que las articulaciones son piezas clave de nuestra movilidad que debemos proteger. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Apreciamos la movilidad del cuerpo como un don que debemos cuidar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Clasificamos las articulaciones y los movimientos que permiten.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo articulado que representa una articulación móvil.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Articulaciones que nos permiten movernos.',
      'Exploramos cómo las articulaciones hacen posible el movimiento.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema muscular y la fisiología del movimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='El sistema muscular y la fisiología del movimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'El sistema muscular y la fisiología del movimiento',
      'Estudia los tipos de músculos y el mecanismo de la contracción muscular. Sirve para comprender cómo el cuerpo genera movimiento y fuerza en el trabajo, el deporte y la vida cotidiana.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos del esfuerzo físico de nuestra región (labrar la tierra, cargar cosecha, danzar en la entrada folklórica) y observamos cómo trabajan los músculos, se cansan y a veces sufren calambres. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la MIOLOGÍA: los músculos liso, cardíaco y esquelético, el mecanismo de contracción y relajación y el gasto de energía, para comprender cómo el cuerpo produce movimiento y fuerza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mapa muscular del cuerpo humano con los principales grupos musculares y su función, y lo presentamos con demostraciones de movimiento. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema muscular? ¿Cómo lo aprendí observando el esfuerzo físico? ¿Para qué me sirve en mi comunidad para trabajar y ejercitarme mejor? ¿Qué dificultades tuve al explicar la contracción? Concluimos que los músculos sostienen el movimiento y merecen ejercicio y descanso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la actividad física como cuidado del sistema muscular.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los tipos de músculos y el mecanismo de la contracción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un mapa muscular con los principales grupos y sus funciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los músculos que dan fuerza a la vida.',
      'Comprendemos cómo los músculos producen el movimiento.',
      'creativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Cuidado del sistema locomotor y prevención de lesiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='Cuidado del sistema locomotor y prevención de lesiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'Cuidado del sistema locomotor y prevención de lesiones',
      'Aborda la higiene postural, el ejercicio y la prevención de lesiones y enfermedades del sistema locomotor. Sirve para adoptar hábitos que protejan huesos, músculos y articulaciones en la adolescencia.',
      4, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de hábitos de riesgo en nuestro entorno (mochilas muy cargadas, mala postura al estudiar, esguinces en el deporte, levantar peso sin cuidado) y nos preguntamos cómo prevenir estas lesiones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la SALUD DEL SISTEMA LOCOMOTOR: la higiene postural, el ejercicio, la ingesta de calcio y vitamina D y la prevención de esguinces, fracturas, escoliosis y osteoporosis, para conservar el cuerpo sano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una guía ilustrada de higiene postural y ejercicios preventivos, y la difundimos en la comunidad educativa para promover el cuidado del cuerpo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el cuidado del sistema locomotor? ¿Cómo lo aprendí analizando hábitos de riesgo? ¿Para qué me sirve en mi comunidad para prevenir lesiones? ¿Qué dificultades tuve al proponer soluciones? Concluimos que la buena postura y el ejercicio protegen huesos, músculos y articulaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos posturales y de ejercicio para cuidar el cuerpo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Identificamos las medidas de prevención de lesiones del sistema locomotor.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una guía de higiene postural y ejercicios preventivos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar el cuerpo hoy para moverme bien mañana.',
      'Investigamos cómo prevenir lesiones del sistema locomotor.',
      'integrada',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los bioelementos y las biomoléculas de la vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='Los bioelementos y las biomoléculas de la vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'Los bioelementos y las biomoléculas de la vida',
      'Presenta los bioelementos y las biomoléculas inorgánicas y orgánicas que forman los seres vivos. Sirve para comprender de qué está hecha la materia viva y su relación con la alimentación.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la composición de alimentos andinos de nuestra mesa (agua, sales minerales de la quinua, azúcares del maíz, proteínas del tarwi) y nos preguntamos de qué sustancias están hechos los seres vivos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las BIOMOLÉCULAS: los bioelementos primarios, secundarios y oligoelementos, y las moléculas inorgánicas (agua, sales) y orgánicas (glúcidos, lípidos, proteínas, ácidos nucleicos) que forman la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un muestrario o cuadro que clasifica alimentos locales según las biomoléculas que aportan, y lo compartimos explicando su importancia para la vida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los bioelementos y las biomoléculas? ¿Cómo lo aprendí analizando alimentos? ¿Para qué me sirve en mi comunidad para entender lo que como? ¿Qué dificultades tuve al clasificar las moléculas? Concluimos que la materia viva se compone de elementos y moléculas que obtenemos de los alimentos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la química de la vida presente en los alimentos de nuestra tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los bioelementos y las biomoléculas inorgánicas y orgánicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Clasificamos alimentos locales según las biomoléculas que aportan.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los ladrillos químicos de todo ser vivo.',
      'Investigamos los elementos y moléculas que forman la vida.',
      'investigativa',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Glúcidos, lípidos, proteínas y vitaminas en la nutrición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='Glúcidos, lípidos, proteínas y vitaminas en la nutrición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'Glúcidos, lípidos, proteínas y vitaminas en la nutrición',
      'Analiza las funciones de glúcidos, lípidos, proteínas y vitaminas en el organismo. Sirve para valorar una alimentación equilibrada con productos locales y prevenir carencias nutricionales.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de nuestra dieta cotidiana (chuño y camote como energía, charque y tarwi como proteína, frutas amazónicas ricas en vitaminas) y observamos qué aporta cada alimento a nuestro cuerpo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las BIOMOLÉCULAS ORGÁNICAS: los glúcidos que dan energía, los lípidos de reserva, las proteínas que construyen tejidos y las vitaminas que regulan funciones, para comprender una nutrición equilibrada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Diseñamos en grupos un menú equilibrado con alimentos bolivianos justificando el aporte de cada biomolécula, y lo socializamos con nuestras familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre glúcidos, lípidos, proteínas y vitaminas? ¿Cómo lo aprendí analizando mi dieta? ¿Para qué me sirve en mi comunidad para alimentarme mejor? ¿Qué dificultades tuve al asignar funciones? Concluimos que cada nutriente cumple una función y que combinarlos bien sostiene la salud. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos de alimentación equilibrada con productos locales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las funciones de glúcidos, lípidos, proteínas y vitaminas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Diseñamos un menú equilibrado justificando el aporte de cada nutriente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada nutriente cumple una función vital.',
      'Producimos ideas sobre el aporte de las biomoléculas a la salud.',
      'productiva',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El sistema endocrino y la regulación hormonal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='El sistema endocrino y la regulación hormonal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'El sistema endocrino y la regulación hormonal',
      'Estudia las glándulas endocrinas y las hormonas que regulan las funciones del organismo. Sirve para comprender los cambios de la pubertad y el equilibrio interno del cuerpo humano.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias que vivimos (los cambios del cuerpo en la pubertad, el corazón acelerado por un susto, la energía que baja con hambre) y nos preguntamos qué sustancias internas regulan todo esto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA ENDOCRINO: las glándulas hipotálamo, hipófisis, tiroides, páncreas, suprarrenales y gónadas, y hormonas como insulina, tiroxina, adrenalina y oxitocina, para regular el organismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos una maqueta del sistema endocrino con plastilina, ubicando y etiquetando las glándulas y sus hormonas, y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema endocrino? ¿Cómo lo aprendí con la maqueta? ¿Para qué me sirve en mi comunidad para entender los cambios de mi cuerpo? ¿Qué dificultades tuve al ubicar las glándulas? Concluimos que las hormonas coordinan silenciosamente el equilibrio de todo el organismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el equilibrio hormonal como parte de nuestra salud integral.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las glándulas endocrinas y las hormonas que regulan el cuerpo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos una maqueta rotulada del sistema endocrino.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las hormonas que gobiernan el cuerpo.',
      'Comprendemos cómo las hormonas regulan el organismo.',
      'integrada',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Anomalías hormonales: diabetes y trastornos de la tiroides
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=1
      AND titulo='Anomalías hormonales: diabetes y trastornos de la tiroides';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',1,
      'Anomalías hormonales: diabetes y trastornos de la tiroides',
      'Analiza los trastornos por alteración hormonal, con énfasis en la diabetes y las afecciones de la tiroides. Sirve para prevenir estas enfermedades mediante hábitos saludables en la comunidad.',
      4, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de casos frecuentes en nuestra región (la diabetes de un familiar, el bocio por falta de yodo en el altiplano, la importancia de la sal yodada) y nos preguntamos qué desequilibrios hormonales los provocan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ANOMALÍAS HORMONALES: el hipotiroidismo y el hipertiroidismo por fallas de la tiroides y la diabetes tipo 1 y 2 por déficit o resistencia a la insulina, con sus síntomas y prevención. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una campaña de prevención con recomendaciones de alimentación, sal yodada y actividad física, y la difundimos en la escuela y las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las anomalías hormonales? ¿Cómo lo aprendí investigando casos reales? ¿Para qué me sirve en mi comunidad para prevenirlas? ¿Qué dificultades tuve al distinguir sus causas? Concluimos que los hábitos saludables y el control oportuno previenen los trastornos hormonales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Nos comprometemos con la prevención de las enfermedades hormonales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Identificamos las causas y síntomas de la diabetes y los trastornos tiroideos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una campaña de prevención de las anomalías hormonales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reconocer los desequilibrios para cuidar la salud.',
      'Investigamos las anomalías hormonales y cómo prevenirlas.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema nervioso y la coordinación del organismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='El sistema nervioso y la coordinación del organismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'El sistema nervioso y la coordinación del organismo',
      'Estudia el sistema nervioso central y periférico, la neurona y la transmisión del impulso nervioso. Sirve para comprender cómo el cuerpo percibe, coordina y responde a los estímulos del entorno.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de respuestas que damos sin pensar (retirar la mano de una olla caliente, reaccionar ante la pelota, sobresaltarnos con un ruido) y nos preguntamos cómo el cuerpo capta y responde tan rápido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA NERVIOSO: el sistema nervioso central (encéfalo y médula) y el periférico, la neurona y la transmisión del impulso por sinapsis y neurotransmisores, para coordinar el organismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo de neurona o un esquema del arco reflejo, y lo presentamos explicando el recorrido del impulso nervioso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema nervioso? ¿Cómo lo aprendí con el modelo? ¿Para qué me sirve en mi comunidad para entender mis reacciones? ¿Qué dificultades tuve al explicar la sinapsis? Concluimos que el sistema nervioso coordina en un instante todas las funciones de nuestro cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el sistema nervioso como coordinador de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos el sistema nervioso central y periférico y la transmisión del impulso.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo de neurona o del arco reflejo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La red que coordina todo el cuerpo.',
      'Investigamos cómo el sistema nervioso coordina nuestras respuestas.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Salud del sistema nervioso: estrés, ansiedad y bienestar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='Salud del sistema nervioso: estrés, ansiedad y bienestar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'Salud del sistema nervioso: estrés, ansiedad y bienestar',
      'Aborda las enfermedades y el cuidado del sistema nervioso, con énfasis en el estrés y la salud mental adolescente. Sirve para adoptar hábitos de bienestar y prevenir trastornos neurológicos.',
      2, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de vivencias adolescentes de nuestro entorno (la tensión antes de un examen, la ansiedad por las redes, la presión de grupo, el estrés familiar) y dialogamos sobre cómo afectan nuestra mente y cuerpo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la SALUD NEUROLÓGICA Y MENTAL: el estrés y el cortisol, la ansiedad, enfermedades como el Alzheimer y los daños del alcohol y el tabaco, junto a los hábitos que protegen la mente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una guía de manejo del estrés con técnicas de relajación, descanso y apoyo, y la compartimos en una feria de bienestar escolar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la salud del sistema nervioso? ¿Cómo lo aprendí dialogando sobre vivencias? ¿Para qué me sirve en mi comunidad para cuidar la salud mental? ¿Qué dificultades tuve al hablar de emociones? Concluimos que gestionar el estrés y las emociones protege nuestro sistema nervioso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos de bienestar para cuidar nuestra salud mental.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Identificamos los efectos del estrés y las enfermedades del sistema nervioso.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una guía de manejo del estrés y el bienestar emocional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar la mente es cuidar la vida.',
      'Reflexionamos sobre la salud mental y el cuidado del sistema nervioso.',
      'cultural',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema circulatorio: la sangre y el corazón
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='El sistema circulatorio: la sangre y el corazón';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'El sistema circulatorio: la sangre y el corazón',
      'Estudia la sangre, el corazón y los vasos sanguíneos y su papel en el transporte de sustancias. Sirve para comprender la circulación y la adaptación a la altura en las poblaciones andinas.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias cercanas (tomarnos el pulso tras correr, la mayor cantidad de glóbulos rojos por vivir en el altiplano, la donación de sangre) y observamos cómo la sangre recorre y sostiene el cuerpo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA CIRCULATORIO: la sangre con su plasma, glóbulos rojos, glóbulos blancos y plaquetas, el corazón y los vasos sanguíneos que transportan oxígeno y nutrientes a todo el organismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema del recorrido de la sangre por el corazón y el cuerpo, y lo presentamos relacionándolo con la adaptación a la altura andina. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la sangre y el corazón? ¿Cómo lo aprendí midiendo mi pulso y observando? ¿Para qué me sirve en mi comunidad para cuidar mi corazón? ¿Qué dificultades tuve al trazar la circulación? Concluimos que el sistema circulatorio distribuye la vida por todo nuestro cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el cuidado del corazón y la sangre como fuente de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los componentes de la sangre y el funcionamiento del sistema circulatorio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un esquema del recorrido de la sangre por el cuerpo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El río de vida que recorre el cuerpo.',
      'Producimos conocimiento sobre la sangre, el corazón y la circulación.',
      'productiva',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema inmunológico y las defensas del cuerpo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='El sistema inmunológico y las defensas del cuerpo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'El sistema inmunológico y las defensas del cuerpo',
      'Analiza las barreras de defensa y la inmunidad innata y adquirida del organismo. Sirve para comprender cómo el cuerpo se protege de los agentes patógenos y fortalecer las defensas naturales.',
      4, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de situaciones conocidas (una herida que sana, la fiebre cuando enfermamos, por qué algunos se contagian menos) y nos preguntamos cómo el cuerpo se defiende de los microorganismos que lo atacan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA INMUNE: las barreras mecánicas, químicas y biológicas, la inmunidad innata y adquirida y la acción de los linfocitos T y B en la respuesta humoral y celular, para defender el organismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema de las líneas de defensa del cuerpo con ejemplos, y lo exponemos explicando cómo se activa la respuesta inmune. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema inmunológico? ¿Cómo lo aprendí analizando situaciones reales? ¿Para qué me sirve en mi comunidad para cuidar mis defensas? ¿Qué dificultades tuve al distinguir los tipos de inmunidad? Concluimos que el sistema inmune nos protege y se fortalece con buenos hábitos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el cuidado de las defensas naturales del organismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las barreras de defensa y la inmunidad innata y adquirida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un esquema de las líneas de defensa del cuerpo humano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ejército que defiende nuestro cuerpo.',
      'Comprendemos cómo el sistema inmune nos defiende de las enfermedades.',
      'integrada',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema linfático y la protección del organismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='El sistema linfático y la protección del organismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'El sistema linfático y la protección del organismo',
      'Estudia el sistema linfático, sus órganos y funciones de defensa, filtrado y absorción. Sirve para valorar su papel en la salud y comprender la importancia de la actividad física para su funcionamiento.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de señales cotidianas (los ganglios del cuello que se inflaman al enfermar, el cansancio por poco movimiento) y nos preguntamos qué sistema del cuerpo trabaja de forma silenciosa para defendernos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el SISTEMA LINFÁTICO: la linfa, los ganglios, el timo y el bazo que filtran desechos, absorben grasas y maduran linfocitos, resaltando cómo el movimiento corporal impulsa su circulación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Construimos en grupos un modelo o esquema del sistema linfático señalando sus órganos y funciones, y lo exponemos relacionándolo con la actividad física. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el sistema linfático? ¿Cómo lo aprendí con el modelo? ¿Para qué me sirve en mi comunidad para valorar el movimiento? ¿Qué dificultades tuve al comprender su circulación? Concluimos que el sistema linfático nos protege y depende de que nos mantengamos activos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la actividad física como apoyo al sistema linfático.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los órganos y las funciones del sistema linfático.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construimos un modelo del sistema linfático con sus funciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La red silenciosa que nos protege.',
      'Conocemos el sistema linfático y su papel en la salud.',
      'creativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las vacunas y la inmunización en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='Las vacunas y la inmunización en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'Las vacunas y la inmunización en la comunidad',
      'Recorre la historia de las vacunas y su papel en la inmunización de la población. Sirve para valorar la vacunación como estrategia de salud comunitaria y desmentir creencias erróneas.',
      2, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de experiencias cercanas (el carnet de vacunas, las campañas de vacunación en la posta, los mitos que circulan en el barrio) y conversamos sobre cómo las vacunas protegen a la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la INMUNIZACIÓN: la historia de las vacunas desde la variolización y Edward Jenner hasta la erradicación de la viruela por la OMS, los tipos de vacunas y la memoria inmunológica, para prevenir enfermedades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un afiche o campaña sobre la importancia de la vacunación y el calendario de vacunas, y lo difundimos en la escuela y la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las vacunas? ¿Cómo lo aprendí investigando su historia? ¿Para qué me sirve en mi comunidad para promover la inmunización? ¿Qué dificultades tuve al desmentir mitos? Concluimos que la vacunación es una de las mayores conquistas de la salud comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos una actitud favorable a la vacunación y la salud comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la historia de las vacunas y el mecanismo de la inmunización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una campaña sobre la importancia de la vacunación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La ciencia que previene enfermedades.',
      'Valoramos las vacunas como escudo de la salud comunitaria.',
      'cultural',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los agentes patógenos y la transmisión de enfermedades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='Los agentes patógenos y la transmisión de enfermedades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'Los agentes patógenos y la transmisión de enfermedades',
      'Estudia los tipos de agentes patógenos y las vías de transmisión de las enfermedades. Sirve para comprender los contagios y adoptar medidas de higiene y prevención en la comunidad.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de contagios frecuentes en nuestro entorno (la gripe que corre por el aula, las diarreas por agua no hervida, los parásitos intestinales) y nos preguntamos cómo pasan los microorganismos de una persona a otra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los AGENTES PATÓGENOS: las bacterias, virus, hongos y protozoos y sus vías de transmisión directa, indirecta y por vectores, para comprender los contagios y aplicar medidas de prevención. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un esquema de la cadena de transmisión de una enfermedad local con sus medidas de corte, y lo difundimos como recomendación de higiene. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los agentes patógenos? ¿Cómo lo aprendí analizando contagios? ¿Para qué me sirve en mi comunidad para prevenir enfermedades? ¿Qué dificultades tuve al trazar la transmisión? Concluimos que conocer cómo se transmiten las enfermedades nos permite cortar los contagios. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos hábitos de higiene para prevenir el contagio de enfermedades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Clasificamos los agentes patógenos y las vías de transmisión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un esquema de la cadena de transmisión de una enfermedad local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer al enemigo para prevenir el contagio.',
      'Investigamos cómo se transmiten las enfermedades y cómo prevenirlas.',
      'investigativa',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La microbiología: bacterias y hongos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=2
      AND titulo='La microbiología: bacterias y hongos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',2,
      'La microbiología: bacterias y hongos',
      'Presenta la microbiología, la bacteriología y la micología, con microorganismos útiles y dañinos. Sirve para reconocer el papel de los microbios en la salud, la alimentación y la industria local.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de procesos que conocemos (la fermentación del yogur, la chicha, el pan y el queso, o los hongos que echan a perder alimentos) y jugamos a descubrir qué seres diminutos están detrás de cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la MICROBIOLOGÍA: la bacteriología y la micología, el uso del microscopio y el papel de los microorganismos benéficos en la fermentación y de los patógenos en las enfermedades, para reconocer su importancia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Observamos en grupos muestras al microscopio o cultivamos hongos en pan, registramos lo observado y elaboramos un informe que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los microorganismos? ¿Cómo lo aprendí observando y cultivando? ¿Para qué me sirve en mi comunidad para aprovechar la fermentación? ¿Qué dificultades tuve al usar el microscopio? Concluimos que los microbios son invisibles pero decisivos para la salud y la alimentación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos el papel de los microorganismos en la vida cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos la microbiología y los microorganismos benéficos y patógenos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Realizamos una observación al microscopio o un cultivo y su informe.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El mundo invisible que nos rodea.',
      'Exploramos los microorganismos útiles y dañinos de nuestro entorno.',
      'ludica',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Epidemias, endemias y pandemias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='Epidemias, endemias y pandemias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'Epidemias, endemias y pandemias',
      'Distingue los conceptos de endemia, epidemia y pandemia y el papel de la vigilancia epidemiológica. Sirve para comprender la propagación de enfermedades y la respuesta organizada de la salud pública.',
      1, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de hechos vividos (la pandemia de COVID-19, los brotes de dengue en verano, las grandes pestes de la historia) y nos preguntamos por qué unas enfermedades se limitan y otras se expanden por el mundo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la EPIDEMIOLOGÍA: las diferencias entre endemia, epidemia y pandemia, la vigilancia epidemiológica y el monitoreo de brotes con el liderazgo de la OMS, para comprender la propagación de las enfermedades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una línea de tiempo o infografía de las grandes pandemias y sus lecciones, y la difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre epidemias, endemias y pandemias? ¿Cómo lo aprendí investigando casos reales? ¿Para qué me sirve en mi comunidad para responder a un brote? ¿Qué dificultades tuve al distinguir los conceptos? Concluimos que la vigilancia y la respuesta organizada frenan la propagación de las enfermedades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos una actitud responsable frente a la propagación de enfermedades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distinguimos endemia, epidemia y pandemia y la vigilancia epidemiológica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos una línea de tiempo o infografía de las grandes pandemias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando la enfermedad se propaga.',
      'Investigamos cómo se propagan y controlan las enfermedades.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Enfermedades endémicas de Bolivia y su prevención
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='Enfermedades endémicas de Bolivia y su prevención';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'Enfermedades endémicas de Bolivia y su prevención',
      'Analiza las enfermedades endémicas de las regiones bolivianas y sus vectores. Sirve para conocer los ciclos de transmisión y asumir un rol activo en la prevención dentro de la comunidad.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de enfermedades endémicas de nuestras regiones (la malaria en el norte de La Paz, Pando y Beni, el dengue en Santa Cruz, el chagas y la leishmaniasis) y nos preguntamos cómo se transmiten y cómo prevenirlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ENFERMEDADES ENDÉMICAS: la malaria por Plasmodium y el mosquito Anopheles, el dengue por el Aedes aegypti, el chagas y la leishmaniasis, con sus vectores, síntomas y medidas de prevención. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Diseñamos en grupos una campaña de prevención con acciones concretas (eliminar criaderos de mosquitos, usar mosquiteros, limpiar el entorno) y la presentamos a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las enfermedades endémicas? ¿Cómo lo aprendí investigando mi región? ¿Para qué me sirve en mi comunidad para prevenirlas? ¿Qué dificultades tuve al relacionar vector y enfermedad? Concluimos que conocer los ciclos de transmisión nos permite proteger la salud de nuestro territorio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Nos comprometemos con la prevención de las enfermedades endémicas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las enfermedades endémicas de Bolivia, sus vectores y síntomas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Diseñamos una campaña de prevención de una enfermedad endémica local.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Prevenir en el territorio donde vivimos.',
      'Producimos propuestas para prevenir las enfermedades endémicas.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los derechos sexuales y los derechos reproductivos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='Los derechos sexuales y los derechos reproductivos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'Los derechos sexuales y los derechos reproductivos',
      'Aborda los derechos sexuales y reproductivos como parte de los derechos humanos, inscritos en la Constitución. Sirve para ejercer una vida sexual libre de violencia y tomar decisiones informadas.',
      3, 6, 'Educación para la salud y la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de situaciones de la adolescencia (decidir sobre el propio cuerpo, la presión de grupo, la equidad entre mujeres y hombres) y dialogamos con respeto sobre cómo vivir una sexualidad libre de violencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los DERECHOS SEXUALES Y REPRODUCTIVOS: garantías de los derechos humanos para una vida sexual sin violencia, la decisión informada sobre la reproducción y la equidad de género, inscritos en la Constitución (Art. 66). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mural o campaña sobre los derechos sexuales y reproductivos con sus responsabilidades, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los derechos sexuales y reproductivos? ¿Cómo lo aprendí dialogando con respeto? ¿Para qué me sirve en mi comunidad para ejercerlos? ¿Qué dificultades tuve al abordar el tema? Concluimos que conocer nuestros derechos nos permite vivir la sexualidad con dignidad y sin violencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos el respeto a los derechos sexuales y reproductivos de todas las personas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos los derechos sexuales y reproductivos como derechos humanos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un mural o campaña sobre los derechos sexuales y reproductivos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Derechos que protegen mi cuerpo y mi vida.',
      'Reconocemos los derechos sexuales y reproductivos como derechos humanos.',
      'cultural',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las áreas protegidas de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='Las áreas protegidas de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'Las áreas protegidas de Bolivia',
      'Presenta las categorías de áreas protegidas de Bolivia y su función en la conservación. Sirve para reconocer y valorar el patrimonio natural del territorio y asumir un rol en su cuidado.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de áreas protegidas bolivianas (el Madidi en La Paz, el Noel Kempff Mercado, el Tunari, el Sajama, Torotoro, Eduardo Avaroa) y nos preguntamos qué resguardan y por qué deben protegerse. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ÁREAS PROTEGIDAS: sus categorías de parque nacional, monumento natural, reserva de vida silvestre, santuario y ANMI dentro del sistema nacional, para conservar la biodiversidad y el patrimonio natural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mapa o catálogo de las áreas protegidas de Bolivia con su biodiversidad, y lo exponemos proponiendo acciones de cuidado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las áreas protegidas? ¿Cómo lo aprendí investigando el territorio? ¿Para qué me sirve en mi comunidad para valorar la naturaleza? ¿Qué dificultades tuve al clasificar las categorías? Concluimos que las áreas protegidas resguardan la vida y son patrimonio de todos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos las áreas protegidas como patrimonio natural del territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las categorías de áreas protegidas de Bolivia y su función.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un mapa o catálogo de las áreas protegidas de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Territorios que resguardan la vida.',
      'Investigamos las áreas protegidas y su papel en la conservación.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Flora y fauna en peligro de extinción y el banco de germoplasma
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='Flora y fauna en peligro de extinción y el banco de germoplasma';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'Flora y fauna en peligro de extinción y el banco de germoplasma',
      'Analiza las especies amenazadas de Bolivia, las categorías de conservación y el banco de germoplasma. Sirve para asumir la protección de la biodiversidad y de la diversidad genética del país.',
      1, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de especies bolivianas amenazadas (el cóndor andino, el jucumari, el gato andino, la mara, el palo santo, la yareta) y nos preguntamos por qué desaparecen y cómo evitar su extinción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la CONSERVACIÓN DE ESPECIES: la flora y fauna en peligro, las categorías de la UICN, la diversidad genética y el banco de germoplasma del INIAF, para proteger la biodiversidad y el futuro del país. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un catálogo de especies amenazadas de nuestra región con una propuesta de conservación, y lo presentamos como compromiso ante la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las especies en peligro y el germoplasma? ¿Cómo lo aprendí investigando especies? ¿Para qué me sirve en mi comunidad para conservarlas? ¿Qué dificultades tuve al proponer soluciones? Concluimos que proteger las especies y su diversidad genética asegura la vida de las futuras generaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos un compromiso con la conservación de las especies amenazadas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las especies en peligro, las categorías UICN y el banco de germoplasma.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un catálogo de especies amenazadas con una propuesta de conservación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Salvar las especies antes de perderlas.',
      'Producimos propuestas para conservar las especies amenazadas de Bolivia.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los pisos ecológicos de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='Los pisos ecológicos de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'Los pisos ecológicos de Bolivia',
      'Estudia los pisos ecológicos de Bolivia según altitud, clima y biodiversidad. Sirve para comprender la relación entre la geografía, el clima y la vida en el diverso territorio boliviano.',
      2, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de paisajes que conocemos o hemos visto (la Amazonía cálida, los valles templados, el altiplano frío, las cumbres nevadas) y observamos cómo la altitud cambia el clima, la vegetación y la fauna. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los PISOS ECOLÓGICOS: el macrotérmico, subtropical, mesotérmico, microtérmico o frío, páramo y gélido, definidos por su altitud y clima, para comprender la relación entre geografía y biodiversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un perfil altitudinal de Bolivia ubicando los pisos ecológicos con su clima, flora y fauna, y lo presentamos explicando cada nivel. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los pisos ecológicos? ¿Cómo lo aprendí comparando paisajes? ¿Para qué me sirve en mi comunidad para entender mi territorio? ¿Qué dificultades tuve al ubicar los pisos? Concluimos que la altitud y el clima organizan la rica biodiversidad de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valoramos la diversidad geográfica y biológica de nuestro territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Caracterizamos los pisos ecológicos de Bolivia según altitud y clima.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un perfil altitudinal con los pisos ecológicos y su biodiversidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La vida cambia con cada altura.',
      'Comparamos los pisos ecológicos y la biodiversidad de Bolivia.',
      'integrada',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El vermicompostaje y el manejo de residuos orgánicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='El vermicompostaje y el manejo de residuos orgánicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'El vermicompostaje y el manejo de residuos orgánicos',
      'Aplica el vermicompostaje como técnica para transformar residuos orgánicos en abono mediante lombrices. Sirve para reciclar la materia, cuidar el suelo y producir de forma sostenible en la comunidad.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de los residuos que generamos a diario (cáscaras de fruta y verdura del mercado, restos de cocina) y nos preguntamos cómo convertir esa basura orgánica en abono útil para el huerto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el VERMICOMPOSTAJE: la acción de las lombrices rojas (Eisenia fetida) que transforman los residuos orgánicos en humus rico en nutrientes, devolviendo la materia al suelo dentro del ciclo natural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Instalamos en grupos una vermicompostera escolar con lombrices y residuos orgánicos, llevamos un registro del proceso y compartimos el abono obtenido con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el vermicompostaje? ¿Cómo lo aprendí instalando la vermicompostera? ¿Para qué me sirve en mi comunidad para reciclar y abonar? ¿Qué dificultades tuve en el manejo de las lombrices? Concluimos que transformar los residuos en abono cuida el suelo y cierra el ciclo de los nutrientes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos con compromiso el reciclaje de los residuos orgánicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos el vermicompostaje y el papel de las lombrices en el reciclaje.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Instalamos una vermicompostera escolar y registramos su proceso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De los residuos al abono que nutre la tierra.',
      'Producimos abono orgánico transformando residuos con lombrices.',
      'ludica',6,'naturales','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Leyes de protección de la biodiversidad y derechos de la Madre Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='4°' AND trimestre=3
      AND titulo='Leyes de protección de la biodiversidad y derechos de la Madre Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','4°',3,
      'Leyes de protección de la biodiversidad y derechos de la Madre Tierra',
      'Analiza el marco normativo boliviano de protección de la biodiversidad y los derechos de la Madre Tierra. Sirve para comprender el respaldo legal a la conservación y asumir un compromiso ciudadano.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de problemas reales de nuestro territorio (los chaqueos e incendios forestales, la deforestación, la contaminación de ríos) y nos preguntamos qué normas protegen la naturaleza y cómo hacerlas cumplir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el MARCO NORMATIVO: la Ley de Derechos de la Madre Tierra, las leyes de protección de la biodiversidad y el sistema de áreas protegidas, articulados con la cosmovisión de respeto a la Pachamama. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un decálogo o propuesta ciudadana de protección de la biodiversidad basada en las leyes vigentes, y lo difundimos como compromiso ante la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las leyes de protección de la biodiversidad? ¿Cómo lo aprendí analizando problemas reales? ¿Para qué me sirve en mi comunidad para exigir su cumplimiento? ¿Qué dificultades tuve al relacionar ley y realidad? Concluimos que las leyes de la Madre Tierra respaldan el deber de cuidar la vida en nuestro territorio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asumimos un compromiso ciudadano con la protección de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explicamos las leyes de protección de la biodiversidad y los derechos de la Madre Tierra.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elaboramos un decálogo ciudadano de protección de la biodiversidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La ley al servicio de la vida y la Pachamama.',
      'Conocemos las leyes que protegen la biodiversidad y la Madre Tierra.',
      'cultural',6,'tecnologicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
