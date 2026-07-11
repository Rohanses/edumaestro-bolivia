-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Ciencias Sociales · 1° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Sociales, 1° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La cartografía y la representación del espacio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='La cartografía y la representación del espacio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'La cartografía y la representación del espacio',
      'Aborda la geografía como ciencia social y la cartografía: mapa, escala, orientación, proyección, símbología y mapas digitales. Sirve para leer y ubicar el espacio de nuestra comunidad.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de una situación concreta: seguimos las indicaciones de una aplicación de mapas (Google Maps) para llegar a la plaza de nuestra comunidad y las comparamos con un mapa impreso del Instituto Geográfico Militar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la CARTOGRAFÍA: el concepto de mapa, la escala, la orientación con la rosa de los vientos, la proyección y la símbología, para representar y comprender el espacio geográfico donde vivimos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa a escala de nuestra comunidad con todos sus elementos (escala, orientación, leyenda) y lo exponemos al curso para ubicar lugares clave y compartir referencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí sobre los mapas y sus elementos? ¿Cómo lo aprendí al elaborar mi propio mapa? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve con la escala? Cerramos comprendiendo que el mapa organiza y comunica el espacio que habitamos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el territorio de su comunidad como espacio de vida compartida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Comprende los elementos del mapa: escala, orientación, proyección y símbología.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un mapa a escala de su comunidad aplicando sus elementos cartográficos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Trazamos el mundo en un mapa.',
      'Del mapa babilónico a la cartografía digital para ubicar nuestro territorio.',
      'investigativa',6,'tecnológicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los tiempos geológicos y la Madre Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Los tiempos geológicos y la Madre Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'Los tiempos geológicos y la Madre Tierra',
      'Recorre las eras geológicas, la deriva de la Pangea a los continentes y la formación de la Tierra como casa común. Sirve para dimensionar el tiempo profundo del planeta.',
      3, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un hecho cercano: observamos las huellas de dinosaurios del período cretácico que existen en Bolivia (la ruta paleontológica de casi 500 kilómetros) y preguntamos cuánto tiempo ha pasado desde entonces. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los TIEMPOS GEOLÓGICOS: las eras Mesozoica y Cenozoica, la deriva continental de la Pangea a los continentes actuales y la evolución de la vida, para comprender el tiempo profundo de la Madre Tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Construimos en grupos una línea de tiempo geológica ilustrada, ubicando eras, continentes y grandes seres vivos, y la presentamos a la comunidad educativa en un mural colaborativo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí sobre las eras geológicas? ¿Cómo lo aprendí con la línea de tiempo? ¿Para qué me sirve valorar la Madre Tierra en mi comunidad? ¿Qué dificultades tuve con las escalas de millones de años? Cerramos entendiendo que somos parte reciente de una larga historia planetaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una actitud de respeto y cuidado hacia la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Reconoce las eras geológicas y el proceso de la deriva continental.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Construye una línea de tiempo geológica ordenando eras y acontecimientos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leemos la historia profunda del planeta.',
      'De la Pangea a los continentes, el tiempo geológico de la Madre Tierra.',
      'integrada',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La evolución de la especie humana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='La evolución de la especie humana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'La evolución de la especie humana',
      'Estudia el proceso de hominización y los homínidos (Homo habilis, erectus, neandertal y sapiens) hasta el ser humano actual. Sirve para comprender nuestro origen biológico y social.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de una historia real: analizamos el caso del fémur roto que sanó (relatado por Margaret Mead) y debatimos por qué el cuidado del otro fue el primer signo de una sociedad humana organizada. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la EVOLUCIÓN HUMANA: la hominización, los homínidos (Homo habilis, erectus, neandertal y sapiens), el lenguaje y la vida en comunidad, para comprender nuestros orígenes como especie. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en parejas un esquema comparativo de los homínidos, con sus características y capacidades, y lo compartimos en el aula reflexionando sobre lo que nos hace humanos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí sobre la hominización? ¿Cómo lo aprendí con el caso del fémur? ¿Para qué me sirve el cuidado mutuo en mi comunidad? ¿Qué dificultades tuve al ordenar los homínidos? Cerramos comprendiendo que la solidaridad estuvo en el origen de lo humano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Reconoce en el cuidado mutuo un valor fundante de la vida en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el proceso de hominización y los principales homínidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un esquema comparativo de las especies homínidas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Seguimos las huellas de nuestros antepasados.',
      'El largo camino de la hominización hasta el Homo sapiens.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Del Paleolítico al Neolítico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Del Paleolítico al Neolítico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'Del Paleolítico al Neolítico',
      'Analiza el paso de comunidades nómadas cazadoras-recolectoras a la sedentarización, la agricultura y la aldea. Sirve para comprender la primera gran transformación social de la humanidad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un patrimonio boliviano: observamos las pinturas rupestres de Cala Cala (Oruro) y de la cueva de Mataral (Santa Cruz) y preguntamos cómo vivían y qué representaban aquellos primeros pobladores. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la PREHISTORIA: el Paleolítico y sus etapas, el dominio del fuego, el Mesolítico de transición y el Neolítico con la sedentarización y la agricultura, para comprender cómo se formaron las primeras comunidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Recreamos en grupos, con materiales naturales (arcilla, piedra, pigmentos), una escena de la vida nómada o aldeana y la exponemos explicando el cambio del nomadismo al sedentarismo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí del paso al sedentarismo? ¿Cómo lo aprendí con las pinturas rupestres? ¿Para qué me sirve conocer estos sitios de mi país? ¿Qué dificultades tuve al recrear la escena? Cerramos valorando que la agricultura transformó la vida humana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el patrimonio arqueológico rupestre de Bolivia como memoria colectiva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Diferencia las etapas del Paleolítico, el Mesolítico y el Neolítico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Recrea con materiales naturales una escena de la vida prehistórica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del nomadismo a la primera aldea.',
      'Fuego, caza, sedentarismo y agricultura en la larga prehistoria.',
      'cultural',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Mesopotamia y Egipto: la escritura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Mesopotamia y Egipto: la escritura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'Mesopotamia y Egipto: la escritura',
      'Estudia las civilizaciones fluviales de Mesopotamia y Egipto, la invención de la escritura cuneiforme y el Código de Hammurabi. Sirve para comprender el nacimiento de las primeras ciudades y leyes.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de una comparación concreta: observamos imágenes de tablillas cuneiformes y jeroglíficos y las contrastamos con cómo escribimos hoy en el celular, preguntando por qué la escritura cambió la historia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las CIVILIZACIONES FLUVIALES: Sumeria, Acadia y Babilonia entre el Tigris y el Éufrates, Egipto junto al Nilo, la escritura cuneiforme y el Código de Hammurabi, para comprender las primeras ciudades-Estado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una tablilla de arcilla con nuestros propios signos y una breve ley comunitaria al estilo de Hammurabi, y la presentamos explicando la importancia de la escritura y la norma. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí sobre Mesopotamia y Egipto? ¿Cómo lo aprendí al crear una tablilla? ¿Para qué me sirve entender el origen de las leyes en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que la escritura permitió registrar y transmitir la memoria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Aprecia la escritura como conquista cultural de la humanidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Identifica los aportes de Mesopotamia y Egipto: escritura, ciudades y leyes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora una tablilla con signos propios y una norma escrita comunitaria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Entre dos ríos nace la escritura.',
      'Sumeria, Babilonia y Egipto: ciudades, leyes y escritura.',
      'investigativa',6,'tecnológicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Grecia y Roma: raíces de Occidente
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Grecia y Roma: raíces de Occidente';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'Grecia y Roma: raíces de Occidente',
      'Analiza las polis griegas, la democracia ateniense, la filosofía y el legado romano de la república y el Derecho. Sirve para comprender ideas políticas que perviven en el mundo actual.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de frases concretas: analizamos pensamientos de Sócrates, Platón y Aristóteles y los debatimos en un ágora improvisada en el aula, preguntando qué es una decisión justa para la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la EDAD ANTIGUA europea: las polis de Atenas y Esparta, la democracia ateniense y sus límites, la filosofía griega, y el Imperio romano con la república y el Derecho Romano, para comprender sus aportes políticos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Organizamos en grupos una asamblea al estilo ateniense para debatir y votar un asunto del curso, registramos el acta y reflexionamos sobre quiénes participaban y quiénes eran excluidos en la Grecia antigua. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de la democracia griega y el Derecho romano? ¿Cómo lo aprendí en la asamblea? ¿Para qué me sirve participar y decidir en mi comunidad? ¿Qué dificultades tuve al debatir? Cerramos comprendiendo que estas ideas siguen vivas, aunque debemos hacerlas más inclusivas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una actitud crítica y participativa frente a las decisiones colectivas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los aportes de Grecia y Roma: democracia, filosofía y Derecho.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Organiza y desarrolla una asamblea deliberativa registrando sus acuerdos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del ágora al foro: la política antigua.',
      'Polis, democracia, filosofía y Derecho en Grecia y Roma.',
      'cultural',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La antigua China y la India
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='La antigua China y la India';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'La antigua China y la India',
      'Estudia las culturas de China (dinastías, Ruta de la Seda, inventos) e India (valle del Indo, castas, hinduismo y budismo). Sirve para valorar los aportes de las culturas de Asia al mundo.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de objetos cotidianos: reconocemos herencias asiáticas en nuestra vida (el papel, la pólvora, el número cero, el ajedrez, el uso de aretes y collares) y preguntamos de dónde vienen esos aportes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las CULTURAS DE ASIA: la antigua China con sus dinastías, la Ruta de la Seda y sus inventos, y la India del valle del Indo con la cultura Harappa, las castas y las filosofías hindú y budista, para valorar sus legados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un infograma sobre los aportes de China e India a la humanidad y lo exponemos en la feria del aula, relaciónándolos con objetos y saberes presentes hoy. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de China y la India? ¿Cómo lo aprendí con el infograma? ¿Para qué me sirve reconocer estos aportes en mi comunidad? ¿Qué dificultades tuve al investigar? Cerramos valorando la diversidad de civilizaciones que enriquecieron al mundo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la diversidad cultural de los pueblos de Asia y sus aportes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Reconoce los aportes culturales y científicos de China y la India.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un infograma sobre los legados de las culturas asiáticas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sabidurías milenarias de Asia.',
      'China, India y sus aportes: escritura, número cero y filosofía.',
      'creativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Mesoamérica: mayas y aztecas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Mesoamérica: mayas y aztecas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',1,
      'Mesoamérica: mayas y aztecas',
      'Profundiza en las civilizaciones del Abya Yala mesoamericano: los mayas (calendario, escritura, Popol Vuh) y los aztecas (Tenochtitlan). Sirve para valorar el desarrollo cultural de América antes de la invasión.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un relato: leemos la leyenda de la fundación de Tenochtitlan (el águila sobre el nopal devorando una serpiente) y un fragmento del Popol Vuh maya, y preguntamos qué visión del mundo expresan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las CULTURAS DE MESOAMÉRICA: los mayas con su escritura jeroglífica, calendarios Tzolkin y Haab, pirámides y el Popol Vuh, y los aztecas con su imperio y capital Tenochtitlan, para valorar su desarrollo en el Abya Yala. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo entre la cultura de nuestra región y la cultura maya o azteca, y lo exponemos destacando semejanzas en la relación con la naturaleza y el cosmos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de mayas y aztecas? ¿Cómo lo aprendí con los relatos? ¿Para qué me sirve conocer el Abya Yala desde mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que América tuvo grandes civilizaciones mucho antes de la invasión europea. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora las civilizaciones del Abya Yala como parte de la identidad americana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Describe los aportes de mayas y aztecas en escritura, astronomía y ciudades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un cuadro comparativo entre su cultura regional y una mesoamericana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ciudades sagradas del Abya Yala.',
      'Mayas y aztecas: escritura, astronomía y grandes ciudades.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Primeras culturas del territorio boliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Primeras culturas del territorio boliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'Primeras culturas del territorio boliviano',
      'Estudia las culturas Viscachani, Wankarani y Chiripa y los restos arqueológicos más antiguos de Bolivia. Sirve para reconocer las raíces profundas de los pueblos del actual territorio nacional.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de datos reales: ubicamos en un mapa los restos arqueológicos más antiguos del país, como la Cueva Bautista de San Cristóbal (Potosí, 8900 a.C.) y los Llanos de Mojos (Beni), y preguntamos quiénes vivieron allí. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las PRIMERAS CULTURAS DE BOLIVIA: los cazadores de Viscachani, y las aldeas agroalfareras de Wankarani (cerca del lago Poopó) y Chiripa (junto al Titicaca), con su cerámica, agricultura y esculturas, para reconocer nuestras raíces. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo y un mapa que ubiquen a las culturas Viscachani, Wankarani y Chiripa, y los presentamos a la comunidad educativa valorando el poblamiento temprano del territorio. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de las primeras culturas bolivianas? ¿Cómo lo aprendí con el mapa y la línea de tiempo? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve con las fechas antiguas? Cerramos comprendiendo que nuestro territorio tiene una historia milenaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora las raíces milenarias de los pueblos del territorio boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Reconoce las culturas Viscachani, Wankarani y Chiripa y su ubicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora una línea de tiempo y un mapa de las primeras culturas bolivianas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las raíces más antiguas de Bolivia.',
      'Viscachani, Wankarani y Chiripa: primeras aldeas del Altiplano.',
      'investigativa',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Tiwanaku: civilización del Altiplano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Tiwanaku: civilización del Altiplano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'Tiwanaku: civilización del Altiplano',
      'Profundiza en la cultura Tiwanaku: ubicación, apogeo entre los siglos V y X, arquitectura, astronomía e influencia posterior. Sirve para valorar el mayor Estado andino previo al incario.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un patrimonio vivo: observamos imágenes de la Puerta del Sol y los templos de Tiwanaku, Patrimonio Cultural de la Humanidad de la UNESCO, y describimos sus características antes de estudiarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la cultura TIWANAKU: su ubicación en el altiplano boliviano, su apogeo entre los siglos V y X, su avanzada arquitectura y conocimiento astronómico, y su influencia en culturas posteriores como el Tawantinsuyu, para valorar su grandeza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Realizamos en grupos una recreación artesanal con arcilla u otro material natural de un elemento de Tiwanaku (portada, monolito, cerámica) y la exponemos explicando su significado y función. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de Tiwanaku? ¿Cómo lo aprendí con la recreación? ¿Para qué me sirve valorar este patrimonio boliviano? ¿Qué dificultades tuve al modelar? Cerramos comprendiendo que Tiwanaku fue un centro civilizatorio de toda Sudamérica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora Tiwanaku como patrimonio y orgullo de la identidad boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la ubicación, el apogeo y los aportes de la cultura Tiwanaku.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Recrea artesanalmente un elemento de la cultura Tiwanaku.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El esplendor de Tiwanaku.',
      'Arquitectura, astronomía y poder de la civilización del Altiplano.',
      'cultural',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Señoríos aymaras y cosmovisión andina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Señoríos aymaras y cosmovisión andina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'Señoríos aymaras y cosmovisión andina',
      'Analiza los señoríos aymaras surgidos tras Tiwanaku, el ayllu y la cosmovisión andina (Viracocha, Pachamama, Achachilas). Sirve para comprender la organización y espiritualidad del mundo andino.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un saber vigente: dialogamos sobre la Pachamama y la challa a la Madre Tierra que aún se practican en nuestras comunidades, y preguntamos de dónde viene esa relación con la naturaleza. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los SEÑORÍOS AYMARAS: su surgimiento tras el colapso de Tiwanaku (hacia 1200-1300 d.C.), la organización en ayllus, la dualidad y complementariedad, y la cosmovisión andina de Viracocha, la Pachamama y los Achachilas, para comprender el mundo andino. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos con la comunidad un esquema del ayllu y de los principios de reciprocidad y complementariedad, y lo compartimos relaciónándolo con formas de organización que perviven en nuestro entorno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de los señoríos aymaras y la cosmovisión andina? ¿Cómo lo aprendí desde saberes vivos? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que la reciprocidad andina sigue orientando la vida comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Respeta la cosmovisión andina y su relación de reciprocidad con la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Comprende los señoríos aymaras, el ayllu y la dualidad de la cosmovisión andina.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un esquema de la organización del ayllu y sus principios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los reinos del lago y la Pachamama.',
      'Ayllu, dualidad y espiritualidad de los señoríos aymaras.',
      'integrada',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Naciones milenarias vivas del país
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Naciones milenarias vivas del país';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'Naciones milenarias vivas del país',
      'Estudia pueblos originarios que perviven hoy: urus, chipayas, kallawayas y las culturas de tierras bajas (Oriente, Chaco, Amazonía). Sirve para superar la visión que ignora al oriente boliviano.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la lectura «No solo en el Occidente»: reflexionamos sobre por qué se olvidó la historia de los pueblos del Oriente, el Chaco y la Amazonía, y preguntamos qué pueblos originarios viven hoy en Bolivia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las NACIONES MILENARIAS VIVAS: los urus y chipayas (con su lengua ancestral, la más antigua del Abya Yala), los kallawayas médicos itinerantes con su vasta farmacopea, y los pueblos de tierras bajas, para reconocer la diversidad plurinacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Investigamos en grupos y elaboramos una ficha ilustrada de un pueblo originario vivo (uru chipaya, kallawaya u otro de tierras bajas) y la compartimos combatiendo la visión que los invisibiliza. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de estos pueblos vivos? ¿Cómo lo aprendí con la investigación? ¿Para qué me sirve valorar su presencia en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que Bolivia no se formó solo con los pueblos andinos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Respeta y valora la vigencia de los pueblos originarios de todo el país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Reconoce a urus, chipayas, kallawayas y pueblos de tierras bajas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora una ficha ilustrada sobre un pueblo originario vivo de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pueblos que resisten el tiempo.',
      'Urus, chipayas, kallawayas y las culturas de tierras bajas.',
      'cultural',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Geografía general de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Geografía general de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'Geografía general de Bolivia',
      'Estudia la ubicación, extensión y las tres grandes regiones de Bolivia (altiplano, valles y Yungas, llanos y Amazonía) con sus pisos ecológicos. Sirve para conocer y valorar el territorio nacional.',
      3, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de nuestro entorno: describimos el lugar más turístico de nuestra región y usamos datos del Censo 2024 para comparar la población de nuestro municipio y departamento, preguntando cómo es el territorio boliviano. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GEOGRAFÍA DE BOLIVIA: su ubicación en el centro de Sudamérica, sus 9 departamentos, y las tres grandes regiones (altiplano con el 28 por ciento, valles y Yungas con el 13 por ciento, llanos y Amazonía con el 59 por ciento), para conocer sus pisos ecológicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa temático de las regiones geográficas de Bolivia con su clima, relieve y producción, y lo exponemos ubicando nuestra comunidad dentro de una de ellas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de las regiones de Bolivia? ¿Cómo lo aprendí con el mapa temático? ¿Para qué me sirve conocer mi región? ¿Qué dificultades tuve con los datos del Censo? Cerramos valorando la diversidad geográfica de nuestro país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la diversidad geográfica y ecológica del territorio boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Identifica las regiones geográficas de Bolivia y sus características.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un mapa temático de las regiones geográficas del país.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un país de contrastes geográficos.',
      'Altiplano, valles y llanos: las regiones y pisos ecológicos de Bolivia.',
      'investigativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El Cerro Rico de Potosí y la mita
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='El Cerro Rico de Potosí y la mita';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'El Cerro Rico de Potosí y la mita',
      'Analiza la explotación colonial de la plata en el Cerro Rico de Potosí desde 1545 y el trabajo forzado de la mita indígena. Sirve para comprender el corazón económico y la injusticia del sistema colonial.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un hecho histórico marcado en la línea del tiempo: el descubrimiento de plata en el Cerro Rico de Potosí en 1545, y preguntamos quiénes extraían esa riqueza y quiénes se beneficiaban de ella. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el SISTEMA COLONIAL minero: la explotación de la plata del Cerro Rico de Potosí desde 1545, la mita como trabajo forzado de los indígenas, y la circulación de esa riqueza hacia la corona española, para comprender la economía colonial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un esquema del circuito de la plata potosina (de la mina a Europa) y escribimos un breve testimonio en primera persona de un mitayo, que compartimos en el aula reflexionando sobre la justicia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí sobre Potosí y la mita? ¿Cómo lo aprendí con el testimonio? ¿Para qué me sirve comprender esta historia en mi comunidad? ¿Qué dificultades tuve? Cerramos entendiendo que la riqueza colonial se construyó sobre el trabajo forzado indígena. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una postura crítica frente a la injusticia del trabajo forzado colonial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la explotación de la plata de Potosí y el sistema de la mita.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un esquema del circuito colonial de la plata potosina.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Plata para el mundo, sufrimiento para los Andes.',
      'El Cerro Rico, la mita minera y la economía colonial.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Túpac Katari y Bartolina Sisa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Túpac Katari y Bartolina Sisa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'Túpac Katari y Bartolina Sisa',
      'Estudia las rebeliones anticoloniales indígenas, en especial el cerco a La Paz de 1781 liderado por Túpac Katari y Bartolina Sisa. Sirve para reconocer la resistencia indígena y el papel de la mujer.',
      2, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de rebeliones reales marcadas en la memoria: la de Juan Vélez de Córdova en Oruro (1739) y el gran cerco a La Paz de 1781, y preguntamos por qué los pueblos indígenas se levantaron contra el orden colonial. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las REBELIONES ANTICOLONIALES: el cerco a La Paz de 1781 liderado por Túpac Katari y Bartolina Sisa, sus demandas frente al abuso colonial y su legado de resistencia, para reconocer la lucha indígena y el papel decisivo de la mujer. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una biografía ilustrada de Túpac Katari y Bartolina Sisa y la exponemos ante la comunidad educativa, destacando la participación de la mujer en la resistencia anticolonial. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de las rebeliones de 1781? ¿Cómo lo aprendí con la biografía? ¿Para qué me sirve reconocer estas luchas en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando la resistencia indígena y el liderazgo de Bartolina Sisa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la resistencia indígena y el liderazgo de la mujer en la historia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el cerco de 1781 y el papel de Túpac Katari y Bartolina Sisa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora una biografía ilustrada de líderes de la resistencia anticolonial.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'«Volveré y seré millones».',
      'El cerco de 1781 y la resistencia de Katari y Bartolina Sisa.',
      'investigativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Arqueoastronomía andina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Arqueoastronomía andina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',2,
      'Arqueoastronomía andina',
      'Estudia cómo los pueblos originarios del Abya Yala, como tiwanacotas e incas, leían el cielo para su calendario agrícola y ritual. Sirve para valorar los saberes astronómicos ancestrales de los Andes.',
      4, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de una curiosidad real: sabemos que en el Observatorio de Santa Ana (Tarija) se marca la hora oficial de Bolivia, y preguntamos cómo los tiwanacotas e incas observaban el cielo sin telescopios. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la ARQUEOASTRONOMÍA andina: la observación del sol, la luna y las estrellas por tiwanacotas e incas, la alineación de sus construcciones con los solsticios y el uso del cielo para el calendario agrícola y ritual, para valorar estos saberes ancestrales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Realizamos en grupos una observación del cielo nocturno de nuestra comunidad, registramos constelaciones o fases lunares y elaboramos un calendario agrícola sencillo que compartimos con nuestras familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de la arqueoastronomía andina? ¿Cómo lo aprendí con la observación del cielo? ¿Para qué me sirve en la vida agrícola de mi comunidad? ¿Qué dificultades tuve? Cerramos valorando que nuestros pueblos leían el cielo con gran sabiduría. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora los saberes astronómicos ancestrales de los pueblos andinos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica cómo los pueblos andinos usaban el cielo para su calendario agrícola.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Registra observaciones del cielo y elabora un calendario agrícola sencillo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los mensajes de las estrellas.',
      'El cielo, el calendario agrícola y los saberes andinos del cosmos.',
      'creativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Republiquetas y Juana Azurduy
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Republiquetas y Juana Azurduy';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'Republiquetas y Juana Azurduy',
      'Profundiza en la Guerra de la Independencia de 16 años (1809-1825), las republiquetas y guerrillas, y el liderazgo de Juana Azurduy. Sirve para reconocer la lucha colectiva y el papel de la mujer.',
      1, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de una pregunta concreta: si la primera chispa libertaria de América fue en 1809 y Bolivia nació en 1825, preguntamos quiénes sostuvieron la lucha durante esos dieciséis años de guerra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GUERRA DE LA INDEPENDENCIA: los dieciséis años de lucha (1809-1825), las republiquetas y guerrillas que resistieron en el campo, y el liderazgo de Juana Azurduy junto a Manuel Ascencio Padilla, para reconocer el carácter colectivo de la independencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de las republiquetas y una semblanza de Juana Azurduy, y los presentamos a la comunidad educativa destacando la participación de mujeres y comunidades en la independencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de las republiquetas y Juana Azurduy? ¿Cómo lo aprendí con el mapa y la semblanza? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos valorando que la independencia fue obra de muchos pueblos y de mujeres valientes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el aporte colectivo y el liderazgo de la mujer en la independencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las republiquetas y el papel de Juana Azurduy en la independencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un mapa de las republiquetas y una semblanza de Juana Azurduy.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dieciséis años por la libertad.',
      'Republiquetas, guerrillas y el liderazgo de Juana Azurduy.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Del Bicentenario a la memoria histórica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Del Bicentenario a la memoria histórica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'Del Bicentenario a la memoria histórica',
      'Construye la línea del tiempo de Bolivia, del Cerro Rico (1545) a la fundación (1825), el Centenario (1925) y el Bicentenario (2025). Sirve para ordenar los grandes hitos e interpretar la memoria nacional.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un símbolo actual: observamos la Marca Conmemorativa del Bicentenario de Bolivia (la llamita estilizada) y preguntamos qué doscientos años de historia se conmemoran en 2025. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la LÍNEA DEL TIEMPO de Bolivia: el descubrimiento de plata en el Cerro Rico (1545), las rebeliones coloniales, la fundación de Bolivia (1825), el Centenario (1925) y el Bicentenario (2025), para ordenar y comprender los grandes hitos de la nación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una gran línea del tiempo ilustrada del Estado boliviano, con sus hitos y fechas, y la exponemos en la comunidad educativa como aporte a la conmemoración del Bicentenario. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de la línea del tiempo de Bolivia? ¿Cómo lo aprendí al construirla? ¿Para qué me sirve la memoria histórica en mi comunidad? ¿Qué dificultades tuve al ordenar fechas? Cerramos comprendiendo que el Bicentenario nos invita a mirar de dónde venimos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la memoria histórica como parte de la identidad nacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Ordena los grandes hitos de la historia de Bolivia hasta el Bicentenario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Construye una línea del tiempo ilustrada del Estado boliviano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Doscientos años de historia patria.',
      'La línea del tiempo de Bolivia rumbo al Bicentenario.',
      'integrada',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La Madre Tierra como sujeto de derechos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='La Madre Tierra como sujeto de derechos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'La Madre Tierra como sujeto de derechos',
      'Estudia la Ley 071 de Derechos de la Madre Tierra y la Ley 300, el derecho humano al agua y el Vivir Bien. Sirve para comprender la relación del Estado Plurinacional con la naturaleza.',
      4, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de acciones cotidianas: dialogamos sobre cómo cuidamos el agua y reducimos los plásticos en nuestra casa y escuela, y preguntamos por qué en Bolivia la Madre Tierra tiene derechos propios. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los DERECHOS DE LA MADRE TIERRA: la Ley 071 que la reconoce como sujeto con derechos (al agua, al aire limpio, al equilibrio), la Ley 300 y el derecho humano al agua, y el horizonte del Vivir Bien, para comprender esta relación con la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos con la comunidad un compromiso de acciones concretas de cuidado del agua y del entorno, inspirado en la Ley 071, y lo difundimos mediante afiches en la unidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de los derechos de la Madre Tierra? ¿Cómo lo aprendí con el compromiso comunitario? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que cuidar la Madre Tierra es un deber compartido y una ley. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume el cuidado de la Madre Tierra como responsabilidad comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Comprende la Ley 071, la Ley 300 y el derecho humano al agua.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora y difunde compromisos de cuidado del agua y del entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Tierra tiene derechos.',
      'Ley 071, derecho al agua y Vivir Bien en armonía con la naturaleza.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El Estado Plurinacional: naciones y lenguas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='El Estado Plurinacional: naciones y lenguas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'El Estado Plurinacional: naciones y lenguas',
      'Estudia el carácter plurinacional de Bolivia: sus naciones y pueblos, sus idiomas oficiales y sus símbolos como la wiphala. Sirve para comprender y valorar la unidad en la diversidad del país.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de datos oficiales: reconocemos que Bolivia tiene como idiomas oficiales el castellano, el quechua, el aymara, el guaraní y otras 33 lenguas, y preguntamos qué significa ser un Estado Plurinacional. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el ESTADO PLURINACIONAL: su nombre oficial, las naciones y pueblos indígena originario campesinos, los idiomas oficiales y los símbolos como la wiphala y la bandera, para comprender y valorar la unidad en la diversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mural de las naciones y lenguas de Bolivia, con saludos en distintos idiomas originarios, y lo compartimos con la comunidad educativa celebrando la diversidad plurinacional. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí del Estado Plurinacional? ¿Cómo lo aprendí con el mural de lenguas? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que la diversidad de naciones y lenguas es una riqueza que nos une. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la pluralidad de naciones y lenguas como riqueza del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Reconoce las naciones, los idiomas oficiales y los símbolos del Estado Plurinacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un mural de las naciones y lenguas de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una sola casa, muchas naciones.',
      'Naciones, lenguas y símbolos del Estado Plurinacional.',
      'cultural',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Derechos de los pueblos indígenas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Derechos de los pueblos indígenas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'Derechos de los pueblos indígenas',
      'Estudia los derechos de los pueblos indígena originario campesinos en la Constitución de 2009: autonomías, autogobierno y territorios ancestrales. Sirve para comprender la ciudadanía intercultural.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un caso real: conocemos el municipio autónomo indígena de Chipaya (Oruro) y preguntamos qué derechos permiten a un pueblo originario gobernarse según sus propias normas y costumbres. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los DERECHOS DE LOS PUEBLOS INDÍGENA ORIGINARIO CAMPESINOS: su reconocimiento en la Constitución de 2009, las autonomías indígenas, el autogobierno en territorios ancestrales y sus normas propias, para comprender la ciudadanía intercultural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Investigamos en grupos un gobierno autónomo indígena originario campesino del país y elaboramos una ficha que exponemos, valorando el derecho de los pueblos a decidir sobre su territorio. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de los derechos indígenas? ¿Cómo lo aprendí con la investigación? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que el Estado reconoce el autogobierno de las naciones originarias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Respeta el derecho de los pueblos originarios a gobernarse a sí mismos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Comprende las autonomías y derechos indígenas de la Constitución de 2009.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Investiga y elabora una ficha sobre un gobierno autónomo indígena.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Autogobierno en los territorios ancestrales.',
      'Autonomías y derechos indígenas en la Constitución de 2009.',
      'investigativa',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Diversidad cultural e interculturalidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Diversidad cultural e interculturalidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'Diversidad cultural e interculturalidad',
      'Analiza la diversidad cultural de Bolivia entre tierras altas y bajas y el diálogo intercultural. Sirve para valorar las expresiones culturales propias y ajenas y convivir en el respeto.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de nuestro entorno: identificamos qué expresiones culturales de los pueblos originarios (danzas, vestimenta, comidas, música) y qué influencias externas observamos en nuestra comunidad, y preguntamos qué es la interculturalidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DIVERSIDAD CULTURAL de Bolivia: las expresiones culturales de tierras altas y bajas, la interculturalidad como diálogo respetuoso entre culturas y la importancia de preservar la identidad, para convivir en la unidad y el respeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Organizamos en grupos una pequeña feria intercultural con expresiones de distintas regiones de Bolivia y la compartimos con la comunidad educativa, valorando tanto lo propio como lo diverso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí sobre la diversidad cultural? ¿Cómo lo aprendí con la feria? ¿Para qué me sirve la interculturalidad en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que convivir en la diversidad nos fortalece como pueblo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la diversidad cultural y convive con respeto en la interculturalidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Comprende la diversidad cultural de Bolivia y el sentido de la interculturalidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Organiza una feria intercultural con expresiones de distintas regiones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas culturas, un solo pueblo.',
      'Expresiones culturales de tierras altas y bajas en diálogo.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Bolivia en el corazón de Sudamérica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Bolivia en el corazón de Sudamérica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'Bolivia en el corazón de Sudamérica',
      'Estudia la posición geopolítica de Bolivia, sus países limítrofes, la demanda marítima y su integración regional. Sirve para comprender el lugar de Bolivia en el mundo y sus desafíos.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un mapa: ubicamos a Bolivia en el centro de América del Sur, identificamos sus cinco países limítrofes y preguntamos qué ventajas y desafíos trae esta posición, incluida la histórica demanda marítima. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GEOPOLÍTICA DE BOLIVIA: su ubicación central en Sudamérica, sus cinco fronteras, la demanda marítima, sus recursos estratégicos (gas, litio) y su integración regional, para comprender el lugar del país en el mundo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa geopolítico de Bolivia con sus fronteras, recursos y vías de integración, y lo exponemos analizando oportunidades y desafíos de nuestro país en la región. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí de la posición de Bolivia en Sudamérica? ¿Cómo lo aprendí con el mapa geopolítico? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que la ubicación de Bolivia trae retos y oportunidades de integración. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el lugar de Bolivia en la región y su vocación de integración.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Comprende la geopolítica de Bolivia: fronteras, recursos y demanda marítima.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora un mapa geopolítico de Bolivia con sus fronteras y recursos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un país en el centro del continente.',
      'Fronteras, mar y integración de Bolivia en Sudamérica.',
      'investigativa',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Democracia intercultural y ciudadanía
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Democracia intercultural y ciudadanía';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','1°',3,
      'Democracia intercultural y ciudadanía',
      'Estudia la democracia participativa, representativa y comunitaria del Estado Plurinacional y la ciudadanía activa. Sirve para promover la participación de las y los estudiantes en la vida pública.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de un hecho cívico: sabemos que el Órgano Electoral organiza las elecciones en Bolivia, y preguntamos de qué formas podemos participar y decidir en nuestra comunidad más allá del voto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la DEMOCRACIA INTERCULTURAL: la forma de gobierno democrática participativa, representativa y comunitaria del Estado Plurinacional, el rol del Órgano Electoral y la ciudadanía activa, para promover nuestra participación en la vida pública. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Organizamos en el curso una elección de un consejo estudiantil con las tres formas de democracia (asamblea, voto y consenso comunitario) y evaluamos la experiencia como ejercicio de ciudadanía activa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Nos preguntamos: ¿Qué aprendí sobre la democracia intercultural? ¿Cómo lo aprendí con la elección estudiantil? ¿Para qué me sirve participar en mi comunidad? ¿Qué dificultades tuve? Cerramos comprendiendo que la ciudadanía se ejerce participando y decidiendo juntos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una actitud participativa y responsable como ciudadana o ciudadano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Comprende las formas de democracia del Estado Plurinacional de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Organiza y evalúa un proceso de elección estudiantil participativo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ejercemos nuestra ciudadanía.',
      'Democracia participativa, representativa y comunitaria en Bolivia.',
      'productiva',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
