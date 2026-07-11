-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Comunicación y Lenguajes · 1° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Comunicación y Lenguajes, 1° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Las funciones de la comunicación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='Las funciones de la comunicación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'Las funciones de la comunicación',
      'Aborda las funciones informativa, persuasiva, motivadora, emotiva, poética, reguladora e interacción social. Sirve para reconocer la intención con la que cada emisor nos habla.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Escuchamos en el aula un noticiero de radio comunitaria y un spot publicitario boliviano (jingle de feria), y comparamos con qué intención nos habla cada mensaje. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las FUNCIONES DE LA COMUNICACIÓN: informativa, persuasiva, motivadora, emotiva, poética, reguladora e interacción social, para identificar la intención de cada emisor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un panel con recortes de la prensa local, clasificamos cada mensaje según su función comunicativa y lo exponemos, turnándonos la palabra ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre las funciones de la comunicación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Concluimos que reconocer la intención de un mensaje nos vuelve receptores críticos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el diálogo respetuoso al interpretar los mensajes de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende las funciones de la comunicación y la intención comunicativa que expresan.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Clasifica mensajes reales de su entorno según la función que cumplen.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Detrás de cada mensaje hay una intención.',
      'Descubrimos para qué se comunica cada mensaje de nuestro entorno.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El lenguaje: funciones y niveles de la lengua
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='El lenguaje: funciones y niveles de la lengua';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'El lenguaje: funciones y niveles de la lengua',
      'Aborda las funciones del lenguaje (emotiva, referencial, poética, fática, apelativa, metalingüística) y los niveles de la lengua. Sirve para adecuar cómo hablamos a cada situación.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Conversamos sobre cómo hablamos en el recreo con amigos y cómo hablaríamos en un acto cívico, y registramos las diferencias de palabras y tono que usamos en cada situación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las FUNCIONES DEL LENGUAJE (emotiva, referencial, poética, fática, apelativa) y los NIVELES de la lengua (coloquial, común, culto, literario), para adecuar cómo hablamos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Redactamos en parejas dos versiones de una misma solicitud, una en nivel coloquial y otra en nivel formal, y las leemos en voz alta comparando su efecto ante los compañeros. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre las funciones y los niveles de la lengua? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Comprendemos que elegir el nivel adecuado mejora nuestra comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Respeta las distintas formas de hablar presentes en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue las funciones del lenguaje y los niveles de la lengua.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Adecua su expresión oral y escrita al contexto comunicativo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una misma idea, muchas maneras de decirla.',
      'Aprendemos a adecuar nuestra expresión según la función y el nivel.',
      'cultural',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los tipos de lenguaje según su uso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='Los tipos de lenguaje según su uso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'Los tipos de lenguaje según su uso',
      'Aborda el lenguaje por su origen (natural y artificial), por su especialización (común y técnico) y por su formalidad (formal e informal). Sirve para usar el registro apropiado.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Observamos situaciones cotidianas (una charla familiar, una consulta médica, el aprendizaje de una segunda lengua) y comentamos qué tipo de lenguaje se emplea en cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los TIPOS DE LENGUAJE: por su origen (natural y artificial), por su especialización (común y técnico) y por su formalidad (formal e informal), para usar el registro apropiado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Creamos en grupos un cuadro comparativo con ejemplos propios de cada tipo de lenguaje y lo socializamos, explicando cuándo conviene usar cada registro en la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre los tipos de lenguaje? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Reconocemos que el registro correcto facilita el entendimiento entre las personas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Aprecia la riqueza de los distintos registros del lenguaje.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Clasifica el lenguaje por su origen, especialización y formalidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Selecciona el tipo de lenguaje pertinente a cada situación comunicativa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El lenguaje se viste según la ocasión.',
      'Reconocemos qué tipo de lenguaje conviene a cada situación.',
      'integrada',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las unidades mínimas del lenguaje: fonemas y grafemas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='Las unidades mínimas del lenguaje: fonemas y grafemas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'Las unidades mínimas del lenguaje: fonemas y grafemas',
      'Aborda el fonema (sonido) y el grafema (letra), sus tipos vocálicos y consonánticos y los dígrafos ch y ll. Sirve para relacionar sonido y escritura con corrección.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Jugamos a formar palabras reordenando letras sueltas (anagramas con rama, calor, paloma) y notamos cómo un mismo sonido puede escribirse con distintas letras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las UNIDADES MÍNIMAS DEL LENGUAJE: el fonema (sonido) y el grafema (letra), sus tipos vocálicos y consonánticos y los dígrafos ch y ll, para escribir con corrección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas trabalenguas creativos que jueguen con fonemas parecidos y los socializamos en el aula, corrigiendo juntos la escritura de los grafemas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre fonemas y grafemas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Entendemos que distinguir sonido y letra mejora nuestra lectura y escritura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra interés y cuidado por escribir correctamente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Diferencia el fonema del grafema y reconoce sus tipos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Relaciona sonidos y letras al formar y escribir palabras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del sonido a la letra, ladrillos de las palabras.',
      'Exploramos las piezas más pequeñas con que se arma la lengua.',
      'ludica',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los signos de puntuación que indican pausa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='Los signos de puntuación que indican pausa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'Los signos de puntuación que indican pausa',
      'Aborda la coma, el punto (seguido, aparte y final) y el punto y coma. Sirve para dar claridad y sentido a los textos que escribimos y leemos.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Leemos oraciones donde una coma cambia el sentido («No, espere» y «No espere») y descubrimos cómo la puntuación transforma el mensaje que queremos transmitir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los SIGNOS DE PUNTUACIÓN que indican pausa: la coma, el punto (seguido, aparte y final) y el punto y coma, para dar claridad y sentido a nuestros textos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Escribimos en grupos un breve texto sobre el cuidado del agua y colocamos correctamente comas, puntos y punto y coma, revisándolo entre compañeros antes de leerlo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre los signos de pausa? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Comprendemos que puntuar bien evita confusiones y ordena nuestras ideas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Es cuidadoso y responsable al redactar textos claros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce los usos de la coma, el punto y el punto y coma.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica correctamente los signos de pausa en su escritura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una coma puede condenar o salvar.',
      'Descubrimos cómo la pausa correcta cambia el sentido del mensaje.',
      'creativa',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las palabras polisémicas y la familia léxica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=1
      AND titulo='Las palabras polisémicas y la familia léxica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',1,
      'Las palabras polisémicas y la familia léxica',
      'Aborda la familia léxica (raíces compartidas, derivación) y las palabras polisémicas comprendidas por su contexto. Sirve para enriquecer y precisar el vocabulario.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Comentamos frases con la palabra «planta» (del pie, del jardín, de alimentos, planta baja) y descubrimos cómo el contexto define su significado en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la FAMILIA LÉXICA y las PALABRAS POLISÉMICAS: raíces compartidas, derivación con prefijos y sufijos, y significados según el contexto, para enriquecer nuestro vocabulario. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos la familia léxica de palabras como sol, flor o pan y redactamos un breve relato con términos polisémicos, compartiéndolo con la comunidad de aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre la familia léxica y la polisemia? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Reconocemos que un vocabulario rico mejora nuestra expresión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Demuestra curiosidad por ampliar su vocabulario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la familia léxica y el valor del contexto en la polisemia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Forma familias de palabras y usa términos polisémicos según el contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una raíz, muchas palabras; una palabra, muchos sentidos.',
      'Ampliamos el vocabulario descubriendo raíces y significados según el contexto.',
      'investigativa',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Uso correcto de las letras b, v, c, s y z
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='Uso correcto de las letras b, v, c, s y z';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'Uso correcto de las letras b, v, c, s y z',
      'Aborda las reglas ortográficas de b, v, c, s y z por terminaciones, prefijos y familias de palabras. Sirve para escribir sin errores y comunicarnos con claridad.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Revisamos un párrafo con errores (hisieron, jeografía, travajar) y detectamos las palabras mal escritas, preguntándonos qué regla ortográfica se incumple en cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el USO DE LAS LETRAS b, v, c, s y z: reglas por terminaciones, prefijos y familias de palabras, para escribir sin errores y comunicarnos con claridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas un fichero de reglas con ejemplos propios y corregimos textos reales del aula, aplicando el uso correcto de b, v, c, s y z. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre el uso de b, v, c, s y z? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Comprendemos que la ortografía cuida el prestigio de lo que escribimos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume con responsabilidad el cuidado de la ortografía.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce las reglas del uso de b, v, c, s y z.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Corrige y escribe palabras aplicando las reglas ortográficas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada letra tiene su regla y su lugar.',
      'Dominamos las reglas que distinguen b, v, c, s y z.',
      'productiva',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Uso correcto de las letras g, j, ll, y, r y rr
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='Uso correcto de las letras g, j, ll, y, r y rr';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'Uso correcto de las letras g, j, ll, y, r y rr',
      'Aborda las reglas de g, j, ll, y, r y rr por sílabas, terminaciones y sonidos fuertes y suaves. Sirve para lograr una escritura correcta y legible.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Competimos por equipos completando palabras a las que faltan letras (cigüe_a, corre_ir, ca_o) y justificamos con la regla la letra que corresponde en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el USO DE LAS LETRAS g, j, ll, y, r y rr: reglas por sílabas, terminaciones y sonidos fuertes y suaves, para lograr una escritura correcta y legible. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Creamos en grupos un juego de tarjetas ortográficas con las reglas de g, j, ll, y, r y rr, y lo ponemos a prueba con otro equipo del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre el uso de g, j, ll, y, r y rr? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Concluimos que conocer estas reglas nos da seguridad al escribir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Participa con entusiasmo y honestidad en los retos ortográficos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Domina las reglas del uso de g, j, ll, y, r y rr.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica correctamente estas letras al completar y redactar palabras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sonidos que se parecen, letras que se distinguen.',
      'Aprendemos a elegir la letra correcta cuando el sonido confunde.',
      'ludica',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El diccionario y el orden alfabético
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='El diccionario y el orden alfabético';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'El diccionario y el orden alfabético',
      'Aborda el orden alfabético y la estructura del diccionario: entrada, acepciones, etimología, abreviaturas y ejemplos. Sirve para ampliar el vocabulario y precisar la comunicación.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Organizamos por orden alfabético una lista de palabras de nuestra región y buscamos su significado, notando cómo el diccionario ordena y define cada voz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el USO DEL DICCIONARIO: orden alfabético, entrada, acepciones, etimología, abreviaturas y ejemplos, para ampliar el vocabulario y precisar la comunicación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas un «diario de palabras nuevas» con definiciones, sinónimos y ejemplos de uso, y lo compartimos en el aula durante una semana. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre el uso del diccionario? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Reconocemos que el diccionario es una herramienta para aprender de forma autónoma. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el estudio autónomo y la búsqueda del saber.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce el orden alfabético y la estructura de la entrada del diccionario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Consulta el diccionario para definir, ordenar y ampliar palabras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El diccionario, una ventana a nuevas palabras.',
      'Nos volvemos expertos en buscar y comprender las palabras.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las literaturas originarias: aymara, quechua y guaraní
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='Las literaturas originarias: aymara, quechua y guaraní';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'Las literaturas originarias: aymara, quechua y guaraní',
      'Aborda la oralidad de las NyPIOs: fábulas aymaras (Mallku y Tiwula), lírica quechua (Arawi, Ollantay) y relatos guaraníes, de carácter cosmogónico y didáctico. Sirve para valorar nuestras raíces.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Leemos la «Leyenda guaraní del Sol y de la Luna» y recordamos relatos orales de nuestros abuelos, reconociendo la sabiduría que las culturas transmiten por la palabra hablada. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las LITERATURAS ORIGINARIAS: la oralidad aymara (Mallku y Tiwula), quechua (Arawi, Ollantay) y guaraní, de carácter cosmogónico y didáctico, para valorar nuestras raíces. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Recopilamos con la comunidad un relato oral en lengua originaria de nuestra región, lo transcribimos y lo dramatizamos en grupos, cuidando su mensaje ancestral. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre las literaturas originarias? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Comprendemos que la oralidad preserva la identidad de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora y respeta las expresiones literarias de las culturas originarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce las características de las literaturas aymara, quechua y guaraní.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Recopila y recrea relatos orales de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La palabra que nuestros pueblos heredaron.',
      'Redescubrimos la sabiduría oral de las culturas originarias de Bolivia.',
      'cultural',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La literatura de la Guerra del Chaco
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='La literatura de la Guerra del Chaco';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'La literatura de la Guerra del Chaco',
      'Aborda a los autores que narraron la contienda: Augusto Céspedes, Augusto Guzmán, Jesús Lara y Óscar Cerruto, y sus obras testimoniales. Sirve para comprender nuestra historia y valorar la paz.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Leemos un fragmento de «El pozo» de Augusto Céspedes y comentamos cómo la literatura relata el sufrimiento de los soldados bolivianos en la Guerra del Chaco. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la LITERATURA DE LA GUERRA DEL CHACO: autores como Céspedes, Augusto Guzmán, Jesús Lara y Óscar Cerruto, y sus obras testimoniales, para comprender nuestra historia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Investigamos en grupos la vida y obra de un autor del Chaco y elaboramos una infografía digital que exponemos, reflexionando sobre el valor de la paz. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre la literatura del Chaco? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Reconocemos que la literatura testimonial nos ayuda a valorar la paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Reflexiona sobre el valor de la paz a partir de la memoria histórica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Identifica autores y obras de la literatura de la Guerra del Chaco.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Investiga y presenta la obra de un escritor del Chaco.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voces desde las trincheras del Chaco.',
      'Conocemos a los escritores que contaron la guerra que vivieron.',
      'investigativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La formación de palabras por composición y parasíntesis
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=2
      AND titulo='La formación de palabras por composición y parasíntesis';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',2,
      'La formación de palabras por composición y parasíntesis',
      'Aborda la composición (una sola palabra, palabra compuesta o unida por guion), la parasíntesis y los interfijos. Sirve para comprender y crear términos con precisión.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Analizamos palabras como sacacorchos, pararrayos y centrocampista, y descubrimos cómo se unen dos raíces o un prefijo y un sufijo para crear un nuevo significado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la FORMACIÓN DE PALABRAS por composición (una palabra, compuesta o con guion), parasíntesis e interfijos, para comprender y crear términos con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Inventamos en parejas palabras compuestas y parasintéticas para nombrar objetos de nuestra comunidad y armamos con ellas un cartel ilustrado para el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre la composición y la parasíntesis? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Entendemos que la lengua crece combinando sus propias piezas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra creatividad y rigor al trabajar con las palabras.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue la composición, la parasíntesis y los interfijos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Forma palabras nuevas por composición y parasíntesis.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que nacen de la unión de otras.',
      'Descubrimos cómo se crean palabras nuevas combinando raíces y afijos.',
      'creativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La denotación y la connotación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='La denotación y la connotación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'La denotación y la connotación',
      'Aborda el significado literal (denotación) y las asociaciones emocionales y culturales (connotación) de palabras e imágenes. Sirve para leer con criterio los mensajes de nuestro entorno.',
      2, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Interpretamos la palabra e imagen «rosa» en sentido literal y afectivo, y frases como «con el corazón en la mano», distinguiendo lo que dicen y lo que sugieren. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la DENOTACIÓN (significado literal y objetivo) y la CONNOTACIÓN (asociaciones emocionales y culturales), para leer con criterio los mensajes de nuestro entorno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Creamos en parejas un breve poema con las palabras «luz» y «amor» en sentido literal y figurado, y lo compartimos analizando su connotación con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre denotación y connotación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Comprendemos que interpretar el sentido oculto nos hace lectores críticos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Interpreta con sentido crítico los mensajes de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Diferencia el significado denotativo del connotativo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Analiza y crea mensajes distinguiendo sentido literal y figurado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que las palabras dicen y lo que sugieren.',
      'Aprendemos a leer entre líneas el sentido literal y el figurado.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los minimedios de comunicación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Los minimedios de comunicación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'Los minimedios de comunicación',
      'Aborda el periódico mural, el afiche, el cartel y el folleto (tríptico, volante) y su diferencia con los medios masivos. Sirve para comunicar ideas a grupos de nuestra comunidad.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Observamos un afiche y un periódico mural de nuestra unidad educativa y comentamos cómo transmiten un mensaje a un grupo con textos e imágenes de bajo costo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los MINIMEDIOS: periódico mural, afiche, cartel, folleto (tríptico, volante) y su diferencia con los medios masivos, para comunicar ideas a nuestra comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un periódico mural o un afiche sobre el cuidado del agua y lo exponemos en la unidad educativa, evaluando entre todos su claridad e impacto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre los minimedios? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Reconocemos que con recursos sencillos podemos informar y concienciar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Colabora en la difusión de mensajes útiles para su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue los minimedios de los medios masivos y sus características.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Diseña un minimedio para comunicar un mensaje a un grupo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comunicar mucho con pocos recursos.',
      'Usamos medios sencillos para llevar un mensaje a nuestra comunidad.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las funciones de las imágenes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Las funciones de las imágenes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'Las funciones de las imágenes',
      'Aborda las funciones informativa, expresiva, exhortativa y estética de la imagen, con sus características. Sirve para interpretar y crear mensajes visuales con intención.',
      1, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Analizamos imágenes de nuestro entorno (una señal de tránsito, un mural, una fotografía) y preguntamos qué busca cada una: informar, emocionar, exhortar o embellecer. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las FUNCIONES DE LAS IMÁGENES: informativa, expresiva, exhortativa y estética, con sus características, para interpretar y crear mensajes visuales con intención. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Seleccionamos en grupos cuatro imágenes que cumplan cada función, una con mensaje de despatriarcalización, y las presentamos en una galería digital comentada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre las funciones de las imágenes? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Comprendemos que las imágenes también transmiten intenciones y valores. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el lenguaje visual como medio para promover la equidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce las funciones informativa, expresiva, exhortativa y estética.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Interpreta y selecciona imágenes según la función que cumplen.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Toda imagen comunica algo.',
      'Descubrimos para qué sirve cada imagen que vemos y creamos.',
      'creativa',6,'tecnológicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los signos de puntuación que indican entonación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Los signos de puntuación que indican entonación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'Los signos de puntuación que indican entonación',
      'Aborda los signos de interrogación, admiración, las comillas y la diéresis, con sus normas de escritura. Sirve para leer y escribir con la entonación correcta.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Leemos en voz alta oraciones sin signos («Qué frío hace», «Cómo estás») y descubrimos cómo la interrogación y la admiración cambian la entonación y el sentido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los SIGNOS DE ENTONACIÓN: interrogación (¿?), admiración (¡!), comillas y diéresis, con sus normas de escritura, para leer y escribir con la entonación correcta. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Escribimos en parejas un diálogo cotidiano colocando correctamente los signos de entonación y lo dramatizamos ante el curso, cuidando la entonación al leer. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre los signos de entonación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Concluimos que estos signos dan expresividad y claridad a lo que decimos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Cuida la correcta expresión al comunicarse por escrito.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce el uso de la interrogación, la admiración, las comillas y la diéresis.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica los signos de entonación en textos y lecturas expresivas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los signos que le dan voz al texto.',
      'Aprendemos a marcar la entonación al leer y escribir.',
      'ludica',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los sinónimos y los antónimos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Los sinónimos y los antónimos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'Los sinónimos y los antónimos',
      'Aborda los sinónimos (absolutos y relativos) y los antónimos (graduales, complementarios y recíprocos). Sirve para enriquecer el vocabulario y evitar repeticiones.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Jugamos a reemplazar palabras de una noticia por sinónimos (alegre, feliz, contento) y por antónimos, y observamos cómo cambia o se conserva el sentido del texto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los SINÓNIMOS (absolutos y relativos) y los ANTÓNIMOS (graduales, complementarios y recíprocos), para enriquecer el vocabulario y evitar repeticiones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Completamos en grupos una tabla de sinónimos y antónimos con palabras de uso cotidiano y creamos un crucigrama que intercambiamos con otro equipo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre sinónimos y antónimos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Reconocemos que variar las palabras hace nuestros textos más ricos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Se esfuerza por expresarse con variedad y precisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Clasifica los sinónimos y los antónimos según su tipo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Emplea sinónimos y antónimos para mejorar sus textos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que se acercan y palabras que se oponen.',
      'Ampliamos nuestro vocabulario jugando con semejanzas y contrarios.',
      'integrada',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los neologismos y la terminología de las redes sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='1°' AND trimestre=3
      AND titulo='Los neologismos y la terminología de las redes sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','1°',3,
      'Los neologismos y la terminología de las redes sociales',
      'Aborda los neologismos y anglicismos de las redes (like, hashtag, feed) y la interacción virtual sincrónica y asincrónica. Sirve para reflexionar sobre los cambios de nuestra lengua.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Recopilamos términos que usamos en redes (like, hashtag, feed, seguir) y comentamos cuáles son neologismos o préstamos del inglés y qué palabras del español los reemplazan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los NEOLOGISMOS y la TERMINOLOGÍA de las redes: préstamos, anglicismos e interacción sincrónica y asincrónica, para reflexionar sobre los cambios de la lengua. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un glosario ilustrado que traduce términos de redes al español y lo compartimos, debatiendo cómo cuidar nuestra lengua en entornos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre los neologismos de las redes? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Comprendemos que la lengua cambia y que podemos usarla con criterio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Reflexiona críticamente sobre el uso de la lengua en las redes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce neologismos, préstamos y formas de interacción virtual.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Elabora un glosario que relaciona términos de redes con el español.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras nuevas para un mundo conectado.',
      'Analizamos cómo las redes transforman las palabras que usamos.',
      'investigativa',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
