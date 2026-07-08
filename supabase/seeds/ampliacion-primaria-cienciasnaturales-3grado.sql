-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Naturales · 3° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los fenómenos atmosféricos y la predicción del tiempo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=1
      AND titulo='Los fenómenos atmosféricos y la predicción del tiempo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','3°',1,
      'Los fenómenos atmosféricos y la predicción del tiempo',
      'Los fenómenos atmosféricos y sus cambios durante el ciclo de las estaciones. La predicción del tiempo según el contexto y los saberes de la comunidad.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Construimos un instrumento sencillo (una veleta o un pluviómetro con botella) y medimos el viento o la lluvia unos días. Comparamos con las señales que usan los abuelos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos los FENÓMENOS ATMOSFÉRICOS (lluvia, viento, granizo, nubes, heladas) y sus cambios con las ESTACIONES, y las formas de PREDECIR el tiempo con instrumentos y con los saberes de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos registramos el estado del tiempo durante una semana con nuestro instrumento, lo graficamos y comparamos con una predicción de los mayores. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los fenómenos atmosféricos? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora tanto la ciencia como los saberes de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los fenómenos atmosféricos y las estaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Mide y registra fenómenos del tiempo con instrumentos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Científicos del clima.',
      'Los fenómenos atmosféricos y cómo predecir el tiempo con instrumentos y saberes propios.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Gestión de riesgos: lugares seguros en mi comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=1
      AND titulo='Gestión de riesgos: lugares seguros en mi comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','3°',1,
      'Gestión de riesgos: lugares seguros en mi comunidad',
      'Gestión de riesgos: lugares seguros en la familia, la comunidad y la escuela. Normas de actuación y evacuación ante emergencias, con señalética y plan de emergencia.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Ensayamos un simulacro: al sonar la señal, salimos ordenados a la zona segura. Después conversamos: ¿lo hicimos bien?, ¿dónde había peligros en el camino? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos la GESTIÓN DE RIESGOS con los LUGARES SEGUROS, la SEÑALÉTICA de evacuación, las NORMAS de actuación ante sismos, incendios e inundaciones, y el PLAN DE EMERGENCIA de la escuela. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos elaboramos la señalética de evacuación del aula y proponemos mejoras al plan de emergencia de la escuela tras el simulacro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la gestión de riesgos? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume la prevención como cuidado de la vida de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las normas de actuación y evacuación ante emergencias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Participa en simulacros y elabora señalética de seguridad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un plan para estar seguros.',
      'Los lugares seguros, la señalética y el plan de emergencia de la escuela.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los cinco sentidos y su cuidado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=2
      AND titulo='Los cinco sentidos y su cuidado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','3°',2,
      'Los cinco sentidos y su cuidado',
      'Los cinco sentidos: ubicación, función de relación con el entorno y su cuidado. Acciones de higiene y protección de los órganos de los sentidos.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Jugamos a la caja misteriosa: reconocemos objetos solo por el tacto, el olfato o el oído, con los ojos vendados. ¿Qué sentido nos ayudó más en cada caso? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos los CINCO SENTIDOS (vista, oído, olfato, gusto, tacto) con su órgano, su FUNCIÓN de relacionarnos con el mundo, y su CUIDADO: proteger los ojos, los oídos y la piel. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Cada estudiante elabora el mapa de sus sentidos con el órgano de cada uno, un ejemplo de qué percibe y una acción para cuidarlo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los cinco sentidos? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora sus sentidos como puertas para conocer el mundo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la función de cada sentido y su cuidado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Identifica y experimenta con los cinco sentidos y su protección.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descubro el mundo con mis sentidos.',
      'Los cinco sentidos, su función y cómo cuidarlos para conocer el entorno.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La alimentación saludable y el sistema inmunológico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=2
      AND titulo='La alimentación saludable y el sistema inmunológico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','3°',2,
      'La alimentación saludable y el sistema inmunológico',
      'La alimentación saludable y su relación con el sistema inmunológico. La salud integral del cuerpo desde la actividad física y el bienestar emocional.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Anotamos qué comimos, cuánto nos movimos y cómo nos sentimos ayer. Conversamos: ¿qué nos da más energía y mejores defensas: la comida chatarra o la comida de casa? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos la relación entre la ALIMENTACIÓN saludable y el SISTEMA INMUNOLÓGICO, y la SALUD INTEGRAL que suma la ACTIVIDAD FÍSICA y el BIENESTAR EMOCIONAL: cuerpo, movimiento y emociones sanas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos diseñamos el día saludable ideal (comidas de la región, juego o deporte, y momentos de calma) y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la salud integral? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el cuidado integral de su cuerpo, mente y emociones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Relaciona alimentación, actividad física y emociones con la salud.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Planifica hábitos de salud integral para su vida.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuerpo fuerte, defensas fuertes.',
      'La alimentación, la actividad física y las emociones para una salud integral.',
      'investigativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La deforestación y el cuidado de la Madre Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=3
      AND titulo='La deforestación y el cuidado de la Madre Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','3°',3,
      'La deforestación y el cuidado de la Madre Tierra',
      'La deforestación y su efecto en la Madre Tierra en un contexto de cambio climático. La forestación y reforestación como acciones de cuidado y recuperación de los ecosistemas.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Investigamos qué árboles crecen en nuestra región y por qué son importantes. Conversamos qué pasa con el suelo, el agua y los animales cuando desaparecen los bosques. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos la DEFORESTACIÓN y su efecto en el CAMBIO CLIMÁTICO, y las acciones de FORESTACIÓN y REFORESTACIÓN para recuperar los ecosistemas: qué sembrar, cómo cuidar y por qué importa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos preparamos y realizamos una pequeña forestación (semillas o plantines en la escuela o macetas) y hacemos el compromiso de cuidarlas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la deforestación y la reforestación? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el compromiso activo de recuperar la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende la deforestación y el valor de la reforestación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Realiza acciones de forestación y su seguimiento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sembramos futuro.',
      'La deforestación y las acciones de forestación para recuperar la Madre Tierra.',
      'productiva',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los animales como factor de equilibrio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='3°' AND trimestre=3
      AND titulo='Los animales como factor de equilibrio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','3°',3,
      'Los animales como factor de equilibrio',
      'Los animales como factor de equilibrio en la naturaleza. Las cadenas alimentarias sencillas y las consecuencias de romper el equilibrio de los ecosistemas del contexto.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Con tarjetas de seres vivos de nuestra región armamos quién se alimenta de quién: la planta, el insecto, el pájaro. ¿Qué pasa si quitamos una tarjeta? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos las CADENAS ALIMENTARIAS sencillas (productores, consumidores) y cómo los ANIMALES mantienen el EQUILIBRIO, y las consecuencias de romperlo (plagas, extinción, desequilibrio). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos construimos una cadena alimentaria de nuestro entorno con dibujos y flechas, y explicamos qué se desequilibra si falta un ser vivo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el equilibrio y las cadenas alimentarias? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora el equilibrio de la naturaleza y su cuidado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende las cadenas alimentarias y el equilibrio ecológico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Construye cadenas alimentarias del contexto y analiza su equilibrio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'¿Quién se come a quién?',
      'Las cadenas alimentarias y el rol de los animales en el equilibrio natural.',
      'investigativa',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
