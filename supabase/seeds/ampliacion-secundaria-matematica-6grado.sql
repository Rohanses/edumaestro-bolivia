-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 6° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La línea recta: ecuaciones y distancias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='La línea recta: ecuaciones y distancias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'La línea recta: ecuaciones y distancias',
      'Ecuaciones de la recta: punto-pendiente, por dos puntos, abscisa y ordenada en el origen, forma general y forma normal. Distancia de un punto a una recta y entre rectas paralelas. Problemas aplicados a procesos productivos.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Trazamos sobre el plano del barrio rutas rectas: la calle principal, una tubería nueva, el tendido de un cable. Nos preguntamos cómo describir cada recta con una ecuación y a qué distancia queda una casa de la tubería. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las ECUACIONES DE LA RECTA en sus formas PUNTO-PENDIENTE, POR DOS PUNTOS, canónica (abscisa y ordenada al origen), GENERAL y NORMAL, y las fórmulas de DISTANCIA de un punto a una recta y ENTRE PARALELAS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante modela dos trazados reales del entorno con ecuaciones de recta en distintas formas, verifica el paso de una forma a otra y calcula la distancia de un punto de interés al trazado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las ecuaciones de la recta? ¿Cómo lo aprendí: modelando trazados reales? ¿Para qué sirve la distancia punto-recta en las obras? ¿Qué dificultades tuve con la forma normal? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la aplicación de la geometría analítica en las obras de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las formas de la ecuación de la recta y sus conversiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Modela trazados reales con ecuaciones de recta y calcula distancias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Caminos rectos en el plano.',
      'Todas las formas de la ecuación de la recta y el cálculo de distancias.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Teoría de conjuntos y diagramas de Venn
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Teoría de conjuntos y diagramas de Venn';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'Teoría de conjuntos y diagramas de Venn',
      'Conjunto, elemento y pertenencia. Determinación por extensión y comprensión. Diagramas de Venn. Conjuntos especiales. Relaciones y operaciones entre conjuntos con sus leyes. Cardinalidad y problemas aplicados a situaciones de la comunidad.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Encuestamos al curso: ¿quiénes juegan fútbol?, ¿quiénes tocan un instrumento?, ¿quiénes hacen ambos? Dibujamos círculos que se cruzan en la pizarra y descubrimos que hay estudiantes en la intersección y otros fuera de todo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos el CONJUNTO con la PERTENENCIA, la determinación por EXTENSIÓN y COMPRENSIÓN, los DIAGRAMAS DE VENN, los conjuntos especiales, y las OPERACIONES (unión, intersección, diferencia, complemento) con sus LEYES y la CARDINALIDAD. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos resolvemos un problema real de cardinalidad con tres conjuntos (preferencias o servicios de la comunidad), presentando el diagrama de Venn completo con cada región justificada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la teoría de conjuntos? ¿Cómo lo aprendí: encuestando y dibujando? ¿Para qué sirven los diagramas de Venn al organizar información? ¿Qué dificultades tuve con tres conjuntos? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la organización rigurosa de la información de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las operaciones entre conjuntos y el conteo por regiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve problemas de cardinalidad con diagramas de Venn de dos y tres conjuntos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los círculos que ordenan el mundo.',
      'Operaciones entre conjuntos y problemas de cardinalidad con diagramas de Venn.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La circunferencia: ecuaciones y tangentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='La circunferencia: ecuaciones y tangentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'La circunferencia: ecuaciones y tangentes',
      'La circunferencia y sus elementos. Ecuaciones canónica, ordinaria y general. Circunferencia que pasa por tres puntos. Familia de circunferencias y eje radial. Recta tangente a una circunferencia. Problemas del contexto y los saberes culturales.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos las formas circulares de nuestra cultura: la rueda del carretón, los platos de cerámica, las plazas redondas y los círculos de los tejidos. Trazamos circunferencias con centros y radios distintos sobre el plano y anotamos qué las define. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la CIRCUNFERENCIA con sus elementos y sus ECUACIONES CANÓNICA, ORDINARIA y GENERAL, el paso entre formas completando cuadrados, la circunferencia POR TRES PUNTOS y la RECTA TANGENTE con su condición de distancia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante modela un objeto circular real con su ecuación en las tres formas, encuentra la circunferencia que pasa por tres puntos dados de un diseño y traza una tangente verificada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las ecuaciones de la circunferencia? ¿Cómo lo aprendí: desde las formas de la cultura? ¿Para qué sirve completar cuadrados? ¿Qué dificultades tuve con la tangente? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia las formas circulares en los saberes y el arte de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las tres formas de la ecuación de la circunferencia y la condición de tangencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Modela objetos circulares con ecuaciones y resuelve tangentes y circunferencias por tres puntos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El círculo perfecto de los saberes.',
      'Las ecuaciones de la circunferencia desde las formas circulares de la cultura.',
      'cultural',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La parábola: ecuaciones y aplicaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='La parábola: ecuaciones y aplicaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'La parábola: ecuaciones y aplicaciones',
      'La parábola y sus elementos. Ecuaciones con eje vertical y horizontal, con vértice fuera del origen y forma general. Parábola que pasa por tres puntos. Tangente a una parábola. La función cuadrática y las aplicaciones de la parábola en la vida cotidiana.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos parábolas reales: la antena parabólica, el chorro de la pileta, la trayectoria del balón en un tiro libre. Fotografiamos una y marcamos su vértice y su eje: ¿qué tienen en común todas estas curvas? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la PARÁBOLA con su FOCO y DIRECTRIZ, las ECUACIONES con eje VERTICAL y HORIZONTAL, con VÉRTICE (h,k) y en FORMA GENERAL, la parábola POR TRES PUNTOS, la TANGENTE y su relación con la FUNCIÓN CUADRÁTICA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos modelamos una parábola real fotografiada (chorro, antena, arco) ubicando ejes sobre la imagen, deducimos su ecuación y explicamos la propiedad del foco que la hace útil en la tecnología. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la parábola? ¿Cómo lo aprendí: desde las fotos y las antenas? ¿Para qué sirve la propiedad del foco? ¿Qué dificultades tuve con el vértice fuera del origen? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la presencia de las cónicas en la tecnología que usa la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los elementos y las ecuaciones de la parábola en todas sus posiciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Modela parábolas reales deduciendo su ecuación y sus elementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La curva que atrapa señales.',
      'La parábola desde las antenas y los tiros libres hasta su ecuación general.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La elipse y la hipérbola
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='La elipse y la hipérbola';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'La elipse y la hipérbola',
      'La elipse: definición, elementos, ecuaciones y propiedades. La hipérbola: definición, elementos, ecuaciones y propiedades. Aplicaciones a la ciencia y la tecnología: órbitas, arquitectura y navegación. Problemas del contexto.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Construimos una elipse con dos chinches y un hilo, y comprobamos que la suma de distancias a los focos no cambia. Investigamos dónde aparecen estas curvas: órbitas de los planetas, arcos de puentes, espejos y antenas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la ELIPSE (suma constante de distancias a los focos) y la HIPÉRBOLA (diferencia constante), con sus ELEMENTOS, ECUACIONES canónicas y ordinarias, EXCENTRICIDAD y propiedades aplicadas a la ciencia y la tecnología. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante presenta una lámina comparativa de las cuatro cónicas con una aplicación real de cada una, y resuelve la ecuación de una elipse y una hipérbola con sus elementos calculados y graficados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la elipse y la hipérbola? ¿Cómo lo aprendí: construyendo con hilo? ¿Para qué sirven en la astronomía y la arquitectura? ¿Qué dificultades tuve con los focos? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia la matemática presente en el cosmos y la arquitectura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue la elipse de la hipérbola por sus definiciones focales y ecuaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye y modela elipses e hipérbolas calculando sus elementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las órbitas del universo.',
      'Elipse e hipérbola desde las órbitas planetarias hasta sus ecuaciones.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Matemática preuniversitaria: repaso integral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Matemática preuniversitaria: repaso integral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'Matemática preuniversitaria: repaso integral',
      'Álgebra y trigonometría preuniversitaria: operaciones con reales, exponentes y radicales, expresiones algebraicas, ecuaciones y sistemas, desigualdades, ecuaciones exponenciales y logarítmicas, resolución de triángulos, identidades, progresiones y combinatoria. Resolución de exámenes de admisión de instituciones superiores.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Rendimos un simulacro corto con preguntas reales de exámenes de admisión (universidades públicas, institutos, escuelas militares y normales) y detectamos juntos qué temas dominamos y cuáles debemos reforzar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos por bloques los temas clave del ingreso: EXPONENTES y RADICALES, ECUACIONES y SISTEMAS, DESIGUALDADES, EXPONENCIALES y LOGARITMOS, TRIÁNGULOS e IDENTIDADES, PROGRESIONES y COMBINATORIA, con las estrategias de examen (descartar, estimar, administrar el tiempo). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos armamos un banco de veinte problemas tipo admisión clasificados por tema y dificultad, con soluciones explicadas, y lo compartimos como material de estudio del curso para quien postule. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del repaso integral? ¿Cómo lo aprendí: con simulacros? ¿Para qué me sirve en mi proyecto de vida? ¿Qué temas decido reforzar antes de postular? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume con autonomía y responsabilidad la preparación de su proyecto de vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Integra los conocimientos algebraicos y trigonométricos de la secundaria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve problemas tipo examen de admisión administrando estrategias y tiempo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rumbo a la universidad.',
      'Repaso integral con exámenes de admisión reales resueltos por estaciones.',
      'integrada',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
