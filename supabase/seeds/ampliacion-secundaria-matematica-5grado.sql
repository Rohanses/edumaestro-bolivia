-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Matemática · 5° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Medición angular: grados, radianes y longitud de arco
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Medición angular: grados, radianes y longitud de arco';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Medición angular: grados, radianes y longitud de arco',
      'El ángulo trigonométrico y la medida angular. Sistemas de medición: sexagesimal y circular (radianes). Conversión entre sistemas. Longitud de arco y área del sector circular. Problemas aplicados al contexto y la tecnología.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Medimos giros reales: cuánto gira la rueda de una bicicleta al avanzar un metro, cuánto barre el limpiaparabrisas, qué ángulo recorre la manecilla del reloj en 20 minutos. Expresamos cada giro en vueltas y en grados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos el ÁNGULO TRIGONOMÉTRICO, los sistemas SEXAGESIMAL y CIRCULAR con el RADIÁN, la CONVERSIÓN entre ambos, y las fórmulas de LONGITUD DE ARCO y ÁREA DEL SECTOR CIRCULAR con sus aplicaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante resuelve un problema real de giro (rueda, engranaje, riego por aspersión) calculando el arco recorrido y el área barrida, y presenta la conversión completa entre grados y radianes. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los radianes? ¿Cómo lo aprendí: midiendo giros reales? ¿Para qué sirve la longitud de arco en las máquinas? ¿Qué dificultades tuve con las conversiones? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora la precisión de la medida angular en la técnica y la vida diaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende el radián y las fórmulas de arco y sector circular.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Convierte entre grados y radianes y calcula arcos y sectores en problemas reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Dos maneras de medir el giro.',
      'Grados y radianes con conversiones, longitud de arco y sector circular.',
      'investigativa',6,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Estadística descriptiva: tablas de frecuencia y medidas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=1
      AND titulo='Estadística descriptiva: tablas de frecuencia y medidas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',1,
      'Estadística descriptiva: tablas de frecuencia y medidas',
      'Definiciones fundamentales de estadística. Recolección y organización de datos. Variables cuantitativas y cualitativas. Tablas de frecuencia y gráficos. Medidas de tendencia central. Cuartiles, deciles y percentiles. Medidas de dispersión. Manejo de datos en Excel.',
      4, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Levantamos una encuesta real en el curso o la comunidad (horas de sueño, uso del celular, gastos semanales), recolectamos los datos y los organizamos en bruto: ¿qué historia parecen contar? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos los TIPOS DE VARIABLE, las TABLAS DE FRECUENCIA con sus gráficos, las MEDIDAS DE TENDENCIA CENTRAL (media, mediana, moda), los CUARTILES, DECILES y PERCENTILES, y las MEDIDAS DE DISPERSIÓN (rango, varianza, desviación estándar), calculándolas también en EXCEL. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos elaboramos el informe estadístico de la encuesta: tabla de frecuencias, dos gráficos en Excel, las medidas calculadas y una conclusión honesta sobre lo que los datos permiten (y no permiten) afirmar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la estadística descriptiva? ¿Cómo lo aprendí: con datos propios? ¿Para qué sirven los percentiles y la dispersión? ¿Qué dificultades tuve al interpretar? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Asume honestidad y responsabilidad en el manejo de datos de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las medidas de tendencia central, posición y dispersión.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Organiza datos reales en tablas y gráficos y calcula medidas con Excel.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los datos hablan de nosotros.',
      'Del dato crudo a la decisión: frecuencias, medidas de tendencia, cuartiles y dispersión con Excel.',
      'investigativa',6,'tecnologicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Análisis combinatorio: permutaciones, variaciones y combinaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='Análisis combinatorio: permutaciones, variaciones y combinaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'Análisis combinatorio: permutaciones, variaciones y combinaciones',
      'Principios básicos de conteo. El factorial y sus propiedades. Permutaciones simples y con repetición. Variaciones simples y con repetición. Combinaciones simples y números combinatorios. El binomio de Newton. Problemas del contexto.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Resolvemos desafíos de conteo del mundo real: ¿de cuántas formas se arma la directiva del curso?, ¿cuántas placas de auto existen?, ¿cuántas combinaciones tiene un candado? Probamos contando a mano hasta que se vuelve imposible. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos los PRINCIPIOS DE CONTEO, el FACTORIAL, las PERMUTACIONES y VARIACIONES simples y con repetición, las COMBINACIONES con los números combinatorios, y su relación con el BINOMIO DE NEWTON y el triángulo de Pascal. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada equipo diseña tres problemas de conteo de la vida de la comunidad (elecciones, menús, fixture del campeonato), identifica qué técnica corresponde a cada uno y presenta las soluciones justificadas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí del análisis combinatorio? ¿Cómo lo aprendí: contando casos reales? ¿Para qué sirve distinguir permutación de combinación? ¿Qué dificultades tuve al elegir la técnica? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora el razonamiento sistemático frente al conteo intuitivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Distingue permutaciones, variaciones y combinaciones y sus fórmulas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Resuelve problemas de conteo del contexto eligiendo la técnica adecuada.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Contar sin contar uno por uno.',
      'Técnicas de conteo del factorial al binomio de Newton con situaciones reales.',
      'investigativa',6,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · División de segmentos y área de polígonos en el plano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=2
      AND titulo='División de segmentos y área de polígonos en el plano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',2,
      'División de segmentos y área de polígonos en el plano',
      'Sistemas de coordenadas rectangulares y su relación con los saberes ancestrales. Distancia entre dos puntos. División de un segmento en una razón dada. Área de un polígono por coordenadas. Problemas aplicados al contexto y la tecnología.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Dibujamos el croquis de un terreno o cancha de la comunidad sobre un plano con coordenadas y nos preguntamos como agrimensores: ¿cuánto mide cada lado?, ¿dónde poner un poste que divida el lindero en cierta proporción?, ¿cuál es el área? (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las COORDENADAS RECTANGULARES (y su eco en los trazados ancestrales), la DISTANCIA entre dos puntos, la DIVISIÓN DE UN SEGMENTO en una razón dada y el cálculo del ÁREA DE UN POLÍGONO por el método de las coordenadas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos calculamos el perímetro y el área de un espacio real de la escuela o el barrio a partir de sus coordenadas medidas, y ubicamos el punto que divide un lado en una razón pedida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de la geometría con coordenadas? ¿Cómo lo aprendí: midiendo terrenos? ¿Para qué sirve en la agrimensura y la construcción? ¿Qué dificultades tuve con la fórmula del área? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Valora los saberes ancestrales y técnicos de la medición de la tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las fórmulas de distancia, división de segmentos y área por coordenadas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Calcula distancias, puntos de división y áreas de polígonos reales en el plano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Agrimensores del plano.',
      'Distancias, puntos de división y áreas de terrenos calculadas con coordenadas.',
      'productiva',6,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Identidades de ángulo doble y mitad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='Identidades de ángulo doble y mitad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'Identidades de ángulo doble y mitad',
      'Identidades de la suma y diferencia de dos ángulos. Identidades del ángulo doble y del ángulo mitad. Transformación de suma a producto y de producto a suma. Demostración de identidades trigonométricas. Problemas aplicados.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Calculamos el seno de 75 grados sin calculadora: ¿se podrá con lo que sabemos de 30 y 45? Probamos hipótesis (¿será la suma de los senos?) y las verificamos numéricamente, descubriendo que necesitamos fórmulas nuevas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las IDENTIDADES de la SUMA Y DIFERENCIA de ángulos, deducimos el ÁNGULO DOBLE y el ÁNGULO MITAD, y las transformaciones de SUMA A PRODUCTO, aplicándolas a la DEMOSTRACIÓN de identidades trigonométricas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','Cada estudiante demuestra dos identidades trigonométricas usando ángulo doble o mitad, y calcula valores exactos de ángulos no notables (15, 75, 105 grados) presentando el proceso completo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las identidades de ángulo doble y mitad? ¿Cómo lo aprendí: conjeturando y verificando? ¿Para qué sirven en la física y la ingeniería? ¿Qué dificultades tuve al demostrar? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Aprecia el rigor y la elegancia de las demostraciones matemáticas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Comprende las identidades de suma, ángulo doble y ángulo mitad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Demuestra identidades y calcula valores exactos de ángulos no notables.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El álgebra de los ángulos.',
      'De la suma de ángulos al ángulo doble y mitad, con demostraciones elegantes.',
      'investigativa',6,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Laboratorio matemático: GeoGebra y ajedrez V
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Matemática' AND grado='5°' AND trimestre=3
      AND titulo='Laboratorio matemático: GeoGebra y ajedrez V';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Matemática','5°',3,
      'Laboratorio matemático: GeoGebra y ajedrez V',
      'GeoGebra: gráficas en estadística, trigonometría y geometría analítica. Taller de pensamiento lógico: ajedrez V (combinaciones y mates) y ejercicios de razonamiento. Consolidación digital de los aprendizajes del año.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Práctica','Graficamos en GeoGebra las funciones trigonométricas del año y jugamos con sus parámetros (amplitud, período); luego cargamos los datos de nuestra encuesta estadística y generamos sus gráficos. Cerramos con retos de ajedrez de combinaciones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Teoría','Sistematizamos las herramientas de GEOGEBRA para GRAFICAR funciones TRIGONOMÉTRICAS, objetos de GEOMETRÍA ANALÍTICA y datos ESTADÍSTICOS, y las estrategias de COMBINACIONES Y MATES del ajedrez de nivel cinco. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Producción','En equipos montamos una galería digital: una gráfica trigonométrica animada, un gráfico estadístico de datos reales y un problema de combinación de ajedrez propuesto al curso con su solución. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí graficando en GeoGebra? ¿Cómo lo aprendí: experimentando con los parámetros? ¿Para qué sirve visualizar funciones y datos? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SER','Demuestra curiosidad y colaboración en la exploración digital.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','SABER','Reconoce las herramientas de graficación trigonométrica, analítica y estadística.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Secundaria','Matemática','HACER','Construye gráficas dinámicas en GeoGebra y resuelve combinaciones de ajedrez.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El observatorio de las funciones.',
      'GeoGebra para estadística, trigonometría y analítica, con ajedrez V.',
      'ludica',6,'tecnologicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
