-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Educación Física y Deportes · 6° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas de Educación Secundaria Comunitaria Productiva 2023, área 2.12 Educación Física y Deportes, contenidos del Sexto Año..
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Planificación del entrenamiento y condición física personal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Planificación del entrenamiento y condición física personal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Planificación del entrenamiento y condición física personal',
      'Principios básicos del entrenamiento (carga, progresión, recuperación) para planificar la mejora de la condición física personal. Promueve la autonomía en el cuidado del cuerpo.',
      1, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Realizamos tests de condición física (resistencia, fuerza, velocidad, flexibilidad) y registramos nuestras marcas iniciales como diagnóstico personal (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los principios del entrenamiento: carga, progresión, continuidad y recuperación, y cómo aplicarlos para mejorar la condición física con seguridad (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos un plan personal de entrenamiento de doce semanas con objetivos, ejercicios y descansos adaptados a nuestras posibilidades (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí sobre planificar mi entrenamiento, cómo aplico los principios, para qué me sirve entrenar con autonomia (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume con responsabilidad y autonomía el cuidado de su condición física.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los principios del entrenamiento y su aplicación segura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Elabora un plan personal de entrenamiento con objetivos y progresión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Planificamos nuestro entrenamiento',
      'Del diagnóstico de la condición física a un plan personal de mejora de doce semanas.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Nutrición deportiva y balance energético
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Nutrición deportiva y balance energético';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Nutrición deportiva y balance energético',
      'Relación entre alimentación, gasto energético y rendimiento físico, con productos del contexto boliviano. Fortalece hábitos alimentarios saludables para el deportista.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Estimamos el gasto energético de una sesión física y lo comparamos con lo que comemos, valorando alimentos andinos energéticos como la quinua y el amaranto (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el balance energético (ingesta y gasto), los macronutrientes y la hidratación en el rendimiento y la recuperación del deportista (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Diseñamos un menú deportivo de un día con alimentos accesibles de la comunidad que cubra las necesidades de energía y recuperación (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del balance energético, cómo cuido mi alimentación, para qué me sirve nutrirme para rendir (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora la alimentación saludable con productos de su contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el balance energético y su relación con el rendimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Diseña un menú deportivo con alimentos de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comemos para rendir',
      'Del cálculo del balance energético a un menú deportivo con alimentos locales.',
      'integrada',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Primeros auxilios en la actividad física
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Primeros auxilios en la actividad física';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Primeros auxilios en la actividad física',
      'Nociones básicas de primeros auxilios ante lesiones frecuentes en el deporte (esguinces, calambres, golpes). Desarrolla la prevención y la respuesta responsable.',
      3, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Simulamos situaciones de lesiones deportivas comunes y practicamos la respuesta básica (proteger, avisar, socorrer) con vendajes y posiciones seguras (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los primeros auxilios ante esguinces, calambres y golpes, el método RICE (reposo, hielo, compresión, elevación) y cuándo pedir ayuda (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos un protocolo ilustrado de primeros auxilios para el aula y armamos un botiquín básico con recursos de la comunidad (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los primeros auxilios, cómo puedo ayudar, para qué me sirve actuar con responsabilidad ante una lesion (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra solidaridad y responsabilidad ante situaciones de riesgo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce los primeros auxilios básicos ante lesiones deportivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica un protocolo básico de primeros auxilios en una simulación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ayudamos ante una lesión',
      'De la simulación de lesiones a un protocolo de primeros auxilios para la clase.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: velocidad y relevos de nivel avanzado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Atletismo: velocidad y relevos de nivel avanzado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Atletismo: velocidad y relevos de nivel avanzado',
      'Perfeccionamiento de las carreras de velocidad (100 y 200 m) y de relevos con salida de tacos y entregas de precisión. Consolida la técnica atlética con equidad de género.',
      4, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la salida baja con apoyo, la aceleración y la técnica de zancada en 100 y 200 metros, y afinamos las entregas del testigo en relevos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las fases de la velocidad, la técnica de salida y las estrategias de entrega del testigo en la zona de cambio de los relevos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos una competencia de velocidad y relevos con equidad de género, cronometrando y analizando la técnica en video o con la observación de pares (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la velocidad avanzada, cómo mejoré mi técnica, para qué me sirve competir con eficiencia (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la superación personal y la equidad en la competencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica avanzada de velocidad y relevos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta velocidad y relevos con salida y entregas de precisión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Perfeccionamos la velocidad',
      'De la salida de tacos a una competencia de velocidad y relevos con técnica depurada.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: resistencia de medio fondo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Atletismo: resistencia de medio fondo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Atletismo: resistencia de medio fondo',
      'Desarrollo de la resistencia aeróbica en carreras de medio fondo con control del ritmo y la respiración. Mejora la capacidad cardiorrespiratoria y la constancia.',
      1, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Corremos a ritmo constante controlando la respiración y las pulsaciones, aprendiendo a dosificar el esfuerzo en distancias de medio fondo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la resistencia aeróbica, la relación entre ritmo, respiración y frecuencia cardiaca, y su importancia para la salud cardiovascular (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Realizamos una carrera de medio fondo dosificando el ritmo con una meta personal, y registramos cómo respondió nuestro cuerpo (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la resistencia, cómo controlé mi ritmo, para qué me sirve cuidar mi corazón (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra constancia y autocontrol en el esfuerzo prolongado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la resistencia aeróbica y su relación con la salud.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una carrera de medio fondo dosificando el ritmo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Corremos con ritmo y resistencia',
      'Del control del ritmo a una carrera de medio fondo dosificando el esfuerzo.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: saltos y lanzamientos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Atletismo: saltos y lanzamientos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Atletismo: saltos y lanzamientos',
      'Técnica de las pruebas de campo: salto largo o alto y lanzamiento de disco o bala con implementos adaptados. Desarrolla la potencia y la coordinación.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la carrera y el impulso del salto largo o alto, y el gesto técnico de lanzamiento con implementos seguros, respetando turnos y zonas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica de las pruebas de campo (fases del salto y del lanzamiento), las medidas de seguridad y el reglamento de iniciación (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos una jornada de pruebas de campo con implementos adaptados, midiendo distancias y alturas con seguridad y registro (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de saltos y lanzamientos, cómo coordiné impulso y técnica, para qué me sirve la potencia controlada (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume normas de seguridad y respeto en las pruebas de campo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce la técnica y el reglamento de saltos y lanzamientos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta pruebas de salto y lanzamiento con implementos adaptados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Saltamos y lanzamos lejos',
      'De la técnica de salto y lanzamiento a una jornada de pruebas de campo.',
      'creativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Juegos predeportivos y tradicionales de la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Juegos predeportivos y tradicionales de la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Juegos predeportivos y tradicionales de la comunidad',
      'Juegos predeportivos y tradicionales bolivianos que preparan para los deportes de conjunto. Rescata saberes lúdicos y desarrolla capacidades de forma integrada.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Jugamos juegos predeportivos y tradicionales (pisada, tumbalatas, juegos de puntería y persecución) identificando qué fundamento deportivo preparan (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos cómo los juegos predeportivos y tradicionales desarrollan capacidades y fundamentos que se transfieren a los deportes de conjunto (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos un festival de juegos predeportivos y tradicionales, explicando su relación con el fútbol, el voleibol o el baloncesto (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los juegos de mi comunidad, cómo se conectan con el deporte, para qué me sirve valorar lo nuestro (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora los juegos tradicionales como base del deporte y patrimonio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la relación entre juegos predeportivos y deportes de conjunto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Organiza juegos predeportivos vinculados a los deportes de conjunto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Jugamos para el deporte',
      'De juegos predeportivos a un festival que conecta lo tradicional con los deportes.',
      'cultural',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Postura corporal y cuidado de la columna vertebral
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=1
      AND titulo='Postura corporal y cuidado de la columna vertebral';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',1,
      'Postura corporal y cuidado de la columna vertebral',
      'Ejercicios para el cuidado de la postura y la columna vertebral, y hábitos ergonómicos en la vida diaria. Previene dolencias y promueve la salud integral.',
      4, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Analizamos posturas cotidianas (sentarse, cargar la mochila, usar el celular) y practicamos ejercicios de fortalecimiento del núcleo y la espalda (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la importancia de la postura, la salud de la columna vertebral y los hábitos ergonómicos para prevenir dolencias en la vida diaria (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos una guía de buenos hábitos posturales y una rutina corta de fortalecimiento que podamos hacer en casa y en el aula (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del cuidado de mi columna, cómo mejoro mi postura, para qué me sirve prevenir dolencias (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume hábitos posturales saludables en su vida cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el cuidado de la postura y la columna vertebral.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Elabora una rutina de fortalecimiento y buenos hábitos posturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidamos nuestra columna',
      'Del análisis de posturas a una rutina de fortalecimiento y buenos hábitos.',
      'integrada',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Futsal: sistema de juego y rotaciones defensivas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Futsal: sistema de juego y rotaciones defensivas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Futsal: sistema de juego y rotaciones defensivas',
      'Sistemas básicos del fútbol de salón y las rotaciones defensivas del equipo. Desarrolla el juego colectivo organizado con equidad de género.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos las posiciones del futsal y las rotaciones defensivas por parejas y grupos, cubriendo espacios cuando el compañero sale a presionar (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos un sistema básico de futsal, las funciones de cada posición y las rotaciones defensivas para mantener el equilibrio del equipo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido de futsal aplicando el sistema y las rotaciones defensivas, con equidad de participación y roles rotativos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del sistema de futsal, cómo cumplí mi función, para qué me sirve el juego organizado (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad de género y la responsabilidad táctica en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende un sistema de futsal y las rotaciones defensivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica un sistema y rotaciones defensivas en un partido de futsal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Organizamos el futsal',
      'De ejercicios de posición a un partido aplicando un sistema y rotaciones.',
      'integrada',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Futsal: transiciones y finalización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Futsal: transiciones y finalización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Futsal: transiciones y finalización',
      'El juego de transición (defensa a ataque) y la finalización en el fútbol de salón. Desarrolla la toma de decisiones rápida en espacios reducidos.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos salir jugando rápido tras recuperar el balón (transición) y finalizar con precisión, decidiendo entre pase y remate en pocos toques (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el concepto de transición defensa-ataque, la importancia de la velocidad de decisión y los criterios para finalizar la jugada (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Aplicamos en un partido de futsal jugadas de transición rápida que terminen en finalización, analizando las decisiones tomadas (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de las transiciones, cómo decidí rápido, para qué me sirve finalizar bien la jugada (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra decisión y juego colectivo en espacios reducidos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la transición defensa-ataque y la finalización en futsal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta transiciones rápidas y finalización en el juego de futsal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Transitamos y finalizamos',
      'De ejercicios de transición a jugadas de finalización en el partido de futsal.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: desmarques y juego combinativo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Fútbol: desmarques y juego combinativo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Fútbol: desmarques y juego combinativo',
      'El desmarque para recibir el balón y el juego combinativo de pases en el fútbol. Desarrolla la movilidad sin balón y la asociación colectiva.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos desmarques de apoyo y de ruptura para recibir el balón, y encadenamos jugadas de pases combinados en espacios reducidos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de desmarque, la importancia de la movilidad sin balón y los principios del juego combinativo por asociación (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Construimos una jugada combinativa de cuatro pases con desmarques y la ejecutamos en el partido buscando progresar hacia el arco (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los desmarques, cómo me asocie con mi equipo, para qué me sirve el juego combinativo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la cooperación y la lectura del juego colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los desmarques y los principios del juego combinativo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta desmarques y juego combinativo en el partido de fútbol.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nos desmarcamos y combinamos',
      'De ejercicios de desmarque a una jugada combinativa de varios pases.',
      'integrada',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: defensa zonal e individual
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Fútbol: defensa zonal e individual';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Fútbol: defensa zonal e individual',
      'Los sistemas defensivos por zona e individual en el fútbol, y las coberturas entre compañeros. Desarrolla la organización defensiva y la solidaridad.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la marca individual y la defensa por zonas, y las coberturas cuando un compañero es superado por el atacante (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las diferencias entre defensa individual y zonal, el concepto de cobertura y la importancia del repliegue organizado (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido aplicando una defensa zonal o individual acordada, valorando la organización y la ayuda entre compañeros (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la defensa, cómo cubrí a mi compañero, para qué me sirve defender organizado (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra solidaridad y compromiso en la tarea defensiva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la defensa zonal, la individual y las coberturas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica una defensa zonal o individual en el partido de fútbol.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Defendemos organizados',
      'De ejercicios de marca a un partido aplicando defensa zonal e individual.',
      'integrada',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: contraataque y transición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Baloncesto: contraataque y transición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Baloncesto: contraataque y transición',
      'El contraataque y la transición rápida en el baloncesto tras recuperar el balón. Desarrolla la velocidad de juego y la toma de decisiones con equidad.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos salir rápido en contraataque tras el rebote, corriendo los carriles y finalizando con pase o bandeja antes de que se organice la defensa (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el contraataque, los carriles de carrera, la ventaja numérica y las decisiones para finalizar rápido en transición (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido que otorga puntos extra a los contraataques bien ejecutados, con equidad de participación en los carriles (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del contraataque, cómo corri los carriles, para qué me sirve jugar rápido y en equipo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad y la decisión colectiva en el juego rápido.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el contraataque, los carriles y la ventaja numérica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta contraataques y transiciones en el baloncesto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Corremos el contraataque',
      'De ejercicios de transición a un juego que premia el contraataque limpio.',
      'ludica',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: bloqueos directos y desmarques
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Baloncesto: bloqueos directos y desmarques';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Baloncesto: bloqueos directos y desmarques',
      'El bloqueo directo (pantalla) y los desmarques para liberar al compañero en el baloncesto. Desarrolla el juego colectivo y la cooperación táctica.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el bloqueo directo (pantalla) para liberar al compañero con balón y los desmarques para recibir tras la pantalla, sin cometer falta (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica y legalidad del bloqueo directo, la continuación tras la pantalla y los desmarques para aprovechar la ventaja (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Aplicamos en un juego reducido una jugada de bloqueo directo y continuación, valorando la cooperación y el respeto al reglamento (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del bloqueo, cómo coopere con mi compañero, para qué me sirve crear ventajas (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la cooperación y el respeto al reglamento en el juego.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el bloqueo directo, su legalidad y la continuación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta bloqueos directos y desmarques en el baloncesto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bloqueamos y liberamos',
      'De ejercicios de pantalla a jugadas de bloqueo y continuación.',
      'integrada',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: defensa individual y ayudas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Baloncesto: defensa individual y ayudas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Baloncesto: defensa individual y ayudas',
      'La defensa individual con desplazamientos y las ayudas defensivas en el baloncesto. Desarrolla la responsabilidad individual y la solidaridad de equipo.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la posición defensiva y los desplazamientos laterales para marcar a un atacante, y las ayudas y rotaciones cuando un compañero es superado (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la defensa individual (posición, distancia, desplazamientos) y el concepto de ayuda y rotación defensiva para cubrir espacios (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido aplicando defensa individual con ayudas acordadas, valorando el esfuerzo defensivo y la comunicación (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la defensa individual, cómo ayude a mi equipo, para qué me sirve defender con solidaridad (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra esfuerzo, responsabilidad y comunicación en defensa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la defensa individual y las ayudas defensivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta defensa individual con ayudas y rotaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Defendemos con ayudas',
      'De ejercicios de defensa individual a un juego con rotaciones y ayudas.',
      'integrada',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Movilidad articular avanzada y prevención de lesiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=2
      AND titulo='Movilidad articular avanzada y prevención de lesiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',2,
      'Movilidad articular avanzada y prevención de lesiones',
      'Rutinas de movilidad articular avanzada y ejercicios de prevención específicos para los deportes de conjunto. Consolida el autocuidado del deportista.',
      4, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Realizamos una rutina de movilidad articular avanzada y ejercicios preventivos para tobillos, rodillas y hombros, zonas exigidas en los deportes de conjunto (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos por qué ciertas articulaciones son más vulnerables en cada deporte y cómo la movilidad y el fortalecimiento previenen lesiones (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos un protocolo de prevención específico para nuestro deporte favorito y lo aplicamos como calentamiento del equipo (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la prevención, cómo cuido mis articulaciones, para qué me sirve entrenar sin lesionarme (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume el autocuidado y la prevención como parte del deporte.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la prevención de lesiones según las exigencias del deporte.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Elabora y aplica un protocolo de prevención de lesiones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Prevenimos con movilidad',
      'De una rutina avanzada a un protocolo de prevención propio del equipo.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: recepción y armado del ataque (colocación)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Voleibol: recepción y armado del ataque (colocación)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Voleibol: recepción y armado del ataque (colocación)',
      'La recepción del saque y el armado del ataque mediante la colocación en el voleibol. Desarrolla el juego de tres toques y la equidad en el equipo.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la recepción orientada hacia el colocador y la colocación precisa hacia el rematador, encadenando el juego de tres toques (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la función del colocador, la técnica de la colocación y la organización del juego de tres toques (recepción, colocación, ataque) (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos aplicando el juego de tres toques con recepción, colocación y ataque, con equidad de participación en los roles (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la recepción y el armado, cómo organice el ataque, para qué me sirve el juego de tres toques (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad y la organización colectiva en el voleibol.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la recepción, la colocación y el juego de tres toques.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta recepción y colocación armando el ataque del equipo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Recibimos y armamos',
      'De ejercicios de recepción y colocación a una jugada de tres toques organizada.',
      'integrada',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: ataque y remate de potencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Voleibol: ataque y remate de potencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Voleibol: ataque y remate de potencia',
      'El remate de potencia con carrera, salto y golpe, y la búsqueda de espacios en la defensa rival. Desarrolla la finalización y la coordinación en el voleibol.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la carrera, el salto y el golpe del remate sobre colocaciones, buscando dirigir el balón hacia los espacios libres de la defensa (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica completa del remate (carrera, batida, golpe) y la lectura de la defensa para elegir la dirección del ataque (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Realizamos un juego de ataque donde puntúan los remates dirigidos a espacios libres, valorando la técnica antes que la fuerza (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del remate de potencia, cómo dirigí el balon, para qué me sirve finalizar con eficacia (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra decisión y respeto por el rival en la finalización.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del remate y la lectura de la defensa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta remates de potencia dirigidos a los espacios libres.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rematamos con potencia',
      'De la técnica de carrera y salto a remates buscando los espacios de la defensa.',
      'ludica',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: bloqueo simple y doble
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Voleibol: bloqueo simple y doble';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Voleibol: bloqueo simple y doble',
      'El bloqueo simple y doble en la red como primera línea defensiva del voleibol. Desarrolla la coordinación entre compañeros y la defensa alta.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el bloqueo simple cuidando la posición de las manos sobre la red, y el bloqueo doble coordinando el salto con el compañero (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del bloqueo, el momento del salto y la coordinación del bloqueo doble como primera defensa ante el ataque rival (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido reducido aplicando bloqueo simple y doble, valorando la coordinación y la comunicación en la red (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del bloqueo, cómo me coordiné con mi compañero, para qué me sirve defender en la red (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la coordinación y la comunicación con sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del bloqueo simple y doble.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta bloqueo simple y doble coordinado en la red.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Bloqueamos en la red',
      'De saltos coordinados a un juego con bloqueo simple y doble.',
      'integrada',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: defensa de campo y sistemas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Voleibol: defensa de campo y sistemas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Voleibol: defensa de campo y sistemas',
      'La defensa de campo (segunda línea) y un sistema de defensa del voleibol. Desarrolla la cobertura del terreno y el juego organizado.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la defensa de balones difíciles con desplazamientos y caídas seguras, y ocupamos las posiciones de un sistema defensivo básico (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la defensa de campo, las técnicas de desplazamiento y caída, y un sistema defensivo que cubre la zona detrás del bloqueo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos aplicando un sistema de defensa de campo, valorando la cobertura del terreno y el rescate de balones difíciles (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la defensa de campo, cómo cubrí mi zona, para qué me sirve el sistema defensivo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra entrega y responsabilidad en la defensa del equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la defensa de campo y un sistema defensivo básico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica un sistema de defensa de campo en el partido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Defendemos el campo',
      'De ejercicios de caída y defensa a un sistema defensivo de equipo.',
      'integrada',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: sistema 4-2 y rotaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Voleibol: sistema 4-2 y rotaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Voleibol: sistema 4-2 y rotaciones',
      'El sistema de juego 4-2 del voleibol con sus rotaciones y funciones. Consolida el juego colectivo organizado con participación equitativa.',
      1, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos las posiciones y funciones del sistema 4-2 (dos colocadores) y las rotaciones reglamentarias, ocupando todos los puestos por turnos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el sistema 4-2, las funciones de colocadores y rematadores, y cómo las rotaciones mantienen el orden del equipo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido aplicando el sistema 4-2 con rotaciones, asegurando que todas y todos cumplan cada función (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del sistema 4-2, cómo cumplí mi función, para qué me sirve el juego organizado (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora la participación equitativa y el orden colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el sistema 4-2 y las rotaciones del voleibol.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica el sistema 4-2 con rotaciones en un partido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Jugamos con sistema 4-2',
      'De la explicación del 4-2 a un partido aplicándolo con rotaciones.',
      'integrada',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Gimnasia artística: acrobacia grupal y postura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Gimnasia artística: acrobacia grupal y postura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Gimnasia artística: acrobacia grupal y postura',
      'Figuras de acrobacia grupal (acrosport) y el cuidado de la postura corporal. Desarrolla la confianza, la cooperación y el control del cuerpo.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Construimos figuras de acrobacia grupal (pirámides bajas, apoyos) con ayuda y seguridad, cuidando la postura y la comunicación del grupo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las normas de seguridad del acrosport, los roles (base, ágil, ayuda) y la importancia de la postura y la progresión (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Componemos y presentamos una secuencia corta de acrobacia grupal segura, valorando la confianza y la cooperación (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la acrobacia grupal, cómo confie en mi grupo, para qué me sirve cooperar con seguridad (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra confianza, cooperación y cuidado por sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende las normas de seguridad y los roles de la acrobacia grupal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una composición de acrobacia grupal segura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Construimos figuras en grupo',
      'De ejercicios de apoyo a una composición de acrobacia grupal segura.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Deporte alternativo y organización de un torneo comunitario
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Deporte alternativo y organización de un torneo comunitario';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Deporte alternativo y organización de un torneo comunitario',
      'Práctica de un deporte alternativo del contexto y la organización de un torneo comunitario. Integra lo aprendido en un evento deportivo con roles compartidos.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos un deporte alternativo del contexto (ajedrez, tenis de mesa u otro) y planificamos un torneo comunitario con roles de organización y arbitraje (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la organización de un torneo (fixture, reglas, roles, premiación) y el valor del deporte alternativo en la convivencia comunitaria (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos y ejecutamos un torneo comunitario del deporte elegido con roles compartidos, valorando el juego limpio y la participación (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí organizando un torneo, cómo asumí mi rol, para qué me sirve gestionar un evento deportivo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora la organización comunitaria y el juego limpio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la organización de un torneo deportivo comunitario.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Organiza y participa en un torneo de un deporte alternativo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Organizamos un torneo',
      'Del reconocimiento de un deporte alternativo a un torneo comunitario planificado.',
      'productiva',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: saque en salto (potencia y precisión)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='6°' AND trimestre=3
      AND titulo='Voleibol: saque en salto (potencia y precisión)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','6°',3,
      'Voleibol: saque en salto (potencia y precisión)',
      'El saque en salto del voleibol, que combina potencia y precisión para dificultar la recepción rival. Consolida el gesto técnico avanzado con equidad de género.',
      4, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el saque en salto coordinando el lanzamiento del balón, la carrera, el salto y el golpe, buscando pasar la red con dirección y control (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del saque en salto (lanzamiento, batida, golpe) y su ventaja táctica para dificultar la recepción del equipo rival (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Realizamos un reto de saques dirigidos a zonas de la cancha con equidad de participación, valorando la precisión más que la fuerza (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del saque en salto, cómo coordiné el gesto, para qué me sirve iniciar el punto con ventaja (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad de género y la superación en el gesto técnico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del saque en salto y su ventaja táctica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta saques en salto con potencia y precisión dirigida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sacamos en salto',
      'De la técnica de lanzamiento y salto a saques dirigidos con potencia y control.',
      'ludica',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
