-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Cosmovisiones, Filosofía y Psicología · 5° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2025 (Cosmovisiones, Filosofía y Psicología, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Historia de la filosofia en Bolivia: precolonial, colonial y republicana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Historia de la filosofia en Bolivia: precolonial, colonial y republicana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Historia de la filosofia en Bolivia: precolonial, colonial y republicana',
      'Historia de la filosofia boliviana: etapa precolonial (cosmovisiones indigenas), colonial (escolastica, adaptacion) y republicana (liberalismo, nacionalismo, indianismo) y su evolucion hasta hoy.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos a que etapa de la filosofia boliviana pertenece una tradicion de nuestra comunidad (precolonial, colonial o republicana) y registramos el por que en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la HISTORIA DE LA FILOSOFIA BOLIVIANA: precolonial, colonial (escolastica) y republicana (liberalismo, indianismo), para comprender nuestro pensamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una linea de tiempo de la filosofia boliviana con sus cuatro etapas y un ejemplo de cada una, y la socializamos en clase con participacion ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la filosofia boliviana? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos nuestra filosofia como construccion historica propia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la filosofia boliviana como construccion historica propia y diversa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las etapas de la historia de la filosofia boliviana y sus caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora lineas de tiempo sobre la filosofia boliviana con etapas y ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar desde Bolivia: la historia de nuestra filosofia.',
      'Recorremos las etapas de la filosofia boliviana desde lo precolonial hasta hoy.',
      'cultural',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Filosofos bolivianos destacados: Mendoza, Arguedas y Tamayo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Filosofos bolivianos destacados: Mendoza, Arguedas y Tamayo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Filosofos bolivianos destacados: Mendoza, Arguedas y Tamayo',
      'Aportes de Jaime Mendoza (lo telurico, Macizo boliviano), Alcides Arguedas (Raza de Bronce, identidad) y Franz Tamayo (Creacion de la Pedagogia Nacional, energia nacional, caracter nacional).',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Investigamos cual filosofo boliviano (Mendoza, Arguedas o Tamayo) nos parece mas relevante y registramos dos razones con ejemplos de sus ideas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a los FILOSOFOS BOLIVIANOS: Mendoza (lo telurico), Arguedas (identidad) y Tamayo (energia nacional) con sus obras, para comprender nuestro pensamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo de los tres filosofos con sus obras, conceptos clave y aportes, y lo socializamos en clase con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los filosofos bolivianos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el pensamiento boliviano como aporte a la identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el pensamiento de los filosofos bolivianos como aporte a nuestra identidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los aportes de Mendoza, Arguedas y Tamayo a la filosofia e identidad boliviana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos sobre filosofos bolivianos con obras y conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestros pensadores: Mendoza, Arguedas y Tamayo.',
      'Analizamos los aportes de tres filosofos bolivianos a la identidad nacional.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Filosofos bolivianos: Francovich, Reinaga, Zavaleta y Bautista
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Filosofos bolivianos: Francovich, Reinaga, Zavaleta y Bautista';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Filosofos bolivianos: Francovich, Reinaga, Zavaleta y Bautista',
      'Aportes de Francovich (critica al eurocentrismo), Fausto Reinaga (indianismo, Revolucion India), René Zavaleta (abigarrado, estructura en movimiento) y Juan José Bautista (descolonizacion, pensar desde America).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual idea de estos filosofos (indianismo, abigarrado o descolonizacion) nos parece mas relevante para Bolivia hoy y registramos el por que en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos a los FILOSOFOS CONTEMPORANEOS: Francovich, Reinaga, Zavaleta y Bautista con sus conceptos clave y aportes, para pensar desde America. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un mapa conceptual sobre un filosofo boliviano contemporaneo con sus conceptos y aportes, y lo socializamos en clase con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los filosofos contemporaneos? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el pensamiento critico como compromiso con Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el pensamiento critico boliviano como compromiso con la transformacion social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los aportes de Francovich, Reinaga, Zavaleta y Bautista a la filosofia boliviana.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas conceptuales sobre filosofos bolivianos contemporaneos con conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar desde America: Reinaga, Zavaleta y Bautista.',
      'Analizamos los aportes de filosofos bolivianos contemporaneos y su pensamiento critico.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Estado Plurinacional y descolonizacion en Bolivia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Estado Plurinacional y descolonizacion en Bolivia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Estado Plurinacional y descolonizacion en Bolivia',
      'Estado Plurinacional como reconocimiento de la diversidad cultural (Const. 2009), descolonizacion como liberacion de formas de pensamiento impuestas, y la profundizacion del proyecto plurinacional segun Tapia.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una expresion de colonizacion en nuestra vida cotidiana (frases, actitudes) y registramos como podemos descolonizarla en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos el ESTADO PLURINACIONAL Y DESCOLONIZACION: diversidad (Const. 2009), liberacion mental y profundizacion segun Tapia, para construir sociedad equitativa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una obra artistica (poesia, cancion o dibujo) sobre la descolonizacion y su impacto, y la socializamos con participacion creativa y comprometida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre el Estado Plurinacional y descolonizacion? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la descolonizacion como compromiso cotidiano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la descolonizacion como compromiso cotidiano con la justicia y la diversidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el Estado Plurinacional, la descolonizacion y la profundizacion del proyecto plurinacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora obras artisticas sobre descolonizacion con impacto en educacion y sociedad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descolonizar el pensamiento: el Estado Plurinacional.',
      'Analizamos el Estado Plurinacional y el proceso de descolonizacion en Bolivia.',
      'productiva',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Introduccion a la logica: importancia y utilidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Introduccion a la logica: importancia y utilidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Introduccion a la logica: importancia y utilidad',
      'Logica como rama de la filosofia que estudia el razonamiento correcto, su importancia (pensamiento critico, evaluar argumentos, detectar falacias) y su utilidad en matematica, ciencias, derecho, informatica y vida cotidiana.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una situacion de nuestra vida donde usamos logica (compras, planificacion o debates) y registramos como nos ayudo en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA: rama de la filosofia, razonamiento correcto, pensamiento critico y aplicaciones en matematica y derecho, para pensar con orden. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un mapa mental sobre la importancia y utilidad de la logica con ejemplos de nuestra vida, y lo socializamos en clase con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la importancia de la logica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la logica como herramienta para el pensamiento critico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la logica como herramienta fundamental para el pensamiento critico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la importancia y utilidad de la logica en diversas areas del conocimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mapas mentales sobre la importancia y utilidad de la logica con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar con orden: la importancia de la logica.',
      'Analizamos la importancia y utilidad de la logica en la vida cotidiana y academica.',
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
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Argumentos, premisas, conclusiones: validez y verdad',
      'Argumentos como conjunto de premisas que apoyan una conclusion, diferencia entre validez (estructura logica correcta) y verdad (correspondencia con la realidad), y argumentos solidos (validos y verdaderos).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Construimos un argumento con dos premisas y una conclusion sobre un tema de nuestra vida (estudio o deportes) y registramos si es valido y verdadero en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los ARGUMENTOS: premisas (razones), conclusion, validez (estructura), verdad (realidad) y solidez, para razonar con rigor en nuestra vida cotidiana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Construimos en grupos tres argumentos (valido, invalido y solido) sobre temas cotidianos y los socializamos en clase con participacion analitica y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre argumentos, validez y verdad? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el razonamiento logico como base del pensamiento riguroso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el razonamiento logico como base del pensamiento riguroso y honesto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la estructura de los argumentos y la diferencia entre validez y verdad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Construye argumentos con premisas y conclusiones sobre temas cotidianos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Argumentos validos y verdaderos: premisas y conclusiones.',
      'Analizamos la estructura de los argumentos y la diferencia entre validez y verdad.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Proposiciones, axiomas y deduccion logica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Proposiciones, axiomas y deduccion logica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Proposiciones, axiomas y deduccion logica',
      'Proposiciones (afirmaciones verdaderas o falsas, simples y compuestas), axiomas (verdades aceptadas sin demostracion) y deduccion (conclusion a partir de premisas generales) como conceptos fundamentales de la logica.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos tres proposiciones de nuestra vida (verdaderas o falsas) y un axioma que aceptamos sin demostracion, registrandolos en el cuaderno con sus valores de verdad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos PROPOSICIONES Y DEDUCCION: proposiciones (simples, compuestas), axiomas (verdades aceptadas) y deduccion de lo general a lo particular, para razonar con rigor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un cuadro con tres proposiciones, un axioma y un ejemplo de deduccion de nuestra vida, y lo socializamos en clase con participacion ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre proposiciones, axiomas y deduccion? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la deduccion como herramienta de razonamiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la deduccion como herramienta de razonamiento riguroso y claro.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las proposiciones, los axiomas y el proceso de deduccion logica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros con proposiciones, axiomas y ejemplos de deduccion cotidiana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De lo general a lo particular: proposiciones y deduccion.',
      'Analizamos las proposiciones, los axiomas y el razonamiento deductivo.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Silogismos y falacias: razonamiento y errores logicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=1
      AND titulo='Silogismos y falacias: razonamiento y errores logicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',1,
      'Silogismos y falacias: razonamiento y errores logicos',
      'Silogismos como razonamiento deductivo (premisa mayor, premisa menor, conclusion) y falacias como errores de razonamiento (ad hominem, pendiente resbaladiza, generalizacion apresurada) que parecen validos pero no lo son.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una falacia que hemos escuchado en nuestra vida (ad hominem o generalizacion) y registramos por que es un error en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos SILOGISMOS Y FALACIAS: silogismo (premisa mayor, menor, conclusion) y errores como ad hominem o generalizacion, para razonar correctamente y evitar errores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Investigamos en grupos falacias comunes en nuestro entorno (escuela, redes) y elaboramos un cuadro con definicion y ejemplo, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre silogismos y falacias? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la identificacion de falacias como defensa del pensamiento critico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la identificacion de falacias como defensa del pensamiento critico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los silogismos y las falacias mas comunes y sus caracteristicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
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
-- T2 · Logica simbollica: lenguaje simbollico y conectores logicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Logica simbollica: lenguaje simbollico y conectores logicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Logica simbollica: lenguaje simbollico y conectores logicos',
      'Logica simbollica como uso de simbollos para expresar ideas con precision, conectores logicos (conjuncion, disyuncion, negacion, implicacion, bicondicional) y proposiciones simples y compuestas con sus tablas de verdad.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Traducimos una frase de nuestra vida a simbollos logicos (conjuncion o disyuncion) y registramos su valor de verdad en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA SIMBOLLICA: lenguaje simbollico, conectores (conjuncion, disyuncion, negacion, implicacion) y tablas de verdad, para razonar con precision. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas cuatro ejemplos de proposiciones compuestas con conectores logicos y situaciones de nuestra vida, y lo socializamos en clase con participacion. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la logica simbollica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el lenguaje simbollico como herramienta de precision y claridad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el lenguaje simbollico como herramienta de precision y claridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la logica simbollica, los conectores logicos y las tablas de verdad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora ejemplos de proposiciones compuestas con conectores logicos y tablas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Simbolos que piensan: el lenguaje de la logica moderna.',
      'Analizamos el lenguaje simbollico y los conectores logicos con sus tablas.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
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
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Leyes del pensamiento y tablas de verdad',
      'Leyes del pensamiento (identidad, no contradiccion, tercero excluido, razon suficiente) y tablas de verdad como herramienta para evaluar la validez de argumentos mediante todas las combinaciones posibles.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una de las leyes del pensamiento (identidad o no contradiccion) en un ejemplo de nuestra vida y registramos como la aplicamos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las LEYES DEL PENSAMIENTO: identidad, no contradiccion, tercero excluido y razon suficiente con tablas de verdad, para evaluar argumentos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Construimos en grupos una tabla de verdad para un argumento de nuestra vida y verificamos si es valido, socializando los resultados en clase con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las leyes del pensamiento y tablas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos las leyes del pensamiento como base del razonamiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las leyes del pensamiento como base del razonamiento logico universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las leyes del pensamiento y la construccion de tablas de verdad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Construye tablas de verdad para evaluar la validez de argumentos cotidianos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las reglas del pensar: leyes y tablas de verdad.',
      'Analizamos las leyes del pensamiento y construimos tablas de verdad.',
      'investigativa',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Metodos de deduccion e induccion logica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Metodos de deduccion e induccion logica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Metodos de deduccion e induccion logica',
      'Metodos de deduccion (modus ponens, conclusion a partir de premisas generales) y metodos de induccion (induccion simple, conclusion general a partir de casos particulares) como dos caminos del razonamiento logico.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una situacion donde usamos induccion (observar y generalizar) y otra donde usamos deduccion en nuestra vida, registrandolas en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos DEDUCCION E INDUCCION: deduccion (modus ponens, conclusion necesaria) e induccion (casos particulares, generalizacion), para razonar en ambas direcciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en parejas un cuadro comparativo entre deduccion e induccion con un ejemplo de cada metodo aplicado a nuestra vida, socializando en clase con participacion. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre deduccion e induccion? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos ambos metodos como herramientas complementarias del razonamiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la deduccion y la induccion como herramientas complementarias del razonamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los metodos de deduccion e induccion y sus diferencias fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre deduccion e induccion con ejemplos cotidianos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De lo general a lo particular y viceversa: deduccion e induccion.',
      'Analizamos los metodos de deduccion e induccion y sus diferencias.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Logica tetralectica andina: definicion y origen
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Logica tetralectica andina: definicion y origen';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Logica tetralectica andina: definicion y origen',
      'Logica tetralectica andina como forma de entender la realidad mas alla de la dualidad, su origen en conceptos andinos (yanantin, ayni), y diferencias con la dialectica hegeliana y la logica formal.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una situacion de nuestra comunidad donde no basta una respuesta binaria (si o no) y registramos como la tetralectica podria ayudarnos en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la TETRALECTICA ANDINA: cuatro estados, yanantin (dualidad complementaria), ayni (reciprocidad) y diferencias con la dialectica, para comprender la realidad andina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo entre tetralectica andina, dialectica hegeliana y logica formal con sus diferencias, socializando con participacion respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la tetralectica andina? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la tetralectica como aporte andino al pensamiento universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la tetralectica andina como aporte unico al pensamiento universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la tetralectica andina, su origen, conceptos y diferencias con otras logicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre tetralectica, dialectica y logica formal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mas alla del blanco y negro: la tetralectica andina.',
      'Analizamos la logica tetralectica andina, su origen y diferencias con otras logicas.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Cuatro estados de la tetralectica andina y aplicaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Cuatro estados de la tetralectica andina y aplicaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Cuatro estados de la tetralectica andina y aplicaciones',
      'Cuatro estados de la tetralectica andina (afirmacion, negacion, combinacion, superacion o pleresis) y sus aplicaciones practicas: resolucion de conflictos, gestion de recursos, politicas publicas y formacion de lideres.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un problema de nuestra escuela y aplicamos los cuatro estados (afirmar, negar, combinar y superar) registrando cada paso en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los CUATRO ESTADOS: afirmacion (tesis), negacion (antitesis), combinacion (sintesis) y superacion (pleresis) con sus aplicaciones, para resolver problemas complejos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un proyecto comunitario aplicando los cuatro estados de la tetralectica a un problema de nuestra unidad educativa, socializando con participacion. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los cuatro estados? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la tetralectica como herramienta de transformacion comunitaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la tetralectica andina como herramienta de transformacion comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los cuatro estados de la tetralectica andina y sus aplicaciones practicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora proyectos comunitarios aplicando los cuatro estados de la tetralectica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Afirmar, negar, combinar y superar: los cuatro estados.',
      'Analizamos los cuatro estados de la tetralectica y sus aplicaciones practicas.',
      'productiva',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Logica trivalente en la cultura aymara: dimensiones y codigos morales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Logica trivalente en la cultura aymara: dimensiones y codigos morales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Logica trivalente en la cultura aymara: dimensiones y codigos morales',
      'Logica trivalente (verdadero, falso, incierto) en la cultura aymara, tres dimensiones del espacio (Alax Pacha, Aka Pacha, Manqha Pacha) y codigos morales andinos (ama suwa, ama llulla, ama qhella).',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una afirmacion de nuestra vida que no es claramente verdadera ni falsa (incierto) y registramos como la logica trivalente la explicaria en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA TRIVALENTE AYMARA: tres valores (verdadero, falso, incierto), dimensiones del espacio y codigos morales, para comprender el pensamiento andino. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un diario de reflexion sobre como aplicamos los codigos morales andinos (ama suwa, ama llulla, ama qhella) en nuestra vida, socializando con participacion. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la logica trivalente aymara? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la logica trivalente como aporte al pensamiento universal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la logica trivalente aymara como aporte al pensamiento universal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la logica trivalente, las dimensiones del espacio andino y los codigos morales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora diarios de reflexion sobre codigos morales andinos en su vida cotidiana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres valores de verdad: la logica trivalente aymara.',
      'Analizamos la logica trivalente aymara, las dimensiones del espacio y codigos morales.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Logica del quechua y aymara: futurologia y probabilidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=2
      AND titulo='Logica del quechua y aymara: futurologia y probabilidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Logica del quechua y aymara: futurologia y probabilidad',
      'Logica del quechua y aymara: sufijos verbales que expresan certeza, posibilidad e incertidumbre, futurologia como ciencia del futuro, y la relacion con la probabilidad en situaciones donde el resultado es desconocido.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una palabra en quechua o aymara que exprese incertidumbre o probabilidad y registramos su significado y uso en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA QUECHUA-AYMARA: sufijos verbales (certeza, posibilidad, incertidumbre), futurologia y probabilidad, para pensar el futuro con precision. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una tabla con sufijos quechuas o aymaras de certeza, posibilidad e incertidumbre con ejemplos de nuestra vida, y lo socializamos con participacion respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la logica quechua y aymara? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos nuestras lenguas como portadoras de pensamiento logico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las lenguas quechua y aymara como portadoras de pensamiento logico propio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la logica del quechua y aymara, la futurologia y la relacion con la probabilidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora tablas con sufijos quechuas o aymaras de certeza, posibilidad e incertidumbre.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar el futuro: logica, probabilidad e incertidumbre.',
      'Analizamos la logica del quechua y aymara y su relacion con la probabilidad.',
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
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',2,
      'Lenguaje, pensamiento y trivalencia en quechua y aymara',
      'Relacion entre lenguaje y pensamiento en quechua y aymara, sufijos de certeza (ji/wa) e incertidumbre (cha/ki) como expresion de la logica trivalente, y la trivalencia como aporte al pensamiento universal.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un sufijo de certeza o incertidumbre en quechua o aymara que usamos en nuestra familia y registramos su significado y un ejemplo en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos LENGUAJE Y TRIVALENCIA: sufijos de certeza (ji, wa) e incertidumbre (cha, ki) y relacion lenguaje-pensamiento, para valorar nuestras lenguas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos una tabla con cinco sufijos quechuas o aymaras de certeza, posibilidad e incertidumbre con ejemplos de nuestra vida, socializando con participacion respetuosa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre lenguaje y trivalencia? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos nuestras lenguas como portadoras de logica y filosofia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora las lenguas quechua y aymara como portadoras de logica y filosofia propia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la relacion entre lenguaje, pensamiento y trivalencia en quechua y aymara.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora tablas con sufijos de certeza e incertidumbre en quechua y aymara.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El lenguaje que piensa en tres valores: quechua y aymara.',
      'Analizamos la relacion entre lenguaje, pensamiento y trivalencia en quechua y aymara.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Teoria del conocimiento: que es y tipos de conocimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Teoria del conocimiento: que es y tipos de conocimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Teoria del conocimiento: que es y tipos de conocimiento',
      'Conocimiento como creencia verdadera justificada (creencia, verdad, justificacion), fuentes (percepcion, razon, testimonio, intuicion) y tipos: empirico, racional, intuitivo y practico.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos tres cosas que sabemos (una empirica, una racional y una practica) y registramos de donde proviene cada conocimiento en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la TEORIA DEL CONOCIMIENTO: creencia verdadera justificada, fuentes (percepcion, razon, testimonio) y tipos, para comprender como conocemos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro clasificando conocimientos de nuestra vida segun su tipo (empirico, racional, intuitivo, practico) y lo socializamos con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la teoria del conocimiento? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el conocimiento como herramienta de transformacion personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el conocimiento como herramienta de transformacion personal y comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende que es el conocimiento, sus fuentes y los distintos tipos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros clasificando conocimientos segun su tipo con ejemplos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Como sabemos lo que sabemos: teoria del conocimiento.',
      'Analizamos que es el conocimiento, sus fuentes y los distintos tipos.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Teorias sobre el origen del conocimiento: empirismo, racionalismo y criticismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Teorias sobre el origen del conocimiento: empirismo, racionalismo y criticismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Teorias sobre el origen del conocimiento: empirismo, racionalismo y criticismo',
      'Teorias del origen del conocimiento: empirismo (Locke, Hume: experiencia sensorial), racionalismo (Descartes, Leibniz: razon e ideas innatas), criticismo (Kant: razon y experiencia) y constructivismo (Piaget, Vygotsky).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos cual teoria del conocimiento (empirismo, racionalismo o criticismo) nos parece mas convincente y registramos por que en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las TEORIAS DEL CONOCIMIENTO: empirismo (Locke, Hume), racionalismo (Descartes), criticismo (Kant) y constructivismo (Piaget), para debatir. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Creamos en grupos un podcast filosofico sobre una de las teorias con sus filosofos y aplicaciones, socializando en clase con participacion creativa y ordenada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las teorias del conocimiento? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el debate filosofico como motor del pensamiento critico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el debate filosofico sobre el conocimiento como motor del pensamiento critico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el empirismo, racionalismo, criticismo y constructivismo y sus representantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Crea podcasts filosoficos sobre teorias del conocimiento con filosofos y aplicaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De donde viene el conocimiento: empirismo, racionalismo y criticismo.',
      'Comparamos las teorias filosoficas sobre el origen del conocimiento.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Epistemologia: definicion y problemas clasicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Epistemologia: definicion y problemas clasicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Epistemologia: definicion y problemas clasicos',
      'Epistemologia como estudio del conocimiento (naturaleza, origen, limites), problemas clasicos: escepticismo (Descartes, Hume) y problema de la induccion (Hume, Popper y el falsacionismo).',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Reflexionamos sobre una creencia que teniamos y que cuestionamos al estudiar (noticias, opiniones) y registramos como la epistemologia nos ayudo en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la EPISTEMOLOGIA: estudio del conocimiento, escepticismo (Descartes, Hume) y problema de la induccion (Hume, Popper), para comprender los limites del saber. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un ensayo sobre como el escepticismo o el falsacionismo ayudan a evaluar noticias o informacion en redes, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la epistemologia? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el cuestionamiento epistemologico como defensa contra la desinformacion. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el cuestionamiento epistemologico como defensa contra la desinformacion.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la epistemologia, el escepticismo y el problema de la induccion.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre escepticismo y falsacionismo aplicados a redes sociales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los limites del saber: epistemologia y problemas clasicos.',
      'Analizamos la epistemologia y sus problemas clasicos: escepticismo e induccion.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Conocimiento a priori, a posteriori y conocimiento cientifico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Conocimiento a priori, a posteriori y conocimiento cientifico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Conocimiento a priori, a posteriori y conocimiento cientifico',
      'Conocimiento a priori (independiente de experiencia, Kant) y a posteriori (por experiencia, Locke), y el conocimiento cientifico: metodo inductivo (Bacon), falsacionismo (Popper) y revoluciones cientificas (Kuhn).',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un conocimiento a priori (matematica) y uno a posteriori (experiencia) de nuestra vida y registramos la diferencia en el cuaderno con ejemplos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos A PRIORI Y A POSTERIORI: a priori (Kant, razon), a posteriori (Locke, experiencia) y conocimiento cientifico (Bacon, Popper, Kuhn), para comprender el saber. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Escribimos en parejas un ensayo sobre como se relacionan el conocimiento a priori y a posteriori en nuestra comprension del mundo, socializando en clase con participacion. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre a priori, a posteriori y ciencia? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el metodo cientifico como herramienta de conocimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el metodo cientifico como herramienta de conocimiento riguroso y confiable.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende el conocimiento a priori, a posteriori y el metodo cientifico con sus autores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Escribe ensayos sobre a priori, a posteriori y su relacion en la comprension del mundo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Antes y despues de la experiencia: a priori, a posteriori y ciencia.',
      'Analizamos el conocimiento a priori, a posteriori y el metodo cientifico.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Logica dialectica: que es y su historia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Logica dialectica: que es y su historia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Logica dialectica: que es y su historia',
      'Logica dialectica como metodo que examina relaciones dinamicas entre opuestos, su historia: Platon (dialectica socratica), Hegel (tesis-antitesis-sintesis) y Marx (dialectica materialista, lucha de clases).',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos una contradiccion en nuestra comunidad (necesidad vs recurso) y registramos como la dialectica podria resolverla en el cuaderno con un ejemplo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la LOGICA DIALECTICA: relaciones dinamicas entre opuestos, Platon (socratica), Hegel (tesis-antitesis-sintesis) y Marx (materialista), para comprender el cambio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo entre la dialectica de Platon, Hegel y Marx con sus conceptos clave y diferencias, socializando en clase con participacion analitica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la logica dialectica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos la dialectica como herramienta para entender el cambio social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora la dialectica como herramienta para entender el cambio y las contradicciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la logica dialectica y su historia desde Platon hasta Marx.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos sobre la dialectica de Platon, Hegel y Marx.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las contradicciones que mueven el mundo: dialectica.',
      'Analizamos la logica dialectica, su historia desde Platon hasta Marx.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Principios y metodo de la logica dialectica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Principios y metodo de la logica dialectica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Principios y metodo de la logica dialectica',
      'Principios de la dialectica (unidad y lucha de contrarios, transformacion de cantidad en calidad) y el metodo dialectico (tesis, antitesis, sintesis) como herramienta de pensamiento critico para resolver problemas.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Aplicamos el metodo dialectico a un problema de nuestra vida (tesis, antitesis y sintesis) y registramos cada paso en el cuaderno con un ejemplo concreto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los PRINCIPIOS Y METODO DIALECTICO: unidad y lucha de contrarios, transformacion cantidad-calidad y metodo tesis-antitesis-sintesis, para resolver problemas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cartel del metodo dialectico con tesis, antitesis y sintesis aplicado a un problema de nuestra comunidad, socializando con participacion creativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre los principios y metodo dialectico? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos la dialectica como herramienta de pensamiento critico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume la dialectica como herramienta de pensamiento critico y transformacion.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende los principios de la dialectica y el metodo dialectico con sus etapas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora carteles del metodo dialectico aplicados a problemas comunitarios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tesis, antitesis, sintesis: el metodo dialectico en accion.',
      'Analizamos los principios y el metodo de la dialectica como herramienta critica.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Dialectica hegeliana vs dialectica materialista de Marx
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='Dialectica hegeliana vs dialectica materialista de Marx';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'Dialectica hegeliana vs dialectica materialista de Marx',
      'Diferencias entre la dialectica hegeliana (idealista, espiritu absoluto, ideas como motor) y la dialectica materialista de Marx (material, condiciones economicas, lucha de clases) como dos formas de entender el cambio.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un cambio en nuestra comunidad (economico o social) y analizamos si se explica mejor por ideas (Hegel) o condiciones materiales (Marx) en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos las DIALECTICAS: hegeliana (idealista, espiritu, ideas, tesis-antitesis-sintesis) y materialista (Marx, condiciones economicas), para comprender el cambio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos un cuadro comparativo entre la dialectica hegeliana y la materialista con sus conceptos y diferencias, socializando en clase con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre las dos dialecticas? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Valoramos el debate filosofico como herramienta de analisis social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Valora el debate filosofico como herramienta de analisis social y critico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las diferencias entre la dialectica hegeliana y la materialista de Marx.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora cuadros comparativos entre dialectica hegeliana y materialista con conceptos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ideas o materia: dos dialecticas para entender el cambio.',
      'Comparamos la dialectica hegeliana y la materialista de Marx y sus diferencias.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La dialectica como herramienta de pensamiento critico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='5°' AND trimestre=3
      AND titulo='La dialectica como herramienta de pensamiento critico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','5°',3,
      'La dialectica como herramienta de pensamiento critico',
      'Dialectica como herramienta practica para el pensamiento critico: resolucion de conflictos (sintesis que integra opuestos), toma de decisiones equilibradas y autocrítica para el crecimiento personal.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Identificamos un conflicto en nuestra vida (familiar o escolar) y aplicamos la dialectica para buscar una sintesis, registrando el proceso en el cuaderno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos la DIALECTICA COMO HERRAMIENTA: resolucion de conflictos (sintesis), decisiones equilibradas, autocritica y crecimiento personal, para pensar criticamente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Analizamos en grupos el chaqueo en Bolivia desde la dialectica (tesis, antitesis, sintesis) y elaboramos un informe, socializando con participacion critica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Que aprendi sobre la dialectica? ¿Como lo aprendi? ¿Para que me sirve? ¿Que dificultades tuve? Asumimos el pensamiento dialectico como practica de transformacion personal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume el pensamiento dialectico como practica de transformacion personal y social.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende la dialectica como herramienta de pensamiento critico y resolucion de conflictos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora informes sobre problemas ambientales desde la perspectiva dialectica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pensar criticamente con la dialectica: conflicto y sintesis.',
      'Aplicamos la dialectica como herramienta de pensamiento critico en nuestra vida.',
      'integrada',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
