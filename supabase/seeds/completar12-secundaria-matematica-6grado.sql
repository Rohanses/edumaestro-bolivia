-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 6° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Matemática, 6° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Rectas paralelas, perpendiculares y bisectrices
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Rectas paralelas, perpendiculares y bisectrices';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'Rectas paralelas, perpendiculares y bisectrices',
      'Aborda las condiciones de paralelismo y perpendicularidad entre rectas, la forma normal de la ecuación y las bisectrices de los ángulos entre dos rectas. Permite trazar y verificar alineamientos exactos en planos y construcciones de la comunidad.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos del trazado de calles y lotes de un plano urbano boliviano (las avenidas paralelas de El Alto, las esquinas en ángulo recto de un amanzanamiento), y comparamos las pendientes de esas líneas dibujadas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','RECTAS PARALELAS Y PERPENDICULARES: igualdad de pendientes, producto de pendientes igual a menos uno, forma normal de la ecuación y bisectrices de los ángulos entre dos rectas, para trazar alineamientos exactos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos el plano de un pequeño amanzanamiento con calles paralelas, perpendiculares y una diagonal bisectriz, verificando cada condición con las pendientes calculadas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las rectas paralelas y perpendiculares? ¿Cómo lo aprendí al analizar planos urbanos? ¿Para qué me sirve en mi comunidad al trazar lotes y calles? ¿Qué dificultades tuve con la condición de perpendicularidad? Concluimos que las pendientes deciden la relación entre dos rectas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Trabaja con orden y precisión al trazar y verificar alineamientos en el plano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las condiciones de paralelismo, perpendicularidad y las bisectrices entre rectas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Determina ecuaciones de rectas paralelas, perpendiculares y bisectrices en el plano cartesiano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las pendientes deciden si dos rectas se acompañan o se cruzan en ángulo recto.',
      'Verificamos paralelismo y perpendicularidad y hallamos las bisectrices entre rectas.',
      'productiva',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las operaciones entre conjuntos: unión, intersección y diferencias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Las operaciones entre conjuntos: unión, intersección y diferencias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'Las operaciones entre conjuntos: unión, intersección y diferencias',
      'Desarrolla la unión, la intersección, el complemento, la diferencia y la diferencia simétrica entre conjuntos con sus diagramas. Permite organizar y comparar colecciones de datos reales de la vida comunitaria.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a clasificar los productos de un puesto del mercado de nuestra ciudad (frutas que son cítricas, frutas que vienen del trópico, las que cumplen ambas condiciones), y sombreamos en círculos qué elementos comparten. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','OPERACIONES ENTRE CONJUNTOS: unión, intersección, complemento, diferencia y diferencia simétrica con sus diagramas, para organizar y comparar colecciones de elementos de un universo dado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en parejas un tablero de cartulina con conjuntos móviles de productos locales, y resolvemos ante el curso operaciones sorteadas explicando cada región sombreada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las operaciones entre conjuntos? ¿Cómo lo aprendí al clasificar productos del mercado? ¿Para qué me sirve en mi comunidad al organizar información? ¿Qué dificultades tuve con la diferencia simétrica? Cerramos afirmando que operar conjuntos es ordenar la realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con respeto y colaboración en los juegos de clasificación grupal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la unión, la intersección, el complemento y las diferencias entre conjuntos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve operaciones entre conjuntos y las representa en diagramas correctamente sombreados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Unir, cruzar y restar conjuntos ordena la información de la comunidad.',
      'Operamos conjuntos reales con unión, intersección, complemento y diferencias.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El álgebra de conjuntos y los problemas cotidianos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='El álgebra de conjuntos y los problemas cotidianos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'El álgebra de conjuntos y los problemas cotidianos',
      'Estudia las leyes del álgebra de conjuntos (idempotencia, conmutativa, distributiva, complemento) y su aplicación a problemas de conteo con dos y tres conjuntos. Permite resolver encuestas reales donde los grupos se superponen.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Encuestamos al curso sobre las lenguas que habla cada estudiante (castellano, aymara, quechua o más de una), y descubrimos que al sumar los grupos el total supera al curso porque hay estudiantes contados dos veces. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ÁLGEBRA DE CONJUNTOS: leyes de idempotencia, conmutativa, distributiva y del complemento aplicadas al conteo con dos y tres conjuntos, para resolver problemas donde los grupos se superponen. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos el informe de una encuesta plurilingüe del curso con su diagrama de tres conjuntos, y presentamos cuántos estudiantes ocupan cada región sin contar a nadie dos veces. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el álgebra de conjuntos? ¿Cómo lo aprendí al procesar la encuesta de lenguas? ¿Para qué me sirve en mi comunidad al analizar datos que se superponen? ¿Qué dificultades tuve con las regiones del diagrama triple? Sintetizamos que las leyes de conjuntos evitan contar dos veces. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la diversidad lingüística del curso al recoger y analizar los datos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las leyes del álgebra de conjuntos y el conteo con conjuntos superpuestos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve problemas cotidianos de conteo aplicando las leyes del álgebra de conjuntos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las leyes de los conjuntos resuelven encuestas donde los grupos se cruzan.',
      'Aplicamos las leyes del álgebra de conjuntos a problemas de conteo con encuestas.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El dominio, el rango y las operaciones con funciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='El dominio, el rango y las operaciones con funciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'El dominio, el rango y las operaciones con funciones',
      'Trabaja la determinación del dominio y el rango de funciones con denominadores, raíces y logaritmos, junto con la suma, resta, producto y cociente de funciones. Consolida el manejo operativo de funciones antes del cálculo.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos funciones de costos de una microempresa de alimentos de los valles (el costo por unidad no admite producir cero unidades al dividir), y detectamos qué valores de entrada tienen sentido y cuáles no. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','DOMINIO Y RANGO DE UNA FUNCIÓN: restricciones por denominadores, raíces pares y logaritmos, y operaciones de suma, resta, producto y cociente entre funciones, para delimitar los valores permitidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos una ficha de análisis de cuatro funciones de costos y ventas locales con su dominio, rango y gráfica en GeoGebra, y la socializamos comparando restricciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el dominio y el rango? ¿Cómo lo aprendí al analizar funciones de costos reales? ¿Para qué me sirve en mi comunidad al modelar una producción? ¿Qué dificultades tuve con las restricciones de raíces y denominadores? Concluimos que toda función tiene un territorio permitido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra rigor y perseverancia al analizar las restricciones de cada función.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el dominio, el rango y las operaciones entre funciones reales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Determina dominios y rangos y opera funciones con suma, resta, producto y cociente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada función tiene un territorio permitido que conviene delimitar.',
      'Determinamos dominios y rangos y operamos funciones con las cuatro operaciones.',
      'integrada',6,'tecnologicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La inversa y la composición de funciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='La inversa y la composición de funciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'La inversa y la composición de funciones',
      'Aborda la función inversa como el proceso que deshace lo hecho y la composición como el encadenamiento de dos funciones. Permite modelar procesos encadenados de conversión y codificación presentes en la vida diaria.',
      1, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de procesos encadenados que realizan mujeres emprendedoras de la comunidad (convertir bolivianos a dólares y luego aplicar un descuento, teñir la lana y luego tejerla), y buscamos el proceso que deshace cada paso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','INVERSA Y COMPOSICIÓN DE FUNCIONES: la función inversa que revierte la correspondencia original y la composición que aplica una función sobre el resultado de otra, para modelar procesos encadenados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Creamos en parejas una máquina de funciones de cartulina con dos etapas encadenadas y su marcha inversa, y desafiamos a otro equipo a recuperar el valor inicial desde el resultado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la inversa y la composición? ¿Cómo lo aprendí al encadenar y revertir procesos? ¿Para qué me sirve en mi comunidad al modelar conversiones diarias? ¿Qué dificultades tuve al despejar la inversa? Cerramos afirmando que componer e invertir son los dos sentidos de un proceso. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Reconoce con equidad el aporte productivo de las mujeres en los procesos analizados.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la función inversa y la composición de funciones y sus condiciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Determina la inversa de una función y calcula composiciones evaluándolas en valores reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una función deshace a la otra y también pueden encadenarse.',
      'Hallamos inversas de funciones y componemos procesos encadenados paso a paso.',
      'creativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las técnicas de resolución de límites algebraicos e irracionales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=1
      AND titulo='Las técnicas de resolución de límites algebraicos e irracionales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',1,
      'Las técnicas de resolución de límites algebraicos e irracionales',
      'Desarrolla las técnicas de factorización, racionalización y comparación de grados para resolver límites algebraicos, irracionales y al infinito. Permite levantar indeterminaciones y anticipar el comportamiento de un proceso a largo plazo.',
      2, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos procesos naturales que se estabilizan con el tiempo (la temperatura del lago Titicaca al amanecer, la población de vicuñas protegidas que se acerca a un tope), y tabulamos valores cada vez más cercanos al punto de interés. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','TÉCNICAS DE RESOLUCIÓN DE LÍMITES: factorización, racionalización con la conjugada y comparación de grados en límites al infinito, para levantar indeterminaciones de la forma cero sobre cero e infinito sobre infinito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un recetario de técnicas con un límite resuelto por cada método y su verificación numérica en tabla, y lo intercambiamos con otro equipo para corregirlo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las técnicas de límites? ¿Cómo lo aprendí al tabular y levantar indeterminaciones? ¿Para qué me sirve en mi comunidad al anticipar comportamientos a largo plazo? ¿Qué dificultades tuve con la racionalización? Concluimos que cada indeterminación tiene su técnica para resolverse. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia el equilibrio de los procesos de la Madre Tierra al interpretar sus límites.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las técnicas de factorización, racionalización y comparación de grados en límites.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve límites algebraicos, irracionales y al infinito aplicando la técnica adecuada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las indeterminaciones se levantan con factorización y racionalización.',
      'Resolvemos límites algebraicos, irracionales y al infinito levantando indeterminaciones.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los límites exponenciales y logarítmicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='Los límites exponenciales y logarítmicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'Los límites exponenciales y logarítmicos',
      'Estudia los límites de funciones exponenciales y logarítmicas y las identidades que conducen al número e. Permite modelar crecimientos continuos como los intereses bancarios y la multiplicación de poblaciones.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Simulamos un ahorro en una entidad financiera boliviana capitalizando intereses cada año, cada mes y cada día (100 bolivianos al 10 por ciento), y notamos que el monto se acerca a un valor que nunca sobrepasa. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','LÍMITES EXPONENCIALES Y LOGARÍTMICOS: identidades fundamentales que definen el número e como límite de crecimientos continuos, para resolver indeterminaciones de la forma uno elevado a infinito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas una hoja de cálculo que capitaliza un ahorro con frecuencias crecientes hasta aproximar el número e, y presentamos la tabla y su conclusión al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los límites exponenciales y logarítmicos? ¿Cómo lo aprendí al capitalizar un ahorro simulado? ¿Para qué me sirve en mi comunidad al entender los intereses? ¿Qué dificultades tuve con la forma uno elevado a infinito? Sintetizamos que el número e nace del crecimiento continuo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Actúa con responsabilidad al analizar decisiones de ahorro e interés.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las identidades de los límites exponenciales y logarítmicos y el número e.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve límites exponenciales y logarítmicos aplicando las identidades fundamentales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El número e aparece cuando el crecimiento se vuelve continuo.',
      'Resolvemos límites exponenciales y logarítmicos y descubrimos el número e.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La derivada en un punto: recta tangente y recta normal
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='La derivada en un punto: recta tangente y recta normal';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'La derivada en un punto: recta tangente y recta normal',
      'Trabaja la evaluación de la derivada en un punto y la obtención de las ecuaciones de la recta tangente y la recta normal a una curva. Vincula el valor de la derivada con la pendiente exacta en un instante o posición determinada.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos el perfil curvo de una rampa de skate o de la vía del teleférico entre estaciones (en cada punto la inclinación cambia), y trazamos la línea recta que mejor acompaña a la curva en un punto elegido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','DERIVADA EN UN PUNTO: evaluación de la derivada como pendiente y ecuaciones de la RECTA TANGENTE y la RECTA NORMAL a una curva, para conocer la inclinación exacta en una posición determinada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos una lámina con una curva del entorno y sus rectas tangente y normal calculadas en dos puntos, y defendemos los cálculos en una exposición de curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la derivada en un punto? ¿Cómo lo aprendí al trazar tangentes sobre curvas reales? ¿Para qué me sirve en mi comunidad al medir inclinaciones exactas? ¿Qué dificultades tuve con la pendiente de la normal? Concluimos que la derivada entrega la pendiente exacta en cada punto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Colabora con sus compañeros compartiendo estrategias de cálculo y verificación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la derivada en un punto y las ecuaciones de la tangente y la normal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula la derivada en un punto y determina las rectas tangente y normal a una curva.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La derivada en un punto entrega la pendiente exacta de la curva.',
      'Evaluamos la derivada en un punto y hallamos las rectas tangente y normal.',
      'integrada',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La derivación de funciones trigonométricas, exponenciales y logarítmicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='La derivación de funciones trigonométricas, exponenciales y logarítmicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'La derivación de funciones trigonométricas, exponenciales y logarítmicas',
      'Aborda las derivadas de las funciones especiales (trigonométricas, exponenciales y logarítmicas) usando tablas y propiedades. Amplía el repertorio de derivación hacia las funciones que modelan ciclos y crecimientos.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de fenómenos cíclicos y crecientes de nuestra realidad (la altura del sol durante el Willkakuti, el crecimiento de la producción de quinua exportada), y nos preguntamos con qué rapidez cambia cada uno en un momento dado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','DERIVACIÓN DE FUNCIONES ESPECIALES: tablas y propiedades de las derivadas de funciones trigonométricas, exponenciales y logarítmicas, para calcular la rapidez de cambio de ciclos y crecimientos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos un dominó de derivadas especiales que empareja cada función con su derivada, y organizamos un torneo donde el curso valida cada jugada con la tabla. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la derivación de funciones especiales? ¿Cómo lo aprendí al emparejar funciones y derivadas? ¿Para qué me sirve en mi comunidad al estudiar ciclos y crecimientos? ¿Qué dificultades tuve con los signos de seno y coseno? Cerramos afirmando que toda función especial tiene su derivada en la tabla. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora los ciclos naturales y culturales del entorno como fuente de aprendizaje matemático.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Conoce las derivadas de las funciones trigonométricas, exponenciales y logarítmicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Deriva funciones especiales aplicando tablas y propiedades con procedimientos ordenados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'También los ciclos y los crecimientos tienen derivada.',
      'Derivamos funciones trigonométricas, exponenciales y logarítmicas con tablas.',
      'cultural',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La derivada como razón de cambio en la producción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='La derivada como razón de cambio en la producción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'La derivada como razón de cambio en la producción',
      'Estudia la derivada como razón de cambio instantánea aplicada a costos, ingresos y producción. Permite interpretar con precisión cuánto varía una magnitud económica o física por cada unidad adicional.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos la producción de una microempresa boliviana de depósitos plásticos o de carbonato de litio en Uyuni (cuánto sube el costo al fabricar una unidad más), y comparamos los cambios en distintos niveles de producción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','DERIVADA COMO RAZÓN DE CAMBIO: variación instantánea de costos, ingresos y producción respecto de la cantidad, para interpretar el cambio marginal de una magnitud en cada nivel productivo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un informe con las razones de cambio del costo y del ingreso de un emprendimiento local en tres niveles de producción, y recomendamos el nivel más conveniente. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la derivada como razón de cambio? ¿Cómo lo aprendí al analizar costos de producción reales? ¿Para qué me sirve en mi comunidad al evaluar un emprendimiento? ¿Qué dificultades tuve al interpretar el cambio marginal? Sintetizamos que la derivada mide el cambio de cada unidad adicional. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el trabajo productivo local al analizar sus costos con objetividad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la derivada como razón de cambio instantánea de magnitudes económicas y físicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula e interpreta razones de cambio con la derivada en situaciones productivas reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La derivada mide cuánto cambia la producción por cada unidad adicional.',
      'Interpretamos la derivada como razón de cambio en costos e ingresos reales.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El eje radical y la circunferencia por tres puntos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='El eje radical y la circunferencia por tres puntos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'El eje radical y la circunferencia por tres puntos',
      'Desarrolla la circunferencia determinada por tres puntos, el eje radical entre dos circunferencias y sus aplicaciones al contexto. Completa el estudio de la circunferencia con problemas de localización y cobertura.',
      1, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Ubicamos en un mapa tres comunidades que deben compartir un tanque de agua equidistante (tres puntos del altiplano que piden un centro común), y buscamos el punto que está a la misma distancia de las tres. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','EJE RADICAL Y CIRCUNFERENCIA POR TRES PUNTOS: sistema de ecuaciones que determina la circunferencia que pasa por tres puntos y recta de igual potencia entre dos circunferencias, para resolver problemas de localización. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos el proyecto de ubicación de un tanque comunitario equidistante de tres comunidades con su circunferencia en GeoGebra, y lo presentamos como propuesta a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el eje radical y la circunferencia por tres puntos? ¿Cómo lo aprendí al ubicar el centro equidistante? ¿Para qué me sirve en mi comunidad al planificar servicios de agua? ¿Qué dificultades tuve con el sistema de ecuaciones? Concluimos que tres puntos determinan una circunferencia única. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra compromiso con el acceso equitativo al agua al plantear la localización.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la determinación de la circunferencia por tres puntos y el eje radical.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve problemas de localización hallando circunferencias por tres puntos y ejes radicales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres puntos bastan para determinar una circunferencia completa.',
      'Hallamos circunferencias por tres puntos y el eje radical entre dos de ellas.',
      'investigativa',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La parábola con vértice fuera del origen
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=2
      AND titulo='La parábola con vértice fuera del origen';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',2,
      'La parábola con vértice fuera del origen',
      'Aborda las parábolas verticales y horizontales con vértice desplazado y el paso entre la ecuación ordinaria y la ecuación general. Permite modelar antenas, faros y puentes cuya curva no está centrada en el origen.',
      2, 6, 'Educación para la despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos curvas parabólicas del entorno cuyo vértice no está en el origen del plano (la antena de una emisora comunitaria dirigida por mujeres, el arco de un puente vehicular), y ubicamos su vértice con coordenadas reales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PARÁBOLA CON VÉRTICE FUERA DEL ORIGEN: ecuaciones ordinarias verticales y horizontales con vértice desplazado y su forma general, para modelar curvas parabólicas ubicadas en cualquier lugar del plano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Diseñamos en grupos la maqueta de una antena parabólica con vértice desplazado indicando vértice, foco y directriz sobre papel cuadriculado, y explicamos la conversión entre sus ecuaciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la parábola con vértice desplazado? ¿Cómo lo aprendí al modelar antenas y puentes? ¿Para qué me sirve en mi comunidad al diseñar estructuras curvas? ¿Qué dificultades tuve al completar cuadrados? Cerramos afirmando que la parábola conserva su forma en cualquier posición. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Reconoce con equidad la participación de mujeres y hombres en la tecnología comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las ecuaciones ordinaria y general de la parábola con vértice desplazado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Determina elementos y ecuaciones de parábolas con vértice fuera del origen.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La parábola conserva su forma aunque su vértice se traslade.',
      'Modelamos parábolas con vértice desplazado y convertimos sus ecuaciones.',
      'creativa',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los métodos de integración: sustitución y por partes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Los métodos de integración: sustitución y por partes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'Los métodos de integración: sustitución y por partes',
      'Desarrolla la integración por sustitución o cambio de variable y la integración por partes con su fórmula característica. Amplía la capacidad de hallar primitivas cuando las tablas directas ya no alcanzan.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de integrales que la tabla directa no resuelve (acumular los ingresos crecientes de una feria como la 16 de Julio a partir de su ritmo diario), y ensayamos renombrar una parte de la expresión para simplificarla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','MÉTODOS DE INTEGRACIÓN: cambio de variable que sustituye una expresión interna y fórmula de integración por partes con u y dv, para hallar primitivas que las tablas directas no resuelven. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un fichero de seis integrales resueltas, tres por sustitución y tres por partes con la elección de u y dv justificada, y lo intercambiamos para su revisión cruzada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los métodos de integración? ¿Cómo lo aprendí al elegir sustituciones y partes? ¿Para qué me sirve en mi comunidad al acumular magnitudes desde su ritmo de cambio? ¿Qué dificultades tuve al elegir u y dv? Concluimos que cada integral difícil tiene un método que la simplifica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra perseverancia al ensayar métodos distintos hasta hallar la primitiva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la integración por sustitución y la fórmula de integración por partes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve integrales aplicando el cambio de variable y la integración por partes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando la tabla no alcanza, sustituimos o integramos por partes.',
      'Aplicamos el cambio de variable y la integración por partes a primitivas nuevas.',
      'investigativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las integrales cuadráticas y la sustitución trigonométrica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Las integrales cuadráticas y la sustitución trigonométrica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'Las integrales cuadráticas y la sustitución trigonométrica',
      'Estudia las integrales con expresiones cuadráticas y el método de sustitución trigonométrica apoyado en el triángulo rectángulo. Completa el repertorio de métodos de integración del nivel preuniversitario.',
      2, 6, 'Educación en convivencia con la Madre Tierra y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos secciones curvas presentes en obras y en la naturaleza (el perfil semicircular de un túnel camino a los Yungas, el borde de una laguna redonda), y notamos que sus áreas llevan raíces cuadráticas difíciles de integrar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','SUSTITUCIÓN TRIGONOMÉTRICA: cambios de variable con seno, tangente y secante apoyados en el TRIÁNGULO RECTÁNGULO, para integrar expresiones cuadráticas y raíces que los métodos anteriores no resuelven. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos una lámina con los tres casos de sustitución trigonométrica, su triángulo auxiliar y una integral resuelta por caso, y la exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la sustitución trigonométrica? ¿Cómo lo aprendí al construir el triángulo auxiliar? ¿Para qué me sirve en mi comunidad al calcular áreas con bordes curvos? ¿Qué dificultades tuve al volver a la variable original? Sintetizamos que el triángulo rectángulo destraba las integrales con raíces. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia las formas curvas de la naturaleza y de las obras al estudiar sus áreas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los casos de sustitución trigonométrica y las integrales cuadráticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve integrales cuadráticas y con raíces aplicando la sustitución trigonométrica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un triángulo rectángulo esconde la clave de las integrales con raíces.',
      'Resolvemos integrales cuadráticas y con raíces mediante sustitución trigonométrica.',
      'integrada',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los operadores binarios y las operaciones con números reales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Los operadores binarios y las operaciones con números reales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'Los operadores binarios y las operaciones con números reales',
      'Aborda los operadores binarios con sus leyes de formación, las operaciones con números reales y los exponentes y radicales del nivel preuniversitario. Fortalece la destreza operatoria exigida en los exámenes de ingreso.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a inventar operaciones nuevas con reglas propias, como hacen los exámenes de ingreso de las universidades bolivianas (un asterisco que combina dos números con una fórmula dada), y las evaluamos por turnos en pizarra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','OPERADORES BINARIOS Y NÚMEROS REALES: leyes de formación de operadores definidos, propiedades de las operaciones con reales y reglas de EXPONENTES Y RADICALES, para resolver ejercicios de nivel preuniversitario. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un banco de diez ejercicios tipo examen de ingreso con operadores, exponentes y radicales, con su solucionario, y lo aplicamos en un simulacro cronometrado del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los operadores binarios? ¿Cómo lo aprendí al inventar y evaluar operaciones nuevas? ¿Para qué me sirve en mi comunidad al prepararme para el ingreso universitario? ¿Qué dificultades tuve con las leyes de exponentes? Concluimos que leer la ley de formación es dominar el operador. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con honestidad y juego limpio en los simulacros de examen.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los operadores binarios, las operaciones con reales y las leyes de exponentes y radicales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve ejercicios preuniversitarios con operadores definidos, exponentes y radicales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un operador nuevo se domina leyendo bien su ley de formación.',
      'Operamos con operadores binarios, exponentes y radicales de nivel preuniversitario.',
      'ludica',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las desigualdades y las inecuaciones preuniversitarias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Las desigualdades y las inecuaciones preuniversitarias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'Las desigualdades y las inecuaciones preuniversitarias',
      'Desarrolla las propiedades de las desigualdades y la resolución de inecuaciones lineales, cuadráticas y racionales con su notación de intervalos. Permite expresar y resolver condiciones de la vida real que no son igualdades exactas.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de condiciones reales que se escriben con desigualdades (el presupuesto familiar que no debe superar el ingreso mensual, la carga máxima de una cabina del teleférico), y las traducimos a expresiones con mayor y menor. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','DESIGUALDADES E INECUACIONES: propiedades de las desigualdades y resolución de inecuaciones lineales, cuadráticas y racionales con NOTACIÓN DE INTERVALOS, para expresar condiciones y restricciones de la realidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un catálogo de cinco situaciones reales del comercio y el transporte local modeladas con inecuaciones resueltas, con sus intervalos graficados en la recta numérica. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las desigualdades y las inecuaciones? ¿Cómo lo aprendí al traducir restricciones reales? ¿Para qué me sirve en mi comunidad al manejar presupuestos y límites de carga? ¿Qué dificultades tuve con el cambio de sentido al multiplicar por negativos? Cerramos afirmando que la realidad se expresa en intervalos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Actúa con responsabilidad al analizar presupuestos y límites de seguridad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las propiedades de las desigualdades y los tipos de inecuaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve inecuaciones lineales, cuadráticas y racionales expresando la solución en intervalos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La vida real se expresa más con intervalos que con igualdades exactas.',
      'Resolvemos inecuaciones lineales, cuadráticas y racionales con intervalos.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las ecuaciones exponenciales y logarítmicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Las ecuaciones exponenciales y logarítmicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'Las ecuaciones exponenciales y logarítmicas',
      'Estudia la resolución de ecuaciones exponenciales y logarítmicas mediante igualación de bases y propiedades de los logaritmos. Permite despejar el tiempo y la tasa en problemas de crecimiento poblacional y financiero.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Nos preguntamos en cuántos años se duplicará la población de una ciudad boliviana según el censo o un ahorro con interés compuesto (crecimientos donde la incógnita vive en el exponente), y ensayamos despejarla con logaritmos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ECUACIONES EXPONENCIALES Y LOGARÍTMICAS: igualación de bases, aplicación de logaritmos a ambos miembros y propiedades del logaritmo de producto, cociente y potencia, para despejar incógnitas en el exponente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un informe que calcula en cuántos años se duplican la población de nuestro municipio y un ahorro local, resolviendo las ecuaciones con logaritmos y verificando con calculadora. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las ecuaciones exponenciales y logarítmicas? ¿Cómo lo aprendí al despejar el tiempo de duplicación? ¿Para qué me sirve en mi comunidad al proyectar población y ahorros? ¿Qué dificultades tuve con las propiedades del logaritmo? Concluimos que el logaritmo baja la incógnita del exponente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra interés por los datos poblacionales y económicos de su municipio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los métodos de resolución de ecuaciones exponenciales y logarítmicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve ecuaciones exponenciales y logarítmicas aplicando propiedades de los logaritmos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los logaritmos despejan el tiempo escondido en el exponente.',
      'Resolvemos ecuaciones exponenciales y logarítmicas con propiedades de logaritmos.',
      'investigativa',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las identidades y las ecuaciones trigonométricas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='6°' AND trimestre=3
      AND titulo='Las identidades y las ecuaciones trigonométricas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','6°',3,
      'Las identidades y las ecuaciones trigonométricas',
      'Aborda las identidades trigonométricas recíprocas y pitagóricas, su uso en la simplificación de expresiones y la resolución de ecuaciones trigonométricas. Cierra la preparación preuniversitaria junto con la triangulación de distancias.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Recuperamos la triangulación con que los pueblos midieron distancias inaccesibles (ubicar una comunidad midiendo ángulos desde dos puntos de un camino del altiplano), y notamos que despejar el ángulo exige nuevas herramientas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','IDENTIDADES Y ECUACIONES TRIGONOMÉTRICAS: identidades recíprocas y pitagóricas para simplificar expresiones y métodos de resolución de ecuaciones con seno, coseno y tangente, para hallar los ángulos que las satisfacen. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un cuadernillo preuniversitario con cinco identidades demostradas y cinco ecuaciones trigonométricas resueltas con verificación, y lo compartimos con los cursos postulantes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las identidades y ecuaciones trigonométricas? ¿Cómo lo aprendí al simplificar y despejar ángulos? ¿Para qué me sirve en mi comunidad al triangular distancias y postular a la universidad? ¿Qué dificultades tuve al elegir la identidad adecuada? Sintetizamos que las identidades abren el camino hacia el ángulo exacto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora los saberes de medición de los pueblos originarios al triangular distancias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las identidades recíprocas y pitagóricas y los métodos de las ecuaciones trigonométricas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Simplifica expresiones con identidades y resuelve ecuaciones trigonométricas verificando soluciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las identidades simplifican y las ecuaciones ubican los ángulos exactos.',
      'Simplificamos con identidades y resolvemos ecuaciones trigonométricas del ingreso.',
      'cultural',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
