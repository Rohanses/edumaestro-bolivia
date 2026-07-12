-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 4° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Matemática, 4° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Ecuaciones lineales, fraccionarias y literales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='Ecuaciones lineales, fraccionarias y literales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'Ecuaciones lineales, fraccionarias y literales',
      'Aborda la resolución de ecuaciones de primer grado enteras, fraccionarias y literales mediante transposición de términos y mínimo común múltiplo. Consolida el despeje de incógnitas y de fórmulas como base del trabajo algebraico del año.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de cuentas familiares que dependen de un dato oculto (cuotas iguales de un préstamo, litros de un turril repartidos, medio jornal más un bono), y las planteamos como igualdades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ECUACIÓN DE PRIMER GRADO: transposición de términos, reducción de semejantes, ecuaciones fraccionarias con mínimo común múltiplo y despeje de fórmulas literales, para hallar el valor de la incógnita. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un fichero de problemas del hogar con su ecuación, solución y verificación, y lo intercambiamos con otro equipo para resolver y corregir ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las ecuaciones de primer grado? ¿Cómo lo aprendí al despejar y verificar? ¿Para qué me sirve en mi comunidad al calcular cuotas y repartos? ¿Qué dificultades tuve con las fracciones? Cerramos afirmando que despejar revela el dato oculto de toda cuenta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra orden y perseverancia al despejar y verificar cada ecuación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la transposición de términos y la resolución de ecuaciones fraccionarias y literales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve y verifica ecuaciones lineales, fraccionarias y literales con precisión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Detrás de cada cuenta familiar se esconde una incógnita.',
      'Despejamos incógnitas de cuentas reales con ecuaciones de primer grado.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Matrices y determinantes en la resolución de sistemas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='Matrices y determinantes en la resolución de sistemas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'Matrices y determinantes en la resolución de sistemas',
      'Presenta las matrices como arreglos de datos y el determinante de orden dos y tres para resolver sistemas por la regla de Cramer. Amplía los métodos de resolución de sistemas más allá de la sustitución y la reducción.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Organizamos en una tabla los datos de un almacén de barrio (productos en filas, precios y cantidades en columnas), y descubrimos que ese arreglo rectangular ordenado es una matriz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','MATRICES Y DETERMINANTES: matriz de coeficientes, determinante de orden dos y tres, regla de Sarrus y método de Cramer, para resolver sistemas de ecuaciones de forma ordenada y segura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en grupos un sistema de precios de una compra real por el método de Cramer, y armamos un afiche que compara este método con la reducción para consulta del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre matrices y determinantes? ¿Cómo lo aprendí al organizar datos y aplicar Cramer? ¿Para qué me sirve en mi comunidad al resolver sistemas de precios? ¿Qué dificultades tuve con Sarrus? Concluimos que ordenar en matrices simplifica los sistemas grandes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el orden y la sistematicidad que aportan las matrices al cálculo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las matrices, el determinante y el método de Cramer para sistemas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula determinantes de orden dos y tres y resuelve sistemas por Cramer.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El almacén ordenado en filas y columnas resuelve sistemas.',
      'Resolvemos sistemas de ecuaciones con matrices, determinantes y Cramer.',
      'integrada',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La ecuación de segundo grado y el discriminante
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='La ecuación de segundo grado y el discriminante';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'La ecuación de segundo grado y el discriminante',
      'Desarrolla la resolución de ecuaciones de segundo grado completas e incompletas por factorización y fórmula general, e interpreta el discriminante. Modela con ellas problemas de áreas y trayectorias del entorno.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos del reto de cercar un jardín rectangular de área conocida cuyo largo es el triple del ancho (80 m² en la unidad educativa), y llegamos a una ecuación con la incógnita al cuadrado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ECUACIÓN DE SEGUNDO GRADO: forma general ax²+bx+c=0, resolución por factorización y fórmula general, y discriminante que anticipa raíces reales o complejas, para hallar valores desconocidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un tríptico de tres problemas de áreas y trayectorias resueltos por factorización y por fórmula general, y lo exponemos comparando ambos caminos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las ecuaciones de segundo grado? ¿Cómo lo aprendí al plantear áreas y despejar? ¿Para qué me sirve en mi comunidad al diseñar terrenos y jardines? ¿Qué dificultades tuve con la fórmula general? Sintetizamos que el discriminante anuncia cómo serán las raíces. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra rigor y curiosidad al resolver ecuaciones cuadráticas de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la fórmula general, la factorización y el papel del discriminante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve ecuaciones de segundo grado por factorización y fórmula general.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El jardín cuadra cuando aparece la incógnita al cuadrado.',
      'Resolvemos ecuaciones cuadráticas por factorización y fórmula general.',
      'productiva',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Naturaleza de las raíces y relaciones de Vieta
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='Naturaleza de las raíces y relaciones de Vieta';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'Naturaleza de las raíces y relaciones de Vieta',
      'Estudia el discriminante para clasificar las raíces reales o complejas y las relaciones de Vieta entre raíces y coeficientes. Permite analizar y construir ecuaciones de segundo grado sin resolverlas por completo.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a adivinar dos números conociendo solo su suma y su producto (dos cuotas que suman Bs 50 y multiplican 600), y descubrimos que juntos esconden una ecuación cuadrática. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','RELACIONES ENTRE RAÍCES Y COEFICIENTES: discriminante y clases de raíces, suma de raíces −b/a y producto c/a de Vieta, para analizar y reconstruir ecuaciones sin resolverlas por completo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un juego de cartas donde una carta da la suma y el producto y su pareja da la ecuación, y lo ponemos a jugar y verificar con todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la naturaleza de las raíces? ¿Cómo lo aprendí al adivinar con suma y producto? ¿Para qué me sirve en mi comunidad al analizar cantidades relacionadas? ¿Qué dificultades tuve con el discriminante? Concluimos que suma y producto reconstruyen la ecuación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con ingenio y honestidad en los juegos de predicción de raíces.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el discriminante y las relaciones de Vieta entre raíces y coeficientes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Determina la clase de raíces y forma ecuaciones a partir de su suma y producto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Suma y producto delatan las raíces sin resolver la ecuación.',
      'Analizamos y reconstruimos ecuaciones cuadráticas con las fórmulas de Vieta.',
      'ludica',6,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Sistemas de ecuaciones de segundo grado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='Sistemas de ecuaciones de segundo grado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'Sistemas de ecuaciones de segundo grado',
      'Aborda la resolución de sistemas formados por una ecuación lineal y una cuadrática mediante sustitución e igualación. Interpreta sus soluciones como los puntos de intersección de dos trayectorias.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos observando en un partido del barrio que un pase directo dibuja una recta y un tiro libre una parábola (y=−4,9x²+50x), y buscamos dónde se cruzan ambas trayectorias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','SISTEMAS DE SEGUNDO GRADO: combinación de una ecuación lineal y una cuadrática o de dos cuadráticas, resolución por sustitución e igualación, para hallar los puntos de intersección. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en grupos un sistema recta-parábola que modela una jugada y ubicamos gráficamente sus soluciones, presentando el punto de encuentro de las dos trayectorias al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los sistemas de segundo grado? ¿Cómo lo aprendí al cruzar recta y parábola? ¿Para qué me sirve en mi comunidad al modelar trayectorias y encuentros? ¿Qué dificultades tuve al sustituir? Sintetizamos que resolver el sistema halla dónde se cortan dos curvas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Colabora con creatividad al modelar situaciones deportivas de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la resolución de sistemas con ecuaciones lineales y cuadráticas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve por sustitución sistemas de segundo grado e interpreta sus soluciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dónde se cruzan el pase recto y el tiro libre curvo.',
      'Resolvemos sistemas de una recta y una parábola por sustitución.',
      'creativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La función cuadrática y la parábola
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=1
      AND titulo='La función cuadrática y la parábola';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',1,
      'La función cuadrática y la parábola',
      'Introduce la función cuadrática y su gráfica, la parábola, con sus elementos: concavidad, vértice, eje de simetría, raíces e intersecciones. Permite describir y representar fenómenos de forma parabólica del entorno.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos formas parabólicas del entorno (el chorro de una pileta de plaza, una antena satelital, el arco de una portería), y registramos cómo suben y bajan sus alturas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','FUNCIÓN CUADRÁTICA f(x)=ax²+bx+c: concavidad según el signo de a, vértice, eje de simetría, ceros o raíces e intersección con los ejes, para describir y graficar parábolas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Graficamos en grupos con GeoGebra una parábola que modela un chorro o un salto, marcamos su vértice y sus raíces, y exponemos qué significa cada elemento en la situación real. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la función cuadrática? ¿Cómo lo aprendí al graficar y ubicar el vértice? ¿Para qué me sirve en mi comunidad al describir chorros y arcos? ¿Qué dificultades tuve con el eje de simetría? Concluimos que el vértice marca el punto máximo o mínimo de la parábola. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia la presencia de las parábolas en objetos y construcciones locales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende los elementos de la función cuadrática: vértice, eje, concavidad y raíces.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Grafica funciones cuadráticas identificando vértice, eje de simetría y ceros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El chorro de la pileta dibuja una parábola perfecta.',
      'Graficamos funciones cuadráticas y ubicamos vértice, eje y raíces.',
      'integrada',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Desigualdades e inecuaciones lineales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Desigualdades e inecuaciones lineales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Desigualdades e inecuaciones lineales',
      'Aborda las desigualdades y la resolución de inecuaciones de primer grado con sus propiedades, incluido el cambio de sentido al multiplicar por un negativo. Aplica el intervalo solución a metas de ganancia de emprendimientos.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de un emprendimiento de helados de zanahoria con ingreso 20x y costo 2000+15x, y buscamos cuántas unidades vender para que la ganancia sea al menos Bs 2400. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','INECUACIÓN LINEAL: propiedades de las desigualdades, transposición y cambio de sentido al multiplicar por un número negativo, con solución expresada como intervalo, para acotar cantidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas el modelo de ganancia de un emprendimiento real, resolvemos la inecuación que asegura la meta y presentamos el intervalo de unidades a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las inecuaciones lineales? ¿Cómo lo aprendí al modelar la ganancia? ¿Para qué me sirve en mi comunidad al planificar un emprendimiento? ¿Qué dificultades tuve con el cambio de signo? Cerramos afirmando que una inecuación fija el rango que cumple una meta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume con responsabilidad la planificación matemática de un emprendimiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las propiedades de las desigualdades y la resolución de inecuaciones lineales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve inecuaciones lineales y expresa su solución como intervalo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'¿Cuántos helados vender para no perder?',
      'Resolvemos inecuaciones lineales para asegurar la ganancia de un emprendimiento.',
      'productiva',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Inecuaciones cuadráticas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Inecuaciones cuadráticas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Inecuaciones cuadráticas',
      'Desarrolla la resolución de inecuaciones cuadráticas mediante factorización, puntos críticos y análisis de signos por intervalos. Aplica el conjunto solución a rangos de precios y cantidades convenientes en la producción.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de una producción de queques para la feria donde la ganancia solo es positiva en cierto rango de precios (un modelo como −x²+40x−300>0), e investigamos entre qué valores conviene vender. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','INECUACIÓN CUADRÁTICA: factorización del trinomio, puntos críticos o raíces, análisis de signos por intervalos y discriminante, para hallar el conjunto solución que satisface la desigualdad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en grupos una inecuación cuadrática de precios y representamos su solución en la recta real, y elaboramos un cartel con el intervalo recomendado para la venta. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las inecuaciones cuadráticas? ¿Cómo lo aprendí al analizar signos por intervalos? ¿Para qué me sirve en mi comunidad al fijar precios convenientes? ¿Qué dificultades tuve con los puntos críticos? Sintetizamos que el análisis de signos revela el intervalo solución. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra perseverancia y método al analizar los signos por intervalos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la resolución de inecuaciones cuadráticas por factorización y análisis de signos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve inecuaciones cuadráticas y expresa la solución en intervalos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Entre qué precios el negocio deja ganancia.',
      'Resolvemos inecuaciones cuadráticas analizando signos por intervalos.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sistemas de inecuaciones lineales con dos variables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Sistemas de inecuaciones lineales con dos variables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Sistemas de inecuaciones lineales con dos variables',
      'Trabaja la resolución gráfica de sistemas de inecuaciones lineales con dos variables como intersección de semiplanos. Introduce la región factible aplicada al uso de recursos limitados en la producción.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de una panadería que hornea dos productos con harina y azúcar limitadas, y sombreamos en el plano las combinaciones posibles que respetan a la vez ambas restricciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','SISTEMAS DE INECUACIONES LINEALES: representación de cada inecuación como semiplano, intersección de regiones y región factible, para determinar las soluciones comunes en el plano cartesiano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Graficamos en grupos la región factible de una producción con dos restricciones reales, y elaboramos un afiche que muestra el área de combinaciones posibles para la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los sistemas de inecuaciones? ¿Cómo lo aprendí al sombrear semiplanos? ¿Para qué me sirve en mi comunidad al repartir recursos limitados? ¿Qué dificultades tuve al graficar rectas? Concluimos que la región factible reúne todas las soluciones posibles. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el uso de la matemática para aprovechar recursos limitados.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la región factible como intersección de semiplanos solución.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Grafica sistemas de inecuaciones lineales y determina la región factible.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La zona donde todas las condiciones se cumplen a la vez.',
      'Graficamos sistemas de inecuaciones y hallamos la región factible.',
      'integrada',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Modelización y optimización con la función cuadrática
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Modelización y optimización con la función cuadrática';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Modelización y optimización con la función cuadrática',
      'Aplica la función cuadrática a la modelización de problemas de máximo y mínimo, interpretando el vértice como valor óptimo. Cierra el estudio de lo cuadrático con decisiones productivas del entorno.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Nos preguntamos cómo cercar el corral rectangular más amplio con una cantidad fija de alambre, o qué precio deja el mayor ingreso, y expresamos la cantidad a maximizar como una cuadrática. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','OPTIMIZACIÓN CON FUNCIÓN CUADRÁTICA: modelo f(x)=ax²+bx+c, vértice como valor máximo o mínimo y su interpretación en el contexto, para decidir la mejor cantidad, precio o medida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en grupos un problema real de máximo o mínimo hallando el vértice con GeoGebra, y presentamos a la comunidad la medida o el precio óptimo con su justificación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la optimización cuadrática? ¿Cómo lo aprendí al hallar el vértice? ¿Para qué me sirve en mi comunidad al maximizar áreas o ingresos? ¿Qué dificultades tuve al interpretar el vértice? Sintetizamos que el vértice indica la mejor decisión posible. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra iniciativa al buscar la mejor solución para problemas productivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el vértice de la parábola como valor óptimo de un modelo cuadrático.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Modela y optimiza situaciones reales hallando el máximo o mínimo cuadrático.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El corral más grande con el mismo alambre.',
      'Optimizamos áreas e ingresos hallando el vértice de una parábola.',
      'creativa',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Ecuaciones exponenciales y su resolución
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Ecuaciones exponenciales y su resolución';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Ecuaciones exponenciales y su resolución',
      'Desarrolla la resolución de ecuaciones con la incógnita en el exponente por igualación de bases y por logaritmos. Aplica el procedimiento a modelos de crecimiento y decaimiento acelerado del entorno.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a duplicar: un rumor que cada hora se cuenta a dos personas, o un virus que copia doce archivos por segundo, y anotamos cómo la cantidad crece como potencia del tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ECUACIÓN EXPONENCIAL: incógnita en el exponente, igualación de bases y uso del logaritmo para despejar, con las leyes de potencias, para resolver modelos de crecimiento y decaimiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en parejas una ecuación exponencial que predice cuándo se satura una memoria o se duplica un ahorro, y compartimos la tabla y el resultado con todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las ecuaciones exponenciales? ¿Cómo lo aprendí al modelar la duplicación? ¿Para qué me sirve en mi comunidad al prever crecimientos rápidos? ¿Qué dificultades tuve al igualar bases? Cerramos afirmando que el exponente guarda el tiempo del crecimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con entusiasmo y honestidad en los juegos de crecimiento exponencial.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la resolución de ecuaciones exponenciales por bases iguales y logaritmos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve ecuaciones exponenciales aplicando leyes de potencias y logaritmos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El rumor que en pocas horas llega a todo el barrio.',
      'Resolvemos ecuaciones exponenciales que modelan crecimientos rápidos.',
      'ludica',6,'tecnologicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Ecuaciones logarítmicas y escalas del entorno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=2
      AND titulo='Ecuaciones logarítmicas y escalas del entorno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',2,
      'Ecuaciones logarítmicas y escalas del entorno',
      'Aborda la resolución de ecuaciones logarítmicas mediante las propiedades del logaritmo y su paso a la forma exponencial. Interpreta y aplica escalas logarítmicas como la magnitud sísmica y los decibeles.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de escalas que comprimen números enormes (la magnitud Richter de un sismo, los decibeles del ruido de la plaza, el pH), y descubrimos que detrás de ellas trabaja el logaritmo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ECUACIÓN LOGARÍTMICA: definición de logaritmo, propiedades del producto, cociente y potencia, y paso a la forma exponencial para despejar, para resolver y aplicar escalas logarítmicas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en grupos ecuaciones logarítmicas de una escala real y elaboramos una infografía que explica a la comunidad qué significa cada grado de la escala Richter o de decibeles. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las ecuaciones logarítmicas? ¿Cómo lo aprendí al usar propiedades y escalas? ¿Para qué me sirve en mi comunidad al interpretar sismos y ruido? ¿Qué dificultades tuve con las propiedades? Concluimos que el logaritmo ordena en pocos grados números inmensos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el aporte de los logaritmos para comprender fenómenos de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la definición y las propiedades del logaritmo para resolver ecuaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve ecuaciones logarítmicas aplicando propiedades y la forma exponencial.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los sismos y el ruido hablan en escala logarítmica.',
      'Resolvemos ecuaciones logarítmicas e interpretamos escalas reales.',
      'cultural',6,'mixto','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Operaciones con números complejos en forma binómica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Operaciones con números complejos en forma binómica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Operaciones con números complejos en forma binómica',
      'Desarrolla las operaciones con números complejos en forma binómica: suma, resta, multiplicación con i²=−1, conjugado y división. Consolida el cálculo en el conjunto de los complejos iniciado con su definición.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de cantidades con dos componentes que se combinan (desplazamientos este-norte en un plano del pueblo, partes real e imaginaria de una señal), y las sumamos y restamos por separado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','OPERACIONES CON COMPLEJOS EN FORMA BINÓMICA: suma y resta de partes reales e imaginarias, multiplicación con i²=−1, conjugado y división racionalizando por el conjugado, para operar en el conjunto C. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en parejas un circuito de operaciones combinadas con números complejos y lo verificamos con el conjugado, y armamos un mural de reglas operativas para consulta del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las operaciones con complejos? ¿Cómo lo aprendí al operar parte real e imaginaria? ¿Para qué me sirve en mi comunidad al describir señales y planos? ¿Qué dificultades tuve con la división? Cerramos afirmando que el conjugado permite dividir números complejos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Trabaja con orden y precisión al operar en el conjunto de los complejos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la suma, el producto, el conjugado y la división de números complejos binómicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Opera números complejos en forma binómica y divide usando el conjugado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Sumar por un lado la parte real y por otro la imaginaria.',
      'Operamos números complejos en forma binómica, incluida la división por el conjugado.',
      'integrada',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Forma polar de los complejos y teorema de De Moivre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Forma polar de los complejos y teorema de De Moivre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Forma polar de los complejos y teorema de De Moivre',
      'Presenta la representación polar y trigonométrica de los números complejos con su módulo y argumento, y el teorema de De Moivre para potencias. Amplía el cálculo con complejos hacia giros y potencias.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Representamos un número complejo como un vector en el plano (módulo y ángulo de inclinación de z=3+2i) y observamos que girar y estirar el vector equivale a multiplicar complejos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','FORMA POLAR DE UN COMPLEJO: módulo y argumento, paso entre forma binómica y polar, producto y cociente con ángulos, y teorema de De Moivre para potencias, para operar giros y potencias con rapidez. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Calculamos en grupos con GeoGebra potencias de un complejo por De Moivre y las comparamos con el desarrollo binómico, exponiendo cómo el ángulo se multiplica en cada potencia. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la forma polar y De Moivre? ¿Cómo lo aprendí al medir módulo y argumento? ¿Para qué me sirve en mi comunidad al modelar giros y ondas? ¿Qué dificultades tuve con el argumento? Sintetizamos que la forma polar convierte potencias en multiplicaciones de ángulos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra curiosidad e ingenio al explorar la representación polar de los complejos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el módulo, el argumento y el teorema de De Moivre para potencias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Convierte complejos a forma polar y calcula potencias con De Moivre.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un número complejo también es un vector que gira.',
      'Pasamos complejos a forma polar y calculamos potencias con De Moivre.',
      'investigativa',6,'tecnologicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Los números complejos y la impedancia eléctrica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Los números complejos y la impedancia eléctrica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Los números complejos y la impedancia eléctrica',
      'Aplica los números complejos al cálculo de impedancias en circuitos de corriente alterna, en serie y en paralelo. Vincula el álgebra de los complejos con la tecnología eléctrica cotidiana.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de una instalación eléctrica con elementos que se oponen al paso de la corriente alterna (resistencias y bobinas de un motor), y expresamos cada impedancia como un número complejo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','COMPLEJOS EN LA ELECTRICIDAD: la impedancia como número complejo, suma de impedancias en serie y combinación en paralelo, y cálculo de su módulo, para analizar circuitos de corriente alterna. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Calculamos en grupos la impedancia total de un circuito con datos reales y su módulo, y elaboramos un informe técnico sencillo que socializamos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los complejos en la electricidad? ¿Cómo lo aprendí al sumar impedancias? ¿Para qué me sirve en mi comunidad al entender instalaciones eléctricas? ¿Qué dificultades tuve con el módulo? Concluimos que los complejos modelan la oposición al paso de la corriente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la utilidad de los complejos en la tecnología eléctrica de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la impedancia como número complejo y su combinación en circuitos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula impedancias totales y su módulo aplicando operaciones con complejos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La corriente alterna se explica con números complejos.',
      'Aplicamos operaciones con complejos al cálculo de impedancias eléctricas.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Progresiones aritméticas e interpolación de medios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Progresiones aritméticas e interpolación de medios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Progresiones aritméticas e interpolación de medios',
      'Estudia la progresión aritmética con su diferencia común, término general, suma de términos e interpolación de medios aritméticos. Modela situaciones de crecimiento de aumento constante del entorno.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de situaciones que crecen de a poco constante (leer tres páginas más cada día, ahorrar Bs 5 más por semana, hileras de adobes que suben de a dos), y buscamos el patrón que las gobierna. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PROGRESIÓN ARITMÉTICA: diferencia común, término general aₙ=a₁+(n−1)d, suma de n términos e interpolación de medios aritméticos, para describir crecimientos de aumento constante. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un problema real de ahorro o construcción con su término general y su suma, e interpolamos medios entre dos datos, socializándolo en un desafío de curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las progresiones aritméticas? ¿Cómo lo aprendí al buscar la diferencia común? ¿Para qué me sirve en mi comunidad al planificar ahorros y obras? ¿Qué dificultades tuve al interpolar medios? Cerramos afirmando que la diferencia constante ordena todo el crecimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con orden y cooperación en los desafíos de progresiones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la diferencia común, el término general y la suma de una progresión aritmética.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula términos, sumas e interpola medios en progresiones aritméticas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada semana ahorro un poco más, siempre lo mismo.',
      'Modelamos crecimientos de aumento constante con progresiones aritméticas.',
      'ludica',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Progresiones geométricas y su término general
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Progresiones geométricas y su término general';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Progresiones geométricas y su término general',
      'Desarrolla la progresión geométrica con su razón común, término general, suma de términos e interpolación de medios geométricos. Modela crecimientos y decrecimientos multiplicativos del entorno.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de cantidades que se multiplican por un mismo factor (granos que se duplican casilla por casilla en un tablero, rebotes de una pelota que baja a la mitad), y hallamos la razón. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PROGRESIÓN GEOMÉTRICA: razón común, término general aₙ=a₁·rⁿ⁻¹, suma de n términos e interpolación de medios geométricos, para describir crecimientos y decrecimientos multiplicativos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en grupos un problema de duplicación o de rebotes con su término general y su suma, y representamos gráficamente el crecimiento para exponerlo ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las progresiones geométricas? ¿Cómo lo aprendí al hallar la razón? ¿Para qué me sirve en mi comunidad al prever multiplicaciones y desgastes? ¿Qué dificultades tuve con las potencias? Sintetizamos que multiplicar por la razón gobierna este crecimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra creatividad al modelar crecimientos multiplicativos de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la razón, el término general y la suma de una progresión geométrica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula términos y sumas de progresiones geométricas e interpola medios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los granos que se duplican en cada casilla del tablero.',
      'Modelamos crecimientos multiplicativos con progresiones geométricas.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Progresiones geométricas en el crecimiento y las finanzas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='4°' AND trimestre=3
      AND titulo='Progresiones geométricas en el crecimiento y las finanzas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','4°',3,
      'Progresiones geométricas en el crecimiento y las finanzas',
      'Aplica la progresión geométrica a la proyección de ahorros, poblaciones y producción con crecimiento porcentual constante. Cierra el año articulando las progresiones con la previsión económica comunitaria.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos crecimientos que se acumulan multiplicándose (un ahorro en una cooperativa que gana el mismo porcentaje cada año, la población de un municipio que sube a ritmo constante), y los modelamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PROGRESIÓN GEOMÉTRICA APLICADA: modelo de crecimiento porcentual constante, término general como proyección a futuro y suma acumulada, para estimar ahorros, poblaciones y producción. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Proyectamos en grupos con una planilla el valor futuro de un ahorro o de una población a varios años, y presentamos a la comunidad una tabla y un gráfico del crecimiento estimado. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las progresiones geométricas aplicadas? ¿Cómo lo aprendí al proyectar a futuro? ¿Para qué me sirve en mi comunidad al planificar ahorros y crecimiento? ¿Qué dificultades tuve con el porcentaje? Concluimos que el crecimiento porcentual constante es una progresión geométrica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la previsión matemática para el bienestar económico de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el crecimiento porcentual constante como progresión geométrica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Proyecta ahorros y poblaciones a futuro con progresiones geométricas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El ahorro que crece el mismo porcentaje año tras año.',
      'Proyectamos ahorros y poblaciones con progresiones geométricas.',
      'cultural',6,'tecnologicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
