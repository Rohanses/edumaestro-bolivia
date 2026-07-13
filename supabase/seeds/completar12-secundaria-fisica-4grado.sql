-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Física · 4° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Física, 4° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El movimiento y el sistema de referencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='El movimiento y el sistema de referencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'El movimiento y el sistema de referencia',
      'Aborda el movimiento como cambio de posición respecto a un sistema de referencia, con su punto de referencia y su observador. Muestra que todo movimiento es relativo a quien lo observa.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un viaje en el teleférico de La Paz (el pasajero quieto en la cabina, las casas que pasan abajo, otra cabina que se cruza) y discutimos quién se mueve y quién no. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el SISTEMA DE REFERENCIA: la posición, el punto de referencia, el observador y los ejes de coordenadas, para describir el movimiento como un cambio relativo de lugar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Representamos en parejas un mismo desplazamiento visto por dos observadores distintos en un plano cartesiano y exponemos nuestras conclusiones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el sistema de referencia? ¿Cómo lo aprendí? ¿Para qué me sirve al describir viajes? ¿Qué dificultades tuve al ubicar el origen? Comprendemos que el movimiento siempre depende de quién lo observa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la importancia de acordar un punto de referencia común para entenderse.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el movimiento como cambio de posición relativo a un sistema de referencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Ubica la posición de un cuerpo en un sistema de coordenadas y describe su movimiento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Moverse siempre es moverse respecto a algo.',
      'Un mismo cuerpo se mueve o reposa según desde dónde lo miremos.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La trayectoria, el desplazamiento y la distancia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='La trayectoria, el desplazamiento y la distancia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'La trayectoria, el desplazamiento y la distancia',
      'Distingue la trayectoria recorrida, el desplazamiento como magnitud vectorial y la distancia como magnitud escalar. Permite describir con precisión los recorridos de la vida diaria.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del recorrido diario a la escuela (las vueltas por las calles, el atajo por la plaza, el punto de partida y el de llegada) y medimos cuánto caminamos y cuánto avanzamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el DESPLAZAMIENTO Y LA DISTANCIA: la trayectoria seguida, el vector desplazamiento con dirección y la distancia escalar, para diferenciar el camino del avance real. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Trazamos en grupos un recorrido real en un plano a escala, calculamos su distancia y su desplazamiento y presentamos la comparación al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre trayectoria y desplazamiento? ¿Cómo lo aprendí? ¿Para qué me sirve al orientarme? ¿Qué dificultades tuve al distinguirlos? Comprendemos que avanzar poco puede costar un largo recorrido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra orden y honestidad al registrar los recorridos que realiza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Distingue la trayectoria, el desplazamiento vectorial y la distancia escalar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el desplazamiento y la distancia de un recorrido representado a escala.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'No es lo mismo lo que caminamos que lo que avanzamos.',
      'El desplazamiento tiene dirección; la distancia solo mide el camino recorrido.',
      'integrada',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La velocidad y la aceleración del movimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='La velocidad y la aceleración del movimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'La velocidad y la aceleración del movimiento',
      'Define la velocidad como razón de cambio del desplazamiento y la aceleración como razón de cambio de la velocidad, en sus formas media e instantánea. Explica cómo varían los movimientos cotidianos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un viaje en micro por la ciudad (el arranque en el paradero, el tramo parejo por la avenida, el frenado en la esquina) y observamos cuándo cambia nuestra rapidez. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la VELOCIDAD Y LA ACELERACIÓN: la velocidad media e instantánea, la aceleración como cambio de la velocidad y su carácter vectorial, para describir cómo varía el movimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el tiempo y la distancia de un móvil en varios tramos, calculamos su velocidad y aceleración y exponemos los resultados al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la velocidad y la aceleración? ¿Cómo lo aprendí? ¿Para qué me sirve en el transporte? ¿Qué dificultades tuve al calcularlas? Comprendemos que acelerar es cambiar la velocidad, no solo ir rápido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Toma conciencia de la relación entre velocidad y seguridad en el transporte.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la velocidad y la aceleración media e instantánea como razones de cambio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la velocidad y la aceleración de un móvil a partir de datos de tiempo y distancia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Qué tan rápido vamos y qué tanto cambiamos.',
      'La velocidad mide el avance; la aceleración, cómo cambia ese avance.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La clasificación del movimiento según su trayectoria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='La clasificación del movimiento según su trayectoria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'La clasificación del movimiento según su trayectoria',
      'Clasifica los movimientos según su trayectoria en rectilíneos, circulares, parabólicos y ondulatorios. Ayuda a reconocer y nombrar los distintos movimientos del entorno.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de movimientos que vemos a diario (la naranja que cae del árbol, la rueda de la bicicleta que gira, la pelota que se lanza en el recreo) y observamos el camino que sigue cada uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la CLASIFICACIÓN DEL MOVIMIENTO: los movimientos rectilíneo, circular, parabólico y ondulatorio según su trayectoria, para reconocer y nombrar los movimientos del entorno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un mural con ejemplos del entorno para cada tipo de movimiento y lo exponemos a la comunidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre los tipos de movimiento? ¿Cómo lo aprendí? ¿Para qué me sirve al observar mi entorno? ¿Qué dificultades tuve al clasificarlos? Reconocemos que cada movimiento traza una trayectoria que lo identifica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra curiosidad por observar y clasificar los movimientos de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la clasificación de los movimientos según su trayectoria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Identifica y clasifica movimientos del entorno según la trayectoria que describen.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada cuerpo dibuja su propio camino al moverse.',
      'Rectas, círculos y curvas distinguen los tipos de movimiento.',
      'ludica',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El movimiento rectilíneo uniforme (MRU)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='El movimiento rectilíneo uniforme (MRU)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'El movimiento rectilíneo uniforme (MRU)',
      'Estudia el movimiento en línea recta con velocidad constante, donde el móvil recorre distancias iguales en tiempos iguales. Explica los tramos de viaje a rapidez pareja.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un viaje en flota por la carretera La Paz-Oruro (el tramo llano y recto donde el chofer mantiene la aguja fija) y calculamos cuánto se avanza en cada intervalo de tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MOVIMIENTO RECTILÍNEO UNIFORME: la trayectoria recta, la velocidad constante y la relación entre distancia, velocidad y tiempo, para describir recorridos a rapidez pareja. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el movimiento de un móvil a velocidad constante, registramos distancias y tiempos en una tabla y presentamos la relación hallada al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el MRU? ¿Cómo lo aprendí? ¿Para qué me sirve al calcular viajes? ¿Qué dificultades tuve con la fórmula? Comprendemos que a velocidad constante la distancia y el tiempo son proporcionales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la exactitud al medir y registrar datos de movimiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el MRU y la relación entre distancia, velocidad y tiempo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Resuelve situaciones de MRU calculando distancia, velocidad o tiempo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Avanzar en línea recta y sin cambiar de ritmo.',
      'En el MRU la velocidad no cambia y la trayectoria es recta.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las gráficas del movimiento rectilíneo uniforme
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='Las gráficas del movimiento rectilíneo uniforme';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'Las gráficas del movimiento rectilíneo uniforme',
      'Analiza las gráficas posición-tiempo y velocidad-tiempo del MRU y su interpretación mediante la pendiente. Permite leer el movimiento en sus representaciones gráficas.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de los datos de un viaje a velocidad constante (los kilómetros marcados en cada minuto por el tablero de un vehículo) y los llevamos a una gráfica para ver su forma. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las GRÁFICAS DEL MRU: la recta de posición-tiempo, la línea horizontal de velocidad-tiempo y la pendiente como velocidad, para interpretar el movimiento uniforme. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en parejas las gráficas del MRU con datos reales en papel milimetrado, interpretamos su pendiente y las exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí al graficar el MRU? ¿Cómo lo aprendí? ¿Para qué me sirve al analizar datos? ¿Qué dificultades tuve con la pendiente? Reconocemos que una gráfica cuenta el movimiento de un vistazo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la representación gráfica como forma clara de comunicar datos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Interpreta las gráficas posición-tiempo y velocidad-tiempo del MRU.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Elabora e interpreta gráficas del MRU y obtiene la velocidad de la pendiente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leer un viaje parejo en una gráfica.',
      'La recta de posición-tiempo revela la velocidad del MRU.',
      'integrada',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El movimiento rectilíneo uniformemente variado (MRUV)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='El movimiento rectilíneo uniformemente variado (MRUV)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'El movimiento rectilíneo uniformemente variado (MRUV)',
      'Presenta el movimiento en línea recta con aceleración constante, donde la velocidad cambia de manera uniforme. Explica los arranques y frenados de los vehículos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un experimento con una gota de agua que cae en aceite dentro de una probeta, midiendo con el cronómetro el tiempo entre marcas iguales, y notamos que avanza cada vez más rápido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MOVIMIENTO RECTILÍNEO UNIFORMEMENTE VARIADO: la aceleración constante, el cambio uniforme de la velocidad y sus fórmulas, para explicar arranques y frenados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Realizamos en grupos el experimento de la gota en aceite, registramos tiempos y distancias y presentamos la aceleración hallada a la comunidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el MRUV? ¿Cómo lo aprendí? ¿Para qué me sirve al entender los vehículos? ¿Qué dificultades tuve con las fórmulas? Comprendemos que una aceleración constante cambia la velocidad sin cesar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actúa con rigor y paciencia al tomar mediciones experimentales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el MRUV y el papel de la aceleración constante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Resuelve situaciones de MRUV aplicando sus ecuaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando la velocidad cambia paso a paso.',
      'En el MRUV la aceleración es constante y la velocidad varía uniformemente.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las gráficas del MRUV y la seguridad vial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=1
      AND titulo='Las gráficas del MRUV y la seguridad vial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',1,
      'Las gráficas del MRUV y la seguridad vial',
      'Analiza las gráficas del MRUV y aplica la aceleración al frenado de los vehículos y la distancia de seguridad. Vincula la física del movimiento con el cuidado de la vida en las vías.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la distancia de frenado en el transporte (la regla de los tres segundos entre vehículos, un micro que frena en la bajada, la calzada mojada) y estimamos cuánto avanza antes de parar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las GRÁFICAS Y APLICACIONES DEL MRUV: la recta de velocidad-tiempo, el área como distancia y la aceleración de frenado, para explicar la distancia de seguridad vial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en grupos la distancia de frenado a distintas velocidades, elaboramos una campaña de seguridad vial y la presentamos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del MRUV y el frenado? ¿Cómo lo aprendí? ¿Para qué me sirve en la seguridad vial? ¿Qué dificultades tuve al graficar? Comprendemos que respetar la distancia entre vehículos salva vidas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asume una actitud responsable por la seguridad vial en su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Interpreta las gráficas del MRUV y comprende la aceleración de frenado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la distancia de frenado y propone medidas de seguridad vial.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Frenar a tiempo también es física.',
      'La aceleración de frenado define la distancia segura entre vehículos.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El movimiento vertical de caída libre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='El movimiento vertical de caída libre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'El movimiento vertical de caída libre',
      'Estudia la caída de los cuerpos bajo la sola acción de la gravedad, con aceleración constante e independiente de la masa. Explica por qué los objetos caen cada vez más rápido.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de objetos que caen en el entorno (la fruta que se desprende del árbol, una piedra soltada desde un puente, el granizo del altiplano) y observamos cómo aumentan su rapidez al bajar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la CAÍDA LIBRE: la aceleración de la gravedad, la independencia de la masa y las ecuaciones del movimiento vertical, para explicar la caída de los cuerpos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el tiempo de caída de distintos objetos desde una misma altura, comparamos los resultados y exponemos nuestras conclusiones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la caída libre? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la gravedad? ¿Qué dificultades tuve al medir el tiempo? Comprendemos que, sin aire de por medio, todos los cuerpos caen igual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra asombro ante la regularidad con que la gravedad rige la caída.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la caída libre y la aceleración constante de la gravedad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la velocidad y la altura de un cuerpo en caída libre.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo lo que se suelta cae con la misma prisa.',
      'En caída libre la gravedad acelera a todos los cuerpos por igual.',
      'investigativa',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El lanzamiento vertical hacia arriba
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='El lanzamiento vertical hacia arriba';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'El lanzamiento vertical hacia arriba',
      'Analiza el movimiento de un cuerpo lanzado hacia arriba, que sube frenándose hasta detenerse y luego cae. Explica la altura máxima y el tiempo de subida y de bajada.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de lanzamientos hacia arriba en juegos y labores (una pelota que arrojamos al aire, un cohete de agua casero, una moneda que lanzamos y atrapamos) y observamos cuándo se detiene arriba. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el LANZAMIENTO VERTICAL: la desaceleración de subida, la altura máxima con velocidad cero y la simetría entre subida y bajada, para describir los tiros hacia arriba. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos lanzando un objeto hacia arriba, medimos su tiempo de vuelo, estimamos su altura máxima y presentamos los resultados al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del lanzamiento vertical? ¿Cómo lo aprendí? ¿Para qué me sirve en el deporte y el juego? ¿Qué dificultades tuve con la altura máxima? Comprendemos que subir y bajar son un mismo movimiento invertido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Disfruta y coopera al experimentar con lanzamientos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el lanzamiento vertical y la condición de altura máxima.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la altura máxima y el tiempo de vuelo de un cuerpo lanzado hacia arriba.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Subir es caer al revés.',
      'El cuerpo lanzado hacia arriba se frena, se detiene y regresa.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La aceleración de la gravedad y su medición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='La aceleración de la gravedad y su medición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'La aceleración de la gravedad y su medición',
      'Estudia la aceleración de la gravedad, su valor cercano a 9,8 m/s² y su ligera variación con la altitud y la latitud. Explica cómo se mide la gravedad con un péndulo simple.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la diferencia de altitud en Bolivia (el altiplano de La Paz, los valles de Cochabamba, los llanos de Santa Cruz) y nos preguntamos si un cuerpo pesa exactamente igual en cada lugar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ACELERACIÓN DE LA GRAVEDAD: su valor cercano a 9,8 m/s², su variación con la altitud y la latitud y su medición con el péndulo, para caracterizar la caída de los cuerpos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un péndulo simple, medimos su periodo para estimar la gravedad local y comparamos nuestro valor con el teórico ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la gravedad? ¿Cómo lo aprendí? ¿Para qué me sirve al conocer mi región? ¿Qué dificultades tuve al medir el péndulo? Comprendemos que la gravedad cambia sutilmente con la geografía de nuestro país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la diversidad geográfica de Bolivia y su relación con los fenómenos físicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la aceleración de la gravedad y sus factores de variación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Estima la gravedad local midiendo el periodo de un péndulo simple.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La gravedad no es igual en todo lugar.',
      'El valor de la gravedad cambia levemente con la altura del lugar.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El movimiento parabólico y sus componentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='El movimiento parabólico y sus componentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'El movimiento parabólico y sus componentes',
      'Presenta el movimiento de proyectiles como composición de un avance horizontal uniforme y una caída vertical acelerada. Explica la trayectoria curva de los objetos lanzados.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de lanzamientos cotidianos (el pase de una pelota de fútbol, el chorro de una manguera de riego, una piedra arrojada con honda) y observamos la curva que traza en el aire. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MOVIMIENTO PARABÓLICO: la composición de un movimiento horizontal uniforme y una caída vertical acelerada, para explicar la trayectoria curva de los proyectiles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos lanzando un proyectil y registrando su trayectoria, elaboramos un afiche con sus componentes y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del movimiento parabólico? ¿Cómo lo aprendí? ¿Para qué me sirve en el deporte? ¿Qué dificultades tuve al separar los movimientos? Descubrimos que un solo lanzamiento une dos movimientos ya conocidos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Coopera y disfruta al analizar los lanzamientos del deporte y el juego.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el movimiento parabólico como composición de dos movimientos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Descompone un tiro parabólico en sus movimientos horizontal y vertical.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La curva que dibuja todo lo que se lanza.',
      'El proyectil combina un avance parejo y una caída acelerada.',
      'ludica',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las ecuaciones del movimiento parabólico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='Las ecuaciones del movimiento parabólico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'Las ecuaciones del movimiento parabólico',
      'Desarrolla el cálculo del alcance horizontal, la altura máxima y el tiempo de vuelo de un proyectil según su velocidad y ángulo de lanzamiento. Permite predecir dónde caerá lo lanzado.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de una competencia de lanzamiento (el tiro deportivo de los cochabambinos, el saque de vóley, el lanzamiento de bala en atletismo) y medimos a qué distancia y altura llega el objeto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las ECUACIONES DEL TIRO PARABÓLICO: el alcance horizontal, la altura máxima y el tiempo de vuelo en función del ángulo y la velocidad, para predecir la caída del proyectil. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en parejas el alcance y la altura de un proyectil a distintos ángulos, construimos un cuadro comparativo y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de las ecuaciones del tiro? ¿Cómo lo aprendí? ¿Para qué me sirve en el deporte y la técnica? ¿Qué dificultades tuve con el ángulo? Comprendemos que el ángulo de 45° otorga el mayor alcance. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra rigor y perseverancia al resolver problemas de lanzamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las ecuaciones del alcance, la altura máxima y el tiempo de vuelo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el alcance y la altura máxima de un proyectil según su ángulo y velocidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Calcular dónde y cuándo caerá el proyectil.',
      'El ángulo y la velocidad definen el alcance y la altura del tiro.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El movimiento circular uniforme (MCU)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='El movimiento circular uniforme (MCU)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'El movimiento circular uniforme (MCU)',
      'Introduce el movimiento a rapidez constante sobre una trayectoria circular, donde la velocidad cambia de dirección continuamente. Explica el giro de ruedas, poleas y discos.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de objetos que giran parejo en el entorno (la rueda del teleférico de La Paz, un disco de música, las aspas de un ventilador) y observamos que su rapidez se mantiene mientras giran. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MOVIMIENTO CIRCULAR UNIFORME: la trayectoria circular, la rapidez constante, la velocidad tangencial y su carácter periódico, para describir el giro de ruedas y poleas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Observamos en grupos un cuerpo que gira de manera uniforme, describimos sus características en una ficha y presentamos nuestras observaciones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del MCU? ¿Cómo lo aprendí? ¿Para qué me sirve al entender las máquinas? ¿Qué dificultades tuve con la velocidad tangencial? Comprendemos que en el giro parejo la dirección cambia aunque la rapidez no. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra curiosidad por explicar los giros de las máquinas del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las características del movimiento circular uniforme.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Identifica y describe las magnitudes del MCU en cuerpos que giran.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Girar sin cambiar de rapidez.',
      'En el MCU la rapidez es constante, pero la dirección cambia sin cesar.',
      'integrada',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La velocidad angular y la velocidad tangencial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='La velocidad angular y la velocidad tangencial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'La velocidad angular y la velocidad tangencial',
      'Relaciona la velocidad angular, que mide el ángulo barrido por unidad de tiempo, con la velocidad tangencial y el radio de giro. Explica por qué el borde gira más rápido que el centro.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de giros del entorno (una honda que hacemos girar, un carrusel de la plaza, el borde y el centro de un disco) y comparamos qué punto recorre más distancia en el mismo tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la VELOCIDAD ANGULAR Y TANGENCIAL: el ángulo barrido por unidad de tiempo, la relación con el radio y la velocidad tangencial, para explicar los giros del entorno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos la velocidad angular y tangencial de un objeto giratorio a distintos radios, registramos los datos y exponemos la relación hallada al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la velocidad angular? ¿Cómo lo aprendí? ¿Para qué me sirve en las máquinas? ¿Qué dificultades tuve con el radio? Comprendemos que un mismo giro da distinta rapidez según la distancia al centro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la precisión al relacionar las magnitudes de un cuerpo que gira.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la velocidad angular y su relación con la velocidad tangencial y el radio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la velocidad angular y tangencial de un cuerpo en movimiento circular.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mientras más lejos del centro, más rápido se viaja.',
      'La velocidad tangencial crece con el radio para una misma velocidad angular.',
      'investigativa',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El periodo, la frecuencia y las unidades angulares
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=2
      AND titulo='El periodo, la frecuencia y las unidades angulares';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',2,
      'El periodo, la frecuencia y las unidades angulares',
      'Define el periodo y la frecuencia del movimiento circular y las unidades del ángulo: grados, radianes y revoluciones. Permite medir y convertir el ritmo de los giros.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de giros periódicos del entorno (las manecillas de un reloj, la rueda de un molino de agua, un ula-ula que damos vueltas) y contamos cuánto tardan en dar una vuelta completa. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el PERIODO Y LA FRECUENCIA: el tiempo de una vuelta, las vueltas por segundo y las unidades del ángulo en grados, radianes y revoluciones, para medir el ritmo de los giros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el periodo y la frecuencia de un cuerpo giratorio, convertimos sus ángulos entre unidades y presentamos una tabla de resultados al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del periodo y la frecuencia? ¿Cómo lo aprendí? ¿Para qué me sirve al medir máquinas? ¿Qué dificultades tuve con los radianes? Comprendemos que todo giro tiene un ritmo que podemos medir y convertir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra orden y exactitud al medir y convertir unidades angulares.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el periodo, la frecuencia y las unidades del ángulo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el periodo y la frecuencia y convierte ángulos entre grados, radianes y revoluciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir cuánto tarda y cuántas vueltas da un giro.',
      'El periodo y la frecuencia describen el ritmo del movimiento circular.',
      'integrada',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La aceleración centrípeta en el movimiento circular
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='La aceleración centrípeta en el movimiento circular';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'La aceleración centrípeta en el movimiento circular',
      'Explica la aceleración centrípeta, dirigida hacia el centro, que cambia la dirección de la velocidad en todo giro. Relaciona esta aceleración con la velocidad tangencial y el radio de la curva.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de giros que sentimos en el cuerpo (un micro que toma una curva cerrada, la ropa en la centrifugadora, una honda que gira) y notamos hacia dónde nos empuja el movimiento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ACELERACIÓN CENTRÍPETA: su dirección hacia el centro, su relación con la velocidad tangencial y el radio, y su papel en todo giro, para explicar las curvas y los cuerpos que rotan. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en grupos la aceleración centrípeta de un objeto que gira a distintos radios, registramos los datos y exponemos nuestras conclusiones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la aceleración centrípeta? ¿Cómo lo aprendí? ¿Para qué me sirve al viajar en curvas? ¿Qué dificultades tuve con su dirección? Comprendemos que sin una aceleración hacia el centro no habría giro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actúa con prudencia al reconocer las fuerzas que actúan en las curvas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la aceleración centrípeta y su relación con la velocidad y el radio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la aceleración centrípeta de un cuerpo en movimiento circular.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Girar exige acelerar hacia el centro.',
      'La aceleración centrípeta apunta al centro y cambia la dirección del movimiento.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El movimiento circular uniformemente variado (MCUV)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='El movimiento circular uniformemente variado (MCUV)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'El movimiento circular uniformemente variado (MCUV)',
      'Presenta el movimiento circular en el que la velocidad angular cambia de forma uniforme por una aceleración angular constante. Explica el arranque y la detención de los cuerpos que giran.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de giros que cambian de rapidez (un ventilador al encenderse y apagarse, un torno que arranca, un disco que se detiene poco a poco) y observamos cómo varía su velocidad de giro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MOVIMIENTO CIRCULAR UNIFORMEMENTE VARIADO: la aceleración angular constante, el cambio uniforme de la velocidad angular y la trayectoria circular, para explicar arranques y frenados del giro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Observamos en grupos un cuerpo que acelera o frena su giro, medimos su cambio de velocidad angular y presentamos las conclusiones a la comunidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del MCUV? ¿Cómo lo aprendí? ¿Para qué me sirve al entender los motores? ¿Qué dificultades tuve con la aceleración angular? Comprendemos que el giro también arranca y frena de manera uniforme. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra interés por explicar el arranque y la detención de las máquinas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el MCUV y el papel de la aceleración angular constante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Identifica y describe las magnitudes del MCUV en cuerpos que aceleran su giro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Girar cada vez más rápido o cada vez más lento.',
      'En el MCUV la aceleración angular constante cambia la velocidad de giro.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La aceleración angular y la aceleración tangencial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='La aceleración angular y la aceleración tangencial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'La aceleración angular y la aceleración tangencial',
      'Distingue la aceleración angular, que mide el cambio de la velocidad angular, de la aceleración tangencial que cambia la rapidez lineal. Explica el comportamiento de tornos y ruedas al acelerar.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de herramientas giratorias del taller (el torno del carpintero, la rueda del alfarero, el esmeril que arranca) y observamos cómo aumentan de a poco su velocidad de giro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ACELERACIÓN ANGULAR Y TANGENCIAL: el cambio de la velocidad angular, la aceleración tangencial en el borde y su relación con el radio, para explicar las máquinas que aceleran su giro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos la aceleración angular de una rueda que arranca, calculamos la tangencial en su borde y exponemos los resultados al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la aceleración angular? ¿Cómo lo aprendí? ¿Para qué me sirve en los oficios? ¿Qué dificultades tuve al distinguirlas? Comprendemos que un giro que cambia acelera de dos maneras a la vez. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Aprecia el ingenio de las herramientas giratorias del trabajo comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Distingue la aceleración angular de la aceleración tangencial.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la aceleración angular y tangencial de un cuerpo que acelera su giro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos aceleraciones en un mismo giro que cambia.',
      'La aceleración angular cambia el giro; la tangencial, la rapidez del borde.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las ecuaciones del movimiento circular variado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='Las ecuaciones del movimiento circular variado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'Las ecuaciones del movimiento circular variado',
      'Desarrolla el cálculo de la velocidad angular final y el desplazamiento angular en el MCUV a partir de la aceleración angular y el tiempo. Permite predecir el estado de un cuerpo que gira acelerando.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un giro que arranca y se acelera (un molino que se pone en marcha, una rueda de bicicleta que empujamos, un carrete que se enrolla) y medimos cuánto gira en cada segundo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las ECUACIONES DEL MCUV: la velocidad angular final, el desplazamiento angular y su relación con la aceleración angular y el tiempo, para predecir el estado de un giro que se acelera. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Resolvemos en parejas situaciones de MCUV calculando la velocidad angular final y las vueltas dadas, y presentamos los resultados al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de las ecuaciones del MCUV? ¿Cómo lo aprendí? ¿Para qué me sirve al analizar máquinas? ¿Qué dificultades tuve con las fórmulas? Comprendemos que podemos anticipar el giro futuro de un cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra perseverancia y rigor al resolver problemas de giro variado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las ecuaciones de la velocidad angular final y el desplazamiento angular.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la velocidad angular final y el desplazamiento angular en el MCUV.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Predecir cuántas vueltas y a qué ritmo girará.',
      'Con la aceleración angular hallamos la velocidad y el ángulo del giro variado.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La transmisión del movimiento por poleas y correas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='La transmisión del movimiento por poleas y correas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'La transmisión del movimiento por poleas y correas',
      'Estudia cómo una correa transmite el giro entre poleas de distinto tamaño, relacionando sus velocidades angulares y tangenciales. Explica el funcionamiento de bicicletas y máquinas del entorno.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de mecanismos con correa del entorno (los platos y piñones de una bicicleta, la máquina de coser a pedal, la polea de un pozo) y observamos cómo un giro mueve al otro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la TRANSMISIÓN POR POLEAS Y CORREAS: el elemento conductor y el conducido, la igualdad de velocidad tangencial y la relación de radios, para explicar bicicletas y máquinas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un sistema sencillo de dos poleas unidas por una correa, medimos cómo cambia la velocidad de giro y lo demostramos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de la transmisión por correas? ¿Cómo lo aprendí? ¿Para qué me sirve en las máquinas de mi comunidad? ¿Qué dificultades tuve con la relación de radios? Comprendemos cómo una correa multiplica o reduce el giro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la utilidad de los mecanismos de transmisión en la producción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la transmisión del movimiento entre poleas unidas por una correa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Relaciona las velocidades de dos poleas conectadas por una correa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una correa que reparte el giro entre dos ruedas.',
      'La correa iguala la velocidad tangencial de las poleas conductora y conducida.',
      'productiva',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La transmisión del movimiento por engranajes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='La transmisión del movimiento por engranajes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'La transmisión del movimiento por engranajes',
      'Analiza cómo los engranajes o ruedas dentadas transmiten el giro por contacto directo, invirtiendo el sentido y relacionando sus velocidades según el número de dientes. Explica relojes y cajas de cambio.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de mecanismos con engranajes (el interior de un reloj mecánico, la caja de cambios de un vehículo, el molino manual de granos) y observamos cómo unas ruedas dentadas mueven a otras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la TRANSMISIÓN POR ENGRANAJES: el contacto de las ruedas dentadas, la inversión del sentido de giro y la relación entre dientes y velocidad, para explicar relojes y cajas de cambio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un tren de engranajes con materiales del entorno, comprobamos cómo cambian el sentido y la velocidad y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de los engranajes? ¿Cómo lo aprendí? ¿Para qué me sirve al entender las máquinas? ¿Qué dificultades tuve con el número de dientes? Comprendemos que los engranajes ajustan la fuerza y la velocidad del giro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Demuestra creatividad e ingenio al construir mecanismos de transmisión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la transmisión del movimiento entre engranajes y su relación de dientes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Relaciona el sentido y la velocidad de giro de engranajes según su número de dientes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ruedas dentadas que se pasan el giro diente a diente.',
      'En los engranajes, más dientes significan menor velocidad de giro.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La constitución de la materia y las primeras ideas del átomo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='La constitución de la materia y las primeras ideas del átomo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'La constitución de la materia y las primeras ideas del átomo',
      'Recorre las ideas tempranas sobre la constitución de la materia, desde Demócrito hasta la teoría atómica de Dalton. Muestra cómo la ciencia llegó a la noción de átomo como unidad de la materia.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un experimento mental cotidiano (dividir una gota de agua en partes cada vez más pequeñas hasta imaginar la porción más diminuta posible) y nos preguntamos hasta dónde se puede dividir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las IDEAS TEMPRANAS DEL ÁTOMO: la propuesta de Demócrito, la teoría atómica de Dalton y la materia como conjunto de átomos, para comprender el origen del concepto de átomo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una línea de tiempo de las ideas sobre la materia, desde los griegos hasta Dalton, y la exponemos a la comunidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre las ideas del átomo? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la materia? ¿Qué dificultades tuve con las teorías? Valoramos cómo el pensamiento humano fue descifrando la constitución de la materia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el aporte histórico del pensamiento humano a la comprensión de la materia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la evolución de las ideas tempranas sobre la constitución de la materia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Ordena en una línea de tiempo las primeras ideas sobre el átomo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De la gota de agua a la idea del átomo.',
      'Dividir la materia una y otra vez llevó a la idea del átomo indivisible.',
      'cultural',6,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las partículas subatómicas y la estructura del átomo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='4°' AND trimestre=3
      AND titulo='Las partículas subatómicas y la estructura del átomo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','4°',3,
      'Las partículas subatómicas y la estructura del átomo',
      'Describe el átomo como una estructura formada por un núcleo de protones y neutrones y una envoltura de electrones. Relaciona esta estructura con la conducción eléctrica y las baterías de litio.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de fenómenos ligados a la materia (un alambre de cobre que conduce la electricidad, una batería de litio del salar de Uyuni, la sal común que se disuelve) y nos preguntamos qué hay dentro de sus átomos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las PARTÍCULAS SUBATÓMICAS: el núcleo con protones y neutrones, la envoltura de electrones y sus cargas eléctricas, para explicar la estructura del átomo y la conducción eléctrica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un modelo del átomo con materiales del entorno, identificamos sus partículas y cargas y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de las partículas del átomo? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la tecnología? ¿Qué dificultades tuve con las cargas? Comprendemos que la estructura del átomo explica desde el cobre hasta las baterías de litio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra interés por relacionar la estructura de la materia con la tecnología del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la estructura del átomo y las partículas subatómicas fundamentales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Representa la estructura del átomo identificando sus partículas y cargas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El átomo no era indivisible después de todo.',
      'Protones, neutrones y electrones forman la estructura del átomo.',
      'integrada',6,'tecnologicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
