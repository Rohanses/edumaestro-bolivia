-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Comunicación y Lenguajes · 5° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Lengua Castellana, 5° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El Boom Latinoamericano y sus grandes narradores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='El Boom Latinoamericano y sus grandes narradores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',1,
      'El Boom Latinoamericano y sus grandes narradores',
      'Aborda el Boom Latinoamericano como fenómeno editorial y cultural de los años sesenta y setenta y a sus grandes narradores. Sirve para comprender una de las etapas más brillantes de la narrativa en lengua española.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo el inicio de Cien años de soledad de Gabriel García Márquez y conversamos sobre Macondo, los gitanos y las sensaciones que despierta ese mundo tan reciente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el BOOM LATINOAMERICANO: su contexto de dictaduras y Revolución Cubana, y sus autores García Márquez, Cortázar, Vargas Llosa, Rulfo y Fuentes, para comprender su alcance mundial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos una galería de autores del Boom con una ficha de cada novelista y su obra emblemática, y la exponemos al curso comentando por qué marcaron la literatura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el Boom Latinoamericano? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? El Boom mostró al mundo la voz literaria de América Latina. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Aprecia el aporte de la narrativa latinoamericana al patrimonio cultural universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce el contexto y los representantes del Boom Latinoamericano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Identifica autores y obras del Boom en fichas de lectura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una explosión narrativa que conquistó al mundo.',
      'Reconocemos el Boom Latinoamericano y a sus principales representantes.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El realismo mágico y lo real maravilloso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='El realismo mágico y lo real maravilloso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',1,
      'El realismo mágico y lo real maravilloso',
      'Estudia el realismo mágico, que presenta lo extraordinario como algo cotidiano, y lo real maravilloso de la América mestiza. Sirve para leer y crear relatos donde la fantasía y la realidad conviven con naturalidad.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo un relato breve donde sucede algo imposible narrado con total naturalidad (una lluvia de flores, un muerto que conversa) y comentamos por qué no nos sorprende dentro de la historia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el REALISMO MÁGICO Y LO REAL MARAVILLOSO: la fusión de lo fantástico y lo real, la mutación del tiempo y el espacio, y el asombro ante lo cotidiano, para comprender esta estética. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Escribimos individualmente un microcuento de realismo mágico ambientado en nuestra comunidad y compartimos las creaciones en una ronda de lectura en voz alta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el realismo mágico? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? La imaginación nos ayuda a mirar de otro modo nuestra realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la imaginación como forma legítima de comprender la realidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue el realismo mágico de lo real maravilloso.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Crea relatos breves aplicando rasgos del realismo mágico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo maravilloso habita en lo cotidiano.',
      'Diferenciamos el realismo mágico de lo real maravilloso y creamos relatos.',
      'creativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El Boom Latinoamericano en Bolivia y la novela de la dictadura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='El Boom Latinoamericano en Bolivia y la novela de la dictadura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',1,
      'El Boom Latinoamericano en Bolivia y la novela de la dictadura',
      'Aborda el reflejo del Boom en Bolivia y las novelas que retrataron las dictaduras, los exilios y las luchas sociales. Sirve para valorar a los narradores bolivianos que dialogaron con la gran narrativa continental.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos comentando cómo los golpes de Estado vividos en Bolivia en los años setenta marcaron a escritores como Marcelo Quiroga Santa Cruz, y leemos una reseña de su novela Los deshabitados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el BOOM EN BOLIVIA: la narrativa de la dictadura y el exilio en Marcelo Quiroga Santa Cruz, Néstor Taboada Terán y Renato Prada Oropeza, para valorar el aporte boliviano al continente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un afiche informativo sobre un narrador boliviano de esa época y su obra, y lo presentamos explicando el contexto histórico que la inspiró. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la narrativa boliviana de la dictadura? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? La literatura guarda la memoria de nuestro pueblo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la memoria histórica preservada por la literatura boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce a los narradores bolivianos vinculados al Boom.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Investiga y expone obras de la narrativa boliviana de la dictadura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bolivia también narró su tiempo de dictaduras.',
      'Reconocemos a los narradores bolivianos vinculados al Boom.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las series verbales y el campo semántico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='Las series verbales y el campo semántico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',1,
      'Las series verbales y el campo semántico',
      'Estudia las series verbales como secuencias de palabras relacionadas por su significado dentro de un campo semántico. Sirve para enriquecer el vocabulario y resolver ejercicios de razonamiento verbal.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos jugando a completar series de palabras de nuestro entorno (llama, alpaca, vicuña; charango, quena, zampoña) y descubrimos qué relación de significado las une. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las SERIES VERBALES: el campo semántico y las relaciones de sinonimia, antonimia, cohiponimia y meronimia, para hallar el término que completa cada secuencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas un juego de tarjetas con series verbales sobre saberes bolivianos y lo intercambiamos con otro grupo para resolverlo entre todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre las series verbales? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Relacionar palabras por su significado enriquece nuestro vocabulario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra interés por ampliar y precisar su vocabulario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la relación semántica que ordena una serie verbal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Completa series verbales identificando el vínculo de significado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que siguen una lógica de significado.',
      'Completamos series verbales reconociendo su relación semántica.',
      'ludica',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las perífrasis verbales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='Las perífrasis verbales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',1,
      'Las perífrasis verbales',
      'Aborda las perífrasis verbales como construcciones de un verbo auxiliar y un verbo principal en infinitivo, gerundio o participio que funcionan como un solo verbo. Sirve para expresar matices de tiempo, modo y aspecto al redactar.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos observando frases de la conversación diaria (voy a estudiar, sigue lloviendo, debe llegar pronto) y notamos que dos verbos juntos expresan una sola acción con distinto matiz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las PERÍFRASIS VERBALES: el verbo auxiliar más un verbo principal en infinitivo, gerundio o participio, con sus matices de obligación, duración y resultado, para enriquecer la redacción. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Redactamos en parejas un breve texto sobre una jornada escolar empleando distintas perífrasis verbales y subrayamos cada una explicando el matiz que aporta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre las perífrasis verbales? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Combinar verbos con propiedad da precisión a lo que escribimos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Cuida la corrección y la riqueza al construir sus oraciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Identifica la estructura y los tipos de perífrasis verbales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Emplea perífrasis verbales para matizar sus escritos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos verbos que actúan como uno solo.',
      'Reconocemos y empleamos perífrasis verbales en nuestros textos.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las oraciones incompletas y la coherencia léxica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='Las oraciones incompletas y la coherencia léxica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',1,
      'Las oraciones incompletas y la coherencia léxica',
      'Estudia las oraciones incompletas como ejercicio de razonamiento verbal que exige elegir las palabras que dan sentido y coherencia al enunciado. Sirve para desarrollar la comprensión lectora y la precisión léxica.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo enunciados a los que les falta una palabra (La paciencia es una virtud cuando se necesitan decisiones meditadas) y discutimos qué opción da coherencia y sentido pleno a la frase. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las ORACIONES INCOMPLETAS: la coherencia semántica, la relación lógica entre los términos y la precisión léxica, para seleccionar la palabra que completa correctamente el sentido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un banco de oraciones incompletas sobre valores comunitarios, lo aplicamos como reto entre equipos y justificamos cada respuesta elegida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre las oraciones incompletas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Elegir la palabra exacta hace más clara nuestra comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la precisión de las palabras para comunicarse con claridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la coherencia que exige completar una oración.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Resuelve oraciones incompletas eligiendo el término adecuado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Elegir la palabra exacta que completa el sentido.',
      'Resolvemos oraciones incompletas eligiendo el término coherente.',
      'integrada',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El cine boliviano: del indigenismo al presente
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='El cine boliviano: del indigenismo al presente';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',2,
      'El cine boliviano: del indigenismo al presente',
      'Aborda la historia del cine boliviano desde el indigenismo de Jorge Sanjinés hasta las producciones actuales. Sirve para reconocer el cine como expresión de la identidad y las realidades sociales del país.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos viendo un fragmento o el tráiler de una película boliviana (Ukamau, Yawar Mallku o Utama) y conversamos sobre la realidad indígena y social que retrata. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el CINE BOLIVIANO: sus inicios en 1913, el cine junto al pueblo de Jorge Sanjinés y obras como Vuelve Sebastiana y Utama, para comprenderlo como espejo de nuestra identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos una línea de tiempo del cine nacional con sus películas y directores y la exponemos comentando cómo cada obra refleja su época. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el cine boliviano? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? El cine nacional narra en imágenes la vida de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Aprecia el cine boliviano como patrimonio cultural del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce hitos, directores y obras del cine boliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Organiza una línea de tiempo del cine nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un cine junto al pueblo y su identidad.',
      'Recorremos la historia del cine boliviano y sus obras emblemáticas.',
      'cultural',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El monólogo teatral y el teatro universal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='El monólogo teatral y el teatro universal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',2,
      'El monólogo teatral y el teatro universal',
      'Estudia el monólogo como recurso teatral que revela el mundo interior del personaje, a partir del teatro universal de William Shakespeare. Sirve para comprender y crear textos dramáticos que dan voz a la interioridad humana.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo en voz alta el monólogo Ser o no ser de Hamlet de William Shakespeare y comentamos las dudas, los miedos y las emociones que el personaje expresa a solas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el MONÓLOGO TEATRAL: la expresión del mundo interior, el soliloquio y su función dramática en el teatro universal, para valorar este recurso de la escena. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Escribimos individualmente un breve monólogo que dé voz a un personaje silenciado de nuestra comunidad, en especial una mujer, y lo interpretamos ante el curso cuidando el gesto y la entonación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el monólogo teatral? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Dar voz a la interioridad ayuda a comprender y respetar al otro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el teatro como medio para expresar la interioridad humana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Comprende la función del monólogo y el soliloquio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Redacta e interpreta un monólogo teatral breve.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La voz interior que se dice en voz alta.',
      'Analizamos el monólogo teatral en el teatro universal.',
      'creativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La narrativa boliviana contemporánea: rasgos y autores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='La narrativa boliviana contemporánea: rasgos y autores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',2,
      'La narrativa boliviana contemporánea: rasgos y autores',
      'Aborda la narrativa boliviana contemporánea, sus rasgos de intención social y sus autores desde la segunda mitad del siglo XX. Sirve para conocer las novelas y los cuentos que retratan la vida urbana y las luchas del país.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos comentando cómo la narrativa se trasladó del campo a la ciudad tras la Guerra del Chaco y la Revolución de 1952, y leemos una reseña de Felipe Delgado de Jaime Sáenz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la NARRATIVA CONTEMPORÁNEA: su intención social, sus personajes marginales, sus atmósferas urbanas y autores como Jaime Sáenz, Edmundo Paz Soldán y Ramón Rocha Monroy, para conocerla mejor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos una reseña de un cuento o una novela boliviana contemporánea y la publicamos en el periódico mural del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la narrativa boliviana contemporánea? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Nuestra narrativa actual retrata la vida y las luchas del país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora la literatura boliviana como reflejo de su realidad social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce los rasgos y autores de la narrativa contemporánea boliviana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Elabora reseñas de obras narrativas bolivianas actuales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La ciudad y sus voces en la narrativa actual.',
      'Reconocemos rasgos y autores de la narrativa boliviana contemporánea.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las siglas, las abreviaturas y los acrónimos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='Las siglas, las abreviaturas y los acrónimos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',2,
      'Las siglas, las abreviaturas y los acrónimos',
      'Estudia las siglas, las abreviaturas y los acrónimos, sus normas de formación, pronunciación y escritura. Sirve para leer y redactar con corrección los textos donde abundan estas formas reducidas.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos reuniendo siglas de uso boliviano (YPFB, BoA, ABC, EBA) y abreviaturas frecuentes (Sr., Dra., Avda.) y comentamos qué significan y cómo las leemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos las SIGLAS, ABREVIATURAS Y ACRÓNIMOS: la sigla formada por letras iniciales, la abreviatura con punto y el acrónimo pronunciado como palabra, con sus reglas de escritura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas un glosario ilustrado de siglas y abreviaturas de instituciones bolivianas y lo intercambiamos para resolver un cuestionario entre grupos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre las siglas y abreviaturas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Usar bien las formas reducidas da claridad y corrección al texto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra cuidado y corrección al emplear formas reducidas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue siglas, abreviaturas y acrónimos por sus reglas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Emplea correctamente siglas y abreviaturas en sus escritos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Formas breves para nombrar lo complejo.',
      'Diferenciamos siglas, abreviaturas y acrónimos y los usamos bien.',
      'productiva',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La escritura de los números y las referencias horarias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='La escritura de los números y las referencias horarias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',2,
      'La escritura de los números y las referencias horarias',
      'Aborda la escritura de los números romanos y arábigos y las normas de las referencias horarias. Sirve para expresar cantidades, siglos, fechas y horas con corrección en nuestros textos.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos observando cómo se escriben los siglos y las fechas del Bicentenario de Bolivia (siglo XXI, 6 de agosto de 2025) y las horas de nuestra jornada, y notamos las dudas frecuentes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la ESCRITURA DE LOS NÚMEROS: la numeración romana con mayúsculas, la arábiga en letras y las referencias horarias con antes y después del mediodía, para escribir cantidades y horas con corrección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un cartel con las efemérides del Bicentenario escribiendo siglos, fechas y horarios según las normas, y lo exhibimos en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la escritura de números y horas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Escribir bien cifras y horarios evita confusiones en la comunicación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Cuida la corrección al escribir cifras, fechas y horarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce las reglas de la numeración romana, arábiga y horaria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Escribe números, siglos y horas aplicando las normas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada número y cada hora en su forma correcta.',
      'Aplicamos las normas de la escritura de números y horas.',
      'integrada',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El teatro contemporáneo y sus tendencias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='El teatro contemporáneo y sus tendencias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',2,
      'El teatro contemporáneo y sus tendencias',
      'Estudia las tendencias del teatro contemporáneo, del realismo poético al teatro épico, de la crueldad y del absurdo, y su presencia en Bolivia. Sirve para comprender la renovación de la escena teatral moderna.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos comentando escenas de teatro que rompen con lo tradicional (personajes que hablan al público, situaciones absurdas) y las relacionamos con propuestas del Teatro Trono de El Alto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el TEATRO CONTEMPORÁNEO: el realismo poético, el teatro épico de Brecht, el de la crueldad y el del absurdo, y su desarrollo en Bolivia con César Brie y el Teatro Trono, para comprender su renovación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Creamos en grupos una escena breve inspirada en una tendencia contemporánea sobre un tema social de nuestro contexto y la representamos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el teatro contemporáneo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? El teatro contemporáneo nos invita a reflexionar sobre nuestra sociedad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Aprecia la experimentación del teatro contemporáneo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce las tendencias del teatro contemporáneo y sus autores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Representa una escena inspirada en una tendencia contemporánea.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuevas formas de romper las convenciones escénicas.',
      'Reconocemos las tendencias del teatro contemporáneo.',
      'cultural',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El texto científico y su lenguaje especializado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='El texto científico y su lenguaje especializado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',3,
      'El texto científico y su lenguaje especializado',
      'Aborda el texto científico, su lenguaje técnico, su objetividad y su estructura de introducción, desarrollo y conclusiones. Sirve para leer y producir escritos que comunican el conocimiento con rigor.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos leyendo un informe sobre el cambio climático de la ONU e identificamos su vocabulario técnico y los datos objetivos que presenta, comparándolo con un texto común. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el TEXTO CIENTÍFICO: su lenguaje especializado, su objetividad, su formalidad y su estructura de introducción, desarrollo y conclusiones, para comunicar el conocimiento con rigor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Redactamos en parejas un breve texto científico sobre un fenómeno de nuestra región empleando vocabulario técnico y una estructura ordenada, y lo revisamos entre grupos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el texto científico? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Comunicar con rigor y claridad fortalece la construcción del conocimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el rigor y la objetividad al comunicar el conocimiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce las características y la estructura del texto científico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Redacta textos científicos con lenguaje técnico y estructura clara.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comunicar el conocimiento con rigor y precisión.',
      'Reconocemos los rasgos y la estructura del texto científico.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El artículo científico y la divulgación del conocimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='El artículo científico y la divulgación del conocimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',3,
      'El artículo científico y la divulgación del conocimiento',
      'Estudia el artículo científico, sus partes y su función de divulgar los resultados de una investigación. Sirve para presentar y compartir hallazgos ante la comunidad de manera clara y respaldada.',
      2, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos revisando un artículo sobre el cuidado del agua o la contaminación en nuestra región y observamos cómo presenta título, resumen, introducción y resultados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el ARTÍCULO CIENTÍFICO: sus partes de título, autores, resumen, introducción, materiales y métodos, y referencias, para divulgar los resultados de una investigación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un artículo científico escolar sobre un problema ambiental de nuestra comunidad y lo compartimos en una feria de saberes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el artículo científico? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Divulgar el conocimiento nos compromete con el cuidado de la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Asume el compromiso de cuidar la Madre Tierra desde el conocimiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce las partes y la función del artículo científico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Redacta un artículo científico escolar con sus partes esenciales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Compartir los hallazgos con la comunidad.',
      'Reconocemos las partes del artículo científico y lo redactamos.',
      'productiva',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El proyecto socioproductivo como texto de investigación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='El proyecto socioproductivo como texto de investigación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',3,
      'El proyecto socioproductivo como texto de investigación',
      'Aborda el proyecto socioproductivo como texto que planifica una iniciativa para el bienestar de la comunidad, con sus características y elementos. Sirve para organizar por escrito acciones que resuelven problemas del entorno.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos identificando una necesidad de nuestra unidad educativa (un huerto escolar, el reciclaje) y conversamos qué acciones concretas la resolverían con la participación de todos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el PROYECTO SOCIOPRODUCTIVO: su diagnóstico, sus objetivos, su justificación, su presupuesto y su cronograma de actividades, para planificar iniciativas de bienestar comunitario. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un proyecto socioproductivo sencillo con sus elementos y lo presentamos al curso para elegir el más viable y aplicarlo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el proyecto socioproductivo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Planificar por escrito nos permite transformar la realidad de nuestra comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el trabajo comunitario para resolver problemas del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce las características y los elementos del proyecto socioproductivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Estructura un proyecto socioproductivo con sus elementos esenciales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Planificar por escrito el bien de la comunidad.',
      'Estructuramos un proyecto socioproductivo con sus elementos.',
      'integrada',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los tipos de investigación científica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='Los tipos de investigación científica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',3,
      'Los tipos de investigación científica',
      'Estudia los tipos de investigación cuantitativa y cualitativa y sus técnicas, como la encuesta, la entrevista y la observación. Sirve para elegir el método adecuado al indagar sobre un tema de nuestro contexto.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos planteando preguntas sobre nuestra comunidad (cuántas familias reciclan, cómo viven los jóvenes la migración) y notamos que unas piden números y otras piden comprender vivencias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos los TIPOS DE INVESTIGACIÓN: la cuantitativa con encuestas y datos estadísticos y la cualitativa con entrevistas, observación y estudio de caso, para elegir el método adecuado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Diseñamos en grupos una pequeña investigación sobre un tema local eligiendo el tipo y una técnica apropiada, y presentamos el plan al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre los tipos de investigación? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Elegir bien el método nos ayuda a comprender nuestra realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra rigor y honestidad al indagar sobre su realidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Distingue la investigación cuantitativa de la cualitativa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Selecciona el tipo y la técnica de investigación según el tema.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada pregunta pide su propio método.',
      'Diferenciamos la investigación cuantitativa de la cualitativa.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La acentuación en la producción de textos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='La acentuación en la producción de textos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',3,
      'La acentuación en la producción de textos',
      'Aborda las reglas generales de acentuación de palabras agudas, graves y esdrújulas y la tilde diacrítica aplicadas a la producción de textos. Sirve para escribir con corrección ortográfica y ser bien comprendidos.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos revisando escritos propios y detectamos palabras sin tilde (canción, árbol, técnica) y casos de tilde diacrítica (té y te, sé y se), y notamos cómo cambia el sentido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos la ACENTUACIÓN: las palabras agudas, graves, esdrújulas y sobresdrújulas, y la tilde diacrítica y en los interrogativos, para escribir con corrección ortográfica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en parejas un fichero de reglas de acentuación con ejemplos de nuestro entorno y lo aplicamos en un dictado mutuo entre grupos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre la acentuación? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? La tilde bien colocada muestra respeto por quien nos lee. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Muestra cuidado y rigor en la acentuación de sus escritos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Conoce las reglas generales de acentuación y la tilde diacrítica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Aplica correctamente las tildes al producir sus textos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La tilde en su lugar da claridad al texto.',
      'Aplicamos las reglas de acentuación en nuestros escritos.',
      'productiva',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El dequeísmo y el queísmo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='El dequeísmo y el queísmo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Comunicación y Lenguajes','5°',3,
      'El dequeísmo y el queísmo',
      'Estudia el dequeísmo y el queísmo como usos incorrectos de la preposición de ante la conjunción que. Sirve para corregir estos errores frecuentes y expresarnos con propiedad en la lengua oral y escrita.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Práctica','Partimos escuchando frases de la conversación diaria (me dijo de que vendría, estoy seguro que llegará) y descubrimos que algo suena mal cuando añadimos o quitamos la preposición de sin necesidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Teoría','Sistematizamos el DEQUEÍSMO Y EL QUEÍSMO: el uso indebido de la preposición de ante que y su supresión indebida, con ejemplos correctos e incorrectos, para expresarnos con propiedad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Producción','Elaboramos en grupos un juego de corrección con frases erróneas de dequeísmo y queísmo, lo intercambiamos con otro equipo y justificamos cada corrección. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Comunicación y Lenguajes','Valoración','Reflexionamos: ¿Qué aprendí sobre el dequeísmo y el queísmo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Hablar y escribir con propiedad fortalece el respeto en la convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SER','Valora el uso correcto de la lengua como signo de respeto al interlocutor.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','SABER','Reconoce el dequeísmo y el queísmo como usos incorrectos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Comunicación y Lenguajes','HACER','Corrige oraciones con dequeísmo y queísmo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Decir de que o decir que en su justa medida.',
      'Corregimos el dequeísmo y el queísmo en oraciones de uso común.',
      'ludica',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
