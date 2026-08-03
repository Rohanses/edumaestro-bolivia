-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Educación Física y Deportes · 4° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas de Educación Secundaria Comunitaria Productiva 2023, área 2.12 Educación Física y Deportes, contenidos del Cuarto Año..
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Nutrición e hidratación en la actividad física
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Nutrición e hidratación en la actividad física';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Nutrición e hidratación en la actividad física',
      'Pautas de alimentación e hidratación para la actividad física con productos del contexto boliviano. Fortalece hábitos de vida saludable.',
      1, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Registramos qué comemos y bebemos antes de la actividad física, valorando alimentos andinos como la quinua y las frutas locales frente a los ultraprocesados (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los grupos de alimentos, la función del agua y su relación con la energía y la recuperación durante el ejercicio (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos un plan de nutrición e hidratación para la semana con alimentos accesibles de la comunidad (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de mi alimentación, cómo cuido mi hidratación, para qué me sirve en el deporte (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora el cuidado de su cuerpo con hábitos saludables.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la función de los alimentos y del agua en la actividad física.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Elabora un plan de nutrición e hidratación con productos locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nos nutrimos e hidratamos',
      'Del análisis de la alimentación a un plan de nutrición e hidratación.',
      'integrada',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Condición física: tests y metas de mejora
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Condición física: tests y metas de mejora';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Condición física: tests y metas de mejora',
      'Aplicación de tests funcionales para diagnosticar la condición física y fijar metas personales. Promueve el autoconocimiento y el compromiso.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Aplicamos tests de resistencia, fuerza, velocidad y flexibilidad, y registramos nuestras marcas con respeto por el ritmo de cada persona (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos qué evalúa cada test funcional y cómo interpretar los resultados para fijar metas de mejora saludables (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Completamos una ficha personal con nuestras marcas y definimos metas de mejora para el trimestre (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de mi condición física, cómo interpreté mis marcas, para qué me sirve ponerme metas (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume con responsabilidad la evaluación de su condición física.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los tests funcionales y la interpretación de resultados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Evalúa su condición física y define metas de mejora.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos y mejoramos',
      'De una batería de tests a metas personales de condición física.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Movilidad articular y prevención de lesiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Movilidad articular y prevención de lesiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Movilidad articular y prevención de lesiones',
      'Rutinas de movilidad articular y estiramiento para preparar el cuerpo y prevenir lesiones. Fomenta el autocuidado del deportista.',
      3, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Realizamos una rutina de movilidad articular y estiramiento antes y después del ejercicio, sintiendo la diferencia entre músculo frío y activado (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos por qué la movilidad y el estiramiento previenen lesiones, y la diferencia entre calentamiento y vuelta a la calma (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Diseñamos y dirigimos una secuencia de calentamiento y vuelta a la calma para la clase, corrigiendo posturas entre pares (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del calentamiento, cómo cuido mis articulaciones, para qué me sirve prevenir lesiones (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume el cuidado del cuerpo con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la movilidad y el estiramiento en la prevención de lesiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Diseña una secuencia de calentamiento y vuelta a la calma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preparamos y cuidamos el cuerpo',
      'De una rutina de movilidad a una secuencia propia de calentamiento.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: velocidad y salidas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Atletismo: velocidad y salidas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Atletismo: velocidad y salidas',
      'Técnica de la carrera de velocidad y la salida en las pruebas de pista, con equidad de género. Consolida la eficiencia en la carrera.',
      4, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos las salidas ante señales y los piques de velocidad, cuidando la postura, el braceo y la zancada en la carrera (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las fases de la carrera de velocidad, la técnica de salida y el reglamento básico de las pruebas de pista (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos una prueba de velocidad con equidad de género, cronometrando marcas para superarnos a nosotros mismos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la velocidad, cómo mejoré mi salida, para qué me sirve correr eficiente (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la superación personal y la equidad en la competencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende las fases y la técnica de la carrera de velocidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta la técnica de salida y velocidad en una prueba de pista.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Salimos y corremos rápido',
      'De la técnica de salida a una prueba de velocidad cronometrada.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: resistencia aeróbica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Atletismo: resistencia aeróbica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Atletismo: resistencia aeróbica',
      'Desarrollo de la resistencia aeróbica en carreras continuas con control del ritmo y la respiración. Mejora la salud cardiovascular.',
      1, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Corremos a ritmo constante controlando la respiración y las pulsaciones, aprendiendo a dosificar el esfuerzo en carreras continuas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la resistencia aeróbica y la relación entre ritmo, respiración y frecuencia cardiaca para cuidar la salud (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Realizamos una carrera continua con una meta personal, registrando la respuesta de nuestro cuerpo al esfuerzo (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la resistencia, cómo controlé mi ritmo, para qué me sirve cuidar mi corazón (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra constancia y autocontrol en el esfuerzo prolongado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la resistencia aeróbica y su relación con la salud.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una carrera continua dosificando el ritmo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Corremos con resistencia',
      'Del control del ritmo a una carrera continua dosificando el esfuerzo.',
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
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Atletismo: saltos y lanzamientos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Atletismo: saltos y lanzamientos',
      'Técnica de iniciación a las pruebas de campo de salto y lanzamiento con implementos adaptados. Desarrolla la potencia y la coordinación.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la carrera e impulso del salto y el gesto de lanzamiento con implementos seguros y adaptados, respetando turnos y zonas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica de saltos y lanzamientos, las fases del gesto y las normas de seguridad de las pruebas de campo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos una jornada de pruebas de campo con implementos reciclados, midiendo con seguridad y registro (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de saltos y lanzamientos, cómo cuide la seguridad, para qué me sirve la potencia controlada (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume normas de seguridad y respeto en las pruebas de campo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce la técnica y las reglas de seguridad de saltos y lanzamientos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta pruebas de salto y lanzamiento con implementos adaptados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Saltamos y lanzamos con técnica',
      'De la técnica básica a una jornada de pruebas de campo con seguridad.',
      'creativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Juegos tradicionales bolivianos y coordinación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Juegos tradicionales bolivianos y coordinación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Juegos tradicionales bolivianos y coordinación',
      'Juegos tradicionales de la comunidad que desarrollan las capacidades coordinativas. Rescata saberes lúdicos y fortalece la identidad.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Jugamos juegos tradicionales bolivianos (thunkuña, wichi wichi, pisada, tumbalatas) identificando la capacidad coordinativa de cada uno (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las capacidades coordinativas presentes en los juegos propios de nuestra cultura y su valor educativo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos una feria de juegos tradicionales explicando sus reglas y la capacidad coordinativa que desarrolla cada juego (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los juegos de mi comunidad, cómo coordiné mis movimientos, para qué me sirve valorar lo nuestro (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora los juegos tradicionales como patrimonio de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende las capacidades coordinativas y su desarrollo lúdico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Organiza juegos tradicionales que desarrollan la coordinación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Jugamos lo nuestro y coordinamos',
      'De juegos tradicionales a una feria de juegos coordinativos.',
      'cultural',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Postura corporal y cuidado de la columna
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=1
      AND titulo='Postura corporal y cuidado de la columna';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',1,
      'Postura corporal y cuidado de la columna',
      'Ejercicios de cuidado de la postura y la columna vertebral y hábitos ergonómicos. Previene dolencias y mejora el bienestar.',
      4, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Analizamos posturas cotidianas (mochila, escritorio, celular) y practicamos ejercicios de fortalecimiento del núcleo y la espalda (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la importancia de la postura, la salud de la columna y los hábitos ergonómicos para prevenir dolencias (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos una guía de buenos hábitos posturales y una rutina corta de fortalecimiento para hacer en casa y en el aula (Producción)','1 período') RETURNING id INTO v_prod_id;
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
    VALUES (v_cont_id,'Cuidamos la postura',
      'Del análisis de posturas a una rutina de fortalecimiento y buenos hábitos.',
      'integrada',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Futsal: fundamentos y conducción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Futsal: fundamentos y conducción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Futsal: fundamentos y conducción',
      'Fundamentos del fútbol de salón y la conducción del balón con la planta en espacios reducidos, con equidad de género. Desarrolla la técnica individual.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la conducción del balón con la planta del pie en espacios reducidos, cambiando de dirección y protegiendo el balón del rival (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las diferencias del futsal con el fútbol de campo y la técnica de conducción con la planta en espacios pequeños (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un futsal reducido en equipos mixtos aplicando la conducción, valorando el buen trato del balón (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la conducción en futsal, cómo manejé el balon, para qué me sirve jugar en poco espacio (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad de género y el buen trato del balón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica de conducción en el futsal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta la conducción del balón en el futsal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conducimos en futsal',
      'De ejercicios de conducción a un juego reducido cuidando el balón.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Futsal: pase, pared y finalización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Futsal: pase, pared y finalización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Futsal: pase, pared y finalización',
      'El pase de precisión, la pared y la finalización en el fútbol de salón. Desarrolla el juego colectivo asociativo y la definición.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos pases de precisión, la jugada de pared y la finalización en pocos toques, colaborando en tríos y cuartetos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el pase corto, la jugada de pared y los criterios para finalizar en el espacio reducido del futsal (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Aplicamos en un partido de futsal jugadas de pared que terminen en finalización, analizando las decisiones tomadas (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la asociación, cómo finalice la jugada, para qué me sirve el juego colectivo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra compañerismo y juego colectivo en el futsal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el pase, la pared y la finalización en futsal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta pases, paredes y finalización en el futsal.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Asociamos y finalizamos en futsal',
      'De ejercicios de pared a jugadas de asociación y finalización.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: control y conducción del balón
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Fútbol: control y conducción del balón';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Fútbol: control y conducción del balón',
      'El control y la conducción del balón con distintas superficies del pie en el fútbol. Mejora el manejo individual del balón.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el control del balón con distintas superficies del pie y la conducción por un circuito con obstáculos, cambiando de ritmo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las superficies de contacto para controlar y conducir el balón, y la diferencia entre conducción de velocidad y de protección (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Recorremos un circuito de conducción cronometrado sin perder el balón, registrando nuestra mejora tras varios intentos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del control, cómo conduje el balon, para qué me sirve el dominio en el partido (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra perseverancia al mejorar su dominio del balón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el control y los tipos de conducción del balón.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta control y conducción del balón en un circuito.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Controlamos y conducimos',
      'De ejercicios de control a un circuito de conducción con obstáculos.',
      'ludica',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: pases, recepción y finalización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Fútbol: pases, recepción y finalización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Fútbol: pases, recepción y finalización',
      'El pase, la recepción orientada y la finalización al arco en el fútbol. Fortalece el juego asociado y la definición.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Jugamos rondos practicando pases y recepción orientada, y finalizamos con remate buscando precisión antes que potencia (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de pase, la recepción orientada y los criterios para finalizar la jugada con eficacia (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Construimos una jugada colectiva de varios pases que termine en finalización y la ejecutamos en el partido (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del pase y la finalización, cómo me asocie con mi equipo, para qué me sirve el juego colectivo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la comunicación y la cooperación en el juego colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los pases, la recepción orientada y la finalización.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta pases, recepción y finalización en una jugada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pasamos, recibimos y finalizamos',
      'De rondos a una jugada colectiva que termina en finalización.',
      'ludica',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: bote y cambios de dirección
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Baloncesto: bote y cambios de dirección';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Baloncesto: bote y cambios de dirección',
      'El bote del balón y los cambios de mano y dirección en el baloncesto, con equidad de género. Desarrolla el manejo del balón en movimiento.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el bote con ambas manos sin mirar el balón y los cambios de mano y dirección en un circuito con conos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de bote (protección, velocidad, cambio de mano) y la posición básica para desplazarse con el balón (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Recorremos un circuito de bote aplicando cambios de mano y dirección, cuidando no cometer dobles ni pasos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del bote, cómo controlé los cambios, para qué me sirve desplazarme con el balon (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad de género y la concentración en el juego.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los tipos de bote y los cambios de dirección.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta el bote con cambios de mano y dirección en un circuito.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Boteamos y cambiamos',
      'De ejercicios de bote a un circuito con cambios de mano y dirección.',
      'ludica',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: pases y lanzamiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Baloncesto: pases y lanzamiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Baloncesto: pases y lanzamiento',
      'Los tipos de pase y la técnica del lanzamiento a canasta en el baloncesto. Fortalece el juego colectivo y la finalización.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos pases de pecho, picados y sobre la cabeza por parejas, y el lanzamiento a canasta cuidando la posición de la mano y el codo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de pase y la técnica del lanzamiento (base, mano de tiro, extensión) para finalizar con eficacia (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos un concurso de pases y lanzamientos por equipos, registrando aciertos y corrigiendo la técnica (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los pases y el lanzamiento, cómo mejoré mi técnica, para qué me sirve finalizar (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra cooperación y esfuerzo en el juego colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los tipos de pase y la técnica del lanzamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta pases y lanzamientos a canasta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pasamos y lanzamos',
      'De pases por parejas a un concurso de lanzamientos.',
      'ludica',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: entrada a bandeja y rebote
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Baloncesto: entrada a bandeja y rebote';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Baloncesto: entrada a bandeja y rebote',
      'La entrada a bandeja con doble ritmo y la técnica del rebote en el baloncesto. Consolida la finalización cerca del aro y la lucha por el balón.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la entrada a bandeja con el doble ritmo (paso, paso, salto) y el rebote con salto y posición para capturar el balón tras el tiro (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el doble ritmo de la bandeja y la técnica del rebote (posición, salto, captura) para finalizar y recuperar el balón (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido reducido que otorga puntos por bandejas y rebotes bien ejecutados, valorando el esfuerzo (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la bandeja y el rebote, cómo gané la posición, para qué me sirve finalizar y recuperar (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra esfuerzo y juego limpio en la lucha por el balón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el doble ritmo de la bandeja y la técnica del rebote.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta entradas a bandeja y capturas de rebote.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Entramos a canasta y reboteamos',
      'De ejercicios de bandeja a un juego que premia el rebote ganado.',
      'integrada',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: regate y desmarque
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=2
      AND titulo='Fútbol: regate y desmarque';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',2,
      'Fútbol: regate y desmarque',
      'El regate para superar al rival y el desmarque para recibir el balón en el fútbol. Desarrolla la habilidad individual y la movilidad sin balón.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos regates para superar a un rival en espacios reducidos y desmarques de apoyo para recibir el balón en zonas libres (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de regate y desmarque, la movilidad sin balón y cuándo conviene encarar, pasar o recibir (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Aplicamos en un juego reducido una jugada de desmarque y regate que permita progresar hacia el arco (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del regate y el desmarque, cómo me libere de la marca, para qué me sirve en el juego (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra decisión y lectura del juego colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los tipos de regate y desmarque.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta regates y desmarques en el partido de fútbol.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Regateamos y nos desmarcamos',
      'De ejercicios de regate y desmarque a jugadas en el partido.',
      'ludica',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: voleo y posición base
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Voleibol: voleo y posición base';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Voleibol: voleo y posición base',
      'El voleo de dedos y la posición base del voleibol, con equidad de género. Desarrolla el control del balón por arriba.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el voleo de dedos con buena forma de manos y la posición base, y voleamos por parejas buscando que el balón no caiga (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del voleo y la importancia de la posición base para reaccionar a tiempo en el juego (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un reto cooperativo contando cuántos voleos encadenamos sin que el balón toque el suelo, con equidad de participación (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del voleo, cómo coloqué mis manos, para qué me sirve controlar el balon por arriba (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad de género y la cooperación en el voleibol.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del voleo y la posición base.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta el voleo de dedos manteniendo la posición base.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voleamos con los dedos',
      'De autopases a un juego cooperativo de voleos sin que caiga el balón.',
      'integrada',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: defensa baja y recepción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Voleibol: defensa baja y recepción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Voleibol: defensa baja y recepción',
      'La defensa baja de antebrazo y la recepción del saque en el voleibol. Fortalece la construcción del juego.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la defensa baja de antebrazo formando la plataforma y la recepción orientada del saque hacia la zona del colocador (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica de la defensa baja y la recepción orientada, y la ubicación de los receptores para construir el ataque (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos encadenando recepción y colocación, valorando la calidad de la primera recepción del equipo (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la defensa baja, cómo orienté el balon, para qué me sirve construir el juego (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra concentración y apoyo en la recepción del equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la defensa baja y la recepción orientada.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta defensa baja y recepción en el juego.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Defendemos y recibimos',
      'De ejercicios de antebrazo a un juego de recepción organizada.',
      'ludica',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: saques y recepciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Voleibol: saques y recepciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Voleibol: saques y recepciones',
      'El saque por abajo y por arriba y la recepción organizada en el voleibol. Inicia y organiza el juego del equipo.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el saque por abajo y por arriba buscando pasar la red con dirección, y organizamos la recepción entre varios compañeros (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del saque y la ubicación de los receptores en la cancha para recibir y armar el ataque (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido reducido donde cada punto inicia con un saque válido y una recepción organizada, rotando los puestos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del saque, cómo me ubique para recibir, para qué me sirve iniciar y organizar el juego (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la responsabilidad y la organización en el equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del saque y la recepción organizada.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta saques y recepciones en un partido reducido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sacamos y recibimos',
      'De la técnica del saque a un juego de saque y recepción.',
      'ludica',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: remate y bloqueo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Voleibol: remate y bloqueo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Voleibol: remate y bloqueo',
      'El remate de ataque y el bloqueo en la red del voleibol. Desarrolla la finalización y la primera defensa del equipo.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el remate con carrera y salto sobre colocaciones, y el bloqueo saltando junto a la red con las manos firmes (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del remate y del bloqueo, y cómo se complementan ataque y defensa en la red (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Armamos una jugada de tres toques que termine en remate e intentamos bloquearla, valorando el trabajo en la red (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del remate y el bloqueo, cómo coordiné el salto, para qué me sirve atacar y defender (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la coordinación y el respeto por el rival en la red.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del remate y del bloqueo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta remate y bloqueo en una jugada de tres toques.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rematamos y bloqueamos',
      'De la técnica de remate a jugadas de ataque y bloqueo.',
      'integrada',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: rotación y juego de tres toques
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Voleibol: rotación y juego de tres toques';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Voleibol: rotación y juego de tres toques',
      'La rotación reglamentaria y la organización del juego de tres toques en el voleibol. Consolida el juego colectivo equitativo.',
      1, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la rotación de las seis posiciones y organizamos el juego de tres toques (recepción, colocación, ataque), ocupando todos los puestos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la regla de la rotación, las posiciones y la organización del juego de tres toques para atacar con orden (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido aplicando la rotación y el juego de tres toques, asegurando la participación equitativa (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la rotación, cómo organice los tres toques, para qué me sirve el juego en equipo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora la participación equitativa y el orden colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la rotación y la organización del juego de tres toques.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica la rotación y el juego de tres toques en un partido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rotamos y jugamos tres toques',
      'De la rotación a un partido aplicando el juego de tres toques.',
      'integrada',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Gimnasia artística: volteos y equilibrios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Gimnasia artística: volteos y equilibrios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Gimnasia artística: volteos y equilibrios',
      'Habilidades gimnásticas de suelo: volteos, equilibrios y posiciones invertidas básicas. Desarrolla el esquema corporal y la seguridad.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos volteos adelante y atrás sobre colchonetas con ayuda, y ensayamos equilibrios y posiciones invertidas básicas con seguridad (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las normas de seguridad de la gimnasia de suelo, la técnica de los volteos y la importancia de la ayuda y la progresión (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Armamos una secuencia corta de suelo (volteo, equilibrio y posición final) y la presentamos ante el grupo con seguridad (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de las habilidades de suelo, cómo cuide mi seguridad, para qué me sirve controlar mi cuerpo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume normas de seguridad y confianza en la práctica gimnástica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica de los volteos y las normas de seguridad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una secuencia corta de habilidades de suelo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rodamos y nos equilibramos',
      'De ejercicios guiados a una secuencia corta de suelo con ayuda.',
      'ludica',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Deporte alternativo de la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Deporte alternativo de la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Deporte alternativo de la comunidad',
      'Práctica de un deporte alternativo según la disciplina y el contexto de la comunidad. Amplía la cultura deportiva y fomenta la convivencia.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Elegimos y practicamos un deporte alternativo disponible en la comunidad (ajedrez, tenis de mesa u otro), aprendiendo sus reglas jugando (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el reglamento básico del deporte alternativo elegido y su valor para la recreación, la salud y la convivencia comunitaria (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos un torneo interno del deporte alternativo con reglas adaptadas y roles de arbitraje y organización (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del deporte alternativo, cómo me integré al grupo, para qué me sirve conocer deportes de mi contexto (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora la diversidad de deportes de su comunidad y la convivencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce el reglamento básico de un deporte alternativo del contexto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Organiza y participa en un torneo de un deporte alternativo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Practicamos un deporte de la comunidad',
      'Del reconocimiento de un deporte alternativo a un torneo interno adaptado.',
      'cultural',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Gimnasia rítmica y expresión corporal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='4°' AND trimestre=3
      AND titulo='Gimnasia rítmica y expresión corporal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','4°',3,
      'Gimnasia rítmica y expresión corporal',
      'Habilidades de gimnasia rítmica con elementos (aros, cintas, pelotas) y expresión corporal al ritmo de la música. Desarrolla la coordinación y la creatividad.',
      4, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Exploramos manejos de elementos de gimnasia rítmica (aros, cintas, pelotas) acompañando el ritmo de la música con movimiento y expresión (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las habilidades de la gimnasia rítmica, la relación entre movimiento, ritmo y expresión, y sus normas de práctica segura (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Creamos y presentamos una coreografía corta con un elemento, cuidando la coordinación y la sincronización del grupo (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la gimnasia rítmica, cómo expresé con mi cuerpo, para qué me sirve coordinar movimiento y ritmo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora la expresión corporal y la creatividad en el trabajo grupal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende las habilidades de la gimnasia rítmica y su relación con el ritmo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una coreografía breve con elementos de gimnasia rítmica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nos movemos con ritmo',
      'De ejercicios con elementos a una coreografía grupal breve con música.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
