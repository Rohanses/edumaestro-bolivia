-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 1° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Matemática, 1° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Suma y resta de números enteros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Suma y resta de números enteros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'Suma y resta de números enteros',
      'Aborda la adición y sustracción de enteros con la ley de signos aditiva y el uso de la recta numérica. Sirve para operar deudas, saldos, temperaturas y niveles bajo o sobre un punto de referencia.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Registramos las temperaturas mínimas y máximas de ciudades bolivianas (Uyuni −8°, Trinidad +32°), y calculamos su variación diaria sumando y restando sobre la recta numérica. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la ADICIÓN Y SUSTRACCIÓN DE ENTEROS: signos iguales se suman conservando el signo, signos distintos se restan tomando el del mayor, para operar saldos y niveles con certeza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un tablero de saldos familiares con tarjetas de ingresos y gastos, y presentamos ante el curso el balance final que obtuvimos operando con enteros. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí sobre sumar y restar enteros? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: operar con enteros nos ayuda a controlar deudas y temperaturas con precisión. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume con honestidad el registro de los ingresos y gastos de su hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la ley de signos en la adición y sustracción de números enteros.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve operaciones y problemas de suma y resta con números enteros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuentas que suben y bajan como el termómetro del altiplano.',
      'Sumamos y restamos enteros a partir de temperaturas, deudas y alturas del contexto boliviano.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Multiplicación, división y operaciones combinadas con enteros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Multiplicación, división y operaciones combinadas con enteros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'Multiplicación, división y operaciones combinadas con enteros',
      'Desarrolla la multiplicación y división de enteros con su ley de signos y la jerarquía de operaciones combinadas con paréntesis. Permite resolver cálculos encadenados que aparecen en problemas reales.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Calculamos el costo total de varias deudas repetidas de una tienda de barrio (5 cuotas de −Bs 30) y repartimos pérdidas entre socios, descubriendo la regla del producto de signos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la MULTIPLICACIÓN Y DIVISIÓN DE ENTEROS: signos iguales dan positivo y distintos dan negativo, y aplicamos la jerarquía (paréntesis, potencias, producto, suma) para resolver combinadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos una calculadora de retos con tarjetas de operaciones combinadas, la intercambiamos con otro grupo y verificamos juntos los resultados obtenidos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de la ley de signos y la jerarquía? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: respetar el orden de las operaciones evita errores en todo cálculo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el trabajo ordenado y la revisión cuidadosa de sus procedimientos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica la ley de signos y la jerarquía en operaciones combinadas con enteros.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve multiplicaciones, divisiones y operaciones combinadas con enteros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El orden manda: cada operación en su turno.',
      'Multiplicamos, dividimos y combinamos enteros respetando la jerarquía de operaciones.',
      'integrada',6,'tecnológicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Cálculo mental y estrategias con números enteros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Cálculo mental y estrategias con números enteros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'Cálculo mental y estrategias con números enteros',
      'Ejercita estrategias de cálculo mental con enteros: descomposición, compensación y agrupamiento de opuestos. Fortalece la agilidad numérica útil en el mercado y en la vida cotidiana.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a dar vueltos en una feria simulada (pago con Bs 50, compra de Bs 37) y sumamos y restamos enteros mentalmente compensando y agrupando opuestos para ganar tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las ESTRATEGIAS DE CÁLCULO MENTAL: descomponer números, compensar sumandos y agrupar opuestos que se anulan, para operar enteros con rapidez y sin lápiz en la vida diaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Organizamos en el curso un torneo de cálculo mental por equipos con tarjetas cronometradas, y registramos en un cartel las estrategias más veloces que descubrimos juntos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué estrategias de cálculo mental aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: calcular mentalmente nos hace más ágiles al comprar y vender. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume con entusiasmo el desafío de superar sus propios tiempos de cálculo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue estrategias de descomposición, compensación y agrupamiento con enteros.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve mentalmente operaciones con enteros aplicando estrategias apropiadas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La mente que calcula rápido como en la feria.',
      'Desarrollamos estrategias de cálculo mental con enteros mediante juegos y desafíos.',
      'ludica',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Operaciones con segmentos y punto medio
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Operaciones con segmentos y punto medio';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'Operaciones con segmentos y punto medio',
      'Trata la medición, suma y resta de segmentos y la determinación del punto medio. Es base para trazar planos, dividir terrenos y ubicar puntos exactos en construcciones.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Medimos con regla los lados de un terreno dibujado a escala y sumamos y restamos segmentos para hallar longitudes faltantes, marcando el punto medio de cada tramo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las OPERACIONES CON SEGMENTOS: adición y sustracción de longitudes y el punto medio que divide al segmento en dos partes iguales, para medir y dividir con exactitud. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas el plano a escala de un huerto escolar, marcamos los puntos medios de sus lados y lo exponemos explicando cómo operamos los segmentos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí sobre operar segmentos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: manejar segmentos y puntos medios nos permite trazar y dividir espacios con justeza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la precisión y el cuidado al medir en tareas de construcción.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la suma, resta y el concepto de punto medio de un segmento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye y opera segmentos determinando su punto medio con regla.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir y partir la recta con precisión de albañil.',
      'Sumamos, restamos y dividimos segmentos hallando su punto medio en situaciones reales.',
      'productiva',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Clasificación de ángulos: complementarios y suplementarios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Clasificación de ángulos: complementarios y suplementarios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'Clasificación de ángulos: complementarios y suplementarios',
      'Clasifica los ángulos según su medida y estudia parejas de ángulos complementarios y suplementarios. Ayuda a analizar inclinaciones en tejados, escaleras y objetos del entorno.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos los ángulos de un tejido aguayo y de un techo a dos aguas, medimos con transportador y buscamos parejas que sumen 90° o 180° en esas formas cotidianas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la CLASIFICACIÓN DE ÁNGULOS: agudo, recto, obtuso y llano, más las parejas complementarias (suman 90°) y suplementarias (suman 180°), para analizar inclinaciones y diseños. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Creamos en grupos un muestrario de ángulos recortados en cartulina inspirado en cenefas andinas, lo clasificamos y señalamos qué parejas son complementarias o suplementarias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí sobre clasificar ángulos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: reconocer ángulos y sus parejas explica la geometría de nuestros tejidos y construcciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Respeta y valora la geometría presente en los diseños de su cultura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue los tipos de ángulos y las parejas complementarias y suplementarias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye y clasifica ángulos midiéndolos con el transportador.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ángulos que se completan como piezas de un tejido.',
      'Clasificamos ángulos y reconocemos parejas complementarias y suplementarias del entorno.',
      'cultural',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Rectas paralelas y perpendiculares en el plano cartesiano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=1
      AND titulo='Rectas paralelas y perpendiculares en el plano cartesiano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',1,
      'Rectas paralelas y perpendiculares en el plano cartesiano',
      'Estudia las rectas paralelas y perpendiculares y su representación en el plano cartesiano. Permite ubicar calles, cuadrículas urbanas y trayectorias mediante pares ordenados.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Ubicamos en un plano cartesiano las esquinas de un barrio con cuadrícula (avenidas y calles) usando pares ordenados, y observamos qué rectas resultan paralelas y cuáles perpendiculares. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las RECTAS PARALELAS Y PERPENDICULARES: las paralelas nunca se cortan y las perpendiculares forman 90°, y las ubicamos con pares ordenados en el plano cartesiano. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Diseñamos en grupos, sobre papel milimetrado o con software, el plano de un mini-barrio con calles paralelas y perpendiculares, y lo presentamos indicando las coordenadas usadas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de rectas paralelas y perpendiculares? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: el plano cartesiano nos permite diseñar y ubicar espacios con orden. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la planificación ordenada del espacio de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica rectas paralelas y perpendiculares y las ubica en el plano cartesiano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye rectas paralelas y perpendiculares representándolas con pares ordenados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Calles que se cruzan y calles que nunca se tocan.',
      'Trazamos rectas paralelas y perpendiculares en el plano cartesiano con pares ordenados.',
      'creativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Suma y resta de fracciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Suma y resta de fracciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Suma y resta de fracciones',
      'Aborda la adición y sustracción de fracciones con igual y distinto denominador usando el mínimo común denominador. Sirve para combinar partes de recetas, terrenos y materiales.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Repartimos una marraqueta y una humita en partes iguales (1/2, 1/3, 1/4) y combinamos las porciones que sobran, buscando un denominador común para sumarlas y restarlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la ADICIÓN Y SUSTRACCIÓN DE FRACCIONES: con igual denominador operamos los numeradores, y con distinto hallamos el mínimo común denominador, para combinar partes de un entero. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas una receta comunitaria (api con pastel) expresando cantidades en fracciones, y sumamos y restamos los ingredientes para ajustar las porciones del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de sumar y restar fracciones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: operar fracciones nos ayuda a repartir y combinar cantidades con justicia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el reparto equitativo de los recursos entre compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el uso del mínimo común denominador para sumar y restar fracciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve sumas y restas de fracciones con igual y distinto denominador.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Juntar y quitar pedazos de un mismo entero.',
      'Sumamos y restamos fracciones con común denominador en situaciones cotidianas.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Multiplicación y división de fracciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Multiplicación y división de fracciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Multiplicación y división de fracciones',
      'Desarrolla la multiplicación y división de fracciones y el cálculo de fracción de una cantidad. Permite escalar recetas, calcular rendimientos y repartir producción agrícola.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Calculamos cuánto rinde 3/4 de una carga de papa vendida en bolsas de 1/8, multiplicando y dividiendo fracciones para saber cuántas bolsas obtenemos y a cuánto sale cada una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la MULTIPLICACIÓN Y DIVISIÓN DE FRACCIONES: multiplicamos numeradores y denominadores en línea, y dividimos multiplicando por el inverso, para escalar y repartir cantidades. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en grupos un problema real de la feria (repartir una cosecha en bolsas fraccionarias), elaboramos un cartel con el proceso y lo explicamos a los demás equipos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de multiplicar y dividir fracciones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: dominar estas operaciones facilita repartir y escalar la producción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume con responsabilidad el cálculo justo en la venta de productos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el algoritmo de multiplicar y dividir fracciones y hallar fracción de una cantidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve multiplicaciones y divisiones de fracciones en problemas productivos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Multiplicar y repartir la cosecha en fracciones.',
      'Multiplicamos y dividimos fracciones para escalar recetas y repartir producción.',
      'integrada',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Simplificación de fracciones y fracciones equivalentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Simplificación de fracciones y fracciones equivalentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Simplificación de fracciones y fracciones equivalentes',
      'Estudia la simplificación de fracciones hasta la fracción irreducible y el reconocimiento de fracciones equivalentes. Ayuda a comparar y expresar cantidades de la forma más simple.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Comparamos ofertas del mercado escritas como fracciones (4/8 y 6/12 de descuento) y dividimos numerador y denominador por factores comunes para descubrir que representan la misma parte. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la SIMPLIFICACIÓN DE FRACCIONES: dividimos numerador y denominador por su máximo común divisor hasta la fracción irreducible, y reconocemos equivalentes, para comparar con claridad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos una lotería de fracciones equivalentes con cartones y fichas, la jugamos con otro equipo y verificamos juntos cada emparejamiento simplificando. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de simplificar fracciones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: simplificar nos permite comparar precios y partes con mayor facilidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la claridad y la sencillez al expresar cantidades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica fracciones equivalentes y la fracción irreducible mediante el máximo común divisor.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Elabora y simplifica fracciones hasta su expresión más simple.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La misma parte con su nombre más sencillo.',
      'Simplificamos fracciones a su forma irreducible y reconocemos equivalentes.',
      'productiva',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fracción generatriz del decimal periódico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Fracción generatriz del decimal periódico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Fracción generatriz del decimal periódico',
      'Trata la obtención de la fracción generatriz de decimales exactos y periódicos puros y mixtos. Consolida el vínculo entre fracción y decimal usado en medidas y precios.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos en la calculadora que 1/3 y 1/7 producen decimales que se repiten (0,333... y 0,142857...), y buscamos el camino inverso para volver del decimal periódico a su fracción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la FRACCIÓN GENERATRIZ: expresamos decimales exactos con potencias de diez y periódicos con la regla de los nueves y ceros, para convertir cualquier decimal en su fracción equivalente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un afiche con la «receta» para hallar generatrices de decimales exactos, periódicos puros y mixtos, con ejemplos propios, y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de la fracción generatriz? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: pasar de decimal a fracción nos da precisión en medidas y precios. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la exactitud al representar números en distintas formas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el procedimiento para obtener la fracción generatriz de un decimal.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve la conversión de decimales exactos y periódicos a fracción generatriz.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del decimal que se repite a su fracción exacta.',
      'Hallamos la fracción generatriz de decimales exactos y periódicos.',
      'creativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Magnitudes directa e inversamente proporcionales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Magnitudes directa e inversamente proporcionales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Magnitudes directa e inversamente proporcionales',
      'Analiza magnitudes directa e inversamente proporcionales y su comportamiento en tablas y proporciones. Modela relaciones entre cantidad, precio, jornaleros y tiempo de trabajo.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos una minga o ayni: más jornaleros terminan el sembrado en menos días, y más kilos de quinua cuestan más dinero, y ordenamos ambos casos en tablas para compararlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las MAGNITUDES PROPORCIONALES: en la directa ambas crecen juntas y su cociente es constante, en la inversa una crece cuando la otra decrece y su producto es constante, para modelar relaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Investigamos en grupos una tarea real de nuestra comunidad, organizamos sus datos en una tabla de proporcionalidad directa o inversa y exponemos qué tipo de relación encontramos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí sobre proporcionalidad directa e inversa? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: distinguir proporcionalidades nos ayuda a planificar trabajos y compras. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el trabajo comunitario del ayni como fuente de aprendizaje matemático.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue magnitudes directa e inversamente proporcionales por su comportamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Elabora tablas de proporcionalidad e identifica el tipo de relación entre magnitudes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando una sube y la otra la sigue o la contradice.',
      'Distinguimos magnitudes directa e inversamente proporcionales en el trabajo comunitario.',
      'cultural',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Porcentaje aplicado: descuentos, recargos e interés
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=2
      AND titulo='Porcentaje aplicado: descuentos, recargos e interés';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',2,
      'Porcentaje aplicado: descuentos, recargos e interés',
      'Aplica el porcentaje al cálculo de descuentos, recargos e interés simple del contexto comercial. Permite decidir compras, ventas y ahorros con criterio económico.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Comparamos precios de un mismo producto con 20% de descuento en una tienda y 10% de recargo por venta al crédito en otra, y calculamos el porcentaje para decidir dónde nos conviene comprar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos el PORCENTAJE APLICADO: el descuento resta un tanto por ciento, el recargo lo suma y el interés simple crece con el tiempo, para calcular precios finales y decidir con criterio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Simulamos en grupos una tienda escolar con etiquetas de descuentos y recargos, atendemos a clientes calculando los precios finales y registramos las ventas en una hoja de cálculo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí sobre porcentajes, descuentos e interés? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: manejar porcentajes nos hace consumidores y vendedores más conscientes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume una actitud crítica y responsable frente al consumo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el cálculo de descuentos, recargos e interés simple mediante porcentajes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve problemas de porcentaje aplicados a compras, ventas y ahorros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El porcentaje que decide cuánto pagamos de verdad.',
      'Calculamos descuentos, recargos e interés con porcentajes en el mercado.',
      'productiva',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Criterios de congruencia de triángulos (LLL, LAL, ALA)
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Criterios de congruencia de triángulos (LLL, LAL, ALA)';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'Criterios de congruencia de triángulos (LLL, LAL, ALA)',
      'Estudia los criterios de congruencia de triángulos LLL, LAL y ALA para verificar cuándo dos triángulos son iguales. Aplica al control de piezas idénticas en carpintería y estructuras.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Recortamos varios triángulos de cartón para armar una cercha de techo y comprobamos, midiendo lados y ángulos, cuáles son exactamente iguales para que la estructura quede pareja. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos los CRITERIOS DE CONGRUENCIA: LLL (tres lados), LAL (dos lados y el ángulo entre ellos) y ALA (dos ángulos y el lado entre ellos), para afirmar que dos triángulos son iguales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Investigamos en grupos piezas triangulares repetidas de una estructura real, verificamos su congruencia con un criterio y presentamos un informe con las mediciones que lo justifican. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de los criterios de congruencia? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: reconocer triángulos congruentes garantiza estructuras firmes y piezas idénticas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la exactitud como condición de seguridad en las construcciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica los criterios LLL, LAL y ALA de congruencia de triángulos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye y verifica triángulos congruentes aplicando los criterios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos triángulos iguales sin necesidad de superponerlos.',
      'Verificamos la congruencia de triángulos con los criterios LLL, LAL y ALA.',
      'investigativa',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Rectas y puntos notables del triángulo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Rectas y puntos notables del triángulo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'Rectas y puntos notables del triángulo',
      'Aborda las medianas, mediatrices, alturas y bisectrices y sus puntos notables: baricentro, circuncentro, ortocentro e incentro. Sirve para hallar centros de equilibrio y trazos en diseño.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Recortamos un triángulo grande en cartón y buscamos el punto donde se equilibra sobre la punta de un lápiz, descubriendo experimentalmente el baricentro antes de trazarlo con regla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las RECTAS Y PUNTOS NOTABLES: medianas y baricentro, mediatrices y circuncentro, alturas y ortocentro, bisectrices e incentro, para hallar los centros del triángulo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos, con regla y compás, los cuatro puntos notables de un mismo triángulo en un mural, y explicamos a la clase qué recta genera cada centro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de las rectas y puntos notables? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: los puntos notables revelan el equilibrio oculto de las figuras que nos rodean. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume con perseverancia los trazos precisos con regla y compás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue medianas, mediatrices, alturas y bisectrices y sus puntos notables.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye los puntos notables de un triángulo con regla y compás.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El corazón secreto que esconde cada triángulo.',
      'Construimos rectas y puntos notables del triángulo y descubrimos sus centros.',
      'cultural',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La circunferencia y el círculo: número π, longitud y área
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='La circunferencia y el círculo: número π, longitud y área';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'La circunferencia y el círculo: número π, longitud y área',
      'Estudia la circunferencia y el círculo, el número π y las fórmulas de longitud y área. Permite calcular ruedas, tapas, coronas y superficies circulares del entorno.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Medimos con hilo el contorno y el diámetro de tapas, baldes y ruedas de la escuela, y al dividir contorno entre diámetro descubrimos que siempre aparece un número cercano a 3,14. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la CIRCUNFERENCIA Y EL CÍRCULO: la longitud es 2·π·r y el área es π·r², donde π relaciona contorno y diámetro, para calcular perímetros y superficies de objetos circulares reales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un catálogo de objetos circulares de la comunidad con sus medidas, calculamos su longitud y área, y lo presentamos comparando resultados con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí sobre la circunferencia y π? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: conocer π y las fórmulas del círculo nos ayuda a medir ruedas y superficies redondas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la constancia de π como una regularidad de la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el significado de π y las fórmulas de longitud y área del círculo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve cálculos de longitud y área de circunferencias y círculos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El número escondido en toda rueda y tapa.',
      'Calculamos longitud y área de círculos descubriendo el valor de π.',
      'productiva',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Tablas de frecuencia y gráficos estadísticos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Tablas de frecuencia y gráficos estadísticos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'Tablas de frecuencia y gráficos estadísticos',
      'Introduce la recolección de datos, las tablas de frecuencia y los gráficos de barras y de sectores. Permite organizar y comunicar información de encuestas y censos comunitarios.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Encuestamos al curso sobre el medio de transporte con que llegan a la escuela, anotamos las respuestas con conteo y las vaciamos en una tabla para ver cuál se repite más. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las TABLAS DE FRECUENCIA: registramos datos con frecuencia absoluta y relativa, y los representamos en gráficos de barras y de sectores, para organizar y comunicar información. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos una pequeña encuesta comunitaria, construimos su tabla de frecuencia y su gráfico con hoja de cálculo, y exponemos las conclusiones ante la clase. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de tablas y gráficos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: organizar datos en gráficos nos ayuda a entender y comunicar la realidad de nuestra comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el uso honesto de los datos para representar a la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la construcción de tablas de frecuencia y gráficos estadísticos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Elabora tablas de frecuencia y gráficos de barras y de sectores con datos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Convertir preguntas de la comunidad en gráficos que hablan.',
      'Organizamos datos en tablas de frecuencia y los mostramos en gráficos.',
      'integrada',6,'tecnológicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Medidas de tendencia central: media, mediana y moda
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Medidas de tendencia central: media, mediana y moda';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'Medidas de tendencia central: media, mediana y moda',
      'Trata el cálculo e interpretación de la media aritmética, la mediana y la moda de un conjunto de datos. Ayuda a resumir notas, precios y producción con un valor representativo.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Recogemos las notas del curso o los precios de la papa en la feria durante una semana, y buscamos un valor que represente al conjunto ordenando los datos y sumándolos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las MEDIDAS DE TENDENCIA CENTRAL: la media promedia los datos, la mediana es el valor central al ordenarlos y la moda es el más frecuente, para resumir un conjunto de datos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Investigamos en grupos un conjunto real de datos de la comunidad, calculamos su media, mediana y moda con calculadora u hoja de cálculo, y explicamos cuál representa mejor la situación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí de media, mediana y moda? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: resumir datos con estas medidas nos ayuda a tomar decisiones con información clara. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la interpretación cuidadosa de los datos antes de concluir.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue la media, la mediana y la moda y su interpretación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve el cálculo de las medidas de tendencia central de un conjunto de datos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un solo número que resume a todo el grupo.',
      'Calculamos media, mediana y moda para resumir datos de la comunidad.',
      'investigativa',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Probabilidad de un suceso: regla de Laplace
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='1°' AND trimestre=3
      AND titulo='Probabilidad de un suceso: regla de Laplace';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','1°',3,
      'Probabilidad de un suceso: regla de Laplace',
      'Introduce el experimento aleatorio, el espacio muestral y la probabilidad de un suceso mediante la regla de Laplace. Permite estimar posibilidades en juegos y fenómenos cotidianos.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Lanzamos dados y monedas y sacamos fichas de una bolsa de colores, anotando qué resultados salen y cuántos son posibles, para estimar qué tan probable es cada suceso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos la PROBABILIDAD DE UN SUCESO: por la regla de Laplace dividimos los casos favorables entre los casos posibles, obteniendo un valor entre 0 y 1, para medir la posibilidad de un evento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Diseñamos en grupos un juego de azar justo con dados o ruletas, calculamos la probabilidad de ganar de cada jugador y lo probamos con otro equipo comprobando nuestras predicciones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Respondemos: ¿Qué aprendí sobre la probabilidad? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Cerramos: calcular probabilidades nos permite tomar decisiones frente a lo incierto con criterio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume una actitud reflexiva frente a los juegos de azar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el espacio muestral y la regla de Laplace para calcular probabilidades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve el cálculo de la probabilidad de sucesos sencillos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medir la suerte con números entre cero y uno.',
      'Calculamos la probabilidad de sucesos sencillos con la regla de Laplace.',
      'ludica',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
