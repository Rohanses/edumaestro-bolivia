-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Química · 5° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Química, 5° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Las leyes ponderales de la química
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='Las leyes ponderales de la química';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'Las leyes ponderales de la química',
      'Estudia la ley de la conservación de la materia de Lavoisier, las proporciones definidas de Proust y las proporciones múltiples de Dalton. Sirve para comprender que en toda reacción la masa se conserva y las sustancias se combinan en proporciones fijas.',
      1, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de pesar vinagre y bicarbonato antes y después de mezclarlos en una botella cerrada (como un refresco casero del mercado) y preguntamos si la masa total cambió con la reacción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las LEYES PONDERALES: conservación de la materia (Lavoisier y Marie-Anne Paulze), proporciones definidas (Proust) y proporciones múltiples (Dalton), base de la ESTEQUIOMETRÍA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un experimento con balanza casera que demuestra la conservación de la masa en la reacción del vinagre con el bicarbonato y redactamos un informe con los datos medidos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las leyes ponderales? ¿Cómo lo aprendí pesando reactivos? ¿Para qué me sirve en la vida y la industria? ¿Qué dificultades tuve? Comprendimos que la masa se conserva y las proporciones de combinación son fijas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora por igual el aporte de mujeres y hombres de ciencia como Marie-Anne Paulze y Lavoisier.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las leyes de conservación de la materia, proporciones definidas y múltiples.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Comprueba experimentalmente la conservación de la masa en una reacción sencilla.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nada se pierde, todo se transforma.',
      'Comprobamos que la masa se conserva en las reacciones.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La composición centesimal de los compuestos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='La composición centesimal de los compuestos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'La composición centesimal de los compuestos',
      'Aborda el cálculo del porcentaje en masa de cada elemento dentro de un compuesto a partir de su fórmula y su masa molar. Sirve para conocer la riqueza de los minerales bolivianos como el carbonato de litio de Uyuni o la hematita del Mutún.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la pregunta de cuánto litio contiene realmente el carbonato de litio que Bolivia produce en Uyuni y cuánto hierro esconde el mineral del Mutún, y estimamos los porcentajes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la COMPOSICIÓN CENTESIMAL: porcentaje en masa de cada elemento en un compuesto, calculado con las masas atómicas y la masa molar, para valorar la riqueza de un mineral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Calculamos con calculadora y tabla periódica la composición centesimal del carbonato de litio y de la hematita, y elaboramos fichas comparativas de los minerales estratégicos bolivianos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de la composición centesimal? ¿Cómo lo aprendí calculando porcentajes? ¿Para qué me sirve valorar nuestros minerales? ¿Qué dificultades tuve? Comprendimos que cada compuesto tiene porcentajes fijos de sus elementos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los recursos minerales de Bolivia y su aprovechamiento responsable.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el cálculo de la composición centesimal a partir de la masa molar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula el porcentaje en masa de los elementos en compuestos de interés nacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El porcentaje que esconde cada mineral.',
      'Calculamos el porcentaje de cada elemento en un compuesto.',
      'productiva',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las fórmulas empíricas y moleculares
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='Las fórmulas empíricas y moleculares';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'Las fórmulas empíricas y moleculares',
      'Enseña a determinar la fórmula empírica y la fórmula molecular de una sustancia a partir de su composición centesimal y su masa molar. Sirve para descifrar la identidad química de compuestos como la glucosa o el gas natural.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de etiquetas de productos locales (azúcar de Bermejo, alcohol de caña, miel de los valles) y preguntamos cómo la ciencia escribe la receta mínima y completa de cada sustancia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las FÓRMULAS EMPÍRICA Y MOLECULAR: la primera muestra la proporción mínima de átomos y la segunda el número real, halladas con la composición centesimal y la masa molar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Determinamos en parejas la fórmula empírica y molecular de la glucosa a partir de sus porcentajes y armamos tarjetas didácticas con los pasos del cálculo para compartir con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las fórmulas químicas? ¿Cómo lo aprendí paso a paso? ¿Para qué me sirve identificar las sustancias? ¿Qué dificultades tuve? Comprendimos que la fórmula molecular es un múltiplo entero de la empírica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Demuestra orden, paciencia y apoyo mutuo en el trabajo de cálculo compartido.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Diferencia la fórmula empírica de la molecular y su método de obtención.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Determina fórmulas empíricas y moleculares a partir de la composición centesimal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La receta mínima y la receta completa.',
      'Hallamos la fórmula de una sustancia desde sus porcentajes.',
      'creativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los cálculos estequiométricos en las reacciones químicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='Los cálculos estequiométricos en las reacciones químicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'Los cálculos estequiométricos en las reacciones químicas',
      'Desarrolla las relaciones mol a mol, mol a masa y masa a masa a partir de ecuaciones balanceadas. Sirve para predecir cuánto producto se obtiene en procesos reales como la combustión del gas natural o la síntesis de urea en Bulo Bulo.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la combustión del metano del gas natural boliviano que usamos al cocinar (la garrafa o el gas domiciliario) y preguntamos cuánto dióxido de carbono libera cada hornalla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los CÁLCULOS ESTEQUIOMÉTRICOS: relaciones mol a mol, mol a masa y masa a masa a partir de la ecuación balanceada, para predecir cantidades de reactivos y productos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en grupos problemas estequiométricos de la síntesis de urea de la planta de Bulo Bulo y elaboramos un recetario químico con los pasos de cálculo resueltos y comentados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a calcular? ¿Cómo lo aprendí con la ecuación balanceada? ¿Para qué me sirve en la industria del país? ¿Qué dificultades tuve? Comprendimos que la ecuación balanceada es la receta que relaciona las cantidades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Asume responsabilidad en el uso eficiente del gas natural del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las relaciones molares y de masa en una ecuación balanceada.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Resuelve cálculos estequiométricos mol a mol y masa a masa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La receta exacta de cada reacción.',
      'Calculamos cantidades con la ecuación balanceada.',
      'integrada',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La pureza de los reactivos en los cálculos químicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='La pureza de los reactivos en los cálculos químicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'La pureza de los reactivos en los cálculos químicos',
      'Analiza el porcentaje de sustancia pura presente en reactivos comerciales y minerales, y su efecto en los cálculos estequiométricos. Sirve para trabajar con materiales reales como la sal de Uyuni o los minerales de Potosí, que nunca son totalmente puros.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de observar la sal gruesa del Salar de Uyuni y los minerales de Potosí, y preguntamos qué parte de cada muestra es sustancia pura y qué parte son impurezas que no reaccionan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la PUREZA DE LOS REACTIVOS: porcentaje de sustancia activa en una muestra comercial, que se aplica antes del cálculo estequiométrico para no sobreestimar el producto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Separamos por disolución y filtrado las impurezas de una muestra de sal gruesa, calculamos su porcentaje de pureza y presentamos los resultados en una tabla comparativa del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre la pureza? ¿Cómo lo aprendí filtrando una muestra? ¿Para qué me sirve en la minería y la industria? ¿Qué dificultades tuve? Comprendimos que solo la parte pura de un reactivo participa en la reacción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Cuida los recursos naturales de la Madre Tierra evitando el desperdicio de materiales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el concepto de pureza y su efecto en los cálculos químicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula la cantidad de producto a partir de reactivos con pureza conocida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo puro y lo impuro en cada muestra.',
      'Descontamos las impurezas antes de calcular.',
      'investigativa',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El reactivo limitante y el reactivo en exceso
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='El reactivo limitante y el reactivo en exceso';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'El reactivo limitante y el reactivo en exceso',
      'Estudia cómo identificar el reactivo que se agota primero y el que sobra en una reacción química. Sirve para calcular la cantidad máxima de producto y evitar desperdicios en procesos como la obtención de carbonato de litio desde la salmuera.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un juego de armar salteñas de papel con masas y rellenos desiguales (como en un puesto del mercado) y descubrimos qué ingrediente se agota primero y detiene la producción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el REACTIVO LIMITANTE y el REACTIVO EN EXCESO: el que se agota define la cantidad máxima de producto y el sobrante queda sin reaccionar, clave de la eficiencia química. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en equipos problemas de reactivo limitante con la producción de carbonato de litio a partir de la salmuera de Uyuni y socializamos las estrategias de solución en plenaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí del reactivo limitante? ¿Cómo lo aprendí jugando a producir? ¿Para qué me sirve evitar desperdicios? ¿Qué dificultades tuve? Comprendimos que el reactivo que se agota primero limita el producto final. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Practica la equidad y la cooperación al repartir los recursos del trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Identifica el reactivo limitante y el reactivo en exceso en una reacción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula la cantidad de producto que determina el reactivo limitante.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ingrediente que se acaba primero manda.',
      'Identificamos el reactivo que limita el producto.',
      'ludica',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El rendimiento de las reacciones químicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='El rendimiento de las reacciones químicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'El rendimiento de las reacciones químicas',
      'Compara el rendimiento teórico con el rendimiento real de una reacción y define el rendimiento porcentual. Sirve para evaluar la eficiencia de los procesos productivos, desde una quesería del altiplano hasta la planta de carbonato de litio.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de comparar cuánto queso esperaba obtener una productora lechera del altiplano y cuánto obtuvo en realidad, y trasladamos esa diferencia a los procesos químicos industriales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el RENDIMIENTO DE LA REACCIÓN: rendimiento teórico (calculado), rendimiento real (obtenido) y rendimiento porcentual, indicador de eficiencia de todo proceso productivo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Realizamos una reacción sencilla de precipitación, pesamos el producto obtenido, calculamos el rendimiento porcentual y proponemos mejoras del procedimiento en un informe grupal. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí del rendimiento? ¿Cómo lo aprendí comparando lo teórico con lo real? ¿Para qué me sirve en los emprendimientos? ¿Qué dificultades tuve? Comprendimos que el rendimiento real siempre es menor que el teórico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la eficiencia y la mejora continua en los procesos productivos comunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el rendimiento teórico, real y porcentual de una reacción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula el rendimiento porcentual a partir de datos experimentales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Entre lo que espero y lo que obtengo.',
      'Medimos la eficiencia real de una reacción.',
      'productiva',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El estado gaseoso y sus propiedades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=1
      AND titulo='El estado gaseoso y sus propiedades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',1,
      'El estado gaseoso y sus propiedades',
      'Caracteriza el estado gaseoso de la materia mediante sus propiedades de expansión, compresibilidad y difusión, y presenta las variables presión, volumen y temperatura. Sirve para comprender el aire que respiramos y el gas natural que usamos a diario.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de inflar globos, comprimir jeringas tapadas y observar el vapor del api caliente en la mañana fría (como en los mercados de El Alto) y preguntamos qué hace especiales a los gases. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el ESTADO GASEOSO: expansión, compresibilidad y difusión como propiedades, y las variables PRESIÓN, VOLUMEN y TEMPERATURA que describen el comportamiento de todo gas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos con materiales sencillos demostraciones de compresibilidad y difusión de los gases (jeringas, perfume, globos) y las presentamos como feria lúdica ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de los gases? ¿Cómo lo aprendí jugando con globos y jeringas? ¿Para qué me sirve entender el aire que respiro? ¿Qué dificultades tuve? Comprendimos que presión, volumen y temperatura describen a los gases. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Aprecia el aire limpio como bien común que la comunidad debe proteger.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Describe las propiedades del estado gaseoso y sus variables de estado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Demuestra con experimentos sencillos la compresibilidad y la difusión de los gases.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El estado invisible que nos rodea.',
      'Exploramos las propiedades que definen a los gases.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las leyes volumétricas de los gases
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='Las leyes volumétricas de los gases';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'Las leyes volumétricas de los gases',
      'Estudia las leyes de Boyle, Charles y Gay-Lussac que relacionan presión, volumen y temperatura de un gas. Sirve para explicar fenómenos del entorno andino como la pelota que amanece desinflada tras la helada o el globo que se encoge en el frío.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la pelota que amanece desinflada tras la helada del altiplano y del globo que se encoge al salir al frío (saberes del clima andino) y preguntamos por qué cambia su volumen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las LEYES VOLUMÉTRICAS: Boyle (presión y volumen a temperatura constante), Charles (volumen y temperatura) y Gay-Lussac (presión y temperatura), para predecir los cambios de un gas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Experimentamos con una jeringa tapada y con botellas con globo en agua fría y caliente para comprobar las leyes de Boyle y Charles, y registramos los datos en tablas y gráficos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las leyes de los gases? ¿Cómo lo aprendí experimentando con frío y calor? ¿Para qué me sirve en mi entorno andino? ¿Qué dificultades tuve? Comprendimos que presión, volumen y temperatura se relacionan con leyes exactas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los saberes del entorno andino que anticipan el comportamiento del clima.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las leyes de Boyle, Charles y Gay-Lussac con sus expresiones matemáticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Comprueba experimentalmente la relación entre presión, volumen y temperatura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El frío del altiplano encoge los gases.',
      'Relacionamos presión, volumen y temperatura de un gas.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La ley de Avogadro y la ecuación de los gases ideales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='La ley de Avogadro y la ecuación de los gases ideales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'La ley de Avogadro y la ecuación de los gases ideales',
      'Integra la ley de Avogadro, la ley combinada y la ecuación de estado PV=nRT, con el volumen molar en condiciones normales. Sirve para calcular volúmenes y cantidades del gas natural boliviano que se consume en los hogares y se exporta por los ductos.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la garrafa de GLP de nuestras cocinas y de los ductos de gas natural que Bolivia exporta, y preguntamos cómo se calcula el volumen que ocupa una cantidad conocida de gas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la LEY DE AVOGADRO y la ECUACIÓN DE ESTADO PV=nRT: relacionan presión, volumen, temperatura y moles, y definen el volumen molar de 22,4 litros en condiciones normales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Calculamos con la ecuación de estado el volumen que ocuparía el gas de una garrafa de diez kilos a la presión de nuestra ciudad y exponemos los resultados en un panel comparativo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de la ecuación de los gases? ¿Cómo lo aprendí con la garrafa de mi casa? ¿Para qué me sirve valorar el gas boliviano? ¿Qué dificultades tuve? Comprendimos que PV=nRT describe el estado de un gas ideal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Asume el uso responsable del gas como recurso estratégico del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la ley de Avogadro y la ecuación de estado de los gases ideales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Resuelve problemas de gases con la ecuación PV=nRT y la ley combinada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una ecuación para todo el gas del país.',
      'Aplicamos PV=nRT al gas que usamos y exportamos.',
      'integrada',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La estequiometría de los gases y las presiones parciales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='La estequiometría de los gases y las presiones parciales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'La estequiometría de los gases y las presiones parciales',
      'Aplica la ecuación de estado a reacciones con gases y desarrolla la ley de Dalton de las presiones parciales y la ley de difusión de Graham. Sirve para entender el aire de la altura, el soroche y los volúmenes de gases en la industria.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la falta de aire que siente el visitante en La Paz o en el Salar de Uyuni (el soroche de la altura) y preguntamos cómo cambia la presión parcial del oxígeno al subir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la ESTEQUIOMETRÍA DE GASES: volúmenes en reacciones con la ecuación de estado, la LEY DE DALTON de las presiones parciales y la LEY DE GRAHAM de la difusión gaseosa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Calculamos la presión parcial del oxígeno en varias ciudades bolivianas según su altura y elaboramos un infográfico de salud comunitaria sobre la adaptación a la vida en altura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las presiones parciales? ¿Cómo lo aprendí con el aire de la altura? ¿Para qué me sirve cuidar la salud en mi región? ¿Qué dificultades tuve? Comprendimos que cada gas de una mezcla aporta su propia presión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Muestra empatía y cuidado con quienes se adaptan a la vida en la altura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las leyes de Dalton y de Graham aplicadas a mezclas gaseosas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula presiones parciales y volúmenes de gases en reacciones químicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El aire de la altura bajo la lupa química.',
      'Calculamos gases en reacciones y mezclas del aire.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las soluciones y su clasificación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='Las soluciones y su clasificación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'Las soluciones y su clasificación',
      'Define la solución como mezcla homogénea de soluto y solvente y la clasifica por su estado físico y su concentración. Sirve para reconocer la química presente en las bebidas y preparados de nuestras culturas, del api al agua con sal de Uyuni.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de las bebidas de nuestras culturas (api, mates de hierbas, refresco de mocochinchi, agua con sal de Uyuni) y clasificamos cuáles son mezclas homogéneas y qué componentes tienen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la SOLUCIÓN: mezcla homogénea de SOLUTO y SOLVENTE, clasificada por su estado físico y por su concentración en diluida, concentrada, saturada y sobresaturada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Preparamos en grupos soluciones diluidas, saturadas y sobresaturadas con azúcar y sal, las rotulamos con sus componentes y montamos una exposición de mezclas de nuestra cultura. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las soluciones? ¿Cómo lo aprendí con bebidas de mi cultura? ¿Para qué me sirve reconocer las mezclas? ¿Qué dificultades tuve? Comprendimos que la solución es una mezcla homogénea de soluto y solvente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora las bebidas y preparados tradicionales como parte de la identidad cultural boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Define la solución y clasifica sus tipos según estado y concentración.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Prepara y clasifica soluciones diluidas, concentradas, saturadas y sobresaturadas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las mezclas homogéneas de nuestra mesa.',
      'Reconocemos soluto y solvente en mezclas cotidianas.',
      'cultural',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La solubilidad y los factores que la modifican
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='La solubilidad y los factores que la modifican';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'La solubilidad y los factores que la modifican',
      'Analiza cómo la temperatura, la agitación, la presión y la polaridad afectan la solubilidad de los solutos, incluida la ley de Henry. Sirve para explicar desde el azúcar en el api caliente hasta el gas que escapa del refresco al destaparlo.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de disolver azúcar en api caliente y en agua fría, y de observar el gas que escapa del refresco al destaparlo (ley del refresco tibio) y preguntamos qué cambia la solubilidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la SOLUBILIDAD y sus factores: temperatura, agitación y presión (LEY DE HENRY), y la regla de que lo similar disuelve a lo similar según la polaridad de las sustancias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos curvas de solubilidad midiendo cuánta sal y cuánta azúcar se disuelven a distintas temperaturas, y graficamos los resultados en papel milimetrado para el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de la solubilidad? ¿Cómo lo aprendí midiendo a distintas temperaturas? ¿Para qué me sirve en la cocina y la industria? ¿Qué dificultades tuve? Comprendimos que la temperatura y la polaridad gobiernan la disolución. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Cuida el agua como solvente universal y fuente de vida de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los factores que modifican la solubilidad de un soluto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Construye curvas de solubilidad a partir de datos experimentales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Por qué el api caliente disuelve más azúcar.',
      'Investigamos qué factores cambian la solubilidad.',
      'investigativa',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las concentraciones físicas de las soluciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='Las concentraciones físicas de las soluciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'Las concentraciones físicas de las soluciones',
      'Desarrolla el porcentaje masa a masa, masa a volumen y volumen a volumen, y las partes por millón. Sirve para leer etiquetas de la farmacia, preparar un suero casero de rehidratación y controlar el flúor del agua potable de la comunidad.',
      2, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la etiqueta del suero fisiológico al 0,9 por ciento y del alcohol al 70 por ciento de la farmacia del barrio, y preguntamos qué significan exactamente esos números. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las CONCENTRACIONES FÍSICAS: porcentaje masa a masa, masa a volumen y volumen a volumen, y las PARTES POR MILLÓN para trazas como el flúor del agua potable. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Preparamos un suero casero de rehidratación con las proporciones correctas de sal y azúcar, calculamos sus porcentajes y difundimos la receta segura en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las concentraciones? ¿Cómo lo aprendí leyendo etiquetas? ¿Para qué me sirve cuidar la salud de mi familia? ¿Qué dificultades tuve? Comprendimos que el porcentaje expresa la cantidad de soluto en la solución. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Promueve el cuidado de la salud comunitaria con preparados seguros y medidos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los porcentajes masa, volumen y las partes por millón.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula y prepara soluciones con porcentajes y partes por millón.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los porcentajes que cuidan la salud.',
      'Expresamos la concentración en porcentajes y ppm.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las concentraciones químicas de las soluciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='Las concentraciones químicas de las soluciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'Las concentraciones químicas de las soluciones',
      'Estudia la molaridad, la normalidad, la molalidad y la fracción molar como unidades de concentración de precisión. Sirve para el trabajo de laboratorio y para procesos industriales como el tratamiento de las salmueras de litio del Salar de Uyuni.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de las salmueras ricas en litio del Salar de Uyuni y preguntamos cómo los laboratorios de la planta expresan con precisión la cantidad de soluto que llevan disuelta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las CONCENTRACIONES QUÍMICAS: MOLARIDAD (moles por litro), NORMALIDAD (equivalentes por litro), MOLALIDAD (moles por kilogramo) y FRACCIÓN MOLAR de cada componente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en parejas una batería de problemas de molaridad, normalidad y molalidad con datos de salmueras y reactivos, y armamos un formulario de bolsillo para todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las unidades químicas? ¿Cómo lo aprendí resolviendo problemas? ¿Para qué me sirve en el laboratorio y la industria? ¿Qué dificultades tuve? Comprendimos que la molaridad cuenta los moles de soluto por litro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Demuestra precisión y honestidad en el manejo de datos de laboratorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Diferencia la molaridad, la normalidad, la molalidad y la fracción molar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula concentraciones químicas en soluciones de interés productivo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los moles que miden nuestras salmueras.',
      'Calculamos molaridad, normalidad y molalidad.',
      'integrada',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La preparación y dilución de soluciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=2
      AND titulo='La preparación y dilución de soluciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',2,
      'La preparación y dilución de soluciones',
      'Enseña los pasos para preparar una solución de concentración exacta y aplicar la fórmula de dilución C1V1=C2V2. Sirve para el laboratorio y para las tareas de cuidado del hogar, como diluir lavandina con seguridad, que corresponden a todas las personas.',
      4, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de las tareas de cuidado que compartimos todas las personas del hogar (diluir lavandina para desinfectar, preparar jugos y remedios) y preguntamos cómo diluir sin errar la dosis. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la PREPARACIÓN Y DILUCIÓN DE SOLUCIONES: cálculo de la masa de soluto, disolución, aforado y la fórmula C1V1=C2V2 para reducir concentraciones con exactitud. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Preparamos una solución de concentración exacta y sus diluciones seriadas con material volumétrico accesible, rotulamos cada frasco y elaboramos la guía segura de dilución del hogar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a preparar? ¿Cómo lo aprendí diluyendo paso a paso? ¿Para qué me sirve compartir las tareas del hogar con seguridad? ¿Qué dificultades tuve? Comprendimos que la fórmula C1V1=C2V2 rige toda dilución. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Promueve la corresponsabilidad de mujeres y hombres en las tareas de cuidado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los pasos de preparación y la fórmula de dilución de soluciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Prepara soluciones y diluciones con concentraciones calculadas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diluir con ciencia es cuidar en igualdad.',
      'Preparamos y diluimos soluciones con exactitud.',
      'creativa',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La presión de vapor y la ley de Raoult
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='La presión de vapor y la ley de Raoult';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'La presión de vapor y la ley de Raoult',
      'Introduce la presión de vapor de los líquidos y el descenso que provoca un soluto no volátil según la ley de Raoult. Sirve para comprender la evaporación en el aire seco del altiplano, la destilación del singani y los procesos de la minería.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos del secado veloz de la ropa en el aire seco del altiplano y de la destilación del singani en los valles de Tarija, y preguntamos qué es la presión de vapor de un líquido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la PRESIÓN DE VAPOR y la LEY DE RAOULT: un soluto no volátil disminuye la presión de vapor del solvente en proporción a su fracción molar, primera propiedad coligativa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Comparamos la evaporación de agua pura y de agua con sal en recipientes gemelos durante una semana, registramos las masas cada día y presentamos las conclusiones con gráficos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de la presión de vapor? ¿Cómo lo aprendí comparando evaporaciones? ¿Para qué me sirve en la industria de mi región? ¿Qué dificultades tuve? Comprendimos que el soluto disminuye la presión de vapor del solvente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora las industrias locales que aprovechan la evaporación de forma responsable.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la presión de vapor y la ley de Raoult en las soluciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula el descenso de la presión de vapor con la fracción molar del soluto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El vapor que escapa de cada líquido.',
      'Explicamos el descenso de la presión de vapor.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El ascenso ebulloscópico y el descenso crioscópico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='El ascenso ebulloscópico y el descenso crioscópico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'El ascenso ebulloscópico y el descenso crioscópico',
      'Estudia cómo un soluto eleva el punto de ebullición y baja el punto de congelación de una solución en proporción a la molalidad. Sirve para dialogar con los saberes andinos de las heladas que elaboran el chuño y con la cocina de nuestra altura.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la elaboración del chuño en las heladas de junio y de la sal que añadimos al agua de cocción, y preguntamos cómo un soluto cambia la ebullición y la congelación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el ASCENSO EBULLOSCÓPICO y el DESCENSO CRIOSCÓPICO: el soluto eleva el punto de ebullición y baja el punto de congelación en proporción a la molalidad de la solución. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Medimos con termómetro la ebullición del agua pura y del agua con sal, elaboramos helado artesanal con la mezcla de hielo y sal, y sistematizamos ambos resultados en fichas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de estas propiedades? ¿Cómo lo aprendí midiendo temperaturas? ¿Para qué me sirve entender el chuño y la cocina de altura? ¿Qué dificultades tuve? Comprendimos que el soluto sube la ebullición y baja la congelación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los saberes ancestrales andinos de conservación de los alimentos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el ascenso ebulloscópico y el descenso crioscópico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Determina experimentalmente cambios en los puntos de ebullición y congelación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La helada, la sal y los puntos que se mueven.',
      'Medimos cómo el soluto mueve la ebullición y la congelación.',
      'cultural',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La presión osmótica y la ósmosis en la vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='La presión osmótica y la ósmosis en la vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'La presión osmótica y la ósmosis en la vida',
      'Aborda el paso del solvente a través de membranas semipermeables y el cálculo de la presión osmótica. Sirve para comprender la conservación del charque con sal, el suero fisiológico, el riego de las plantas y la desalinización del agua.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos del charque que se conserva con sal y de las plantas que se marchitan sin riego en el chaco, y preguntamos cómo viaja el agua a través de las membranas de la vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la ÓSMOSIS y la PRESIÓN OSMÓTICA: el solvente cruza la membrana semipermeable hacia la solución más concentrada, fenómeno clave en las células y la desalinización. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Realizamos el experimento del huevo sin cáscara sumergido en agua y en miel para observar la ósmosis, registramos los cambios de tamaño y explicamos el fenómeno con esquemas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de la ósmosis? ¿Cómo lo aprendí con el huevo sin cáscara? ¿Para qué me sirve entender la vida y el agua? ¿Qué dificultades tuve? Comprendimos que el agua fluye hacia la solución más concentrada. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Respeta los procesos de la vida y el agua como dones de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la ósmosis y el cálculo de la presión osmótica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Demuestra la ósmosis con experimentos de membranas naturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El agua que atraviesa las membranas.',
      'Observamos la ósmosis en membranas naturales.',
      'investigativa',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La cinética química y la velocidad de reacción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='La cinética química y la velocidad de reacción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'La cinética química y la velocidad de reacción',
      'Analiza la velocidad de las reacciones químicas y los factores que la modifican: temperatura, concentración, superficie de contacto y catalizadores. Sirve para controlar procesos cotidianos como conservar alimentos o acelerar una efervescencia.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de una carrera de efervescentes (tableta entera contra tableta triturada, en agua fría y caliente, como refresco del kiosco) y preguntamos qué factores aceleran una reacción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la CINÉTICA QUÍMICA: la velocidad de reacción y sus factores: temperatura, concentración, superficie de contacto y catalizadores, para controlar los procesos químicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Diseñamos en equipos un torneo de reacciones cronometradas variando un factor por ronda, registramos los tiempos en tablas comparativas y exponemos las conclusiones ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de la velocidad de reacción? ¿Cómo lo aprendí cronometrando? ¿Para qué me sirve conservar alimentos y medicinas? ¿Qué dificultades tuve? Comprendimos que temperatura, concentración y superficie aceleran las reacciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Practica el juego limpio y la colaboración en el trabajo experimental.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los factores que modifican la velocidad de una reacción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Mide y compara velocidades de reacción variando un factor por vez.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reacciones veloces y reacciones pacientes.',
      'Descubrimos qué acelera o frena una reacción.',
      'ludica',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El equilibrio químico y la ley de acción de masas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='El equilibrio químico y la ley de acción de masas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'El equilibrio químico y la ley de acción de masas',
      'Presenta el equilibrio químico como estado dinámico donde las reacciones directa e inversa igualan sus velocidades, y la ley de acción de masas. Sirve para comprender sistemas reversibles como el gas disuelto en un refresco cerrado.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos del refresco con gas que conserva su burbuja mientras la botella sigue cerrada (equilibrio entre gas disuelto y gas libre) y preguntamos qué significa un equilibrio dinámico. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el EQUILIBRIO QUÍMICO: estado dinámico donde la reacción directa y la inversa alcanzan igual velocidad, y la LEY DE ACCIÓN DE MASAS que relaciona las concentraciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Simulamos el equilibrio con un juego de trasvase de agua entre dos recipientes usando vasos de distinto tamaño, graficamos los niveles alcanzados y explicamos la analogía en plenaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí del equilibrio químico? ¿Cómo lo aprendí con la simulación del agua? ¿Para qué me sirve entender los procesos reversibles? ¿Qué dificultades tuve? Comprendimos que en el equilibrio las dos velocidades se igualan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Aprecia el equilibrio como valor de la naturaleza y de la convivencia comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el equilibrio dinámico y la ley de acción de masas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Representa el equilibrio químico con simulaciones y expresiones de concentración.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El vaivén dinámico de las reacciones.',
      'Comprendemos el equilibrio dinámico de las reacciones.',
      'integrada',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las constantes de equilibrio y el principio de Le Chatelier
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='Las constantes de equilibrio y el principio de Le Chatelier';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'Las constantes de equilibrio y el principio de Le Chatelier',
      'Desarrolla el cálculo de las constantes Kc y Kp y el principio de Le Chatelier sobre el desplazamiento del equilibrio. Sirve para entender cómo la industria boliviana, como la planta de amoníaco y urea de Bulo Bulo, optimiza sus procesos.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la planta de amoníaco y urea de Bulo Bulo, que combina nitrógeno e hidrógeno a alta presión, y preguntamos cómo la industria empuja el equilibrio hacia el producto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las CONSTANTES Kc y Kp y el PRINCIPIO DE LE CHATELIER: el sistema en equilibrio contrarresta los cambios de concentración, presión o temperatura que se le imponen. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos cálculos de Kc y Kp de reacciones industriales y elaboramos un esquema del proceso de la urea que señala cómo cada condición desplaza el equilibrio químico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de las constantes de equilibrio? ¿Cómo lo aprendí con la planta de urea? ¿Para qué me sirve la industria química del país? ¿Qué dificultades tuve? Comprendimos que el equilibrio se desplaza para contrarrestar los cambios. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la industrialización responsable de los recursos naturales bolivianos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las constantes Kc y Kp y el principio de Le Chatelier.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula constantes de equilibrio y predice desplazamientos del sistema.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Empujar el equilibrio hacia el producto.',
      'Calculamos Kc y Kp y predecimos desplazamientos.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las teorías de los ácidos y las bases
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='Las teorías de los ácidos y las bases';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'Las teorías de los ácidos y las bases',
      'Compara las teorías de Arrhenius, Brønsted-Lowry y Lewis sobre los ácidos y las bases, con sus propiedades características. Sirve para reconocer estas sustancias en la vida cotidiana, del limón del valle a la cal del mote y la ceniza del acullico.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de sabores y usos de nuestra mesa (el limón del valle, el vinagre, la cal del mote, la ceniza que acompaña a la coca) y clasificamos qué es ácido y qué es básico. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las TEORÍAS ÁCIDO-BASE: Arrhenius (iones en agua), Brønsted-Lowry (donador y aceptor de protones) y Lewis (pares de electrones), con las propiedades de cada grupo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Clasificamos sustancias del hogar y del mercado como ácidas o básicas con indicadores naturales y elaboramos un cuadro comparativo de las tres teorías con ejemplos propios. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de los ácidos y las bases? ¿Cómo lo aprendí con sustancias de mi cultura? ¿Para qué me sirve reconocerlas con seguridad? ¿Qué dificultades tuve? Comprendimos que cada teoría amplía la definición de ácido y base. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los conocimientos de las culturas bolivianas sobre las sustancias naturales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Compara las teorías de Arrhenius, Brønsted-Lowry y Lewis.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Clasifica sustancias cotidianas como ácidas o básicas con criterios teóricos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo agrio y lo amargo tienen su teoría.',
      'Comparamos tres teorías de los ácidos y las bases.',
      'cultural',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El pH, los indicadores y la neutralización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='5°' AND trimestre=3
      AND titulo='El pH, los indicadores y la neutralización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','5°',3,
      'El pH, los indicadores y la neutralización',
      'Estudia la escala de pH y pOH, los indicadores ácido-base y la reacción de neutralización. Sirve para medir la acidez del agua y del suelo de la comunidad y para comprender problemas como el drenaje ácido de las minas en Potosí.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de las aguas ácidas que dejan los desechos mineros en Potosí y del suelo que analizan nuestros agricultores antes de sembrar, y preguntamos cómo se mide la acidez con el pH. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el pH y el pOH: escala de 0 a 14 de acidez y basicidad, los INDICADORES que revelan el pH con colores y la NEUTRALIZACIÓN de ácido y base que produce sal y agua. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos un indicador casero con col morada, medimos el pH de muestras de agua, suelo y bebidas locales, y construimos una escala de colores de referencia para la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí del pH? ¿Cómo lo aprendí midiendo con col morada? ¿Para qué me sirve cuidar el agua y el suelo de mi región? ¿Qué dificultades tuve? Comprendimos que el pH mide la acidez y que la neutralización la corrige. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Asume el cuidado del agua y del suelo frente a la contaminación ácida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la escala de pH, los indicadores y la neutralización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Mide el pH de muestras locales con indicadores naturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los colores que delatan la acidez.',
      'Medimos el pH de nuestra agua y nuestro suelo.',
      'creativa',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
