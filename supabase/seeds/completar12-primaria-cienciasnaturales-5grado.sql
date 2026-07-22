-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Naturales · 5° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 5to año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los pisos ecológicos de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='Los pisos ecológicos de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'Los pisos ecológicos de Bolivia',
      'Reconocimiento de los pisos ecológicos del país y de la adaptación de la flora y la fauna al clima de cada uno.',
      1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre cómo se adaptan las plantas al clima de cada piso ecológico y qué animales habitan en el piso donde vivimos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos los PISOS ECOLÓGICOS como las franjas de territorio que cambian con la altitud: altiplano, valles, yungas y llanos; cada uno tiene su clima, su vegetación y su fauna, y en cada uno se cultivan productos distintos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el perfil ilustrado de los pisos ecológicos de Bolivia con su altitud, su clima y tres especies de flora y fauna de cada uno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de los pisos ecológicos? ¿Cómo se relacionan altura y clima? ¿Para qué sirve conocerlos? ¿Cuál me sorprendió? Valoramos la diversidad natural de nuestro país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora la diversidad natural de Bolivia y cuida las especies de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los pisos ecológicos y la adaptación de la vida a cada uno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Representa los pisos ecológicos con su clima, flora y fauna característicos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un país de muchos climas',
      'Pisos ecológicos, clima, flora y fauna de Bolivia.',
      'investigativa',4,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las cuencas hidrográficas de Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='Las cuencas hidrográficas de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'Las cuencas hidrográficas de Bolivia',
      'Identificación de las tres grandes cuencas del país, sus ríos principales y su relación con la vida de las poblaciones.',
      2, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Construimos una maqueta de relieve con arcilla y vertemos agua para observar hacia dónde escurre y cómo se forman los cauces. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos que una CUENCA es el territorio cuyas aguas desembocan en un mismo río o lago; Bolivia tiene tres: la AMAZÓNICA, la más extensa, la DEL PLATA al sur y la CERRADA o endorreica del altiplano, donde está el lago Titicaca. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el mapa de las cuencas de Bolivia señalando sus ríos principales y las ciudades que dependen de cada una. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de las cuencas? ¿Cómo escurrió el agua en mi maqueta? ¿Para qué sirve conocerlas? ¿En cuál vivo? Comprendemos que el agua conecta territorios. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Cuida las fuentes de agua de su comunidad y evita contaminarlas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende el concepto de cuenca y las tres cuencas hidrográficas de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Ubica en el mapa las cuencas del país y sus ríos principales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Por dónde corre el agua',
      'Cuencas hidrográficas de Bolivia y sus ríos.',
      'investigativa',4,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El ciclo integral del agua
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='El ciclo integral del agua';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'El ciclo integral del agua',
      'Comprensión de las etapas y procesos del ciclo del agua y del papel del sol y las nubes en su funcionamiento.',
      3, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre cómo influye el sol en el ciclo del agua y qué papel desempeñan las nubes, y montamos un modelo con agua, calor y una tapa fría. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos las ETAPAS DEL CICLO DEL AGUA: la EVAPORACIÓN por acción del sol, la CONDENSACIÓN que forma las nubes, la PRECIPITACIÓN como lluvia, granizo o nieve, la INFILTRACIÓN en el suelo y el ESCURRIMIENTO hacia los ríos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el esquema del ciclo integral del agua con sus cinco etapas rotuladas y el registro de lo observado en nuestro modelo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí del ciclo del agua? ¿Cómo lo reproduje? ¿Para qué sirve entenderlo? ¿Qué etapa me costó? Comprendemos que el agua del planeta es siempre la misma. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Observa con rigor y registra sus resultados con honestidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las etapas y procesos del ciclo integral del agua.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Modela y explica el ciclo del agua con sus etapas y transformaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El agua que siempre vuelve',
      'Etapas y procesos del ciclo integral del agua.',
      'investigativa',4,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El saneamiento básico y la reducción de riesgos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='El saneamiento básico y la reducción de riesgos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'El saneamiento básico y la reducción de riesgos',
      'Comprensión del saneamiento básico y de su aporte a la salud y a la reducción de riesgos según el contexto social.',
      4, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre la importancia del agua potable y sobre qué impacto tiene en la salud la falta de instalaciones sanitarias adecuadas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos el SANEAMIENTO BÁSICO como el conjunto de servicios de agua potable, alcantarillado, manejo de residuos y drenaje pluvial; su ausencia provoca enfermedades diarreicas, parasitosis y aumenta el riesgo de inundaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el diagnóstico de saneamiento de nuestra escuela y comunidad, con las carencias detectadas y tres propuestas de mejora. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí del saneamiento? ¿Cómo hice el diagnóstico? ¿Para qué sirve? ¿Qué carencia detecté? Comprendemos que la salud depende también de la infraestructura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Cuida los servicios sanitarios de su escuela y promueve su buen uso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende el saneamiento básico y su aporte a la salud y la reducción de riesgos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Diagnostica las condiciones de saneamiento de su entorno y propone mejoras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Servicios que salvan vidas',
      'Saneamiento básico y su relación con la salud comunitaria.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Normas de actuación en emergencias y evacuación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='Normas de actuación en emergencias y evacuación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'Normas de actuación en emergencias y evacuación',
      'Aplicación de las normas de actuación ante sismos, deslizamientos e incendios, y reconocimiento de la señalética de evacuación.',
      1, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre qué medidas debemos tomar en caso de desastre y qué haríamos concretamente ante un deslizamiento de tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos las NORMAS DE ACTUACIÓN: ante un SISMO agacharse, cubrirse y sujetarse, y evacuar cuando cese; ante un DESLIZAMIENTO alejarse de la pendiente hacia zonas altas y firmes; la SEÑALÉTICA indica con verde las salidas y rutas seguras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el plan de emergencia del curso con su señalética, sus rutas y su punto de encuentro, y ejecutamos un simulacro cronometrado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de las emergencias? ¿Cómo actué en el simulacro? ¿Para qué sirve ensayar? ¿Qué mejoraría? Entendemos que en una emergencia se reacciona como se practicó. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Participa con seriedad en los simulacros y cuida de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los protocolos de actuación en emergencias y la señalética de evacuación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Elabora y ejecuta un plan de evacuación con señalética y punto de encuentro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Saber qué hacer salva vidas',
      'Protocolos de emergencia y señalética de evacuación.',
      'productiva',4,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La energía magnética: construimos una brújula
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='La energía magnética: construimos una brújula';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'La energía magnética: construimos una brújula',
      'Comprensión de la energía magnética mediante la construcción de una brújula y el reconocimiento del campo magnético terrestre.',
      2, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Construimos una brújula casera imantando una aguja con un imán y colocándola sobre un corcho que flota en un plato con agua. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos la ENERGÍA MAGNÉTICA como la que ejercen los imanes al atraer o repeler ciertos metales; la Tierra se comporta como un imán gigante con polo norte y sur magnéticos, y por eso la aguja imantada siempre se orienta en esa dirección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Registramos en un informe el procedimiento de construcción, la orientación obtenida y su comparación con los puntos cardinales conocidos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí del magnetismo? ¿Cómo funcionó mi brújula? ¿Para qué sirve? ¿Qué dificultad tuve? Descubrimos que la Tierra tiene fuerzas invisibles que nos orientan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Construye con cuidado y comparte sus hallazgos con el grupo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la energía magnética y el campo magnético terrestre.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Construye una brújula y explica su funcionamiento mediante el magnetismo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La aguja que busca el norte',
      'Energía magnética y campo magnético terrestre.',
      'investigativa',4,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Métodos de separación de mezclas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=1
      AND titulo='Métodos de separación de mezclas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',1,
      'Métodos de separación de mezclas',
      'Aplicación de los métodos de separación de mezclas homogéneas y heterogéneas según las propiedades de sus componentes.',
      3, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Separamos en el aula tres mezclas preparadas, arena con agua, sal con agua y limaduras con arroz, probando distintos procedimientos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos los MÉTODOS DE SEPARACIÓN: la FILTRACIÓN retiene los sólidos insolubles, la EVAPORACIÓN recupera el soluto disuelto, la DECANTACIÓN separa líquidos de distinta densidad, la IMANTACIÓN extrae los metales y el TAMIZADO separa por tamaño. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos un informe de laboratorio con las tres mezclas, el método aplicado a cada una y la justificación de la elección. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de la separación? ¿Cómo elegí cada método? ¿Para qué sirve? ¿Cuál falló? Comprendemos que conocer las propiedades permite manipular la materia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Trabaja con orden y seguridad en las actividades experimentales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los métodos de separación de mezclas y sus fundamentos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Aplica el método adecuado para separar los componentes de una mezcla.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Separar lo que está junto',
      'Métodos de separación de mezclas.',
      'investigativa',4,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema circulatorio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='El sistema circulatorio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'El sistema circulatorio',
      'Reconocimiento de los órganos del sistema circulatorio, de la función de la sangre y del recorrido que realiza por el cuerpo.',
      1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre cuáles son los órganos principales del sistema circulatorio y cuál es la función de las arterias, y medimos nuestro pulso en reposo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos que el SISTEMA CIRCULATORIO transporta la sangre por todo el cuerpo; el CORAZÓN la impulsa, las ARTERIAS la llevan desde el corazón, las VENAS la traen de regreso y los CAPILARES permiten el intercambio con las células. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos un modelo o lámina del recorrido de la sangre, rotulando los órganos y señalando con colores la sangre oxigenada y la no oxigenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí del sistema circulatorio? ¿Cómo medí mi pulso? ¿Para qué sirve conocerlo? ¿Qué me asombró? Comprendemos que nuestro cuerpo trabaja sin descanso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Cuida su salud y valora el funcionamiento de su propio cuerpo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los órganos y el funcionamiento del sistema circulatorio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Representa el recorrido de la sangre identificando los órganos implicados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El viaje de la sangre',
      'Órganos y funcionamiento del sistema circulatorio.',
      'investigativa',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sistema digestivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='El sistema digestivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'El sistema digestivo',
      'Reconocimiento de los órganos del sistema digestivo y del proceso que transforma los alimentos en nutrientes.',
      2, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre cuáles son los órganos del sistema digestivo y seguimos con un modelo el recorrido de un bocado desde la boca hasta el final. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos el PROCESO DIGESTIVO: en la BOCA los dientes trituran y la saliva inicia la digestión, el ESÓFAGO conduce el alimento, el ESTÓMAGO lo mezcla con jugos gástricos, el INTESTINO DELGADO absorbe los nutrientes y el GRUESO forma los desechos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el esquema del sistema digestivo rotulado, con la función de cada órgano y el tiempo aproximado que el alimento permanece en él. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de la digestión? ¿Cómo seguí el recorrido? ¿Para qué sirve conocerla? ¿Qué me sorprendió? Comprendemos cómo el alimento se vuelve parte de nosotros. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Come con calma y cuida sus hábitos alimentarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los órganos y el proceso del sistema digestivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Representa el sistema digestivo explicando la función de cada órgano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El camino del alimento',
      'Órganos y proceso de la digestión.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Dieta equilibrada y clasificación de los alimentos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='Dieta equilibrada y clasificación de los alimentos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'Dieta equilibrada y clasificación de los alimentos',
      'Clasificación de los alimentos según su función nutritiva y elaboración de dietas equilibradas con productos del contexto.',
      3, 4, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Analizamos la pirámide alimentaria del texto y clasificamos en ella los alimentos que consumimos habitualmente en el recreo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos la CLASIFICACIÓN DE LOS ALIMENTOS: los ENERGÉTICOS aportan calorías como los cereales y las grasas, los CONSTRUCTORES forman tejidos como las carnes y legumbres, y los REGULADORES aportan vitaminas y minerales como frutas y verduras; una DIETA EQUILIBRADA combina los tres. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el menú semanal equilibrado del curso con productos de nuestra región y calculamos su proporción de los tres grupos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de la dieta equilibrada? ¿Cómo clasifiqué mis alimentos? ¿Para qué sirve equilibrarla? ¿Qué cambiaré? Descubrimos que alimentarse bien es una decisión diaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Elige alimentos saludables y valora los productos de su región.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la clasificación de los alimentos y los principios de la dieta equilibrada.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Elabora menús equilibrados con alimentos de su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comer bien para crecer bien',
      'Clasificación de los alimentos y dieta equilibrada.',
      'productiva',4,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La higiene de los alimentos y la salud digestiva
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='La higiene de los alimentos y la salud digestiva';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'La higiene de los alimentos y la salud digestiva',
      'Aplicación de las prácticas de higiene en el manejo de los alimentos para prevenir enfermedades digestivas.',
      4, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Observamos con lupa las manos antes y después del lavado y comentamos qué microorganismos podrían pasar a los alimentos que tocamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos las PRÁCTICAS DE HIGIENE ALIMENTARIA: lavarse las manos, lavar frutas y verduras, cocinar bien las carnes, separar alimentos crudos de cocidos y conservar en frío; su incumplimiento causa diarreas, parasitosis e intoxicaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el protocolo de higiene del quiosco o comedor escolar y lo presentamos a quienes preparan los alimentos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de la higiene alimentaria? ¿Cómo la comprobé? ¿Para qué sirve? ¿Qué hábito cambiaré? Comprendemos que prevenir es más fácil que curar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Practica hábitos de higiene con constancia y los promueve entre sus pares.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las prácticas de higiene alimentaria y las enfermedades que previenen.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Elabora y difunde protocolos de higiene en el manejo de alimentos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Manos limpias, alimentos seguros',
      'Higiene alimentaria y prevención de enfermedades digestivas.',
      'investigativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Medicina natural y medicina convencional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='Medicina natural y medicina convencional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'Medicina natural y medicina convencional',
      'Valoración de la medicina natural de los pueblos y de la medicina convencional como saberes complementarios en la salud.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre cómo se transmiten los conocimientos de la medicina natural en las comunidades y qué dolencias se tratan con ella. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos que la MEDICINA NATURAL emplea plantas y saberes transmitidos de generación en generación por médicos tradicionales, y la CONVENCIONAL se basa en la investigación científica; el Estado boliviano reconoce ambas y promueve su articulación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos un cuadro comparativo de ambas medicinas con sus fortalezas, sus límites y tres casos en que se complementan. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de estas medicinas? ¿Cómo se complementan? ¿Para qué sirve valorar ambas? ¿Qué supe de mi comunidad? Comprendemos que el saber no tiene una sola fuente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Respeta los saberes médicos de su comunidad y consulta responsablemente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la medicina natural y la convencional como saberes complementarios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Compara ambas medicinas e identifica casos de complementariedad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos saberes que se complementan',
      'Medicina natural y convencional en la salud comunitaria.',
      'cultural',4,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las plantas medicinales de nuestra comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='Las plantas medicinales de nuestra comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'Las plantas medicinales de nuestra comunidad',
      'Reconocimiento de las plantas medicinales del contexto, sus usos tradicionales y las precauciones en su empleo.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Consultamos con nuestras familias y personas mayores qué plantas se usan en la comunidad para las dolencias comunes y cómo se preparan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos que las PLANTAS MEDICINALES contienen principios activos que alivian dolencias; en Bolivia se usan la manzanilla, el eucalipto, la wira wira, la coca y la muña; su uso requiere conocer la dosis, ya que en exceso pueden dañar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el herbario medicinal del curso con diez plantas de la región, su nombre local, su uso tradicional y sus precauciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de las plantas medicinales? ¿Cómo obtuve la información? ¿Para qué sirven las precauciones? ¿Qué planta desconocía? Valoramos el saber de nuestros mayores. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora los saberes de las personas mayores de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los usos y precauciones de las plantas medicinales del contexto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Elabora un herbario medicinal documentando saberes de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La farmacia de la comunidad',
      'Plantas medicinales del contexto y sus usos.',
      'investigativa',4,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El cuidado del corazón y la actividad física
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=2
      AND titulo='El cuidado del corazón y la actividad física';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',2,
      'El cuidado del corazón y la actividad física',
      'Comprensión de los efectos de la actividad física sobre el sistema circulatorio y de los hábitos que cuidan el corazón.',
      3, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Medimos nuestro pulso en reposo, tras un minuto de ejercicio y tras recuperarnos, y registramos los tres valores en una tabla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos que el CORAZÓN es un músculo que se fortalece con el ejercicio regular; la actividad física mejora la circulación, baja la presión y reduce el riesgo de enfermedades, mientras el sedentarismo, el tabaco y el exceso de grasas lo dañan. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el gráfico de nuestras mediciones de pulso y el plan de actividad física semanal del curso con metas alcanzables. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí del cuidado del corazón? ¿Cómo cambió mi pulso? ¿Para qué sirve el ejercicio? ¿Qué meta me pongo? Comprendemos que la salud se construye con hábitos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Practica actividad física con regularidad y cuida su salud.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los efectos de la actividad física sobre el sistema circulatorio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Registra e interpreta mediciones de pulso y planifica su actividad física.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un corazón que se ejercita',
      'Actividad física y salud cardiovascular.',
      'investigativa',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El bosque en equilibrio con la biodiversidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='El bosque en equilibrio con la biodiversidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'El bosque en equilibrio con la biodiversidad',
      'Comprensión del equilibrio ecológico del bosque y de las relaciones que sostienen la vida de las especies que lo habitan.',
      1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Reflexionamos sobre la importancia de mantener el equilibrio ecológico del bosque para la supervivencia de las especies que lo habitan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos el EQUILIBRIO ECOLÓGICO como el estado en que las poblaciones de un ecosistema se mantienen estables gracias a las relaciones entre productores, consumidores y descomponedores; la pérdida de una especie afecta a toda la cadena. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos la red trófica de un bosque boliviano y simulamos qué ocurre al retirar una especie, registrando los efectos en cadena. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí del equilibrio? ¿Cómo se propagó el efecto? ¿Para qué sirve la biodiversidad? ¿Qué me preocupó? Comprendemos que ninguna especie sobra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Protege las especies de su entorno y evita dañar los ecosistemas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende el equilibrio ecológico y las relaciones tróficas del bosque.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Construye redes tróficas y analiza los efectos de la pérdida de especies.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo está conectado',
      'Equilibrio ecológico y biodiversidad del bosque.',
      'investigativa',4,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El agua en el planeta Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='El agua en el planeta Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'El agua en el planeta Tierra',
      'Comprensión de la distribución del agua dulce y salada en el planeta y de la escasez relativa del agua disponible.',
      2, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Representamos con recipientes proporcionales los porcentajes de agua del planeta y observamos qué mínima parte queda disponible para consumo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos la DISTRIBUCIÓN DEL AGUA: el 70 por ciento de la superficie terrestre está cubierta de agua, pero el 97,5 por ciento es salada y solo el 2,5 por ciento es dulce, y de esta la mayor parte está congelada o es subterránea. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos una infografía con la distribución del agua del planeta y el cálculo de cuánta queda realmente accesible para el consumo humano. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de la distribución del agua? ¿Cómo lo representé? ¿Para qué sirve saberlo? ¿Qué me impactó? Comprendemos por qué el agua dulce es un bien precioso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Usa el agua con responsabilidad y evita desperdiciarla.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la distribución del agua dulce y salada en el planeta.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Representa proporcionalmente la distribución del agua y su disponibilidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mucha agua, poca para beber',
      'Distribución del agua dulce y salada en el planeta.',
      'investigativa',4,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El agua dulce: reservas y consumo responsable
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='El agua dulce: reservas y consumo responsable';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'El agua dulce: reservas y consumo responsable',
      'Reconocimiento de las reservas de agua dulce de Bolivia y aplicación de prácticas de consumo responsable.',
      3, 4, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Medimos durante una semana el consumo de agua de nuestro hogar en actividades cotidianas y comparamos los registros del curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos que Bolivia cuenta con RESERVAS DE AGUA DULCE en glaciares, lagos, ríos y acuíferos, pero los glaciares retroceden por el calentamiento global; el CONSUMO RESPONSABLE implica cerrar la llave, reparar fugas y reutilizar el agua cuando es posible. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Aplicamos durante un mes el plan de ahorro de agua del curso y comparamos el consumo registrado antes y después. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí del consumo de agua? ¿Cómo lo medí? ¿Para qué sirve ahorrar? ¿Qué hábito cambié? Comprendemos que cuidar el agua es cuidar el futuro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Adopta hábitos de ahorro de agua con constancia en su vida diaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las reservas de agua dulce del país y las prácticas de consumo responsable.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Mide su consumo de agua y aplica un plan de ahorro verificable.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar lo que tenemos',
      'Reservas de agua dulce y consumo responsable.',
      'productiva',4,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La contaminación del agua y su tratamiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='La contaminación del agua y su tratamiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'La contaminación del agua y su tratamiento',
      'Análisis de las causas de la contaminación del agua y de los procesos de tratamiento y potabilización.',
      4, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Observamos muestras de agua de distintas fuentes de nuestro entorno y registramos su color, olor y presencia de partículas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos las CAUSAS DE LA CONTAMINACIÓN: las aguas residuales sin tratar, los desechos mineros, los agroquímicos y la basura; el TRATAMIENTO incluye rejillas, sedimentación, filtrado y desinfección antes de devolver el agua al río o distribuirla. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos un informe con el análisis de nuestras muestras, las fuentes de contaminación detectadas y una propuesta de acción comunitaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de la contaminación del agua? ¿Cómo analicé las muestras? ¿Para qué sirve el tratamiento? ¿Qué hallé? Comprendemos que el agua que usamos vuelve al ciclo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Evita contaminar las fuentes de agua y denuncia las prácticas que las dañan.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las causas de la contaminación del agua y sus procesos de tratamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Analiza muestras de agua e identifica fuentes de contaminación de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Devolver el agua limpia',
      'Contaminación del agua y procesos de tratamiento.',
      'investigativa',4,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El Sol, la Luna y la Tierra: solsticios y equinoccios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='El Sol, la Luna y la Tierra: solsticios y equinoccios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'El Sol, la Luna y la Tierra: solsticios y equinoccios',
      'Comprensión de los movimientos de la Tierra y de su relación con las estaciones, los solsticios y los equinoccios.',
      1, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Representamos con una lámpara y una esfera inclinada los movimientos de la Tierra y observamos cómo cambia la luz que recibe cada hemisferio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos que la inclinación del eje terrestre y la TRASLACIÓN producen las estaciones: en los EQUINOCCIOS del 21 de marzo y 21 de septiembre la luz llega igual a ambos hemisferios, y en los SOLSTICIOS del 21 de junio y 21 de diciembre uno recibe más luz que el otro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el esquema anual de los solsticios y equinoccios con las fechas, la posición de la Tierra y la estación correspondiente al hemisferio sur. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de los movimientos terrestres? ¿Cómo lo representé? ¿Para qué sirve entenderlos? ¿Qué me costó? Comprendemos por qué el año tiene estaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Observa el cielo con curiosidad y registra sus observaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los movimientos de la Tierra y su relación con solsticios y equinoccios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Modela y explica la sucesión de las estaciones en el hemisferio sur.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Por qué cambian las estaciones',
      'Movimientos de la Tierra, solsticios y equinoccios.',
      'investigativa',4,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las fases de la Luna y los eclipses
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='Las fases de la Luna y los eclipses';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'Las fases de la Luna y los eclipses',
      'Comprensión de las fases lunares y de las condiciones que producen los eclipses de Sol y de Luna.',
      2, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Representamos con una pelota, una linterna y nuestra cabeza las posiciones de la Luna y observamos cómo cambia la parte iluminada que vemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos las FASES DE LA LUNA, nueva, creciente, llena y menguante, producidas por su posición respecto al Sol y la Tierra; el ECLIPSE DE SOL ocurre cuando la Luna se interpone entre el Sol y la Tierra, y el DE LUNA cuando la Tierra proyecta su sombra sobre ella. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos el calendario lunar del mes con las fases observadas y el esquema de las posiciones que producen cada tipo de eclipse. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de las fases lunares? ¿Cómo las representé? ¿Para qué sirve el calendario lunar? ¿Qué observé en el cielo? Descubrimos que el cielo tiene ciclos predecibles. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Observa los fenómenos naturales con constancia y registra sus datos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las fases de la Luna y las condiciones que producen los eclipses.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Modela las fases lunares y explica la formación de los eclipses.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Luna cambia de forma',
      'Fases de la Luna y formación de los eclipses.',
      'investigativa',4,'mixto','bs_0_10',11,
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
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='5°' AND trimestre=3
      AND titulo='Las áreas protegidas de Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','5°',3,
      'Las áreas protegidas de Bolivia',
      'Reconocimiento de las áreas protegidas del país, su función en la conservación de la biodiversidad y las amenazas que enfrentan.',
      3, 4, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Ubicamos en el mapa las áreas protegidas de Bolivia y averiguamos cuál es la más cercana a nuestra comunidad y qué especies alberga. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Explicamos las ÁREAS PROTEGIDAS como territorios destinados a conservar la biodiversidad: Bolivia cuenta con parques nacionales como el Madidi, el Noel Kempff Mercado y el Sajama; enfrentan amenazas por la tala, los incendios, la caza y la actividad extractiva. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Elaboramos una ficha de un área protegida de Bolivia con su ubicación, sus especies emblemáticas, sus amenazas y las acciones de protección vigentes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','¿Qué aprendí de las áreas protegidas? ¿Cómo investigué la mía? ¿Para qué sirve protegerlas? ¿Qué amenaza me alarmó? Comprendemos que conservar exige decisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora las áreas protegidas y asume compromisos para su conservación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la función de las áreas protegidas y las amenazas que enfrentan.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Investiga y expone las características de un área protegida del país.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Territorios que guardan vida',
      'Áreas protegidas de Bolivia y conservación de especies.',
      'investigativa',4,'naturales','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
