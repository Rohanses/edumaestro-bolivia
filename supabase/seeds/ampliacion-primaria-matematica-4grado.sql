-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Matemática · 4° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Polígonos: triángulos, cuadriláteros y paralelogramos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='Polígonos: triángulos, cuadriláteros y paralelogramos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','4°',1,
      'Polígonos: triángulos, cuadriláteros y paralelogramos',
      'Los polígonos: definición, elementos y clasificación. Triángulos: clasificación y perímetro. Cuadriláteros y paralelogramos: clasificación y perímetro, identificados en el entorno natural y arquitectónico.',
      3, 7, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Armamos figuras con palitos y plastilina: con tres palitos, con cuatro iguales, con cuatro desiguales. Buscamos esas figuras en techos, ventanas, canchas y tejidos de nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos los POLÍGONOS con sus ELEMENTOS (lados, vértices, ángulos), la clasificación de TRIÁNGULOS (por lados y ángulos), los CUADRILÁTEROS y los PARALELOGRAMOS, y el cálculo de su PERÍMETRO. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Cada estudiante construye un geoplano casero (tabla con clavos o cartón con chinches) y forma cinco polígonos clasificados, calculando el perímetro de dos figuras reales del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los polígonos? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Valora las formas geométricas de la arquitectura de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Clasifica triángulos, cuadriláteros y paralelogramos por sus propiedades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye polígonos y calcula perímetros de figuras reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La familia de las figuras de lados rectos.',
      'Triángulos, cuadriláteros y paralelogramos clasificados y medidos en el entorno.',
      'investigativa',7,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Prismas, pirámides y cuerpos redondos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='Prismas, pirámides y cuerpos redondos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','4°',1,
      'Prismas, pirámides y cuerpos redondos',
      'Los cuerpos geométricos: prismas y pirámides, el paralelepípedo y los cuerpos redondos (esfera, cilindro, cono). Elementos, comparación y construcción con material del entorno.',
      4, 7, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Clasificamos objetos reales: la caja de leche, el dado, la pelota, el embudo, la lata. ¿Cuáles ruedan y cuáles no?, ¿cuáles tienen puntas y cuáles caras planas? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos los CUERPOS GEOMÉTRICOS: los PRISMAS y el PARALELEPÍPEDO (como las cajas), las PIRÁMIDES (con punta), y los CUERPOS REDONDOS: ESFERA, CILINDRO y CONO, con sus caras, aristas y vértices. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','En equipos construimos la ciudad geométrica: cada estudiante arma un cuerpo con plantillas de cartulina (caja, pirámide, cilindro) y juntos montamos una maqueta rotulada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los cuerpos geométricos? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Colabora con creatividad en las construcciones del equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Distingue prismas, pirámides y cuerpos redondos con sus elementos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye cuerpos geométricos y los identifica en objetos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las figuras que ocupan espacio.',
      'Prismas, pirámides, cilindros y esferas construidos y descubiertos en los objetos.',
      'creativa',7,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Números romanos hasta el mil
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Números romanos hasta el mil';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','4°',2,
      'Números romanos hasta el mil',
      'Los números romanos hasta el mil (M): símbolos, reglas de escritura y su uso. Lectura de siglos, capítulos, fechas de monumentos y tomos con números romanos.',
      3, 7, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Desciframos misterios reales: ¿qué año dice la placa del monumento?, ¿qué siglo es el XXI?, ¿qué capítulo es el XLVII? Competimos por equipos traduciendo números romanos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos los SÍMBOLOS I, V, X, L, C, D y M con las REGLAS de escritura: cuáles se repiten, cuándo se suma (VI) y cuándo se resta (IV, XC, CM), leyendo y escribiendo hasta el MIL. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Cada estudiante elabora la línea de tiempo de su vida y su familia con los años en números romanos, y crea cinco acertijos romanos para el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los números romanos hasta el mil? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Muestra interés por los sistemas de numeración de la historia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Aplica las reglas de suma y resta de los símbolos romanos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Lee y escribe números romanos hasta el M en fechas y siglos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del I al M: leemos como los romanos.',
      'Las reglas completas de los números romanos aplicadas a siglos y fechas.',
      'ludica',7,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Equivalencias y conversiones de medidas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Equivalencias y conversiones de medidas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','4°',2,
      'Equivalencias y conversiones de medidas',
      'Equivalencias y conversiones entre unidades de longitud, masa-peso, capacidad y tiempo. Medidas no convencionales de la comunidad y de las NyPIOs con sus equivalencias. Conversión de medidas monetarias.',
      4, 7, 'Educación productiva', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos el problema del carpintero: necesita 2 metros y medio de madera pero la tienda vende en centímetros. ¿Cuánto pide? Recolectamos equivalencias del mercado: la arroba, la libra, el quintal. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos las EQUIVALENCIAS (1 m = 100 cm, 1 kg = 1.000 g, 1 h = 60 min) y las CONVERSIONES: multiplicar para pasar a unidades pequeñas y dividir para pasar a grandes, incluyendo las medidas de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','En equipos elaboramos el tarifario del mercadito escolar con precios y cantidades convertidas (medio kilo, cuarto litro, 90 minutos) y resolvemos las compras de otros equipos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las conversiones de medidas? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Actúa con honestidad en los cálculos de compras y ventas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Domina las equivalencias entre unidades de cada magnitud.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Convierte medidas en problemas reales del comercio y el trabajo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Traductores de medidas.',
      'Convertir metros a centímetros, kilos a gramos y horas a minutos con problemas reales.',
      'productiva',7,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Fracciones equivalentes y operaciones homogéneas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Fracciones equivalentes y operaciones homogéneas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','4°',3,
      'Fracciones equivalentes y operaciones homogéneas',
      'Clasificación de fracciones: propias, impropias, mixtas y aparentes. Fracciones equivalentes: amplificación y reducción. Adición, sustracción, multiplicación y división de fracciones homogéneas con problemas.',
      3, 7, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Comparamos con tiras de papel: ¿es lo mismo 1/2 que 2/4 y que 4/8? Doblamos, superponemos y descubrimos fracciones gemelas que se visten distinto pero valen igual. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos la CLASIFICACIÓN (propias, impropias, MIXTAS, aparentes), las FRACCIONES EQUIVALENTES con la AMPLIFICACIÓN y REDUCCIÓN, y las OPERACIONES con fracciones HOMOGÉNEAS: sumar y restar numeradores dejando el denominador. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Cada estudiante construye el muro de fracciones (tiras de 1/2, 1/3, 1/4, 1/8) y resuelve con él cuatro problemas reales de recetas y reparto de terrenos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las fracciones equivalentes? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Valora la equivalencia como forma de justicia en los repartos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Reconoce fracciones equivalentes y clasifica los tipos de fracciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Opera fracciones homogéneas y verifica equivalencias con material.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Fracciones que valen lo mismo.',
      'Equivalencia de fracciones y las cuatro operaciones con denominadores iguales.',
      'investigativa',7,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El gráfico circular y el gráfico de líneas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='El gráfico circular y el gráfico de líneas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','4°',3,
      'El gráfico circular y el gráfico de líneas',
      'Lectura e interpretación de gráficos: columnas y barras, el gráfico circular o torta, y el gráfico de líneas y puntos. Elección del gráfico adecuado para cada tipo de dato.',
      4, 7, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Analizamos gráficos de un periódico o libro: una torta que muestra cómo se reparte algo y una línea que muestra cómo cambió el precio del pan. ¿Qué cuenta cada dibujo? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos el GRÁFICO CIRCULAR o TORTA (muestra cómo se reparte un total en partes) y el GRÁFICO DE LÍNEAS (muestra cambios en el tiempo), y cuándo conviene usar cada uno frente a las barras. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','En equipos encuestamos al curso, repartimos la torta de resultados pintando sus porciones, y graficamos en líneas un dato de la semana, presentando qué cuenta cada gráfico. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los gráficos circular y de líneas? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Interpreta los datos con mirada crítica y honesta.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Elige el gráfico adecuado según lo que se quiere mostrar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Construye e interpreta gráficos circulares y de líneas con datos propios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La torta que reparte los datos.',
      'El gráfico circular y el de líneas: leerlos, construirlos y elegir el adecuado.',
      'investigativa',7,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
