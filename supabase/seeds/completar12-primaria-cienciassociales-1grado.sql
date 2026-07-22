-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Ciencias Sociales · 1° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 1er año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · El espacio geográfico donde vive mi familia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='El espacio geográfico donde vive mi familia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'El espacio geográfico donde vive mi familia',
      'Reconocimiento del lugar donde vive la familia y de los elementos naturales y construidos que lo rodean. Se ubica la vivienda respecto de la escuela y de otros puntos de referencia de la zona.',
      1, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Salimos a observar los alrededores de la escuela y nombramos lo que vemos: cerros, ríos, calles, casas y plazas, anotando cuáles son naturales y cuáles hizo la gente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el ESPACIO GEOGRÁFICO como el lugar donde vivimos: tiene elementos naturales (cerros, ríos, árboles) y elementos construidos (casas, calles, escuelas). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Dibujamos un croquis sencillo del recorrido de nuestra casa a la escuela señalando tres puntos de referencia, y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre el lugar donde vivo? ¿Cómo hice mi croquis? ¿Para qué me sirve reconocer referencias? ¿Qué me costó dibujar? Valoramos el espacio que compartimos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Demuestra aprecio por el lugar donde vive y por quienes lo cuidan.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Distingue elementos naturales y construidos del espacio donde vive.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Elabora un croquis sencillo con puntos de referencia de su recorrido cotidiano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dónde vivimos nosotros',
      'Ubicación de la vivienda y elementos del espacio geográfico.',
      'investigativa',4,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Características de los paisajes de mi región
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Características de los paisajes de mi región';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'Características de los paisajes de mi región',
      'Observación y comparación de los paisajes del entorno, identificando si predominan montañas, valles, llanuras o ríos. Se relacionan el paisaje, el clima y las actividades de las familias.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Observamos fotografías e imágenes de paisajes de Bolivia y las comparamos con lo que vemos por la ventana, señalando parecidos y diferencias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos los TIPOS DE PAISAJE de nuestro país: de montaña, de valle y de llanura, cada uno con su clima, sus plantas y las actividades que realizan las familias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un collage del paisaje de nuestra región con recortes y dibujos, y escribimos debajo una oración que lo describa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre los paisajes? ¿Cómo comparé el mío con otros? ¿Para qué me sirve conocerlos? ¿Qué me sorprendió? Reconocemos la diversidad de nuestro país. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la diversidad de paisajes de Bolivia y el trabajo de las familias en cada región.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce las características de los paisajes de montaña, valle y llanura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Describe y representa el paisaje de su región relacionándolo con la vida cotidiana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los paisajes de mi tierra',
      'Comparación de paisajes del entorno y su relación con la vida diaria.',
      'investigativa',4,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Mi historia personal: crezco y cambio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Mi historia personal: crezco y cambio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'Mi historia personal: crezco y cambio',
      'Reconstrucción de la historia personal desde el nacimiento hasta el presente con apoyo de la familia, ordenando hechos en el tiempo. Se valoran los recuerdos y objetos significativos de la infancia.',
      3, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Traemos de casa una fotografía o un objeto de cuando éramos bebés y contamos al curso lo que nuestra familia nos relató sobre ese momento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos la LÍNEA DEL TIEMPO como una forma de ordenar los hechos: primero lo que pasó antes, luego lo que sigue, hasta llegar a hoy. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Armamos una línea del tiempo personal con tres momentos (cuando nací, cuando aprendí a caminar, ahora en la escuela) y la ilustramos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de mi historia? ¿Cómo ordené los momentos? ¿Para qué sirve recordar? ¿Qué me contó mi familia? Valoramos nuestro crecimiento y a quienes nos acompañan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora su historia personal y la de sus compañeras y compañeros con respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende la sucesión temporal de antes, ahora y después en su historia personal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Elabora una línea del tiempo con tres momentos de su vida ordenados correctamente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La línea del tiempo de mi vida',
      'Ordenamiento temporal de hechos de la historia personal.',
      'investigativa',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las tareas del hogar y la corresponsabilidad familiar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Las tareas del hogar y la corresponsabilidad familiar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'Las tareas del hogar y la corresponsabilidad familiar',
      'Identificación de las tareas que se realizan en el hogar y de la participación de todos sus integrantes sin distinción de género. Se asume un compromiso personal de colaboración en casa.',
      4, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Dramatizamos en grupos escenas del hogar (cocinar, barrer, cuidar a los hermanos, lavar) y conversamos sobre quiénes las hacen en nuestras casas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos la CORRESPONSABILIDAD como la participación de todas y todos en las tareas del hogar: hombres y mujeres, niñas y niños pueden hacer las mismas labores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un cuadro de compromisos con una tarea que cada estudiante asumirá en casa durante la semana y lo revisamos al final. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre las tareas del hogar? ¿Cómo colaboro yo? ¿Para qué sirve compartir el trabajo? ¿Qué compromiso asumí? Reconocemos que colaborar une a la familia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Asume con responsabilidad una tarea de colaboración en su hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende que las tareas del hogar corresponden a todos sus integrantes por igual.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Registra y cumple un compromiso de colaboración familiar durante la semana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'En casa colaboramos todos',
      'Tareas del hogar y corresponsabilidad sin roles de género.',
      'cultural',4,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Normas de convivencia en la familia y la escuela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Normas de convivencia en la familia y la escuela';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'Normas de convivencia en la familia y la escuela',
      'Construcción y práctica de normas sencillas de convivencia en el aula y el hogar, comprendiendo que ordenan la vida en común. Se acuerdan compromisos colectivos con el curso.',
      1, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Conversamos sobre situaciones del recreo que nos hacen sentir bien o mal, y proponemos entre todos qué acuerdos necesitamos para estar mejor. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las NORMAS DE CONVIVENCIA como acuerdos que protegen a todas y todos: se construyen juntos, se escriben y se cumplen en la familia y la escuela. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el cartel de normas del curso con dibujos, lo firmamos con nuestra huella y lo colocamos en un lugar visible del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre las normas? ¿Cómo participé al proponerlas? ¿Para qué nos sirven? ¿Cuál me cuesta cumplir? Notamos que el aula se siente mejor con acuerdos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Cumple los acuerdos del curso y recuerda con respeto a quien los olvida.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende que las normas de convivencia son acuerdos que protegen a la comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Participa en la construcción de las normas del aula y las aplica en su conducta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los acuerdos que nos cuidan',
      'Construcción participativa de normas de convivencia.',
      'ludica',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Mi comunidad: ubicación y puntos de referencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Mi comunidad: ubicación y puntos de referencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'Mi comunidad: ubicación y puntos de referencia',
      'Reconocimiento del nombre y la ubicación de la comunidad, barrio o zona, y de sus principales puntos de referencia. Se practica dar y seguir indicaciones sencillas para llegar a un lugar.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Jugamos a dar indicaciones para llegar de la escuela a la plaza o al mercado usando expresiones de dirección (a la derecha, derecho, doblar) mientras un compañero las sigue. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos los PUNTOS DE REFERENCIA como lugares conocidos que ayudan a orientarnos: la plaza, la iglesia, el mercado, la posta o la cancha. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Armamos entre todos un mapa mural de la comunidad con los principales lugares dibujados y sus nombres escritos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de mi comunidad? ¿Cómo di las indicaciones? ¿Para qué sirven las referencias? ¿Qué lugar no conocía? Valoramos los espacios que compartimos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Muestra interés por conocer su comunidad y respeta sus espacios públicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica el nombre de su comunidad y sus principales puntos de referencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Da y sigue indicaciones sencillas de orientación en su entorno cercano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sé dónde vivo y cómo llegar',
      'Nombre, ubicación y referencias de la comunidad o barrio.',
      'investigativa',4,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las personas que me cuidan y protegen
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=1
      AND titulo='Las personas que me cuidan y protegen';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',1,
      'Las personas que me cuidan y protegen',
      'Reconocimiento de las personas e instituciones que protegen a la niñez en la familia, la escuela y la comunidad. Se identifica a quién acudir en caso de necesitar ayuda.',
      3, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Dibujamos en una hoja las manos que nos cuidan y escribimos dentro de cada dedo el nombre de una persona que nos protege en casa, en la escuela o en el barrio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos a las PERSONAS PROTECTORAS: la familia, las maestras y maestros, el personal de salud y la policía, a quienes podemos acudir cuando necesitamos ayuda. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos una tarjeta con los nombres y datos de dos personas de confianza a las que podemos pedir ayuda, y la guardamos en el cuaderno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre quienes me cuidan? ¿Cómo elegí a mis personas de confianza? ¿Para qué me sirve saberlo? ¿A quién acudiría? Sentimos que estamos acompañados. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Reconoce y agradece a las personas que velan por su bienestar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica a las personas e instituciones que protegen los derechos de la niñez.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Registra a sus personas de confianza y explica en qué casos acudiría a ellas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'No estoy solo: quiénes me cuidan',
      'Personas e instituciones que protegen a la niñez.',
      'cultural',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Costumbres y tradiciones de mi familia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Costumbres y tradiciones de mi familia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'Costumbres y tradiciones de mi familia',
      'Reconocimiento de las costumbres, comidas, vestimentas y celebraciones propias de la familia, valorando su diversidad. Se comparte una tradición familiar con el curso.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Cada estudiante cuenta una costumbre de su familia (una comida, una fiesta, una manera de saludar) y buscamos entre todos cuáles se repiten y cuáles son distintas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las COSTUMBRES Y TRADICIONES como prácticas que se transmiten de padres y abuelos a hijos: comidas, música, vestimenta, fiestas y formas de trabajar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos el álbum Costumbres de nuestras familias, con un dibujo y una oración de cada estudiante, y lo compartimos con las familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de las costumbres? ¿Cómo se parecen a las de mis compañeros? ¿Para qué sirve conocerlas? ¿Cuál me gustó más? Valoramos la riqueza de nuestras familias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora las costumbres de su familia y respeta las de las demás familias del curso.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce costumbres y tradiciones familiares y su transmisión entre generaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Comparte y representa una tradición de su familia con sus compañeras y compañeros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que hacemos en mi familia',
      'Costumbres, comidas y celebraciones familiares.',
      'cultural',4,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fiestas y celebraciones de mi comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Fiestas y celebraciones de mi comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'Fiestas y celebraciones de mi comunidad',
      'Identificación de las principales fiestas y celebraciones de la comunidad, su fecha, su origen y quiénes participan. Se reconocen la música, la danza y las comidas asociadas.',
      2, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Conversamos con la ayuda de imágenes sobre la fiesta más importante de nuestra comunidad: cuándo es, quiénes participan, qué música y qué comida hay. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos los ELEMENTOS DE UNA FIESTA COMUNITARIA: la fecha que se recuerda, la música y la danza, la vestimenta, la comida y la participación de las familias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Representamos en grupos un momento de la fiesta con dibujos, vestimenta o música, y montamos una pequeña muestra para otro curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestras fiestas? ¿Cómo participamos en ellas? ¿Para qué sirven en la comunidad? ¿Qué me gustaría aprender? Valoramos nuestras expresiones culturales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Participa con respeto y alegría en la representación de las expresiones culturales de su pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica las fiestas de su comunidad, su fecha y sus principales expresiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa una expresión cultural de la fiesta de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La fiesta de mi pueblo',
      'Fiestas de la comunidad: origen, participantes y expresiones.',
      'cultural',4,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Derecho a la identidad: mi nombre y mis documentos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Derecho a la identidad: mi nombre y mis documentos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'Derecho a la identidad: mi nombre y mis documentos',
      'Reconocimiento del derecho a la identidad: el nombre, los apellidos y el certificado de nacimiento como documentos que acreditan quiénes somos. Se practica escribir el nombre completo.',
      3, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Escribimos nuestro nombre completo en una tarjeta decorada y contamos, si lo sabemos, por qué nuestra familia eligió ese nombre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el DERECHO A LA IDENTIDAD: toda niña y todo niño tiene derecho a un nombre, apellidos, nacionalidad y a un certificado de nacimiento que lo respalda. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos nuestro carnet de estudiante con nombre completo, edad, curso y huella, y lo guardamos en el cuaderno de Ciencias Sociales. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre mi identidad? ¿Cómo escribí mi nombre completo? ¿Para qué sirve el certificado de nacimiento? ¿Qué me faltó saber? Reconocemos que tenemos derechos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora su nombre y su identidad, y respeta la de sus compañeras y compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende que el nombre y el certificado de nacimiento acreditan su identidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Escribe su nombre completo y elabora su documento de identificación escolar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi nombre me identifica',
      'El derecho a la identidad y los documentos personales.',
      'cultural',4,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Derecho a expresar mis ideas y sentimientos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Derecho a expresar mis ideas y sentimientos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'Derecho a expresar mis ideas y sentimientos',
      'Ejercicio del derecho a opinar y expresar sentimientos en la familia y la escuela, escuchando también a los demás. Se practica el uso de la palabra en asambleas del curso.',
      4, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Realizamos una asamblea de curso con un objeto de la palabra: quien lo tiene opina sobre algo que quiere cambiar en el aula y los demás escuchan sin interrumpir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el DERECHO A LA EXPRESIÓN: las niñas y los niños pueden decir lo que piensan y sienten, y también tienen el deber de escuchar a los demás. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un buzón de propuestas del curso donde cada estudiante deposita, por escrito o con dibujo, una idea para mejorar la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre opinar? ¿Cómo me sentí al hablar? ¿Para qué sirve escuchar a otros? ¿Qué propuse? Descubrimos que nuestras ideas pueden cambiar cosas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Expresa sus ideas con respeto y escucha atentamente las opiniones diferentes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende su derecho a expresarse y su deber de escuchar a los demás.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Participa en asambleas del curso expresando propuestas con claridad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi voz también cuenta',
      'El derecho a opinar y la escucha en la vida escolar.',
      'ludica',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Deberes en la familia, la escuela y la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Deberes en la familia, la escuela y la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'Deberes en la familia, la escuela y la comunidad',
      'Identificación de los deberes que corresponden a la niñez en cada espacio de la vida, en correspondencia con sus derechos. Se registra el cumplimiento de compromisos durante la semana.',
      1, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Clasificamos tarjetas con acciones (ordenar mis útiles, saludar, cuidar el agua, hacer tareas) según correspondan a la familia, la escuela o la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos los DEBERES como las responsabilidades que acompañan a los derechos: estudiar, colaborar, cuidar los bienes comunes y respetar a las personas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un semáforo de deberes personal donde cada estudiante marca durante la semana cuáles cumplió, y lo comentamos el viernes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre mis deberes? ¿Cómo los cumplí? ¿Para qué sirven junto a mis derechos? ¿Cuál me cuesta? Reconocemos que derechos y deberes van juntos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Asume sus deberes escolares y familiares con responsabilidad creciente.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Relaciona los derechos de la niñez con los deberes que les corresponden.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Registra y evalúa el cumplimiento de sus deberes durante una semana.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mis derechos y mis deberes',
      'Deberes de la niñez en la familia, la escuela y la comunidad.',
      'cultural',4,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Las autoridades de mi comunidad y de mi escuela
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Las autoridades de mi comunidad y de mi escuela';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'Las autoridades de mi comunidad y de mi escuela',
      'Reconocimiento de las autoridades de la escuela y de la comunidad, sus funciones y la forma en que son elegidas. Se valora la organización comunitaria como forma de resolver asuntos comunes.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Entrevistamos con preguntas sencillas a una autoridad de la escuela (dirección, regencia o junta escolar) y anotamos qué hace y cómo llegó a ese cargo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos que las AUTORIDADES son personas elegidas por la comunidad para organizar y representar: en la escuela y en el barrio cumplen funciones al servicio de todos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un organigrama ilustrado de nuestra escuela y comunidad con las autoridades y su función principal. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestras autoridades? ¿Cómo fue la entrevista? ¿Para qué sirve organizarnos? ¿Qué me llamó la atención? Valoramos el servicio a la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Muestra respeto por las autoridades y valora su servicio a la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica las autoridades de su escuela y comunidad y sus funciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Aplica preguntas de entrevista y organiza la información en un esquema.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Quiénes nos representan',
      'Autoridades escolares y comunitarias y sus funciones.',
      'investigativa',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Prevención de riesgos en la escuela y el hogar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=2
      AND titulo='Prevención de riesgos en la escuela y el hogar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',2,
      'Prevención de riesgos en la escuela y el hogar',
      'Identificación de los lugares y situaciones de riesgo en la escuela y el hogar, y de las medidas para prevenir accidentes. Se practica un simulacro y se reconocen las señales de seguridad.',
      3, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Recorremos la escuela identificando lugares seguros y de riesgo (gradas, enchufes, patio mojado) y los marcamos en un plano sencillo del establecimiento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos las MEDIDAS DE PREVENCIÓN: caminar sin correr en gradas, no tocar enchufes, avisar a un adulto y conocer las salidas y zonas seguras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Realizamos un simulacro de evacuación y elaboramos las señales de zona segura para colocarlas en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre prevención? ¿Cómo actué en el simulacro? ¿Para qué sirven las señales? ¿Qué riesgo descubrí? Nos comprometemos a cuidarnos entre todos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Actúa con responsabilidad y calma durante los simulacros y cuida a sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce situaciones de riesgo y las medidas básicas de prevención.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Participa en simulacros y elabora señales de seguridad para su aula.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidamos nuestra seguridad',
      'Prevención de accidentes y señales de seguridad.',
      'investigativa',4,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Fechas cívicas de mi comunidad y de mi país
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Fechas cívicas de mi comunidad y de mi país';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'Fechas cívicas de mi comunidad y de mi país',
      'Reconocimiento de las principales fechas cívicas del calendario boliviano y de la comunidad, su significado y la forma de conmemorarlas. Se prepara la participación en un acto cívico.',
      1, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Marcamos en un calendario grande del aula las fechas cívicas que conocemos (6 de agosto, aniversario del departamento y de la comunidad) y conversamos sobre qué recordamos en cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las FECHAS CÍVICAS como días en que la comunidad recuerda hechos importantes de su historia y honra a quienes lucharon por ella. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Preparamos en grupos una breve participación para el acto cívico (poesía, canción o cartel) y la presentamos ante la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestras fechas cívicas? ¿Cómo participé? ¿Para qué las recordamos? ¿Cuál me impresionó? Valoramos la historia de nuestro pueblo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Participa con respeto en los actos cívicos y valora los símbolos de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica las principales fechas cívicas de su comunidad y de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Prepara y presenta una participación para un acto cívico escolar.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las fechas que recordamos',
      'Calendario cívico de la comunidad y del país.',
      'cultural',4,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Actividades económicas de mi comunidad o barrio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Actividades económicas de mi comunidad o barrio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'Actividades económicas de mi comunidad o barrio',
      'Identificación de las actividades económicas que realizan las familias de la comunidad y de los productos o servicios que ofrecen. Se valora el trabajo como aporte al bienestar común.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Recorremos o describimos el mercado, los talleres y los cultivos cercanos, anotando qué se produce, qué se vende y qué servicios se ofrecen en nuestra zona. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos las ACTIVIDADES ECONÓMICAS: la agricultura y la ganadería producen alimentos, la artesanía y la industria transforman materiales, y el comercio y los servicios atienden a las personas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un mural con tres columnas (producir, transformar, vender) y ubicamos en cada una las actividades de nuestra comunidad con dibujos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de las actividades de mi comunidad? ¿Cómo las clasifiqué? ¿Para qué sirve conocerlas? ¿En qué trabaja mi familia? Valoramos todo trabajo honesto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el trabajo de las familias de su comunidad sin distinción de oficio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Distingue actividades de producción, transformación y servicios en su entorno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Clasifica y representa las actividades económicas de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De qué vive mi comunidad',
      'Actividades económicas y productos de la comunidad.',
      'productiva',4,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Expresiones simbólicas en tejidos y cerámica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Expresiones simbólicas en tejidos y cerámica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'Expresiones simbólicas en tejidos y cerámica',
      'Observación de los tejidos, la cerámica y otras expresiones del entorno, reconociendo sus figuras, colores y significados. Se valora el saber de las artesanas y artesanos de la comunidad.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Observamos y tocamos tejidos, aguayos o cerámicas traídos de casa, describiendo sus colores, figuras y para qué se usan en la familia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos las EXPRESIONES SIMBÓLICAS: las figuras de los tejidos y la cerámica cuentan historias de la comunidad, representan animales, cerros, plantas y la vida en común. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Diseñamos nuestro propio motivo con figuras geométricas inspirado en un tejido de la región y lo pintamos para el mural del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestros tejidos? ¿Cómo diseñé mi motivo? ¿Para qué sirven estos símbolos? ¿Qué figura elegí? Valoramos el arte de nuestras abuelas y abuelos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora el trabajo artesanal de su comunidad como parte de su identidad cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce figuras y significados en los tejidos y la cerámica de su entorno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Diseña un motivo simbólico inspirado en las expresiones artesanales de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los símbolos que tejen mis abuelos',
      'Iconografía de tejidos y cerámica del contexto.',
      'cultural',4,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La vestimenta tradicional de mi región
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='La vestimenta tradicional de mi región';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'La vestimenta tradicional de mi región',
      'Reconocimiento de la vestimenta tradicional de la región, sus prendas, materiales y ocasiones de uso, comparándola con la vestimenta cotidiana. Se valora su vigencia en las fiestas.',
      4, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Observamos imágenes y prendas reales de la vestimenta tradicional de nuestra región y las comparamos con la ropa que usamos a diario. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Nombramos las PRENDAS TRADICIONALES de nuestra región, los materiales con que se elaboran (lana de oveja o alpaca, algodón) y las ocasiones en que se usan. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Vestimos una silueta de papel con la vestimenta tradicional de la región usando recortes y lana, y la exponemos con su nombre escrito. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestra vestimenta? ¿Cómo la comparé con la mía? ¿Para qué se usa en las fiestas? ¿Qué prenda me gustó? Valoramos lo que nos identifica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora la vestimenta tradicional como expresión de la identidad de su pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Identifica las prendas de la vestimenta tradicional de su región y sus materiales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Representa la vestimenta tradicional de su región y explica su uso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cómo nos vestimos en las fiestas',
      'Vestimenta tradicional: prendas, materiales y usos.',
      'cultural',4,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los medios de transporte y la seguridad vial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Los medios de transporte y la seguridad vial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'Los medios de transporte y la seguridad vial',
      'Clasificación de los medios de transporte terrestre, aéreo, ferroviario y fluvial del contexto, y aprendizaje de las normas básicas de seguridad vial para peatones.',
      1, 4, 'Educación en valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Clasificamos tarjetas de medios de transporte según se desplacen por tierra, aire, rieles o agua, y contamos cuáles usamos en nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos los MEDIOS DE TRANSPORTE por el lugar donde circulan y las NORMAS DEL PEATÓN: cruzar por la cebra, mirar a ambos lados y respetar el semáforo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Montamos en el patio un circuito vial con señales elaboradas por el curso y practicamos cruzar correctamente como peatones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de los transportes? ¿Cómo crucé en el circuito? ¿Para qué sirven las señales? ¿Qué norma olvidé? Nos comprometemos a cuidarnos en la calle. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Respeta las normas de seguridad vial y cuida de sus compañeras y compañeros al circular.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Clasifica los medios de transporte según el medio por el que se desplazan.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Aplica las normas básicas del peatón en situaciones simuladas y reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nos movemos con cuidado',
      'Medios de transporte y normas básicas de seguridad vial.',
      'ludica',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El mercado y el intercambio de productos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='El mercado y el intercambio de productos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'El mercado y el intercambio de productos',
      'Reconocimiento del mercado o la feria como espacio de intercambio, identificando productos de la región y prácticas como el trueque. Se simula una feria escolar de productos.',
      2, 4, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Conversamos sobre lo que vemos en la feria de nuestra comunidad: quiénes venden, qué productos hay y de dónde vienen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos el INTERCAMBIO en el mercado: se compran y venden productos con dinero, y en algunas comunidades todavía se practica el trueque de productos entre familias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Organizamos una feria simulada en el aula con productos elaborados en papel, practicando comprar, vender y agradecer con cortesía. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí sobre el mercado? ¿Cómo participé en la feria? ¿Para qué sirve el intercambio? ¿Qué producto elegí? Valoramos el trabajo de quienes producen. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Practica el buen trato y la honestidad en las situaciones de intercambio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Comprende el mercado como espacio de intercambio de productos y servicios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Participa en una feria simulada aplicando prácticas de compra, venta y cortesía.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vamos a la feria',
      'El mercado, el intercambio y los productos de la región.',
      'productiva',4,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las lenguas que se hablan en mi comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Ciencias Sociales' AND grado='1°' AND trimestre=3
      AND titulo='Las lenguas que se hablan en mi comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Ciencias Sociales','1°',3,
      'Las lenguas que se hablan en mi comunidad',
      'Reconocimiento de las lenguas que se hablan en la familia, la escuela y la comunidad, valorando el castellano y las lenguas originarias. Se aprenden saludos y palabras básicas.',
      3, 4, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Práctica','Preguntamos en casa qué lenguas hablan o hablaban nuestros abuelos y compartimos en el curso los saludos y palabras que conocemos en cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Teoría','Explicamos que Bolivia es un país PLURILINGÜE: además del castellano se hablan lenguas originarias como el aymara, el quechua y el guaraní, todas con el mismo valor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Producción','Elaboramos un mural de saludos con las palabras aprendidas en las lenguas de nuestro curso y lo usamos cada mañana para saludarnos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Ciencias Sociales','Valoración','¿Qué aprendí de nuestras lenguas? ¿Cómo saludé en otra lengua? ¿Para qué sirve conocerlas? ¿Qué palabra me gustó? Valoramos la riqueza lingüística de Bolivia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SER','Valora todas las lenguas de su comunidad y las usa con orgullo y respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','SABER','Reconoce el carácter plurilingüe de Bolivia y las lenguas de su entorno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Ciencias Sociales','HACER','Emplea saludos y palabras básicas en una lengua originaria de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las voces de mi tierra',
      'Diversidad lingüística: castellano y lenguas originarias.',
      'cultural',4,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
