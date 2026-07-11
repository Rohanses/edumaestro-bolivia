-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Valores, Espiritualidades y Religiones · 6° · T1/T2/T3 (+36 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Valores, Espiritualidades y Religiones, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Abya Yala y la cosmovisión andina: los tres mundos y la religiosidad inca
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Abya Yala y la cosmovisión andina: los tres mundos y la religiosidad inca';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Abya Yala y la cosmovisión andina: los tres mundos y la religiosidad inca',
      'Estudiamos la espiritualidad de las culturas precolombinas del Abya Yala, centrándonos en el mundo andino: los tres niveles del cosmos y las divinidades incas. Sirve para reconocer nuestras raíces espirituales como pueblo.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una challa a la Pachamama que hemos presenciado en agosto (mesa con koa, hojas de coca, dulces) y describimos qué divinidades y gestos de respeto reconocemos en ella. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la COSMOVISIÓN ANDINA: sus tres niveles (Hanan Pacha, Kay Pacha, Uku Pacha) y sus deidades (Viracocha, Pachamama, Inti, Illapa, apus y wakʼas), para entender la religiosidad inca. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una maqueta de los tres pachas con sus divinidades y símbolos; la exponemos ante el curso explicando cada nivel. Cada integrante aporta un elemento. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la cosmovisión inca? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la espiritualidad andina como raíz viva de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la espiritualidad de los pueblos originarios como parte de su identidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la estructura del cosmos andino y las principales divinidades incas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una maqueta de los tres pachas con sus símbolos y divinidades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hanan, Kay y Uku Pacha: el universo que heredamos.',
      'Recorremos los tres mundos andinos y la religiosidad de los incas.',
      'cultural',6,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Cosmogonía maya: el Popol Vuh y los hombres de maíz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Cosmogonía maya: el Popol Vuh y los hombres de maíz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Cosmogonía maya: el Popol Vuh y los hombres de maíz',
      'Analizamos la visión maya del origen del mundo según el Popol Vuh, sus dioses creadores y el inframundo Xibalbá. Sirve para valorar la diversidad espiritual de los pueblos del Abya Yala.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos un fragmento del Popol Vuh sobre la creación de los seres de maíz y lo comparamos con nuestro mito andino de Viracocha (creación de barro y piedra), anotando semejanzas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la COSMOGONÍA MAYA: sus dioses creadores (Tepeu, Gucumatz, Kukulkán), los intentos de crear al ser humano y el inframundo Xibalbá, para comprender su ritualidad y sus centros ceremoniales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en parejas un centro ceremonial maya (Tikal, Chichén Itzá, Palenque) y armamos un panel ilustrado con sus funciones astronómicas y rituales, presentándolo al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del Popol Vuh? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los mitos de creación como sabiduría de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la riqueza espiritual de la cultura maya sin prejuicios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los dioses creadores mayas y el relato de creación del Popol Vuh.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un panel ilustrado sobre un centro ceremonial maya.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El Popol Vuh: la palabra que creó el mundo.',
      'Descubrimos el mito maya de la creación y sus deidades.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Cosmovisión azteca: los Cinco Soles y el equilibrio del cosmos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Cosmovisión azteca: los Cinco Soles y el equilibrio del cosmos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Cosmovisión azteca: los Cinco Soles y el equilibrio del cosmos',
      'Estudiamos la mitología azteca de los Cinco Soles, la estructura de trece cielos y nueve inframundos, y sus dioses principales. Sirve para comprender la relación entre sacrificio, tiempo cíclico y equilibrio de la naturaleza.',
      3, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una escena concreta (los dioses reunidos en Teotihuacán para crear el nuevo sol) y la dramatizamos brevemente en grupos, identificando qué valores y temores expresa el relato. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la COSMOGONÍA AZTECA: la era de los Cinco Soles, los trece cielos y nueve inframundos, y sus deidades (Huitzilopochtli, Quetzalcóatl, Tezcatlipoca, Tláloc), para entender su idea cíclica del tiempo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una infografía de los Cinco Soles con el dios regente y el fin de cada era; la exhibimos en el aula. Todos participamos en el diseño y la redacción. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la cosmovisión azteca? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la visión cíclica del tiempo como forma de entender la naturaleza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud de respeto ante las creencias de otras culturas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue las eras de los Cinco Soles y los dioses aztecas principales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye una infografía sobre la creación cíclica azteca.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los Cinco Soles: el tiempo que renace.',
      'Exploramos la creación cíclica del universo azteca.',
      'creativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Evangelización colonial y sincretismo religioso en el Abya Yala
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Evangelización colonial y sincretismo religioso en el Abya Yala';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Evangelización colonial y sincretismo religioso en el Abya Yala',
      'Analizamos el proceso de evangelización durante la colonia, las órdenes religiosas y el sincretismo que surgió del encuentro de creencias. Sirve para comprender la religiosidad mestiza que hoy vivimos en Bolivia.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una devoción concreta de Bolivia (la Virgen de Copacabana, Tata Santiago asociado a Illapa, la fiesta de Alasita) y comentamos qué elementos andinos y católicos conviven en ella. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la EVANGELIZACIÓN COLONIAL: sus órdenes misioneras (franciscanos, dominicos, jesuitas), sus métodos e imposiciones, las Leyes de Burgos e Indias y el sincretismo, para explicar la religiosidad actual. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una línea del tiempo del proceso de evangelización y un infograma de las Leyes de Burgos e Indias, socializándolo con la comunidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la evangelización? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el sincretismo como herencia viva de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la diversidad de expresiones religiosas de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el proceso de evangelización colonial y el origen del sincretismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una línea del tiempo y un infograma sobre la evangelización.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando dos mundos espirituales se encontraron.',
      'Estudiamos la evangelización colonial y el sincretismo boliviano.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Antonio de Montesinos y el sermón de 1511 en defensa de los indígenas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Antonio de Montesinos y el sermón de 1511 en defensa de los indígenas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Antonio de Montesinos y el sermón de 1511 en defensa de los indígenas',
      'Estudiamos la valiente denuncia de fray Antonio de Montesinos contra los abusos de la encomienda. Sirve para reconocer las primeras voces por la dignidad y los derechos de los pueblos originarios.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el fragmento del Sermón de Adviento de Montesinos (¿con qué derecho tenéis a estos indios en tan cruel servidumbre?) y debatimos qué injusticias denuncia y por qué sigue vigente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la DENUNCIA DE MONTESINOS: su sermón de 1511, los abusos de la encomienda que condena, sus consecuencias en la Corona y su influencia en Las Casas, para valorar la defensa temprana de la dignidad humana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Redactamos en parejas un breve alegato inspirado en Montesinos sobre una injusticia actual de nuestro entorno y lo leemos ante el curso. Todos exponemos nuestra postura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de Montesinos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la defensa de la dignidad humana como valor irrenunciable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el compromiso de defender la dignidad de toda persona.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el contenido y el impacto del sermón de Montesinos de 1511.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Redacta un alegato ético inspirado en la denuncia de Montesinos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una voz que sacudió las conciencias.',
      'Analizamos el sermón de Montesinos y su impacto histórico.',
      'integrada',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Bartolomé de las Casas, precursor de los derechos humanos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Bartolomé de las Casas, precursor de los derechos humanos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Bartolomé de las Casas, precursor de los derechos humanos',
      'Analizamos la vida y obra de Bartolomé de las Casas, su Brevísima relación y su defensa de los pueblos originarios. Sirve para comprender los orígenes del pensamiento de los derechos humanos.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos un fragmento de la Brevísima relación de la destrucción de las Indias y lo relacionamos con la explotación en la mita minera de Potosí, identificando los tipos de violencia descritos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el LEGADO DE LAS CASAS: su conversión de encomendero a defensor, la Brevísima relación, sus propuestas frente a la encomienda y su aporte a los derechos humanos, para reconocerlo como precursor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una línea del tiempo que una la conquista, la vida de Las Casas y Montesinos, y comparamos casos actuales de violación de derechos, exponiéndola al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de Las Casas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la justicia y la dignidad como base de la convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la lucha por la justicia y los derechos de los pueblos originarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los aportes de Las Casas a la defensa de los derechos humanos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye una línea del tiempo comparando injusticias históricas y actuales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El fraile que clamó por los pueblos originarios.',
      'Estudiamos la obra de Las Casas y su legado en los derechos humanos.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Teología de la liberación y la opción por los pobres
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Teología de la liberación y la opción por los pobres';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Teología de la liberación y la opción por los pobres',
      'Estudiamos el surgimiento de la teología de la liberación en América Latina, su opción por los pobres y sus referentes, incluido el mártir boliviano Luis Espinal. Sirve para comprender una fe comprometida con la justicia social.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el poema Gastar la vida de Luis Espinal, jesuita mártir de Bolivia, y dialogamos sobre qué significa entregar la vida al servicio de los demás en nuestro contexto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la TEOLOGÍA DE LA LIBERACIÓN: su praxis, la opción por los pobres, la denuncia de la injusticia y sus hitos (Vaticano II, Medellín 1968, Puebla 1979), para comprender una fe comprometida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mural con frases y ejemplos de compromiso social inspirados en Espinal y Gutiérrez, y lo colocamos en el aula. Todos aportamos una idea y una imagen. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de esta teología? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el servicio a los más necesitados como opción de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud solidaria con las personas más necesitadas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los principios de la teología de la liberación y sus hitos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural sobre el compromiso social y la opción por los pobres.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una fe que camina con los pobres.',
      'Conocemos la teología de la liberación y su compromiso social.',
      'cultural',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La ética profesional y los códigos de ética
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='La ética profesional y los códigos de ética';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'La ética profesional y los códigos de ética',
      'Analizamos qué es la ética, cómo se expresa en las profesiones y oficios, y los valores de los códigos de ética. Sirve para orientar nuestra futura vida laboral con responsabilidad y respeto a la vida.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos en grupos los tres casos del texto (el médico, el ingeniero y la periodista) e identificamos el dilema ético, los valores en conflicto y qué decisión asumiríamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la ÉTICA PROFESIONAL: su definición, los códigos de ética y sus valores comunes (honestidad, integridad, responsabilidad, justicia, respeto), para orientar una conducta laboral comprometida con el bien común. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente un mapa mental con el valor más importante para nuestra futura profesión y sus valores relacionados, y una lapbook del código de ética del oficio que elegimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la ética profesional? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la ética como guía de nuestro futuro laboral. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume valores éticos como orientación de su proyecto profesional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende qué es la ética y los valores de los códigos profesionales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapa mental y una lapbook sobre un código de ética.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Actuar bien: el corazón de toda profesión.',
      'Reflexionamos sobre la ética y los códigos profesionales.',
      'integrada',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ética en el servicio público y privado: marco legal boliviano y corrupción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Ética en el servicio público y privado: marco legal boliviano y corrupción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Ética en el servicio público y privado: marco legal boliviano y corrupción',
      'Estudiamos los principios éticos del servicio público y privado, el marco legal boliviano que los regula y el desafío de la corrupción. Sirve para formar ciudadanos que exijan y practiquen la transparencia.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de un caso de corrupción difundido en un medio boliviano y analizamos qué principios éticos (servicio, imparcialidad, transparencia, rendición de cuentas) fueron vulnerados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la ÉTICA DEL SERVICIO: sus principios en lo público y privado, el marco legal boliviano (Constitución Política del Estado, Ley 1178, Ley 2027) y los efectos de la corrupción e impunidad, para promover la transparencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un afiche digital que promueva la transparencia y la rendición de cuentas en nuestra unidad educativa, y lo difundimos en el curso. Todos aportamos un mensaje. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la ética pública? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la transparencia como valor ciudadano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud de rechazo a la corrupción en su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los principios éticos del servicio público y su marco legal boliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche digital que promueve la transparencia comunitaria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Transparencia: un compromiso con la comunidad.',
      'Analizamos la ética pública, sus leyes y el reto de la corrupción.',
      'investigativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Principios éticos ancestrales y educación vial para la convivencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Principios éticos ancestrales y educación vial para la convivencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Principios éticos ancestrales y educación vial para la convivencia',
      'Analizamos los principios éticos de los pueblos indígenas y los valores de la educación vial. Sirve para vivir en armonía con los demás y con la Madre Tierra en la comunidad y en las vías públicas.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una situación cotidiana de las calles de nuestra ciudad (el trabajo de las cebras de La Paz, el respeto al peatón) y analizamos qué valores de convivencia se ponen en juego. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PRINCIPIOS ÉTICOS ANCESTRALES: ama qhilla, ama llulla, ama suwa, suma qamaña, ñandereko, teko kavi, ivi maraei y qhapaj ñan, junto a los valores viales (solidaridad, tolerancia, respeto), para convivir en armonía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una campaña de convivencia que una un principio ancestral con una norma vial (afiches, lemas) y la presentamos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de los principios ancestrales? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el vivir bien como camino de armonía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los principios ancestrales como guía de convivencia comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los principios éticos indígenas y los valores de la educación vial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una campaña que une un principio ancestral con una norma vial.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ama qhilla, ama llulla, ama suwa: raíces de nuestra ética.',
      'Recuperamos los principios ancestrales y los aplicamos a la convivencia.',
      'cultural',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La bioética y sus cuatro principios para el cuidado de la vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='La bioética y sus cuatro principios para el cuidado de la vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'La bioética y sus cuatro principios para el cuidado de la vida',
      'Estudiamos la bioética como disciplina que cuida la vida en todas sus formas y sus cuatro principios. Sirve para tomar decisiones responsables frente a los avances de la ciencia y la medicina.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Iniciamos un debate a partir de un caso concreto (una niña con enfermedad incurable cuyos padres deben decidir entre tratamiento o cuidados paliativos) y dialogamos sobre el valor de la vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la BIOÉTICA: su carácter interdisciplinario y sus cuatro principios (autonomía con consentimiento informado, beneficencia, no maleficencia y justicia), para tomar decisiones que respeten la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una infografía que explique el valor de la vida y los cuatro principios bioéticos, y la exponemos ante el curso. Cada integrante desarrolla un principio. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la bioética? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la vida como bien que debemos cuidar y respetar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la vida en todas sus manifestaciones como bien supremo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la bioética y sus cuatro principios fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía sobre los principios bioéticos y el valor de la vida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cuidado de la vida en tiempos de la ciencia.',
      'Conocemos la bioética y sus principios fundamentales.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Dilemas bioéticos actuales: eutanasia, clonación, aborto y experimentación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=1
      AND titulo='Dilemas bioéticos actuales: eutanasia, clonación, aborto y experimentación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',1,
      'Dilemas bioéticos actuales: eutanasia, clonación, aborto y experimentación',
      'Analizamos dilemas bioéticos contemporáneos como la eutanasia, la clonación, el aborto y la experimentación con animales. Sirve para desarrollar un juicio crítico y respetuoso frente a temas controversiales.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de un caso concreto (la edición genética de embriones y los llamados bebés a la carta) y dialogamos en grupos sobre sus consecuencias sociales y sus límites éticos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los DILEMAS BIOÉTICOS: la eutanasia (activa, pasiva, suicidio asistido), la clonación (reproductiva y terapéutica), el aborto y la experimentación con animales, para analizarlos con juicio crítico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en grupos un dilema bioético real o hipotético y preparamos una presentación con el caso, las partes involucradas, las cuestiones éticas y posibles decisiones, ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos dilemas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto a la vida al debatir temas controversiales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las distintas posturas al debatir dilemas éticos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los principales dilemas bioéticos y sus argumentos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye una presentación analítica sobre un dilema bioético.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preguntas difíciles que la ciencia nos plantea.',
      'Debatimos con respeto los grandes dilemas de la bioética.',
      'integrada',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · ¿Qué es un proyecto de vida? El autoconocimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='¿Qué es un proyecto de vida? El autoconocimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      '¿Qué es un proyecto de vida? El autoconocimiento',
      'Iniciamos la construcción de nuestro proyecto de vida partiendo del autoconocimiento. Sirve para conectar nuestra experiencia escolar con nuestros sueños y planificar nuestro futuro con sentido comunitario.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del testimonio de Alina Santander, la joven paceña que llegó a la NASA, y dialogamos sobre nuestras preguntas de vida (¿quién soy?, ¿qué quiero lograr?, ¿en qué puedo contribuir?). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el PROYECTO DE VIDA: su definición, su finalidad de fomentar autonomía y las preguntas del autoconocimiento (origen, logros, sueños, fortalezas y debilidades), para orientar nuestro camino personal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente un collage con imágenes, palabras y frases que representen nuestros valores, pasiones y sueños; lo compartimos en pequeños grupos observando el patrón que surge. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el autoconocimiento como base de nuestro proyecto de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el autoconocimiento como punto de partida de su vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende qué es un proyecto de vida y su finalidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un collage que representa sus valores, pasiones y sueños.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocerme para construir mi camino.',
      'Descubrimos qué es un proyecto de vida y quiénes somos.',
      'creativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Evaluando mi vida: el análisis FODA por ámbitos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Evaluando mi vida: el análisis FODA por ámbitos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Evaluando mi vida: el análisis FODA por ámbitos',
      'Aprendemos a evaluar honestamente los distintos ámbitos de nuestra vida mediante el análisis FODA. Sirve para reconocer fortalezas y debilidades y tomar decisiones responsables sobre nuestro futuro.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una autoevaluación concreta de nuestra vida de estudiante (qué nos gusta, qué queremos mejorar) y reconocemos aspectos positivos e inconvenientes en cada ámbito. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ANÁLISIS FODA: sus cuatro componentes (fortalezas, oportunidades, debilidades y amenazas) aplicados a los ámbitos de la vida (personal, familiar, académico, social, espiritual), para evaluarnos con honestidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente nuestra matriz FODA personal en los distintos ámbitos de la vida y la revisamos en parejas dando y recibiendo sugerencias de mejora. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de mi FODA? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la autoevaluación honesta como herramienta de crecimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume con honestidad el reconocimiento de sus fortalezas y debilidades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el análisis FODA aplicado a los ámbitos de la vida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora su matriz FODA personal por ámbitos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mirarme con honestidad para crecer.',
      'Aplicamos el FODA a los ámbitos de nuestra vida.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Estableciendo metas a corto, mediano y largo plazo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Estableciendo metas a corto, mediano y largo plazo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Estableciendo metas a corto, mediano y largo plazo',
      'Aprendemos a formular metas a corto, mediano y largo plazo que guíen nuestro desarrollo personal y profesional. Sirve para trazar un camino claro y realista hacia nuestros sueños.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de un ejercicio concreto: escribimos una carta a nuestro yo del futuro (en 5 o 10 años) imaginando qué hemos logrado y cómo nos sentimos, y la leemos en parejas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las METAS DE VIDA: sus tres horizontes (corto, mediano y largo plazo) y sus características (claras, medibles, alcanzables, relevantes y delimitadas en el tiempo), para trazar una ruta realista. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente un cuadro de metas a corto, mediano y largo plazo en los ámbitos personal, familiar y académico; lo socializamos en pequeños grupos. Cada uno explica una meta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mis metas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos nuestras metas como compromisos con nuestro futuro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume responsabilidad y compromiso con sus propias metas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue las metas a corto, mediano y largo plazo y sus características.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro de metas por horizontes temporales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del sueño a la meta concreta.',
      'Formulamos metas realistas para nuestro futuro.',
      'productiva',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Planificación e implementación de mi proyecto de vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Planificación e implementación de mi proyecto de vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Planificación e implementación de mi proyecto de vida',
      'Aprendemos a planificar la ruta hacia nuestras metas y a organizar el formato de nuestro proyecto de vida. Sirve para pasar de los sueños a acciones concretas con un cronograma claro.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una meta personal concreta y la dividimos en tareas más pequeñas con fechas límite, anticipando posibles obstáculos (falta de tiempo, distracciones) y sus soluciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la PLANIFICACIÓN DEL PROYECTO DE VIDA: sus pasos (planificación, implementación, evaluación y ajustes) y el formato (introducción, FODA, metas, cronograma, carrera y vida personal), para pasar del sueño a la acción. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente el formato completo de nuestro proyecto de vida con cronograma de acciones, y lo revisamos en parejas para dar sugerencias de mejora. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí a planificar? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la planificación como camino para realizar nuestros sueños. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la perseverancia como valor para alcanzar sus metas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los pasos y el formato de un proyecto de vida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora el formato de su proyecto de vida con cronograma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Trazar la ruta y ponerse en acción.',
      'Planificamos y damos forma a nuestro proyecto de vida.',
      'productiva',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Orientación vocacional, profesional y ocupacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Orientación vocacional, profesional y ocupacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Orientación vocacional, profesional y ocupacional',
      'Exploramos los procesos de orientación vocacional, profesional y ocupacional para tomar decisiones informadas sobre nuestro futuro. Sirve para elegir un camino que nos apasione y aporte a la comunidad.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de las opciones concretas de nuestro Bachillerato Técnico Humanístico y dialogamos sobre nuestros intereses, habilidades y valores para explorar posibles caminos profesionales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la ORIENTACIÓN: sus tipos (vocación profesional, orientación vocacional y orientación ocupacional) como procesos de autodescubrimiento, para tomar decisiones informadas sobre nuestro futuro laboral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en parejas una carrera u oficio de nuestro interés (perfil, campo laboral, requisitos) y elaboramos una ficha vocacional que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mi vocación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la orientación como ayuda para elegir con libertad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la reflexión vocacional como decisión responsable de su futuro.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la orientación vocacional, profesional y ocupacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una ficha vocacional sobre una carrera u oficio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descubrir el llamado que nos apasiona.',
      'Exploramos nuestra vocación y opciones profesionales.',
      'investigativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La vocación de servicio a la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='La vocación de servicio a la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'La vocación de servicio a la comunidad',
      'Reflexionamos sobre la vocación de servicio como inclinación a contribuir al bienestar de los demás. Sirve para dar un sentido comunitario y solidario a nuestro proyecto de vida.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del ejemplo de Esteban Quispe, el joven inventor de Patacamaya, y reconocemos qué valores de servicio (solidaridad, generosidad, compromiso) inspiran nuestro propio proyecto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la VOCACIÓN DE SERVICIO: sus pasos (identificar causas, fijar metas solidarias, fortalecer empatía, involucrarse en la comunidad) y sus valores (solidaridad, respeto, empatía), para dar sentido comunitario a la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un plan de una pequeña acción de servicio para nuestra comunidad educativa (apoyo escolar, cuidado del entorno) y nos comprometemos a realizarla. Todos asumimos una tarea. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del servicio? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la vocación de servicio como propósito profundo de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la solidaridad y el servicio como valores de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la vocación de servicio y cómo integrarla al proyecto de vida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un plan de acción de servicio para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi proyecto al servicio de los demás.',
      'Integramos la vocación de servicio a nuestro proyecto de vida.',
      'integrada',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El liderazgo: características y cualidades del líder
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='El liderazgo: características y cualidades del líder';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'El liderazgo: características y cualidades del líder',
      'Estudiamos el liderazgo como habilidad de influir en otros hacia metas comunes y las cualidades del líder. Sirve para desarrollar capacidades de liderazgo al servicio de nuestra comunidad.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una frase concreta sobre liderazgo (si tus acciones inspiran a los demás, eres un líder) y dialogamos sobre las cualidades que debe tener un líder de nuestro tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el LIDERAZGO: su definición como influencia hacia metas comunes y las cualidades del líder (visión, comunicación, empatía, integridad, toma de decisiones, resiliencia), para cultivarlas en la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un perfil ilustrado del líder que nuestra comunidad necesita, destacando cinco cualidades esenciales, y lo presentamos al curso. Cada integrante justifica una cualidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del liderazgo? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el liderazgo como servicio a los demás. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el liderazgo ético como servicio a la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende qué es el liderazgo y las cualidades del líder.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un perfil ilustrado del líder que la comunidad necesita.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ser líder es guiar y cuidar a los demás.',
      'Descubrimos qué es el liderazgo y las cualidades del líder.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Tipos de liderazgo y el líder servidor
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Tipos de liderazgo y el líder servidor';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Tipos de liderazgo y el líder servidor',
      'Analizamos los distintos tipos de liderazgo y valoramos el liderazgo servidor. Sirve para reconocer estilos de liderazgo en nuestro entorno y asumir uno que empodere a la comunidad.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una situación concreta del curso (organizar una actividad) y observamos qué estilos de liderazgo aparecen entre nosotros al tomar decisiones y repartir tareas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los TIPOS DE LIDERAZGO: democrático, autocrático, transformacional y servidor, con sus rasgos y efectos en el equipo, para elegir un estilo que empodere y cuide a la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Representamos en grupos una breve dramatización que contraste dos tipos de liderazgo en una misma situación y dialogamos con el curso sobre cuál conviene más. Todos actuamos un rol. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de los tipos de liderazgo? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el liderazgo servidor como estilo de convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el liderazgo servidor como forma de relacionarse con los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los tipos de liderazgo y sus características.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye una dramatización que contrasta estilos de liderazgo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchas formas de liderar, un mismo servicio.',
      'Comparamos los tipos de liderazgo y el líder servidor.',
      'integrada',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Testimonio de líderes que transformaron su comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Testimonio de líderes que transformaron su comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Testimonio de líderes que transformaron su comunidad',
      'Conocemos el testimonio de líderes bolivianos y del mundo como Bartolina Sisa, Ana María Romero, Mandela, Greta Thunberg y Pepe Mujica. Sirve para inspirarnos en modelos de liderazgo ético y comprometido.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la vida de Bartolina Sisa, guerrera aymara que junto a Túpac Katari resistió el dominio colonial, y comentamos qué valores de liderazgo reconocemos en su lucha. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el LIDERAZGO EJEMPLAR: las trayectorias y frases de Bartolina Sisa, Ana María Romero de Campero, Nelson Mandela, Greta Thunberg y Pepe Mujica, para identificar valores como integridad, humildad y servicio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en grupos a un líder o lideresa de nuestra comunidad y elaboramos una semblanza con sus aportes, presentándola ante el curso. Todos aportamos datos y testimonios. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos líderes? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el liderazgo ético como ejemplo a seguir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los ejemplos de liderazgo ético y comprometido.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica aportes de líderes bolivianos y del mundo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora la semblanza de un líder o lideresa de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Huellas de quienes lideraron con valores.',
      'Nos inspiramos en líderes que transformaron su realidad.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Proyecto Yo te admiro: reconocer a quienes nos inspiran
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Proyecto Yo te admiro: reconocer a quienes nos inspiran';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Proyecto Yo te admiro: reconocer a quienes nos inspiran',
      'Elaboramos un texto de admiración hacia una persona cercana que nos inspira. Sirve para reconocer los valores de quienes nos rodean y expresar gratitud y aprecio.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una experiencia personal: pensamos en alguien cercano a quien admiramos (un familiar, un docente, un vecino) y recordamos anécdotas y cualidades que hacen real esa admiración. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el PROYECTO YO TE ADMIRO: sus partes (biografía, definición propia de admirar, motivos de admiración, anécdotas, un defecto, agradecimiento y conclusiones), para reconocer los valores de las personas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente el texto Yo te admiro dedicado a una persona cercana, cuidando cada parte, y compartimos voluntariamente algunos fragmentos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí al escribirlo? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la gratitud y la admiración como formas de reconocer a los demás. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora y expresa gratitud hacia las personas que lo inspiran.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la estructura y el sentido del proyecto Yo te admiro.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora el texto Yo te admiro dedicado a una persona cercana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Escribir para agradecer a quien admiro.',
      'Creamos el texto Yo te admiro para una persona cercana.',
      'creativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Taller de padres: acompañando la elección profesional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Taller de padres: acompañando la elección profesional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Taller de padres: acompañando la elección profesional',
      'Realizamos un taller que involucra a las familias en el acompañamiento a la elección profesional de sus hijos. Sirve para fortalecer el diálogo familiar y la confianza en las decisiones de las y los estudiantes.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la dinámica La línea del tiempo familiar (con hilo y tarjetas, los padres marcan sueños, logros y desafíos) y dialogamos sobre cómo sus proyectos han cambiado con el tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ACOMPAÑAMIENTO FAMILIAR: sus claves (escucha, confianza en la capacidad de decisión de los hijos, apoyo a la elección profesional y ocupacional), para fortalecer el diálogo entre familia y estudiante. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos con nuestra familia una tarjeta de compromiso mutuo de apoyo a nuestros sueños y la exponemos brevemente en el taller. Padres e hijos participamos juntos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del acompañamiento familiar? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos a la familia como pilar de nuestro proyecto de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el acompañamiento de la familia en sus decisiones de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la importancia del apoyo familiar en la elección profesional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una tarjeta de compromiso familiar de apoyo mutuo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La familia acompaña nuestros sueños.',
      'Involucramos a las familias en nuestra elección profesional.',
      'integrada',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Presentación de proyectos de vida y compromisos en familia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=2
      AND titulo='Presentación de proyectos de vida y compromisos en familia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',2,
      'Presentación de proyectos de vida y compromisos en familia',
      'Presentamos nuestro proyecto de vida ante la familia y asumimos compromisos mutuos para alcanzar nuestras metas. Sirve para cerrar el trimestre articulando sueños personales y apoyo familiar.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una presentación concreta: exponemos ante nuestra familia nuestros sueños y metas a corto, mediano y largo plazo, explicando por qué son importantes y qué apoyo necesitamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los COMPROMISOS EN FAMILIA: sus elementos (elección de una meta a apoyar, diálogo padres-hijos, compromisos específicos y cierre reflexivo), para articular el proyecto personal con el respaldo familiar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en familia un acta de compromiso donde cada parte asume acciones concretas de apoyo, y la presentamos en la actividad de cierre. Padres e hijos firmamos juntos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí al presentar mi proyecto? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos crecer junto a nuestra familia hacia nuestras metas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume compromisos responsables junto a su familia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo articular su proyecto de vida con el apoyo familiar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un acta de compromisos familiares de apoyo mutuo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Juntos somos más fuertes en nuestros sueños.',
      'Compartimos nuestro proyecto y firmamos compromisos familiares.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La ciencia, la investigación y el método científico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='La ciencia, la investigación y el método científico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'La ciencia, la investigación y el método científico',
      'Estudiamos la importancia de la ciencia y la investigación, y los pasos del método científico. Sirve para desarrollar el pensamiento crítico y aprender a resolver problemas de manera ordenada.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del cuento El científico y el niño (que arma el mundo armando a un hombre) y reflexionamos sobre cómo un cambio de punto de vista ayuda a resolver problemas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el MÉTODO CIENTÍFICO: sus pasos (observación, formulación de hipótesis, experimentación, análisis de datos, reporte de hallazgos y reproducción), para investigar y transformar la realidad de forma ordenada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Aplicamos en grupos el método científico a una pregunta sencilla de nuestro entorno y elaboramos un esquema con cada paso, presentándolo al curso. Cada integrante desarrolla una etapa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del método científico? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la investigación como camino para comprender el mundo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la curiosidad y la investigación como actitudes de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los pasos del método científico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un esquema aplicando el método científico a una pregunta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preguntar y descubrir: el camino de la ciencia.',
      'Conocemos el método científico como forma de investigar.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Investigando problemas sociales de mi comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Investigando problemas sociales de mi comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Investigando problemas sociales de mi comunidad',
      'Aprendemos a seleccionar un problema social de nuestra comunidad y a formular preguntas de investigación. Sirve para conocer mejor nuestra realidad y proponer soluciones fundamentadas.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos imágenes y situaciones reales de nuestra comunidad y elegimos un problema social que nos llame la atención (basura en las calles, consumo de alcohol, deserción escolar), justificando por qué. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la INVESTIGACIÓN SOCIAL: sus primeros pasos (selección y alcance del problema, formulación de preguntas sobre causas y consecuencias, revisión bibliográfica), para conocer la realidad de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos la delimitación de un problema social de nuestra comunidad con sus preguntas de investigación, y la exponemos al curso. Todos aportamos preguntas y fuentes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí al elegir un problema? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la investigación como compromiso con nuestra comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume interés y compromiso por los problemas de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo seleccionar un problema social y formular preguntas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora la delimitación de un problema social con sus preguntas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mirar mi comunidad con ojos de investigador.',
      'Seleccionamos un problema social y formulamos preguntas.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Diseño de la investigación: enfoque cuantitativo y cualitativo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Diseño de la investigación: enfoque cuantitativo y cualitativo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Diseño de la investigación: enfoque cuantitativo y cualitativo',
      'Estudiamos el diseño de una investigación y la diferencia entre los enfoques cuantitativo y cualitativo. Sirve para elegir los instrumentos adecuados según lo que queremos investigar.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de nuestro problema social elegido y decidimos en grupos si conviene medirlo con números (encuestas) o comprenderlo con palabras (entrevistas), dando razones para cada opción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el DISEÑO DE INVESTIGACIÓN: sus enfoques (cuantitativo, deductivo y numérico; cualitativo, inductivo y explicativo), la población y muestra y los instrumentos de recolección, para planificar un estudio pertinente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos el diseño de nuestra investigación indicando enfoque, población, muestra e instrumentos (cuestionario o guía de entrevista), y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de los enfoques? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el rigor como base de una investigación seria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el rigor y la objetividad en el trabajo investigativo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue el enfoque cuantitativo del cualitativo y sus instrumentos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora el diseño de una investigación con enfoque e instrumentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Elegir el mejor camino para investigar.',
      'Diferenciamos los enfoques cuantitativo y cualitativo.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Recolección, análisis de datos y redacción del informe
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Recolección, análisis de datos y redacción del informe';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Recolección, análisis de datos y redacción del informe',
      'Aprendemos a recolectar y analizar datos y a redactar el informe de una investigación. Sirve para organizar los hallazgos y comunicarlos con claridad a la comunidad.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Aplicamos en grupos un instrumento sencillo (una breve encuesta o entrevista) a compañeros del colegio sobre nuestro problema social y reunimos los datos obtenidos en una tabla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el TRATAMIENTO DE DATOS: sus fases (recolección de información, análisis para identificar patrones y tendencias, redacción del informe y presentación de resultados), para comunicar hallazgos con claridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un informe breve con la tabla de datos, los patrones identificados y las conclusiones, y lo presentamos al curso. Cada integrante redacta una sección. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí al analizar datos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la honestidad en el manejo de la información. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume honestidad y responsabilidad en el manejo de la información.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo recolectar, analizar datos y redactar un informe.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un informe con datos, patrones y conclusiones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De los datos a los hallazgos.',
      'Recolectamos, analizamos datos y redactamos el informe.',
      'productiva',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los proyectos con impacto social en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Los proyectos con impacto social en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Los proyectos con impacto social en la comunidad',
      'Estudiamos los proyectos educativos con impacto social, ambiental y tecnológico. Sirve para poner nuestros conocimientos al servicio de la comunidad y aprender liderazgo y trabajo en equipo.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una necesidad concreta de nuestro entorno (una plaza descuidada, la basura acumulada) y dialogamos sobre qué proyecto podríamos realizar para mejorarla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PROYECTOS CON IMPACTO SOCIAL: sus tipos (ambientales como limpieza y reciclaje, sociales como voluntariado, tecnológicos como aplicaciones útiles) y sus beneficios, para transformar la realidad de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos la idea de un proyecto de impacto para nuestra comunidad, con su necesidad y sus beneficiarios, y la exponemos al curso. Todos aportamos propuestas y roles. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre los proyectos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los proyectos como forma de servir y cuidar el entorno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el trabajo en equipo al servicio de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los tipos de proyectos con impacto social.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora la idea de un proyecto de impacto para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Proyectos que transforman la comunidad.',
      'Conocemos proyectos sociales, ambientales y tecnológicos.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Esquema para la elaboración de un proyecto comunitario
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Esquema para la elaboración de un proyecto comunitario';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Esquema para la elaboración de un proyecto comunitario',
      'Aprendemos a estructurar un proyecto comunitario con sus objetivos, actividades, recursos y evaluación. Sirve para planificar y ejecutar acciones concretas que respondan a necesidades reales.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la idea de proyecto elegida y definimos en grupos su título, justificación y objetivos (general y específicos), asegurándonos de que sean claros y medibles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ESQUEMA DE PROYECTO: sus fases (identificación y justificación, análisis con FODA, diseño con actividades, recursos y cronograma, implementación y evaluación), para planificar y ejecutar acciones concretas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos el esquema completo de nuestro proyecto comunitario con objetivos, actividades, recursos y cronograma, y lo presentamos al curso. Cada integrante desarrolla una parte. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí a planificar? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la planificación como base de todo proyecto exitoso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume responsabilidad y orden en la planificación de proyectos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las fases del esquema de un proyecto comunitario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora el esquema completo de un proyecto comunitario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del sueño al proyecto bien planificado.',
      'Estructuramos un proyecto comunitario paso a paso.',
      'productiva',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Protagonismo de la mujer en la historia: de la prehistoria a la Edad Media
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Protagonismo de la mujer en la historia: de la prehistoria a la Edad Media';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Protagonismo de la mujer en la historia: de la prehistoria a la Edad Media',
      'Estudiamos el papel de la mujer desde la prehistoria hasta la Edad Media y cómo fue cambiando su valoración social. Sirve para comprender las raíces históricas de la desigualdad de género.',
      3, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del poema A la mujer trabajadora y dialogamos sobre qué debemos valorar de las mujeres y qué roles han cumplido en distintas épocas de la historia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el PROTAGONISMO HISTÓRICO DE LA MUJER: su rol en la prehistoria (trabajo compartido para la supervivencia), la Antigüedad (vista como propiedad) y la Edad Media (marginación y conventos), para entender la desigualdad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un friso histórico ilustrado sobre el rol de la mujer en la prehistoria, la Antigüedad y la Edad Media, y lo exponemos al curso. Todos aportamos imágenes y textos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la mujer en la historia? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el aporte histórico de las mujeres. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el aporte histórico de las mujeres a la sociedad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el rol de la mujer desde la prehistoria a la Edad Media.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un friso histórico sobre el rol de la mujer.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La mujer en el largo camino de la historia.',
      'Recorremos el rol de la mujer en las primeras épocas.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La evolución histórica de la mujer: de la Edad Moderna al siglo XXI
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='La evolución histórica de la mujer: de la Edad Moderna al siglo XXI';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'La evolución histórica de la mujer: de la Edad Moderna al siglo XXI',
      'Analizamos la evolución del papel de la mujer desde la Edad Moderna hasta el siglo XXI y las conquistas alcanzadas. Sirve para reconocer los avances y los desafíos pendientes en la igualdad de género.',
      4, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de un contraste concreto (una mujer de los años 50 y una del siglo XXI) y dialogamos sobre qué cambios en educación, trabajo y autonomía reconocemos entre ambas épocas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la EVOLUCIÓN DE LA MUJER: sus etapas (Edad Moderna, siglo XIX con los primeros movimientos, siglo XX con el voto y la universidad, siglo XXI) y sus conquistas, para valorar avances y desafíos pendientes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en parejas una conquista de los derechos de la mujer (voto, educación, trabajo) y elaboramos una línea del tiempo digital que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de esta evolución? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el compromiso con la igualdad de género. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el compromiso con la igualdad de derechos entre mujeres y varones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la evolución de la mujer de la Edad Moderna al siglo XXI.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una línea del tiempo sobre las conquistas de la mujer.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conquistas que abrieron nuevos caminos.',
      'Seguimos la evolución de la mujer hasta el siglo XXI.',
      'investigativa',6,'tecnológicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El aporte de las mujeres a la igualdad en América Latina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='El aporte de las mujeres a la igualdad en América Latina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'El aporte de las mujeres a la igualdad en América Latina',
      'Estudiamos el impacto de las mujeres latinoaméricanas en la lucha por la igualdad de género en la política, la educación y la cultura. Sirve para reconocer el protagonismo femenino en la construcción de sociedades justas.',
      1, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de un logro concreto de las mujeres en Bolivia (el acceso al voto, la participación política, el liderazgo comunitario) y dialogamos sobre su importancia para nuestra sociedad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el APORTE FEMENINO A LA IGUALDAD: sus ámbitos (participación política, lucha contra la violencia, educación, empoderamiento económico, ciencia, arte y ambiente) y sus hitos, para reconocer el protagonismo de la mujer. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un panel sobre mujeres latinoaméricanas destacadas y sus aportes a la igualdad, y lo exponemos ante la comunidad educativa. Todos investigamos una figura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del aporte de las mujeres? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el protagonismo femenino en la igualdad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el protagonismo de las mujeres en la lucha por la igualdad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los ámbitos y hitos del aporte femenino a la igualdad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un panel sobre mujeres latinoaméricanas y sus aportes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mujeres que abren caminos de igualdad.',
      'Reconocemos el aporte de las mujeres latinoaméricanas.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Mujeres bolivianas que marcaron la historia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Mujeres bolivianas que marcaron la historia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Mujeres bolivianas que marcaron la historia',
      'Conocemos a mujeres bolivianas como Bartolina Sisa, Gregoria Apaza, Juana Azurduy y Adela Zamudio, y su legado. Sirve para fortalecer nuestra identidad y valorar el protagonismo femenino en la historia nacional.',
      2, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la figura de Juana Azurduy de Padilla, comandante de las guerrillas en Chuquisaca, y comentamos qué valores de coraje y compromiso reconocemos en su lucha. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las MUJERES BOLIVIANAS EJEMPLARES: sus legados (Bartolina Sisa, Gregoria Apaza nombrada Virreina de Huarina, Juana Azurduy comandante guerrillera y Adela Zamudio poetisa e impulsora de derechos), para fortalecer la identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una galería biográfica de mujeres bolivianas destacadas con sus aportes, y la montamos en el aula. Cada integrante investiga y presenta una figura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estas mujeres? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos a las mujeres bolivianas como ejemplo e identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el legado de las mujeres bolivianas como parte de su identidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica a mujeres bolivianas históricas y sus aportes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una galería biográfica de mujeres bolivianas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Heroínas y lideresas de nuestra tierra.',
      'Rescatamos la memoria de mujeres bolivianas ejemplares.',
      'cultural',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Despatriarcalización y prevención de la violencia de género
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Despatriarcalización y prevención de la violencia de género';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Despatriarcalización y prevención de la violencia de género',
      'Analizamos la despatriarcalización y la prevención de la violencia de género como retos para una sociedad más justa. Sirve para construir relaciones de igualdad y una comunidad libre de violencia.',
      3, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de una situación cotidiana de nuestro entorno donde se reproducen roles desiguales (tareas del hogar, expresiones machistas) y dialogamos sobre cómo transformarla en relaciones de igualdad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la DESPATRIARCALIZACIÓN: su sentido (cuestionar las estructuras que sostienen la desigualdad) y la prevención de la violencia de género (sensibilización, educación, apoyo a víctimas, Ley 348), para una sociedad justa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una campaña de sensibilización contra la violencia de género para nuestra unidad educativa (afiches, lemas, mensajes) y la difundimos. Todos aportamos un mensaje. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la despatriarcalización? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el rechazo a toda forma de violencia de género. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el respeto y la igualdad en sus relaciones cotidianas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la despatriarcalización y la prevención de la violencia de género.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una campaña de sensibilización contra la violencia de género.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hacia una comunidad libre de violencia.',
      'Comprendemos la despatriarcalización y prevenimos la violencia.',
      'integrada',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Temas de interés social: adicciones, feminicidio y medio ambiente
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='6°' AND trimestre=3
      AND titulo='Temas de interés social: adicciones, feminicidio y medio ambiente';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','6°',3,
      'Temas de interés social: adicciones, feminicidio y medio ambiente',
      'Investigamos problemas sociales que afectan a nuestras comunidades como el alcoholismo, la drogadicción, el feminicidio y el cambio climático. Sirve para asumir un compromiso crítico y proponer soluciones desde la investigación.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos imágenes y noticias de nuestra comunidad y analizamos en grupos cuál es el problema social más notorio (alcoholismo, drogadicción, feminicidio, contaminación) y sus causas y consecuencias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los TEMAS DE INTERÉS SOCIAL: sus expresiones (alcoholismo, drogadicción, feminicidio como violencia extrema de género y el cambio climático) con sus causas y prevención, para asumir un compromiso crítico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Diseñamos en grupos una investigación sobre un problema social de la comunidad y elaboramos un artículo científico breve con datos y propuestas, presentándolo a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos problemas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el compromiso de transformar nuestra realidad social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume un compromiso crítico frente a los problemas sociales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las causas y la prevención de los principales problemas sociales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un artículo científico breve sobre un problema social.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Investigar para transformar nuestra realidad.',
      'Analizamos problemas sociales y proponemos soluciones.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
