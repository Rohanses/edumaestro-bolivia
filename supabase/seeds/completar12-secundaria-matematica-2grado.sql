-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 2° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Matemática, 2° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Expresión decimal y fracción generatriz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='Expresión decimal y fracción generatriz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'Expresión decimal y fracción generatriz',
      'Aborda la conversión de fracciones a decimales exactos, periódicos puros y mixtos, y la obtención de la fracción generatriz. Permite reconocer la naturaleza racional de los números decimales.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de repartos reales del mercado que no dan exacto (Bs 10 entre 3 personas, 2/3 de metro de tela), y registramos qué cifras decimales se repiten al dividir. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','EXPRESIÓN DECIMAL DEL NÚMERO RACIONAL: decimales exactos, periódicos puros y mixtos, y fracción generatriz, para reconocer qué decimales provienen de una fracción. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas una tabla clasificadora de decimales del comercio local con su fracción generatriz, y la socializamos al curso para validar los cálculos entre todos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los decimales periódicos? ¿Cómo lo aprendí al dividir y comparar? ¿Para qué me sirve en mi comunidad al comprar y repartir? ¿Qué dificultades tuve con la fracción generatriz? Cerramos afirmando que todo decimal periódico nace de una fracción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra perseverancia y orden al clasificar y verificar números decimales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue decimales exactos, periódicos puros y mixtos, y comprende la fracción generatriz.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Convierte fracciones a decimales y decimales periódicos a fracciones con precisión.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El secreto que esconden los decimales que se repiten.',
      'Convertimos fracciones en decimales y regresamos a la fracción con la generatriz.',
      'investigativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La recta real: orden, comparación e intervalos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='La recta real: orden, comparación e intervalos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'La recta real: orden, comparación e intervalos',
      'Cubre la relación de orden en los números reales, su ubicación en la recta numérica y la comparación mediante desigualdades e intervalos. Sirve para ordenar y acotar cantidades del entorno.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a ordenarnos sobre una recta gigante trazada en el patio portando tarjetas con números reales (−√2, 3/4, π, −1.5), y debatimos quién va antes y quién después. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','RELACIÓN DE ORDEN EN LOS REALES: recta numérica, comparación con desigualdades, densidad e intervalos, para ubicar y acotar con precisión cualquier cantidad real. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos una recta real de aula con lana y tarjetas móviles, y organizamos un torneo de ubicación rápida donde toda la clase participa y se corrige. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el orden de los números reales? ¿Cómo lo aprendí al ubicarme en la recta? ¿Para qué me sirve en mi comunidad al comparar precios y medidas? ¿Qué dificultades tuve con los negativos? Concluimos que la recta ordena y contiene a todos los reales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con respeto y espíritu colaborativo en los juegos de ordenamiento.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la relación de orden, la densidad y los intervalos en los números reales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Ubica, compara y ordena números reales de distinta naturaleza en la recta numérica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una recta donde todos los números encuentran su lugar.',
      'Ubicamos y ordenamos números reales en la recta jugando con desigualdades.',
      'ludica',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Propiedades de los números reales y cálculo mental
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='Propiedades de los números reales y cálculo mental';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'Propiedades de los números reales y cálculo mental',
      'Estudia las propiedades conmutativa, asociativa, distributiva y de elementos neutro e inverso en los reales. Las aplica como fundamento de estrategias de cálculo mental del comercio popular.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos cómo las caseras del mercado suman y multiplican de memoria al cobrar varias compras (agrupan, redondean, descomponen), y anotamos sus estrategias de cálculo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PROPIEDADES DE LOS NÚMEROS REALES: conmutativa, asociativa, distributiva, elemento neutro e inverso, para justificar estrategias de cálculo mental rápido y seguro. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un recetario de trucos de cálculo mental justificados con propiedades, y lo compartimos en una feria de cálculo rápido con todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las propiedades de los reales? ¿Cómo lo aprendí al observar el cálculo del mercado? ¿Para qué me sirve en mi comunidad al comprar y vender? ¿Qué dificultades tuve al justificar cada truco? Sintetizamos que las propiedades sostienen el cálculo diario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora los saberes matemáticos presentes en el comercio de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica las propiedades de los números reales y su función en las operaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Aplica las propiedades de los reales en estrategias de cálculo mental verificables.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los trucos de las caseras tienen nombre matemático.',
      'Descubrimos las propiedades de los reales detrás del cálculo mental del mercado.',
      'integrada',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Construcción geométrica de raíces: espiral de Teodoro
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='Construcción geométrica de raíces: espiral de Teodoro';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'Construcción geométrica de raíces: espiral de Teodoro',
      'Profundiza la aproximación y construcción geométrica de raíces cuadradas irracionales con regla y compás mediante la espiral de Teodoro. Conecta el teorema de Pitágoras con los irracionales.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos preguntándonos cuánto mide exactamente la diagonal de un cuaderno o de una baldosa cuadrada del piso (√2 si el lado es 1), y la aproximamos midiendo con regla. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','CONSTRUCCIÓN GEOMÉTRICA DE RAÍCES: teorema de Pitágoras, espiral de Teodoro y ubicación de √2, √3 y √5 en la recta, para dar forma visible a los números irracionales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos una espiral de Teodoro decorativa en cartulina con regla y compás, y montamos una exposición donde cada equipo explica el trazado de sus raíces. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las raíces irracionales? ¿Cómo lo aprendí al construir la espiral? ¿Para qué me sirve en mi comunidad al medir diagonales y trazar? ¿Qué dificultades tuve con el compás? Concluimos que los irracionales se pueden construir aunque no escribirse completos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra paciencia y precisión en el trazado geométrico con instrumentos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la construcción geométrica de raíces cuadradas a partir del teorema de Pitágoras.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye la espiral de Teodoro y ubica raíces irracionales en la recta numérica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dibujamos los números que no se dejan escribir.',
      'Construimos raíces irracionales con regla y compás en la espiral de Teodoro.',
      'creativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Constantes matemáticas en la naturaleza: π, φ y e
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='Constantes matemáticas en la naturaleza: π, φ y e';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'Constantes matemáticas en la naturaleza: π, φ y e',
      'Explora las constantes irracionales notables (π, φ, e) y su presencia en la naturaleza, el arte, los tejidos y la economía. Amplía el estudio de los irracionales hacia sus aplicaciones culturales.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Medimos el contorno y el diámetro de objetos circulares de la casa y de la feria (platos, ruedas, canastas), y descubrimos que el cociente siempre ronda el mismo valor. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','CONSTANTES IRRACIONALES NOTABLES: π en la circunferencia, φ en las proporciones de la naturaleza y e en el crecimiento, para reconocer irracionales del entorno real. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos con la comunidad un mural de las constantes con fotografías de espirales, tejidos y objetos circulares locales, y cada grupo presenta un hallazgo medido. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las constantes π, φ y e? ¿Cómo lo aprendí al medir objetos reales? ¿Para qué me sirve en mi comunidad al valorar sus formas y tejidos? ¿Qué dificultades tuve al medir contornos? Cerramos reconociendo que la naturaleza también habla en irracionales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia la presencia de la matemática en la naturaleza y la cultura local.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica las constantes irracionales notables y los contextos donde aparecen.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Mide, calcula y verifica experimentalmente aproximaciones de las constantes notables.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Números escondidos en las espirales, las ruedas y los tejidos.',
      'Buscamos las constantes irracionales famosas en objetos y formas de nuestro entorno.',
      'cultural',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Los números reales en la tecnología cotidiana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=1
      AND titulo='Los números reales en la tecnología cotidiana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',1,
      'Los números reales en la tecnología cotidiana',
      'Aplica los números reales al registro y análisis de datos tecnológicos cotidianos: tiempos, distancias, ritmo cardíaco y consumo. Cierra el trimestre con un laboratorio de datos personales.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Registramos durante una semana datos reales de nuestra rutina con celular o reloj (minutos de caminata, pasos, ritmo cardíaco), y comparamos las cifras obtenidas en el curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','NÚMEROS REALES EN LA TECNOLOGÍA: lectura de datos decimales, estimación, redondeo y organización de registros, para interpretar la información que producen los dispositivos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un plan semanal de actividades con tiempos estimados y reales, y presentamos gráficas comparativas donde la clase evalúa su manejo del tiempo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los reales en la tecnología? ¿Cómo lo aprendí al registrar mis propios datos? ¿Para qué me sirve en mi comunidad al organizar mi tiempo y salud? ¿Qué dificultades tuve con el redondeo? Concluimos que interpretar datos reales mejora nuestras decisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume responsabilidad en el registro honesto y constante de sus propios datos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el uso de números reales, estimación y redondeo en registros tecnológicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Organiza, redondea y grafica datos reales de su rutina para interpretarlos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestros dispositivos hablan con números reales.',
      'Registramos y analizamos datos reales de nuestra rutina diaria con tecnología.',
      'productiva',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Modelización algebraica del entorno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='Modelización algebraica del entorno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'Modelización algebraica del entorno',
      'Introduce la modelización: traducir situaciones reales del comercio y la producción al lenguaje algebraico y viceversa. Refuerza el paso del lenguaje cotidiano al lenguaje simbólico.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de situaciones del mercado y la casa expresadas con palabras (el doble de la compra menos cinco, la mitad del jornal), y las escribimos con símbolos y letras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','MODELIZACIÓN ALGEBRAICA: lenguaje cotidiano, lenguaje matemático, variables y constantes, para representar con expresiones situaciones reales de la vida y la producción. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un diccionario bilingüe frase-expresión con veinte situaciones de nuestra comunidad, y jugamos a traducirlas en plenaria con todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la modelización algebraica? ¿Cómo lo aprendí al traducir frases reales? ¿Para qué me sirve en mi comunidad al describir compras y jornales? ¿Qué dificultades tuve al elegir la variable? Sintetizamos que el álgebra es un idioma para modelar la realidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra curiosidad por expresar matemáticamente situaciones de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende variables, constantes y la traducción entre lenguaje cotidiano y simbólico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Modela situaciones reales mediante expresiones algebraicas correctas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Traducimos la vida diaria al idioma de las letras.',
      'Convertimos frases del mercado y la casa en expresiones algebraicas.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Clasificación y ordenamiento de polinomios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='Clasificación y ordenamiento de polinomios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'Clasificación y ordenamiento de polinomios',
      'Trabaja la clasificación de expresiones algebraicas racionales enteras y fraccionarias, y los polinomios ordenados, completos y homogéneos. Organiza la base para operar polinomios con seguridad.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos cómo se ordenan los productos en los puestos de la feria (por tamaño, por precio, por variedad), y comparamos ese criterio con listas de términos algebraicos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','CLASIFICACIÓN DE POLINOMIOS: expresiones racionales enteras y fraccionarias, polinomios ordenados, completos y homogéneos, para organizar el trabajo algebraico posterior. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos tarjetas de polinomios y jugamos a clasificarlos y completarlos contra reloj, y registramos en un cuadro mural las categorías descubiertas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la clasificación de polinomios? ¿Cómo lo aprendí al jugar con las tarjetas? ¿Para qué me sirve en mi comunidad al ordenar información y productos? ¿Qué dificultades tuve al completar polinomios? Concluimos que ordenar y clasificar facilita todo cálculo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Trabaja con orden y disposición al juego cooperativo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue polinomios ordenados, completos y homogéneos, y clasifica expresiones algebraicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Ordena, completa y clasifica polinomios según criterios establecidos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada polinomio en su puesto, como en la feria.',
      'Clasificamos, ordenamos y completamos polinomios jugando con tarjetas.',
      'ludica',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Operaciones algebraicas combinadas y signos de agrupación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='Operaciones algebraicas combinadas y signos de agrupación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'Operaciones algebraicas combinadas y signos de agrupación',
      'Profundiza las operaciones combinadas con expresiones algebraicas aplicando jerarquía y supresión de paréntesis, corchetes y llaves. Consolida la destreza operativa antes de las ecuaciones.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos boletas y cuentas del mercado donde se agrupan compras de varias personas (un paréntesis por cada comprador), y discutimos en qué orden conviene resolverlas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','OPERACIONES ALGEBRAICAS COMBINADAS: jerarquía de operaciones, supresión de paréntesis, corchetes y llaves con regla de signos, para resolver expresiones extensas sin errores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Resolvemos en parejas un circuito de expresiones combinadas por estaciones, y elaboramos un afiche con los pasos correctos que queda de consulta para todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las operaciones combinadas? ¿Cómo lo aprendí al recorrer el circuito? ¿Para qué me sirve en mi comunidad al calcular cuentas agrupadas? ¿Qué dificultades tuve con la regla de signos? Cerramos afirmando que el orden de operaciones evita errores costosos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Actúa con rigor y autocontrol al revisar cada paso de sus operaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la jerarquía de operaciones y la supresión de signos de agrupación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve operaciones algebraicas combinadas extensas aplicando la jerarquía correcta.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Paréntesis, corchetes y llaves: el orden salva la cuenta.',
      'Resolvemos expresiones algebraicas extensas respetando la jerarquía de operaciones.',
      'integrada',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Teorema del resto y divisibilidad de polinomios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='Teorema del resto y divisibilidad de polinomios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'Teorema del resto y divisibilidad de polinomios',
      'Estudia el teorema del resto para hallar el residuo de una división sin efectuarla y la condición de divisibilidad exacta de polinomios. Profundiza la división algebraica más allá de Horner y Ruffini.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos comprobando con números que el resto de un reparto se puede anticipar (repartir 17 panes entre 5 familias), y nos preguntamos si con polinomios ocurre igual. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','TEOREMA DEL RESTO: evaluación del polinomio en el punto, residuo sin dividir y condición de divisibilidad exacta, para verificar divisiones y hallar factores con rapidez. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un desafío de predicción de residuos que otro equipo verifica con Ruffini, y sistematizamos en un cuadro las divisiones exactas encontradas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el teorema del resto? ¿Cómo lo aprendí al predecir y verificar residuos? ¿Para qué me sirve en mi comunidad al comprobar repartos y cálculos? ¿Qué dificultades tuve al evaluar el polinomio? Concluimos que evaluar en un punto revela el residuo sin dividir. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra honestidad al verificar sus predicciones y aceptar correcciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el teorema del resto y la condición de divisibilidad exacta de polinomios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula residuos por evaluación y verifica divisiones exactas con Ruffini.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Adivinar el residuo sin dividir: el teorema lo permite.',
      'Anticipamos residuos de divisiones de polinomios evaluando en un punto.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Álgebra y geometría: áreas y volúmenes con expresiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='Álgebra y geometría: áreas y volúmenes con expresiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'Álgebra y geometría: áreas y volúmenes con expresiones',
      'Aplica las operaciones con polinomios al cálculo de perímetros, áreas y volúmenes expresados algebraicamente. Vincula el álgebra con la geometría y con los oficios de la construcción.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Medimos ambientes del colegio o de la casa donde falta conocer una medida (el largo x del aula, el alto del muro), y expresamos su perímetro y su área con letras. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ÁLGEBRA GEOMÉTRICA: perímetros, áreas y volúmenes con expresiones algebraicas, productos y simplificación, para calcular espacios y materiales cuando falta una medida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos el plano algebraico de un ambiente escolar con sus fórmulas de área y volumen, y calculamos el material de pintado presentándolo a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el álgebra aplicada a la geometría? ¿Cómo lo aprendí al medir y expresar con letras? ¿Para qué me sirve en mi comunidad al calcular materiales de obra? ¿Qué dificultades tuve al simplificar? Sintetizamos que el álgebra calcula aun con medidas desconocidas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la utilidad del álgebra en los oficios de la construcción local.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Relaciona expresiones algebraicas con perímetros, áreas y volúmenes de figuras y cuerpos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Formula y opera expresiones algebraicas para calcular espacios y materiales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando el aula mide equis metros de largo.',
      'Expresamos perímetros, áreas y volúmenes del entorno con polinomios.',
      'creativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El álgebra en las actividades económicas del mercado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=2
      AND titulo='El álgebra en las actividades económicas del mercado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',2,
      'El álgebra en las actividades económicas del mercado',
      'Modela con expresiones algebraicas los ingresos, costos y ganancias de emprendimientos y compras familiares. Cierra el trimestre aplicando el álgebra a la economía comunitaria real.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Conversamos con una vendedora o un artesano del barrio sobre sus costos y ganancias diarias (inversión, precio, unidades vendidas), y anotamos las cantidades que cambian. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','MODELADO ECONÓMICO CON ÁLGEBRA: expresiones de ingreso, costo y ganancia, valor numérico y comparación de escenarios, para tomar decisiones en emprendimientos locales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos el modelo algebraico de un pequeño emprendimiento real y calculamos su ganancia con distintos valores, presentando los resultados a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el modelado económico? ¿Cómo lo aprendí al conversar con emprendedores reales? ¿Para qué me sirve en mi comunidad al planificar una venta? ¿Qué dificultades tuve al armar el modelo? Concluimos que el álgebra ayuda a decidir en la economía familiar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Respeta y valora el esfuerzo de los emprendedores de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las expresiones de ingreso, costo y ganancia y su evaluación numérica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye y evalúa modelos algebraicos de actividades económicas locales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Letras que calculan ganancias en el puesto de venta.',
      'Modelamos ingresos, costos y ganancias de emprendimientos locales con álgebra.',
      'productiva',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Planteo de problemas con ecuaciones lineales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='Planteo de problemas con ecuaciones lineales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'Planteo de problemas con ecuaciones lineales',
      'Desarrolla el planteo y la resolución de problemas contextualizados con ecuaciones de primer grado: edades, dinero, repartos y adivinanzas numéricas. Profundiza la traducción de enunciados a ecuaciones.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a «pienso un número» con adivinanzas encadenadas (lo duplico, sumo cinco y obtengo veintiuno), y descubrimos que siempre podemos recuperar el número oculto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PLANTEO DE ECUACIONES LINEALES: traducción del enunciado, elección de la incógnita, resolución y verificación, para responder problemas de edades, dinero y repartos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un tarjetero de adivinanzas y problemas del contexto con su ecuación y solución, y organizamos un campeonato de planteo con todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el planteo de ecuaciones? ¿Cómo lo aprendí jugando a las adivinanzas? ¿Para qué me sirve en mi comunidad al resolver repartos y cuentas? ¿Qué dificultades tuve al traducir enunciados? Cerramos afirmando que toda adivinanza numérica esconde una ecuación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con entusiasmo y juego limpio en los desafíos de planteo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el proceso de traducir enunciados a ecuaciones de primer grado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Plantea, resuelve y verifica ecuaciones lineales a partir de problemas del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Adivinamos números escondidos con ecuaciones.',
      'Planteamos y resolvemos adivinanzas y problemas reales con ecuaciones lineales.',
      'ludica',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El triángulo y sus propiedades fundamentales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='El triángulo y sus propiedades fundamentales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'El triángulo y sus propiedades fundamentales',
      'Estudia la definición y clasificación de triángulos por lados y ángulos, la suma de ángulos internos y externos y la desigualdad triangular. Prepara la base para la congruencia y la trigonometría.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos triángulos en techos, vigas, puentes y tejidos de nuestra región (cerchas de calamina, aguayos), y clasificamos sus formas midiendo lados y ángulos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','EL TRIÁNGULO Y SUS PROPIEDADES: clasificación por lados y ángulos, suma de ángulos internos y externos y desigualdad triangular, para analizar estructuras estables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos triángulos con sorbetes o palitos comprobando la desigualdad triangular, y armamos un muestrario clasificado que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los triángulos y sus propiedades? ¿Cómo lo aprendí al medir y construir? ¿Para qué me sirve en mi comunidad al entender techos y puentes? ¿Qué dificultades tuve con los ángulos? Concluimos que el triángulo da firmeza a las construcciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia la presencia de la geometría en las construcciones y tejidos locales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Clasifica triángulos y comprende sus propiedades angulares y la desigualdad triangular.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Mide, construye y clasifica triángulos verificando sus propiedades.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La figura más firme de nuestras construcciones.',
      'Clasificamos triángulos y comprobamos sus propiedades en estructuras reales.',
      'integrada',6,'mixto','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Alturas y distancias inaccesibles con trigonometría
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='Alturas y distancias inaccesibles con trigonometría';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'Alturas y distancias inaccesibles con trigonometría',
      'Aplica las razones trigonométricas al cálculo de alturas y distancias inaccesibles: postes, cerros, torres y ríos. Profundiza la trigonometría con mediciones reales en el entorno comunitario.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Nos preguntamos cuánto miden objetos imposibles de medir directamente en el barrio (el poste de luz, la torre de la iglesia, un árbol), y medimos su sombra y el ángulo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','RAZONES TRIGONOMÉTRICAS APLICADAS: seno, coseno y tangente con ángulo de elevación y clinómetro, para calcular alturas y distancias que no podemos medir directamente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos un clinómetro casero con transportador e hilo, y elaboramos un informe con las alturas calculadas de tres objetos del entorno para socializarlo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las razones trigonométricas aplicadas? ¿Cómo lo aprendí al medir con el clinómetro? ¿Para qué me sirve en mi comunidad al medir postes y terrenos? ¿Qué dificultades tuve con los ángulos? Sintetizamos que la trigonometría mide lo inaccesible. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Trabaja con responsabilidad y cuidado durante las mediciones en el entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el uso de seno, coseno y tangente en el cálculo de alturas y distancias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye un clinómetro y calcula alturas inaccesibles con razones trigonométricas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos lo que no podemos tocar.',
      'Calculamos alturas y distancias inaccesibles con clinómetro y razones trigonométricas.',
      'productiva',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El espacio tridimensional y los sólidos platónicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='El espacio tridimensional y los sólidos platónicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'El espacio tridimensional y los sólidos platónicos',
      'Explora los elementos del espacio (punto, recta, plano) y los sólidos platónicos y arquimedianos, su historia y su presencia en el arte y la naturaleza. Amplía el estudio de los cuerpos geométricos.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos formas poliédricas en dados, balones de fútbol, cristales y artesanías de la feria (el balón cosido con pentágonos y hexágonos), y contamos caras y vértices. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','SÓLIDOS PLATÓNICOS Y ARQUIMEDIANOS: elementos del espacio, poliedros regulares, caras, aristas y vértices con la relación de Euler, para comprender las formas del espacio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos los cinco sólidos platónicos con plantillas de cartulina, y montamos una exposición cultural que relaciona cada cuerpo con objetos de la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los sólidos platónicos? ¿Cómo lo aprendí al construirlos y contar sus elementos? ¿Para qué me sirve en mi comunidad al reconocer formas en artesanías? ¿Qué dificultades tuve con las plantillas? Concluimos que la relación de Euler ordena todos los poliedros. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el legado histórico y cultural de la geometría en distintas civilizaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Identifica los sólidos platónicos y arquimedianos y comprende la relación de Euler.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye poliedros regulares y verifica la relación entre caras, aristas y vértices.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cinco cuerpos perfectos que fascinaron a la humanidad.',
      'Construimos los sólidos platónicos y los buscamos en objetos de la comunidad.',
      'cultural',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Laboratorio estadístico: censo de la comunidad educativa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='Laboratorio estadístico: censo de la comunidad educativa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'Laboratorio estadístico: censo de la comunidad educativa',
      'Organiza un censo en el curso o la comunidad educativa: recolección de datos, tablas de frecuencias y gráficos de barras y circulares. Profundiza la estadística con datos propios y reales.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Aplicamos una encuesta breve a estudiantes del colegio sobre temas que elegimos (deporte favorito, tiempo en el celular, medio de transporte), y reunimos las respuestas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','CENSO Y ORGANIZACIÓN DE DATOS: población y muestra, tablas de frecuencias y gráficos de barras y circulares, para transformar respuestas sueltas en información útil. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un panel estadístico del censo con tablas y gráficos hechos a mano o en planilla, y presentamos las conclusiones a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el censo y las frecuencias? ¿Cómo lo aprendí al encuestar y tabular? ¿Para qué me sirve en mi comunidad al conocer sus necesidades reales? ¿Qué dificultades tuve al organizar los datos? Cerramos afirmando que los datos bien organizados orientan decisiones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Actúa con respeto y confidencialidad al recoger datos de sus compañeros.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende población, muestra, frecuencias y los tipos de gráficos estadísticos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Recolecta, tabula y grafica datos reales comunicando conclusiones fundamentadas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nuestro curso convertido en cifras que hablan.',
      'Realizamos un censo escolar y comunicamos sus resultados con tablas y gráficos.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Proyecto geométrico: maquetas y cálculo de materiales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='2°' AND trimestre=3
      AND titulo='Proyecto geométrico: maquetas y cálculo de materiales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','2°',3,
      'Proyecto geométrico: maquetas y cálculo de materiales',
      'Proyecto integrador que aplica áreas y volúmenes de cuerpos geométricos al diseño de maquetas de construcciones locales con su presupuesto de materiales. Cierra el año articulando geometría y producción.',
      3, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Elegimos una construcción conocida de la comunidad para reproducir en maqueta (la cancha techada, un horno de pan, un tanque de agua), y bosquejamos sus cuerpos geométricos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PROYECTO GEOMÉTRICO PRODUCTIVO: descomposición en prismas, cilindros y pirámides, cálculo de áreas, volúmenes y costos, para planificar construcciones a escala. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos la maqueta a escala con material reciclado y su presupuesto real de materiales, y la presentamos en una feria abierta a las familias de la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre áreas, volúmenes y escalas? ¿Cómo lo aprendí al diseñar y construir la maqueta? ¿Para qué me sirve en mi comunidad al planificar obras y costos? ¿Qué dificultades tuve con el presupuesto? Concluimos que la geometría planifica lo que la comunidad construye. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Colabora con creatividad y compromiso en el proyecto de equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Relaciona los cuerpos geométricos con construcciones reales y sus medidas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Diseña y construye una maqueta a escala calculando áreas, volúmenes y presupuesto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Construimos nuestra comunidad a escala.',
      'Diseñamos maquetas de construcciones locales calculando áreas, volúmenes y costos.',
      'creativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
