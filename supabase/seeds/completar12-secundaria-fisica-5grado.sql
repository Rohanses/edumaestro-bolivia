-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Física · 5° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Física, 5° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La composición y descomposición de fuerzas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='La composición y descomposición de fuerzas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'La composición y descomposición de fuerzas',
      'Aborda cómo varias fuerzas que actúan sobre un cuerpo se combinan en una sola fuerza resultante mediante la suma vectorial. Permite predecir el efecto conjunto de varios esfuerzos.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de dos personas que jalan una carreta del mercado con cuerdas en distinto ángulo (una feria de La Paz, un buey y un caballo tirando de un arado en el altiplano) y notamos que el efecto es uno solo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la COMPOSICIÓN DE FUERZAS: la fuerza resultante, la suma vectorial, el método del paralelogramo y la descomposición en componentes, para hallar el efecto único de varias fuerzas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos una mesa de fuerzas con poleas, pesas y un anillo, medimos la resultante de dos tirones y la comparamos con el cálculo vectorial ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la resultante de fuerzas? ¿Cómo lo aprendí? ¿Para qué me sirve al repartir esfuerzos? ¿Qué dificultades tuve al sumar vectores? Comprendemos que varias fuerzas equivalen a una sola bien orientada. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el trabajo en equipo al combinar esfuerzos hacia un fin común.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la fuerza resultante como suma vectorial de varias fuerzas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la resultante de un sistema de fuerzas por el método de componentes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchos esfuerzos, un solo efecto.',
      'Varias fuerzas se suman como vectores en una sola resultante.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El diagrama de cuerpo libre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='El diagrama de cuerpo libre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'El diagrama de cuerpo libre',
      'Presenta el diagrama de cuerpo libre como la representación gráfica de todas las fuerzas externas que actúan sobre un objeto. Es la herramienta base para analizar cualquier problema de fuerzas.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de objetos sostenidos por cuerdas en la vida diaria (una lámpara colgada en la plaza, un letrero sujeto a dos cables, una hamaca amarrada entre postes) y nos preguntamos qué fuerzas los sostienen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el DIAGRAMA DE CUERPO LIBRE: el objeto como partícula, el origen de coordenadas, las fuerzas externas como vectores y su descomposición, para analizar cualquier sistema en equilibrio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en parejas los diagramas de cuerpo libre de varias situaciones reales en un plano cartesiano y exponemos nuestro análisis al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí al dibujar un diagrama de cuerpo libre? ¿Cómo lo aprendí? ¿Para qué me sirve al analizar estructuras? ¿Qué dificultades tuve al ubicar las fuerzas? Comprendemos que un buen esquema es el primer paso para resolver un problema. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra orden y rigor al representar gráficamente las fuerzas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el diagrama de cuerpo libre como representación de las fuerzas externas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Elabora el diagrama de cuerpo libre de un objeto y descompone sus fuerzas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujar las fuerzas para entender el problema.',
      'El diagrama de cuerpo libre muestra todas las fuerzas sobre un objeto.',
      'integrada',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La inercia y la primera ley de Newton
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='La inercia y la primera ley de Newton';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'La inercia y la primera ley de Newton',
      'Estudia la primera ley de Newton y la inercia como la resistencia de los cuerpos a cambiar su estado de reposo o movimiento. Explica por qué sin fuerza neta nada cambia su velocidad.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de experiencias de inercia cotidianas (el tirón del mantel bajo los platos, el pasajero que se va hacia adelante cuando el micro frena, la carga que sigue de largo en la tranca) y observamos por qué los cuerpos se resisten a cambiar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la PRIMERA LEY DE NEWTON: la inercia, el marco de referencia inercial y la fuerza neta nula, para explicar por qué un cuerpo mantiene su estado de reposo o movimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Realizamos en grupos el experimento del mantel y de la moneda sobre una tarjeta, registramos qué ocurre y presentamos nuestra explicación de la inercia al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la inercia? ¿Cómo lo aprendí? ¿Para qué me sirve en la seguridad del transporte? ¿Qué dificultades tuve al explicarla? Comprendemos que sin fuerza neta nada cambia su movimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Toma conciencia del uso del cinturón de seguridad a partir de la inercia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la primera ley de Newton y el concepto de inercia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Explica situaciones cotidianas aplicando la ley de inercia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los cuerpos se resisten a cambiar.',
      'Sin fuerza neta, un cuerpo mantiene su reposo o su movimiento.',
      'ludica',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La tercera ley de Newton: acción y reacción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='La tercera ley de Newton: acción y reacción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'La tercera ley de Newton: acción y reacción',
      'Analiza la tercera ley de Newton, según la cual a toda acción corresponde una reacción de igual magnitud y sentido opuesto sobre cuerpos distintos. Explica la propulsión y las interacciones.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de pares de fuerzas que sentimos a diario (el empujón contra la pared que nos regresa, el remo que empuja el agua en el lago Titicaca, el cohete de agua que sube al expulsar líquido) y notamos que toda fuerza tiene su respuesta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la TERCERA LEY DE NEWTON: la acción y la reacción, su igual magnitud, su sentido opuesto y su aplicación sobre cuerpos distintos, para explicar la interacción entre objetos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un cohete de agua con una botella y un inflador, medimos su alcance y explicamos su vuelo por acción y reacción ante la comunidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre acción y reacción? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la propulsión? ¿Qué dificultades tuve al identificar los pares? Comprendemos que nunca hay una fuerza sola, siempre vienen de a dos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra entusiasmo y cooperación al experimentar con la propulsión.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la tercera ley de Newton y los pares de acción y reacción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Identifica los pares de acción y reacción en situaciones reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Toda fuerza tiene su respuesta.',
      'A cada acción corresponde una reacción igual y opuesta.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las condiciones de equilibrio de traslación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='Las condiciones de equilibrio de traslación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'Las condiciones de equilibrio de traslación',
      'Estudia la condición de equilibrio de traslación, en la que la suma de todas las fuerzas sobre un cuerpo es nula. Permite calcular las tensiones que mantienen un cuerpo en reposo.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de cuerpos en reposo sostenidos por fuerzas (un puente colgante sobre un río, un cartel amarrado a dos cuerdas, un balde que sube a velocidad constante en una obra) y nos preguntamos por qué no se mueven. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las CONDICIONES DE EQUILIBRIO DE TRASLACIÓN: la fuerza neta nula, la suma de componentes en x y en y igual a cero y las tensiones, para analizar cuerpos en reposo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Calculamos en grupos las tensiones de un peso sostenido por dos cuerdas en ángulo, lo verificamos con un montaje real y presentamos los resultados al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el equilibrio de traslación? ¿Cómo lo aprendí? ¿Para qué me sirve al entender las estructuras? ¿Qué dificultades tuve con las componentes? Comprendemos que en el equilibrio todas las fuerzas se anulan entre sí. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la seguridad de las estructuras que sostienen la vida en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la condición de equilibrio de traslación de un cuerpo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula las tensiones de un cuerpo en equilibrio aplicando la suma de fuerzas nula.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'En equilibrio las fuerzas se anulan.',
      'Un cuerpo en equilibrio de traslación tiene fuerza neta nula.',
      'integrada',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El momento de una fuerza y el equilibrio rotacional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='El momento de una fuerza y el equilibrio rotacional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'El momento de una fuerza y el equilibrio rotacional',
      'Introduce el momento de una fuerza o torque y la condición de equilibrio rotacional. Explica por qué el punto donde aplicamos una fuerza determina el giro de un cuerpo.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de acciones donde giramos objetos (abrir una puerta empujando lejos de la bisagra, aflojar una tuerca con una llave larga, usar un balancín en el patio) y notamos que importa dónde aplicamos la fuerza. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MOMENTO DE UNA FUERZA: el torque, el brazo de palanca, el punto de giro y la condición de equilibrio rotacional con suma de momentos nula, para explicar los giros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos una balanza de brazos con una regla y pesas, equilibramos momentos distintos y presentamos la relación entre fuerza y distancia al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el momento de una fuerza? ¿Cómo lo aprendí? ¿Para qué me sirve al usar herramientas? ¿Qué dificultades tuve con el brazo de palanca? Comprendemos que una fuerza pequeña con brazo largo produce grandes giros. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el ingenio de las herramientas que multiplican el esfuerzo humano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el momento de una fuerza y la condición de equilibrio rotacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el momento de una fuerza y equilibra un sistema de palancas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Girar depende de dónde empujamos.',
      'El momento de una fuerza mide su capacidad de producir giro.',
      'productiva',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las máquinas simples y su ventaja mecánica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='Las máquinas simples y su ventaja mecánica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'Las máquinas simples y su ventaja mecánica',
      'Presenta las máquinas simples y su ventaja mecánica para multiplicar o redirigir una fuerza. Muestra cómo la palanca, el plano inclinado o la polea facilitan el trabajo humano.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de máquinas simples del trabajo diario (la carretilla del albañil, el plano inclinado para subir cargas a un camión, la cuña del hacha, el torno de un pozo) y observamos cómo facilitan el esfuerzo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las MÁQUINAS SIMPLES: la palanca, el plano inclinado, la cuña, el tornillo, la polea y el torno, con su ventaja mecánica, para multiplicar o cambiar la dirección de una fuerza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Diseñamos en grupos una máquina simple con materiales reciclados que resuelva una tarea del hogar, la probamos y la exponemos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre las máquinas simples? ¿Cómo lo aprendí? ¿Para qué me sirven en el trabajo cotidiano? ¿Qué dificultades tuve al calcular la ventaja mecánica? Comprendemos que las máquinas no crean fuerza, la reparten mejor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el conocimiento tecnológico de las comunidades para facilitar el trabajo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las máquinas simples y su ventaja mecánica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Diseña una máquina simple y calcula su ventaja mecánica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Máquinas que facilitan el esfuerzo.',
      'Las máquinas simples reparten mejor la fuerza que aplicamos.',
      'creativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La ley de Hooke y la fuerza elástica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=1
      AND titulo='La ley de Hooke y la fuerza elástica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',1,
      'La ley de Hooke y la fuerza elástica',
      'Estudia la ley de Hooke, que relaciona la fuerza aplicada a un resorte con su deformación dentro del límite elástico. Explica el funcionamiento de las balanzas de resorte.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de objetos elásticos de uso común (la liga que estira la vendedora, el resorte de una balanza de gancho del mercado, el elástico de una honda) y observamos cómo se estiran según lo que cargan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la LEY DE HOOKE: la fuerza elástica, la constante del resorte, la deformación proporcional y su límite elástico, para relacionar la fuerza aplicada con el estiramiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el estiramiento de un resorte con distintas pesas, graficamos la fuerza contra la deformación y hallamos su constante ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la ley de Hooke? ¿Cómo lo aprendí? ¿Para qué me sirve al usar una balanza? ¿Qué dificultades tuve al graficar? Comprendemos que el estiramiento es proporcional a la fuerza dentro del límite elástico. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actúa con exactitud y honestidad al registrar sus mediciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la ley de Hooke y la proporcionalidad entre fuerza y deformación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Determina la constante de un resorte a partir de datos de fuerza y deformación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuanta más fuerza, más se estira.',
      'En un resorte, la deformación es proporcional a la fuerza.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las fuerzas de rozamiento estático y cinético
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='Las fuerzas de rozamiento estático y cinético';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'Las fuerzas de rozamiento estático y cinético',
      'Estudia las fuerzas de rozamiento estático y cinético que se oponen al deslizamiento entre superficies. Explica por qué cuesta iniciar y mantener el movimiento de los cuerpos.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la fricción que sentimos a diario (una caja que cuesta empezar a mover y luego resbala, las llantas del micro en la subida de Villa Fátima, el freno de la bicicleta) y notamos que hay dos momentos distintos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las FUERZAS DE ROZAMIENTO: la fricción estática y la cinética, el coeficiente de rozamiento, la fuerza normal y su oposición al movimiento, para explicar por qué cuesta deslizar los cuerpos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos con un dinamómetro la fuerza para arrastrar un bloque sobre distintas superficies, calculamos el coeficiente y comparamos resultados ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el rozamiento? ¿Cómo lo aprendí? ¿Para qué me sirve en el transporte? ¿Qué dificultades tuve al medir la fuerza? Comprendemos que sin fricción no podríamos caminar ni frenar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la fricción como aliada de la seguridad en la vida diaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el rozamiento estático y cinético y su coeficiente.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la fuerza de rozamiento y el coeficiente entre dos superficies.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La fuerza que se opone a deslizar.',
      'El rozamiento estático y cinético frena el deslizamiento.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los sistemas de poleas y el polipasto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='Los sistemas de poleas y el polipasto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'Los sistemas de poleas y el polipasto',
      'Analiza los sistemas de poleas fijas y móviles y el polipasto, y su ventaja mecánica al levantar cargas. Muestra cómo se levanta un gran peso con menos fuerza.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del izado de cargas en el trabajo (una polea para subir baldes de mezcla en una construcción, el aparejo de un pozo, el montacargas de un depósito) y notamos cómo se levanta más con menos esfuerzo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los SISTEMAS DE POLEAS: la polea fija, la polea móvil, el polipasto y la ventaja mecánica, para reducir o cambiar la dirección de la fuerza al levantar cargas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un polipasto con poleas y cuerda, medimos la fuerza necesaria para izar una pesa y la comparamos con una polea sola ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre las poleas? ¿Cómo lo aprendí? ¿Para qué me sirven al levantar cargas? ¿Qué dificultades tuve al montar el sistema? Comprendemos que más poleas móviles reparten mejor el esfuerzo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Reconoce que las máquinas permiten que mujeres y hombres compartan por igual las tareas de fuerza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende los sistemas de poleas y su ventaja mecánica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la fuerza y la ventaja mecánica de un sistema de poleas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Levantar más con menos esfuerzo.',
      'Las poleas cambian la dirección y reducen la fuerza necesaria.',
      'productiva',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La fuerza centrípeta y la fuerza centrífuga
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='La fuerza centrípeta y la fuerza centrífuga';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'La fuerza centrípeta y la fuerza centrífuga',
      'Estudia la fuerza centrípeta dirigida al centro del giro y la sensación centrífuga en el movimiento circular. Explica qué mantiene a un cuerpo girando en una trayectoria curva.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de giros que vivimos (la honda del pastor que voltea la piedra, la ropa que se pega al tambor de la lavadora, el micro que nos empuja al costado en una curva) y sentimos las fuerzas del movimiento circular. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la FUERZA CENTRÍPETA Y CENTRÍFUGA: la fuerza dirigida al centro, la aceleración centrípeta, la sensación centrífuga y su relación con la masa, la velocidad y el radio, para explicar los giros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Experimentamos en grupos haciendo girar un tapón atado a un hilo, variamos el radio y la rapidez y describimos la fuerza centrípeta necesaria ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la fuerza centrípeta? ¿Cómo lo aprendí? ¿Para qué me sirve en las curvas? ¿Qué dificultades tuve al distinguirla de la centrífuga? Comprendemos que todo giro necesita una fuerza hacia el centro. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Toma conciencia de los riesgos de la velocidad en las curvas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la fuerza centrípeta y la aceleración en el movimiento circular.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la fuerza centrípeta a partir de la masa, la velocidad y el radio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Toda vuelta jala hacia el centro.',
      'La fuerza centrípeta mantiene a un cuerpo en su giro.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las curvas peraltadas y el peralte de las vías
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='Las curvas peraltadas y el peralte de las vías';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'Las curvas peraltadas y el peralte de las vías',
      'Analiza las curvas peraltadas, donde la inclinación de la vía aporta la fuerza centrípeta para tomar la curva con seguridad. Vincula la física del giro con el diseño de carreteras.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de las curvas inclinadas de las carreteras (el peralte en la ruta a los Yungas, las curvas de un autódromo, la inclinación de una pista de ciclismo) y notamos por qué las vías se inclinan hacia adentro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las CURVAS PERALTADAS: el ángulo de peralte, la fuerza normal inclinada, su componente centrípeta y la rapidez de diseño, para tomar curvas con seguridad sin depender solo del rozamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos una pista con curva peraltada de cartón, probamos canicas a distintas rapideces y determinamos el peralte más seguro ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el peralte? ¿Cómo lo aprendí? ¿Para qué me sirve en la seguridad vial? ¿Qué dificultades tuve con las componentes? Comprendemos que inclinar la vía ayuda a girar sin derrapar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asume una actitud responsable por la seguridad en las carreteras de montaña.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el papel del peralte en el movimiento circular seguro.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Relaciona el ángulo de peralte con la rapidez segura en una curva.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Inclinar la vía para girar seguro.',
      'El peralte aporta fuerza centrípeta al tomar una curva.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La energía mecánica y su conservación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='La energía mecánica y su conservación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'La energía mecánica y su conservación',
      'Estudia la energía mecánica como suma de la energía cinética y potencial, y su conservación en ausencia de rozamiento. Explica las transformaciones de energía en el movimiento.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de transformaciones de energía del entorno (el agua que cae en la represa de Corani, un columpio que sube y baja, una piedra que rueda por la ladera) y notamos cómo la energía cambia de forma sin perderse. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ENERGÍA MECÁNICA: la energía cinética, la energía potencial gravitatoria y el principio de conservación en ausencia de rozamiento, para explicar las transformaciones del movimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos la altura y la velocidad de una bola que baja por una rampa, comparamos su energía potencial y cinética y verificamos su conservación ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la energía mecánica? ¿Cómo lo aprendí? ¿Para qué me sirve al entender las represas? ¿Qué dificultades tuve al medir la velocidad? Comprendemos que la energía se transforma pero no se crea ni se destruye. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el uso responsable de la energía como bien común.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la conservación de la energía mecánica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la energía cinética y potencial de un cuerpo y verifica su conservación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La energía cambia de forma, no se pierde.',
      'La energía mecánica se conserva entre lo cinético y lo potencial.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El teorema del trabajo y la energía
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='El teorema del trabajo y la energía';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'El teorema del trabajo y la energía',
      'Presenta el teorema del trabajo y la energía, que iguala el trabajo de la fuerza neta con el cambio de energía cinética. Relaciona la fuerza, la distancia y la velocidad de un cuerpo.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de acciones donde el trabajo cambia el movimiento (empujar un carrito de mano cargado hasta que agarra rapidez, frenar una bicicleta cuesta abajo, arrastrar un costal de papa) y notamos que el esfuerzo modifica la energía. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el TEOREMA DEL TRABAJO Y LA ENERGÍA: el trabajo de la fuerza neta, su relación con el cambio de energía cinética y el signo del trabajo, para vincular fuerza, distancia y velocidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos la fuerza y la distancia al arrastrar un bloque con dinamómetro, calculamos el trabajo y lo comparamos con el cambio de energía cinética ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del teorema del trabajo y la energía? ¿Cómo lo aprendí? ¿Para qué me sirve al analizar el movimiento? ¿Qué dificultades tuve con el signo del trabajo? Comprendemos que el trabajo neto se convierte en cambio de energía cinética. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra perseverancia y método al realizar mediciones experimentales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el teorema del trabajo y la energía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Aplica el teorema del trabajo y la energía para hallar el trabajo o la velocidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El trabajo cambia el movimiento.',
      'El trabajo neto equivale al cambio de energía cinética.',
      'integrada',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las energías alternativas y renovables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='Las energías alternativas y renovables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'Las energías alternativas y renovables',
      'Aborda las energías alternativas y renovables como la solar, eólica e hidráulica, y su transformación en electricidad. Muestra su importancia para el cuidado de la Madre Tierra.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de las fuentes de energía limpia de Bolivia (los paneles solares del altiplano, el parque eólico de Qollpana, la hidroeléctrica de San José, el litio de Uyuni para las baterías) y valoramos su aporte a la Madre Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las ENERGÍAS ALTERNATIVAS: la energía solar, eólica, hidráulica y geotérmica, su carácter renovable y su transformación en electricidad, para reducir el uso de combustibles fósiles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos un pequeño molino o un calentador solar con materiales accesibles, medimos su rendimiento y lo exponemos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre las energías renovables? ¿Cómo lo aprendí? ¿Para qué me sirven en mi región? ¿Qué dificultades tuve al construir el modelo? Comprendemos que aprovechar el sol y el viento cuida la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asume el compromiso de cuidar la Madre Tierra usando energías limpias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende las energías alternativas y su carácter renovable.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construye un modelo que transforme una energía renovable en trabajo útil.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Energía limpia del sol y del viento.',
      'Las energías renovables aprovechan el sol, el viento y el agua.',
      'cultural',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La eficiencia y el rendimiento de las máquinas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=2
      AND titulo='La eficiencia y el rendimiento de las máquinas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',2,
      'La eficiencia y el rendimiento de las máquinas',
      'Estudia la eficiencia o rendimiento de las máquinas como la relación entre la energía útil y la suministrada. Explica por qué ninguna máquina aprovecha toda la energía.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de máquinas que pierden parte de su energía (un motor de minibús que se calienta, una polea que chirría, un foco incandescente que quema al tacto) y notamos que no todo el esfuerzo se aprovecha. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la EFICIENCIA: la potencia útil, la potencia suministrada, el rendimiento en porcentaje y las pérdidas por rozamiento y calor, para evaluar qué tan bien trabaja una máquina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el trabajo útil y el trabajo aplicado al subir una pesa con un sistema de poleas, calculamos su rendimiento y proponemos mejoras ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la eficiencia? ¿Cómo lo aprendí? ¿Para qué me sirve al elegir una máquina? ¿Qué dificultades tuve al calcular el rendimiento? Comprendemos que ninguna máquina aprovecha el cien por ciento de la energía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el ahorro de energía y el cuidado de los recursos en la producción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la eficiencia y el rendimiento de una máquina.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el rendimiento de una máquina a partir de su potencia útil y suministrada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ninguna máquina lo aprovecha todo.',
      'La eficiencia mide cuánta energía útil entrega una máquina.',
      'productiva',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La densidad y las propiedades de los fluidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='La densidad y las propiedades de los fluidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'La densidad y las propiedades de los fluidos',
      'Introduce la densidad y las propiedades de los fluidos como la viscosidad y la densidad relativa. Permite comparar y clasificar los líquidos y gases del entorno.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de fluidos de nuestro entorno (el agua del lago Titicaca, el aceite de la cocina, la salmuera del salar de Uyuni, la miel del valle) y notamos que unos son más pesados o más espesos que otros. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la DENSIDAD Y LOS FLUIDOS: la densidad como masa por volumen, la densidad relativa, la viscosidad y los estados líquido y gaseoso, para caracterizar y comparar los fluidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos la masa y el volumen de distintos líquidos, calculamos su densidad y armamos una columna de líquidos por capas ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la densidad? ¿Cómo lo aprendí? ¿Para qué me sirve al comparar líquidos? ¿Qué dificultades tuve al medir el volumen? Comprendemos que la densidad ordena a los fluidos por capas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el agua y los recursos naturales como fuente de vida en comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la densidad y las propiedades de los fluidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la densidad de un fluido a partir de su masa y su volumen.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada fluido tiene su propio peso.',
      'La densidad relaciona la masa con el volumen de un fluido.',
      'investigativa',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La presión en los fluidos en reposo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='La presión en los fluidos en reposo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'La presión en los fluidos en reposo',
      'Estudia la presión hidrostática en un fluido en reposo y su aumento con la profundidad. Explica por qué el agua ejerce más presión cuanto más hondo estamos.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la presión del agua que notamos a diario (el chorro más fuerte en el grifo de la planta baja, un tanque elevado que da presión a la casa, el buceo en una piscina) y sentimos que la presión aumenta con la profundidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la PRESIÓN EN LOS FLUIDOS: la presión como fuerza sobre área, su aumento con la profundidad, la densidad y la gravedad, para explicar la presión hidrostática en un líquido en reposo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos una botella con orificios a distintas alturas, observamos el alcance de los chorros y relacionamos la presión con la profundidad ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la presión en los fluidos? ¿Cómo lo aprendí? ¿Para qué me sirve en el agua potable? ¿Qué dificultades tuve con las unidades? Comprendemos que a mayor profundidad, mayor es la presión del líquido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el acceso al agua y su distribución justa en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la presión hidrostática y su aumento con la profundidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la presión de un líquido en reposo a una profundidad dada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'A más profundidad, más presión.',
      'La presión de un líquido crece con la profundidad.',
      'integrada',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La presión atmosférica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='La presión atmosférica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'La presión atmosférica',
      'Aborda la presión atmosférica como el peso del aire y su disminución con la altitud. Explica por qué el agua hierve antes en el altiplano boliviano.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la altura de nuestras ciudades (el aire más delgado de El Alto a cuatro mil metros, el agua que hierve antes en el altiplano, la olla a presión para cocinar las habas) y notamos que la presión del aire cambia con la altitud. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la PRESIÓN ATMOSFÉRICA: el peso del aire, su disminución con la altitud, el barómetro y su relación con el punto de ebullición, para explicar los efectos del aire sobre nosotros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Realizamos en grupos experimentos de presión atmosférica (el vaso con agua y cartón, la botella que aplasta el huevo) y explicamos su causa a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre la presión atmosférica? ¿Cómo lo aprendí? ¿Para qué me sirve al cocinar en altura? ¿Qué dificultades tuve al explicarla? Comprendemos que el aire pesa y nos rodea con su presión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora la adaptación de los pueblos de altura a las condiciones del altiplano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la presión atmosférica y su variación con la altitud.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Explica fenómenos cotidianos aplicando la presión atmosférica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El aire también pesa sobre nosotros.',
      'La presión atmosférica disminuye a medida que subimos en altitud.',
      'cultural',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El principio de Pascal y la prensa hidráulica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='El principio de Pascal y la prensa hidráulica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'El principio de Pascal y la prensa hidráulica',
      'Presenta el principio de Pascal y su aplicación en la prensa hidráulica para multiplicar fuerzas. Explica el funcionamiento de gatos y frenos hidráulicos.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de máquinas que multiplican la fuerza con líquidos (el gato hidráulico del mecánico, los frenos del micro, la prensa de una gomería) y notamos cómo un empujón pequeño levanta un gran peso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el PRINCIPIO DE PASCAL: la transmisión de la presión en un líquido, la relación entre fuerzas y áreas y la ventaja mecánica hidráulica, para multiplicar la fuerza aplicada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Construimos en grupos una prensa hidráulica con dos jeringas de distinto tamaño y una manguera, comprobamos la multiplicación de la fuerza y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del principio de Pascal? ¿Cómo lo aprendí? ¿Para qué me sirve en los frenos y gatos? ¿Qué dificultades tuve con la relación de áreas? Comprendemos que un líquido transmite la presión por igual en todas direcciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora las tecnologías hidráulicas que facilitan el trabajo productivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el principio de Pascal y la prensa hidráulica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la fuerza multiplicada en una prensa hidráulica según las áreas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un líquido transmite la presión por igual.',
      'El principio de Pascal multiplica la fuerza con un líquido.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El teorema fundamental de la hidrostática
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='El teorema fundamental de la hidrostática';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'El teorema fundamental de la hidrostática',
      'Estudia el teorema fundamental de la hidrostática y los vasos comunicantes, que explican por qué un líquido en reposo alcanza el mismo nivel. Sustenta la nivelación con agua.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de recipientes conectados que vemos a diario (los tanques comunicados de una red de agua, el nivel de manguera del albañil, una tetera y su pico al mismo nivel) y notamos que el líquido se nivela solo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el TEOREMA FUNDAMENTAL DE LA HIDROSTÁTICA: la diferencia de presión entre dos puntos, la profundidad, los vasos comunicantes y el nivel común, para explicar el equilibrio de un líquido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Armamos en grupos un juego de vasos comunicantes con mangueras transparentes, comprobamos que el líquido alcanza el mismo nivel y lo explicamos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del teorema de la hidrostática? ¿Cómo lo aprendí? ¿Para qué me sirve al instalar agua? ¿Qué dificultades tuve con la diferencia de presión? Comprendemos que un líquido en reposo busca siempre su mismo nivel. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el uso de la nivelación hidráulica en las labores comunitarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el teorema fundamental de la hidrostática y los vasos comunicantes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la diferencia de presión entre dos puntos de un líquido en reposo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El líquido busca su mismo nivel.',
      'Los vasos comunicantes igualan el nivel de un líquido en reposo.',
      'creativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El principio de Arquímedes y la flotación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='El principio de Arquímedes y la flotación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'El principio de Arquímedes y la flotación',
      'Analiza el principio de Arquímedes y el empuje que reciben los cuerpos sumergidos. Explica por qué un cuerpo flota o se hunde según el líquido que desplaza.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de cuerpos que flotan o se hunden (las balsas de totora del lago Titicaca, un barco de carga en un río, una piedra que se va al fondo) y nos preguntamos por qué algunos se mantienen a flote. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el PRINCIPIO DE ARQUÍMEDES: el empuje hacia arriba, el peso del líquido desplazado, la flotación y el peso aparente, para explicar por qué los cuerpos flotan o se hunden. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el empuje sobre un objeto sumergido con un dinamómetro, lo comparamos con el líquido desplazado y construimos una balsa flotante ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí del principio de Arquímedes? ¿Cómo lo aprendí? ¿Para qué me sirve al entender la flotación? ¿Qué dificultades tuve al medir el empuje? Comprendemos que todo cuerpo sumergido recibe un empuje igual al líquido que desaloja. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora los saberes ancestrales de la navegación en totora del lago Titicaca.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el principio de Arquímedes y la condición de flotación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula el empuje sobre un cuerpo sumergido y predice si flota o se hunde.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo cuerpo sumergido recibe un empuje.',
      'El empuje iguala el peso del líquido desplazado.',
      'investigativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La ecuación de continuidad y el caudal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='La ecuación de continuidad y el caudal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'La ecuación de continuidad y el caudal',
      'Estudia el caudal y la ecuación de continuidad, que relaciona la sección de un tubo con la velocidad del fluido. Explica por qué un fluido se acelera al pasar por un estrechamiento.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del agua en movimiento que observamos (el río que corre más rápido donde se angosta, la manguera que chorrea más lejos al apretar la punta, el canal de riego de la chacra) y notamos que la rapidez cambia con el ancho. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ECUACIÓN DE CONTINUIDAD: el caudal como volumen por tiempo, el producto del área por la velocidad y su constancia en un tubo, para relacionar la sección con la rapidez del fluido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Medimos en grupos el caudal de una manguera llenando un recipiente y cronometrando, variamos la sección de salida y comprobamos la continuidad ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí sobre el caudal? ¿Cómo lo aprendí? ¿Para qué me sirve en el riego? ¿Qué dificultades tuve al medir el volumen? Comprendemos que al angostar el paso el fluido se acelera para mantener el caudal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valora el uso eficiente del agua de riego en la producción agrícola.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende el caudal y la ecuación de continuidad de los fluidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calcula la velocidad de un fluido aplicando la ecuación de continuidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Donde se angosta, el agua corre más.',
      'La ecuación de continuidad mantiene constante el caudal.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La ecuación de Bernoulli y el teorema de Torricelli
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='5°' AND trimestre=3
      AND titulo='La ecuación de Bernoulli y el teorema de Torricelli';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','5°',3,
      'La ecuación de Bernoulli y el teorema de Torricelli',
      'Presenta la ecuación de Bernoulli y el teorema de Torricelli, que relacionan la rapidez, la presión y la altura de un fluido en movimiento. Explica el vuelo y la salida de líquidos por un orificio.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de fenómenos de fluidos veloces (el avión que despega en el aeropuerto de El Alto, el agua que sale con fuerza por un agujero del tanque, la calamina del techo que vuela con el viento) y notamos la relación entre rapidez y presión. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ECUACIÓN DE BERNOULLI: la conservación de la energía del fluido, la relación inversa entre rapidez y presión y el teorema de Torricelli para la salida por un orificio, para explicar el vuelo y los chorros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Comprobamos en grupos el efecto Bernoulli soplando entre dos hojas y medimos el alcance del chorro de un tanque perforado según su altura ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','Nos preguntamos: ¿Qué aprendí de Bernoulli y Torricelli? ¿Cómo lo aprendí? ¿Para qué me sirve al entender el vuelo? ¿Qué dificultades tuve con la energía del fluido? Comprendemos que donde el fluido va más rápido, su presión disminuye. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Muestra asombro y curiosidad ante los principios que hacen volar los aviones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprende la ecuación de Bernoulli y el teorema de Torricelli.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Aplica el teorema de Torricelli para calcular la velocidad de salida de un líquido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Más rapidez, menos presión.',
      'Bernoulli relaciona la velocidad, la presión y la altura del fluido.',
      'ludica',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
