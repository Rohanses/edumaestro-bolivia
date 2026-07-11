-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Valores, Espiritualidades y Religiones · 5° · T1/T2/T3 (+36 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Valores, Espiritualidades y Religiones, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Origen y características del hinduismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Origen y características del hinduismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Origen y características del hinduismo',
      'Estudiamos el surgimiento del hinduismo desde el brahmanismo védico y sus rasgos como tradición diversa sin fundador único. Reconocemos cómo una de las religiones más antiguas del mundo construye caminos espirituales, para comprender la búsqueda humana de trascendencia y respetar la diversidad de creencias.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos imágenes de templos hinduistas y del río Ganges, y dialogamos sobre lo que ya sabemos (los dioses, la meditación, la vaca sagrada) antes de investigar juntos su historia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el HINDUISMO: su origen en el brahmanismo védico (siglo VI a.C.), la ausencia de un fundador único y su síntesis por sincretismo cultural, para entender su carácter diverso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una línea de tiempo ilustrada del origen del hinduismo y la exponemos en el aula; cada integrante investiga y explica un hito de esa historia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre el hinduismo? ¿Cómo lo aprendí? ¿Para qué me sirve conocer otras religiones en mi comunidad? ¿Qué dificultades tuve? Valoramos la diversidad religiosa como riqueza de la humanidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las creencias y prácticas religiosas distintas de las propias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el origen histórico y las características diversas del hinduismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una línea de tiempo ilustrada del surgimiento del hinduismo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando una fe milenaria nace sin un solo fundador.',
      'Rastreamos las raíces del hinduismo y su unidad en la diversidad.',
      'investigativa',6,'tecnológicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los libros sagrados del hinduismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Los libros sagrados del hinduismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Los libros sagrados del hinduismo',
      'Conocemos las escrituras que guían la vida espiritual hindú: los cuatro Vedas, los Upanishads y la Bhagavad Gita. Analizamos qué enseñan sobre el deber y la realización espiritual, para valorar la palabra sagrada como fuente de sabiduría en distintas tradiciones religiosas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos fragmentos de la Bhagavad Gita y del símbolo del Om, y comentamos qué mensaje sobre el deber y la vida justa reconocemos en ellos (la acción correcta, el desapego). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los LIBROS SAGRADOS: los cuatro Vedas (Rigveda, Samaveda, Yajurveda, Atharvaveda), los Upanishads y la Bhagavad Gita, para reconocer la fuente de la espiritualidad hindú. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en parejas un mapa conceptual de las escrituras hindúes con sus contenidos, y lo compartimos con el curso explicando qué aporta cada texto a la vida espiritual. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de los textos sagrados hindúes? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la palabra sagrada como guía ética de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la palabra sagrada como fuente de sabiduría de un pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los principales libros sagrados del hinduismo y su contenido.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un mapa conceptual de las escrituras hindúes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La voz milenaria de los Vedas y la Gita.',
      'Exploramos las escrituras sagradas que orientan la vida hindú.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Doctrina y creencias: karma, dharma y moksha
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Doctrina y creencias: karma, dharma y moksha';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Doctrina y creencias: karma, dharma y moksha',
      'Analizamos los principios centrales del hinduismo: el karma, el dharma, la reencarnación y la liberación, junto a la Trimurti (Brahma, Vishnu, Shiva). Reflexionamos sobre la ley de causa y efecto, para relacionar estas ideas con nuestras propias decisiones y responsabilidades cotidianas.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de situaciones cotidianas donde una acción trae consecuencias (ayudar a un vecino, una mentira que crece) y las relacionamos con la idea hindú de causa y efecto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la DOCTRINA HINDÚ: el karma (causa y efecto), el dharma (deber correcto), el samsara (reencarnación) y el moksha (liberación), más la Trimurti, para entender su ética de vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Redactamos individualmente un ensayo breve sobre cómo el karma o el dharma pueden aplicarse a la vida actual, y lo socializamos en pequeños grupos de lectura y comentario. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del karma y el dharma? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad asumir mis actos? ¿Qué dificultades tuve? Asumimos la responsabilidad de nuestras propias acciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la responsabilidad de sus actos y sus consecuencias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los conceptos de karma, dharma, samsara y moksha.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Redacta un ensayo reflexivo que aplica estos principios a la vida actual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Toda acción siembra su fruto: el karma y el dharma.',
      'Comprendemos la ley de causa y efecto y el deber en la vida hindú.',
      'investigativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Principios del hinduismo y respeto a la vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Principios del hinduismo y respeto a la vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Principios del hinduismo y respeto a la vida',
      'Estudiamos los principios de unidad, tolerancia y búsqueda del conocimiento en el hinduismo, y su respeto por la biodiversidad y la Madre Tierra. Comparamos esa ética ambiental con nuestra relación andina con la Pachamama, para asumir el cuidado de la naturaleza como valor espiritual.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recorremos con la mirada nuestro entorno (un río cercano, cerros, árboles) y dialogamos sobre cómo el hinduismo venera la naturaleza, tal como nosotros honramos a la Pachamama. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PRINCIPIOS HINDÚES: la unidad en la diversidad, el respeto y la tolerancia, y la búsqueda del conocimiento, junto al cuidado de la biodiversidad, para asumir una ética de la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Creamos con la comunidad del aula un mural o afiche que compare el respeto hindú a la naturaleza con el cuidado de la Pachamama, y lo exponemos con una explicación colectiva. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre el respeto a la vida? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el cuidado de la Madre Tierra como compromiso espiritual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el cuidado de la naturaleza como un valor espiritual y comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los principios hindúes y su ética de respeto a la biodiversidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural comparativo entre la ética hindú y el cuidado de la Pachamama.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La divinidad habita en cada río, montaña y árbol.',
      'Vinculamos el respeto hindú a la vida con nuestro cuidado de la Madre Tierra.',
      'integrada',6,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Siddhartha Gautama y el nacimiento del budismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Siddhartha Gautama y el nacimiento del budismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Siddhartha Gautama y el nacimiento del budismo',
      'Conocemos la vida de Siddhartha Gautama, su renuncia al lujo y el hallazgo del Camino Medio hasta convertirse en Buda. Comprendemos el budismo como filosofía de vida no teísta, para reflexionar sobre el sufrimiento humano y la búsqueda del equilibrio interior.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato de Siddhartha saliendo del palacio y viendo al anciano, al enfermo y al asceta, y comentamos cómo esas experiencias lo movieron a buscar sentido al sufrimiento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el BUDISMO: su carácter no teísta, la vida de Siddhartha Gautama, el Camino Medio y la iluminación bajo el árbol Bodhi, para comprender esta filosofía de vida y sus orígenes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una historieta de la vida de Siddhartha hasta ser Buda, y la presentamos al curso; cada integrante ilustra y narra una escena de la secuencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de Siddhartha? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad buscar el equilibrio? ¿Qué dificultades tuve? Valoramos el Camino Medio como búsqueda de armonía interior. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la búsqueda del equilibrio frente a los extremos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la vida de Siddhartha y el origen del budismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una historieta sobre la vida de Buda.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El príncipe que buscó respuestas al sufrimiento.',
      'Seguimos el camino de Siddhartha hasta la iluminación.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los cinco preceptos y los textos sagrados budistas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Los cinco preceptos y los textos sagrados budistas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Los cinco preceptos y los textos sagrados budistas',
      'Estudiamos los cinco preceptos éticos del budismo y sus principales escrituras (Tipitaka, sutras, Dhammapada). Analizamos cómo estas normas orientan una conducta compasiva, para dialogar sobre su relación con valores de convivencia presentes en nuestra propia comunidad.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos situaciones de aula donde se pone en juego la honestidad y el respeto (no tomar lo ajeno, decir la verdad) y las contrastamos con los cinco preceptos budistas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la ÉTICA BUDISTA: los cinco preceptos (no matar, no robar, no mentir, conducta recta, no intoxicarse) y sus textos sagrados (Tipitaka, sutras, Dhammapada), para reconocer su moral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un cartel con los cinco preceptos explicados con ejemplos actuales, y lo exhibimos en el aula compartiendo con la comunidad nuestras conclusiones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de los preceptos budistas? ¿Cómo lo aprendí? ¿Para qué me sirven en mi comunidad? ¿Qué dificultades tuve? Asumimos la honestidad y el respeto como base de la convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la honestidad y el respeto por la vida en su conducta.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los cinco preceptos y los textos sagrados del budismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cartel de los preceptos con ejemplos actuales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cinco compromisos para no dañar la vida.',
      'Analizamos la ética budista y sus textos sagrados.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Cuatro Nobles Verdades, Óctuple Sendero y yoga
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Cuatro Nobles Verdades, Óctuple Sendero y yoga';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Cuatro Nobles Verdades, Óctuple Sendero y yoga',
      'Analizamos las Cuatro Nobles Verdades y el Noble Óctuple Sendero como camino budista para superar el sufrimiento, junto a la práctica del yoga y la meditación. Reflexionamos sobre la paz interior, para incorporar técnicas de calma y bienestar a nuestra vida diaria.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Realizamos un breve ejercicio de respiración y atención plena en el aula, y luego dialogamos sobre cómo se sintió esa calma frente al estrés cotidiano (exámenes, conflictos). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el CAMINO BUDISTA: las Cuatro Nobles Verdades (dukkha, samudaya, nirodha, magga) y el Noble Óctuple Sendero, con el yoga y la meditación, para orientar la superación del sufrimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Representamos en grupos, de forma creativa, una de las Cuatro Nobles Verdades mediante dramatización o dibujo, y la mostramos al curso explicando su enseñanza. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del camino budista? ¿Cómo lo aprendí? ¿Para qué me sirve la calma en mi comunidad? ¿Qué dificultades tuve? Valoramos la paz interior como camino de bienestar personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la paz interior y el autocuidado emocional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las Cuatro Nobles Verdades y el Noble Óctuple Sendero.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Representa creativamente una de las Nobles Verdades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un sendero de ocho pasos hacia la paz interior.',
      'Descubrimos el camino budista y el yoga para la armonía.',
      'creativa',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El judaísmo: pueblo elegido, alianza y Tierra Prometida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='El judaísmo: pueblo elegido, alianza y Tierra Prometida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'El judaísmo: pueblo elegido, alianza y Tierra Prometida',
      'Estudiamos los orígenes del judaísmo desde Abraham, la alianza con Dios y la promesa de la Tierra Prometida (Canaán). Analizamos la formación de las doce tribus y el éxodo, para comprender la memoria histórica como fundamento de la identidad de un pueblo.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos citas del Génesis sobre el pacto de Dios con Abraham y observamos un mapa del antiguo Oriente, comentando qué signos sellaban esas alianzas (el arcoíris, la circuncisión). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el JUDAÍSMO: la figura de Abraham, la alianza, las doce tribus de Israel, la Tierra Prometida y el éxodo bajo Moisés, para comprender su monoteísmo y su memoria histórica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en grupos un friso histórico con los patriarcas y el camino a la Tierra Prometida, y lo exponemos ante la comunidad del aula explicando cada etapa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del judaísmo? ¿Cómo lo aprendí? ¿Para qué me sirve valorar la memoria de mi comunidad? ¿Qué dificultades tuve? Valoramos la memoria histórica como raíz de la identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la memoria histórica como raíz de la identidad de un pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el origen del judaísmo, la alianza y la Tierra Prometida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un friso histórico del pueblo judío.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una alianza que fundó a un pueblo.',
      'Seguimos la historia de Abraham y la Tierra Prometida.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Un Dios único, el Tanaj y la Torá
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Un Dios único, el Tanaj y la Torá';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Un Dios único, el Tanaj y la Torá',
      'Analizamos el monoteísmo del judaísmo, la figura de Yahvéh y sus escrituras sagradas: el Tanaj y la Torá. Estudiamos cómo estos textos orientan la moral y la ética judías, para reflexionar sobre el valor de la ley y la palabra sagrada en la vida comunitaria.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos la cita «Amarás a tu prójimo como a ti mismo» (Levítico) y dialogamos sobre cómo una norma escrita puede orientar el trato justo entre las personas de una comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las ESCRITURAS JUDÍAS: el monoteísmo en Yahvéh, el Tanaj (Torá, Neviʼim, Ketuvim) y la Torá como núcleo de la ley, para comprender su fundamento moral y ético. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas una infografía del Tanaj y sus partes con ejemplos de enseñanzas, y la presentamos al curso comentando su aporte a la ética judía. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del Tanaj y la Torá? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la palabra sagrada como orientación ética de un pueblo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la palabra sagrada como orientación ética de una comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica el monoteísmo judío y la estructura del Tanaj y la Torá.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía del Tanaj y sus enseñanzas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Torá, corazón de la ley y la vida judía.',
      'Conocemos el monoteísmo judío y sus escrituras.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ritos y tradiciones del judaísmo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='Ritos y tradiciones del judaísmo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'Ritos y tradiciones del judaísmo',
      'Conocemos las principales festividades y ritos judíos: el shabat, el Pesaj, el Yom Kipur, la Bar y Bat Mitzvá y otras celebraciones. Analizamos su significado espiritual, para valorar cómo los ritos fortalecen la identidad y la pertenencia comunitaria, como ocurre en nuestras propias fiestas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos imágenes del shabat, el Pesaj y la Bar Mitzvá, y las comparamos con ritos de paso de nuestra comunidad (bautizos, primeras comuniones, cumpleaños de quince). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los RITOS JUDÍOS: el shabat (día de descanso), el Pesaj (liberación), el Yom Kipur (perdón), la Bar y Bat Mitzvá y otras festividades, para reconocer su función en la identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un crucigrama o cuadro creativo de las festividades judías y su significado, y lo intercambiamos con otro grupo para resolverlo y comentarlo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de los ritos judíos? ¿Cómo lo aprendí? ¿Para qué me sirven en mi comunidad? ¿Qué dificultades tuve? Valoramos los ritos como forma de mantener viva la identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los ritos como expresión de identidad y pertenencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las principales festividades y ritos del judaísmo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un crucigrama creativo de las festividades judías.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Fiestas que guardan viva la memoria de un pueblo.',
      'Recorremos los ritos y festividades del judaísmo.',
      'cultural',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El profeta Mahoma y los pilares del islam
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='El profeta Mahoma y los pilares del islam';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'El profeta Mahoma y los pilares del islam',
      'Estudiamos la vida del profeta Mahoma, la Hégira y los cinco pilares del islam: la profesión de fe, la oración, la caridad, el ayuno y la peregrinación. Analizamos su sentido espiritual, para comprender cómo la fe organiza la vida cotidiana de los creyentes musulmanes.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato de la Piedra Negra y la Kaaba, y dialogamos sobre lo que sabemos del islam (el Ramadán, la oración hacia La Meca) antes de investigar sus pilares. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ISLAM: la vida de Mahoma, la Hégira y los cinco pilares (shahada, salat, zakat, sawm, hajj), para comprender cómo la fe estructura la vida del creyente musulmán. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un tríptico informativo sobre Mahoma y los cinco pilares, y lo compartimos con otros cursos explicando el sentido de cada práctica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del islam? ¿Cómo lo aprendí? ¿Para qué me sirve conocer otras religiones en mi comunidad? ¿Qué dificultades tuve? Respetamos la fe del otro como parte de la convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las prácticas religiosas de la comunidad musulmana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la vida de Mahoma y los cinco pilares del islam.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un tríptico sobre Mahoma y los pilares del islam.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cinco pilares que sostienen la fe islámica.',
      'Conocemos a Mahoma y los cinco pilares del islam.',
      'investigativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El Corán, ritos y valores del islam
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=1
      AND titulo='El Corán, ritos y valores del islam';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',1,
      'El Corán, ritos y valores del islam',
      'Analizamos el Corán como libro sagrado del islam, sus ritos de vida (nacimiento, matrimonio, muerte) y sus valores de dignidad, responsabilidad y honestidad. Reflexionamos sobre estos principios éticos, para reconocer valores compartidos entre las religiones y la convivencia respetuosa.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos dichos atribuidos a Mahoma sobre la verdad y la generosidad, y los relacionamos con situaciones reales donde ayudar al necesitado y ser honestos marca una diferencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ISLAM: el Corán como palabra de Alá, los ritos de vida (nacimiento, matrimonio, muerte) y sus valores (dignidad, responsabilidad, honestidad), para reconocer su ética compartida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en parejas el código de vestimenta musulmán y sus valores, y elaboramos un afiche que compartimos con el aula destacando el respeto a la dignidad humana. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del Corán y sus valores? ¿Cómo lo aprendí? ¿Para qué me sirven en mi comunidad? ¿Qué dificultades tuve? Valoramos la dignidad humana como valor común a las religiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la dignidad humana como principio común a las religiones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el papel del Corán y los valores éticos del islam.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche sobre los valores y la vestimenta del islam.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La palabra revelada que guía toda la vida.',
      'Estudiamos el Corán, los ritos y los valores del islam.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La vida de Jesús en los evangelios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='La vida de Jesús en los evangelios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'La vida de Jesús en los evangelios',
      'Estudiamos la vida de Jesús de Nazaret narrada en los cuatro evangelios (Mateo, Marcos, Lucas y Juan) y el sentido de la palabra evangelio como buena noticia. Analizamos su mensaje de amor y perdón, para reflexionar sobre lo que significa amar al prójimo en nuestra vida diaria.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos citas del nacimiento y la juventud de Jesús (Lucas, Mateo) y dialogamos sobre qué significa hoy «amar al prójimo» con acciones concretas en la casa y el barrio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los EVANGELIOS: su sentido de «buena noticia» y las cuatro narraciones de Mateo, Marcos, Lucas y Juan sobre la vida y el mensaje de Jesús, para comprender el núcleo cristiano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una biografía ilustrada de Jesús con citas bíblicas y la exponemos al curso; cada integrante investiga y presenta un pasaje de su vida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la vida de Jesús? ¿Cómo lo aprendí? ¿Para qué me sirve amar al prójimo en mi comunidad? ¿Qué dificultades tuve? Asumimos el amor al prójimo como acción concreta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el amor al prójimo como una acción concreta y solidaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la vida de Jesús narrada en los cuatro evangelios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una biografía ilustrada de Jesús con citas bíblicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuatro miradas sobre una misma vida.',
      'Recorremos la vida de Jesús en los evangelios.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Textos sagrados y doctrina del cristianismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='Textos sagrados y doctrina del cristianismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'Textos sagrados y doctrina del cristianismo',
      'Analizamos la Biblia cristiana en sus dos partes, el Antiguo y el Nuevo Testamento, y las doctrinas centrales del cristianismo como la Trinidad y la salvación. Estudiamos sus símbolos, para comprender las creencias fundamentales que comparten las distintas confesiones cristianas.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos símbolos cristianos (la cruz, el pez, el cordero) y comentamos qué representan, recordando dónde los hemos visto en templos y hogares de nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la DOCTRINA CRISTIANA: la Biblia (Antiguo y Nuevo Testamento) y las creencias centrales (Dios creador, la Trinidad, la caída, la salvación, la Iglesia), para comprender su fe. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en parejas un esquema de la Biblia con sus partes y las principales doctrinas, y lo presentamos al aula explicando el significado de sus símbolos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la doctrina cristiana? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la fe cristiana como parte de nuestra cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las creencias cristianas presentes en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue las partes de la Biblia y las doctrinas centrales del cristianismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un esquema de la Biblia y sus principales doctrinas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una fe y su libro: la Biblia cristiana.',
      'Conocemos las escrituras y la doctrina del cristianismo.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las primeras comunidades cristianas y su expansión
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='Las primeras comunidades cristianas y su expansión';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'Las primeras comunidades cristianas y su expansión',
      'Estudiamos cómo se formaron las primeras comunidades cristianas en Jerusalén y su expansión por el Imperio Romano gracias a los apóstoles como Pedro y Pablo. Analizamos su vida solidaria pese a las persecuciones, para valorar la fuerza de la comunidad frente a la adversidad.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el pasaje de los primeros cristianos que compartían todo en común (Hechos 2:44) y lo comparamos con prácticas de ayuda mutua de nuestra comunidad, como el ayni. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las PRIMERAS COMUNIDADES CRISTIANAS: su vida en comunidad, sus prácticas religiosas, la predicación de Pedro y Pablo y las persecuciones, para comprender la expansión de la fe. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mapa de los viajes misioneros de San Pablo por el Imperio Romano, y lo exponemos al curso señalando las ciudades donde surgieron comunidades. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las primeras comunidades? ¿Cómo lo aprendí? ¿Para qué me sirve la ayuda mutua en mi comunidad? ¿Qué dificultades tuve? Valoramos la solidaridad como fuerza de la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la solidaridad y la ayuda mutua en la vida comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la formación y expansión de las primeras comunidades cristianas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapa de los viajes misioneros de San Pablo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La fe que creció compartiendo el pan.',
      'Seguimos el nacimiento y la expansión del cristianismo primitivo.',
      'investigativa',6,'tecnológicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · San Ignacio de Antioquía y los Padres Apostólicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='San Ignacio de Antioquía y los Padres Apostólicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'San Ignacio de Antioquía y los Padres Apostólicos',
      'Conocemos a San Ignacio de Antioquía, sus cartas y su defensa de la unidad de la Iglesia, junto a otros Padres Apostólicos como Clemente de Roma y Policarpo. Analizamos su testimonio de fe, para reflexionar sobre el valor de la coherencia y la unidad en tiempos de dificultad.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos fragmentos sobre San Ignacio escribiendo cartas rumbo a Roma, y dialogamos sobre qué significa mantener las convicciones cuando enfrentamos presión o dificultades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PADRES APOSTÓLICOS: San Ignacio de Antioquía y sus cartas por la unidad de la Iglesia, junto a Clemente de Roma y Policarpo de Esmirna, para comprender la Iglesia primitiva. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Redactamos individualmente una carta breve al estilo de San Ignacio sobre un valor que defendemos, y la compartimos en grupos comentando nuestras convicciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de San Ignacio? ¿Cómo lo aprendí? ¿Para qué me sirve ser coherente en mi comunidad? ¿Qué dificultades tuve? Asumimos la coherencia entre lo que creemos y hacemos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la coherencia entre sus convicciones y sus acciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica el aporte de San Ignacio y los Padres Apostólicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Redacta una carta que expresa un valor personal que defiende.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cartas escritas camino al martirio.',
      'Conocemos a San Ignacio y los Padres Apostólicos.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El cristianismo como religión oficial del Imperio Romano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='El cristianismo como religión oficial del Imperio Romano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'El cristianismo como religión oficial del Imperio Romano',
      'Estudiamos el paso del cristianismo de fe perseguida a religión oficial: el Edicto de Milán, la conversión de Constantino, el Concilio de Nicea y el Edicto de Tesalónica. Analizamos estos hitos, para comprender cómo el poder político transformó a la Iglesia y su doctrina.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos la imagen del Crismón y la visión de Constantino («con este signo vencerás»), y comentamos cómo una religión perseguida pudo llegar a gobernar un imperio entero. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la OFICIALIZACIÓN DEL CRISTIANISMO: el Edicto de Milán (313), la conversión de Constantino, el Concilio de Nicea (325) y el Edicto de Tesalónica (380), para comprender esa transformación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una línea de tiempo de los edictos y concilios con sus consecuencias, y la exponemos al curso explicando cómo cambió la situación de la Iglesia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de este proceso histórico? ¿Cómo lo aprendí? ¿Para qué me sirve entender el vínculo fe y poder? ¿Qué dificultades tuve? Valoramos el análisis crítico de la historia religiosa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud crítica frente a la relación entre fe y poder.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los hitos de la oficialización del cristianismo en Roma.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una línea de tiempo de los edictos y concilios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De perseguidos a religión del imperio.',
      'Analizamos la oficialización del cristianismo en Roma.',
      'investigativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Edad Media y el auge del cristianismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='La Edad Media y el auge del cristianismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'La Edad Media y el auge del cristianismo',
      'Analizamos la expansión del cristianismo en la Europa medieval, el papel de Carlomagno, el Gran Cisma de Oriente de 1054 y las Cruzadas. Estudiamos las luces y sombras de este periodo, para reflexionar críticamente sobre el poder de la Iglesia y sus consecuencias históricas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de preguntas sobre lo que conocemos de la Edad Media (los monasterios, las Cruzadas, la Inquisición) y contrastamos ideas positivas y negativas de ese periodo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el CRISTIANISMO MEDIEVAL: la evangelización de Europa, el papel de Carlomagno, el Gran Cisma de Oriente (1054) y las Cruzadas, para analizar las luces y sombras de la época. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en grupos un cuadro de luces y sombras del cristianismo medieval, y lo debatimos en el aula fundamentando cada aspecto con argumentos investigados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la Edad Media? ¿Cómo lo aprendí? ¿Para qué me sirve el pensamiento crítico en mi comunidad? ¿Qué dificultades tuve? Asumimos una mirada crítica y equilibrada de la historia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una mirada crítica y equilibrada frente a la historia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el auge medieval del cristianismo y el Gran Cisma.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un cuadro de luces y sombras del cristianismo medieval.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El poder de la Iglesia en la Edad Media.',
      'Estudiamos el auge medieval del cristianismo y sus divisiones.',
      'investigativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Reforma Protestante
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='La Reforma Protestante';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'La Reforma Protestante',
      'Estudiamos la Reforma Protestante iniciada por Martín Lutero en 1517, sus causas y sus principales reformadores como Calvino, Zuinglio y Enrique VIII. Analizamos sus consecuencias religiosas, políticas y sociales, para comprender el origen de la diversidad de iglesias cristianas actuales.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos la película o el relato de Martín Lutero clavando sus 95 tesis, y comentamos qué prácticas criticaba (la venta de indulgencias) y por qué generó tanto cambio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la REFORMA PROTESTANTE: sus causas (corrupción eclesiástica, autoridad papal), los reformadores (Lutero, Calvino, Zuinglio, Enrique VIII) y sus consecuencias, para entender su alcance. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cuadro comparativo de los principales reformadores y sus ideas, y lo exponemos al curso destacando el aporte de cada uno a la diversidad cristiana. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la Reforma? ¿Cómo lo aprendí? ¿Para qué me sirve comprender la diversidad religiosa de mi comunidad? ¿Qué dificultades tuve? Valoramos la diversidad de confesiones cristianas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la diversidad de confesiones cristianas de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las causas y los protagonistas de la Reforma Protestante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro comparativo de los reformadores protestantes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Noventa y cinco tesis que dividieron la cristiandad.',
      'Analizamos la Reforma Protestante y sus reformadores.',
      'investigativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Espiritualidad y teología protestante
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='Espiritualidad y teología protestante';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'Espiritualidad y teología protestante',
      'Analizamos la espiritualidad protestante y sus cinco principios en latín (sola fide, sola scriptura, sola gratia, solus Christus, soli Deo gloria). Estudiamos su énfasis en la relación personal con Dios y el servicio, para reconocer valores éticos presentes en las iglesias evangélicas de Bolivia.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos las cinco frases en latín de la Reforma y sus citas bíblicas, y dialogamos sobre qué significa buscar una relación personal y directa con Dios sin intermediarios. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la TEOLOGÍA PROTESTANTE: las cinco solas (fide, scriptura, gratia, Christus, Deo gloria) y su espiritualidad (relación personal, predicación, ética, servicio), para comprender su fe. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un afiche explicativo de las cinco solas con lenguaje sencillo, y lo compartimos con el aula relaciónándolo con las iglesias evangélicas bolivianas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la espiritualidad protestante? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Respetamos las distintas formas de vivir la fe cristiana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las diversas formas de vivir la espiritualidad cristiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las cinco solas y los rasgos de la espiritualidad protestante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche explicativo de las cinco solas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cinco «solas» que marcaron una espiritualidad.',
      'Conocemos la teología y espiritualidad protestante.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Contrarreforma, el ecumenismo y los valores cristianos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='La Contrarreforma, el ecumenismo y los valores cristianos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'La Contrarreforma, el ecumenismo y los valores cristianos',
      'Estudiamos la Contrarreforma católica, el Concilio de Trento, la Compañía de Jesús y el ecumenismo como búsqueda de unidad cristiana. Analizamos los valores y principios cristianos como el amor al prójimo y la dignidad humana, para valorar el diálogo entre las iglesias hoy.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el pedido de perdón del Papa Juan Pablo II por los errores del pasado, y dialogamos sobre por qué reconocer las faltas ayuda a reconciliar y a tender puentes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la CONTRARREFORMA Y EL ECUMENISMO: el Concilio de Trento, la Compañía de Jesús, la Inquisición, el ecumenismo y los valores cristianos, para comprender la búsqueda de unidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cuadro comparativo entre Reforma y Contrarreforma y una propuesta de diálogo ecuménico, y la socializamos con la comunidad del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del ecumenismo? ¿Cómo lo aprendí? ¿Para qué me sirve el diálogo en mi comunidad? ¿Qué dificultades tuve? Valoramos el diálogo como camino hacia la unidad y la paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el diálogo como camino hacia la unidad y la reconciliación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la Contrarreforma, el ecumenismo y los valores cristianos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro comparativo entre Reforma y Contrarreforma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reformar la casa y tender puentes.',
      'Conocemos la Contrarreforma, el ecumenismo y los valores cristianos.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La cristiandad y las primeras misiones en la colonia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='La cristiandad y las primeras misiones en la colonia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'La cristiandad y las primeras misiones en la colonia',
      'Estudiamos la llegada del cristianismo al Abya Yala y las primeras misiones evangelizadoras en lo que hoy es Bolivia, con franciscanos, dominicos, jesuitas y agustinos. Analizamos el sincretismo religioso resultante, para comprender el origen de la religiosidad boliviana actual.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos imágenes de templos coloniales y misiones, y dialogamos sobre cómo se evangelizó en la colonia y qué creencias ancestrales se mezclaron con el cristianismo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las MISIONES COLONIALES: la llegada de franciscanos (1538), dominicos, jesuitas y agustinos al territorio boliviano y el sincretismo religioso, para comprender su impacto cultural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en grupos un cuadro comparativo entre franciscanos, dominicos, jesuitas y agustinos, y lo exponemos al aula destacando similitudes y diferencias de su labor. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las misiones coloniales? ¿Cómo lo aprendí? ¿Para qué me sirve entender las raíces de mi comunidad? ¿Qué dificultades tuve? Valoramos críticamente nuestra herencia religiosa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una valoración crítica de la herencia religiosa colonial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las primeras misiones evangelizadoras en Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un cuadro comparativo de las órdenes religiosas coloniales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando la cruz llegó a los Andes.',
      'Conocemos las primeras misiones evangelizadoras en Bolivia.',
      'investigativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Reducciones, misiones y artistas indígenas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='Reducciones, misiones y artistas indígenas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'Reducciones, misiones y artistas indígenas',
      'Analizamos las reducciones y misiones evangelizadoras en los Andes, el Oriente, el Chaco y la Amazonía, y el arte de creadores indígenas como Tito Yupanqui y Melchor Pérez de Holguín. Estudiamos ese sincretismo artístico, para valorar el aporte de nuestros pueblos al patrimonio cultural.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos la Virgen de Copacabana de Tito Yupanqui y las misiones jesuíticas de Chiquitos, y comentamos cómo el arte indígena fusiónó técnicas europeas con rasgos andinos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ARTE MISIONAL: las reducciones en Andes, Oriente, Chaco y Amazonía, y los artistas indígenas (Tito Yupanqui, Pérez de Holguín) del barroco mestizo, para valorar su legado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en grupos una misión o templo colonial de nuestra región y elaboramos una ficha con fotografías, que compartimos con la comunidad del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del arte misional? ¿Cómo lo aprendí? ¿Para qué me sirve cuidar el patrimonio de mi comunidad? ¿Qué dificultades tuve? Valoramos el arte indígena como patrimonio de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el arte indígena colonial como patrimonio cultural boliviano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las reducciones y el aporte de los artistas indígenas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una ficha de una misión o templo colonial de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El barroco mestizo tallado por manos indígenas.',
      'Recorremos las misiones y el arte indígena de la colonia.',
      'cultural',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El carácter femenino y maternal de la Pachamama
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=2
      AND titulo='El carácter femenino y maternal de la Pachamama';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',2,
      'El carácter femenino y maternal de la Pachamama',
      'Estudiamos el carácter femenino y maternal de la Pachamama en la cosmovisión andina, como madre que nutre, protege y guía, y su sincretismo con la cristiandad. Comparamos ambas cosmovisiones, para valorar la reciprocidad con la Madre Tierra como raíz de nuestra espiritualidad.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recordamos rituales familiares a la Pachamama (la challa, la ofrenda de agosto, la coca) y dialogamos sobre cómo esas prácticas conviven con la fe cristiana en nuestros hogares. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la PACHAMAMA: su carácter femenino y maternal (fertilidad, protección, sabiduría), la reciprocidad andina y su sincretismo con la cristiandad, para comprender la cosmovisión andina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cuadro comparativo entre la cristiandad y la cosmovisión de la Pachamama, y lo socializamos con la comunidad del aula reflexionando sobre su convivencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la Pachamama? ¿Cómo lo aprendí? ¿Para qué me sirve la reciprocidad en mi comunidad? ¿Qué dificultades tuve? Asumimos la reciprocidad con la Madre Tierra como valor espiritual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la reciprocidad con la Madre Tierra como valor espiritual.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el carácter maternal de la Pachamama y su sincretismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro comparativo entre la cristiandad y la Pachamama.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Madre Tierra que nutre y sostiene la vida.',
      'Comprendemos a la Pachamama y su sincretismo con la cristiandad.',
      'integrada',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Religiosidad e interculturalidad en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='Religiosidad e interculturalidad en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'Religiosidad e interculturalidad en Bolivia',
      'Estudiamos la religiosidad boliviana como crisol de tradiciones y el concepto de interculturalidad religiosa. Analizamos cómo conviven la devoción a santos y vírgenes con el culto a la Pachamama y los Apus, para valorar el respeto mutuo y el diálogo entre culturas y creencias.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato de las lágrimas de la Virgen de Loreto en el Beni, y dialogamos sobre qué elementos culturales y religiosos se mezclan en las fiestas de nuestra región. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la INTERCULTURALIDAD RELIGIOSA: el concepto de cultura, la interacción respetuosa entre tradiciones y la convivencia de la devoción cristiana con el culto a la Pachamama y los Apus. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un collage de las festividades religiosas de Bolivia y su mezcla cultural, y lo exponemos al aula explicando la interculturalidad presente en ellas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la interculturalidad? ¿Cómo lo aprendí? ¿Para qué me sirve el respeto mutuo en mi comunidad? ¿Qué dificultades tuve? Valoramos la diversidad religiosa como riqueza de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la diversidad religiosa y cultural como riqueza de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la interculturalidad religiosa en el contexto boliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un collage de las festividades religiosas de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bolivia, crisol de fe y de culturas.',
      'Descubrimos la religiosidad intercultural de Bolivia.',
      'cultural',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La religiosidad popular y sus manifestaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='La religiosidad popular y sus manifestaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'La religiosidad popular y sus manifestaciones',
      'Analizamos la religiosidad popular como forma sincera de vivir la fe en la vida diaria, con sus fiestas patronales, peregrinaciones, ritos de paso y expresiones artísticas. Estudiamos sus manifestaciones, para valorar cómo la fe se entrelaza con la cultura en nuestras comunidades.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una fiesta patronal que conocemos (el Gran Poder, Urkupiña, el Carnaval de Oruro) y dialogamos sobre las danzas, procesiones y comidas que la acompañan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la RELIGIOSIDAD POPULAR: sus manifestaciones (fiestas patronales, peregrinaciones, ritos de paso, cultos a imágenes, expresiones artísticas), para distinguirla de la religión institucional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en parejas una manifestación de religiosidad popular de nuestra comunidad y elaboramos un reportaje ilustrado, que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la religiosidad popular? ¿Cómo lo aprendí? ¿Para qué me sirve valorar las fiestas de mi comunidad? ¿Qué dificultades tuve? Valoramos la fe popular como parte de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la religiosidad popular como expresión de identidad cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las manifestaciones de la religiosidad popular.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un reportaje ilustrado de una fiesta de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La fe que se vive en la fiesta del pueblo.',
      'Exploramos la religiosidad popular y sus expresiones.',
      'cultural',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Advocaciones marianas en los pueblos de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='Advocaciones marianas en los pueblos de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'Advocaciones marianas en los pueblos de Bolivia',
      'Estudiamos las advocaciones marianas en los Andes, el Oriente y la Amazonía, como la Virgen de Copacabana, Urkupiña, del Socavón y de Cotoca. Analizamos su significado y su sincretismo con la Pachamama, para valorar la devoción mariana como parte del patrimonio espiritual boliviano.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos imágenes de vírgenes bolivianas (Copacabana, Urkupiña, del Socavón) y comentamos cuál se venera en nuestra región, cuándo se celebra y cómo participa la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las ADVOCACIONES MARIANAS: los distintos títulos de la Virgen María en Andes, Oriente y Amazonía, sus fechas y lugares, y su sincretismo con la Pachamama, para valorar la devoción. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mapa de Bolivia con las principales advocaciones marianas y sus fechas, y lo exponemos al aula explicando la devoción de cada región. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las advocaciones marianas? ¿Cómo lo aprendí? ¿Para qué me sirve conocer la devoción de mi comunidad? ¿Qué dificultades tuve? Valoramos la devoción mariana como patrimonio cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la devoción mariana como patrimonio espiritual de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las principales advocaciones marianas de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapa de las advocaciones marianas bolivianas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'María con muchos nombres en tierra boliviana.',
      'Recorremos las advocaciones marianas de Bolivia.',
      'cultural',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las congregaciones cristianas en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='Las congregaciones cristianas en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'Las congregaciones cristianas en Bolivia',
      'Analizamos la libertad de culto garantizada por la Constitución y las diversas congregaciones cristianas de Bolivia: católica, evangélicas, adventista, mormona, testigos de Jehová y otras. Estudiamos su origen y presencia, para valorar el respeto a la diversidad religiosa en un Estado laico.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de las iglesias que conocemos en nuestro barrio o comunidad y dialogamos sobre la libertad de culto que garantiza la Constitución boliviana desde el año 2009. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las CONGREGACIONES CRISTIANAS: el Estado laico y la libertad de culto, y las iglesias católica, evangélicas, adventista, mormona y testigos de Jehová, para reconocer su diversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Realizamos en grupos una entrevista a personas de distintas iglesias sobre su fe, y elaboramos un informe respetuoso que compartimos con la comunidad del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las congregaciones? ¿Cómo lo aprendí? ¿Para qué me sirve el respeto religioso en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto a la libertad de culto de todos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la libertad de culto y la diversidad de creencias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las principales congregaciones cristianas de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un informe de entrevistas a personas de distintas iglesias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas iglesias en un mismo país.',
      'Conocemos las congregaciones cristianas de Bolivia.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La religiosidad en la vida del ser humano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='La religiosidad en la vida del ser humano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'La religiosidad en la vida del ser humano',
      'Estudiamos la religiosidad como búsqueda humana de sentido y conexión con lo trascendente, con sus manifestaciones y funciones en la vida personal y social. Analizamos cómo da sentido, consuelo y valores, para reflexionar sobre el papel de la fe en nuestra vida y comunidad.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de preguntas existenciales que todos nos hacemos (¿de dónde venimos?, ¿para qué vivimos?) y dialogamos sobre cómo las religiones buscan responderlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la RELIGIOSIDAD: sus manifestaciones (creencias, prácticas, comunidad, experiencias) y sus funciones (dar sentido, consuelo, valores, lazos sociales), para comprenderla como experiencia humana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente un texto reflexivo sobre el papel de la fe en nuestra vida y familia, y lo compartimos en pequeños grupos de diálogo respetuoso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la religiosidad? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la religiosidad como búsqueda humana de sentido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la búsqueda de sentido como dimensión propia del ser humano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las manifestaciones y funciones de la religiosidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un texto reflexivo sobre el papel de la fe en su vida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La búsqueda humana de sentido y trascendencia.',
      'Comprendemos la religiosidad como experiencia humana.',
      'investigativa',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El diálogo interreligioso y la convivencia armónica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='El diálogo interreligioso y la convivencia armónica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'El diálogo interreligioso y la convivencia armónica',
      'Analizamos el diálogo interreligioso como intercambio respetuoso entre distintas tradiciones espirituales y su importancia para la convivencia armónica. Estudiamos experiencias como la Fiesta del Sol aimara-cristiana, para reconocer valores comunes que unen a las personas.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato de la Fiesta del Sol donde aimaras y cristianos celebraron juntos en el Altiplano, y dialogamos sobre los valores comunes que descubrieron (familia, tierra, comunidad). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el DIÁLOGO INTERRELIGIOSO: su definición como intercambio respetuoso, su importancia para superar divisiones y sus frutos (tolerancia, comprensión mutua, paz), para la convivencia armónica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Organizamos en grupos un panel donde representamos distintas creencias buscando puntos en común, y lo desarrollamos ante la comunidad del aula con respeto y escucha. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del diálogo interreligioso? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el diálogo respetuoso como camino de convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el diálogo respetuoso como camino de convivencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el sentido y la importancia del diálogo interreligioso.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Organiza un panel de diálogo entre distintas creencias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tender puentes entre creencias distintas.',
      'Descubrimos el valor del diálogo interreligioso.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Construcción de una cultura de paz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='Construcción de una cultura de paz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'Construcción de una cultura de paz',
      'Estudiamos la paz como armonía, justicia y bienestar para todos, y la construcción de una cultura de paz como tarea colectiva. Analizamos un decálogo interreligioso, para asumir compromisos concretos de respeto, empatía y diálogo en nuestra escuela y comunidad.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos situaciones de conflicto en nuestra escuela o barrio y dialogamos sobre cómo el respeto mutuo y la empatía pueden prevenirlos y transformarlos en convivencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la CULTURA DE PAZ: la paz como armonía y justicia, y el decálogo interreligioso (respeto mutuo, empatía, puntos en común, diálogo, educación para la paz), para asumir compromisos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos con toda la comunidad del aula nuestro propio decálogo de cultura de paz, lo redactamos en un cartel y lo colocamos en la institución con el compromiso de todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la cultura de paz? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el compromiso de construir la paz cada día. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el compromiso de construir la paz en la convivencia diaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la paz y los principios para una cultura de paz.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un decálogo de cultura de paz para su institución.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sembrar la paz como tarea de todos.',
      'Construimos compromisos para una cultura de paz.',
      'productiva',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Descubriendo mi misión personal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='Descubriendo mi misión personal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'Descubriendo mi misión personal',
      'Iniciamos el descubrimiento de nuestra misión personal a través del autoconocimiento y el análisis FODA de fortalezas, oportunidades, debilidades y amenazas. Relacionamos la realización personal con el servicio a la comunidad y el Sumaq Qamaña, para trazar un rumbo con sentido.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Escribimos una carta a nuestro yo del futuro respondiendo qué nos apasiona y cuáles son nuestras fortalezas, tal como el joven del relato que soñaba con ser fisioterapeuta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la MISIÓN PERSONAL: el autoconocimiento, el análisis FODA (fortalezas, oportunidades, debilidades, amenazas) y la realización en el servicio comunitario (Sumaq Qamaña), para trazar un rumbo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente nuestro análisis FODA personal en un organizador visual, y compartimos en parejas las fortalezas y metas que descubrimos en nosotros mismos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mí mismo? ¿Cómo lo aprendí? ¿Para qué me sirve mi misión en mi comunidad? ¿Qué dificultades tuve? Asumimos nuestra realización personal al servicio del bien común. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el autoconocimiento como base de su proyecto de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la misión personal y la herramienta del análisis FODA.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora su propio análisis FODA personal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un viaje hacia el propio interior.',
      'Nos conocemos para descubrir nuestra misión personal.',
      'investigativa',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La vocación como don al servicio de la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='La vocación como don al servicio de la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'La vocación como don al servicio de la comunidad',
      'Estudiamos la vocación como impulso innato que da sentido a lo que hacemos y como don puesto al servicio de la comunidad. Analizamos el ejemplo de Jesús lavando los pies de sus discípulos, para reflexionar sobre el liderazgo como servicio y el aporte al bien común.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de personas de nuestra comunidad que sirven con su vocación (una maestra, un médico, un dirigente) y dialogamos sobre cómo su trabajo aporta al bien de todos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la VOCACIÓN: su sentido como impulso y don, y su orientación al servicio de la comunidad, con el ejemplo de Jesús lavando los pies, para comprender el liderazgo como servicio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en grupos una vocación al servicio de la comunidad y elaboramos un perfil de esa persona o rol, que presentamos al aula destacando su aporte social. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la vocación? ¿Cómo lo aprendí? ¿Para qué me sirve servir a mi comunidad? ¿Qué dificultades tuve? Asumimos la vocación como un don al servicio del bien común. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la vocación como un don puesto al servicio de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la vocación como servicio y aporte al bien común.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora el perfil de una vocación al servicio de la comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tu don es un regalo para los demás.',
      'Descubrimos la vocación como servicio a la comunidad.',
      'investigativa',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Desarrollo de talentos, capacidades y habilidades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='Desarrollo de talentos, capacidades y habilidades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'Desarrollo de talentos, capacidades y habilidades',
      'Analizamos la diferencia entre talentos, capacidades y habilidades y las actividades para desarrollarlos, como talleres, mentores, proyectos y voluntariado. Estudiamos este proceso continuo, para asumir el compromiso de cultivar nuestros dones y fortalecer nuestra vocación.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Identificamos actividades donde perdemos la noción del tiempo y aquello que se nos da con facilidad, y dialogamos sobre qué talentos y habilidades revelan sobre nosotros. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los DONES: la diferencia entre talento (innato), capacidad (a desarrollar) y habilidad (por la práctica), y las estrategias para cultivarlos (talleres, mentores, voluntariado). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente un plan de desarrollo personal con talentos, metas y actividades concretas, y lo compartimos en grupos comprometiéndonos a acompañarnos mutuamente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de mis talentos? ¿Cómo lo aprendí? ¿Para qué me sirven en mi comunidad? ¿Qué dificultades tuve? Asumimos el compromiso de cultivar nuestros dones cada día. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el compromiso de cultivar sus dones y capacidades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue entre talento, capacidad y habilidad, y cómo desarrollarlos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un plan de desarrollo de sus talentos y habilidades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cultivar los dones que llevamos dentro.',
      'Aprendemos a desarrollar nuestros talentos y habilidades.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Mi proyecto de vida: la brújula vocacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='Mi proyecto de vida: la brújula vocacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'Mi proyecto de vida: la brújula vocacional',
      'Integramos lo aprendido elaborando nuestra brújula vocacional, que conecta valores, intereses, habilidades y metas con una posible carrera o emprendimiento. Investigamos requisitos y costos de esa opción, para tomar decisiones informadas sobre nuestro futuro al concluir el colegio.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de nuestros valores e intereses ya identificados y los ubicamos como puntos cardinales de una brújula, dialogando sobre qué carrera u oficio los conecta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el PROYECTO DE VIDA: la brújula vocacional que articula valores, intereses, habilidades y metas con una carrera o emprendimiento, para tomar decisiones informadas sobre el futuro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente nuestra brújula vocacional creativa y una ficha con requisitos y costos de la carrera elegida, y la exponemos con orgullo ante el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de mi proyecto de vida? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos nuestro futuro con decisión, esfuerzo y esperanza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume su proyecto de vida con decisión, esfuerzo y esperanza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo articular su proyecto de vida en la brújula vocacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora su brújula vocacional y la ficha de la carrera elegida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una brújula para orientar el futuro.',
      'Construimos nuestro proyecto de vida y brújula vocacional.',
      'creativa',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La familia en el descubrimiento vocacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='5°' AND trimestre=3
      AND titulo='La familia en el descubrimiento vocacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','5°',3,
      'La familia en el descubrimiento vocacional',
      'Reflexionamos sobre el acompañamiento de la familia en el descubrimiento vocacional y la importancia de la autoestima para el bienestar de los jóvenes. Analizamos estrategias de diálogo y apoyo familiar, para valorar el papel de la familia y la comunidad en la construcción del futuro.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Dialogamos en el aula, y con nuestras familias en casa, sobre los logros que ellas alcanzaron y los sueños que tenían a nuestra edad, escuchando sus consejos y experiencias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ACOMPAÑAMIENTO FAMILIAR: la importancia del descubrimiento vocacional (autoestima, identidad, decisiones) y las estrategias de apoyo (diálogo, tiempo, afecto), para fortalecer al joven. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en familia un compromiso escrito de apoyo mutuo en nuestro proyecto de vida, y lo compartimos en el aula reflexionando sobre el rol de la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del apoyo familiar? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos a la familia y la comunidad como sostén de nuestro futuro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora a la familia y la comunidad como sostén de su proyecto de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la importancia del acompañamiento familiar y la autoestima.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un compromiso familiar de apoyo a su proyecto de vida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La familia que acompaña el camino.',
      'Valoramos el acompañamiento familiar en la vocación.',
      'integrada',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
