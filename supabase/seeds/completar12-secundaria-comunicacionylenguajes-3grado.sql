-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Comunicación y Lenguajes · 3° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Lengua Castellana, 3° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El verbo y su clasificación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='El verbo y su clasificación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',1,
      'El verbo y su clasificación',
      'Aborda la clasificación del verbo por su flexión (regulares, irregulares y defectivos) y por su significado (copulativos, transitivos e intransitivos). Sirve para conjugar y emplear los verbos con propiedad al hablar y escribir.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos clasificando en tarjetas los verbos de un cuento boliviano (caminar, ir, haber, llover) y notamos que unos siguen un patrón y otros cambian de raíz al conjugarse. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la CLASIFICACIÓN DEL VERBO: regulares, irregulares y defectivos por su flexión, y copulativos, transitivos e intransitivos por su significado, para conjugar con propiedad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un cuadro con ejemplos de cada clase de verbo tomados de nuestra habla cotidiana y lo exponemos ante el curso para corregirnos entre todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre las clases de verbo? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Clasificar los verbos afina nuestra conjugación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la corrección verbal como aporte a una comunicación precisa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue las clases de verbo por su flexión y su significado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Clasifica y conjuga verbos regulares, irregulares y defectivos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los verbos también se agrupan en familias.',
      'Clasificamos los verbos por su flexión y su significado.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los verbos pronominales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='Los verbos pronominales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',1,
      'Los verbos pronominales',
      'Estudia los verbos pronominales, aquellos que se conjugan con un pronombre átono (me, te, se, nos), en sus formas reflexivas y recíprocas. Sirve para expresar con claridad acciones que recaen en el propio sujeto.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos observando frases de la vida diaria (me levanto, nos saludamos, se peina) y descubrimos que algunos verbos necesitan un pronombre para completar su sentido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los VERBOS PRONOMINALES: el uso del pronombre átono me, te, se y nos, y sus formas reflexivas y recíprocas, para expresar acciones que recaen en el sujeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Redactamos en parejas un breve relato sobre la rutina de nuestra familia empleando verbos pronominales, los subrayamos e intercambiamos los textos para revisarlos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre los verbos pronominales? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Los verbos pronominales enriquecen nuestra expresión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra interés por expresarse con precisión gramatical.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende qué son los verbos pronominales y sus formas reflexivas y recíprocas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Emplea verbos pronominales al redactar textos sobre su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Verbos que se acompañan de un pronombre.',
      'Reconocemos y usamos los verbos pronominales reflexivos y recíprocos.',
      'integrada',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La literatura clásica: la épica grecolatina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='La literatura clásica: la épica grecolatina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',1,
      'La literatura clásica: la épica grecolatina',
      'Aborda la literatura clásica grecolatina en sus géneros épico, lírico y dramático, con autores como Homero, Safo y Esquilo. Sirve para reconocer las raíces de la literatura occidental y compararlas con nuestra tradición oral.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos escuchando un fragmento de la Odisea junto a un relato oral andino y conversamos sobre cómo ambas culturas narran las hazañas de sus héroes y dioses. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la LITERATURA CLÁSICA: los géneros épico, lírico y dramático grecolatinos, con Homero, Safo y Esquilo, y su carácter mitológico, estético y didáctico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos una línea de tiempo ilustrada de la literatura clásica con sus obras y autores, y la exponemos comparándola con relatos de nuestros pueblos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la literatura clásica? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Las raíces clásicas dialogan con nuestra tradición oral. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Aprecia el legado de la literatura clásica y su diálogo con la cultura propia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce los géneros y autores de la literatura clásica grecolatina.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Compara relatos clásicos con narraciones de la tradición oral boliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las voces antiguas que fundaron la literatura.',
      'Reconocemos la literatura clásica grecolatina y sus géneros.',
      'cultural',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La literatura medieval y los cantares de gesta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='La literatura medieval y los cantares de gesta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',1,
      'La literatura medieval y los cantares de gesta',
      'Estudia la literatura medieval europea: la literatura religiosa y profana, los cantares de gesta y el predominio de los textos anónimos de tradición oral. Sirve para comprender cómo la voz del pueblo sostuvo la creación literaria.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo un fragmento del Cantar del Mío Cid y lo comparamos con las coplas que aún se transmiten de boca en boca en nuestras comunidades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la LITERATURA MEDIEVAL: la literatura religiosa y profana, los cantares de gesta y los textos anónimos de tradición oral, difundidos por los juglares. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Investigamos en parejas un relato o copla anónima de nuestra región, la transcribimos como un cantar y la compartimos en una antología del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la literatura medieval? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? La voz anónima del pueblo también hace literatura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la tradición oral como fuente viva de creación literaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende los rasgos de la literatura medieval y sus cantares de gesta.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Recopila y transcribe textos anónimos de la tradición oral de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Juglares y cantares que el pueblo guardó.',
      'Reconocemos la literatura medieval y sus cantares de gesta.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El Renacimiento literario
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='El Renacimiento literario';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',1,
      'El Renacimiento literario',
      'Aborda el Renacimiento literario: el humanismo, el antropocentrismo y la recuperación de la cultura clásica, con poetas como Garcilaso de la Vega. Sirve para entender el giro hacia el ser humano como centro de la creación.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo un soneto de Garcilaso de la Vega y comentamos por qué en él el ser humano, el amor y la naturaleza pasan a ocupar el centro del poema. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el RENACIMIENTO LITERARIO: el humanismo, el antropocentrismo, la recuperación de lo clásico y la lírica de Garcilaso, con sus temas de amor y naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Componemos en parejas un breve poema de tema humano y natural inspirado en nuestro paisaje boliviano y lo compartimos en un recital renacentista del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el Renacimiento? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? El Renacimiento puso al ser humano en el centro del arte. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la dignidad del ser humano expresada en la literatura renacentista.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce el humanismo y el antropocentrismo del Renacimiento literario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Compone poemas breves inspirados en los temas renacentistas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El renacer de la palabra y del ser humano.',
      'Reconocemos los rasgos del Renacimiento literario.',
      'creativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El Barroco y el Siglo de Oro español
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=1
      AND titulo='El Barroco y el Siglo de Oro español';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',1,
      'El Barroco y el Siglo de Oro español',
      'Estudia el Siglo de Oro español (siglos XVI y XVII), la novela picaresca y autores como Cervantes, Lope de Vega y Góngora. Sirve para valorar el mayor florecimiento de la literatura en nuestra lengua.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo un fragmento de Don Quijote y buscando en internet una edición del Lazarillo, y comentamos por qué esta época se llamó Siglo de Oro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el SIGLO DE ORO: su periodo (siglos XVI y XVII), la novela picaresca y los autores Cervantes, Lope de Vega y Góngora, con los temas de la honra y el honor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos una infografía digital sobre el Siglo de Oro con sus obras y autores y la difundimos en el mural o en las redes del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el Siglo de Oro? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? El Siglo de Oro elevó nuestra lengua a su máximo esplendor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la riqueza del Siglo de Oro como patrimonio de la lengua castellana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce los autores, obras y rasgos del Siglo de Oro español.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Sintetiza en una infografía las características del Siglo de Oro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El siglo dorado de la lengua castellana.',
      'Reconocemos el Siglo de Oro español y sus grandes autores.',
      'productiva',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los subgéneros líricos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Los subgéneros líricos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',2,
      'Los subgéneros líricos',
      'Aborda los subgéneros líricos: el himno, la canción, la oda, la elegía y la sátira, según su forma, temática e intención. Sirve para reconocer y crear poesía atendiendo a su propósito expresivo.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo el himno de nuestro departamento y una canción de protesta boliviana, y notamos cómo cada uno expresa un sentimiento distinto en sus versos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los SUBGÉNEROS LÍRICOS: el himno, la canción, la oda, la elegía y la sátira, según su forma, su temática y la intención expresiva del autor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Componemos en grupos un texto lírico del subgénero que elijamos sobre un tema de nuestra comunidad y lo declamamos o cantamos en un recital del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre los subgéneros líricos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cada subgénero da una voz distinta al sentimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra sensibilidad y gusto por las distintas formas de la lírica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue los subgéneros líricos por su intención y temática.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Compone textos líricos según el subgénero elegido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas formas de cantar el sentimiento.',
      'Clasificamos los subgéneros líricos por su intención y temática.',
      'creativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las reglas generales de acentuación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='Las reglas generales de acentuación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',2,
      'Las reglas generales de acentuación',
      'Estudia el acento prosódico y ortográfico y la clasificación de las palabras en agudas, graves, esdrújulas y sobreesdrújulas. Sirve para colocar la tilde con corrección en nuestros escritos.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo en voz alta palabras de una noticia local (Potosí, cóndor, periódico) y descubrimos en qué sílaba recae la fuerza de voz en cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las REGLAS DE ACENTUACIÓN: el acento prosódico y ortográfico, y las palabras agudas, graves, esdrújulas y sobreesdrújulas, según su sílaba tónica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas un afiche que clasifique palabras de nuestro entorno según su acentuación y lo usamos en un dictado mutuo entre grupos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la acentuación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Acentuar bien da claridad y corrección a lo que escribimos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra rigor y cuidado al acentuar sus escritos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Diferencia las palabras agudas, graves, esdrújulas y sobreesdrújulas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica las reglas generales de acentuación en su redacción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La sílaba fuerte y su tilde.',
      'Aplicamos las reglas generales de acentuación en nuestros textos.',
      'productiva',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El tema y los subtemas en la comprensión de textos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='El tema y los subtemas en la comprensión de textos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',2,
      'El tema y los subtemas en la comprensión de textos',
      'Aborda la identificación del tema central y los subtemas que lo sustentan, organizados por párrafos. Sirve para comprender mejor lo que leemos y para ordenar nuestras ideas al escribir.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo un artículo sobre el cuidado del agua en nuestra región y preguntándonos «¿de qué trata el texto?» para hallar su asunto principal. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos EL TEMA Y LOS SUBTEMAS: el asunto principal que responde a la pregunta de qué trata el texto, y los asuntos secundarios que lo sustentan por párrafos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Redactamos individualmente un texto sobre un problema de nuestra comunidad, pintamos el tema y los subtemas con colores y lo compartimos en parejas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el tema y los subtemas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Distinguir tema y subtemas mejora nuestra comprensión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume con cuidado la organización de las ideas al leer y escribir.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la diferencia entre el tema central y los subtemas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Identifica el tema y los subtemas en textos de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La idea que sostiene todo el texto.',
      'Identificamos el tema y los subtemas de un texto.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La exposición oral y sus tipos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='La exposición oral y sus tipos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',2,
      'La exposición oral y sus tipos',
      'Estudia el texto expositivo oral, su estructura (introducción, desarrollo y conclusión) y sus tipos: divulgativo, especializado, narrativo, informativo y didáctico. Sirve para explicar temas con claridad ante un público.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos observando una exposición grabada sobre el Bicentenario y comentamos cómo el expositor organiza su tema y capta la atención del auditorio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la EXPOSICIÓN ORAL: su estructura de introducción, desarrollo y conclusión, y sus tipos divulgativo, especializado, narrativo, informativo y didáctico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Preparamos en grupos una exposición sobre un tema de interés comunitario con un esquema y apoyo visual, y la presentamos ante el curso cuidando la dicción. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la exposición oral? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Exponer con orden hace más claro nuestro mensaje. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra seguridad y respeto al exponer y al escuchar a los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la estructura y los tipos de la exposición oral.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Prepara y presenta exposiciones orales organizadas y claras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Explicar un tema con orden y claridad.',
      'Preparamos y presentamos exposiciones orales bien estructuradas.',
      'integrada',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La argumentación y la contraargumentación oral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='La argumentación y la contraargumentación oral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',2,
      'La argumentación y la contraargumentación oral',
      'Aborda el texto argumentativo oral: la tesis, el cuerpo argumentativo y la conclusión, y la contraargumentación que refuta ideas. Sirve para defender con razones nuestras opiniones y respetar las ajenas.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos escuchando en una radio comunitaria dos posturas sobre un tema local y distinguimos qué idea defiende cada hablante y con qué razones la sostiene. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la ARGUMENTACIÓN ORAL: la tesis, el cuerpo argumentativo y la conclusión, y la contraargumentación, que refuta con razones los argumentos contrarios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Organizamos en grupos una mesa de diálogo sobre un tema de nuestra comunidad, exponemos nuestra tesis con argumentos y respondemos a las objeciones con respeto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la argumentación oral? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Argumentar con razones fortalece el diálogo democrático. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume el diálogo argumentado con respeto por las ideas ajenas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la estructura de la argumentación y la contraargumentación oral.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Construye y sostiene argumentos y contraargumentos ante un tema.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Defender ideas con buenas razones.',
      'Construimos argumentos y contraargumentos en el discurso oral.',
      'ludica',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El taller de caligrafía: mándalas y cenefas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=2
      AND titulo='El taller de caligrafía: mándalas y cenefas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',2,
      'El taller de caligrafía: mándalas y cenefas',
      'Trabaja el trazo, la proporción y la concentración mediante ejercicios de caligrafía con mándalas y cenefas. Sirve para lograr una escritura legible y cuidada, ejercitando el pulso y la atención.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos observando cenefas de tejidos andinos y mándalas, y comentamos cómo el trazo repetido y ordenado educa el pulso y la concentración al escribir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el TALLER DE CALIGRAFÍA: el trazo, la proporción y el ritmo mediante mándalas y cenefas, para lograr una escritura legible, cuidada y ordenada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos individualmente una lámina de caligrafía con cenefas y un pensamiento boliviano, y armamos en grupo una exposición de trabajos en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí en el taller de caligrafía? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Una escritura cuidada comunica respeto por quien nos lee. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Cuida con esmero la presentación y legibilidad de sus escritos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce las pautas de trazo y proporción de una escritura legible.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Produce ejercicios caligráficos con mándalas y cenefas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Trazos que educan la mano y la mente.',
      'Ejercitamos la caligrafía con mándalas y cenefas.',
      'cultural',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La crónica periodística
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='La crónica periodística';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',3,
      'La crónica periodística',
      'Aborda la crónica periodística como subgénero informativo que narra un hecho real combinando información y estilo personal. Sirve para relatar acontecimientos de nuestra comunidad con veracidad y expresividad.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo una crónica sobre una fiesta patronal boliviana y notamos cómo el cronista informa el hecho y, a la vez, lo narra con su mirada personal. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la CRÓNICA PERIODÍSTICA: el subgénero informativo que narra un hecho real en orden temporal, uniendo la veracidad de la información con un estilo expresivo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Redactamos en parejas una crónica sobre un acontecimiento reciente de nuestra comunidad y la publicamos en el periódico mural o en un blog del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la crónica? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? La crónica cuenta nuestra realidad con veracidad y estilo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el periodismo veraz como servicio a la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende los rasgos de la crónica periodística como subgénero informativo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Redacta crónicas sobre acontecimientos de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Contar la realidad con voz propia.',
      'Reconocemos y redactamos la crónica periodística.',
      'cultural',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El artículo de opinión y la columna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El artículo de opinión y la columna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',3,
      'El artículo de opinión y la columna',
      'Estudia el género de opinión a través del artículo y la columna, que expresan el punto de vista del autor sobre un tema actual de interés social. Sirve para opinar con argumentos y responsabilidad.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo un artículo de opinión de un periódico boliviano sobre un tema actual y distinguimos si el autor informa un hecho o defiende su punto de vista. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el ARTÍCULO DE OPINIÓN Y LA COLUMNA: sus partes (titular, entrada y cuerpo), su carácter persuasivo y la firma del autor, que responde por lo que opina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Redactamos en parejas un artículo de opinión sobre un tema de interés en nuestra unidad educativa, lo firmamos y lo publicamos en el periódico escolar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el artículo de opinión? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Opinar con argumentos es ejercer nuestra voz ciudadana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume con responsabilidad la expresión de sus opiniones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce las partes y el propósito del artículo de opinión y la columna.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Redacta artículos de opinión firmados sobre temas de interés social.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La voz que opina sobre lo que importa.',
      'Reconocemos y redactamos el artículo de opinión y la columna.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El editorial y la crítica periodística
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El editorial y la crítica periodística';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',3,
      'El editorial y la crítica periodística',
      'Aborda el editorial, que expresa la postura del medio, y la crítica, que valora una obra o hecho cultural. Sirve para comprender cómo la prensa opina institucionalmente y para emitir juicios fundamentados.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos comparando un editorial de un diario nacional con una crítica de cine o de un libro, y notamos quién opina en cada uno y con qué propósito. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el EDITORIAL Y LA CRÍTICA: el editorial expresa sin firma la postura del medio sobre un tema, y la crítica valora con argumentos una obra o hecho cultural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Escribimos en grupos una crítica sobre un libro, una película o un evento cultural boliviano y la compartimos en una reseña para el periódico del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el editorial y la crítica? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? La crítica fundamentada educa nuestro juicio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el juicio fundamentado por encima de la opinión superficial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Diferencia el editorial y la crítica dentro del género de opinión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Redacta críticas argumentadas sobre obras o hechos culturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La opinión del medio y la mirada crítica.',
      'Distinguimos el editorial y la crítica en el género de opinión.',
      'creativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El taller ortográfico: uso de b, v, c, s y z
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El taller ortográfico: uso de b, v, c, s y z';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',3,
      'El taller ortográfico: uso de b, v, c, s y z',
      'Estudia las reglas ortográficas del uso de las letras b, v, c, s y z a partir de la producción de textos. Sirve para escribir con corrección y evitar los errores más frecuentes.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos revisando un texto con errores ortográficos y subrayando las palabras dudosas (había o avía, casa o caza), preguntándonos qué letra corresponde. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el USO DE B, V, C, S Y Z: sus reglas ortográficas y las terminaciones frecuentes (bir, ivo, ancia, oso, eza), para escribir con corrección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas un listado de palabras de nuestro entorno con estas letras, explicamos su regla y lo revisamos en un dictado mutuo entre grupos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el uso de estas letras? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? La ortografía correcta da claridad a nuestros escritos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra rigor y cuidado en la ortografía de sus textos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce las reglas de uso de las letras b, v, c, s y z.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica las reglas ortográficas de estas letras en su redacción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Letras que se parecen al oído.',
      'Aplicamos las reglas de uso de b, v, c, s y z.',
      'productiva',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El taller ortográfico: uso de g, j, r, rr y m
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El taller ortográfico: uso de g, j, r, rr y m';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',3,
      'El taller ortográfico: uso de g, j, r, rr y m',
      'Aborda las reglas ortográficas del uso de las letras g, j, r, rr y m a partir de la producción textual. Sirve para dominar los casos que más confusión generan al escribir.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo palabras de nuestra habla (gente, jinete, carro, cambio) y descubrimos cuándo el sonido cambia y qué letra corresponde en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el USO DE G, J, R, RR Y M: sus reglas ortográficas, la r doble entre vocales y la m antes de b y p, para escribir con corrección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Corregimos en grupos un texto con errores en estas letras, elaboramos la lista de palabras corregidas y explicamos la regla de cada una ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el uso de estas letras? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Dominar estas reglas mejora nuestra escritura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Cuida la corrección ortográfica como respeto hacia el lector.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce las reglas de uso de las letras g, j, r, rr y m.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica correctamente estas letras al producir sus textos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sonidos fuertes y letras dobles.',
      'Aplicamos las reglas de uso de g, j, r, rr y m.',
      'ludica',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El razonamiento verbal: deducción e inducción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='3°' AND trimestre=3
      AND titulo='El razonamiento verbal: deducción e inducción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','3°',3,
      'El razonamiento verbal: deducción e inducción',
      'Estudia la deducción, que va de lo general a lo particular, y la inducción, que va de lo particular a lo general, aplicadas al análisis de textos periodísticos. Sirve para razonar con lógica y leer con sentido crítico.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo una noticia boliviana con datos y porcentajes y preguntándonos qué conclusión general podemos extraer de esos casos particulares. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el RAZONAMIENTO VERBAL: la deducción, que va de lo general a lo particular, y la inducción, que va de lo particular a lo general, aplicadas al periodismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Analizamos en parejas una noticia aplicando la deducción y la inducción en un cuadro, y compartimos nuestras conclusiones con los demás grupos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la deducción y la inducción? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Razonar con lógica nos hace lectores más críticos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume una actitud crítica y reflexiva frente a la información.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la deducción y la inducción como métodos de razonamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica la deducción y la inducción al analizar textos periodísticos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De lo general a lo particular y a la inversa.',
      'Aplicamos la deducción y la inducción al analizar textos.',
      'integrada',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
