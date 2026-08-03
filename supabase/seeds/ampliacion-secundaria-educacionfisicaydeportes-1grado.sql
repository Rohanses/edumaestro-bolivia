-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Educación Física y Deportes · 1° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas de Educación Secundaria Comunitaria Productiva 2023, área 2.12 Educación Física y Deportes, contenidos del Primer Año..
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Alimentación saludable e hidratación en la actividad física
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Alimentación saludable e hidratación en la actividad física';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Alimentación saludable e hidratación en la actividad física',
      'Pautas de alimentación sana e hidratación adecuada durante la práctica física, con productos del contexto boliviano. Fortalece hábitos de vida saludable y cuidado del cuerpo.',
      1, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Registramos qué desayunamos y cuánta agua bebemos antes de la clase, comparando loncheras con frutas y cereales andinos (quinua, cañahua) frente a alimentos ultraprocesados (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los grupos de alimentos y la función del agua en el rendimiento físico: energía, termorregulación y recuperación muscular durante el ejercicio (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos en grupo un plan de hidratación y una lonchera saludable para las sesiones de la semana, con alimentos accesibles de la comunidad (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí sobre mi alimentación, cómo cuido mi hidratación, para qué me sirve en el deporte y en la vida diaria (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora el cuidado de su cuerpo asumiendo hábitos de alimentación e hidratación saludables.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Explica la función de los grupos de alimentos y del agua en la actividad física.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Elabora un plan de alimentación e hidratación con productos de su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comemos y nos hidratamos para movernos mejor',
      'Del análisis de la lonchera y el consumo de agua a un plan de hidratación para la clase.',
      'integrada',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Medidas biométricas e IMC: diagnóstico de mi condición física
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Medidas biométricas e IMC: diagnóstico de mi condición física';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Medidas biométricas e IMC: diagnóstico de mi condición física',
      'Toma de medidas biométricas (talla, peso, IMC) y tests funcionales para diagnosticar la condición física inicial. Permite fijar metas personales de mejora.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Nos medimos en parejas la talla y el peso, y realizamos tests funcionales sencillos (flexiones, salto, resistencia) anotando los resultados con respeto y sin burlas (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos qué es el Índice de Masa Corporal y para qué sirven los tests funcionales como diagnóstico de la condición física y de la salud integral (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Completamos una ficha personal con nuestras medidas y resultados, y fijamos una meta realista de mejora para el trimestre (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de mi condición física, cómo me sentí al medirme, para qué me sirve conocer mi punto de partida (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra respeto y confianza al registrar sus medidas y las de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende el significado del IMC y de los tests funcionales de diagnóstico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Registra sus medidas biométricas y define una meta de mejora física.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Me conozco: mido mi cuerpo y mi condición',
      'De la toma de medidas y tests funcionales a una ficha personal de condición física.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Movilidad articular y estiramiento para prevenir lesiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Movilidad articular y estiramiento para prevenir lesiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Movilidad articular y estiramiento para prevenir lesiones',
      'Importancia y práctica de la movilidad articular y el estiramiento muscular antes y después del ejercicio. Previene lesiones y mejora el rendimiento motriz.',
      3, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Realizamos una rutina de movilidad articular de cabeza a pies y ejercicios de estiramiento suave, sintiendo la diferencia entre músculo frío y músculo activado (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos por qué la movilidad articular y el estiramiento previenen lesiones, y en qué se diferencian el calentamiento inicial y la vuelta a la calma (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Diseñamos en grupo una secuencia corta de calentamiento y la dirigimos ante la clase, corrigiendo posturas entre compañeros (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí sobre el calentamiento, cómo cuido mis articulaciones, para qué me sirve estirar antes y despues del ejercicio (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume el cuidado del cuerpo realizando el calentamiento con responsabilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la función de la movilidad articular y el estiramiento en la prevención de lesiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Diseña y dirige una secuencia de calentamiento y vuelta a la calma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preparamos y cuidamos el cuerpo',
      'De una rutina guiada de movilidad y estiramiento a una secuencia propia de calentamiento.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: técnica de la carrera de velocidad (60 m y 100 m)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Atletismo: técnica de la carrera de velocidad (60 m y 100 m)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Atletismo: técnica de la carrera de velocidad (60 m y 100 m)',
      'Fundamentos técnicos de las carreras de velocidad de 60 y 100 metros: salida, aceleración y llegada. Se practica con equidad de género y espíritu de superación.',
      4, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Jugamos a las salidas rápidas ante distintas señales y realizamos piques cortos en la cancha, cuidando la postura, el braceo y la zancada (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las fases de la carrera de velocidad (salida, aceleración, velocidad máxima y llegada) y las reglas básicas de las pruebas de 60 y 100 metros (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos una mini competencia de 60 metros con equidad de género, cronometrando y registrando marcas para superarnos a nosotros mismos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la carrera de velocidad, cómo mejoré mi técnica, para qué me sirve correr con eficiencia (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la competencia sana respetando a compañeras y compañeros con equidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce las fases y el reglamento básico de las carreras de velocidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta la técnica de velocidad en una prueba de 60 metros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Corremos rápido con buena técnica',
      'De juegos de reacción a una carrera de 60 m aplicando la técnica de velocidad.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: carreras de relevos (5 × 80 m) y entrega del testigo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Atletismo: carreras de relevos (5 × 80 m) y entrega del testigo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Atletismo: carreras de relevos (5 × 80 m) y entrega del testigo',
      'Técnica de las carreras de relevos y la entrega del testigo en equipo. Desarrolla la coordinación, la comunicación y el trabajo comunitario.',
      1, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos entregas del testigo en marcha y realizamos postas por equipos, coordinando la salida del receptor con la llegada del compañero (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica de entrega y recepción del testigo, las zonas de cambio y el reglamento básico de las carreras de relevos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Competimos en un relevo 5 × 80 m por equipos mixtos, evaluando la limpieza de las entregas y la coordinación del grupo (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del relevo, cómo me coordiné con mi equipo, para qué me sirve trabajar en conjunto (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra cooperación y responsabilidad en el trabajo de equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica de entrega del testigo y las zonas de cambio.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta la entrega y recepción del testigo en una carrera de relevos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Corremos en equipo: el relevo',
      'Del juego de postas a un relevo 5 × 80 m con entregas limpias del testigo.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Atletismo: iniciación a los lanzamientos (disco y jabalina)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Atletismo: iniciación a los lanzamientos (disco y jabalina)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Atletismo: iniciación a los lanzamientos (disco y jabalina)',
      'Iniciación a las pruebas de campo de lanzamiento de disco y jabalina con implementos adaptados. Desarrolla la fuerza, la coordinación y la seguridad.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Lanzamos objetos adaptados y seguros (pelotas, aros, implementos caseros) explorando el gesto del disco y de la jabalina, respetando turnos y zonas de lanzamiento (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica básica de los lanzamientos de disco y jabalina, las medidas de seguridad y el reglamento de iniciación a las pruebas de campo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Construimos implementos adaptados con materiales reciclados y realizamos una jornada de lanzamientos midiendo distancias con seguridad (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los lanzamientos, cómo cuide la seguridad, para qué me sirve coordinar fuerza y técnica (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume normas de seguridad y respeto en las pruebas de lanzamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce la técnica básica y las reglas de seguridad de disco y jabalina.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta el gesto técnico de lanzamiento con implementos adaptados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lanzamos con técnica y seguridad',
      'De lanzamientos con implementos caseros a la técnica básica del disco y la jabalina.',
      'creativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Capacidades condicionales: resistencia aeróbica y fuerza
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Capacidades condicionales: resistencia aeróbica y fuerza';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Capacidades condicionales: resistencia aeróbica y fuerza',
      'Desarrollo de las capacidades condicionales de resistencia aeróbica, fuerza, velocidad y flexibilidad mediante juegos y circuitos. Mejora la salud y la condición física.',
      3, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Recorremos un circuito por estaciones (trote continuo, saltos, abdominales, sentadillas) midiendo cómo cambian nuestra respiración y pulso (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos qué son las capacidades condicionales (fuerza, resistencia, velocidad, flexibilidad) y cómo el ejercicio regular mejora la salud comunitaria (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Diseñamos una rutina personal de tres ejercicios para mejorar nuestra resistencia y fuerza, adaptada a lo que podemos hacer en casa (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de mis capacidades fisicas, cómo respondio mi cuerpo, para qué me sirve entrenarlas con constancia (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra constancia y esfuerzo personal en el desarrollo de su condición física.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende las capacidades condicionales y su relación con la salud.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Diseña y ejecuta una rutina de resistencia y fuerza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Circuito de condición física',
      'De un circuito por estaciones a una rutina personal de resistencia y fuerza.',
      'ludica',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Capacidades coordinativas y juegos tradicionales bolivianos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=1
      AND titulo='Capacidades coordinativas y juegos tradicionales bolivianos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',1,
      'Capacidades coordinativas y juegos tradicionales bolivianos',
      'Desarrollo de las capacidades coordinativas (orientación, equilibrio, ritmo, reacción) a través de juegos tradicionales de la comunidad. Rescata saberes lúdicos propios.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Jugamos juegos tradicionales bolivianos como la thunkuña (rayuela), el wichi wichi y las tumbalatas, identificando qué capacidad coordinativa desarrolla cada uno (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las capacidades coordinativas (orientación, equilibrio, ritmo, reacción, diferenciación) y su presencia en los juegos propios de nuestra cultura (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos una feria de juegos tradicionales para la clase, explicando las reglas y la capacidad coordinativa que ejercita cada juego (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los juegos de mi comunidad, cómo coordiné mis movimientos, para qué me sirve valorar lo nuestro (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora los juegos tradicionales de su comunidad como patrimonio cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende las capacidades coordinativas y su desarrollo mediante el juego.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Organiza y explica juegos tradicionales que desarrollan la coordinación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Jugamos lo nuestro y coordinamos',
      'De juegos tradicionales como la thunkuña a una feria de juegos coordinativos.',
      'cultural',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Futsal (fútbol de salón): fundamentos y reglamento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Futsal (fútbol de salón): fundamentos y reglamento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Futsal (fútbol de salón): fundamentos y reglamento',
      'Introducción al fútbol de salón: dimensiones de la cancha, número de jugadores, reglas básicas y equidad de género. Desarrolla el juego colectivo en espacios reducidos.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Jugamos partidos reducidos de fútbol de salón en equipos mixtos, descubriendo las diferencias con el fútbol de campo (espacio, balón, número de jugadores) (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el reglamento básico del futsal: medidas de la cancha, jugadores, faltas, saques y la importancia de la equidad de género en el juego (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Elaboramos en grupo un cartel con las reglas básicas del fútbol de salón y lo aplicamos arbitrando un partido entre compañeros (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del futsal, cómo respete las reglas, para qué me sirve jugar en equipo con equidad (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica el juego limpio y la equidad de género en el fútbol de salón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce el reglamento básico del futsal y sus diferencias con el fútbol.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica las reglas del futsal arbitrando y jugando un partido reducido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocemos el futsal',
      'De un partido guiado a un cuadro con las reglas básicas del fútbol de salón.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Futsal: conducción, pase y pared
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Futsal: conducción, pase y pared';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Futsal: conducción, pase y pared',
      'Fundamentos técnicos del fútbol de salón: conducción del balón con la planta, pase de precisión y la pared (pase y va). Mejora la técnica individual y colectiva.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la conducción del balón con la planta del pie en zigzag entre conos y realizamos pases de precisión y paredes por parejas y tríos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica de conducción con la planta, el pase corto de precisión y la jugada de pared, y por qué son claves en el espacio reducido del futsal (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Aplicamos en un partido de futsal al menos una jugada de pared por equipo, observando cómo el pase y va desborda a la defensa (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la conducción y el pase, cómo colabore con mi compañero, para qué me sirve la pared en el juego (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra compañerismo y juego colectivo en el fútbol de salón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica de conducción, pase y la jugada de pared.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta conducción, pases de precisión y paredes en el juego.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conducimos y hacemos paredes',
      'De ejercicios por parejas a una jugada de pared en el partido de futsal.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: conducción y dominio del balón
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Fútbol: conducción y dominio del balón';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Fútbol: conducción y dominio del balón',
      'Técnica de conducción del balón con las distintas superficies del pie y ejercicios de dominio (control). Desarrolla el manejo individual del balón.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Realizamos ejercicios de dominio del balón (toques con empeine, muslo y planta) y conducimos el balón por un circuito con obstáculos, cambiando de ritmo (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las superficies de contacto del pie para conducir y controlar el balón, y la diferencia entre conducción de velocidad y de protección (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Recorremos un circuito de conducción cronometrado sin perder el balón, y registramos nuestra mejora tras varios intentos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la conducción, cómo controlé el balon, para qué me sirve el dominio en el partido (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra perseverancia al mejorar su dominio del balón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce las superficies de contacto y los tipos de conducción del balón.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta la conducción y el control del balón en un circuito.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dominamos el balón',
      'De ejercicios de control a un circuito de conducción con obstáculos.',
      'ludica',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: pases, recepciones y cabeceo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Fútbol: pases, recepciones y cabeceo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Fútbol: pases, recepciones y cabeceo',
      'Técnica del pase y la recepción del balón con distintas superficies, y la iniciación al cabeceo. Fortalece el juego asociado y la comunicación en equipo.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Jugamos rondos (quita balón) por grupos practicando pases y recepciones al primer toque, y realizamos ejercicios de cabeceo con balones suaves (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de pase (raso, elevado, corto, largo), la recepción orientada y la técnica segura del cabeceo con la frente (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Construimos una jugada colectiva de tres pases que termine en un cabeceo al arco, y la ejecutamos en el partido (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del pase y la recepción, cómo me comunique con mi equipo, para qué me sirve el juego asociado (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la comunicación y el respeto en el juego colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los tipos de pase, la recepción orientada y el cabeceo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta pases, recepciones y cabeceo en una jugada colectiva.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pasamos, recibimos y cabeceamos',
      'De rondos por grupos a una jugada colectiva con pases y remate de cabeza.',
      'ludica',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fútbol: remate y tiro al arco
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Fútbol: remate y tiro al arco';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Fútbol: remate y tiro al arco',
      'Técnica del remate y el tiro al arco con precisión y potencia, respetando la equidad de género. Culmina el aprendizaje de los fundamentos del fútbol.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos remates al arco desde distintas posiciones buscando precisión antes que potencia, alternando pie derecho e izquierdo y turnándonos de arqueros (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del remate (apoyo, contacto con empeine, orientación) y las decisiones para elegir entre precisión y potencia en el tiro al arco (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos un concurso de tiro al arco por equipos mixtos con blancos y puntajes, valorando la técnica más que la fuerza (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del remate, cómo mejoré mi puntería, para qué me sirve decidir entre precision y potencia (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad de género y el juego limpio en la finalización.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce la técnica del remate y los criterios de precisión y potencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta remates y tiros al arco con técnica adecuada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rematamos al arco',
      'De ejercicios de puntería a un concurso de tiro al arco con equidad.',
      'ludica',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: dribling y desplazamientos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Baloncesto: dribling y desplazamientos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Baloncesto: dribling y desplazamientos',
      'Fundamentos del bote (dribling) del baloncesto y los desplazamientos defensivos y ofensivos. Desarrolla el manejo del balón y la ubicación en la cancha.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el bote con mano derecha e izquierda sin mirar el balón, y realizamos desplazamientos con cambios de dirección y velocidad en la cancha (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de dribling (protección, velocidad, cambio de mano) y los desplazamientos defensivos con la posición básica del baloncesto (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Recorremos un circuito de dribling con conos aplicando cambios de mano y dirección, cuidando no cometer dobles ni pasos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del dribling, cómo controlé el bote, para qué me sirve desplazarme con el balon (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra concentración y respeto por las reglas del baloncesto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los tipos de dribling y los desplazamientos básicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta el dribling con cambios de mano y dirección en un circuito.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Boteamos y nos desplazamos',
      'De ejercicios de bote a un circuito de dribling con cambios de dirección.',
      'ludica',6,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: pases, paradas y pívot
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Baloncesto: pases, paradas y pívot';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Baloncesto: pases, paradas y pívot',
      'Técnica de los pases del baloncesto, las paradas en uno y dos tiempos y el uso del pívot. Fortalece el juego colectivo y el respeto por el reglamento.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos pases de pecho, picados y sobre la cabeza por parejas, y ejercitamos las paradas y el pívot para no cometer pasos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos los tipos de pase, la parada en uno y dos tiempos y la regla del pívot, comprendiendo por qué evitan la infracción de pasos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Aplicamos en un juego reducido una jugada que incluya pase, parada y pívot antes de pasar o lanzar, respetando el reglamento (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de los pases y el pivot, cómo respete las reglas, para qué me sirve en el juego de equipo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica el respeto al reglamento y la cooperación en el equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende los tipos de pase, las paradas y la regla del pívot.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta pases, paradas y pívot en una jugada de baloncesto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pasamos, paramos y pivoteamos',
      'De pases por parejas a una jugada con parada y pívot dentro de las reglas.',
      'ludica',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Baloncesto: lanzamiento y entrada a bandeja
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=2
      AND titulo='Baloncesto: lanzamiento y entrada a bandeja';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',2,
      'Baloncesto: lanzamiento y entrada a bandeja',
      'Técnica del lanzamiento a canasta y la entrada a bandeja (doble ritmo). Culmina los fundamentos del baloncesto con la finalización.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el lanzamiento a canasta cuidando la posición de la mano y el codo, e iniciamos la entrada a bandeja con el doble ritmo (paso, paso, salto) (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del lanzamiento (base, mano de tiro, extensión) y el doble ritmo de la entrada a bandeja para finalizar cerca del aro (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos un concurso de lanzamientos y bandejas por equipos, registrando aciertos y corrigiendo la técnica entre compañeros (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del lanzamiento y la bandeja, cómo mejoré mi técnica, para qué me sirve finalizar la jugada (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra esfuerzo y apoyo mutuo al mejorar su lanzamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce la técnica del lanzamiento y del doble ritmo de la bandeja.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta lanzamientos a canasta y entradas a bandeja.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lanzamos a la canasta',
      'De ejercicios de tiro a un concurso de bandejas con doble ritmo.',
      'ludica',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: voleo (digitación) y posición base
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Voleibol: voleo (digitación) y posición base';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Voleibol: voleo (digitación) y posición base',
      'Fundamento técnico del voleo o digitación de dedos y la posición base del voleibol. Desarrolla el control del balón por arriba con equidad de género.',
      1, 6, 'Despatriarcalización y equidad de género', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos autopases de voleo cuidando la forma de las manos y la posición base, y luego voleamos por parejas buscando que el balón no caiga (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del voleo o digitación (manos, dedos, flexión de piernas) y la importancia de la posición base para reaccionar a tiempo (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un reto cooperativo por grupos contando cuántos voleos encadenamos sin que el balón toque el suelo, con equidad de participación (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del voleo, cómo coloqué mis manos, para qué me sirve controlar el balon por arriba (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la equidad de género y la cooperación en el voleibol.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del voleo y la función de la posición base.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta el voleo de dedos manteniendo la posición base.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Voleamos con los dedos',
      'De autopases a un juego cooperativo de voleos sin que caiga el balón.',
      'ludica',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: defensa baja (antebrazo)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Voleibol: defensa baja (antebrazo)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Voleibol: defensa baja (antebrazo)',
      'Fundamento técnico de la defensa baja o golpe de antebrazo para recibir balones bajos. Complementa el control del balón y la recepción.',
      2, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el golpe de antebrazo con la plataforma de brazos formando una superficie plana, recibiendo balones lanzados suavemente por un compañero (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica de la defensa baja (plataforma de antebrazos, flexión de piernas, contacto) y cuándo usarla frente al voleo de dedos (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos por parejas encadenando defensa baja y voleo, y registramos cuántas recepciones logramos controlar sin error (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la defensa baja, cómo formé la plataforma, para qué me sirve recibir balones dificiles (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra concentración y apoyo a sus compañeros en la recepción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica de la defensa baja y su uso en el juego.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta la defensa baja de antebrazo para recibir el balón.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Defendemos con antebrazos',
      'De golpes de antebrazo a un juego de recepción con defensa baja.',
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
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Voleibol: saques y recepciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Voleibol: saques y recepciones',
      'Técnica de los saques básicos del voleibol (por abajo) y la recepción del saque. Inicia el juego y organiza la defensa del equipo.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el saque por abajo buscando pasar el balón sobre la red con dirección, y organizamos la recepción del saque entre tres compañeros (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del saque por abajo y la ubicación de los receptores en la cancha para recibir el saque y armar el ataque (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido reducido donde cada punto inicia con un saque válido y una recepción organizada, rotando los puestos (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del saque, cómo me ubique para recibir, para qué me sirve iniciar y organizar el juego (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Practica la responsabilidad y la organización en el equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Conoce la técnica del saque por abajo y la recepción organizada.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta saques y recepciones dentro de un partido reducido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sacamos y recibimos',
      'De saques por abajo a un juego de saque y recepción organizada.',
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
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Voleibol: remate y bloqueo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Voleibol: remate y bloqueo',
      'Iniciación al remate (ataque) y al bloqueo (defensa en la red) del voleibol. Culmina los fundamentos con la finalización y la defensa alta.',
      4, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos el salto y el golpe de remate sobre balones sostenidos, e iniciamos el bloqueo saltando junto a la red con las manos firmes (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la técnica del remate (carrera, salto, golpe) y del bloqueo (salto, posición de manos), y cómo se complementan ataque y defensa (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Armamos una jugada de tres toques (recepción, colocación y remate) e intentamos bloquearla, valorando el trabajo en la red (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí del remate y el bloqueo, cómo coordiné el salto, para qué me sirve atacar y defender en la red (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Demuestra decisión y respeto por el rival en el juego en la red.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica del remate y del bloqueo en el voleibol.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta remate y bloqueo en una jugada de tres toques.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rematamos y bloqueamos',
      'De saltos en la red a una jugada de ataque y bloqueo.',
      'ludica',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Voleibol: rotación y sistemas de juego
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Voleibol: rotación y sistemas de juego';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Voleibol: rotación y sistemas de juego',
      'Comprensión de la rotación reglamentaria y los sistemas básicos de juego del voleibol. Organiza la participación equitativa de todo el equipo.',
      1, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos la rotación de las seis posiciones cada vez que ganamos el saque, ocupando todos los puestos de la cancha por turnos (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos la regla de la rotación, los nombres de las posiciones y un sistema básico de juego que reparte funciones entre los jugadores (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Jugamos un partido aplicando la rotación reglamentaria y un sistema básico, asegurando que todas y todos pasen por cada posición (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de la rotación, cómo cumplí mi función, para qué me sirve organizar el juego en equipo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Valora la participación equitativa de todo el equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la rotación reglamentaria y un sistema básico de juego.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Aplica la rotación y un sistema básico en un partido de voleibol.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rotamos y jugamos en sistema',
      'De la rotación guiada a un partido aplicando un sistema básico.',
      'integrada',6,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Gimnasia artística: volteos y habilidades de suelo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Gimnasia artística: volteos y habilidades de suelo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Gimnasia artística: volteos y habilidades de suelo',
      'Habilidades gimnásticas de suelo: volteos adelante y atrás, equilibrios y posiciones invertidas básicas. Desarrolla el esquema corporal y la seguridad.',
      2, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Practicamos volteos adelante y atrás sobre colchonetas con ayuda del compañero, y ensayamos equilibrios y posiciones invertidas básicas con seguridad (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las normas de seguridad de la gimnasia de suelo, la técnica de los volteos y la importancia de la ayuda y la progresión (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Armamos una secuencia corta de suelo (volteo, equilibrio y posición final) y la presentamos ante el grupo con acompañamiento seguro (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Valoración','Reflexionamos: qué aprendí de las habilidades de suelo, cómo cuide mi seguridad, para qué me sirve controlar mi cuerpo (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SER','Asume normas de seguridad y confianza en la práctica gimnástica.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','SABER','Comprende la técnica de los volteos y las normas de seguridad de suelo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Educación Física y Deportes','HACER','Ejecuta una secuencia corta de habilidades gimnásticas de suelo.','procedimental') RETURNING id INTO v_hac_id;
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
-- T3 · Deporte alternativo en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Deporte alternativo en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Deporte alternativo en la comunidad',
      'Práctica de un deporte alternativo según la disciplina y el contexto de la comunidad (ajedrez, tenis de mesa, raquetas u otro). Amplía la cultura deportiva local.',
      3, 6, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Elegimos y practicamos un deporte alternativo disponible en la comunidad (ajedrez, tenis de mesa u otro), aprendiendo sus reglas básicas jugando (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos el reglamento básico del deporte alternativo elegido y su valor para la recreación, la salud y la convivencia en la comunidad (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Organizamos un pequeño torneo interno del deporte alternativo con reglas adaptadas y roles de arbitraje y organización (Producción)','1 período') RETURNING id INTO v_prod_id;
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
    VALUES (v_cont_id,'Descubrimos un deporte de la comunidad',
      'Del reconocimiento de un deporte local a un torneo interno adaptado.',
      'cultural',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Gimnasia rítmica: habilidades y expresión corporal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Educación Física y Deportes' AND grado='1°' AND trimestre=3
      AND titulo='Gimnasia rítmica: habilidades y expresión corporal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Educación Física y Deportes','1°',3,
      'Gimnasia rítmica: habilidades y expresión corporal',
      'Habilidades de gimnasia rítmica con elementos (aros, cintas, pelotas) y expresión corporal al ritmo de la música. Desarrolla la coordinación, la creatividad y la sensibilidad.',
      4, 6, 'Educación para la salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Práctica','Exploramos movimientos con elementos de gimnasia rítmica (aros, cintas, pelotas), acompañando el ritmo de la música con manejo y expresión corporal (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Teoría','Explicamos las habilidades básicas de la gimnasia rítmica, la relación entre movimiento, ritmo y expresión, y las normas de su práctica segura (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Educación Física y Deportes','Producción','Creamos en grupo una coreografía corta con un elemento y la presentamos ante la clase, cuidando la coordinación y la sincronización (Producción)','1 período') RETURNING id INTO v_prod_id;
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
    VALUES (v_cont_id,'Nos movemos con ritmo y elementos',
      'De ejercicios con elementos a una coreografía grupal breve con música.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
