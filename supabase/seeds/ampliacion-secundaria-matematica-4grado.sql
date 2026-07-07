-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 4° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Sistemas de ecuaciones con dos y tres incógnitas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='Sistemas de ecuaciones con dos y tres incógnitas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'Sistemas de ecuaciones con dos y tres incógnitas',
      'Sistemas de ecuaciones de primer grado con dos incógnitas: métodos de sustitución, igualación, reducción, determinantes y gráfico. Sistemas con tres incógnitas: reducción y determinantes. Problemas de la actividad productiva de la región.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Planteamos un problema real: en la feria se vendieron entradas de adulto y de niño, sabemos el total de personas y el total recaudado. ¿Cuántas de cada una? Probamos por tanteo y descubrimos que necesitamos un método seguro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos los SISTEMAS DE ECUACIONES con dos incógnitas y sus métodos: SUSTITUCIÓN, IGUALACIÓN, REDUCCIÓN, DETERMINANTES y GRÁFICO, y extendemos la reducción y los determinantes a sistemas con TRES INCÓGNITAS. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos resolvemos un mismo problema productivo por tres métodos distintos, verificamos que la solución coincida y elaboramos un cuadro comparativo de cuándo conviene cada método. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los sistemas de ecuaciones? ¿Cómo lo aprendí: comparando métodos? ¿Para qué sirven en la producción y el comercio? ¿Qué dificultades tuve con tres incógnitas? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el trabajo cooperativo en la resolución de problemas productivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los métodos de resolución de sistemas de dos y tres incógnitas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve sistemas de ecuaciones por varios métodos y verifica la solución.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos incógnitas, una solución.',
      'Los cinco métodos de resolución de sistemas aplicados a la producción regional.',
      'productiva',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La lógica proposicional y las tablas de verdad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='La lógica proposicional y las tablas de verdad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'La lógica proposicional y las tablas de verdad',
      'Proposiciones simples y compuestas. Notaciones y conectivos lógicos. Operaciones proposicionales y tablas de valor de verdad. Tautología, contradicción y contingencia. Equivalencia lógica y álgebra de proposiciones.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos frases de la publicidad y las redes: ¿cuáles son proposiciones y cuáles no? Jugamos al detector de mentiras combinando frases con Y, O y NO, y decidimos en grupo cuándo la frase completa es verdadera. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las PROPOSICIONES simples y compuestas, los CONECTIVOS LÓGICOS (negación, conjunción, disyunción, condicional, bicondicional), las TABLAS DE VERDAD y la clasificación en TAUTOLOGÍA, CONTRADICCIÓN y CONTINGENCIA, con las EQUIVALENCIAS del álgebra proposicional. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante construye la tabla de verdad de dos fórmulas proposicionales tomadas de frases reales (una promesa política o publicitaria), las clasifica y explica si el enunciado puede engañar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la lógica proposicional? ¿Cómo lo aprendí: analizando frases reales? ¿Para qué sirve detectar tautologías y contradicciones en los mensajes? ¿Qué dificultades tuve con el condicional? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume una postura crítica y honesta frente a los mensajes del entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los conectivos lógicos y la clasificación de fórmulas proposicionales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye tablas de verdad y evalúa la validez lógica de enunciados reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Verdadero o falso: el arte de razonar.',
      'Proposiciones, conectivos y tablas de verdad para razonar sin trampas.',
      'investigativa',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Matemática financiera: interés simple y compuesto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Matemática financiera: interés simple y compuesto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Matemática financiera: interés simple y compuesto',
      'Importancia de la matemática financiera y el valor del dinero en el tiempo. Interés y tasa de interés. Interés simple: tasa, tiempo, capital, valor final, valor actual y descuentos. Interés compuesto. Créditos, inversiones, utilidades y emprendimientos productivos.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Comparamos dos ofertas reales: guardar 1000 bolivianos bajo el colchón o en una caja de ahorro, y un crédito de una casa comercial contra el de un banco. Estimamos cuánto se paga o se gana en un año y debatimos cuál conviene. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos el VALOR DEL DINERO EN EL TIEMPO, el INTERÉS SIMPLE con sus elementos (capital, tasa, tiempo, valor final, valor actual y descuento) y el INTERÉS COMPUESTO con capitalización, comparando ambos en tablas y gráficas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos elaboramos el plan financiero de un pequeño emprendimiento local: simulamos un crédito, calculamos las utilidades esperadas y presentamos si conviene o no endeudarse, con los cálculos como respaldo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del interés simple y compuesto? ¿Cómo lo aprendí: comparando ofertas reales? ¿Para qué me sirve al ahorrar o pedir un crédito? ¿Qué dificultades tuve con las fórmulas? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume responsabilidad y pensamiento crítico frente al endeudamiento y el ahorro.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el interés simple y compuesto y el valor del dinero en el tiempo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula intereses, descuentos y utilidades en situaciones financieras reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El dinero también hace cuentas.',
      'Interés simple y compuesto aplicados a créditos, ahorros y emprendimientos reales.',
      'productiva',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Ecuaciones e inecuaciones con valor absoluto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Ecuaciones e inecuaciones con valor absoluto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Ecuaciones e inecuaciones con valor absoluto',
      'Desigualdad e inecuación. Intervalos reales y su representación gráfica. Inecuaciones lineales de una variable. Ecuaciones e inecuaciones con valor absoluto. Inecuaciones cuadráticas y sistemas de inecuaciones. Problemas del contexto.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos tolerancias reales: la balanza del mercado puede errar hasta 5 gramos, la temperatura del medicamento debe estar entre 2 y 8 grados. Representamos en la recta los valores permitidos y los prohibidos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos los INTERVALOS reales y su notación, las INECUACIONES LINEALES y sus propiedades (ojo al multiplicar por negativos), el VALOR ABSOLUTO como distancia y la resolución de ECUACIONES E INECUACIONES con valor absoluto, llegando a las cuadráticas y los sistemas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante formula dos situaciones de tolerancia de su entorno (peso, temperatura, tiempo, medida), las traduce a inecuaciones con valor absoluto, las resuelve y grafica el intervalo solución. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las inecuaciones y el valor absoluto? ¿Cómo lo aprendí: desde las tolerancias reales? ¿Para qué sirve en el control de calidad? ¿Qué dificultades tuve con el cambio de sentido? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la precisión y la honestidad en las medidas y tolerancias del comercio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el valor absoluto como distancia y las propiedades de las desigualdades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve inecuaciones lineales, cuadráticas y con valor absoluto graficando la solución.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La distancia no tiene signo.',
      'Intervalos, inecuaciones y el valor absoluto como distancia en la recta.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Sucesiones, sumatorias y progresiones armónicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Sucesiones, sumatorias y progresiones armónicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Sucesiones, sumatorias y progresiones armónicas',
      'La sucesión de Fibonacci en la naturaleza. Sucesiones numéricas y su término general. Sumatorias y sus propiedades. Progresiones armónicas. Suma de una progresión geométrica infinita decreciente. Problemas aplicados a la ciencia y la tecnología.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Contamos las espirales de un girasol o una piña y los pétalos de flores del entorno: aparece la sucesión de Fibonacci. Buscamos otros patrones numéricos en la naturaleza y la arquitectura de la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la sucesión de FIBONACCI, el TÉRMINO GENERAL de una sucesión, la notación de SUMATORIA con sus propiedades, las PROGRESIONES ARMÓNICAS y la SUMA INFINITA de una geométrica decreciente con su sorprendente resultado finito. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos elaboramos un mural fotográfico de patrones matemáticos del entorno, identificando la sucesión de cada uno con su término general y calculando una sumatoria y una suma infinita. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las sucesiones y sumatorias? ¿Cómo lo aprendí: buscando patrones reales? ¿Para qué sirve el término general? ¿Qué dificultades tuve con la suma infinita? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia la presencia de la matemática en la naturaleza y la cultura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el término general, las sumatorias y la convergencia de la geométrica infinita.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Identifica sucesiones del entorno y calcula sumatorias y sumas infinitas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los patrones secretos de la naturaleza.',
      'Fibonacci, sumatorias y progresiones armónicas desde los patrones del entorno.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Laboratorio matemático: GeoGebra, Malmath y ajedrez IV
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Laboratorio matemático: GeoGebra, Malmath y ajedrez IV';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Laboratorio matemático: GeoGebra, Malmath y ajedrez IV',
      'GeoGebra y el graficador Malmath: gráficas de ecuaciones y de matemática financiera. Taller de pensamiento lógico: ajedrez IV (problemas de combinaciones), sudoku y cubo Rubik.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Graficamos en GeoGebra o Malmath el crecimiento de un ahorro a interés simple y compuesto y comparamos las curvas. Luego rotamos por estaciones de ajedrez (combinaciones), sudoku y cubo Rubik cronometrado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos el uso de GEOGEBRA y MALMATH para GRAFICAR ecuaciones y modelos FINANCIEROS, y las estrategias de COMBINACIÓN en ajedrez (ataques dobles, clavadas), junto con los algoritmos básicos del CUBO RUBIK. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos presentamos una gráfica comparativa de dos opciones financieras reales hecha en la app, y un reto lógico preparado (combinación de ajedrez o patrón del cubo) con su solución explicada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí con las apps matemáticas? ¿Cómo lo aprendí: explorando o compitiendo? ¿Para qué sirve ver las finanzas en una gráfica? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra perseverancia y juego limpio en los retos de razonamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Reconoce las herramientas de graficación y las estrategias de combinación en el ajedrez.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Grafica modelos financieros en apps y resuelve retos de ajedrez, sudoku y cubo Rubik.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las apps que piensan con nosotros.',
      'GeoGebra y Malmath para graficar finanzas y ecuaciones, con ajedrez IV y cubo Rubik.',
      'ludica',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
