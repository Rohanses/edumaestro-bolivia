-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Cosmovisiones, Filosofía y Psicología · 5° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Cosmovisiones, Filosofía y Psicología, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Historia de la filosofía en Bolivia: precolonial, colonial y republicana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Historia de la filosofía en Bolivia: precolonial, colonial y republicana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Historia de la filosofía en Bolivia: precolonial, colonial y republicana',
      'Historia de la filosofía boliviana: etapa precolonial (cosmovisiones indígenas), colonial (escolastica, adaptación) y republicana (liberalismo, nacionalismo, indianismo) y su evolución hasta hoy.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos a que etapa de la filosofía boliviana pertenece una tradición de nuestra comunidad (precolonial, colonial o republicana) y registramos el por que en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la HISTORIA DE LA FILOSOFIA BOLIVIANA: precolonial, colonial (escolastica) y republicana (liberalismo, indianismo), para comprender nuestro pensamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una linea de tiempo de la filosofía boliviana con sus cuatro etapas y un ejemplo de cada una, y la socializamos en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofía boliviana? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos nuestra filosofía como construcción histórica propia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la filosofía boliviana como construcción histórica propia y diversa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las etapas de la historia de la filosofía boliviana y sus caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora lineas de tiempo sobre la filosofía boliviana con etapas y ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar desde Bolivia: la historia de nuestra filosofía.',
      'Recorremos las etapas de la filosofía boliviana desde lo precolonial hasta hoy.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Filósofos bolivianos destacados: Mendoza, Arguedas y Tamayo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Filósofos bolivianos destacados: Mendoza, Arguedas y Tamayo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Filósofos bolivianos destacados: Mendoza, Arguedas y Tamayo',
      'Aportes de Jaime Mendoza (lo telurico, Macizo boliviano), Alcides Arguedas (Raza de Bronce, identidad) y Franz Tamayo (Creación de la Pedagogia Nacional, energia nacional, caracter nacional).',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Investigamos cual filósofo boliviano (Mendoza, Arguedas o Tamayo) nos parece mas relevante y registramos dos razones con ejemplos de sus ideas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a los FILOSOFOS BOLIVIANOS: Mendoza (lo telurico), Arguedas (identidad) y Tamayo (energia nacional) con sus obras, para comprender nuestro pensamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo de los tres filósofos con sus obras, conceptos clave y aportes, y lo socializamos en clase con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los filósofos bolivianos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el pensamiento boliviano como aporte a la identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el pensamiento de los filósofos bolivianos como aporte a nuestra identidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los aportes de Mendoza, Arguedas y Tamayo a la filosofía e identidad boliviana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos sobre filósofos bolivianos con obras y conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestros pensadores: Mendoza, Arguedas y Tamayo.',
      'Analizamos los aportes de tres filósofos bolivianos a la identidad nacional.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Filósofos bolivianos: Francovich, Reinaga, Zavaleta y Bautista
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Filósofos bolivianos: Francovich, Reinaga, Zavaleta y Bautista';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Filósofos bolivianos: Francovich, Reinaga, Zavaleta y Bautista',
      'Aportes de Francovich (crítica al eurocentrismo), Fausto Reinaga (indianismo, Revolución India), René Zavaleta (abigarrado, estructura en movimiento) y Juan José Bautista (descolonización, pensar desde América).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual idea de estos filósofos (indianismo, abigarrado o descolonización) nos parece mas relevante para Bolivia hoy y registramos el por que en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a los FILOSOFOS CONTEMPORANEOS: Francovich, Reinaga, Zavaleta y Bautista con sus conceptos clave y aportes, para pensar desde América. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un mapa conceptual sobre un filósofo boliviano contemporaneo con sus conceptos y aportes, y lo socializamos en clase con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los filósofos contemporaneos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el pensamiento crítico como compromiso con Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el pensamiento crítico boliviano como compromiso con la transformación social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los aportes de Francovich, Reinaga, Zavaleta y Bautista a la filosofía boliviana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre filósofos bolivianos contemporaneos con conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar desde América: Reinaga, Zavaleta y Bautista.',
      'Analizamos los aportes de filósofos bolivianos contemporaneos y su pensamiento crítico.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Estado Plurinacional y descolonización en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Estado Plurinacional y descolonización en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Estado Plurinacional y descolonización en Bolivia',
      'Estado Plurinacional como reconocimiento de la diversidad cultural (Const. 2009), descolonización como liberación de formas de pensamiento impuestas, y la profundización del proyecto plurinacional segun Tapia.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una expresión de colonización en nuestra vida cotidiana (frases, actitudes) y registramos como podemos descolonizarla en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos el ESTADO PLURINACIONAL Y DESCOLONIZACION: diversidad (Const. 2009), liberación mental y profundización segun Tapia, para construir sociedad equitativa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una obra artistica (poesia, canción o dibujo) sobre la descolonización y su impacto, y la socializamos con participación creativa y comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre el Estado Plurinacional y descolonización? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la descolonización como compromiso cotidiano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la descolonización como compromiso cotidiano con la justicia y la diversidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el Estado Plurinacional, la descolonización y la profundización del proyecto plurinacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora obras artisticas sobre descolonización con impacto en educación y sociedad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descolonizar el pensamiento: el Estado Plurinacional.',
      'Analizamos el Estado Plurinacional y el proceso de descolonización en Bolivia.',
      'productiva',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Introducción a la lógica: importancia y utilidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Introducción a la lógica: importancia y utilidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Introducción a la lógica: importancia y utilidad',
      'Lógica como rama de la filosofía que estudia el razonamiento correcto, su importancia (pensamiento crítico, evaluar argumentos, detectar falacias) y su utilidad en matematica, ciencias, derecho, informatica y vida cotidiana.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una situación de nuestra vida donde usamos lógica (compras, planificación o debates) y registramos como nos ayudo en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA: rama de la filosofía, razonamiento correcto, pensamiento crítico y aplicaciones en matematica y derecho, para pensar con orden. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un mapa mental sobre la importancia y utilidad de la lógica con ejemplos de nuestra vida, y lo socializamos en clase con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la importancia de la lógica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la lógica como herramienta para el pensamiento crítico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la lógica como herramienta fundamental para el pensamiento crítico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la importancia y utilidad de la lógica en diversas areas del conocimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas mentales sobre la importancia y utilidad de la lógica con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar con orden: la importancia de la lógica.',
      'Analizamos la importancia y utilidad de la lógica en la vida cotidiana y academica.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Argumentos, premisas, conclusiones: validez y verdad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Argumentos, premisas, conclusiones: validez y verdad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Argumentos, premisas, conclusiones: validez y verdad',
      'Argumentos como conjunto de premisas que apoyan una conclusión, diferencia entre validez (estructura lógica correcta) y verdad (correspondencia con la realidad), y argumentos solidos (validos y verdaderos).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Construimos un argumento con dos premisas y una conclusión sobre un tema de nuestra vida (estudio o deportes) y registramos si es valido y verdadero en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los ARGUMENTOS: premisas (razones), conclusión, validez (estructura), verdad (realidad) y solidez, para razonar con rigor en nuestra vida cotidiana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Construimos en grupos tres argumentos (valido, invalido y solido) sobre temas cotidianos y los socializamos en clase con participación analitica y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre argumentos, validez y verdad? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el razonamiento lógico como base del pensamiento riguroso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el razonamiento lógico como base del pensamiento riguroso y honesto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la estructura de los argumentos y la diferencia entre validez y verdad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Construye argumentos con premisas y conclusiones sobre temas cotidianos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Argumentos validos y verdaderos: premisas y conclusiones.',
      'Analizamos la estructura de los argumentos y la diferencia entre validez y verdad.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Proposiciones, axiomas y deducción lógica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Proposiciones, axiomas y deducción lógica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Proposiciones, axiomas y deducción lógica',
      'Proposiciones (afirmaciones verdaderas o falsas, simples y compuestas), axiomas (verdades aceptadas sin demostración) y deducción (conclusión a partir de premisas generales) como conceptos fundamentales de la lógica.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos tres proposiciones de nuestra vida (verdaderas o falsas) y un axioma que aceptamos sin demostración, registrandolos en el cuaderno con sus valores de verdad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos PROPOSICIONES Y DEDUCCION: proposiciones (simples, compuestas), axiomas (verdades aceptadas) y deducción de lo general a lo particular, para razonar con rigor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un cuadro con tres proposiciones, un axioma y un ejemplo de deducción de nuestra vida, y lo socializamos en clase con participación ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre proposiciones, axiomas y deducción? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la deducción como herramienta de razonamiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la deducción como herramienta de razonamiento riguroso y claro.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las proposiciones, los axiomas y el proceso de deducción lógica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros con proposiciones, axiomas y ejemplos de deducción cotidiana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De lo general a lo particular: proposiciones y deducción.',
      'Analizamos las proposiciones, los axiomas y el razonamiento deductivo.',
      'investigativa',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Silogismos y falacias: razonamiento y errores lógicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Silogismos y falacias: razonamiento y errores lógicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Silogismos y falacias: razonamiento y errores lógicos',
      'Silogismos como razonamiento deductivo (premisa mayor, premisa menor, conclusión) y falacias como errores de razonamiento (ad hominem, pendiente resbaladiza, generalización apresurada) que parecen validos pero no lo son.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una falacia que hemos escuchado en nuestra vida (ad hominem o generalización) y registramos por que es un error en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos SILOGISMOS Y FALACIAS: silogismo (premisa mayor, menor, conclusión) y errores como ad hominem o generalización, para razonar correctamente y evitar errores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Investigamos en grupos falacias comunes en nuestro entorno (escuela, redes) y elaboramos un cuadro con definición y ejemplo, socializando con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre silogismos y falacias? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la identificación de falacias como defensa del pensamiento crítico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la identificación de falacias como defensa del pensamiento crítico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los silogismos y las falacias mas comunes y sus caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros sobre falacias con definiciones y ejemplos de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Razonar bien y evitar errores: silogismos y falacias.',
      'Analizamos los silogismos y las falacias mas comunes en el razonamiento.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Lógica simbólica: lenguaje simbólico y conectores lógicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Lógica simbólica: lenguaje simbólico y conectores lógicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Lógica simbólica: lenguaje simbólico y conectores lógicos',
      'Lógica simbólica como uso de simbollos para expresar ideas con precisión, conectores lógicos (conjunción, disyunción, negación, implicación, bicondicional) y proposiciones simples y compuestas con sus tablas de verdad.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Traducimos una frase de nuestra vida a simbollos lógicos (conjunción o disyunción) y registramos su valor de verdad en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA SIMBOLLICA: lenguaje simbólico, conectores (conjunción, disyunción, negación, implicación) y tablas de verdad, para razonar con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas cuatro ejemplos de proposiciones compuestas con conectores lógicos y situaciones de nuestra vida, y lo socializamos en clase con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la lógica simbólica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el lenguaje simbólico como herramienta de precisión y claridad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el lenguaje simbólico como herramienta de precisión y claridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la lógica simbólica, los conectores lógicos y las tablas de verdad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora ejemplos de proposiciones compuestas con conectores lógicos y tablas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Símbolos que piensan: el lenguaje de la lógica moderna.',
      'Analizamos el lenguaje simbólico y los conectores lógicos con sus tablas.',
      'investigativa',6,'tecnológicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Leyes del pensamiento y tablas de verdad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Leyes del pensamiento y tablas de verdad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Leyes del pensamiento y tablas de verdad',
      'Leyes del pensamiento (identidad, no contradicción, tercero excluido, razón suficiente) y tablas de verdad como herramienta para evaluar la validez de argumentos mediante todas las combinaciones posibles.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una de las leyes del pensamiento (identidad o no contradicción) en un ejemplo de nuestra vida y registramos como la aplicamos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las LEYES DEL PENSAMIENTO: identidad, no contradicción, tercero excluido y razón suficiente con tablas de verdad, para evaluar argumentos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Construimos en grupos una tabla de verdad para un argumento de nuestra vida y verificamos si es valido, socializando los resultados en clase con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las leyes del pensamiento y tablas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos las leyes del pensamiento como base del razonamiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las leyes del pensamiento como base del razonamiento lógico universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las leyes del pensamiento y la construcción de tablas de verdad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Construye tablas de verdad para evaluar la validez de argumentos cotidianos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las reglas del pensar: leyes y tablas de verdad.',
      'Analizamos las leyes del pensamiento y construimos tablas de verdad.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Métodos de deducción e inducción lógica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Métodos de deducción e inducción lógica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Métodos de deducción e inducción lógica',
      'Métodos de deducción (modus ponens, conclusión a partir de premisas generales) y métodos de inducción (inducción simple, conclusión general a partir de casos particulares) como dos caminos del razonamiento lógico.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una situación donde usamos inducción (observar y generalizar) y otra donde usamos deducción en nuestra vida, registrandolas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos DEDUCCION E INDUCCION: deducción (modus ponens, conclusión necesaria) e inducción (casos particulares, generalización), para razonar en ambas direcciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un cuadro comparativo entre deducción e inducción con un ejemplo de cada método aplicado a nuestra vida, socializando en clase con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre deducción e inducción? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos ambos métodos como herramientas complementarias del razonamiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la deducción y la inducción como herramientas complementarias del razonamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los métodos de deducción e inducción y sus diferencias fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre deducción e inducción con ejemplos cotidianos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De lo general a lo particular y viceversa: deducción e inducción.',
      'Analizamos los métodos de deducción e inducción y sus diferencias.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Lógica tetraléctica andina: definición y origen
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Lógica tetraléctica andina: definición y origen';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Lógica tetraléctica andina: definición y origen',
      'Lógica tetraléctica andina como forma de entender la realidad mas alla de la dualidad, su origen en conceptos andinos (yanantin, ayni), y diferencias con la dialéctica hegeliana y la lógica formal.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una situación de nuestra comunidad donde no basta una respuesta binaria (si o no) y registramos como la tetraléctica podria ayudarnos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la TETRALECTICA ANDINA: cuatro estados, yanantin (dualidad complementaria), ayni (reciprocidad) y diferencias con la dialéctica, para comprender la realidad andina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo entre tetraléctica andina, dialéctica hegeliana y lógica formal con sus diferencias, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la tetraléctica andina? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la tetraléctica como aporte andino al pensamiento universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la tetraléctica andina como aporte unico al pensamiento universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la tetraléctica andina, su origen, conceptos y diferencias con otras lógicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre tetraléctica, dialéctica y lógica formal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mas alla del blanco y negro: la tetraléctica andina.',
      'Analizamos la lógica tetraléctica andina, su origen y diferencias con otras lógicas.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Cuatro estados de la tetraléctica andina y aplicaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Cuatro estados de la tetraléctica andina y aplicaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Cuatro estados de la tetraléctica andina y aplicaciones',
      'Cuatro estados de la tetraléctica andina (afirmación, negación, combinación, superación o pleresis) y sus aplicaciones prácticas: resolución de conflictos, gestion de recursos, politicas publicas y formación de lideres.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un problema de nuestra escuela y aplicamos los cuatro estados (afirmar, negar, combinar y superar) registrando cada paso en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los CUATRO ESTADOS: afirmación (tesis), negación (antitesis), combinación (sintesis) y superación (pleresis) con sus aplicaciones, para resolver problemas complejos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un proyecto comunitario aplicando los cuatro estados de la tetraléctica a un problema de nuestra unidad educativa, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los cuatro estados? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la tetraléctica como herramienta de transformación comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la tetraléctica andina como herramienta de transformación comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los cuatro estados de la tetraléctica andina y sus aplicaciones prácticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora proyectos comunitarios aplicando los cuatro estados de la tetraléctica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Afirmar, negar, combinar y superar: los cuatro estados.',
      'Analizamos los cuatro estados de la tetraléctica y sus aplicaciones prácticas.',
      'productiva',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Lógica trivalente en la cultura aymara: dimensiones y códigos morales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Lógica trivalente en la cultura aymara: dimensiones y códigos morales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Lógica trivalente en la cultura aymara: dimensiones y códigos morales',
      'Lógica trivalente (verdadero, falso, incierto) en la cultura aymara, tres dimensiones del espacio (Alax Pacha, Aka Pacha, Manqha Pacha) y códigos morales andinos (ama suwa, ama llulla, ama qhella).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una afirmación de nuestra vida que no es claramente verdadera ni falsa (incierto) y registramos como la lógica trivalente la explicaria en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA TRIVALENTE AYMARA: tres valores (verdadero, falso, incierto), dimensiones del espacio y códigos morales, para comprender el pensamiento andino. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un diario de reflexión sobre como aplicamos los códigos morales andinos (ama suwa, ama llulla, ama qhella) en nuestra vida, socializando con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la lógica trivalente aymara? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la lógica trivalente como aporte al pensamiento universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la lógica trivalente aymara como aporte al pensamiento universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la lógica trivalente, las dimensiones del espacio andino y los códigos morales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora diarios de reflexión sobre códigos morales andinos en su vida cotidiana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres valores de verdad: la lógica trivalente aymara.',
      'Analizamos la lógica trivalente aymara, las dimensiones del espacio y códigos morales.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Lógica del quechua y aymara: futurología y probabilidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Lógica del quechua y aymara: futurología y probabilidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Lógica del quechua y aymara: futurología y probabilidad',
      'Lógica del quechua y aymara: sufijos verbales que expresan certeza, posibilidad e incertidumbre, futurología como ciencia del futuro, y la relación con la probabilidad en situaciones donde el resultado es desconocido.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una palabra en quechua o aymara que exprese incertidumbre o probabilidad y registramos su significado y uso en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA QUECHUA-AYMARA: sufijos verbales (certeza, posibilidad, incertidumbre), futurología y probabilidad, para pensar el futuro con precisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una tabla con sufijos quechuas o aymaras de certeza, posibilidad e incertidumbre con ejemplos de nuestra vida, y lo socializamos con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la lógica quechua y aymara? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos nuestras lenguas como portadoras de pensamiento lógico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las lenguas quechua y aymara como portadoras de pensamiento lógico propio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la lógica del quechua y aymara, la futurología y la relación con la probabilidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora tablas con sufijos quechuas o aymaras de certeza, posibilidad e incertidumbre.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar el futuro: lógica, probabilidad e incertidumbre.',
      'Analizamos la lógica del quechua y aymara y su relación con la probabilidad.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Lenguaje, pensamiento y trivalencia en quechua y aymara
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Lenguaje, pensamiento y trivalencia en quechua y aymara';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Lenguaje, pensamiento y trivalencia en quechua y aymara',
      'Relación entre lenguaje y pensamiento en quechua y aymara, sufijos de certeza (ji/wa) e incertidumbre (cha/ki) como expresión de la lógica trivalente, y la trivalencia como aporte al pensamiento universal.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un sufijo de certeza o incertidumbre en quechua o aymara que usamos en nuestra familia y registramos su significado y un ejemplo en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos LENGUAJE Y TRIVALENCIA: sufijos de certeza (ji, wa) e incertidumbre (cha, ki) y relación lenguaje-pensamiento, para valorar nuestras lenguas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una tabla con cinco sufijos quechuas o aymaras de certeza, posibilidad e incertidumbre con ejemplos de nuestra vida, socializando con participación respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre lenguaje y trivalencia? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos nuestras lenguas como portadoras de lógica y filosofía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las lenguas quechua y aymara como portadoras de lógica y filosofía propia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la relación entre lenguaje, pensamiento y trivalencia en quechua y aymara.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora tablas con sufijos de certeza e incertidumbre en quechua y aymara.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El lenguaje que piensa en tres valores: quechua y aymara.',
      'Analizamos la relación entre lenguaje, pensamiento y trivalencia en quechua y aymara.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Teoría del conocimiento: que es y tipos de conocimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Teoría del conocimiento: que es y tipos de conocimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Teoría del conocimiento: que es y tipos de conocimiento',
      'Conocimiento como creencia verdadera justificada (creencia, verdad, justificación), fuentes (percepción, razón, testimonio, intuición) y tipos: empirico, racional, intuitivo y practico.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos tres cosas que sabemos (una empirica, una racional y una practica) y registramos de donde proviene cada conocimiento en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la TEORIA DEL CONOCIMIENTO: creencia verdadera justificada, fuentes (percepción, razón, testimonio) y tipos, para comprender como conocemos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro clasificando conocimientos de nuestra vida segun su tipo (empirico, racional, intuitivo, practico) y lo socializamos con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la teoría del conocimiento? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el conocimiento como herramienta de transformación personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el conocimiento como herramienta de transformación personal y comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende que es el conocimiento, sus fuentes y los distintos tipos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros clasificando conocimientos segun su tipo con ejemplos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Como sabemos lo que sabemos: teoría del conocimiento.',
      'Analizamos que es el conocimiento, sus fuentes y los distintos tipos.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Teorías sobre el origen del conocimiento: empirismo, racionalismo y criticismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Teorías sobre el origen del conocimiento: empirismo, racionalismo y criticismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Teorías sobre el origen del conocimiento: empirismo, racionalismo y criticismo',
      'Teorías del origen del conocimiento: empirismo (Locke, Hume: experiencia sensorial), racionalismo (Descartes, Leibniz: razón e ideas innatas), criticismo (Kant: razón y experiencia) y constructivismo (Piaget, Vygotsky).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual teoría del conocimiento (empirismo, racionalismo o criticismo) nos parece mas convincente y registramos por que en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las TEORIAS DEL CONOCIMIENTO: empirismo (Locke, Hume), racionalismo (Descartes), criticismo (Kant) y constructivismo (Piaget), para debatir. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Creamos en grupos un podcast filosófico sobre una de las teorías con sus filósofos y aplicaciones, socializando en clase con participación creativa y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las teorías del conocimiento? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el debate filosófico como motor del pensamiento crítico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el debate filosófico sobre el conocimiento como motor del pensamiento crítico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el empirismo, racionalismo, criticismo y constructivismo y sus representantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Crea podcasts filosóficos sobre teorías del conocimiento con filósofos y aplicaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De donde viene el conocimiento: empirismo, racionalismo y criticismo.',
      'Comparamos las teorías filosóficas sobre el origen del conocimiento.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Epistemología: definición y problemas clásicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Epistemología: definición y problemas clásicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Epistemología: definición y problemas clásicos',
      'Epistemología como estudio del conocimiento (naturaleza, origen, limites), problemas clásicos: escepticismo (Descartes, Hume) y problema de la inducción (Hume, Popper y el falsacionismo).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre una creencia que teniamos y que cuestionamos al estudiar (noticias, opiniones) y registramos como la epistemología nos ayudo en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la EPISTEMOLOGIA: estudio del conocimiento, escepticismo (Descartes, Hume) y problema de la inducción (Hume, Popper), para comprender los limites del saber. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un ensayo sobre como el escepticismo o el falsacionismo ayudan a evaluar noticias o información en redes, socializando con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la epistemología? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el cuestionamiento epistemológico como defensa contra la desinformación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el cuestionamiento epistemológico como defensa contra la desinformación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la epistemología, el escepticismo y el problema de la inducción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre escepticismo y falsacionismo aplicados a redes sociales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los limites del saber: epistemología y problemas clásicos.',
      'Analizamos la epistemología y sus problemas clásicos: escepticismo e inducción.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Conocimiento a priori, a posteriori y conocimiento científico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Conocimiento a priori, a posteriori y conocimiento científico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Conocimiento a priori, a posteriori y conocimiento científico',
      'Conocimiento a priori (independiente de experiencia, Kant) y a posteriori (por experiencia, Locke), y el conocimiento científico: método inductivo (Bacon), falsacionismo (Popper) y revoluciones científicas (Kuhn).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un conocimiento a priori (matematica) y uno a posteriori (experiencia) de nuestra vida y registramos la diferencia en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos A PRIORI Y A POSTERIORI: a priori (Kant, razón), a posteriori (Locke, experiencia) y conocimiento científico (Bacon, Popper, Kuhn), para comprender el saber. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Escribimos en parejas un ensayo sobre como se relacionan el conocimiento a priori y a posteriori en nuestra comprensión del mundo, socializando en clase con participación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre a priori, a posteriori y ciencia? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el método científico como herramienta de conocimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el método científico como herramienta de conocimiento riguroso y confiable.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el conocimiento a priori, a posteriori y el método científico con sus autores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre a priori, a posteriori y su relación en la comprensión del mundo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Antes y despues de la experiencia: a priori, a posteriori y ciencia.',
      'Analizamos el conocimiento a priori, a posteriori y el método científico.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Lógica dialéctica: que es y su historia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Lógica dialéctica: que es y su historia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Lógica dialéctica: que es y su historia',
      'Lógica dialéctica como método que examina relaciones dinamicas entre opuestos, su historia: Platón (dialéctica socrática), Hegel (tesis-antitesis-sintesis) y Marx (dialéctica materialista, lucha de clases).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una contradicción en nuestra comunidad (necesidad vs recurso) y registramos como la dialéctica podria resolverla en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA DIALECTICA: relaciones dinamicas entre opuestos, Platón (socrática), Hegel (tesis-antitesis-sintesis) y Marx (materialista), para comprender el cambio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo entre la dialéctica de Platón, Hegel y Marx con sus conceptos clave y diferencias, socializando en clase con participación analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la lógica dialéctica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la dialéctica como herramienta para entender el cambio social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la dialéctica como herramienta para entender el cambio y las contradicciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la lógica dialéctica y su historia desde Platón hasta Marx.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos sobre la dialéctica de Platón, Hegel y Marx.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las contradicciones que mueven el mundo: dialéctica.',
      'Analizamos la lógica dialéctica, su historia desde Platón hasta Marx.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Principios y método de la lógica dialéctica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Principios y método de la lógica dialéctica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Principios y método de la lógica dialéctica',
      'Principios de la dialéctica (unidad y lucha de contrarios, transformación de cantidad en calidad) y el método dialéctico (tesis, antitesis, sintesis) como herramienta de pensamiento crítico para resolver problemas.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Aplicamos el método dialéctico a un problema de nuestra vida (tesis, antitesis y sintesis) y registramos cada paso en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los PRINCIPIOS Y METODO DIALECTICO: unidad y lucha de contrarios, transformación cantidad-calidad y método tesis-antitesis-sintesis, para resolver problemas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cartel del método dialéctico con tesis, antitesis y sintesis aplicado a un problema de nuestra comunidad, socializando con participación creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los principios y método dialéctico? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la dialéctica como herramienta de pensamiento crítico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la dialéctica como herramienta de pensamiento crítico y transformación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los principios de la dialéctica y el método dialéctico con sus etapas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora carteles del método dialéctico aplicados a problemas comunitarios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tesis, antitesis, sintesis: el método dialéctico en acción.',
      'Analizamos los principios y el método de la dialéctica como herramienta crítica.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Dialéctica hegeliana vs dialéctica materialista de Marx
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Dialéctica hegeliana vs dialéctica materialista de Marx';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Dialéctica hegeliana vs dialéctica materialista de Marx',
      'Diferencias entre la dialéctica hegeliana (idealista, espiritu absoluto, ideas como motor) y la dialéctica materialista de Marx (material, condiciones economicas, lucha de clases) como dos formas de entender el cambio.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un cambio en nuestra comunidad (economico o social) y analizamos si se explica mejor por ideas (Hegel) o condiciones materiales (Marx) en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las DIALECTICAS: hegeliana (idealista, espiritu, ideas, tesis-antitesis-sintesis) y materialista (Marx, condiciones economicas), para comprender el cambio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo entre la dialéctica hegeliana y la materialista con sus conceptos y diferencias, socializando en clase con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las dos dialécticas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el debate filosófico como herramienta de análisis social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el debate filosófico como herramienta de análisis social y crítico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las diferencias entre la dialéctica hegeliana y la materialista de Marx.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre dialéctica hegeliana y materialista con conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ideas o materia: dos dialécticas para entender el cambio.',
      'Comparamos la dialéctica hegeliana y la materialista de Marx y sus diferencias.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La dialéctica como herramienta de pensamiento crítico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='La dialéctica como herramienta de pensamiento crítico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'La dialéctica como herramienta de pensamiento crítico',
      'Dialéctica como herramienta practica para el pensamiento crítico: resolución de conflictos (sintesis que integra opuestos), toma de decisiones equilibradas y autocrítica para el crecimiento personal.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un conflicto en nuestra vida (familiar o escolar) y aplicamos la dialéctica para buscar una sintesis, registrando el proceso en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la DIALECTICA COMO HERRAMIENTA: resolución de conflictos (sintesis), decisiones equilibradas, autocritica y crecimiento personal, para pensar criticamente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Analizamos en grupos el chaqueo en Bolivia desde la dialéctica (tesis, antitesis, sintesis) y elaboramos un informe, socializando con participación crítica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la dialéctica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el pensamiento dialéctico como practica de transformación personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el pensamiento dialéctico como practica de transformación personal y social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la dialéctica como herramienta de pensamiento crítico y resolución de conflictos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora informes sobre problemas ambientales desde la perspectiva dialéctica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar criticamente con la dialéctica: conflicto y sintesis.',
      'Aplicamos la dialéctica como herramienta de pensamiento crítico en nuestra vida.',
      'integrada',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
