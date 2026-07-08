-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Naturales · 4° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los movimientos de la Tierra: rotación y traslación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=1
      AND titulo='Los movimientos de la Tierra: rotación y traslación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','4°',1,
      'Los movimientos de la Tierra: rotación y traslación',
      'La Tierra: características y movimientos de rotación y traslación, con sus efectos (el día y la noche, las estaciones). Representación con modelos sencillos.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Con una pelota (Tierra), una linterna (Sol) y una etiqueta pegada en Bolivia, hacemos girar la pelota sobre sí misma y alrededor de la linterna: descubrimos cuándo es de día y por qué cambian las estaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos los MOVIMIENTOS de la Tierra: la ROTACIÓN (gira sobre su eje en 24 horas, produce el DÍA y la NOCHE) y la TRASLACIÓN (viaja alrededor del Sol en un año, produce las ESTACIONES). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Cada estudiante elabora una maqueta o esquema del Sol y la Tierra mostrando los dos movimientos con flechas y explica sus efectos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los movimientos de la Tierra? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Muestra asombro por el orden del universo y la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Diferencia la rotación de la traslación y sus efectos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Representa los movimientos terrestres con modelos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Tierra gira y viaja.',
      'La rotación y la traslación de la Tierra y sus efectos, con modelos y linternas.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El saneamiento básico y el cuidado del agua
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=1
      AND titulo='El saneamiento básico y el cuidado del agua';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','4°',1,
      'El saneamiento básico y el cuidado del agua',
      'El saneamiento básico: aguas residuales, residuos sólidos, drenaje pluvial y alcantarillado. La preservación del agua potable y la adaptación al cambio climático.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Seguimos el viaje del agua en nuestra casa: ¿de dónde llega limpia y a dónde va sucia? Investigamos si en la comunidad hay alcantarillado o pozo, y qué pasa con la basura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos el SANEAMIENTO BÁSICO: el agua potable, las AGUAS RESIDUALES, los RESIDUOS SÓLIDOS, el drenaje pluvial y el alcantarillado, y por qué preservar el agua potable frente al cambio climático. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos elaboramos un esquema del recorrido del agua en la comunidad (llegada limpia, uso, salida) y proponemos acciones de saneamiento y ahorro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el saneamiento y el agua? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el uso responsable del agua y el manejo de residuos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende el saneamiento básico y la preservación del agua.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Analiza el ciclo del agua en su comunidad y propone mejoras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De dónde viene y a dónde va el agua.',
      'El saneamiento básico y el cuidado del agua potable en la comunidad.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Animales vertebrados e invertebrados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=2
      AND titulo='Animales vertebrados e invertebrados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','4°',2,
      'Animales vertebrados e invertebrados',
      'Los animales vertebrados e invertebrados: características, clasificación y diversidad. Ejemplos de la fauna de Bolivia y su importancia en los ecosistemas.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Clasificamos animales de la región en dos grupos tocándonos la espalda: ¿tiene columna como nosotros o no? El perro, el pez, la lombriz, la araña, el ave: ¿dónde van? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos los animales VERTEBRADOS (con columna: mamíferos, aves, peces, reptiles, anfibios) y los INVERTEBRADOS (sin columna: insectos, arácnidos, moluscos, gusanos), con la diversidad de la fauna boliviana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','Cada estudiante elabora una tabla de clasificación con cinco animales de Bolivia por grupo, con un dato de cada uno y su importancia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre los vertebrados e invertebrados? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora la diversidad de la fauna boliviana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Clasifica animales en vertebrados e invertebrados con sus grupos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Organiza y describe la fauna del contexto según su clasificación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'¿Con hueso o sin hueso?',
      'Vertebrados e invertebrados: clasificación y diversidad de la fauna boliviana.',
      'investigativa',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La energía térmica, solar y eólica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=2
      AND titulo='La energía térmica, solar y eólica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','4°',2,
      'La energía térmica, solar y eólica',
      'Las formas de energía: térmica (calor), solar (Sol) y eólica (aire, viento). Noción, características, fuentes, usos y cuidado en la vida de la comunidad.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Sentimos el calor del Sol en una piedra oscura, hacemos girar un molinillo de papel con nuestro soplo (viento) y observamos cómo el calor hierve el agua. ¿De dónde viene cada energía? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos las formas de ENERGÍA: TÉRMICA (el calor que cocina y calienta), SOLAR (la del Sol, que da luz y calor) y EÓLICA (la del viento), sus FUENTES, usos y por qué son energías limpias que cuidan la Madre Tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos construimos un juguete que use una de estas energías (molinillo de viento, cocina solar sencilla) y explicamos cómo funciona. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre las energías térmica, solar y eólica? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Valora las energías limpias como cuidado de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Reconoce las fuentes y usos de la energía térmica, solar y eólica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Construye un dispositivo que aproveche una energía limpia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La energía que mueve el mundo.',
      'La energía térmica, solar y eólica: fuentes limpias para la comunidad.',
      'investigativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La nutrición y el manejo higiénico de los alimentos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=3
      AND titulo='La nutrición y el manejo higiénico de los alimentos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','4°',3,
      'La nutrición y el manejo higiénico de los alimentos',
      'La nutrición: el manejo higiénico de los alimentos y las prácticas de higiene. Los grupos de alimentos y una dieta equilibrada según el contexto cultural.',
      3, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Analizamos cómo preparamos la comida en casa: ¿lavamos las manos y los alimentos? Clasificamos los alimentos de la región según lo que aportan al cuerpo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos la NUTRICIÓN con el MANEJO HIGIÉNICO de los alimentos (lavado, cocción, conservación) y los GRUPOS de alimentos para una DIETA EQUILIBRADA con productos de la región. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos elaboramos un menú equilibrado de un día con alimentos locales y un decálogo de higiene en la cocina para llevar a casa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre la nutrición y la higiene? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume prácticas de higiene y alimentación responsables.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Comprende los grupos de alimentos y el manejo higiénico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Diseña menús equilibrados y prácticas de higiene alimentaria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del campo a la mesa, con higiene.',
      'La nutrición, los grupos de alimentos y el manejo higiénico de la comida.',
      'productiva',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El autocuidado y el cuidado del otro
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Naturales' AND grado='4°' AND trimestre=3
      AND titulo='El autocuidado y el cuidado del otro';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Naturales','4°',3,
      'El autocuidado y el cuidado del otro',
      'El autocuidado y el cuidado del otro ante conductas que ponen en riesgo la integridad. Medidas de prevención para el cuidado del cuerpo y la salud integral.',
      4, 4, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Práctica','Conversamos con confianza y respeto: ¿qué partes de mi cuerpo son solo mías?, ¿a quién acudo si algo me hace sentir incómodo o en peligro? Diferenciamos secretos buenos y malos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Teoría','Sistematizamos el AUTOCUIDADO y el CUIDADO DEL OTRO: reconocer las situaciones de RIESGO, decir NO, pedir ayuda a personas de confianza, y las MEDIDAS DE PREVENCIÓN para proteger nuestro cuerpo y salud integral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Producción','En equipos elaboramos la red de personas de confianza y un cartel de derechos sobre el cuerpo, con la regla de pedir ayuda siempre. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Naturales','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí sobre el autocuidado? ¿Cómo lo aprendí: observando, experimentando o investigando? ¿Para qué me sirve para cuidar mi salud y la Madre Tierra? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SER','Asume el cuidado de su integridad y el respeto por la de los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','SABER','Reconoce situaciones de riesgo y medidas de autocuidado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Naturales','HACER','Identifica su red de apoyo y practica el pedir ayuda.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi cuerpo, mi tesoro.',
      'El autocuidado y la prevención ante situaciones que ponen en riesgo la integridad.',
      'integrada',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
