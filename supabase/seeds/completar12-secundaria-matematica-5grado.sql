-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 5° · T1/T2/T3 (+18 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Matemática, 5° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Razones trigonométricas de un ángulo agudo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Razones trigonométricas de un ángulo agudo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Razones trigonométricas de un ángulo agudo',
      'Aborda las seis razones trigonométricas de un ángulo agudo en el triángulo rectángulo: seno, coseno, tangente y sus recíprocas. Permite relacionar los lados y los ángulos como base de toda la trigonometría.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos las pendientes de caminos y rampas de nuestra región andina (una rampa que sube 3 m por cada 4 m de avance), y medimos con escuadra los catetos de ese triángulo rectángulo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','RAZONES TRIGONOMÉTRICAS DE UN ÁNGULO AGUDO: seno, coseno y tangente y sus recíprocas cosecante, secante y cotangente, para relacionar los lados y los ángulos de un triángulo rectángulo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas una tabla de las seis razones de varias pendientes reales medidas en el barrio, y la socializamos al curso comparando y validando nuestros resultados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las razones trigonométricas? ¿Cómo lo aprendí al medir pendientes reales? ¿Para qué me sirve en mi comunidad al analizar caminos y rampas? ¿Qué dificultades tuve al identificar los catetos? Cerramos afirmando que cada ángulo agudo guarda seis razones constantes. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra precisión y honestidad al medir y registrar los lados del triángulo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las seis razones trigonométricas de un ángulo agudo y su relación con los lados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula seno, coseno, tangente y sus recíprocas en triángulos rectángulos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada ángulo agudo guarda seis razones que lo describen.',
      'Descubrimos seno, coseno, tangente y sus recíprocas en triángulos reales.',
      'investigativa',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ángulos notables y reducción al primer cuadrante
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Ángulos notables y reducción al primer cuadrante';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Ángulos notables y reducción al primer cuadrante',
      'Trabaja los valores exactos de las razones de los ángulos notables de 30°, 45° y 60° y la reducción de ángulos de cualquier cuadrante al primero. Consolida el cálculo trigonométrico sin calculadora.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Jugamos a formar con las escuadras y el transportador los ángulos que más se repiten en las herramientas del taller (la escuadra de 30° y 60°, la de 45°), y medimos sus lados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ÁNGULOS NOTABLES Y REDUCCIÓN AL PRIMER CUADRANTE: valores exactos de 30°, 45° y 60° y el paso de ángulos de cualquier cuadrante al primero, para calcular razones sin calculadora. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos un tablero de bolsillo con las razones de los ángulos notables, y competimos en un torneo de cálculo rápido donde toda la clase verifica las respuestas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los ángulos notables? ¿Cómo lo aprendí al jugar con las escuadras? ¿Para qué me sirve en mi comunidad al calcular sin instrumentos? ¿Qué dificultades tuve con la reducción de cuadrante? Concluimos que memorizar los notables agiliza toda la trigonometría. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con entusiasmo y juego limpio en los desafíos de cálculo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Conoce los valores exactos de los ángulos notables y el criterio de reducción al primer cuadrante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Determina razones de ángulos notables y reduce ángulos de cualquier cuadrante al primero.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los ángulos que más se repiten tienen valores que conviene saber.',
      'Memorizamos los ángulos notables y reducimos cualquier ángulo al primer cuadrante.',
      'ludica',6,'basicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Círculo trigonométrico y líneas trigonométricas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Círculo trigonométrico y líneas trigonométricas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Círculo trigonométrico y líneas trigonométricas',
      'Estudia el círculo trigonométrico de radio uno, los cuadrantes, los signos y las líneas que representan seno, coseno y tangente como segmentos. Permite visualizar cómo varían las razones al girar el ángulo.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos el giro de las cabinas del teleférico de La Paz y de las agujas de un reloj (una vuelta completa son 360°), y dibujamos ese movimiento sobre una circunferencia de radio uno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','CÍRCULO TRIGONOMÉTRICO Y LÍNEAS TRIGONOMÉTRICAS: circunferencia de radio uno, cuadrantes, signos y segmentos que representan seno, coseno y tangente, para visualizar cómo varían las razones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos un círculo trigonométrico móvil con radio giratorio de cartulina, y explicamos en una exposición cómo crecen y decrecen las líneas en cada cuadrante. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el círculo trigonométrico? ¿Cómo lo aprendí al construir el modelo giratorio? ¿Para qué me sirve en mi comunidad al entender giros y ciclos? ¿Qué dificultades tuve con los signos por cuadrante? Sintetizamos que el círculo unitario ordena todas las razones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra creatividad y prolijidad al construir el modelo giratorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el círculo trigonométrico, las líneas trigonométricas y los signos por cuadrante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Representa y ubica seno, coseno y tangente como segmentos en el círculo unitario.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un círculo de radio uno donde viven todas las razones.',
      'Construimos el círculo unitario y vemos crecer y decrecer sus líneas trigonométricas.',
      'creativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Medidas de dispersión: rango, varianza y desviación estándar
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Medidas de dispersión: rango, varianza y desviación estándar';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Medidas de dispersión: rango, varianza y desviación estándar',
      'Desarrolla las medidas de dispersión (rango, varianza y desviación estándar) que indican qué tan cerca o lejos de la media se hallan los datos. Complementa las medidas de tendencia central con el análisis de la variabilidad.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Comparamos las notas de dos estudiantes con igual promedio pero distinto rendimiento (uno regular, otro con altibajos), como al elegir al bachiller destacado, y medimos cuánto se alejan de la media. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','MEDIDAS DE DISPERSIÓN: rango, varianza y desviación estándar, para saber qué tan cerca o lejos de la media aritmética se encuentran los datos de un conjunto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un informe con la desviación estándar de las notas del curso usando una planilla de cálculo, y presentamos qué grupo tuvo el rendimiento más parejo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las medidas de dispersión? ¿Cómo lo aprendí al comparar rendimientos reales? ¿Para qué me sirve en mi comunidad al interpretar la variabilidad de datos? ¿Qué dificultades tuve al calcular la varianza? Concluimos que la dispersión completa lo que el promedio no dice. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Actúa con objetividad y rigor al analizar y comparar datos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el rango, la varianza y la desviación estándar como indicadores de variabilidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula e interpreta medidas de dispersión de conjuntos de datos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El promedio no lo dice todo: falta saber cuánto varían los datos.',
      'Medimos la dispersión de datos reales con rango, varianza y desviación estándar.',
      'integrada',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ojiva, cuartiles y percentiles
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Ojiva, cuartiles y percentiles';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Ojiva, cuartiles y percentiles',
      'Aborda las frecuencias acumuladas, la curva de la ojiva y la posición de cuartiles y percentiles dentro de un conjunto ordenado. Permite ubicar un dato respecto de todo el grupo y comparar posiciones.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Ordenamos de menor a mayor los datos de una encuesta escolar (estaturas, edades o tiempos de traslado del curso), y buscamos el valor que deja debajo a la cuarta parte o a la mitad del grupo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','OJIVA, CUARTILES Y PERCENTILES: frecuencias acumuladas, curva de la ojiva y posición de cuartiles y percentiles, para ubicar un dato dentro del conjunto ordenado. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos la ojiva de un dato del curso y localizamos gráficamente sus cuartiles, y compartimos las conclusiones con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la ojiva y los percentiles? ¿Cómo lo aprendí al ordenar y acumular datos? ¿Para qué me sirve en mi comunidad al comparar mi posición en un grupo? ¿Qué dificultades tuve con las frecuencias acumuladas? Cerramos afirmando que los cuantiles ubican a cada dato en su lugar. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la información estadística como base para decisiones justas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las frecuencias acumuladas, la ojiva, los cuartiles y los percentiles.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye la ojiva y determina cuartiles y percentiles de datos agrupados.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ubicamos cada dato en su lugar dentro del grupo.',
      'Construimos la ojiva y localizamos cuartiles y percentiles de datos escolares.',
      'investigativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Probabilidad de un evento: la regla de Laplace
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Probabilidad de un evento: la regla de Laplace';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Probabilidad de un evento: la regla de Laplace',
      'Introduce el espacio muestral, los casos favorables y posibles y la regla de Laplace para medir la certeza de que ocurra un suceso. Cierra el trimestre articulando la estadística con el azar cotidiano.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de juegos de azar cotidianos (lanzar un dado, sacar una carta, la rifa del curso), y contamos cuántos resultados nos favorecen frente a todos los resultados posibles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PROBABILIDAD DE UN EVENTO: espacio muestral, casos favorables y casos posibles con la regla de Laplace, para medir la certeza de que ocurra un suceso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un juego de azar propio calculando la probabilidad de ganar, y lo ponemos a prueba en una feria donde el curso compara lo teórico con lo experimental. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la probabilidad de un evento? ¿Cómo lo aprendí al analizar juegos de azar? ¿Para qué me sirve en mi comunidad al estimar riesgos y oportunidades? ¿Qué dificultades tuve al contar los casos posibles? Concluimos que la regla de Laplace mide lo probable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Participa con honestidad y respeto en los juegos y en sus reglas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el espacio muestral, los casos favorables y la regla de Laplace.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula la probabilidad de eventos simples aplicando la regla de Laplace.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos la certeza de que algo ocurra.',
      'Calculamos la probabilidad de eventos simples con la regla de Laplace.',
      'ludica',6,'basicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Funciones trigonométricas en el plano cartesiano y signos por cuadrante
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='Funciones trigonométricas en el plano cartesiano y signos por cuadrante';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'Funciones trigonométricas en el plano cartesiano y signos por cuadrante',
      'Extiende las razones trigonométricas a ángulos de cualquier cuadrante usando un punto del lado terminal y el radio vector. Establece los signos de las funciones en los cuatro cuadrantes para evaluar ángulos mayores a 90°.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos señales que cambian de signo al girar (el aspa de un molino de viento, un péndulo), y ubicamos un punto sobre la circunferencia para ver dónde el seno o el coseno se vuelven negativos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','FUNCIONES TRIGONOMÉTRICAS EN EL PLANO CARTESIANO: definición con un punto del lado terminal, radio vector y signos en los cuatro cuadrantes, para evaluar razones de ángulos mayores a 90°. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un mapa de signos por cuadrante con ejemplos de ángulos, y lo verificamos en plenaria evaluando funciones de ángulos de cada cuadrante. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las funciones en el plano cartesiano? ¿Cómo lo aprendí al ubicar puntos y radios vectores? ¿Para qué me sirve en mi comunidad al analizar giros completos? ¿Qué dificultades tuve con los signos por cuadrante? Sintetizamos que el cuadrante decide el signo de cada función. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra orden y atención al determinar signos y cuadrantes.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la definición de las funciones trigonométricas con un punto y sus signos por cuadrante.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Evalúa funciones trigonométricas de ángulos de cualquier cuadrante determinando su signo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cuadrante decide el signo de cada función.',
      'Evaluamos funciones de ángulos de cualquier cuadrante y determinamos su signo.',
      'investigativa',6,'tecnologicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Gráficas de las funciones trigonométricas: amplitud, período y desfase
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='Gráficas de las funciones trigonométricas: amplitud, período y desfase';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'Gráficas de las funciones trigonométricas: amplitud, período y desfase',
      'Estudia las gráficas de seno y coseno y sus parámetros de amplitud, período y desfase. Vincula las curvas trigonométricas con la modelización de fenómenos periódicos de la naturaleza y la tecnología.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos fenómenos que se repiten con regularidad (las estaciones del año, la corriente alterna que enciende un foco, un latido cardíaco), y dibujamos su sube y baja como una onda repetida. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','GRÁFICAS DE LAS FUNCIONES TRIGONOMÉTRICAS: amplitud, período y desfase de las curvas de seno y coseno, para modelar fenómenos periódicos de la naturaleza y la tecnología. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos con GeoGebra las gráficas de seno y coseno variando su amplitud y período, y presentamos qué fenómeno real modela cada curva. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las gráficas trigonométricas? ¿Cómo lo aprendí al graficar y variar parámetros? ¿Para qué me sirve en mi comunidad al describir ciclos y ondas? ¿Qué dificultades tuve con el período y el desfase? Concluimos que las ondas describen lo que se repite. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia la presencia de patrones periódicos en la naturaleza y la tecnología.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la amplitud, el período y el desfase en las gráficas de seno y coseno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Grafica funciones trigonométricas e interpreta sus parámetros en fenómenos periódicos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las ondas describen todo lo que se repite.',
      'Graficamos seno y coseno variando amplitud, período y desfase.',
      'creativa',6,'tecnologicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Resolución de triángulos rectángulos: alturas y distancias
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='Resolución de triángulos rectángulos: alturas y distancias';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'Resolución de triángulos rectángulos: alturas y distancias',
      'Aplica las razones trigonométricas y los ángulos de elevación y depresión a la resolución de triángulos rectángulos. Permite hallar alturas y distancias inaccesibles del entorno comunitario sin medirlas directamente.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Nos preguntamos cuánto mide la altura de un campanario, un cerro o un poste del barrio sin treparlo, y medimos el ángulo de elevación y la distancia hasta su base. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','RESOLUCIÓN DE TRIÁNGULOS RECTÁNGULOS: razones trigonométricas, ángulo de elevación y de depresión, para hallar lados y ángulos desconocidos y calcular alturas y distancias inaccesibles. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Construimos en grupos un teodolito casero y elaboramos un informe con las alturas calculadas de tres construcciones del entorno, socializándolo a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la resolución de triángulos rectángulos? ¿Cómo lo aprendí al medir ángulos y distancias? ¿Para qué me sirve en mi comunidad al calcular alturas inaccesibles? ¿Qué dificultades tuve al elegir la razón adecuada? Sintetizamos que la trigonometría mide lo que no alcanzamos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Trabaja con responsabilidad y precisión durante las mediciones de campo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende cómo resolver triángulos rectángulos con razones trigonométricas y ángulos de elevación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula alturas y distancias inaccesibles resolviendo triángulos rectángulos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos alturas que no podemos trepar.',
      'Resolvemos triángulos rectángulos para hallar alturas y distancias inaccesibles.',
      'productiva',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Resolución de triángulos oblicuángulos: ley de senos y ley de cosenos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='Resolución de triángulos oblicuángulos: ley de senos y ley de cosenos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'Resolución de triángulos oblicuángulos: ley de senos y ley de cosenos',
      'Desarrolla la ley de senos y la ley de cosenos para resolver triángulos sin ángulo recto, acutángulos y obtusángulos. Amplía la resolución de triángulos a la topografía de terrenos irregulares de la comunidad.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Analizamos terrenos y techos triangulares sin ángulo recto de la comunidad (un lote irregular, la cercha de un techo), y buscamos lados o ángulos que no podemos medir directamente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','RESOLUCIÓN DE TRIÁNGULOS OBLICUÁNGULOS: ley de senos y ley de cosenos, para hallar lados y ángulos de triángulos acutángulos y obtusángulos sin ángulo recto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos el levantamiento de un terreno triangular irregular del entorno aplicando ambas leyes, y presentamos sus medidas completas a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los triángulos oblicuángulos? ¿Cómo lo aprendí al medir terrenos irregulares? ¿Para qué me sirve en mi comunidad al calcular lados y ángulos? ¿Qué dificultades tuve al elegir entre las dos leyes? Concluimos que las leyes de senos y cosenos resuelven cualquier triángulo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la utilidad de la trigonometría en la topografía y la construcción local.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la ley de senos y la ley de cosenos y cuándo aplicar cada una.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve triángulos oblicuángulos aplicando las leyes de senos y de cosenos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cualquier triángulo se puede resolver, tenga o no ángulo recto.',
      'Hallamos lados y ángulos de triángulos oblicuángulos con las leyes de senos y cosenos.',
      'integrada',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Probabilidad y técnicas de conteo: eventos compuestos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='Probabilidad y técnicas de conteo: eventos compuestos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'Probabilidad y técnicas de conteo: eventos compuestos',
      'Articula las técnicas de conteo (permutaciones y combinaciones) con el cálculo de probabilidades de eventos compuestos. Permite contar casos favorables y posibles en situaciones con muchas configuraciones.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de situaciones con muchas configuraciones posibles (las claves de un candado, el orden de las letras de una palabra, las quinielas del fútbol), y contamos los casos con permutaciones y combinaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','PROBABILIDAD DE EVENTOS COMPUESTOS: técnicas de conteo con permutaciones y combinaciones aplicadas a los casos favorables y posibles, para calcular la probabilidad de sucesos complejos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un problema de probabilidad con técnicas de conteo tomado de un juego real, y lo resolvemos e intercambiamos con otro equipo para verificar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la probabilidad de eventos compuestos? ¿Cómo lo aprendí al contar con permutaciones y combinaciones? ¿Para qué me sirve en mi comunidad al valorar sorteos y claves? ¿Qué dificultades tuve al distinguir permutación de combinación? Cerramos afirmando que contar bien es calcular la probabilidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra rigor y perseverancia al analizar situaciones con muchos casos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el uso de técnicas de conteo en el cálculo de probabilidades de eventos compuestos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula probabilidades de eventos compuestos aplicando permutaciones y combinaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Contar bien es el primer paso para calcular la probabilidad.',
      'Calculamos probabilidades de eventos compuestos usando permutaciones y combinaciones.',
      'investigativa',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Distancia entre dos puntos y punto medio en el plano cartesiano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='Distancia entre dos puntos y punto medio en el plano cartesiano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'Distancia entre dos puntos y punto medio en el plano cartesiano',
      'Introduce la geometría analítica del plano: sistema de coordenadas rectangulares, distancia entre dos puntos y punto medio de un segmento. Cierra el trimestre midiendo y ubicando posiciones con coordenadas.',
      2, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Usamos la ubicación por coordenadas de un pedido por delivery (dos direcciones del barrio sobre un plano cuadriculado), y buscamos qué tan lejos están y cuál es el punto que las separa por igual. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','DISTANCIA Y PUNTO MEDIO EN EL PLANO: sistema de coordenadas rectangulares, fórmula de la distancia entre dos puntos y del punto medio de un segmento, para medir y ubicar posiciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un mapa cartesiano del barrio con puntos clave y calculamos distancias y puntos medios entre ellos, presentándolo como guía de rutas a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la distancia y el punto medio? ¿Cómo lo aprendí al ubicar puntos en coordenadas? ¿Para qué me sirve en mi comunidad al planificar rutas y ubicaciones? ¿Qué dificultades tuve con la fórmula de la distancia? Sintetizamos que el plano cartesiano mide el espacio con números. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el uso de coordenadas para orientarse en su territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las fórmulas de la distancia entre dos puntos y del punto medio de un segmento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula distancias y puntos medios entre pares de puntos del plano cartesiano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El plano cartesiano mide el espacio con números.',
      'Calculamos distancias y puntos medios entre pares de puntos del plano.',
      'productiva',6,'tecnologicos','bs_0_10',8,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Identidades trigonométricas fundamentales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='Identidades trigonométricas fundamentales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'Identidades trigonométricas fundamentales',
      'Estudia las identidades trigonométricas fundamentales: recíprocas, de cociente y pitagóricas. Permite transformar y simplificar expresiones trigonométricas en otras equivalentes, base de la trigonometría analítica.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos de ondas que representan lo mismo de formas distintas (el sonido de un instrumento, un electrocardiograma), y comprobamos que sen²α + cos²α siempre da uno para cualquier ángulo que probemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','IDENTIDADES TRIGONOMÉTRICAS FUNDAMENTALES: identidades recíprocas, de cociente y pitagóricas, para transformar y simplificar expresiones trigonométricas en otras equivalentes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en parejas un formulario ilustrado de las identidades fundamentales con una demostración propia, y lo usamos en un reto de simplificación con todo el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las identidades fundamentales? ¿Cómo lo aprendí al comprobarlas con distintos ángulos? ¿Para qué me sirve en mi comunidad al simplificar cálculos? ¿Qué dificultades tuve al demostrarlas? Concluimos que una identidad conserva el valor bajo otra forma. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Muestra curiosidad y rigor al verificar y demostrar igualdades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las identidades recíprocas, de cociente y pitagóricas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Demuestra y simplifica expresiones aplicando las identidades trigonométricas fundamentales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una identidad conserva el valor aunque cambie la forma.',
      'Demostramos y simplificamos expresiones con las identidades fundamentales.',
      'investigativa',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Identidades de la suma y diferencia de dos ángulos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='Identidades de la suma y diferencia de dos ángulos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'Identidades de la suma y diferencia de dos ángulos',
      'Desarrolla las fórmulas del seno, coseno y tangente de la suma y diferencia de dos ángulos. Permite hallar razones de ángulos no notables expresándolos como suma o resta de ángulos conocidos.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Nos preguntamos cómo calcular el seno de 75° sin calculadora, y descubrimos que podemos escribirlo como la suma de dos ángulos notables (45° + 30°) que ya conocemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','IDENTIDADES DE LA SUMA Y DIFERENCIA DE DOS ÁNGULOS: fórmulas del seno, coseno y tangente de (α ± β), para hallar razones de ángulos expresados como suma o resta de otros conocidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos una tabla de razones de ángulos no notables obtenidas con las fórmulas de suma y diferencia, y la verificamos comparando con la calculadora en plenaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las identidades de suma y diferencia? ¿Cómo lo aprendí al descomponer ángulos? ¿Para qué me sirve en mi comunidad al calcular razones nuevas? ¿Qué dificultades tuve con los signos de las fórmulas? Sintetizamos que todo ángulo puede construirse desde otros conocidos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra perseverancia y orden al aplicar fórmulas encadenadas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las fórmulas del seno, coseno y tangente de la suma y diferencia de ángulos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula razones de ángulos no notables aplicando las identidades de suma y diferencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo ángulo puede construirse desde otros que ya conocemos.',
      'Calculamos razones de ángulos no notables con las fórmulas de suma y diferencia.',
      'integrada',6,'basicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ecuaciones trigonométricas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='Ecuaciones trigonométricas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'Ecuaciones trigonométricas',
      'Aborda las ecuaciones trigonométricas, sus raíces o soluciones y el uso de identidades y factorización para resolverlas. Permite hallar los ángulos que verifican una condición trigonométrica dada.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Partimos del ángulo con que se lanza un objeto para alcanzar un blanco (una jabalina, el tiro parabólico de un videojuego), y buscamos qué ángulo cumple una condición trigonométrica dada. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ECUACIONES TRIGONOMÉTRICAS: igualdades con funciones trigonométricas, raíces o soluciones y uso de identidades y factorización, para hallar los ángulos que verifican la ecuación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un conjunto de ecuaciones trigonométricas del contexto deportivo con su solución, y organizamos un reto por estaciones que todo el curso resuelve. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre las ecuaciones trigonométricas? ¿Cómo lo aprendí al buscar el ángulo de lanzamiento? ¿Para qué me sirve en mi comunidad al resolver problemas de ángulos? ¿Qué dificultades tuve al despejar la función? Concluimos que solo ciertos ángulos satisfacen la ecuación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Actúa con rigor y autocontrol al verificar cada solución encontrada.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende qué son las raíces de una ecuación trigonométrica y cómo resolverla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve ecuaciones trigonométricas usando identidades, factorización y verificación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Solo ciertos ángulos satisfacen la ecuación.',
      'Hallamos los ángulos que resuelven una ecuación trigonométrica.',
      'ludica',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La recta en el plano: pendiente y ecuación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='La recta en el plano: pendiente y ecuación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'La recta en el plano: pendiente y ecuación',
      'Estudia la pendiente como razón de cambio, la ecuación de la recta y la relación entre rectas paralelas y perpendiculares. Amplía la geometría analítica del plano hacia el modelado de trayectorias e inclinaciones.',
      4, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Observamos inclinaciones constantes del entorno (una rampa de acceso, un cable del teleférico, un canal de riego), y medimos cuánto sube por cada tramo horizontal para hallar su inclinación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','LA RECTA EN EL PLANO: pendiente como razón de cambio, ecuación de la recta y rectas paralelas y perpendiculares, para describir trayectorias e inclinaciones constantes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos las ecuaciones de las rectas que modelan rampas y cables reales del entorno, y presentamos en un panel cómo su pendiente describe la inclinación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre la pendiente y la ecuación de la recta? ¿Cómo lo aprendí al medir inclinaciones reales? ¿Para qué me sirve en mi comunidad al diseñar rampas y canales? ¿Qué dificultades tuve al hallar la ecuación? Sintetizamos que la pendiente traduce la inclinación en un número. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la geometría analítica en el diseño de obras de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la pendiente, la ecuación de la recta y la relación entre rectas paralelas y perpendiculares.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Determina la pendiente y la ecuación de rectas que modelan situaciones reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La pendiente traduce la inclinación en un número.',
      'Hallamos la pendiente y la ecuación de rectas que modelan inclinaciones reales.',
      'productiva',6,'tecnologicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Área de un triángulo cualquiera con razones trigonométricas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='Área de un triángulo cualquiera con razones trigonométricas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'Área de un triángulo cualquiera con razones trigonométricas',
      'Aplica la fórmula del área de un triángulo en función de dos lados y el ángulo comprendido entre ellos. Permite medir superficies triangulares del entorno sin conocer la altura, articulando trigonometría y producción.',
      1, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Necesitamos calcular la superficie de un terreno triangular sin conocer su altura (un sembradío o lote de la comunidad), pero sí dos de sus lados y el ángulo que forman entre ellos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','ÁREA DE UN TRIÁNGULO CON TRIGONOMETRÍA: fórmula del área en función de dos lados y el ángulo comprendido, para medir superficies triangulares sin necesidad de conocer la altura. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos el cálculo del área de un terreno triangular real midiendo dos lados y su ángulo, y presentamos el resultado en metros cuadrados a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre el área con trigonometría? ¿Cómo lo aprendí al medir lados y ángulos? ¿Para qué me sirve en mi comunidad al calcular superficies de terrenos? ¿Qué dificultades tuve al identificar el ángulo comprendido? Concluimos que el seno del ángulo permite hallar el área. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Trabaja con cuidado y responsabilidad al medir terrenos comunitarios.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende la fórmula del área de un triángulo en función de dos lados y el ángulo comprendido.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula el área de triángulos cualesquiera aplicando razones trigonométricas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El seno del ángulo también calcula superficies.',
      'Calculamos el área de terrenos triangulares con dos lados y su ángulo.',
      'productiva',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Modelos trigonométricos periódicos aplicados al contexto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='Modelos trigonométricos periódicos aplicados al contexto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'Modelos trigonométricos periódicos aplicados al contexto',
      'Proyecto integrador que ajusta funciones seno y coseno con amplitud, período y desplazamiento a datos reales de fenómenos cíclicos. Cierra el año usando la trigonometría para describir y predecir lo que se repite en el tiempo.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Recolectamos datos que se repiten cada año en el calendario agrícola andino (horas de luz solar por mes, temperaturas, épocas de lluvia y siembra), y observamos su forma de onda al graficarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','MODELOS TRIGONOMÉTRICOS PERIÓDICOS: ajuste de funciones seno y coseno con amplitud, período y desplazamiento a datos reales, para describir y predecir fenómenos cíclicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Elaboramos en grupos un modelo trigonométrico de un fenómeno cíclico local con GeoGebra y una breve predicción, y lo exponemos en una feria a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','¿Qué aprendí sobre los modelos trigonométricos periódicos? ¿Cómo lo aprendí al ajustar curvas a datos reales? ¿Para qué me sirve en mi comunidad al predecir fenómenos cíclicos? ¿Qué dificultades tuve al ajustar los parámetros? Cerramos afirmando que la trigonometría modela lo que se repite en el tiempo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Colabora con creatividad y compromiso en el modelado de fenómenos reales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende cómo las funciones seno y coseno modelan fenómenos periódicos del entorno.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye modelos trigonométricos de fenómenos cíclicos y realiza predicciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La trigonometría modela lo que se repite en el tiempo.',
      'Ajustamos funciones seno y coseno a datos cíclicos de nuestro entorno.',
      'cultural',6,'tecnologicos','bs_0_10',12,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
