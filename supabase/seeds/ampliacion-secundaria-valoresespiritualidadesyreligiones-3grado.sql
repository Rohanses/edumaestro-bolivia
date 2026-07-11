-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Valores, Espiritualidades y Religiones · 3° · T1/T2/T3 (+36 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Valores, Espiritualidades y Religiones, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Signos y símbolos religioso-culturales de nuestro país
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Signos y símbolos religioso-culturales de nuestro país';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Signos y símbolos religioso-culturales de nuestro país',
      'Distinguimos qué es un signo y qué es un símbolo, y exploramos los signos y símbolos religiosos y culturales de Bolivia. Sirve para comprender cómo los símbolos construyen identidad comunitaria y para respetar la diversidad espiritual.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la dinámica «Exploración de símbolos»: observamos imágenes traídas de casa (la cruz de la parroquia, la Chakana, el ekeko de la Alasita) y decimos qué representa cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos SIGNO Y SÍMBOLO: el signo señala algo concreto (un semáforo) y el símbolo, por convención cultural, encierra ideas y creencias; los usamos para leer nuestra cultura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un crucigrama y una ficha visual con los símbolos estudiados, y los socializamos con el curso para difundir su significado en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí sobre los signos y símbolos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los símbolos como puentes de identidad y respeto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta los símbolos religiosos y culturales propios y ajenos como parte de la identidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue entre signo y símbolo y su significado en el contexto boliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un crucigrama y una ficha visual con los símbolos estudiados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Detrás de cada símbolo late una historia.',
      'Descubrimos el significado de los signos y símbolos que nos rodean.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Chakana, símbolo de la cosmovisión andina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='La Chakana, símbolo de la cosmovisión andina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'La Chakana, símbolo de la cosmovisión andina',
      'Estudiamos la Chakana o «Chaka Hanan» como símbolo de la cosmovisión andina ligado a la Cruz del Sur y a la dualidad del cosmos. Sirve para comprender la relación armónica entre el ser humano, la naturaleza y el mundo espiritual.',
      2, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos una Chakana dibujada en el pizarrón y, partiendo del 3 de mayo (Día de la Chakana), identificamos sus cuatro partes (lo masculino, lo femenino, lo celestial, lo terrenal). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la CHAKANA: su forma escalonada, la dualidad de su centro, sus cuatro puntas del Tahuantinsuyo y su vínculo con la Cruz del Sur; nos ayuda a vivir en armonía con la Pachamama. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en parejas una Chakana con cartón o barro rotulando el significado de cada peldaño, y la exponemos explicando su mensaje de equilibrio con la Madre Tierra. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí sobre la Chakana? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la Chakana como símbolo de la unidad entre el cosmos y la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la Chakana como expresión de la cosmovisión y la identidad andina.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el significado de la Chakana y su relación con la Cruz del Sur.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye una Chakana rotulando el significado de sus partes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Chakana, puente que conecta cielo y tierra.',
      'Leemos la Chakana como mapa de la armonía andina.',
      'cultural',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Calendario cósmico agrícola andino
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Calendario cósmico agrícola andino';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Calendario cósmico agrícola andino',
      'Recorremos el calendario cósmico agrícola andino y sus festividades ligadas a los ciclos de la tierra. Sirve para reconocer cómo nuestras comunidades organizan el año en función de la siembra, la cosecha y el agradecimiento a la Pachamama.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del calendario de nuestra comunidad, ubicamos en una rueda del año fiestas reales (Inti Raymi el 21 de junio, la Wilancha de agosto, la Anata del carnaval, Todos Santos). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el CALENDARIO CÓSMICO AGRÍCOLA: el Machaq Mara, la ofrenda de la Wilancha, el mastʼaku de Todos Santos y el solsticio de diciembre; ordena la vida agrícola y espiritual del ayllu. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un calendario circular con hojas, semillas y dibujos, señalando cada festividad y su sentido, y lo colocamos en el aula para toda la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí del calendario agrícola? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el calendario como vínculo sagrado con la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el respeto por los ciclos de la Madre Tierra y las festividades comunitarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las festividades del calendario cósmico agrícola y su significado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un calendario circular con las festividades del ciclo agrícola.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El año camina al ritmo de la Madre Tierra.',
      'Seguimos las fiestas que marcan el ciclo agrícola andino.',
      'cultural',6,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Calendario litúrgico y símbolos religiosos cristianos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Calendario litúrgico y símbolos religiosos cristianos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Calendario litúrgico y símbolos religiosos cristianos',
      'Analizamos el año litúrgico cristiano (Adviento, Navidad, Cuaresma, Pascua) y los símbolos religiosos que expresan la fe. Sirve para comprender cómo cada religión organiza su tiempo sagrado y para dialogar con respeto interreligioso.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de fiestas que vivimos en nuestro barrio (la Navidad, el martes de chʼalla, la Semana Santa), buscamos en internet las etapas del año litúrgico y las ordenamos en una línea de tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el AÑO LITÚRGICO: el Adviento, la Navidad, la Cuaresma de 40 días, la Semana Santa y la Pascua; los símbolos religiosos expresan la fe y transmiten valores a los creyentes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un texto interactivo digital que compare el calendario andino y el año litúrgico, y lo compartimos con el curso para valorar ambas tradiciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí del año litúrgico? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los calendarios religiosos como memorias vivas de la fe. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las expresiones religiosas cristianas y de otras tradiciones de fe.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las etapas del año litúrgico y los símbolos religiosos cristianos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un texto interactivo que compara el calendario andino y el litúrgico.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada tiempo litúrgico guarda una memoria de fe.',
      'Recorremos el año litúrgico y sus símbolos religiosos.',
      'investigativa',6,'tecnológicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Símbolos culturales y patrios de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Símbolos culturales y patrios de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Símbolos culturales y patrios de Bolivia',
      'Diferenciamos los símbolos culturales de los símbolos patrios reconocidos por la Constitución (bandera tricolor, wiphala, escudo, kantuta, patujú). Sirve para fortalecer la identidad plurinacional y el sentido de pertenencia a nuestro país.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de un acto cívico de la unidad educativa: observamos la bandera tricolor y la wiphala e identificamos qué símbolos patrios y culturales (la kantuta, el patujú) reconocemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos SÍMBOLOS CULTURALES Y PATRIOS: los culturales transmiten valores y tradiciones; los patrios (Art. 6 de la CPE) representan al Estado y promueven la unidad y el orgullo nacional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mural creativo con los símbolos patrios y un símbolo cultural de nuestra región, explicando los valores que rescatan ante la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí sobre los símbolos patrios? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los símbolos como expresión de nuestra identidad plurinacional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume orgullo e identidad hacia los símbolos culturales y patrios del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los símbolos culturales de los símbolos patrios establecidos en la CPE.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural con los símbolos patrios y culturales de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los símbolos que nos hacen un solo pueblo.',
      'Reconocemos los símbolos culturales y patrios que nos identifican.',
      'creativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Espiritualidad y religiosidad en tierras altas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Espiritualidad y religiosidad en tierras altas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Espiritualidad y religiosidad en tierras altas',
      'Diferenciamos espiritualidad y religiosidad y estudiamos su vivencia en las tierras altas a través de ritos como la mesa andina, la chʼalla, el ritual de la coca e Inti Raymi. Sirve para valorar la conexión de los pueblos con lo sagrado y la Madre Tierra.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la dinámica «Tejiendo historias de fe»: con un ovillo de lana cada estudiante comparte una experiencia de cómo ora o agradece (la chʼalla en la casa nueva, el acullico de la coca). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos ESPIRITUALIDAD Y RELIGIOSIDAD: la espiritualidad es la conexión con algo mayor y la religiosidad la organiza en ritos; en tierras altas se expresan en la mesa andina, la chʼalla e Inti Raymi. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una infografía con hojas y semillas sobre los ritos de las tierras altas, y describimos cada uno según las prácticas de nuestro contexto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la espiritualidad andina? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los ritos como actos de reciprocidad con lo sagrado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las prácticas espirituales y rituales de los pueblos de tierras altas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue espiritualidad de religiosidad y reconoce los ritos de tierras altas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía que describe los ritos de las tierras altas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La espiritualidad late en cada rito de los Andes.',
      'Vivenciamos la espiritualidad de las tierras altas y sus ritos.',
      'cultural',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Espiritualidad y religiosidad en tierras bajas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Espiritualidad y religiosidad en tierras bajas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Espiritualidad y religiosidad en tierras bajas',
      'Exploramos la espiritualidad de las tierras bajas y sus espacios rituales guaraníes: rito-asambleario, rito-festivo y rito-chamánico, junto al Arete Guasu. Sirve para reconocer la conexión de los pueblos amazónicos y chaqueños con la naturaleza y los ancestros.',
      3, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del Arete Guasu de las comunidades guaraníes, investigamos y representamos con máscaras de papel la danza que escenifica la lucha entre el tigre (el guaraní) y el toro (el invasor). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los ESPACIOS RITUALES GUARANÍES: el rito-asambleario que sana el espíritu comunal, el rito-festivo del «Iya Abuelo» y el rito-chamánico del «Gran Fumar» que restaura el equilibrio cósmico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un afiche ilustrado sobre los tres espacios rituales y el Arete Guasu, y lo exponemos valorando la sabiduría espiritual de los pueblos de tierras bajas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la espiritualidad guaraní? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los ritos de tierras bajas como conexión con la naturaleza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la espiritualidad de los pueblos de tierras bajas y su relación con la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los espacios rituales guaraníes y el sentido del Arete Guasu.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche sobre los espacios rituales de las tierras bajas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'En la selva, cada rito reencuentra a los ancestros.',
      'Conocemos la espiritualidad guaraní y sus espacios sagrados.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Creencias, deidades y mitología de los pueblos indígenas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Creencias, deidades y mitología de los pueblos indígenas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Creencias, deidades y mitología de los pueblos indígenas',
      'Estudiamos la mitología, creencias y deidades de los pueblos quechua, aymara, guaraní y moxeño (Pachamama, Inti, Tupã, Ñamandú, Eeech). Sirve para conocer la riqueza espiritual de las naciones indígenas y su cosmovisión sobre el origen del mundo.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del mito del lago Titicaca y de la Tierra sin Mal guaraní, investigamos en grupos las deidades de un pueblo (Pachamama, Inti, Tupã, Eeech) y contamos su historia al curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos MITOLOGÍA Y DEIDADES: los quechuas veneran a Inti y Mama Killa, los aymaras a los Achachilas e Illapa, los guaraníes a Tupã y Ñamandú, los moxeños a Eeech; expresan su cosmovisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una presentación digital o un fichero de deidades por pueblo, y lo socializamos para valorar la diversidad espiritual de las naciones indígenas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de los mitos y deidades? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la mitología como memoria espiritual de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las creencias, mitos y deidades de las naciones y pueblos indígenas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las deidades y mitos de los pueblos quechua, aymara, guaraní y moxeño.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un fichero o presentación de las deidades por pueblo indígena.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada pueblo guarda su relato sagrado del origen.',
      'Recorremos los mitos y deidades de los pueblos indígenas.',
      'investigativa',6,'tecnológicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Diálogo y encuentro espiritual del ser humano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Diálogo y encuentro espiritual del ser humano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Diálogo y encuentro espiritual del ser humano',
      'Reconocemos las formas de diálogo y encuentro espiritual: oración, meditación, contemplación, lectura sagrada y ritos. Sirve para comprender cómo el ser humano busca sentido, paz interior y conexión con lo divino en distintas tradiciones.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de un momento de silencio y contemplación en el patio o cerca de un árbol, compartimos qué prácticas de diálogo espiritual conocemos (la oración, la lectura sagrada, la meditación). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el DIÁLOGO ESPIRITUAL: la oración personal, la meditación introspectiva, la contemplación de la naturaleza, la lectura sagrada y los ritos; nos dan autoconciencia, paz interior y sentido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas una infografía sobre las formas de encuentro espiritual y describimos los ritos de nuestro contexto, compartiéndola con la comunidad del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí del diálogo espiritual? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el encuentro espiritual como camino hacia la paz interior. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud reflexiva y respetuosa ante las prácticas de diálogo espiritual.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las distintas formas de diálogo y encuentro espiritual del ser humano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía sobre las formas de encuentro espiritual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El espíritu se nutre en el silencio y el encuentro.',
      'Descubrimos las formas del diálogo espiritual del ser humano.',
      'integrada',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Concepción del ser humano desde las NyPIOCs: biocentrismo y antropocentrismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Concepción del ser humano desde las NyPIOCs: biocentrismo y antropocentrismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Concepción del ser humano desde las NyPIOCs: biocentrismo y antropocentrismo',
      'Analizamos la concepción biocéntrica de las NyPIOCs (Jaqʼi - Runa) frente a la visión antropocéntrica cristiana, y las cosmovisiones andina, amazónica y chaqueña. Sirve para reflexionar sobre el lugar del ser humano en la naturaleza y la comunidad.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la frase «en Bolivia nuestra fuerza radica en la unidad de nuestra diversidad» y de la ceremonia aymara del jaqichasiña para debatir qué significa ser «jaqi» o «runa» completo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos BIOCENTRISMO Y ANTROPOCENTRISMO: el biocentrismo da igual valor a toda forma de vida (suma qamaña, ñandereko), el antropocentrismo cristiano sitúa al ser humano en el centro de la creación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una infografía comparativa entre la concepción biocéntrica y la antropocéntrica del ser humano, y la exponemos ante el curso para dialogar sobre el cuidado de la naturaleza. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de estas concepciones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos al ser humano como parte de la comunidad de la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la interdependencia entre el ser humano, la comunidad y la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la concepción biocéntrica de las NyPIOCs y la antropocéntrica cristiana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía comparativa de las concepciones del ser humano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'¿El ser humano dueño o parte de la vida?',
      'Contrastamos el biocentrismo y el antropocentrismo del ser humano.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Lugares sagrados: Uywiri, Ajayus y Jichi
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Lugares sagrados: Uywiri, Ajayus y Jichi';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Lugares sagrados: Uywiri, Ajayus y Jichi',
      'Conocemos los lugares y seres sagrados de las culturas andina y guaraní: el Uywiri protector del ganado, el Ajayu como espíritu vital y el Jichi guardián del agua. Sirve para comprender la relación de respeto entre las comunidades y su entorno natural.',
      3, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de la lectura «El jichi del río Undumo» y del cuento de Santiago y el venado blanco, dialogamos sobre cómo los Achachilas y el Uywiri protegen a los animales y las aguas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los LUGARES SAGRADOS: el Uywiri, guardián de los animales; el Ajayu, espíritu vital que anima el cuerpo; y el Jichi, protector de ríos y lagunas; expresan un mundo interdependiente y respetuoso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una historieta sobre uno de los lugares sagrados estudiados, ambientada en nuestra región, y la compartimos para promover el respeto a la naturaleza. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de los lugares sagrados? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos a los guardianes espirituales como enseñanza de armonía con la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta a los seres y lugares sagrados como parte del equilibrio con la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica el significado del Uywiri, el Ajayu y el Jichi en la cosmovisión indígena.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una historieta sobre uno de los lugares sagrados estudiados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los guardianes espirituales cuidan la vida.',
      'Reconocemos los seres sagrados que protegen la naturaleza.',
      'creativa',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Principios del ser humano: Munay, Yachay y Llamkʼay
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=1
      AND titulo='Principios del ser humano: Munay, Yachay y Llamkʼay';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',1,
      'Principios del ser humano: Munay, Yachay y Llamkʼay',
      'Estudiamos los tres principios del Tawantinsuyu (Munay, Yachay, Llamkʼay) y los valores solidarios del ayni, la minkʼa y la mita. Sirve para asumir principios sociocomunitarios de amor, sabiduría, trabajo y reciprocidad en la vida diaria.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de una faena de ayni en el aula o el huerto escolar (limpiar, sembrar, ayudarnos por turnos), reconocemos cómo practicamos el trabajo recíproco y la ayuda mutua de la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PRINCIPIOS ANDINOS: Munay (amar desinteresadamente), Yachay (aprender y enseñar) y Llamkʼay (trabajar con entusiasmo), junto al ayni, la minkʼa y la mita; cultivan la reciprocidad comunitaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un lapbook creativo sobre los principios Munay, Yachay y Llamkʼay con ejemplos de nuestra comunidad, y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de estos principios? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el Munay, el Yachay y el Llamkʼay como guía de la vida comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume los principios de amor, sabiduría y trabajo recíproco en la convivencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el significado del Munay, Yachay, Llamkʼay y del ayni.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un lapbook sobre los principios y valores sociocomunitarios andinos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Amar, saber y trabajar por la comunidad.',
      'Vivenciamos los principios y valores sociocomunitarios andinos.',
      'productiva',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Valores y cualidades para el desarrollo integral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Valores y cualidades para el desarrollo integral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Valores y cualidades para el desarrollo integral',
      'Diferenciamos los valores de las cualidades y comprendemos cómo son pilares del desarrollo integral del ser humano. Sirve para reconocer que los valores son cimientos sobre los cuales se construyen las cualidades personales y comunitarias.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del cuento «El Jardín de las Virtudes» y, como el joven Leo, identificamos qué valores y cualidades (valentía, empatía, paciencia) queremos cultivar en nuestro propio jardín interior. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos VALORES Y CUALIDADES: los valores son principios que guían nuestras decisiones (honestidad, respeto, justicia) y las cualidades son rasgos que nacen de ellos (empatía, disciplina); juntos forman la identidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un «jardín de virtudes» personal en cartulina, donde cada planta es un valor o cualidad a fortalecer, y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de valores y cualidades? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los valores como cimiento de nuestras cualidades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el cultivo de los valores como base del crecimiento personal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los valores de las cualidades y su relación en el desarrollo integral.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un jardín de virtudes con valores y cualidades a fortalecer.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los valores son la raíz de lo que somos.',
      'Distinguimos valores y cualidades como base de la persona.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los valores en la práctica cotidiana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Los valores en la práctica cotidiana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Los valores en la práctica cotidiana',
      'Profundizamos en valores como honestidad, respeto, responsabilidad, justicia y solidaridad, y en cualidades como empatía y perseverancia. Sirve para llevar los valores a la práctica en la escuela, la familia y la comunidad.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de situaciones reales del curso (un compañero que dice la verdad, otro que ayuda en la faena), representamos en un juego de roles cómo actúan la honestidad, el respeto y la solidaridad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los VALORES: honestidad, respeto, responsabilidad, justicia, compasión, integridad y lealtad, y las cualidades de empatía, paciencia y perseverancia; nos permiten relacionarnos de manera significativa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un decálogo de valores para la convivencia del curso y lo ponemos en un lugar visible del aula como compromiso comunitario. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí sobre practicar los valores? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos los valores como acciones concretas de cada día. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la práctica de los valores en la convivencia escolar y comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los principales valores y cualidades del ser humano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un decálogo de valores para la convivencia del curso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un valor vale cuando se vive.',
      'Ponemos en práctica los valores en situaciones reales.',
      'ludica',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Maneras del Ser, Saber, Hacer y Decidir
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Maneras del Ser, Saber, Hacer y Decidir';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Maneras del Ser, Saber, Hacer y Decidir',
      'Estudiamos las cuatro dimensiones del desarrollo holístico: maneras del Ser, capacidades del Saber, habilidades del Hacer y la forma del Decidir. Sirve para comprender cómo equilibrar estas dimensiones para una vida plena y al servicio de la comunidad.',
      3, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de una decisión real que enfrentamos (elegir el colegio, ayudar en casa), analizamos cómo intervienen nuestro Ser, Saber, Hacer y Decidir en esa situación concreta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las DIMENSIONES DEL DESARROLLO: el Ser (valores y autoconocimiento), el Saber (conocimiento y pensamiento crítico), el Hacer (aplicación práctica) y el Decidir (juicio ético); las cuatro forman a la persona íntegra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mapa conceptual sobre las cuatro dimensiones con ejemplos de nuestra vida, y lo exponemos al curso para valorar el desarrollo equilibrado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de estas dimensiones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el equilibrio del Ser, Saber, Hacer y Decidir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el equilibrio de las dimensiones del ser para una vida plena.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las maneras del Ser, Saber, Hacer y la forma del Decidir.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapa conceptual de las cuatro dimensiones del desarrollo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ser, saber, hacer y decidir en equilibrio.',
      'Comprendemos las cuatro dimensiones del desarrollo holístico.',
      'integrada',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las dimensiones del desarrollo integral del ser humano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Las dimensiones del desarrollo integral del ser humano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Las dimensiones del desarrollo integral del ser humano',
      'Analizamos las dimensiones del desarrollo integral: física, emocional, cognitiva, social, espiritual, ética, estética y comunicativa. Sirve para comprender que la persona crece de forma armónica cuando estas dimensiones se cultivan de manera equilibrada.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de nuestra propia rutina semanal (deporte, estudio, familia, reflexión), identificamos qué dimensiones cuidamos más y cuáles descuidamos en nuestra vida diaria. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las DIMENSIONES INTEGRALES: física, emocional, cognitiva, social, espiritual, ética, estética y comunicativa; están interrelacionadas y su equilibrio permite una vida plena y armoniosa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas una rúbrica o lista de cotejo digital para autoevaluar nuestro desempeño en cada dimensión, y compartimos conclusiones con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de las dimensiones integrales? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el desarrollo integral como bienestar armonioso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el cuidado equilibrado de todas las dimensiones de su vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las dimensiones del desarrollo integral del ser humano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una rúbrica para autoevaluar sus dimensiones de desarrollo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Crecer entero, no solo por partes.',
      'Reconocemos las dimensiones que integran a la persona.',
      'investigativa',6,'tecnológicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Dimensiones internas y externas: el árbol del desarrollo integral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Dimensiones internas y externas: el árbol del desarrollo integral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Dimensiones internas y externas: el árbol del desarrollo integral',
      'Diferenciamos las dimensiones internas (autoconciencia, valores, salud) de las externas (relaciones, entorno social y natural) del desarrollo integral. Sirve para proponer acciones concretas que nos ayuden a crecer de manera integral y comunitaria.',
      1, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de la actividad «Árbol del desarrollo integral», dibujamos un tronco con nuestro «yo» y ramas con cada dimensión, escribiendo en hojas hábitos reales que practicamos (hacer deporte, meditar, ayudar). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos DIMENSIONES INTERNAS Y EXTERNAS: las internas cultivan la autoconciencia, las habilidades, los valores y la salud; las externas fortalecen las relaciones, el entorno social y el cuidado del entorno natural. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un árbol del desarrollo integral con hojas y frutos de material natural y un decálogo de acciones concretas, y lo compartimos con la comunidad del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de estas dimensiones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos acciones internas y externas para crecer de manera integral. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume compromisos concretos para su desarrollo interno y externo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue las dimensiones internas y externas del desarrollo integral.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un árbol del desarrollo integral con acciones concretas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El árbol crece con raíces y ramas fuertes.',
      'Cultivamos las dimensiones internas y externas de la persona.',
      'creativa',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las inteligencias múltiples
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Las inteligencias múltiples';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Las inteligencias múltiples',
      'Estudiamos la teoría de las inteligencias múltiples de Howard Gardner y sus tipos (lingüística, lógico-matemática, espacial, musical, corporal, interpersonal, intrapersonal, naturalista). Sirve para reconocer nuestras propias fortalezas y valorar las de los demás.',
      2, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de una prueba de autoexploración («¿cuál es nuestro tipo de talento?»), identificamos en qué actividades perdemos la noción del tiempo y reconocemos nuestras inteligencias más desarrolladas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las INTELIGENCIAS MÚLTIPLES de Gardner: lingüística, lógico-matemática, espacial, musical, corporal-kinestésica, interpersonal, intrapersonal y naturalista; cada persona combina varias de manera única. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un test o infografía digital de las inteligencias múltiples con ejemplos de profesiones, y lo compartimos para descubrir los talentos del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de las inteligencias múltiples? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos que cada persona es inteligente a su manera. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la diversidad de inteligencias en sí mismo y en los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los tipos de inteligencias múltiples según Gardner.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un test o infografía sobre las inteligencias múltiples.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'No hay una sola forma de ser inteligente.',
      'Descubrimos las inteligencias múltiples y nuestras fortalezas.',
      'investigativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Dones y talentos para el servicio de la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Dones y talentos para el servicio de la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Dones y talentos para el servicio de la comunidad',
      'Diferenciamos don, talento y habilidad, y reflexionamos sobre cómo ponerlos al servicio de la comunidad. Sirve para reconocer que cada persona tiene un aporte único y que al compartir nuestros talentos enriquecemos a toda la sociedad.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de un logro real que alcanzamos (tocar un instrumento, cocinar, ayudar en la feria), identificamos qué es un don (habilidad innata) y qué es un talento que perfeccionamos con práctica. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos DON, TALENTO Y HABILIDAD: el don es innato, el talento se desarrolla con dedicación y las habilidades se adquieren con la práctica; puestos al servicio de la comunidad enriquecen a la sociedad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un lapbook con tres secciones (mis talentos, mis intereses, cómo sirvo a mi comunidad), y lo presentamos al curso como aporte comunitario. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de mis dones y talentos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos nuestros talentos como servicio a los demás. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la disposición de poner sus talentos al servicio de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue don, talento y habilidad y su aporte a la sociedad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un lapbook con sus talentos e intereses para la comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mis talentos florecen sirviendo a los demás.',
      'Descubrimos nuestros dones y talentos para la comunidad.',
      'productiva',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Descubriendo nuestra vocación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Descubriendo nuestra vocación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Descubriendo nuestra vocación',
      'Reflexionamos sobre la vocación como llamado interno ligado a nuestros talentos, valores e intereses, y recorremos los pasos para descubrirla. Sirve para iniciar un proyecto de vida que dé sentido y aporte al bienestar de la comunidad.',
      4, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de preguntas sobre nuestra vida (qué actividad nos apasiona, dónde nos vemos en diez años), dialogamos con un familiar o profesional que admiramos para conocer su camino vocacional. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la VOCACIÓN: del latín «vocatio» (invitación), es el llamado que une talentos, valores e intereses; sus pasos son el autoconocimiento, explorar fortalezas, experimentar y visualizar el futuro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas una línea del tiempo «Mi Futuro» con los pasos, cursos y metas para desarrollar nuestros talentos, y la compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí sobre mi vocación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la vocación como camino de realización y servicio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el autoconocimiento como base para descubrir su vocación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el concepto de vocación y los pasos para descubrirla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una línea del tiempo con su proyecto vocacional de vida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La vocación es una invitación a servir.',
      'Iniciamos el camino para descubrir nuestra vocación.',
      'integrada',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La sexualidad: concepto y sus dimensiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='La sexualidad: concepto y sus dimensiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'La sexualidad: concepto y sus dimensiones',
      'Comprendemos la sexualidad como aspecto central del ser humano y sus dimensiones física, psicológica, social y espiritual. Sirve para abordar la sexualidad de manera integral, respetuosa y con valores, más allá de lo puramente biológico.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de preguntas cotidianas de la adolescencia (qué es estar enamorado, qué es la sexualidad), recogemos en tarjetas nuestras ideas previas y las contrastamos con la definición de la OMS. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las DIMENSIONES DE LA SEXUALIDAD: la física (anatomía y sentidos), la psicológica (emociones e identidad), la social (roles y vínculos) y la espiritual (proyecto de vida y valores compartidos). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un esquema o presentación digital sobre las dimensiones de la sexualidad y su relación con nuestros valores, y lo socializamos con respeto en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la sexualidad integral? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la sexualidad como parte integral y valiosa del ser humano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud respetuosa e integral frente a la sexualidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el concepto de sexualidad y sus dimensiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un esquema de las dimensiones de la sexualidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La sexualidad abarca todo lo que somos.',
      'Comprendemos la sexualidad y sus cuatro dimensiones.',
      'investigativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Visión de las NyPIOCs sobre el enamoramiento y la sexualidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Visión de las NyPIOCs sobre el enamoramiento y la sexualidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Visión de las NyPIOCs sobre el enamoramiento y la sexualidad',
      'Analizamos cómo las naciones y pueblos indígenas viven el enamoramiento y la sexualidad, con prácticas como el sirwiñacuy aymara y la conexión amazónica con los espíritus. Sirve para valorar la sexualidad desde la vida comunitaria y la cosmovisión propia.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del sirwiñacuy aymara (vivir juntos tras la aprobación familiar), dialogamos con un abuelo o abuela sobre cómo se vivía antes el enamoramiento y el matrimonio en nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la VISIÓN DE LAS NyPIOCs: en la cultura aymara el enamoramiento se ligaba a la vida comunitaria y al sirwiñacuy; en la Amazonía la sexualidad se conecta con los espíritus de la naturaleza y la fertilidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cuadro comparativo entre dos culturas sobre la vivencia de la sexualidad (educación, valores familiares, normas), y lo exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la visión indígena? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la sexualidad como parte de la vida comunitaria y la cosmovisión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las visiones de las NyPIOCs sobre el enamoramiento y la sexualidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica la vivencia de la sexualidad en las culturas andina y amazónica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro comparativo de la sexualidad en dos culturas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El amor también tiene raíces comunitarias.',
      'Conocemos la visión indígena del enamoramiento y la sexualidad.',
      'cultural',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Visión de las religiones sobre el enamoramiento y la sexualidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Visión de las religiones sobre el enamoramiento y la sexualidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Visión de las religiones sobre el enamoramiento y la sexualidad',
      'Comparamos las visiones del islam, el cristianismo, el judaísmo y el budismo sobre el enamoramiento y la sexualidad. Sirve para comprender cómo las religiones ofrecen marcos morales y espirituales, y para promover el diálogo interreligioso con respeto.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de la pregunta de cómo influyen las creencias en las decisiones personales, investigamos en grupos qué enseña una religión (cristianismo, islam, judaísmo, budismo) sobre el matrimonio y la sexualidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la VISIÓN RELIGIOSA: el islam la considera un regalo divino en el matrimonio, el cristianismo un don sagrado de fidelidad, el judaísmo un camino ético según la Torá y el budismo pide moderación y atención plena. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mapa mental digital que represente las perspectivas religiosas sobre la sexualidad, y lo socializamos para dialogar con respeto interreligioso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de las visiones religiosas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el diálogo interreligioso como respeto a la diversidad de fe. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las distintas visiones religiosas sobre la sexualidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue las perspectivas del islam, cristianismo, judaísmo y budismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapa mental de las visiones religiosas sobre la sexualidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada fe ilumina el amor a su manera.',
      'Comparamos las visiones religiosas sobre la sexualidad.',
      'investigativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sexualidad, desarrollo integral y decisiones responsables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=2
      AND titulo='Sexualidad, desarrollo integral y decisiones responsables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',2,
      'Sexualidad, desarrollo integral y decisiones responsables',
      'Analizamos la sexualidad en el desarrollo mental, corporal y espiritual, y las habilidades para tomar decisiones responsables (asertividad, comunicación, pensamiento crítico). Sirve para prevenir relaciones tóxicas y asumir la sexualidad con responsabilidad.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de los cuatro casos de adolescentes del texto (enamoramientos, confusiones de sentimientos), reflexionamos en grupos qué responderíamos a cada uno con respeto y responsabilidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las DECISIONES RESPONSABLES: el desarrollo mental, corporal y espiritual de la sexualidad exige asertividad, comunicación efectiva, resolución de problemas y pensamiento crítico para actuar con integridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un afiche o dramatización sobre relaciones saludables y decisiones responsables, y lo compartimos para prevenir la violencia y las relaciones tóxicas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí sobre decidir responsablemente? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la sexualidad con responsabilidad, respeto y cuidado mutuo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume decisiones responsables y respetuosas en el desarrollo de su sexualidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las habilidades para tomar decisiones responsables sobre la sexualidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche o dramatización sobre relaciones saludables.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Decidir con responsabilidad es cuidarnos.',
      'Aprendemos a tomar decisiones responsables sobre la sexualidad.',
      'integrada',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El valor de las familias para una convivencia armónica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='El valor de las familias para una convivencia armónica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'El valor de las familias para una convivencia armónica',
      'Reflexionamos sobre la familia como primer entorno donde aprendemos valores como el respeto, la empatía y la cooperación. Sirve para comprender que la familia construye las bases de una convivencia armónica y una cultura de paz en la comunidad.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de la lectura «Los monjes del desierto», dialogamos sobre cómo un conflicto pequeño (un ladrillo, un objeto de casa) se resuelve con humildad y diálogo en nuestra propia familia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el VALOR DE LA FAMILIA: es el primer entorno donde se aprenden el respeto, la empatía, la cooperación y la responsabilidad, y donde se desarrollan la comunicación y la resolución de conflictos para la paz. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un sociodrama que represente los valores que viven las familias para una convivencia armónica, y lo presentamos al curso o a los padres de familia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí del valor de la familia? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la familia como base de la convivencia y la cultura de paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora a la familia como base de la convivencia armónica y la paz.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el rol de la familia en la transmisión de valores para la paz.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un sociodrama sobre los valores de la convivencia familiar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La paz empieza en la mesa de la familia.',
      'Descubrimos el valor de la familia para la convivencia armónica.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Valores familiares y socioculturales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Valores familiares y socioculturales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Valores familiares y socioculturales',
      'Distinguimos los tipos de valores: personales, familiares, sociales, éticos y morales, y su transmisión de generación en generación. Sirve para reconocer los valores como cimientos de una sociedad más pacífica, justa y equitativa.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de una entrevista breve a nuestros padres o abuelos sobre los valores que heredaron, identificamos cuáles son personales, familiares y sociales en la historia de nuestra familia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los TIPOS DE VALORES: personales (brújula moral individual), familiares (transmitidos en el hogar), sociales (respeto, igualdad, justicia) y éticos-morales; son cimientos de una sociedad justa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas una carta a nuestro «yo» del futuro describiendo los valores que esperamos conservar, y la compartimos como compromiso personal y comunitario. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de los tipos de valores? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los valores como cimientos de la convivencia social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la transmisión de los valores familiares y socioculturales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los valores personales, familiares, sociales, éticos y morales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una carta a su yo futuro sobre los valores a conservar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los valores son raíces que sostienen a la sociedad.',
      'Clasificamos los valores familiares y socioculturales.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Deberes de los padres y de los hijos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Deberes de los padres y de los hijos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Deberes de los padres y de los hijos',
      'Analizamos el equilibrio de derechos y deberes entre padres e hijos en la familia. Sirve para reconocer las responsabilidades mutuas basadas en el respeto y la comunicación abierta, y para asumir nuestro rol como hijos responsables en el hogar.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de nuestra vida en el hogar (ayudar en las tareas, respetar las normas), hacemos una lista de qué deberes cumplen nuestros padres y qué deberes cumplimos nosotros como hijos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los DEBERES FAMILIARES: los padres brindan un ambiente seguro, afecto, educación y ejemplo; los hijos se esfuerzan en el estudio, ayudan en el hogar, dicen la verdad y respetan las normas de consenso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un tríptico o infograma que difunda los deberes de los padres y los hijos, y lo compartimos con la comunidad educativa y las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de los deberes familiares? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos nuestros deberes como hijos con responsabilidad y respeto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume sus deberes como hijo con responsabilidad y respeto en el hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los deberes de los padres y de los hijos en la familia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un tríptico que difunde los deberes de padres e hijos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Derechos y deberes caminan de la mano.',
      'Reconocemos los deberes de padres e hijos en la familia.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Comunicación asertiva en las relaciones interpersonales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Comunicación asertiva en las relaciones interpersonales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Comunicación asertiva en las relaciones interpersonales',
      'Estudiamos la comunicación asertiva como habilidad para expresar pensamientos y necesidades con claridad y respeto, escuchando y mostrando empatía. Sirve para construir relaciones interpersonales saludables y resolver conflictos de manera pacífica.',
      4, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del ejemplo del partido de fútbol donde un compañero nos insulta, dramatizamos en parejas tres respuestas (impulsiva, callada y asertiva) y descubrimos cuál cuida la relación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la COMUNICACIÓN ASERTIVA: usar un lenguaje claro, escuchar activamente, mostrar empatía, ponerse en el lugar del otro y defender los propios derechos con respeto; construye relaciones saludables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mural con frases asertivas para situaciones cotidianas del aula, y lo colocamos en un lugar visible como guía de convivencia respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la comunicación asertiva? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la comunicación asertiva como base de la convivencia sana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la comunicación asertiva y empática en sus relaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los componentes de la comunicación asertiva.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural con frases asertivas para la convivencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Decir lo que siento sin herir al otro.',
      'Practicamos la comunicación asertiva en las relaciones.',
      'ludica',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Resolución de conflictos y cultura de paz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Resolución de conflictos y cultura de paz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Resolución de conflictos y cultura de paz',
      'Comparamos la comunicación agresiva y la asertiva para resolver conflictos, y reflexionamos sobre la construcción de una cultura de paz. Sirve para transformar los desacuerdos en oportunidades de diálogo, empatía y acuerdos comunitarios.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de un conflicto real del curso (un préstamo no devuelto, un malentendido), analizamos en parejas cómo se resuelve con comunicación agresiva y cómo con comunicación asertiva. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la CULTURA DE PAZ: la comunicación agresiva daña y descalifica, la asertiva expresa lo que sentimos con respeto; el diálogo, la empatía y el consenso transforman el conflicto en acuerdo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un decálogo o historieta sobre la resolución pacífica de conflictos en la escuela, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la cultura de paz? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el diálogo y la empatía como camino hacia la paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el diálogo y la empatía en la resolución pacífica de conflictos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la comunicación agresiva de la asertiva en los conflictos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una historieta sobre la resolución pacífica de conflictos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El conflicto se transforma con diálogo.',
      'Resolvemos conflictos construyendo una cultura de paz.',
      'creativa',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Despatriarcalización: desmontaje del orden jerárquico varón-mujer
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Despatriarcalización: desmontaje del orden jerárquico varón-mujer';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Despatriarcalización: desmontaje del orden jerárquico varón-mujer',
      'Analizamos el patriarcado y el proceso de despatriarcalización para desmontar el orden jerárquico entre varón y mujer. Sirve para reconocer que ambos son igualmente capaces y tienen el mismo valor, impulsando la equidad en el hogar, la escuela y la comunidad.',
      2, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de la dinámica «Rompiendo estereotipos», en grupos escribimos y dibujamos roles tradicionales asignados a hombres y mujeres en nuestra casa y comunidad, y proponemos un plan de acción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la DESPATRIARCALIZACIÓN: es el proceso de eliminar las estructuras patriarcales que subordinan a la mujer; implica reconocer la igualdad de capacidades, derechos y oportunidades entre varón y mujer. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mural colectivo que represente la equidad de género en el hogar, la escuela y el trabajo, y lo exponemos para sensibilizar a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la despatriarcalización? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la equidad entre varón y mujer como camino de justicia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la equidad entre varón y mujer rechazando el orden jerárquico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el patriarcado y el proceso de despatriarcalización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural colectivo sobre la equidad de género.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Desarmar las jerarquías, construir equidad.',
      'Reflexionamos sobre la despatriarcalización y la equidad.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Estereotipos de género y roles con equidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Estereotipos de género y roles con equidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Estereotipos de género y roles con equidad',
      'Identificamos los estereotipos de género y comparamos los roles tradicionales con los roles basados en la equidad. Sirve para desafiar prejuicios y promover la corresponsabilidad y la igualdad de oportunidades en la familia y la sociedad.',
      3, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de ejemplos de películas, series y publicidad que vemos a diario, identificamos en grupos estereotipos de género y los contrastamos con la realidad de nuestras familias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos ESTEREOTIPOS Y EQUIDAD: el estereotipo es una etiqueta simplificada y errónea sobre un grupo; los roles con equidad reparten el trabajo, el cuidado y las decisiones entre todos según sus capacidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una campaña de sensibilización (carteles, videos cortos o dramatizaciones) sobre la equidad de género, y la compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí sobre los estereotipos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la equidad de roles como forma de respeto e igualdad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud crítica frente a los estereotipos de género.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue los roles de género tradicionales de los roles con equidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una campaña de sensibilización sobre la equidad de género.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ni tareas de hombres ni tareas de mujeres.',
      'Desafiamos los estereotipos y proponemos roles con equidad.',
      'creativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Derechos y deberes de mujeres y hombres para una vida plena
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Derechos y deberes de mujeres y hombres para una vida plena';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Derechos y deberes de mujeres y hombres para una vida plena',
      'Estudiamos los derechos y deberes de mujeres y hombres reconocidos en la Declaración Universal y la CPE (educación, salud, igualdad salarial, respeto mutuo). Sirve para comprender que la equidad de género es pilar de una sociedad justa y una vida plena.',
      4, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de escenarios cotidianos de desigualdad (la división de tareas del hogar, los prejuicios laborales), analizamos en grupos si mujeres y hombres tienen las mismas oportunidades en nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos DERECHOS Y DEBERES: los derechos a la educación, la salud, la igualdad salarial, la participación política y una vida sin violencia; los deberes de respeto mutuo, corresponsabilidad y promover la igualdad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un afiche digital o debate sobre los derechos y deberes de mujeres y hombres, y lo compartimos para promover la equidad en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de estos derechos y deberes? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la equidad de género como base de una vida plena. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el respeto de los derechos y deberes de mujeres y hombres.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los derechos y deberes para la equidad de género.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche sobre los derechos y deberes de mujeres y hombres.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Iguales en derechos, iguales en deberes.',
      'Reconocemos los derechos y deberes para la equidad de género.',
      'investigativa',6,'tecnológicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Nociones de ética y moral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Nociones de ética y moral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Nociones de ética y moral',
      'Diferenciamos la ética como reflexión filosófica sobre el comportamiento y la moral como conjunto de normas de la vida cotidiana. Sirve para tomar decisiones conscientes y responsables sobre lo correcto e incorrecto en la comunidad.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del cuento «El pozo secreto», dialogamos sobre por qué el vecino que acaparaba el agua actuaba mal y qué valores de la comunidad restauraron la armonía del pueblo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos ÉTICA Y MORAL: la ética es la rama de la filosofía que reflexiona sobre el comportamiento y busca principios; la moral es el conjunto práctico de normas y costumbres que guían las acciones diarias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un cuadro comparativo entre ética y moral con ejemplos de la escuela, la familia y la comunidad, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la ética y la moral? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la reflexión ética como guía de decisiones responsables. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la reflexión ética para tomar decisiones responsables.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la ética de la moral y sus características.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro comparativo entre ética y moral con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar el bien para actuar con rectitud.',
      'Distinguimos la ética de la moral en la vida cotidiana.',
      'investigativa',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Clasificación de los valores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Clasificación de los valores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Clasificación de los valores',
      'Estudiamos la clasificación de los valores: morales, sociales, personales, culturales, espirituales y ambientales. Sirve para reconocer los distintos tipos de valores que guían nuestras acciones y para aplicarlos en la vida personal y comunitaria.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo de situaciones de nuestra vida (cuidar un parque, ayudar a un vecino, rezar en familia), clasificamos en grupos qué tipo de valor practicamos en cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la CLASIFICACIÓN DE VALORES: morales (honestidad, respeto), sociales (solidaridad, justicia), personales (autoestima, creatividad), culturales (tradición, familia), espirituales (fe, gratitud) y ambientales (sostenibilidad). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mural o mapa conceptual que clasifique los valores con ejemplos de nuestra comunidad, y lo colocamos en el aula como referencia común. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la clasificación de valores? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los distintos tipos de valores como guías de nuestras acciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los distintos tipos de valores en la vida personal y comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica la clasificación de los valores según su aplicación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapa conceptual que clasifica los valores con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchos valores, un solo camino de bien.',
      'Clasificamos los valores según su aplicación en la vida.',
      'integrada',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Transparencia y honradez en el cuidado de los bienes públicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Transparencia y honradez en el cuidado de los bienes públicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Transparencia y honradez en el cuidado de los bienes públicos',
      'Analizamos la transparencia y la honradez en el manejo económico y el cuidado de los bienes públicos según la Ley N° 004 Marcelo Quiroga Santa Cruz. Sirve para comprender la lucha contra la corrupción y el cuidado de lo que pertenece a toda la comunidad.',
      3, 6, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del cuidado de bienes públicos reales que usamos (la escuela, la plaza, la posta de salud), dialogamos sobre qué ocurre cuando alguien usa mal los recursos que son de toda la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos TRANSPARENCIA Y HONRADEZ: la transparencia implica manejar los recursos de manera clara y rendir cuentas; la honradez es actuar con integridad; la Ley N° 004 lucha contra la corrupción y protege el patrimonio del Estado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una infografía digital sobre la Ley N° 004 y el cuidado de los bienes públicos, y la compartimos para promover la transparencia en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de la transparencia y honradez? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la honradez y transparencia en el cuidado del bien común. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la transparencia y la honradez en el cuidado de los bienes comunes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la transparencia, la honradez y el sentido de la Ley N° 004.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía sobre la Ley N° 004 y los bienes públicos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar lo de todos es cuidar el bien común.',
      'Practicamos la transparencia y honradez con los bienes públicos.',
      'investigativa',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Valores que se relacionan con la biodiversidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='3°' AND trimestre=3
      AND titulo='Valores que se relacionan con la biodiversidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','3°',3,
      'Valores que se relacionan con la biodiversidad',
      'Estudiamos los valores para la conservación de la biodiversidad (respeto, responsabilidad, solidaridad, sostenibilidad, cuidado) y la Ley N° 071 de Derechos de la Madre Tierra. Sirve para asumir la protección de la naturaleza como responsabilidad comunitaria.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partiendo del caso de la empresa minera que contaminó ríos y hábitats, analizamos en grupos cómo la falta de valores daña la biodiversidad y qué haríamos como comunidad para protegerla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los VALORES PARA LA BIODIVERSIDAD: respeto, responsabilidad, solidaridad, sostenibilidad, cuidado, equidad e integridad; la Ley N° 071 reconoce a la Madre Tierra como sujeto de derechos que debemos proteger. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cartel creativo con los derechos de la Madre Tierra y nuestras obligaciones para cuidarla, y realizamos una acción concreta en el huerto o entorno escolar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','¿Qué aprendí de los valores para la biodiversidad? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el cuidado de la biodiversidad como deber con la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el respeto y la responsabilidad en el cuidado de la biodiversidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los valores para la conservación y la Ley N° 071.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cartel con los derechos de la Madre Tierra y su cuidado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar la biodiversidad es honrar a la Madre Tierra.',
      'Asumimos los valores que protegen la biodiversidad.',
      'productiva',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
