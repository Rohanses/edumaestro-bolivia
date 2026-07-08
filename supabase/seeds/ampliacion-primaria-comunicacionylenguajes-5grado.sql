-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Comunicación y Lenguajes · 5° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El folleto: diptongo e hiato
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='El folleto: diptongo e hiato';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','5°',1,
      'El folleto: diptongo e hiato',
      'El folleto: características y tipos como texto informativo. El diptongo y el hiato, las analogías de sinónimos y las abreviaturas del diccionario.',
      3, 4, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Observamos folletos reales (de salud, de una feria, de un lugar turístico): ¿cómo informan tanto en tan poco? Separamos en sílabas palabras como aire (diptongo) y país (hiato). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos el FOLLETO (texto informativo breve y visual) con sus TIPOS, y el DIPTONGO (dos vocales en una sílaba: aire) frente al HIATO (vocales separadas: pa-ís), con las abreviaturas del diccionario. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','En equipos diseñamos un folleto informativo sobre un tema de la comunidad (salud, cuidado del agua, una fiesta), cuidando la ortografía. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el folleto, diptongo e hiato? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora la comunicación clara y útil para la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el folleto y distingue diptongo de hiato.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Produce un folleto informativo con ortografía correcta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Informar en poco espacio.',
      'El folleto informativo y la diferencia entre diptongo e hiato.',
      'productiva',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El artículo informativo y la síntesis
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=1
      AND titulo='El artículo informativo y la síntesis';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','5°',1,
      'El artículo informativo y la síntesis',
      'El artículo informativo: características y estructura. Los determinantes posesivos y demostrativos, las analogías de función y la técnica de estudio de la síntesis.',
      4, 4, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos un artículo informativo sobre un tema real (un animal en peligro, un invento). Subrayamos lo más importante y probamos decirlo en pocas palabras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos el ARTÍCULO INFORMATIVO (presenta datos ciertos sobre un tema con estructura clara), los determinantes POSESIVOS y DEMOSTRATIVOS, y la SÍNTESIS: resumir lo esencial con nuestras palabras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante lee un artículo informativo, hace su síntesis y escribe uno propio breve sobre un tema investigado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el artículo informativo y la síntesis? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora la información veraz y el estudio ordenado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el artículo informativo y la técnica de síntesis.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Sintetiza y produce artículos informativos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Escribir para informar.',
      'El artículo informativo y la técnica de la síntesis para estudiar mejor.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La cuña radial y el uso de B y V
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='La cuña radial y el uso de B y V';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','5°',2,
      'La cuña radial y el uso de B y V',
      'La cuña radial: características y tipos. La locución, la música y los efectos de sonido. El uso de la B y la V y la oración con sujeto y predicado.',
      3, 4, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Escuchamos cuñas radiales (avisos cortos con música y voz). ¿Cómo captan la atención en pocos segundos? Repasamos palabras con b y con v que solemos confundir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos la CUÑA RADIAL (mensaje breve con LOCUCIÓN, MÚSICA y EFECTOS de sonido) y sus tipos, y reglas del uso de la B y la V para escribir sin errores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','En equipos escribimos y grabamos (o representamos) una cuña radial sobre una causa de la comunidad, con voz, música y efectos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la cuña radial y la b y v? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Disfruta la creación de mensajes para la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la cuña radial y reglas de uso de la b y v.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Produce una cuña radial y aplica el uso correcto de b y v.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mensajes que se escuchan.',
      'La cuña radial con voz, música y efectos, y el uso de la B y la V.',
      'productiva',4,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El reportaje y los conectores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=2
      AND titulo='El reportaje y los conectores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','5°',2,
      'El reportaje y los conectores',
      'El reportaje: estructura y características. El sujeto y sus clases, los conectores de equivalencia y finalidad, y la técnica del mapa conceptual.',
      4, 4, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos un reportaje sobre un tema de interés. ¿Qué lo diferencia de una noticia corta? Descubrimos palabras que unen ideas: es decir, para que, con el fin de. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos el REPORTAJE (texto que investiga un tema a fondo con datos, testimonios e imágenes) y los CONECTORES de EQUIVALENCIA y FINALIDAD, con el MAPA CONCEPTUAL para organizar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','En equipos elaboramos un reportaje sobre un tema de la comunidad con datos y una entrevista, usando conectores y un mapa conceptual previo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el reportaje y los conectores? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Asume la investigación y la veracidad al informar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el reportaje y el uso de conectores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Produce un reportaje organizado con conectores adecuados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Investigar y contar a fondo.',
      'El reportaje periodístico y los conectores que dan orden al texto.',
      'investigativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los refranes, el símil y la metáfora
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='Los refranes, el símil y la metáfora';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','5°',3,
      'Los refranes, el símil y la metáfora',
      'Los refranes y proverbios: características y elementos. El símil y la metáfora como recursos del lenguaje figurado, y el uso de la H.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Recolectamos refranes de nuestras familias (al que madruga, Dios le ayuda). ¿Qué enseñan? Descubrimos comparaciones: "fuerte como un toro" (símil) y "es un sol" (metáfora). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos los REFRANES y PROVERBIOS (sabiduría popular en frases breves), y los recursos del lenguaje figurado: el SÍMIL (compara con "como") y la METÁFORA (identifica sin "como"), con el uso de la H. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante elabora un refranero ilustrado de su comunidad con la enseñanza de cada refrán, y crea un símil y una metáfora propios. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los refranes, símil y metáfora? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora la sabiduría popular de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende los refranes y distingue símil de metáfora.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Recoge refranes y crea símiles y metáforas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La sabiduría en pocas palabras.',
      'Los refranes de la comunidad y los recursos del símil y la metáfora.',
      'cultural',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El lenguaje, la lengua y el habla
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='5°' AND trimestre=3
      AND titulo='El lenguaje, la lengua y el habla';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','5°',3,
      'El lenguaje, la lengua y el habla',
      'Las diferencias entre lenguaje, lengua y habla. La diversidad lingüística de Bolivia y el respeto por las distintas formas de hablar, con la técnica de los esquemas.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Conversamos: todos usamos el lenguaje, pero hablamos lenguas distintas (castellano, aymara, quechua) y cada región tiene su forma de hablar. ¿Está mal hablar distinto? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Sistematizamos el LENGUAJE (la capacidad humana de comunicar), la LENGUA (el idioma: castellano, aymara) y el HABLA (la forma particular de cada persona o región), valorando la DIVERSIDAD, con la técnica de los ESQUEMAS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Cada estudiante elabora un esquema que diferencie lenguaje, lengua y habla con ejemplos de Bolivia, y una reflexión contra la burla lingüística. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el lenguaje, la lengua y el habla? ¿Cómo lo aprendí: leyendo, escribiendo o conversando? ¿Para qué me sirve para comunicarme en mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Respeta la diversidad de lenguas y formas de hablar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue lenguaje, lengua y habla con ejemplos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Organiza en esquemas las diferencias y valora la diversidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas formas de hablar.',
      'El lenguaje, la lengua y el habla, y el respeto por la diversidad lingüística.',
      'investigativa',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
