-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Ciencias Sociales · 5° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Sociales, 5° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La historia positivista y la historia crítica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La historia positivista y la historia crítica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'La historia positivista y la historia crítica',
      'Aborda la definición positivista de la historia, sus limitaciones y el paso a una historia crítica que da voz a los pueblos marginados. Sirve para analizar el pasado desde múltiples perspectivas y sin sesgos.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo se cuenta la historia oficial de Bolivia, como la fundación de 1825 o la Guerra del Pacífico, y dialogamos sobre qué hechos se resaltan y cuáles voces se silencian. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la HISTORIA CRÍTICA frente a la positivista: la selección de hechos, los sesgos del historiador y las relaciones de poder, para comprender el pasado desde múltiples perspectivas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo entre la historia positivista y la crítica, e investigamos un hecho boliviano en dos fuentes distintas que contrastamos y exponemos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí sobre la historia crítica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo que toda narración del pasado es una construcción con intereses. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una actitud crítica y reflexiva frente a las narrativas históricas dominantes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las diferencias entre la historia positivista y la historia crítica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos y contrasta fuentes históricas sobre un mismo hecho.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la crónica de los hechos a la historia con voces plurales.',
      'Contrastamos la mirada positivista y la mirada crítica de la historia.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Guerra Civil Estadounidense y la abolición de la esclavitud
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La Guerra Civil Estadounidense y la abolición de la esclavitud';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'La Guerra Civil Estadounidense y la abolición de la esclavitud',
      'Estudia las contradicciones entre el Sur esclavista y el Norte industrial, la elección de Lincoln, la guerra de 1861 a 1865 y la abolición de la esclavitud. Sirve para valorar la lucha contra la esclavitud, abolida en Bolivia por Belzu.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la abolición de la esclavitud en Bolivia durante el gobierno de Belzu y dialogamos sobre por qué el Sur de Estados Unidos defendía la esclavitud con las armas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GUERRA CIVIL ESTADOUNIDENSE: el conflicto entre el Sur agrícola y esclavista y el Norte industrial, la elección de Lincoln y la Decimotercera Enmienda, para comprender la abolición. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de la Unión y la Confederación y una línea de tiempo del conflicto de 1861 a 1865, que exponemos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de esta guerra? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la abolición de la esclavitud como conquista de la dignidad humana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la abolición de la esclavitud como un avance de los derechos humanos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las causas de la Guerra Civil Estadounidense y la abolición de la esclavitud.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas y líneas de tiempo del conflicto entre la Unión y la Confederación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El Norte industrial y el Sur esclavista en un país dividido.',
      'Analizamos las causas y consecuencias de la Guerra Civil de Estados Unidos.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Segunda Revolución Industrial de 1870 a 1914
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La Segunda Revolución Industrial de 1870 a 1914';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'La Segunda Revolución Industrial de 1870 a 1914',
      'Aborda los avances tecnológicos, la producción en masa, el surgimiento de la clase obrera y el pensamiento socialista entre 1870 y 1914. Sirve para analizar el impacto de la industrialización en la sociedad y la Madre Tierra.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de los objetos eléctricos que usamos hoy, como el foco y el teléfono, y dialogamos sobre cómo la industrialización cambió la forma de vivir, trabajar y consumir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la SEGUNDA REVOLUCIÓN INDUSTRIAL: la electricidad, el acero, la producción en masa, el surgimiento de la clase obrera y el pensamiento socialista, para analizar sus efectos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de los aspectos positivos y negativos de la industrialización para la humanidad y la Madre Tierra, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la industrialización? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando una producción que respete el equilibrio con la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una mirada crítica frente a la industria extractivista y el consumismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los avances tecnológicos y sociales de la Segunda Revolución Industrial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros sobre los efectos de la industrialización en la sociedad y la naturaleza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Electricidad, acero y fábricas que transformaron el mundo.',
      'Analizamos los cambios tecnológicos y sociales de la Segunda Revolución Industrial.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La formación de los imperios coloniales europeos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La formación de los imperios coloniales europeos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'La formación de los imperios coloniales europeos',
      'Estudia la expansión capitalista e imperialista de Europa, la explotación de los recursos de las colonias y el reparto de África en la Conferencia de Berlín. Sirve para comprender el origen histórico de las desigualdades entre los países.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo la plata de Potosí enriqueció a Europa en la colonia y dialogamos sobre cómo las potencias imperialistas se repartieron África y Asia buscando materias primas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el IMPERIALISMO europeo: la expansión capitalista, la búsqueda de materias primas y mercados, la Conferencia de Berlín y el reparto de África, para comprender la explotación colonial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de los imperios coloniales del siglo XIX y un cuadro de los recursos que extraían de las colonias, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del imperialismo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo cómo el colonialismo moldeó las desigualdades del mundo actual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una postura crítica frente a la dominación colonial y sus consecuencias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el imperialismo europeo y el reparto de África en la Conferencia de Berlín.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas de los imperios coloniales y cuadros de la explotación de recursos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Metrópolis y colonias: el saqueo que enriqueció a Europa.',
      'Analizamos el imperialismo europeo como explotación de pueblos y recursos.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Revolución Mexicana y la Constitución de 1917
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La Revolución Mexicana y la Constitución de 1917';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'La Revolución Mexicana y la Constitución de 1917',
      'Aborda el Porfiriato, el Plan de San Luis de Madero, el Plan de Ayala de Zapata con su lema Tierra y Libertad, y la Constitución de Querétaro de 1917. Sirve para valorar las luchas por la tierra, la justicia social y los derechos de los pueblos.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del lema Tierra y Libertad de Emiliano Zapata y dialogamos sobre por qué los campesinos e indígenas de México se levantaron contra la dictadura de Porfirio Díaz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la REVOLUCIÓN MEXICANA: el Porfiriato, el Plan de San Luis de Madero, el Plan de Ayala de Zapata y la Constitución de Querétaro de 1917, para valorar sus conquistas sociales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de la revolución de 1910 a 1917 y un cuadro de los derechos sociales de la Constitución de 1917, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Revolución Mexicana? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la lucha por la tierra como aspiración de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la lucha por la tierra y la justicia social de los pueblos campesinos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las causas de la Revolución Mexicana y los aportes de la Constitución de 1917.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo y cuadros de las conquistas sociales de la revolución.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tierra y Libertad: la revolución de los campesinos mexicanos.',
      'Analizamos la Revolución Mexicana y sus conquistas sociales.',
      'cultural',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Primera Guerra Mundial: causas y desarrollo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La Primera Guerra Mundial: causas y desarrollo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'La Primera Guerra Mundial: causas y desarrollo',
      'Aborda el imperialismo, la Paz Armada, el asesinato de Francisco Fernando en Sarajevo, los bandos enfrentados y la guerra de trincheras. Sirve para comprender el primer conflicto a escala mundial y rechazar la violencia como forma de resolver conflictos.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la dureza de la vida en las trincheras y dialogamos sobre cómo el asesinato del archiduque en Sarajevo, en 1914, encendió un conflicto que ya venía gestándose. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la PRIMERA GUERRA MUNDIAL: el imperialismo, la Paz Armada, los nacionalismos, las Potencias Centrales y la Triple Entente y la guerra de trincheras, para comprender el conflicto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa de los bandos enfrentados y una infografía de las nuevas armas de la guerra, como los submarinos y la aviación, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Gran Guerra? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la paz y el diálogo frente a la barbarie de la guerra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la paz y el diálogo como alternativas frente a la violencia bélica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las causas y el desarrollo de la Primera Guerra Mundial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas de los bandos e infografías de las armas de la guerra.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De Sarajevo a las trincheras: el mundo entra en guerra.',
      'Analizamos las causas y el desarrollo de la Gran Guerra.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El Tratado de Versalles y la Sociedad de Naciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='El Tratado de Versalles y la Sociedad de Naciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'El Tratado de Versalles y la Sociedad de Naciones',
      'Estudia la derrota de los imperios centrales, las duras condiciones impuestas a Alemania en el Tratado de Versalles de 1919 y la creación de la Sociedad de Naciones, con la participación de Bolivia. Sirve para comprender el nuevo orden mundial de posguerra.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de que Bolivia participó en la Conferencia de Paz de Versalles representada por Ismael Montes y dialogamos sobre por qué las duras sanciones a Alemania sembraron nuevos conflictos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el TRATADO DE VERSALLES: la derrota de los imperios centrales, las indemnizaciones y el desarme de Alemania y la creación de la Sociedad de Naciones, para comprender la posguerra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de las condiciones del Tratado de Versalles e investigamos el rol de Bolivia en la Sociedad de Naciones, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del Tratado de Versalles? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo cómo una paz injusta preparó una nueva guerra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la cooperación internacional como camino hacia la paz entre los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las condiciones del Tratado de Versalles y el rol de la Sociedad de Naciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros del tratado e investiga la participación de Bolivia en la posguerra.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La paz que sembró resentimientos y un organismo mundial.',
      'Analizamos el Tratado de Versalles y el nuevo orden internacional.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La Revolución Rusa de 1917 y el surgimiento de la URSS
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=1
      AND titulo='La Revolución Rusa de 1917 y el surgimiento de la URSS';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',1,
      'La Revolución Rusa de 1917 y el surgimiento de la URSS',
      'Aborda los orígenes del socialismo, el efecto de la Primera Guerra Mundial en Rusia, la Revolución de Febrero y de Octubre, las Tesis de Abril de Lenin y la formación de la URSS. Sirve para comprender una de las mayores transformaciones políticas del siglo XX.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del hambre y la pobreza que trajo la guerra a Rusia y dialogamos sobre cómo los obreros y campesinos, organizados en soviets, derrocaron al zar en 1917. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la REVOLUCIÓN RUSA: la caída del zarismo, los soviets, las Tesis de Abril de Lenin, la Revolución de Octubre y el surgimiento de la URSS, para comprender el socialismo real. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo de la Revolución Rusa, de febrero a octubre de 1917, y un esquema de sus causas y consecuencias, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Revolución Rusa? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo cómo las ideas socialistas influyeron en Bolivia y el mundo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la organización de obreros y campesinos en la búsqueda de justicia social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las etapas de la Revolución Rusa y el surgimiento de la URSS.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo y esquemas de causas y consecuencias de la revolución.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del zarismo a los soviets: la revolución de obreros y campesinos.',
      'Analizamos la Revolución Rusa y el nacimiento de la URSS.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El periodo de entreguerras: fascismo y nazismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='El periodo de entreguerras: fascismo y nazismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'El periodo de entreguerras: fascismo y nazismo',
      'Estudia el surgimiento del fascismo de Mussolini en Italia y del nazismo de Hitler en Alemania tras la crisis de posguerra, con sus ideologías totalitarias y racistas. Sirve para reconocer y rechazar el autoritarismo y la discriminación.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo la crisis y el resentimiento tras la guerra alimentaron el odio, y dialogamos sobre cómo Mussolini y Hitler llegaron al poder prometiendo grandeza a sus naciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los TOTALITARISMOS: el fascismo italiano de Mussolini con la Marcha sobre Roma y el nazismo alemán de Hitler con su ideología racista de la raza aria, para rechazar el autoritarismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo entre el fascismo y el nazismo e investigamos las leyes raciales y su impacto en las personas, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de los totalitarismos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos rechazando toda forma de racismo, odio y autoritarismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Rechaza el autoritarismo, el racismo y la discriminación en todas sus formas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el surgimiento del fascismo italiano y el nazismo alemán.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos entre las ideologías totalitarias de entreguerras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Camisas negras y esvásticas: el ascenso de los totalitarismos.',
      'Analizamos el surgimiento del fascismo y el nazismo en Europa.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La caída del capitalismo y la Gran Depresión de 1929
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='La caída del capitalismo y la Gran Depresión de 1929';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'La caída del capitalismo y la Gran Depresión de 1929',
      'Aborda los Felices Años Veinte, la especulación, la caída de la Bolsa de Wall Street en 1929, sus consecuencias mundiales y el New Deal. Sirve para comprender las crisis económicas y su impacto en Bolivia y América Latina.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo la caída del precio del estaño golpeó a Bolivia y dialogamos sobre cómo la quiebra de la Bolsa de Wall Street en 1929 arrastró al mundo a una gran crisis. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GRAN DEPRESIÓN: la especulación de los Felices Años Veinte, el crac de Wall Street de 1929, el desempleo masivo y el New Deal de Roosevelt, para comprender las crisis económicas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de causas y consecuencias del crac de 1929 e investigamos sus efectos en la economía boliviana, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Gran Depresión? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la importancia de la educación financiera y la economía comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la responsabilidad económica y la solidaridad frente a las crisis.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las causas y consecuencias de la Gran Depresión de 1929.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros de causa y efecto sobre la crisis y sus efectos en Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del jueves negro a la miseria: la crisis del capitalismo.',
      'Analizamos la Gran Depresión de 1929 y sus efectos en Bolivia.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El populismo en América Latina
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='El populismo en América Latina';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'El populismo en América Latina',
      'Estudia el surgimiento de líderes populistas carismáticos tras la Gran Depresión, como Vargas en Brasil, Cárdenas en México y Perón en Argentina. Sirve para analizar el liderazgo político, el carisma y la relación con las masas populares.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de líderes que conectaron con el pueblo, como Perón o Cárdenas, y dialogamos sobre qué son el carisma, la demagogia y el populismo en la política latinoamericana. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el POPULISMO: el liderazgo carismático, la conexión con las masas, la demagogia y ejemplos como Vargas, Cárdenas y Perón, para analizar la política de América Latina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de los líderes populistas de la región y sus características, e investigamos a uno de ellos, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del populismo? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo la importancia de un liderazgo honesto y participativo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una actitud crítica frente al liderazgo carismático y la demagogia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las características del populismo latinoamericano y sus principales líderes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros de los líderes populistas de América Latina y sus rasgos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Líderes carismáticos y masas: el populismo latinoamericano.',
      'Analizamos el fenómeno del populismo en América Latina.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La república oligárquica y el auge del estaño
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='La república oligárquica y el auge del estaño';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'La república oligárquica y el auge del estaño',
      'Aborda la concentración del poder en la oligarquía minero-terrateniente a inicios del siglo XX, el auge del estaño, el Tratado de 1904 con Chile y la expansión de los ferrocarriles. Sirve para comprender la Bolivia de las élites y la dependencia minera.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la importancia de la minería en Bolivia y sus efectos en la Madre Tierra, y dialogamos sobre cómo el auge del estaño puso al país en la mira de las potencias industriales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la REPÚBLICA OLIGÁRQUICA: la concentración del poder minero-terrateniente, el auge del estaño, el Tratado de 1904 con Chile y los ferrocarriles, para comprender la Bolivia de las élites. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una línea de tiempo del auge del estaño y un mapa de la red ferroviaria de inicios del siglo XX, que presentamos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la república oligárquica? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo cómo unos pocos controlaban la riqueza del país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una mirada crítica frente a la concentración del poder y la riqueza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la república oligárquica minero-terrateniente y el auge del estaño.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora líneas de tiempo y mapas de la minería y los ferrocarriles de la época.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El estaño, los ferrocarriles y el poder de una pequeña élite.',
      'Analizamos la república oligárquica minero-terrateniente de Bolivia.',
      'productiva',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La hegemonía liberal y las rebeliones indígenas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='La hegemonía liberal y las rebeliones indígenas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'La hegemonía liberal y las rebeliones indígenas',
      'Estudia el periodo liberal iniciado con la Guerra Federal, el liderazgo de Pablo Zárate Willca, la Ley de Ex Vinculación contra el ayllu y la masacre de Jesús de Machaca de 1921. Sirve para valorar la resistencia indígena frente al despojo de sus tierras.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del liderazgo de Pablo Zárate Willca en la Guerra Federal y dialogamos sobre por qué fue traicionado por la élite liberal tras ayudarla a tomar el poder. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las REBELIONES INDÍGENAS: la hegemonía liberal, la Ley de Ex Vinculación contra el ayllu, el liderazgo de Zárate Willca y la masacre de Jesús de Machaca, para valorar la resistencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una biografía de Pablo Zárate Willca y un cuadro de las rebeliones indígenas del periodo, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las rebeliones indígenas? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la lucha del ayllu por la tierra y la dignidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la resistencia de los pueblos indígenas frente al despojo de sus tierras.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica la hegemonía liberal y las rebeliones indígenas de inicios del siglo XX.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora biografías y cuadros de los líderes y rebeliones indígenas del periodo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El Temible Willca y la lucha del ayllu por su tierra.',
      'Analizamos la resistencia indígena durante los gobiernos liberales.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los Barones del Estaño y la Rosca Minera
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='Los Barones del Estaño y la Rosca Minera';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'Los Barones del Estaño y la Rosca Minera',
      'Aborda el ascenso de Simón I. Patiño, Carlos Víctor Aramayo y Mauricio Hochschild como Barones del Estaño, su influencia política y el desarrollo del movimiento obrero. Sirve para comprender el poder económico de la Rosca y las luchas de los trabajadores.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de cómo Simón Patiño pasó de tener pocos recursos a dominar el estaño mundial, y dialogamos sobre por qué la Rosca Minera manejaba la política boliviana desde el exterior. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la ROSCA MINERA: los Barones del Estaño Patiño, Aramayo y Hochschild, su influencia política y el paso del mutualismo al sindicalismo obrero, para comprender su poder. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa conceptual de los Barones del Estaño y su influencia, e investigamos las primeras organizaciones obreras, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Rosca Minera? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la organización de los trabajadores frente al poder económico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la organización sindical de los trabajadores frente a la explotación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el poder de los Barones del Estaño y el desarrollo del movimiento obrero.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales de la Rosca Minera y las organizaciones obreras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres barones que manejaban el estaño y la política del país.',
      'Analizamos el poder de la Rosca Minera y el movimiento obrero.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Guerra del Chaco: antecedentes y el petróleo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='La Guerra del Chaco: antecedentes y el petróleo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'La Guerra del Chaco: antecedentes y el petróleo',
      'Estudia la disputa territorial del Chaco Boreal entre Bolivia y Paraguay, el conflicto de límites y los intereses del petróleo de la Standard Oil y la Royal Dutch Shell. Sirve para comprender las causas profundas de la guerra de 1932 a 1935.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la crisis económica que vivía Bolivia antes de la guerra y dialogamos sobre cómo el petróleo del Chaco enfrentó los intereses de la Standard Oil y la Royal Dutch Shell. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los ANTECEDENTES DEL CHACO: la disputa territorial con Paraguay, el conflicto de límites y los intereses petroleros de la Standard Oil y la Royal Dutch Shell, para comprender la guerra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa del Chaco Boreal en disputa y una línea de tiempo de los hechos previos a la guerra, que presentamos con recursos digitales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de los antecedentes del Chaco? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos comprendiendo cómo los recursos naturales fueron causa del conflicto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume una mirada crítica frente a las guerras por el control de los recursos naturales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los antecedentes territoriales y petroleros de la Guerra del Chaco.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas del Chaco en disputa y líneas de tiempo previas a la guerra.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El Chaco disputado y el petróleo detrás de la guerra.',
      'Analizamos los antecedentes de la Guerra del Chaco.',
      'investigativa',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La Guerra del Chaco: batallas y desenlace
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=2
      AND titulo='La Guerra del Chaco: batallas y desenlace';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',2,
      'La Guerra del Chaco: batallas y desenlace',
      'Aborda las batallas de Boquerón, Nanawa y Villamontes, el reclutamiento forzado de indígenas y el fin de la guerra en 1935. Sirve para valorar el sacrificio del soldado boliviano y comprender las consecuencias del conflicto en la identidad nacional.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la heroica resistencia de los soldados bolivianos en Boquerón en 1932 y dialogamos sobre el sacrificio de los indígenas reclutados que defendieron una tierra que no sentían suya. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la GUERRA DEL CHACO: las batallas de Boquerón, Nanawa y Villamontes, el reclutamiento indígena y el fin del conflicto en 1935, para valorar el sacrificio del soldado boliviano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos una infografía de las principales batallas del Chaco y un cuadro de las consecuencias de la guerra, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la Guerra del Chaco? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la memoria de los excombatientes y el anhelo de paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora el sacrificio de los excombatientes y la memoria histórica de la guerra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las principales batallas y las consecuencias de la Guerra del Chaco.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora infografías de las batallas y cuadros de las consecuencias del conflicto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De Boquerón a Villamontes: sangre y valor en el Chaco.',
      'Analizamos las batallas y el desenlace de la Guerra del Chaco.',
      'integrada',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El socialismo militar y la nacionalización del petróleo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='El socialismo militar y la nacionalización del petróleo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'El socialismo militar y la nacionalización del petróleo',
      'Aborda el ascenso de los jóvenes militares tras la Guerra del Chaco, el golpe de 1936, la presidencia de David Toro, la nacionalización de la Standard Oil y la creación de YPFB. Sirve para valorar la recuperación de los recursos naturales para el Estado.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del descontento que dejó la Guerra del Chaco y dialogamos sobre cómo los jóvenes militares nacionalizaron la Standard Oil y fundaron YPFB en el año 1936. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el SOCIALISMO MILITAR: el golpe de 1936, el gobierno de David Toro, la nacionalización de la Standard Oil y la creación de YPFB, para valorar la recuperación de los recursos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un mapa conceptual del socialismo militar y una línea de tiempo de la creación de YPFB, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del socialismo militar? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la soberanía sobre nuestros recursos naturales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la recuperación de los recursos naturales como patrimonio de todo el pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el socialismo militar y la nacionalización del petróleo con la creación de YPFB.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora mapas conceptuales y líneas de tiempo del proceso del socialismo militar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Militares jóvenes, socialismo y el nacimiento de YPFB.',
      'Analizamos el socialismo militar y la primera nacionalización del petróleo.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Germán Busch: el Código del Trabajo y la Constitución de 1938
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='Germán Busch: el Código del Trabajo y la Constitución de 1938';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'Germán Busch: el Código del Trabajo y la Constitución de 1938',
      'Estudia el gobierno de Germán Busch, la creación del Ministerio de Trabajo, la Ley General del Trabajo, la Constitución de 1938 y el Decreto del 7 de junio de 1939. Sirve para valorar la conquista de los derechos laborales y la mayor participación de la mujer.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la jornada de ocho horas y los derechos laborales que hoy disfrutamos, y dialogamos sobre cómo Germán Busch los estableció con el Código del Trabajo y reconoció el trabajo de la mujer. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos las REFORMAS DE BUSCH: el Ministerio de Trabajo, la Ley General del Trabajo, la Constitución de 1938 y el Decreto del 7 de junio de 1939, para valorar los derechos laborales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de los derechos del Código del Trabajo e investigamos los aportes sociales de la Constitución de 1938, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de las reformas de Busch? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando los derechos laborales y la participación de la mujer en el trabajo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora los derechos laborales y la participación igualitaria de la mujer en el trabajo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el Código del Trabajo y los aportes sociales de la Constitución de 1938.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros de los derechos laborales y de las reformas de Germán Busch.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Derechos laborales y una nueva Constitución para Bolivia.',
      'Analizamos las reformas sociales del gobierno de Germán Busch.',
      'investigativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La Escuela Ayllu de Warisata
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='La Escuela Ayllu de Warisata';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'La Escuela Ayllu de Warisata',
      'Aborda la creación en 1931 de la Escuela Ayllu de Warisata por Avelino Siñani y Elizardo Pérez, su modelo de educación productiva y comunitaria, y su legado en la Ley Educativa 070. Sirve para valorar una educación que revaloriza los saberes de los pueblos.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de que nuestra Ley Educativa lleva el nombre de Avelino Siñani y Elizardo Pérez, y dialogamos sobre cómo en 1931 crearon en Warisata una escuela distinta, ligada a la vida de la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la ESCUELA AYLLU DE WARISATA: la alianza de Avelino Siñani y Elizardo Pérez, la educación productiva y comunitaria y su legado en la Ley 070, para valorar los saberes propios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro comparativo entre la escuela de Warisata y la educación anterior a 1931, e investigamos su modelo productivo, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de Warisata? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando una educación comunitaria que dialoga con los saberes de los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la educación comunitaria y productiva que revaloriza los saberes de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el modelo educativo de la Escuela Ayllu de Warisata y su legado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros comparativos del modelo educativo de Warisata.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Warisata: la escuela del ayllu que revalorizó los saberes.',
      'Analizamos el modelo educativo comunitario de la Escuela Ayllu de Warisata.',
      'cultural',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El nacionalismo revolucionario y la masacre de Catavi
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='El nacionalismo revolucionario y la masacre de Catavi';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'El nacionalismo revolucionario y la masacre de Catavi',
      'Estudia el surgimiento de nuevos partidos como el MNR, el PIR, la FSB y el POR, la masacre de Catavi de 1942 y el rol de las mujeres mineras como María Barzola. Sirve para comprender la lucha obrera y el ascenso del nacionalismo revolucionario.',
      4, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del valor de las mujeres mineras, como María Barzola en Catavi, y dialogamos sobre cómo la masacre de 1942 impulsó la lucha obrera y el ascenso del MNR. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el NACIONALISMO REVOLUCIONARIO: los nuevos partidos MNR, PIR, FSB y POR, la masacre de Catavi de 1942 y el rol de las mujeres mineras, para comprender la lucha obrera. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de los nuevos partidos políticos y sus ideologías, e investigamos el rol de las mujeres en las minas, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de Catavi y los nuevos partidos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la valentía de las mujeres mineras en la lucha por sus derechos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la participación de las mujeres mineras en las luchas sociales del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el surgimiento de los nuevos partidos y la masacre de Catavi.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros de los partidos políticos y del rol de las mujeres en las minas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuevos partidos y la sangre minera de Catavi.',
      'Analizamos el surgimiento del nacionalismo revolucionario y la masacre de Catavi.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El gobierno de Villarroel y el Congreso Indigenal de 1945
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='El gobierno de Villarroel y el Congreso Indigenal de 1945';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'El gobierno de Villarroel y el Congreso Indigenal de 1945',
      'Aborda el golpe de RADEPA y el MNR de 1943, el gobierno de Gualberto Villarroel y el I Congreso Nacional Indigenal de 1945 que buscó abolir el pongueaje. Sirve para valorar el avance en los derechos de los pueblos indígenas.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de la frase de Villarroel sobre ser más amigo de los pobres y dialogamos sobre cómo el Congreso Indigenal de 1945 buscó abolir el pongueaje y crear escuelas para los indígenas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos el GOBIERNO DE VILLARROEL: el golpe de RADEPA y el MNR de 1943 y el I Congreso Nacional Indigenal de 1945 dirigido por Francisco Chipana Ramos, para valorar los derechos indígenas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un cuadro de las demandas del Congreso Indigenal de 1945 e investigamos la vida de Gualberto Villarroel, que exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí del Congreso Indigenal? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la lucha de los pueblos indígenas por una vida digna. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora las reivindicaciones de los pueblos indígenas por sus derechos y dignidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica el gobierno de Villarroel y las demandas del Congreso Indigenal de 1945.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora cuadros de las demandas indígenas y biografías del periodo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Villarroel, más amigo de los pobres, y el Congreso Indigenal.',
      'Analizamos el gobierno de Villarroel y el Congreso Indigenal de 1945.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La Revolución de 1946 y la Guerra Civil de 1949
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='La Revolución de 1946 y la Guerra Civil de 1949';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'La Revolución de 1946 y la Guerra Civil de 1949',
      'Estudia el colgamiento de Villarroel el 21 de julio de 1946, el retorno de los gobiernos civiles, la Tesis de Pulacayo, la Guerra Civil de 1949 y el mamertazo de 1951. Sirve para comprender la crisis que antecedió a la Revolución Nacional de 1952.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos del trágico colgamiento del presidente Villarroel en la plaza Murillo en 1946 y dialogamos sobre cómo la crisis política llevó a la Guerra Civil de 1949 y al mamertazo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la CRISIS PREVIA A 1952: el colgamiento de Villarroel de 1946, la Tesis de Pulacayo, la Guerra Civil de 1949 y el mamertazo de 1951, para comprender la antesala de la revolución. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un periódico mural sobre los hechos de 1946 a 1951 e investigamos la Tesis de Pulacayo, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de esta crisis? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la convivencia pacífica frente a la violencia política. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume el rechazo a la violencia política y valora la convivencia democrática.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los hechos políticos que antecedieron a la Revolución de 1952.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora periódicos murales e investigaciones sobre la crisis de 1946 a 1951.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del colgamiento de Villarroel a la antesala de 1952.',
      'Analizamos la crisis política que precedió a la Revolución de 1952.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La nacionalidad y la ciudadanía boliviana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='La nacionalidad y la ciudadanía boliviana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'La nacionalidad y la ciudadanía boliviana',
      'Aborda los conceptos de nacionalidad y ciudadanía, su adquisición según la Constitución, la evolución de los derechos desde 1825 y la exclusión histórica de indígenas y mujeres. Sirve para comprender y ejercer nuestros derechos y deberes como ciudadanos.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de nuestro certificado de nacimiento que nos identifica como bolivianos y dialogamos sobre la diferencia entre nacionalidad y ciudadanía, que ejercemos a partir de los 18 años. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos la CIUDADANÍA: la nacionalidad por nacimiento o naturalización, la ciudadanía desde los 18 años y la evolución de los derechos desde 1825, para ejercer nuestros derechos y deberes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un infograma sobre la nacionalidad y la ciudadanía e investigamos los artículos 141 y 144 de la Constitución, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de la ciudadanía? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando el ejercicio responsable de nuestros derechos y deberes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Asume con responsabilidad el ejercicio de sus derechos y deberes ciudadanos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica los conceptos de nacionalidad y ciudadanía y su regulación constitucional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora infogramas sobre la nacionalidad y la ciudadanía boliviana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ser boliviano y ejercer la ciudadanía: derechos y deberes.',
      'Analizamos los conceptos de nacionalidad y ciudadanía en Bolivia.',
      'investigativa',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los derechos humanos y el voto universal de 1952
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°' AND trimestre=3
      AND titulo='Los derechos humanos y el voto universal de 1952';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Ciencias Sociales','5°',3,
      'Los derechos humanos y el voto universal de 1952',
      'Estudia las cuatro generaciones de derechos humanos y la conquista del voto universal en 1952 para mujeres e indígenas. Sirve para valorar la lucha histórica por la igualdad de derechos y la participación política de todas y todos.',
      4, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Práctica','Partimos de que el voto universal en Bolivia solo se logró en 1952 para mujeres e indígenas, y dialogamos sobre cómo la Revolución Francesa inició el reconocimiento de los derechos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Teoría','Sistematizamos los DERECHOS HUMANOS: las cuatro generaciones de derechos, desde los civiles y políticos hasta los de la globalización, y el voto universal de 1952, para valorar la igualdad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Producción','Elaboramos en grupos un juego didáctico para identificar las generaciones de derechos e investigamos la conquista del voto de las mujeres, que compartimos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Ciencias Sociales','Valoración','Reflexionamos: ¿Qué aprendí de los derechos humanos? ¿Cómo lo aprendí? ¿Para qué me sirve? ¿Qué dificultades tuve? Cerramos valorando la igualdad de derechos de mujeres e indígenas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SER','Valora la igualdad de derechos y la participación política de mujeres e indígenas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','SABER','Explica las generaciones de derechos humanos y la conquista del voto universal de 1952.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Ciencias Sociales','HACER','Elabora juegos didácticos sobre las generaciones de derechos humanos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la Bastilla al voto universal: la conquista de los derechos.',
      'Analizamos las generaciones de derechos humanos y el voto universal de 1952.',
      'ludica',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
