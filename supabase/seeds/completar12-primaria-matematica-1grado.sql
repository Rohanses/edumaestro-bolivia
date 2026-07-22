-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Matemática · 1° · T1/T2/T3 (+21 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de Aprendizaje 1er año de escolaridad, Educación Primaria Comunitaria Vocacional (Ministerio de Educación, 2025).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Sustracción de números naturales de un dígito
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Sustracción de números naturales de un dígito';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',1,
      'Sustracción de números naturales de un dígito',
      'Construcción de la noción de quitar mediante material concreto y situaciones de la vida diaria, con números de un dígito. Se representa la resta con dibujos y con el signo menos.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Repartimos semillas y piedritas a cada grupo y resolvemos situaciones cotidianas: si tenía siete papas y regalé tres, cuántas me quedan, retirando y contando lo que queda. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la SUSTRACCIÓN como la acción de quitar: usamos el signo menos y el igual para escribir lo que hicimos con el material concreto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos una tira de diez ejercicios de resta ilustrados con semillas y la resolvemos en el cuaderno con el signo correspondiente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí sobre restar? ¿Cómo usé las semillas? ¿Para qué me sirve en la feria? ¿Qué me costó? Descubrimos que restar es quitar y contar lo que queda. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Comparte los materiales del grupo y respeta el turno de sus compañeras y compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la sustracción como la acción de quitar elementos de un conjunto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve restas de números de un dígito con material concreto y las representa por escrito.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Quitamos y contamos',
      'La resta con material concreto en números de un dígito.',
      'ludica',5,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Clasificación y seriación de objetos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Clasificación y seriación de objetos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',1,
      'Clasificación y seriación de objetos',
      'Agrupación de objetos según un atributo (color, forma, tamaño) y ordenamiento en series crecientes y decrecientes. Se usan materiales naturales del contexto.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Clasificamos piedritas, semillas y hojas del patio en cajas según su color, forma o tamaño, explicando en voz alta el criterio que usamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Nombramos la CLASIFICACIÓN como agrupar por una característica común y la SERIACIÓN como ordenar de menor a mayor o de mayor a menor. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Armamos en el cuaderno tres series de cinco elementos cada una, dibujadas de menor a mayor, y las explicamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al clasificar? ¿Cómo ordené mis series? ¿Para qué me sirve agrupar? ¿Qué criterio elegí? Vemos que ordenar nos ayuda a entender. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Cuida los materiales naturales que utiliza y los devuelve a su lugar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende los criterios de clasificación y seriación de objetos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Clasifica objetos por un atributo y construye series ordenadas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Agrupamos y ordenamos',
      'Clasificación por atributos y series crecientes y decrecientes.',
      'ludica',5,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Nociones de espacio: dentro-fuera, cerca-lejos, encima-debajo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Nociones de espacio: dentro-fuera, cerca-lejos, encima-debajo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',1,
      'Nociones de espacio: dentro-fuera, cerca-lejos, encima-debajo',
      'Ubicación de objetos y del propio cuerpo en el espacio usando las nociones básicas de posición. Se aplican en juegos motrices y en representaciones gráficas.',
      3, 5, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Jugamos en el patio siguiendo consignas de ubicación: ponte dentro del círculo, detrás de la silla, encima de la línea, lejos de la puerta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Nombramos las NOCIONES ESPACIALES: dentro-fuera, cerca-lejos, encima-debajo, delante-detrás, que sirven para decir dónde está algo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Completamos una ficha ubicando animales y objetos según las consignas dadas y creamos dos consignas propias para un compañero. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí sobre el espacio? ¿Cómo seguí las consignas? ¿Para qué me sirve ubicarme? ¿Cuál confundí? Notamos que ubicarnos nos ayuda a orientarnos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Participa con alegría en los juegos y respeta el espacio de los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Reconoce y nombra las nociones espaciales básicas de posición.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Ubica objetos y su propio cuerpo aplicando nociones espaciales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dónde está cada cosa',
      'Nociones espaciales aplicadas al cuerpo y a los objetos.',
      'ludica',5,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Líneas rectas y curvas en mi entorno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Líneas rectas y curvas en mi entorno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',1,
      'Líneas rectas y curvas en mi entorno',
      'Identificación de líneas rectas, curvas, abiertas y cerradas en objetos del entorno y en expresiones culturales como los tejidos. Se trazan líneas con distintos instrumentos.',
      4, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Buscamos líneas en el aula y en los tejidos que traemos de casa, señalando cuáles son rectas, cuáles curvas y cuáles se cierran formando una figura. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos los TIPOS DE LÍNEA: la recta no cambia de dirección, la curva se dobla, la abierta no une sus extremos y la cerrada sí los une. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Creamos un dibujo con líneas rectas y curvas inspirado en un tejido de nuestra región y lo pintamos para el mural. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las líneas? ¿Cómo las encontré? ¿Para qué sirven en los tejidos? ¿Cuál me costó trazar? Valoramos las formas de nuestro entorno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Aprecia las formas geométricas presentes en las expresiones culturales de su pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Distingue líneas rectas, curvas, abiertas y cerradas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Traza y combina distintos tipos de línea en producciones gráficas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las líneas que me rodean',
      'Tipos de línea: recta, curva, abierta y cerrada.',
      'creativa',5,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Figuras geométricas: círculo, cuadrado, triángulo y rectángulo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Figuras geométricas: círculo, cuadrado, triángulo y rectángulo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',1,
      'Figuras geométricas: círculo, cuadrado, triángulo y rectángulo',
      'Reconocimiento de las figuras geométricas básicas por su número de lados y su presencia en objetos del entorno. Se construyen figuras con material concreto.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Buscamos en el aula y en la calle objetos con forma de círculo, cuadrado, triángulo y rectángulo (reloj, ventana, techo, puerta) y los nombramos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las FIGURAS GEOMÉTRICAS por sus lados: el círculo no tiene lados, el triángulo tiene tres, el cuadrado cuatro iguales y el rectángulo cuatro con dos más largos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Construimos figuras con palitos y plastilina y armamos con ellas la maqueta de una casa de nuestra comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las figuras? ¿Cómo las construí? ¿Para qué sirven en las construcciones? ¿Cuál fue más difícil? Descubrimos geometría en todas partes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Trabaja con cuidado y colabora en la construcción colectiva de la maqueta.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Identifica las figuras geométricas básicas por su número de lados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye figuras geométricas con material concreto y las reconoce en su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las figuras de mi comunidad',
      'Figuras geométricas básicas y su presencia en el entorno.',
      'ludica',5,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Correspondencia uno a uno y conteo de colecciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Correspondencia uno a uno y conteo de colecciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',1,
      'Correspondencia uno a uno y conteo de colecciones',
      'Establecimiento de correspondencia uno a uno entre dos colecciones para comparar cantidades sin contar, y conteo de hasta veinte elementos con material concreto.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Repartimos un vaso para cada estudiante y una semilla para cada vaso, descubriendo si sobran o faltan sin necesidad de contar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la CORRESPONDENCIA UNO A UNO como emparejar elementos de dos grupos para saber si hay tantos como, más que o menos que. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos en el cuaderno cinco situaciones de correspondencia con dibujos, indicando en cada una si sobra, falta o hay igual cantidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al emparejar? ¿Cómo supe si faltaban? ¿Para qué me sirve al repartir? ¿Qué me confundió? Vemos que podemos comparar sin contar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Reparte los materiales con equidad entre sus compañeras y compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la correspondencia uno a uno para comparar dos colecciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Compara cantidades por correspondencia y expresa la relación con sus palabras.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'A cada uno lo suyo',
      'Correspondencia uno a uno y comparación de colecciones.',
      'ludica',5,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Patrones y secuencias con objetos del entorno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Patrones y secuencias con objetos del entorno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',1,
      'Patrones y secuencias con objetos del entorno',
      'Identificación, continuación y creación de patrones simples de repetición con objetos, colores y movimientos, base del pensamiento algebraico.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Formamos en el piso secuencias con semillas y tapas de dos y tres colores, y por turnos adivinamos y colocamos el elemento que sigue. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el PATRÓN como una serie que se repite siguiendo una regla: si descubrimos la regla, podemos saber qué viene después. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Creamos en el cuaderno tres patrones propios con dibujos y los intercambiamos con un compañero para que los continúe. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los patrones? ¿Cómo descubrí la regla? ¿Para qué sirve anticipar? ¿Cuál fue difícil? Descubrimos patrones también en los tejidos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Persevera al descubrir la regla de un patrón sin desanimarse.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende que un patrón sigue una regla de repetición identificable.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Continúa y crea patrones de repetición con dos o tres elementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descubro lo que sigue',
      'Patrones de repetición y su continuación.',
      'ludica',5,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Adición de números naturales de dos dígitos hasta el 50
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Adición de números naturales de dos dígitos hasta el 50';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',2,
      'Adición de números naturales de dos dígitos hasta el 50',
      'Resolución de sumas de dos dígitos hasta el 50 sin llevar, usando material concreto agrupado en decenas y unidades. Se aplican en situaciones de la feria.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Agrupamos palitos en atados de diez y sueltos, y resolvemos sumas de la feria: si tengo veintitrés naranjas y compro catorce más, cuántas tengo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la ADICIÓN CON DOS DÍGITOS: primero sumamos las unidades y luego las decenas, ordenando los números uno debajo del otro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos en el cuaderno ocho sumas de dos dígitos ordenadas en columnas y comprobamos dos de ellas con el material concreto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al sumar hasta 50? ¿Cómo ordené las columnas? ¿Para qué me sirve en la feria? ¿Qué me costó? Vemos que agrupar en dieces facilita todo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Verifica sus resultados con honestidad y corrige sus errores con paciencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el valor posicional de decenas y unidades en la suma.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve adiciones de dos dígitos hasta 50 en columnas y con material concreto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sumamos hasta el 50',
      'Adición de dos dígitos hasta 50 con decenas y unidades.',
      'productiva',5,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sustracción de números naturales de dos dígitos hasta el 50
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Sustracción de números naturales de dos dígitos hasta el 50';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',2,
      'Sustracción de números naturales de dos dígitos hasta el 50',
      'Resolución de restas de dos dígitos hasta el 50 sin prestar, con apoyo de material concreto. Se plantean problemas del entorno familiar y escolar.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Con los atados de diez palitos resolvemos situaciones de quitar: si en el puesto había treinta y cinco panes y se vendieron veintidós, cuántos quedan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la SUSTRACCIÓN CON DOS DÍGITOS: restamos primero las unidades y después las decenas, manteniendo las columnas ordenadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos ocho restas en el cuaderno y creamos un problema propio de nuestra casa para que lo resuelva un compañero. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al restar hasta 50? ¿Cómo ordené los números? ¿Para qué me sirve? ¿Qué error corregí? Notamos que sumar y restar se relacionan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Plantea y resuelve problemas con perseverancia y comparte sus estrategias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el procedimiento de la resta de dos dígitos sin reagrupar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve sustracciones hasta 50 y formula problemas de su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Restamos hasta el 50',
      'Sustracción de dos dígitos hasta 50 en situaciones cotidianas.',
      'productiva',5,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La decena y la unidad: valor posicional
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='La decena y la unidad: valor posicional';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',2,
      'La decena y la unidad: valor posicional',
      'Comprensión del agrupamiento en decenas y de la posición que ocupan las cifras en un número de dos dígitos. Se representan números con material multibase o casero.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Agrupamos cuarenta semillas en atados de diez y descubrimos que es más rápido contar de diez en diez que de uno en uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el VALOR POSICIONAL: en el número treinta y siete, el tres vale treinta porque está en el lugar de las decenas y el siete vale siete unidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un tablero de decenas y unidades en el cuaderno y representamos en él seis números dictados por el maestro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí del valor posicional? ¿Cómo agrupé de diez en diez? ¿Para qué sirve? ¿Qué número me costó? Entendemos por qué el lugar importa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Trabaja con orden y precisión al manipular el material de conteo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende que la posición de una cifra determina su valor en el número.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Representa números de dos dígitos en tableros de decenas y unidades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Diez que valen uno',
      'Valor posicional de decenas y unidades.',
      'investigativa',5,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Medidas de longitud: el metro y las medidas del cuerpo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Medidas de longitud: el metro y las medidas del cuerpo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',2,
      'Medidas de longitud: el metro y las medidas del cuerpo',
      'Medición de longitudes con unidades no convencionales (cuarta, pie, paso) y aproximación al metro. Se comparan y ordenan resultados.',
      4, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Medimos el aula con pasos, cuartas y pies, anotamos los resultados y descubrimos que a cada persona le da un número distinto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos por qué se necesita una UNIDAD CONVENCIONAL: el metro mide siempre lo mismo para todos, por eso se usa para construir y comerciar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Medimos con cinta métrica cinco objetos del aula, registramos su longitud en un cuadro y los ordenamos del más corto al más largo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al medir? ¿Por qué mis pasos dieron distinto? ¿Para qué sirve el metro? ¿Qué objeto fue el más largo? Vemos por qué acordamos unidades comunes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Registra sus mediciones con honestidad aunque no coincidan con las de otros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la necesidad de una unidad convencional de longitud como el metro.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Mide, registra y ordena longitudes con unidades convencionales y no convencionales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos con el cuerpo y con el metro',
      'Medición de longitudes con unidades no convencionales y el metro.',
      'investigativa',5,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Medidas de peso y capacidad en la vida diaria
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Medidas de peso y capacidad en la vida diaria';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',2,
      'Medidas de peso y capacidad en la vida diaria',
      'Comparación de pesos y capacidades con material del entorno, aproximándose al kilo y al litro a partir de productos de la feria familiar.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Comparamos con las manos y con una balanza casera qué pesa más entre productos de la feria (papa, arroz, algodón) y llenamos envases con agua para comparar capacidades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Nombramos el KILOGRAMO como unidad de peso y el LITRO como unidad de capacidad, presentes en las compras que hace nuestra familia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos un cartel de la feria con productos y su peso o capacidad aproximada, y simulamos una compra en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de pesos y capacidades? ¿Cómo comparé? ¿Para qué sirve en el mercado? ¿Qué me sorprendió? Reconocemos la matemática en la feria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Valora el trabajo de quienes comercian y practica el buen trato al comprar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Reconoce el kilogramo y el litro como unidades de peso y capacidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Compara pesos y capacidades de productos de su entorno con instrumentos sencillos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pesamos y llenamos',
      'Aproximación al kilo y al litro con productos del entorno.',
      'productiva',5,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El reloj y la hora en punto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='El reloj y la hora en punto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',2,
      'El reloj y la hora en punto',
      'Lectura de la hora en punto en relojes analógicos y digitales, relacionándola con las actividades de la jornada escolar y familiar.',
      2, 5, 'Educación comunitaria para la vida', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Construimos un reloj de cartón con manecillas móviles y representamos en él las horas de nuestra jornada: entrada, recreo, almuerzo y salida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las MANECILLAS DEL RELOJ: la corta marca la hora y la larga los minutos; cuando la larga está en el doce decimos que es la hora en punto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Elaboramos el horario ilustrado de nuestro día con seis actividades y la hora en punto correspondiente a cada una. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí del reloj? ¿Cómo leí la hora? ¿Para qué me sirve organizar mi tiempo? ¿Qué hora me costó? Notamos que el tiempo ordena nuestro día. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Cumple con puntualidad los horarios acordados en la escuela.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la función de las manecillas y lee la hora en punto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Representa horas en punto y organiza su jornada según ellas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Qué hora es',
      'Lectura de la hora en punto y organización del tiempo.',
      'investigativa',5,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Problemas sencillos de suma y resta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Problemas sencillos de suma y resta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',2,
      'Problemas sencillos de suma y resta',
      'Resolución de problemas de una operación con datos del entorno, identificando la pregunta y la operación necesaria. Se representa el problema con dibujos antes de calcular.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Leemos en grupo problemas cortos sobre la feria o la chacra, subrayamos los datos y la pregunta, y los representamos con dibujos antes de operar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Nombramos los PASOS PARA RESOLVER UN PROBLEMA: leer, identificar los datos y la pregunta, elegir la operación, calcular y revisar si la respuesta tiene sentido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos cuatro problemas en el cuaderno siguiendo los pasos y escribimos la respuesta en una oración completa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al resolver problemas? ¿Cómo supe qué operación usar? ¿Para qué sirve revisar? ¿Cuál me costó? Descubrimos que entender es más importante que calcular rápido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Persevera ante los problemas difíciles y pide ayuda cuando la necesita.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende los pasos para resolver un problema de una operación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve problemas sencillos de suma y resta y comunica la respuesta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Leo, pienso y resuelvo',
      'Resolución de problemas de una operación con datos del contexto.',
      'investigativa',5,'basicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Adición de números de dos dígitos hasta el 100
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Adición de números de dos dígitos hasta el 100';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',3,
      'Adición de números de dos dígitos hasta el 100',
      'Resolución de sumas hasta el 100, incluyendo casos con reagrupación de unidades a decenas, con apoyo de material concreto y del tablero posicional.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Con atados de diez palitos resolvemos sumas en las que al juntar las unidades se forma una nueva decena, y observamos cómo se arma el atado nuevo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la REAGRUPACIÓN: cuando las unidades pasan de nueve, formamos una decena y la llevamos a la columna de al lado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos ocho sumas hasta el 100 en el cuaderno, señalando con color la decena que llevamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al sumar hasta 100? ¿Cómo formé la nueva decena? ¿Para qué me sirve? ¿Qué me confundió? Vemos que el sistema decimal es ordenado. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Revisa sus operaciones con cuidado y ayuda a quien tiene dificultades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la reagrupación de unidades en decenas al sumar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve adiciones hasta 100 con reagrupación en el tablero posicional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sumamos hasta el 100',
      'Adición hasta 100 con reagrupación de unidades.',
      'productiva',5,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Sustracción de números de dos dígitos hasta el 100
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Sustracción de números de dos dígitos hasta el 100';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',3,
      'Sustracción de números de dos dígitos hasta el 100',
      'Resolución de restas hasta el 100 en situaciones del entorno, con material concreto y verificación mediante la suma.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos con los atados de palitos situaciones de venta y consumo de nuestra comunidad, quitando decenas y unidades según corresponda. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos que la SUSTRACCIÓN se puede COMPROBAR con la suma: si al resultado le sumamos lo que quitamos, debemos obtener el número inicial. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos ocho restas y comprobamos cada una con la suma correspondiente en el cuaderno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al restar hasta 100? ¿Cómo comprobé mis resultados? ¿Para qué sirve verificar? ¿Qué error encontré? Entendemos que suma y resta son operaciones inversas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Acepta sus errores como parte del aprendizaje y los corrige con autonomía.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende la relación inversa entre la adición y la sustracción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve restas hasta 100 y verifica los resultados mediante la suma.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Restamos hasta el 100',
      'Sustracción hasta 100 y verificación con la suma.',
      'productiva',5,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Operaciones combinadas de suma y resta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Operaciones combinadas de suma y resta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',3,
      'Operaciones combinadas de suma y resta',
      'Resolución de situaciones que requieren dos operaciones sucesivas, respetando el orden en que ocurren los hechos. Se representa la situación paso a paso.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Representamos con material concreto situaciones de dos pasos: tenía veinte panes, vendí ocho y luego hornearon quince más, cuántos hay ahora. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos las OPERACIONES COMBINADAS: cuando en un problema pasan dos cosas, resolvemos primero lo que ocurrió antes y con ese resultado seguimos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos cuatro problemas de dos pasos en el cuaderno, escribiendo las dos operaciones y la respuesta final. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de las operaciones combinadas? ¿Cómo ordené los pasos? ¿Para qué me sirve? ¿Dónde me equivoqué? Vemos que el orden de los hechos importa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Organiza su trabajo con orden y explica el procedimiento que siguió.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende que algunas situaciones requieren resolver dos operaciones sucesivas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve problemas de dos pasos registrando ambas operaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos pasos para la respuesta',
      'Situaciones que requieren dos operaciones sucesivas.',
      'investigativa',5,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Contamos de 10 en 10 hasta el 100
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Contamos de 10 en 10 hasta el 100';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',3,
      'Contamos de 10 en 10 hasta el 100',
      'Conteo ascendente y descendente de diez en diez hasta el cien, reconociendo la regularidad de la serie y su utilidad para contar colecciones grandes.',
      4, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Contamos en voz alta de diez en diez saltando en el patio y luego formamos con semillas diez atados de diez para llegar al cien. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la REGULARIDAD del conteo de diez en diez: cada vez se agrega una decena y las unidades se mantienen, hasta completar la centena. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Completamos una tabla del 0 al 100 pintando de un color los números que decimos al contar de diez en diez. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al contar de diez en diez? ¿Cómo llegué a cien? ¿Para qué me sirve? ¿Qué patrón vi? Descubrimos que los números tienen regularidades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Participa activamente en las dinámicas de conteo colectivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Reconoce la regularidad del conteo de diez en diez hasta el cien.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Cuenta de diez en diez de forma ascendente y descendente hasta 100.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De diez en diez llegamos a cien',
      'Conteo de diez en diez y regularidades numéricas.',
      'ludica',5,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Problemas con dinero en situaciones cotidianas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Problemas con dinero en situaciones cotidianas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',3,
      'Problemas con dinero en situaciones cotidianas',
      'Reconocimiento de las monedas y billetes de uso corriente y resolución de situaciones sencillas de compra, venta y cambio en la feria.',
      1, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Simulamos una tienda en el aula con productos etiquetados y monedas didácticas, y practicamos comprar, pagar y recibir el cambio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el SISTEMA MONETARIO boliviano: reconocemos monedas y billetes, su valor, y cómo calcular cuánto pagamos y cuánto nos devuelven. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Resolvemos cuatro situaciones de compra en el cuaderno indicando cuánto se paga y cuánto es el cambio, y las representamos con dibujos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí sobre el dinero? ¿Cómo calculé el cambio? ¿Para qué me sirve en la feria? ¿Qué me costó? Reconocemos la matemática en la economía familiar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Practica la honestidad en las situaciones de compra y venta simuladas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Reconoce las monedas y billetes de uso corriente y su valor.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve situaciones sencillas de compra calculando el pago y el cambio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vamos de compras',
      'Monedas, billetes y situaciones sencillas de compra y cambio.',
      'productiva',5,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Comparación y orden de cantidades hasta 100
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Comparación y orden de cantidades hasta 100';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',3,
      'Comparación y orden de cantidades hasta 100',
      'Comparación de números hasta el cien usando los términos mayor que, menor que e igual, y ordenamiento de series numéricas.',
      2, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Formamos parejas y cada estudiante saca una tarjeta con un número hasta cien; decidimos quién tiene el mayor comparando primero las decenas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos la COMPARACIÓN DE NÚMEROS: comparamos primero las decenas y, si son iguales, las unidades, usando los signos mayor que, menor que e igual. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Ordenamos en el cuaderno tres series de cinco números de menor a mayor y escribimos entre ellos el signo correspondiente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí al comparar? ¿Cómo decidí cuál era mayor? ¿Para qué me sirve ordenar? ¿Qué me confundió? Vemos que el valor posicional guía la comparación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Acepta los resultados del juego con deportividad y respeto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el criterio de comparación de números por su valor posicional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Compara y ordena números hasta 100 usando los signos correspondientes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mayor, menor o igual',
      'Comparación y ordenamiento de números hasta 100.',
      'investigativa',5,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Pictogramas: leemos y construimos información
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Pictogramas: leemos y construimos información';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','1°',3,
      'Pictogramas: leemos y construimos información',
      'Lectura y construcción de pictogramas sencillos con datos del curso, interpretando la información representada con dibujos.',
      3, 5, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Preguntamos al curso cuál es su fruta preferida y representamos cada respuesta pegando una figura en una columna del pizarrón. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Explicamos el PICTOGRAMA como un gráfico que usa dibujos para mostrar cantidades: cada figura representa un dato y la columna más alta indica lo más frecuente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Construimos en el cuaderno un pictograma con los datos recogidos y escribimos dos conclusiones sobre lo que muestra. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','¿Qué aprendí de los pictogramas? ¿Cómo los leí? ¿Para qué sirven? ¿Qué conclusión saqué? Descubrimos que los datos también se dibujan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Registra los datos con honestidad y respeta las preferencias de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende cómo un pictograma representa cantidades mediante figuras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Recoge datos del curso y construye un pictograma con sus conclusiones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los dibujos que informan',
      'Lectura y construcción de pictogramas con datos del curso.',
      'investigativa',5,'basicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
