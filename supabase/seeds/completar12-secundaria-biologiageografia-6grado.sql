-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Biología-Geografía · 6° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Biología-Geografía, 6° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Genotipo, fenotipo y la nomenclatura genética
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='Genotipo, fenotipo y la nomenclatura genética';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'Genotipo, fenotipo y la nomenclatura genética',
      'Estudia los conceptos básicos de la genética: genotipo y fenotipo, gen y alelo, homocigoto y heterocigoto, dominante y recesivo. Sirve para comprender cómo se representa y se transmite la información hereditaria.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de rasgos que reconocemos en nuestras familias (el color de los ojos, la forma del cabello, la estatura entre hermanos de la comunidad) y nos preguntamos con qué palabras la ciencia nombra lo heredado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la NOMENCLATURA GENÉTICA: el genotipo y el fenotipo, el gen y el alelo, los estados homocigoto y heterocigoto y los caracteres dominante y recesivo, para leer con precisión la herencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un glosario ilustrado y un tablero de rasgos del curso que asocia cada genotipo con su fenotipo observable, y lo exponemos explicando cada término. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el genotipo y el fenotipo? ¿Cómo lo aprendí con el tablero de rasgos? ¿Para qué me sirve en mi comunidad para comprender la herencia? ¿Qué dificultades tuve al distinguir los términos? Concluimos que la herencia tiene un lenguaje propio que podemos leer. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la nomenclatura genética como base para comprender la herencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distingue el genotipo del fenotipo y los términos genéticos básicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un glosario ilustrado que relaciona el genotipo y el fenotipo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El lenguaje con que se escribe la herencia.',
      'Investigamos el genotipo, el fenotipo y sus términos.',
      'investigativa',6,'tecnologicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El cuadro de Punnett y la resolución de cruzamientos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='El cuadro de Punnett y la resolución de cruzamientos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'El cuadro de Punnett y la resolución de cruzamientos',
      'Aborda el cuadro de Punnett como herramienta para predecir la descendencia de un cruzamiento y calcular las proporciones genotípicas y fenotípicas. Sirve para resolver problemas de herencia paso a paso.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de preguntas cotidianas sobre la descendencia (el color de las flores de un jardín, el pelaje de los cuyes o conejos que criamos) y buscamos una forma sencilla de predecir cómo saldrán las crías. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el CUADRO DE PUNNETT: la ubicación de los alelos de cada progenitor y el cálculo de las proporciones genotípicas y fenotípicas de la descendencia, para resolver cruzamientos con orden. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un juego de tarjetas con cruzamientos y resolvemos varios cuadros de Punnett en un mural, compartiendo los resultados jugando con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el cuadro de Punnett? ¿Cómo lo aprendí jugando con las tarjetas? ¿Para qué me sirve en mi comunidad para predecir cruces de animales o plantas? ¿Qué dificultades tuve al calcular las proporciones? Concluimos que la herencia se puede predecir con orden y método. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el trabajo ordenado y colaborativo al resolver cruzamientos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Resuelve cruzamientos calculando proporciones con el cuadro de Punnett.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un juego de tarjetas para resolver cuadros de Punnett.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Predecir la herencia con un tablero.',
      'Jugamos a predecir cruzamientos con el cuadro de Punnett.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La dominancia incompleta y la codominancia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='La dominancia incompleta y la codominancia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'La dominancia incompleta y la codominancia',
      'Analiza los patrones de herencia que se apartan de la dominancia simple: la dominancia incompleta, donde el híbrido muestra un rasgo intermedio, y la codominancia, donde ambos alelos se expresan. Sirve para explicar la diversidad de fenotipos.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de mezclas que observamos en la naturaleza (las flores rosadas nacidas de plantas rojas y blancas, el pelaje moteado del ganado criollo) y nos preguntamos por qué a veces los rasgos se combinan y no se ocultan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la HERENCIA INTERMEDIA: la dominancia incompleta, en la que el híbrido muestra un rasgo mezclado, y la codominancia, en la que ambos alelos se expresan a la vez, para explicar nuevos fenotipos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos láminas o modelos con flores y ganado que representan la dominancia incompleta y la codominancia, y los exponemos comparando los fenotipos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la dominancia incompleta y la codominancia? ¿Cómo lo aprendí con los modelos? ¿Para qué me sirve en mi comunidad para entender la variedad de rasgos? ¿Qué dificultades tuve al diferenciar ambos casos? Concluimos que muchos fenotipos nacen de la mezcla de los alelos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la diversidad de rasgos que surge de la herencia intermedia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Diferencia la dominancia incompleta de la codominancia con ejemplos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora modelos que representan la dominancia incompleta y la codominancia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando ningún alelo se impone del todo.',
      'Creamos modelos de dominancia incompleta y codominancia.',
      'creativa',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La herencia ligada al sexo: hemofilia y daltonismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='La herencia ligada al sexo: hemofilia y daltonismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'La herencia ligada al sexo: hemofilia y daltonismo',
      'Estudia la herencia ligada al cromosoma X mediante la hemofilia y el daltonismo, con sus mecanismos de transmisión y la razón por la que afectan más a los varones. Sirve para comprender las enfermedades hereditarias y cuidar la salud familiar.',
      4, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de casos que conocemos de cerca (la hemofilia registrada en pacientes de Bolivia, la dificultad de algunas personas para distinguir el rojo del verde) y nos preguntamos por qué afectan sobre todo a los varones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la HERENCIA LIGADA AL SEXO: la transmisión de la hemofilia y el daltonismo por el cromosoma X, el papel de las mujeres portadoras y la mayor incidencia de estas condiciones en los varones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos cuadros de cruzamiento y un panel informativo sobre la hemofilia y el daltonismo, y lo difundimos valorando el derecho a la salud de las personas afectadas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la herencia ligada al sexo? ¿Cómo lo aprendí con los cuadros de cruzamiento? ¿Para qué me sirve en mi comunidad para comprender estas enfermedades? ¿Qué dificultades tuve al seguir la transmisión? Concluimos que algunos rasgos se heredan por el cromosoma X y merecen respeto y atención. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume con respeto y equidad la situación de las personas con enfermedades hereditarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la herencia ligada al sexo en la hemofilia y el daltonismo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora cuadros de cruzamiento para la herencia ligada al sexo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Rasgos que viajan en el cromosoma X.',
      'Investigamos la herencia ligada al sexo y sus casos.',
      'investigativa',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El árbol genealógico y la herencia familiar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='El árbol genealógico y la herencia familiar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'El árbol genealógico y la herencia familiar',
      'Aborda el árbol genealógico como representación de la transmisión de rasgos a lo largo de las generaciones de una familia. Sirve para rastrear características hereditarias y comprender la historia biológica de la comunidad.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la memoria de nuestras familias (los apellidos, los rasgos que se repiten en abuelos, madres, padres e hijos de la comunidad) y buscamos una forma de representar cómo se heredan las características. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el ÁRBOL GENEALÓGICO: los símbolos de mujeres y varones, las uniones y las generaciones, y el seguimiento de un rasgo heredado a través del tiempo, para leer la herencia en la familia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos el árbol genealógico de un rasgo (el color de los ojos, el tipo de cabello) en nuestras familias, respetando la diversidad, y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el árbol genealógico? ¿Cómo lo aprendí construyendo el de mi familia? ¿Para qué me sirve en mi comunidad para conocer mi historia? ¿Qué dificultades tuve al seguir un rasgo? Concluimos que la herencia cuenta la historia biológica de cada familia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la historia familiar y comunitaria como parte de la identidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Interpreta un árbol genealógico y el seguimiento de un rasgo heredado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construye el árbol genealógico de un rasgo heredado en su familia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La historia de la familia contada por sus rasgos.',
      'Construimos árboles genealógicos de rasgos heredados.',
      'cultural',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las alteraciones cromosómicas estructurales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='Las alteraciones cromosómicas estructurales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'Las alteraciones cromosómicas estructurales',
      'Analiza las alteraciones estructurales de los cromosomas: deleción, duplicación, inversión y translocación, y sus efectos en el organismo. Sirve para comprender el origen de ciertas anomalías genéticas y valorar la prevención.',
      2, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la idea del cromosoma como un texto ordenado y nos preguntamos qué ocurre cuando se pierde, se repite, se invierte o se cambia de lugar una parte de ese texto en los seres vivos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ALTERACIONES CROMOSÓMICAS ESTRUCTURALES: la deleción que pierde un fragmento, la duplicación que lo repite, la inversión que lo voltea y la translocación que lo traslada a otro cromosoma. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un modelo con tiras de papel o plastilina que representa cada alteración estructural, y lo exponemos explicando sus consecuencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las alteraciones cromosómicas? ¿Cómo lo aprendí con el modelo? ¿Para qué me sirve en mi comunidad para comprender la prevención? ¿Qué dificultades tuve al distinguir cada tipo? Concluimos que un cambio en la estructura del cromosoma puede alterar la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el conocimiento de las alteraciones cromosómicas para la prevención.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distingue la deleción, la duplicación, la inversión y la translocación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un modelo de las alteraciones cromosómicas estructurales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando el cromosoma cambia su estructura.',
      'Comprendemos las alteraciones estructurales del cromosoma.',
      'integrada',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las trisomías y monosomías humanas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='Las trisomías y monosomías humanas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'Las trisomías y monosomías humanas',
      'Estudia los errores en el número de cromosomas, con las trisomías (síndromes de Down, Patau y Edwards) y las monosomías, y su relación con la edad materna. Sirve para promover la inclusión y el respeto a la diversidad humana.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos del respeto hacia las personas con síndrome de Down que conviven en nuestras escuelas y comunidades, y nos preguntamos qué ocurre en los cromosomas para que aparezcan estas condiciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los ERRORES CROMOSÓMICOS NUMÉRICOS: las trisomías como el síndrome de Down (21), el de Patau (13) y el de Edwards (18), y las monosomías, con su relación con la edad materna. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una campaña de sensibilización e inclusión sobre el síndrome de Down y las condiciones cromosómicas, y la difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las trisomías y monosomías? ¿Cómo lo aprendí investigando los síndromes? ¿Para qué me sirve en mi comunidad para promover la inclusión? ¿Qué dificultades tuve al comprenderlas? Concluimos que toda persona, sea cual sea su condición, merece respeto e inclusión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume una actitud de inclusión y respeto hacia la diversidad humana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las trisomías y monosomías y sus principales síndromes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una campaña de inclusión sobre las condiciones cromosómicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un cromosoma de más o de menos.',
      'Investigamos las trisomías y monosomías con respeto.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las causas de las alteraciones genéticas y la planificación familiar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=1
      AND titulo='Las causas de las alteraciones genéticas y la planificación familiar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',1,
      'Las causas de las alteraciones genéticas y la planificación familiar',
      'Aborda las causas internas y externas de las alteraciones genéticas (radiación, tabaco, alcohol y drogas) y la planificación familiar como medida de prevención compartida. Sirve para cuidar la salud reproductiva con corresponsabilidad.',
      4, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de hábitos y riesgos presentes en nuestro entorno (el consumo de tabaco, alcohol y otras sustancias, la exposición a radiaciones) y nos preguntamos cómo pueden afectar la salud de las futuras generaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las CAUSAS DE LAS ALTERACIONES GENÉTICAS: los factores internos y los factores externos como la radiación, el tabaco, el alcohol y las drogas, y la planificación familiar como prevención compartida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una cartilla sobre prevención y planificación familiar con corresponsabilidad de la pareja, y la difundimos con lenguaje respetuoso en la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las causas de las alteraciones genéticas? ¿Cómo lo aprendí elaborando la cartilla? ¿Para qué me sirve en mi comunidad para cuidar la salud? ¿Qué dificultades tuve al distinguir los factores? Concluimos que prevenir con información y corresponsabilidad protege a las próximas generaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume la corresponsabilidad de la pareja en el cuidado de la salud reproductiva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las causas internas y externas de las alteraciones genéticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una cartilla de prevención y planificación familiar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Prevenir con información y corresponsabilidad.',
      'Reflexionamos sobre las causas y la prevención genética.',
      'creativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La clonación y sus consideraciones éticas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='La clonación y sus consideraciones éticas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'La clonación y sus consideraciones éticas',
      'Estudia la clonación como técnica que produce organismos genéticamente idénticos y el debate ético que suscita. Sirve para reflexionar sobre los límites y la responsabilidad de la ciencia.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de noticias que despiertan asombro y dudas (la oveja Dolly, la posibilidad de clonar animales productivos como los camélidos) y nos preguntamos hasta dónde debe llegar la ciencia al copiar la vida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la CLONACIÓN: la obtención de organismos genéticamente idénticos, sus tipos y aplicaciones, y las consideraciones éticas sobre sus límites y su uso responsable. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Organizamos en grupos un debate argumentado sobre los beneficios y los riesgos éticos de la clonación, y redactamos conclusiones consensuadas para el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la clonación? ¿Cómo lo aprendí en el debate? ¿Para qué me sirve en mi comunidad para reflexionar sobre la ciencia? ¿Qué dificultades tuve al argumentar? Concluimos que la ciencia necesita límites éticos y responsabilidad social. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume una postura ética y responsable frente a los avances de la ciencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la clonación y las consideraciones éticas que plantea.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Participa en un debate argumentado sobre la clonación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Copiar la vida: ¿hasta dónde?',
      'Investigamos la clonación y su debate ético.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los colores de la biotecnología
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='Los colores de la biotecnología';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'Los colores de la biotecnología',
      'Aborda la clasificación de la biotecnología por colores (verde, roja, amarilla, azul, blanca, dorada, púrpura y negra) según su campo de aplicación. Sirve para reconocer los usos productivos, sanitarios y ambientales de esta ciencia.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de productos y avances presentes en nuestra vida (los alimentos mejorados, las vacunas, los biocombustibles, el tratamiento de residuos) y nos preguntamos cómo se organizan las distintas ramas de la biotecnología. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos LOS COLORES DE LA BIOTECNOLOGÍA: la verde agrícola, la roja sanitaria, la amarilla alimentaria, la azul marina, la blanca industrial, la dorada informática, la púrpura legal y la negra de bioseguridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una rueda o un mural de los colores de la biotecnología con ejemplos bolivianos, y lo exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los colores de la biotecnología? ¿Cómo lo aprendí con la rueda? ¿Para qué me sirve en mi comunidad para reconocer sus usos? ¿Qué dificultades tuve al clasificar las ramas? Concluimos que la biotecnología abarca muchos campos al servicio de la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora los aportes de la biotecnología al bienestar y a la producción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Clasifica las ramas de la biotecnología según sus colores y campos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una rueda de los colores de la biotecnología con ejemplos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una paleta de colores para la biotecnología.',
      'Creamos una rueda de los colores de la biotecnología.',
      'creativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los organismos genéticamente modificados y la bioseguridad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='Los organismos genéticamente modificados y la bioseguridad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'Los organismos genéticamente modificados y la bioseguridad',
      'Analiza los organismos genéticamente modificados o transgénicos, sus aplicaciones en la agricultura y su impacto ambiental y social, junto a las normas de bioseguridad. Sirve para debatir la soberanía alimentaria y el cuidado de la Madre Tierra.',
      3, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de un tema que debate nuestro país (el cultivo de soya transgénica en Santa Cruz, las semillas nativas frente a las modificadas) y nos preguntamos qué beneficios y qué riesgos traen los organismos modificados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos los ORGANISMOS GENÉTICAMENTE MODIFICADOS: su obtención, sus usos en la agricultura y la salud, su impacto ambiental y social, y las normas de bioseguridad que los regulan. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un cuadro de ventajas y riesgos de los transgénicos y una postura sobre la soberanía alimentaria, y lo compartimos con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre los transgénicos? ¿Cómo lo aprendí con el cuadro de ventajas y riesgos? ¿Para qué me sirve en mi comunidad para cuidar la alimentación? ¿Qué dificultades tuve al valorar su impacto? Concluimos que el uso de los transgénicos exige bioseguridad y respeto a la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la soberanía alimentaria y el cuidado de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica los organismos modificados, su impacto y la bioseguridad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un cuadro de ventajas y riesgos de los transgénicos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Genes que cruzan fronteras en el campo.',
      'Investigamos los transgénicos y la bioseguridad.',
      'investigativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las eras geológicas y la historia de la Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='Las eras geológicas y la historia de la Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'Las eras geológicas y la historia de la Tierra',
      'Estudia las eras geológicas (Precámbrico, Paleozoico, Mesozoico y Cenozoico) y los grandes acontecimientos de la historia de la Tierra y de la vida. Sirve para situar el origen y la evolución de los seres vivos en el tiempo profundo.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de huellas del pasado que hallamos en el territorio (los fósiles y las rocas antiguas, las huellas de dinosaurios de Cal Orcko en Sucre) y nos preguntamos cómo se ordena la enorme historia de la Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ERAS GEOLÓGICAS: el Precámbrico, el Paleozoico, el Mesozoico y el Cenozoico, con sus periodos y los grandes acontecimientos de la vida, para ubicar la evolución en el tiempo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una línea de tiempo geológico ilustrada con los principales eventos biológicos de cada era, y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las eras geológicas? ¿Cómo lo aprendí con la línea de tiempo? ¿Para qué me sirve en mi comunidad para comprender el pasado? ¿Qué dificultades tuve al ordenar las eras? Concluimos que la vida tiene una historia larguísima escrita en las rocas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la historia profunda de la Tierra y de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Ordena las eras geológicas y sus principales acontecimientos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Construye una línea de tiempo geológico ilustrada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El largo calendario de la Tierra.',
      'Construimos la línea del tiempo geológico.',
      'cultural',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las teorías de la evolución: lamarckismo y darwinismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='Las teorías de la evolución: lamarckismo y darwinismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'Las teorías de la evolución: lamarckismo y darwinismo',
      'Aborda las principales teorías de la evolución, el lamarckismo y el darwinismo, con la selección natural y las pruebas científicas. Sirve para comprender cómo cambian las especies a lo largo del tiempo.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de adaptaciones que observamos en la naturaleza (el pelaje abundante de las vicuñas ante el frío del altiplano, las formas de las aves según su alimento) y nos preguntamos cómo la ciencia explica el cambio de las especies. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las TEORÍAS DE LA EVOLUCIÓN: el lamarckismo del uso y el desuso, el darwinismo con la selección natural, y las pruebas biogeográficas y paleontológicas que las respaldan. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un cuadro comparativo entre el lamarckismo y el darwinismo con ejemplos, y lo exponemos argumentando con pruebas científicas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las teorías de la evolución? ¿Cómo lo aprendí con el cuadro comparativo? ¿Para qué me sirve en mi comunidad para entender la naturaleza? ¿Qué dificultades tuve al comparar ambas teorías? Concluimos que la selección natural explica el cambio gradual de la vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la explicación científica de la evolución de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Compara el lamarckismo y el darwinismo y sus pruebas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un cuadro comparativo de las teorías de la evolución.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos maneras de explicar el cambio de la vida.',
      'Investigamos el lamarckismo y el darwinismo.',
      'investigativa',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La evolución humana y el proceso de hominización
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='La evolución humana y el proceso de hominización';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'La evolución humana y el proceso de hominización',
      'Estudia el proceso de hominización, desde los australopitecos hasta el Homo sapiens, con los cambios anatómicos y culturales. Sirve para comprender el origen común de la humanidad y valorar su diversidad.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de preguntas sobre nuestro origen (de dónde venimos como humanidad, qué nos une a todos los pueblos) y observamos las huellas de los ancestros que la ciencia ha reconstruido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la EVOLUCIÓN HUMANA: el proceso de hominización desde el Australopithecus hasta el Homo sapiens, con la marcha bípeda, el desarrollo del cerebro y el surgimiento de la cultura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una secuencia ilustrada de la hominización, y la exponemos valorando el origen común y la diversidad de la humanidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la evolución humana? ¿Cómo lo aprendí con la secuencia ilustrada? ¿Para qué me sirve en mi comunidad para valorar la diversidad? ¿Qué dificultades tuve al ordenar las etapas? Concluimos que todos los pueblos compartimos un mismo origen humano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el origen común y la diversidad de todos los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Describe el proceso de hominización y sus principales etapas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una secuencia ilustrada de la evolución humana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El largo camino hacia el ser humano.',
      'Investigamos la evolución humana y la hominización.',
      'cultural',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La taxonomía y la clasificación de los seres vivos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='La taxonomía y la clasificación de los seres vivos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'La taxonomía y la clasificación de los seres vivos',
      'Aborda la taxonomía y la sistemática, con la nomenclatura binomial de Linneo y las categorías de clasificación. Sirve para nombrar y ordenar la diversidad de seres vivos y comunicar el conocimiento sin confusión.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la diversidad de nombres locales de plantas y animales (la papa, la quinua y la llama que reciben distintos nombres según la región) y nos preguntamos cómo la ciencia logra nombrarlos sin confusión. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la TAXONOMÍA: la sistemática de Aristóteles a Linneo, la nomenclatura binomial de género y especie, y las categorías jerárquicas de clasificación, para ordenar y nombrar la vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una ficha taxonómica de especies de nuestra región con su nombre científico y sus categorías, y la exponemos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la taxonomía? ¿Cómo lo aprendí con las fichas? ¿Para qué me sirve en mi comunidad para reconocer las especies? ¿Qué dificultades tuve al aplicar la nomenclatura? Concluimos que dar nombre y orden a la vida facilita el conocimiento compartido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el orden y la comunicación del conocimiento sobre la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la taxonomía y la nomenclatura binomial de Linneo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora fichas taxonómicas de especies de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Poner nombre y orden a la vida.',
      'Investigamos la taxonomía y la nomenclatura de Linneo.',
      'investigativa',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El reino animal y su clasificación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=2
      AND titulo='El reino animal y su clasificación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',2,
      'El reino animal y su clasificación',
      'Estudia las características generales del reino animal y su clasificación en los principales grupos de invertebrados y vertebrados (mamíferos, aves, reptiles, peces y anfibios). Sirve para reconocer y valorar la fauna de Bolivia.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la fauna que conocemos en las ecorregiones de Bolivia (el cóndor de los Andes, el jaguar de la Amazonía, los peces del Pilcomayo, las ranas de los valles) y buscamos agruparla según sus características. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el REINO ANIMAL: las características generales, los invertebrados y los vertebrados con sus grupos de mamíferos, aves, reptiles, peces y anfibios, para clasificar la fauna. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un catálogo ilustrado de la fauna regional clasificada por grupos, y lo exponemos valorando la biodiversidad de Bolivia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el reino animal? ¿Cómo lo aprendí con el catálogo? ¿Para qué me sirve en mi comunidad para cuidar la fauna? ¿Qué dificultades tuve al clasificar los grupos? Concluimos que la fauna de Bolivia es diversa y merece nuestra protección. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la fauna de Bolivia como parte de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Clasifica los principales grupos del reino animal con ejemplos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un catálogo ilustrado de la fauna de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La gran variedad del reino animal.',
      'Investigamos y clasificamos la fauna de nuestra región.',
      'investigativa',6,'naturales','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los ecosistemas y sus componentes bióticos y abióticos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='Los ecosistemas y sus componentes bióticos y abióticos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'Los ecosistemas y sus componentes bióticos y abióticos',
      'Aborda el ecosistema como unidad formada por componentes bióticos y abióticos y sus tipos naturales. Sirve para comprender las interacciones de la vida en las ecorregiones de Bolivia.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de un ecosistema cercano (un bofedal del altiplano, un río de los valles, un bosque de los Yungas) y observamos los seres vivos y los elementos no vivos que lo forman. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos el ECOSISTEMA: los componentes bióticos (productores, consumidores y descomponedores) y los abióticos (agua, suelo, luz y temperatura) y los tipos de ecosistemas naturales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una maqueta o un esquema de un ecosistema local con sus componentes bióticos y abióticos, y lo exponemos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre el ecosistema? ¿Cómo lo aprendí con la maqueta? ¿Para qué me sirve en mi comunidad para cuidar el entorno? ¿Qué dificultades tuve al distinguir los componentes? Concluimos que la vida y el medio forman una trama que debemos equilibrar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el equilibrio del ecosistema como base de la vida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distingue los componentes bióticos y abióticos de un ecosistema.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una maqueta de un ecosistema local con sus componentes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La trama viva del entorno.',
      'Investigamos los componentes de un ecosistema local.',
      'investigativa',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las relaciones tróficas y las cadenas alimentarias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='Las relaciones tróficas y las cadenas alimentarias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'Las relaciones tróficas y las cadenas alimentarias',
      'Estudia las relaciones tróficas, los niveles de productores, consumidores y descomponedores, y el flujo de energía en las cadenas y redes alimentarias. Sirve para comprender la circulación de la energía en la naturaleza.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de la alimentación de los seres vivos de nuestro entorno (el pasto que come el ganado, la rana que atrapa insectos, el halcón que caza) y buscamos ordenar quién se alimenta de quién. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las RELACIONES TRÓFICAS: los niveles de productores, consumidores primarios, secundarios y terciarios, y los descomponedores, con el flujo de energía en cadenas y redes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos cadenas y una red alimentaria de nuestra comunidad ecológica, y las exponemos explicando el flujo de energía. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las relaciones tróficas? ¿Cómo lo aprendí con las cadenas? ¿Para qué me sirve en mi comunidad para entender la naturaleza? ¿Qué dificultades tuve al ordenar los niveles? Concluimos que la energía circula y une a todos los seres vivos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la interdependencia de los seres vivos en la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica los niveles tróficos y el flujo de energía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora cadenas y una red alimentaria de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Quién se alimenta de quién.',
      'Creamos cadenas alimentarias de nuestra comunidad.',
      'creativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las relaciones intraespecíficas e interespecíficas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='Las relaciones intraespecíficas e interespecíficas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'Las relaciones intraespecíficas e interespecíficas',
      'Analiza las relaciones entre los seres vivos: las intraespecíficas, dentro de una misma especie, y las interespecíficas, entre especies distintas (competencia, mutualismo, depredación y parasitismo). Sirve para comprender la convivencia en los ecosistemas.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de convivencias que observamos en el campo (la abeja que poliniza la flor, el ganado que compite por el pasto, el muérdago que parasita al árbol) y nos preguntamos cómo se relacionan los seres vivos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las RELACIONES ECOLÓGICAS: las intraespecíficas dentro de una misma especie y las interespecíficas entre especies, como la competencia, el mutualismo, la depredación y el parasitismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un juego de asociación o un mural que relaciona cada tipo de interacción con ejemplos reales, y lo compartimos jugando con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las relaciones entre los seres vivos? ¿Cómo lo aprendí jugando? ¿Para qué me sirve en mi comunidad para valorar la convivencia? ¿Qué dificultades tuve al distinguir las interacciones? Concluimos que la convivencia sostiene el equilibrio de los ecosistemas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la convivencia y el equilibrio entre los seres vivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distingue las relaciones intraespecíficas e interespecíficas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un juego de asociación sobre las relaciones ecológicas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las formas de convivir en la naturaleza.',
      'Jugamos a reconocer las relaciones entre especies.',
      'ludica',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La biósfera y la ecología del paisaje
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='La biósfera y la ecología del paisaje';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'La biósfera y la ecología del paisaje',
      'Estudia la biósfera como el conjunto de zonas de la Tierra donde existe vida, y la ecología del paisaje con la sucesión, la autorregulación y la biodiversidad. Sirve para valorar la conservación de los espacios naturales de Bolivia.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de áreas protegidas que enorgullecen a Bolivia (el Parque Madidi, el Noel Kempff Mercado) y nos preguntamos por qué es tan importante conservar la variedad de vida del planeta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la BIÓSFERA: la capa donde existe la vida y su relación con la atmósfera, la hidrósfera y la litósfera, y la ECOLOGÍA DEL PAISAJE con la sucesión, la autorregulación y la biodiversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un afiche sobre un área protegida de Bolivia con normas de conservación, y lo difundimos en la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la biósfera y la ecología del paisaje? ¿Cómo lo aprendí con el afiche? ¿Para qué me sirve en mi comunidad para conservar la naturaleza? ¿Qué dificultades tuve al comprender la sucesión? Concluimos que cuidar la biodiversidad es cuidar nuestra propia existencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora la conservación de la biodiversidad y las áreas protegidas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la biósfera y la ecología del paisaje.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un afiche de conservación de un área protegida de Bolivia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La delgada capa que alberga la vida.',
      'Investigamos la biósfera y la conservación del paisaje.',
      'investigativa',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El agua, la hidrósfera y el ciclo del agua
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='El agua, la hidrósfera y el ciclo del agua';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'El agua, la hidrósfera y el ciclo del agua',
      'Aborda el agua como recurso vital, la hidrósfera y el ciclo del agua con sus estados y transformaciones. Sirve para comprender la importancia del agua dulce y su cuidado en la comunidad.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos del agua que sostiene nuestra vida (el Lago Titicaca, los ríos y las vertientes de la comunidad, la lluvia que riega los cultivos) y nos preguntamos cómo circula y se transforma en la naturaleza. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la HIDRÓSFERA: el conjunto de aguas del planeta en estado líquido, sólido y gaseoso, y el CICLO DEL AGUA con la evaporación, la condensación y la precipitación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una maqueta o un esquema del ciclo del agua con ejemplos locales, y lo exponemos valorando el agua dulce. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la hidrósfera y el ciclo del agua? ¿Cómo lo aprendí con la maqueta? ¿Para qué me sirve en mi comunidad para cuidar el agua? ¿Qué dificultades tuve al explicar el ciclo? Concluimos que el agua circula sin cesar y sostiene toda forma de vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora el agua como recurso vital y patrimonio de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica la hidrósfera y las fases del ciclo del agua.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una maqueta del ciclo del agua con ejemplos locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El agua que circula y da vida.',
      'Investigamos la hidrósfera y el ciclo del agua.',
      'investigativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las aguas continentales y oceánicas de la Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='Las aguas continentales y oceánicas de la Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'Las aguas continentales y oceánicas de la Tierra',
      'Estudia la distribución del agua en el planeta: las aguas oceánicas (océanos y mares) y las continentales (ríos, lagos, glaciares y aguas subterráneas). Sirve para reconocer las fuentes de agua dulce y su valor para los pueblos.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de las aguas que conocemos en el territorio (los ríos de la Amazonía, los glaciares andinos que se derriten, los pozos y las vertientes de la comunidad) y buscamos ordenar los tipos de agua del planeta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las AGUAS DE LA TIERRA: las oceánicas de océanos y mares, mayormente saladas, y las continentales dulces de ríos, lagos, glaciares y aguas subterráneas o acuíferos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un mapa o esquema de las fuentes de agua de Bolivia y del mundo, y lo exponemos reconociendo su importancia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las aguas continentales y oceánicas? ¿Cómo lo aprendí con el mapa? ¿Para qué me sirve en mi comunidad para valorar las fuentes de agua? ¿Qué dificultades tuve al clasificarlas? Concluimos que el agua dulce es escasa y sustenta a los pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Valora las fuentes de agua dulce como sustento de los pueblos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Distingue las aguas oceánicas y continentales y sus tipos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un mapa de las fuentes de agua de Bolivia y del mundo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los grandes depósitos de agua del planeta.',
      'Reconocemos las aguas oceánicas y continentales.',
      'cultural',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La gobernanza y la gestión sostenible del agua
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='La gobernanza y la gestión sostenible del agua';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'La gobernanza y la gestión sostenible del agua',
      'Aborda los impactos del uso del agua, la contaminación y la eutrofización, y la gobernanza para su gestión sostenible y equitativa. Sirve para promover el cuidado y el acceso justo al agua en la comunidad.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de problemas reales del agua (la contaminación de la laguna Alalay por cianobacterias, la escasez y la desigualdad en el acceso al agua potable) y nos preguntamos cómo gestionarla con justicia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos la GOBERNANZA DEL AGUA: los impactos de su uso, la contaminación y la eutrofización, y la gestión sostenible, comunitaria y equitativa de este recurso vital. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos un plan de acción comunitario para el uso responsable del agua, y lo presentamos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre la gobernanza del agua? ¿Cómo lo aprendí con el plan de acción? ¿Para qué me sirve en mi comunidad para cuidar el agua? ¿Qué dificultades tuve al proponer soluciones? Concluimos que el agua se cuida y se comparte con justicia y corresponsabilidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume el uso responsable y equitativo del agua en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica los impactos del uso del agua y su gobernanza sostenible.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora un plan de acción comunitario para el cuidado del agua.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar y compartir el agua con justicia.',
      'Proponemos acciones para la gestión sostenible del agua.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las enfermedades infecciosas y su prevención
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°' AND trimestre=3
      AND titulo='Las enfermedades infecciosas y su prevención';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Biología-Geografía','6°',3,
      'Las enfermedades infecciosas y su prevención',
      'Estudia las enfermedades infecciosas producidas por bacterias, hongos y virus, sus vías de transmisión y su prevención, junto al uso adecuado de los antibióticos y la resistencia. Sirve para cuidar la salud comunitaria.',
      4, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Práctica','Partimos de enfermedades que conocemos en la comunidad (las infecciones respiratorias, las diarreas, las enfermedades ligadas a la falta de higiene) y nos preguntamos cómo se contagian y cómo prevenirlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Teoría','Sistematizamos las ENFERMEDADES INFECCIOSAS: las producidas por bacterias, hongos y virus, sus vías de transmisión, la prevención con higiene y el uso adecuado de los antibióticos frente a la resistencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Producción','Elaboramos en grupos una campaña de prevención con hábitos de higiene y lavado de manos, y la difundimos en la escuela y las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Biología-Geografía','Valoración','Respondemos: ¿Qué aprendí sobre las enfermedades infecciosas? ¿Cómo lo aprendí con la campaña? ¿Para qué me sirve en mi comunidad para cuidar la salud? ¿Qué dificultades tuve al comprender las vías de transmisión? Concluimos que prevenir el contagio con higiene protege la salud de todos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SER','Asume hábitos de higiene para el cuidado de la salud comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','SABER','Explica las enfermedades infecciosas, su transmisión y su prevención.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Biología-Geografía','HACER','Elabora una campaña de prevención de enfermedades infecciosas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Prevenir el contagio protege a todos.',
      'Investigamos las enfermedades infecciosas y su prevención.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
