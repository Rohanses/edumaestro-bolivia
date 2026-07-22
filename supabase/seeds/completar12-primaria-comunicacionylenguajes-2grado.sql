-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Comunicación y Lenguajes · 2° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 2do año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El abecedario y el orden alfabético
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='El abecedario y el orden alfabético';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',1,
      'El abecedario y el orden alfabético',
      'Reconocimiento de las letras del abecedario y su uso para ordenar palabras alfabéticamente. El texto lo presenta con el cuento del monito Tito y el Abecedario de Animales Bolivianos.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos el cuento del monito Tito y nombramos un animal boliviano para cada letra (jucumari, quirquincho, titi), armando el abecedario ilustrado del curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el ABECEDARIO como el conjunto ordenado de las veintisiete letras del castellano: ese orden nos permite buscar palabras en el diccionario y en las listas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos el fichero alfabético del curso ordenando los nombres de todos los estudiantes de la A a la Z y lo usamos para pasar lista. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí del abecedario? ¿Cómo ordené los nombres? ¿Para qué sirve el orden alfabético? ¿Qué letra me costó ubicar? Descubrimos que ordenar facilita buscar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora la fauna boliviana presente en las palabras que trabaja.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce las letras del abecedario y comprende la utilidad del orden alfabético.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Ordena alfabéticamente listas de palabras y nombres del curso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El monito Tito nos enseña el abecedario',
      'Abecedario y ordenamiento alfabético con fauna boliviana.',
      'ludica',4,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La invitación: lectura y escritura
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='La invitación: lectura y escritura';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',1,
      'La invitación: lectura y escritura',
      'Lectura del modelo de invitación del texto y producción de una propia, identificando sus partes: a quién se invita, a qué, cuándo y dónde. Se cuida la presentación del escrito.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos la invitación a la inauguración de la biblioteca infantil que trae el texto y subrayamos quién invita, a qué acto, en qué fecha y en qué lugar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Nombramos las PARTES DE LA INVITACIÓN: el encabezado con quién invita, el motivo del acto, la fecha y la hora, el lugar y una frase de cierre cordial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos y decoramos una invitación real para que las familias asistan a una actividad del curso, y la entregamos en casa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la invitación? ¿Cómo organicé sus partes? ¿Para qué sirve invitar por escrito? ¿Qué dato olvidé? Vemos que escribir sirve para convocar a la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Cuida la presentación de sus escritos y se dirige con cortesía a quien invita.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Identifica las partes de una invitación y la información que debe contener.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Redacta y presenta una invitación completa para una actividad real.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Te invito a nuestra actividad',
      'Partes de la invitación y su producción escrita.',
      'creativa',4,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Familia de palabras: primitivas y derivadas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='Familia de palabras: primitivas y derivadas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',1,
      'Familia de palabras: primitivas y derivadas',
      'Reconocimiento de las familias de palabras que comparten una raíz común, como invitación, invitado e invitar. Se amplía el vocabulario formando nuevas palabras.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos el diálogo del texto donde Mateo pregunta en qué se parecen invitación, invitado e invitar, y coloreamos con un mismo color la parte que comparten. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la FAMILIA DE PALABRAS: todas nacen de una palabra primitiva y comparten su raíz; las derivadas se forman agregando partes al inicio o al final. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Construimos en el cuaderno tres familias de palabras a partir de raíces del contexto (pan, flor, tierra) y las usamos en oraciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de las familias de palabras? ¿Cómo encontré la raíz? ¿Para qué me sirve? ¿Cuál familia fue más grande? Notamos que las palabras se relacionan entre sí. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Muestra curiosidad por descubrir cómo se forman las palabras nuevas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la relación entre palabras primitivas y derivadas de una misma familia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Forma familias de palabras a partir de una raíz y las emplea en oraciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que son familia',
      'Palabras primitivas y derivadas a partir de una raíz común.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Artículos determinados e indeterminados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='Artículos determinados e indeterminados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',1,
      'Artículos determinados e indeterminados',
      'Distinción entre artículos determinados (el, la, los, las) e indeterminados (un, una, unos, unas) y su concordancia con el sustantivo, completando oraciones del texto.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Completamos las oraciones del texto con el artículo que corresponde (el niño juega con el balón, unos trompos giran) y leemos en voz alta para comprobar si suena bien. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los ARTÍCULOS: los determinados nombran algo conocido (el, la, los, las) y los indeterminados algo no definido (un, una, unos, unas); concuerdan en género y número. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos un cuadro de doble entrada con doce sustantivos del aula y el artículo determinado e indeterminado que les corresponde. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de los artículos? ¿Cómo supe cuál usar? ¿Para qué sirve la concordancia? ¿Cuál confundí? Descubrimos que los artículos acompañan al sustantivo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Revisa su escritura y corrige la concordancia con autonomía creciente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue los artículos determinados de los indeterminados y su concordancia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Emplea correctamente los artículos al completar y producir oraciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El, la, un, una: cada uno en su lugar',
      'Artículos determinados e indeterminados y su concordancia.',
      'ludica',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El uso de la mayúscula
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='El uso de la mayúscula';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',1,
      'El uso de la mayúscula',
      'Aplicación de las reglas básicas de la mayúscula: al iniciar el escrito, después del punto y en los nombres propios de personas, lugares e instituciones.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos el texto del libro y analizamos las palabras resaltadas, descubriendo entre todos por qué Juan, Mario y los nombres de lugares llevan mayúscula. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Nombramos las REGLAS DE LA MAYÚSCULA: al empezar un escrito, después de punto y en todo nombre propio de persona, lugar, institución o país. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos un párrafo sobre nuestra comunidad aplicando las mayúsculas y lo intercambiamos con un compañero para revisarlo juntos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la mayúscula? ¿Cómo la apliqué? ¿Para qué sirve al leer? ¿Qué error corregí? Vemos que las reglas ayudan a que otros nos entiendan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Revisa el trabajo de sus compañeros con respeto y sugiere mejoras.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende las reglas básicas del uso de la mayúscula.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Aplica correctamente la mayúscula en la producción de textos breves.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las letras que se hacen grandes',
      'Reglas de uso de la mayúscula en nombres propios y tras el punto.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La historieta: comprensión y producción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='La historieta: comprensión y producción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',1,
      'La historieta: comprensión y producción',
      'Lectura de historietas del texto, reconociendo sus viñetas, globos de diálogo y onomatopeyas, y creación de una historieta propia de tres viñetas.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos las historietas del texto por parejas dando voz a cada personaje y señalamos los globos de diálogo y las onomatopeyas como el beee de las ovejas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los ELEMENTOS DE LA HISTORIETA: las viñetas ordenan la historia, los globos contienen lo que dicen los personajes y las onomatopeyas imitan sonidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Creamos una historieta de tres viñetas sobre una escena de nuestra escuela y armamos la revista del curso con todas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la historieta? ¿Cómo usé los globos? ¿Para qué sirven las onomatopeyas? ¿Qué me costó dibujar? Disfrutamos contar historias con imágenes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Aporta con creatividad y respeta las ideas de sus compañeras y compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce las viñetas, los globos de diálogo y las onomatopeyas de la historieta.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Produce una historieta breve con secuencia narrativa clara.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuento con dibujos y globos',
      'Elementos de la historieta y su producción en tres viñetas.',
      'creativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Sinónimos y analogías
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=1
      AND titulo='Sinónimos y analogías';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',1,
      'Sinónimos y analogías',
      'Reconocimiento de palabras de significado parecido y resolución de analogías sencillas que relacionan pares de palabras, ampliando el vocabulario.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Jugamos a cambiar palabras de una oración por otras que significan lo mismo (bonito por lindo, casa por vivienda) sin que cambie el sentido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los SINÓNIMOS como palabras de significado parecido y la ANALOGÍA como la relación entre pares: pájaro es a volar como pez es a nadar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Resolvemos ocho analogías del texto y creamos dos propias con elementos de nuestra comunidad para el desafío del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de los sinónimos? ¿Cómo resolví las analogías? ¿Para qué sirve tener más palabras? ¿Cuál me costó? Notamos que nuestro vocabulario se amplía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Persevera ante los ejercicios de razonamiento verbal sin desanimarse.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la relación de significado entre sinónimos y en las analogías.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Sustituye palabras por sinónimos y resuelve analogías sencillas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que se parecen',
      'Sinónimos y analogías para enriquecer el vocabulario.',
      'investigativa',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Textos informativos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='Textos informativos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',2,
      'Textos informativos',
      'Lectura de textos informativos del libro para identificar el tema y los datos que aportan, diferenciándolos de los textos que cuentan historias.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos un texto informativo del libro sobre nuestro contexto y subrayamos con colores el tema principal y tres datos que aporta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el TEXTO INFORMATIVO: su propósito es dar a conocer hechos reales con datos verdaderos, a diferencia del cuento que narra historias imaginadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos una ficha informativa sobre un animal o lugar de nuestra región con tres datos verificados y la exponemos en el mural. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de los textos informativos? ¿Cómo encontré los datos? ¿Para qué sirven? ¿En qué se diferencian del cuento? Valoramos la información verdadera. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Verifica la información antes de compartirla con sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue el texto informativo de otros tipos de texto por su propósito.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Identifica el tema y los datos de un texto informativo y produce una ficha.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Textos que nos informan',
      'Identificación del tema y los datos en textos informativos.',
      'investigativa',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Conectores de secuencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='Conectores de secuencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',2,
      'Conectores de secuencia',
      'Uso de conectores que ordenan las ideas en el tiempo (primero, luego, después, finalmente) para narrar y describir procesos de la vida cotidiana.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Ordenamos entre todos los pasos para preparar una api o llegar a la escuela, colocando tarjetas con primero, luego, después y finalmente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Nombramos los CONECTORES DE SECUENCIA como palabras que ordenan los hechos en el tiempo y ayudan a que quien lee siga el proceso sin perderse. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos el proceso de una actividad de nuestra casa en cuatro pasos usando los conectores y lo ilustramos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de los conectores? ¿Cómo ordené los pasos? ¿Para qué sirven al explicar? ¿Cuál usé más? Vemos que ordenar las ideas ayuda a entendernos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Escucha y respeta el orden de participación en las actividades grupales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la función de los conectores de secuencia en un texto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Emplea conectores de secuencia para narrar procesos de su vida cotidiana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Primero, luego, finalmente',
      'Conectores de secuencia en la narración de procesos.',
      'ludica',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Signos de interrogación y exclamación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='Signos de interrogación y exclamación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',2,
      'Signos de interrogación y exclamación',
      'Uso de los signos de interrogación y exclamación al inicio y al final del enunciado, y su efecto en la entonación al leer en voz alta.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos en voz alta las mismas oraciones como pregunta, exclamación y afirmación, notando cómo cambia nuestra voz en cada caso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos que en castellano los SIGNOS se escriben DOBLES: uno de apertura y otro de cierre, tanto para preguntar como para exclamar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos un diálogo breve entre dos personajes usando preguntas y exclamaciones, y lo dramatizamos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de estos signos? ¿Cómo cambió mi voz? ¿Para qué sirven al leer? ¿Qué olvidé escribir? Descubrimos que los signos guían la lectura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Participa con entusiasmo en las dramatizaciones y respeta el turno de sus pares.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende el uso de los signos de interrogación y exclamación de apertura y cierre.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Escribe y lee enunciados aplicando correctamente ambos signos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Preguntamos y exclamamos',
      'Signos de interrogación y exclamación en la escritura y la lectura.',
      'ludica',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La poesía: expresión oral y sentimiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='La poesía: expresión oral y sentimiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',2,
      'La poesía: expresión oral y sentimiento',
      'Lectura y recitado de poemas breves, reconociendo el verso y la estrofa, y expresando lo que el poema hace sentir. Se recitan poemas de autores bolivianos.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Escuchamos y recitamos en rueda un poema breve del texto, marcando con palmadas dónde termina cada verso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los ELEMENTOS DE LA POESÍA: el verso es cada línea, la estrofa agrupa varios versos y el poema expresa sentimientos con palabras cuidadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Preparamos y presentamos un recital de poesía del curso, cada estudiante con un poema breve memorizado o leído con expresión. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la poesía? ¿Cómo reciné con expresión? ¿Para qué sirve expresar sentimientos? ¿Qué poema me gustó? Valoramos la belleza de las palabras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Expresa sus sentimientos con confianza y escucha con respeto a los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Reconoce el verso y la estrofa como elementos de la poesía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Recita poemas breves con entonación y expresión adecuadas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La poesía se dice con el corazón',
      'Verso, estrofa y recitado expresivo de poemas.',
      'cultural',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La rima en los poemas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='La rima en los poemas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',2,
      'La rima en los poemas',
      'Identificación de la rima como repetición de sonidos finales entre versos, y creación de rimas propias con palabras del contexto.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Buscamos en los poemas del texto las palabras que riman y las agrupamos en el pizarrón según su sonido final. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la RIMA como la coincidencia de sonidos al final de los versos: hace que el poema sea musical y más fácil de recordar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Creamos en parejas una estrofa de cuatro versos con rima sobre nuestra escuela y la presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la rima? ¿Cómo encontré palabras que riman? ¿Para qué sirve en el poema? ¿Cuál me costó? Descubrimos que jugar con sonidos es divertido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Colabora con su pareja de trabajo aportando ideas para la creación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la rima como repetición de sonidos finales entre versos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Crea estrofas con rima empleando palabras de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que suenan igual al final',
      'La rima: reconocimiento y creación de versos.',
      'creativa',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Uso de ce - ci
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='Uso de ce - ci';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',2,
      'Uso de ce - ci',
      'Escritura correcta de palabras con las sílabas ce y ci, diferenciando su sonido del de ca, co y cu, con vocabulario de uso frecuente.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Clasificamos palabras del texto en dos columnas según la c suene fuerte (casa, cocina) o suave (cebolla, cielo) y las leemos en voz alta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos que la letra C cambia de sonido: con a, o, u suena fuerte, y con e, i suena suave como en cena, cielo y cintura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos una lista ilustrada de doce palabras con ce y ci del contexto y la usamos como banco de palabras del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí sobre ce y ci? ¿Cómo distinguí los sonidos? ¿Para qué me sirve al escribir? ¿Qué palabra me costó? Notamos que una letra puede tener dos sonidos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Escribe con cuidado y consulta cuando duda de la ortografía de una palabra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende que la letra c cambia de sonido según la vocal que la acompaña.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Escribe correctamente palabras con las sílabas ce y ci.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ce y ci: la c que suena suave',
      'Escritura de palabras con ce - ci y su diferencia con ca, co, cu.',
      'investigativa',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Textos argumentativos: doy mi opinión
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=2
      AND titulo='Textos argumentativos: doy mi opinión';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',2,
      'Textos argumentativos: doy mi opinión',
      'Producción oral y escrita de opiniones sencillas con una razón que las sustente, sobre temas de la vida escolar y comunitaria.',
      3, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Realizamos un debate sencillo sobre un tema del curso (si conviene tener un huerto escolar) y cada estudiante da su opinión con una razón. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el TEXTO ARGUMENTATIVO: expresa una opinión y la sostiene con razones; usa expresiones como yo pienso que, porque y por eso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos un párrafo con nuestra opinión sobre el cuidado del agua en la escuela, incluyendo dos razones, y lo publicamos en el mural. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí al opinar? ¿Cómo sostuve mi idea? ¿Para qué sirven las razones? ¿Qué opinión distinta escuché? Aprendemos que opinar exige pensar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Expresa su opinión con respeto y acepta que otros piensen distinto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende que una opinión se sostiene con razones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Redacta un texto breve con su opinión y las razones que la respaldan','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Yo opino porque',
      'Expresión de opiniones con razones que las sustenten.',
      'investigativa',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La autobiografía: escribo mi historia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='La autobiografía: escribo mi historia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',3,
      'La autobiografía: escribo mi historia',
      'Producción de la autobiografía siguiendo un orden temporal desde el nacimiento hasta el presente, incorporando datos personales y momentos significativos.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Conversamos con la familia y traemos tres datos de nuestra historia (dónde nací, qué me gustaba de pequeño, un momento importante) para compartir en el curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la AUTOBIOGRAFÍA como el relato que una persona escribe sobre su propia vida, ordenado en el tiempo y escrito en primera persona. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos e ilustramos nuestra autobiografía en una página y armamos el libro Nuestras historias para la biblioteca de aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí al escribir mi historia? ¿Cómo la ordené? ¿Para qué sirve conocerla? ¿Qué dato me emocionó? Valoramos nuestra propia vida y la de los demás. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Valora su historia personal y escucha con respeto la de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende las características de la autobiografía y su orden temporal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Redacta su autobiografía en primera persona con hechos ordenados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Esta es mi historia',
      'Producción escrita de la autobiografía en orden temporal.',
      'creativa',4,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El mapa conceptual
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='El mapa conceptual';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',3,
      'El mapa conceptual',
      'Organización de la información de un texto breve en un mapa conceptual con la idea principal al centro y las secundarias enlazadas.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos un texto breve del libro y subrayamos juntos la idea principal y tres ideas secundarias con distintos colores. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el MAPA CONCEPTUAL como un esquema que organiza la información: la idea principal va al centro y de ella salen las ideas secundarias enlazadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Construimos en el cuaderno el mapa conceptual del texto leído y lo usamos para exponer el contenido ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí con el mapa conceptual? ¿Cómo elegí la idea principal? ¿Para qué me sirve al estudiar? ¿Qué me costó? Vemos que organizar ayuda a recordar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Organiza su trabajo con orden y presenta sus esquemas con claridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Distingue la idea principal de las secundarias en un texto breve.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Construye un mapa conceptual y lo emplea para exponer un contenido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Organizo lo que aprendo',
      'Construcción de mapas conceptuales a partir de un texto.',
      'investigativa',4,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Conectores de contraste
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='Conectores de contraste';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',3,
      'Conectores de contraste',
      'Uso de conectores que expresan oposición entre ideas (pero, sin embargo, en cambio) en la producción de textos breves.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Completamos oraciones del texto eligiendo el conector que expresa oposición (quería salir, pero llovía) y las leemos comprobando el sentido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los CONECTORES DE CONTRASTE: unen dos ideas que se oponen, como pero, sin embargo y en cambio, y hacen el texto más preciso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos seis oraciones sobre nuestra comunidad usando conectores de contraste y las compartimos en el cuaderno de textos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de estos conectores? ¿Cómo cambian el sentido? ¿Para qué sirven? ¿Cuál usé más? Notamos que podemos expresar ideas más complejas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Revisa sus textos buscando mejorar la claridad de sus ideas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la función de los conectores que expresan contraste.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Emplea conectores de contraste en la producción de oraciones y textos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pero, en cambio, sin embargo',
      'Conectores de contraste en la escritura de textos breves.',
      'ludica',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Palabras graves y su acentuación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='Palabras graves y su acentuación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',3,
      'Palabras graves y su acentuación',
      'Reconocimiento de las palabras graves por la sílaba tónica y aplicación de la regla de tildación cuando no terminan en vocal, n o s.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Pronunciamos palabras del texto dando palmadas en cada sílaba y marcamos en cuál cae la fuerza de la voz para descubrir las graves. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la PALABRA GRAVE: lleva la fuerza en la penúltima sílaba y se tilda solo cuando no termina en vocal, ni en n, ni en s, como en árbol y lápiz. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Clasificamos veinte palabras en un cuadro según sean graves con tilde o sin tilde, y justificamos cada caso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de las palabras graves? ¿Cómo encontré la sílaba fuerte? ¿Para qué sirve la regla? ¿Cuál me costó? Vemos que la tilde tiene reglas claras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Aplica las reglas ortográficas con atención y corrige sus errores.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la regla de tildación de las palabras graves.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Identifica y tilda correctamente palabras graves en sus escritos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La fuerza en la penúltima sílaba',
      'Identificación y tildación de palabras graves.',
      'investigativa',4,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Homógrafos: palabras iguales, significados distintos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='Homógrafos: palabras iguales, significados distintos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',3,
      'Homógrafos: palabras iguales, significados distintos',
      'Reconocimiento de palabras que se escriben igual pero tienen significados diferentes, y comprensión de su sentido por el contexto de la oración.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Leemos pares de oraciones del texto con la misma palabra (la llama camina, la llama del fuego) y descubrimos por qué significan cosas distintas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos los HOMÓGRAFOS como palabras que se escriben igual pero significan cosas diferentes: el contexto de la oración nos dice cuál es su sentido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Elaboramos tarjetas ilustradas con seis homógrafos, cada una con dos dibujos y dos oraciones, para el juego del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de los homógrafos? ¿Cómo supe su significado? ¿Para qué sirve el contexto? ¿Cuál me sorprendió? Descubrimos que las palabras dependen del contexto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Muestra curiosidad por los juegos de significado de la lengua.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende que los homógrafos se distinguen por el contexto de la oración.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Emplea homógrafos en oraciones que muestran sus distintos significados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La misma palabra, otro sentido',
      'Homógrafos y comprensión del significado por el contexto.',
      'ludica',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El diálogo: expresión oral y escrita
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='El diálogo: expresión oral y escrita';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',3,
      'El diálogo: expresión oral y escrita',
      'Participación en diálogos respetando turnos y escritura de diálogos usando la raya y los signos correspondientes, a partir de situaciones cotidianas.',
      2, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Dramatizamos en parejas una conversación cotidiana (en la feria, en la posta) cuidando escuchar antes de responder. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos el DIÁLOGO ESCRITO: cada intervención empieza con raya y en renglón aparte, y los signos de interrogación y exclamación marcan la entonación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos en el cuaderno el diálogo que dramatizamos, usando la raya correctamente, y lo leemos con las voces de los personajes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí del diálogo? ¿Cómo lo escribí? ¿Para qué sirve escuchar? ¿Qué me costó? Vemos que conversar bien también se aprende. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Respeta los turnos de palabra y escucha con atención a su interlocutor.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la estructura del diálogo escrito y el uso de la raya.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Participa en diálogos orales y los transcribe con los signos adecuados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conversamos y lo escribimos',
      'El diálogo oral y su representación escrita con raya.',
      'ludica',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Concordancia entre sustantivo y adjetivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Comunicación y Lenguajes' AND grado='2°' AND trimestre=3
      AND titulo='Concordancia entre sustantivo y adjetivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Comunicación y Lenguajes','2°',3,
      'Concordancia entre sustantivo y adjetivo',
      'Aplicación de la concordancia de género y número entre el sustantivo y el adjetivo que lo acompaña, revisando y corrigiendo textos propios.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Práctica','Corregimos entre todos oraciones con errores de concordancia (las casa bonito) explicando en voz alta qué hay que cambiar y por qué. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Teoría','Explicamos la CONCORDANCIA: el adjetivo toma el mismo género y número que el sustantivo al que acompaña, por eso decimos casas bonitas y no casas bonito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Producción','Escribimos la descripción de un paisaje de nuestra región con seis adjetivos y revisamos la concordancia con un compañero. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Comunicación y Lenguajes','Valoración','¿Qué aprendí de la concordancia? ¿Cómo corregí los errores? ¿Para qué sirve? ¿Qué me costó? Notamos que escribir bien es también revisar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SER','Revisa sus producciones con paciencia y acepta las correcciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','SABER','Comprende la concordancia de género y número entre sustantivo y adjetivo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Comunicación y Lenguajes','HACER','Aplica y corrige la concordancia en la producción de descripciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Que todo concuerde',
      'Concordancia de género y número entre sustantivo y adjetivo.',
      'investigativa',4,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
