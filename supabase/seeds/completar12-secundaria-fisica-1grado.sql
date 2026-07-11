-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Física · 1° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Naturales, 1° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Magnitudes e instrumentos de medición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='Magnitudes e instrumentos de medición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'Magnitudes e instrumentos de medición',
      'Profundiza en las magnitudes fundamentales del Sistema Internacional (longitud, masa, tiempo) y el uso correcto de instrumentos como regla, balanza, cronómetro y flexómetro. Sirve para medir con precisión en la vida diaria y el trabajo.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de una feria del barrio donde vendedores pesan y miden productos (papa por arroba, tela por metro, chuño por libra) y comparamos sus resultados con nuestros instrumentos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las MAGNITUDES FUNDAMENTALES: longitud, masa y tiempo, sus unidades del Sistema Internacional y los instrumentos que las miden, para registrar datos confiables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una tabla de mediciones de objetos del aula con regla, balanza y cronómetro, y la presentamos comparando la precisión de cada instrumento. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre medir magnitudes? ¿Cómo lo aprendí al usar los instrumentos? ¿Para qué me sirve medir bien en mi comunidad? ¿Qué dificultades tuve al registrar datos? Medir con exactitud es la base de toda ciencia y de un comercio justo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asumimos con honestidad el registro fiel de las mediciones realizadas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Identificamos las magnitudes fundamentales y sus unidades en el Sistema Internacional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Utilizamos instrumentos de medición aplicando la técnica correcta de lectura.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos nuestro mundo con exactitud.',
      'Reconocemos magnitudes y usamos instrumentos para medir con precisión.',
      'investigativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Notación científica y conversión de unidades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='Notación científica y conversión de unidades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'Notación científica y conversión de unidades',
      'Aborda la escritura de números muy grandes o muy pequeños con notación científica y la conversión entre múltiplos y submúltiplos (kilómetros a metros, gramos a kilogramos). Sirve para manejar cantidades de distintas escalas.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de datos reales de nuestro entorno (la distancia de Oruro a La Paz en km, el tamaño de un microorganismo, la masa de un grano de quinua) y notamos lo difícil que es escribirlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la NOTACIÓN CIENTÍFICA: potencias de diez, prefijos del Sistema Internacional (kilo, mili, micro) y factores de conversión, para expresar y comparar cantidades con orden. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en parejas una cartilla de conversiones con distancias y masas bolivianas, y la exponemos ante el curso explicando cada equivalencia obtenida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre notación científica? ¿Cómo lo aprendí resolviendo conversiones? ¿Para qué me sirve al leer datos de mi región? ¿Qué dificultades tuve con las potencias de diez? Ordenar las cantidades nos ayuda a comprender lo grande y lo pequeño del universo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos el orden y la precisión al expresar cantidades numéricas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos la notación científica y los factores de conversión de unidades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Convertimos unidades entre múltiplos y submúltiplos del Sistema Internacional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Escribimos lo enorme y lo diminuto.',
      'Expresamos cantidades con notación científica y convertimos unidades.',
      'investigativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Estados de la materia y cambios de estado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='Estados de la materia y cambios de estado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'Estados de la materia y cambios de estado',
      'Profundiza en los estados sólido, líquido y gaseoso y en los cambios de estado (fusión, evaporación, solidificación, condensación) según la temperatura. Sirve para explicar fenómenos cotidianos del clima altiplánico.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la elaboración tradicional del chuño, donde la papa se congela de noche y se deshidrata de día, y observamos cómo el agua cambia de estado con las heladas del altiplano. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los ESTADOS DE LA MATERIA: sólido, líquido y gaseoso, y los cambios de estado por variación de temperatura, para explicar procesos naturales y productivos de nuestra región. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos con la comunidad un esquema del ciclo del agua local y un experimento de fusión y evaporación, y lo compartimos relaciónándolo con el clima del lugar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre los estados de la materia? ¿Cómo lo aprendí observando el chuño y el agua? ¿Para qué me sirve entenderlo en mi comunidad? ¿Qué dificultades tuve al explicar los cambios? La materia se transforma constantemente según la energía que recibe. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Respetamos los saberes ancestrales que aprovechan los cambios de estado.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Explicamos los estados de la materia y sus cambios según la temperatura.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Realizamos experimentos que evidencian la fusión y la evaporación del agua.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La materia cambia con el frío y el calor.',
      'Observamos cómo la materia pasa de un estado a otro.',
      'investigativa',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La densidad y su medición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='La densidad y su medición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'La densidad y su medición',
      'Aborda la densidad como relación entre masa y volumen y su cálculo experimental, distinguiendo por qué unos cuerpos flotan y otros se hunden. Sirve para reconocer materiales y controlar su calidad.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de una comparación cotidiana (un trozo de madera y una piedra en un balde de agua, aceite y agua que no se mezclan) y nos preguntamos por qué unos suben y otros bajan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la DENSIDAD: la relación entre masa y volumen, su fórmula y sus unidades, para distinguir materiales y comprender la flotación de los cuerpos en un líquido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una columna de líquidos de distinta densidad (agua, aceite, miel) y medimos objetos, presentando una ficha con los valores de densidad calculados. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre la densidad? ¿Cómo lo aprendí midiendo masa y volumen? ¿Para qué me sirve reconocer materiales en mi entorno? ¿Qué dificultades tuve al calcularla? La densidad nos ayuda a identificar y aprovechar mejor los materiales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Mostramos rigor al medir y registrar la masa y el volumen.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Definimos la densidad como la relación entre masa y volumen de un cuerpo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calculamos la densidad de objetos a partir de mediciones experimentales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Descubrimos por qué unos cuerpos flotan.',
      'Calculamos la densidad relacionando masa y volumen.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Rapidez, velocidad y aceleración
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='Rapidez, velocidad y aceleración';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'Rapidez, velocidad y aceleración',
      'Profundiza en la diferencia entre rapidez y velocidad y en la aceleración como cambio de velocidad, con sus fórmulas y unidades. Sirve para describir cuantitativamente el movimiento del transporte cotidiano.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del recorrido de una movilidad o el minibús que tomamos cada día y cronometramos el tiempo y la distancia de un tramo para calcular a qué rapidez avanza. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la RAPIDEZ, VELOCIDAD Y ACELERACIÓN: sus fórmulas, unidades y diferencias, para describir con números cómo cambia la posición de los cuerpos en el tiempo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una tabla con la rapidez de distintos desplazamientos del patio y trazamos una gráfica de distancia y tiempo que exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre rapidez y velocidad? ¿Cómo lo aprendí midiendo desplazamientos? ¿Para qué me sirve en el transporte de mi ciudad? ¿Qué dificultades tuve al calcular la aceleración? Describir el movimiento con números nos permite predecirlo y cuidarnos en las vías. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asumimos actitudes de seguridad vial al analizar la velocidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Diferenciamos rapidez, velocidad y aceleración con sus respectivas unidades.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Calculamos la rapidez de un móvil a partir de la distancia y el tiempo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos qué tan rápido nos movemos.',
      'Distinguimos rapidez, velocidad y aceleración en el movimiento.',
      'investigativa',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Movimiento rectilíneo uniforme
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='Movimiento rectilíneo uniforme';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'Movimiento rectilíneo uniforme',
      'Aborda el movimiento rectilíneo uniforme, su ecuación y la interpretación de gráficas de posición y tiempo. Sirve para modelar desplazamientos a velocidad constante y anticipar tiempos de llegada.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de un objeto que rueda parejo por una rampa suave o de un ciclista que pedalea a paso constante por la avenida, y anotamos cómo avanza en tramos iguales de tiempo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el MOVIMIENTO RECTILÍNEO UNIFORME: velocidad constante, su ecuación y las gráficas de posición y tiempo, para predecir dónde estará un cuerpo en cada instante. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en parejas un experimento con una canica sobre una regla acanalada, tomamos datos y construimos una gráfica de posición y tiempo que interpretamos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre el movimiento uniforme? ¿Cómo lo aprendí midiendo tramos iguales? ¿Para qué me sirve al calcular tiempos de viaje? ¿Qué dificultades tuve al leer la gráfica? Un movimiento parejo nos deja anticipar con confianza dónde estará un cuerpo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Trabajamos con constancia y honestidad en la toma de datos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos el movimiento rectilíneo uniforme y su representación gráfica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Interpretamos gráficas de posición y tiempo de un móvil uniforme.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El movimiento parejo se puede predecir.',
      'Analizamos el movimiento a velocidad constante con gráficas.',
      'creativa',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El peso y la fuerza de gravedad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='El peso y la fuerza de gravedad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'El peso y la fuerza de gravedad',
      'Profundiza en la diferencia entre masa y peso y en la fuerza de gravedad que atrae los cuerpos hacia la Tierra. Sirve para comprender por qué caen los objetos y cómo se mide el peso con el dinamómetro.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la caída de una fruta madura del árbol y de cargar bultos en la feria, y notamos que unos objetos pesan más que otros aunque parezcan del mismo tamaño. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el PESO Y LA GRAVEDAD: la masa como cantidad de materia, el peso como fuerza gravitatoria y su medición con el dinamómetro, para distinguir estos conceptos que solemos confundir. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un dinamómetro casero con liga o resorte, medimos el peso de varios objetos y presentamos una tabla comparando su masa y su peso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre el peso y la gravedad? ¿Cómo lo aprendí construyendo un dinamómetro? ¿Para qué me sirve al cargar y pesar en mi comunidad? ¿Qué dificultades tuve al distinguir masa y peso? La gravedad es una fuerza invisible que ordena la vida en la Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos la curiosidad al explicar fenómenos cotidianos con la ciencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Distinguimos masa y peso y comprendemos la fuerza de gravedad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Medimos el peso de los cuerpos utilizando un dinamómetro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La gravedad nos mantiene en el suelo.',
      'Diferenciamos masa y peso, y medimos fuerzas con el dinamómetro.',
      'investigativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La fuerza de rozamiento
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=1
      AND titulo='La fuerza de rozamiento';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',1,
      'La fuerza de rozamiento',
      'Aborda la fuerza de rozamiento entre superficies, sus efectos útiles y perjudiciales y las formas de aumentarla o reducirla. Sirve para entender el frenado, el desgaste y la lubricación de herramientas y transporte.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de situaciones diarias (un zapato que resbala en piso mojado, el freno de la bicicleta, aceitar una bisagra chirriante) y comparamos qué superficies frenan más el movimiento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la FUERZA DE ROZAMIENTO: su origen entre superficies, sus efectos útiles y perjudiciales y cómo aumentarla o reducirla, para aprovecharla en herramientas y transporte. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un experimento deslizando un bloque sobre distintas superficies (lija, tela, vidrio), medimos el esfuerzo y presentamos conclusiones sobre el rozamiento. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre el rozamiento? ¿Cómo lo aprendí comparando superficies? ¿Para qué me sirve en el mantenimiento de máquinas? ¿Qué dificultades tuve al medir el esfuerzo? El rozamiento puede ser aliado o estorbo según sepamos controlarlo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asumimos con responsabilidad el cuidado y mantenimiento de herramientas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Explicamos la fuerza de rozamiento y sus efectos útiles y perjudiciales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Comparamos el rozamiento de distintas superficies mediante la experimentación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El roce que frena y también ayuda.',
      'Reconocemos la fuerza de rozamiento y sus efectos.',
      'productiva',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La palanca y sus géneros
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='La palanca y sus géneros';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'La palanca y sus géneros',
      'Profundiza en la palanca como máquina simple, sus tres géneros y el equilibrio entre fuerza y resistencia según el punto de apoyo. Sirve para explicar herramientas del trabajo cotidiano y multiplicar la fuerza.',
      2, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de herramientas del hogar y del campo (la carretilla, las tijeras, el alicate, la barreta para levantar piedras) y notamos cómo con poco esfuerzo movemos cargas grandes. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la PALANCA: el punto de apoyo, la fuerza y la resistencia, y sus tres géneros, para comprender cómo esta máquina simple multiplica nuestro esfuerzo en el trabajo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en parejas una palanca con una regla y un lápiz de apoyo, buscamos el equilibrio con distintas cargas y presentamos un cartel clasificando herramientas por género. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre la palanca? ¿Cómo lo aprendí equilibrando cargas? ¿Para qué me sirve al usar herramientas en mi comunidad? ¿Qué dificultades tuve al hallar el equilibrio? Las máquinas simples multiplican la fuerza que nuestras manos no alcanzan. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos el ingenio de las herramientas creadas por el trabajo humano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Identificamos los géneros de la palanca y sus elementos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construimos una palanca y hallamos el equilibrio entre fuerza y resistencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Con una palanca movemos lo pesado.',
      'Estudiamos la palanca y sus géneros para multiplicar la fuerza.',
      'productiva',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Poleas y plano inclinado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='Poleas y plano inclinado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'Poleas y plano inclinado',
      'Aborda la polea y el plano inclinado como máquinas simples y la ventaja mecánica que ofrecen para levantar y trasladar cargas. Sirve para entender construcciones, rampas y sistemas de izado del entorno.',
      3, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de escenas del entorno (un balde que sube por la polea de un pozo, tablones que sirven de rampa para subir bultos a un camión) y comparamos el esfuerzo con y sin estas ayudas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las POLEAS Y EL PLANO INCLINADO: su funcionamiento y la ventaja mecánica que brindan, para levantar y trasladar cargas pesadas con menor esfuerzo en obras y transporte. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un modelo con una polea fija y una rampa, medimos la fuerza necesaria en cada caso y exponemos cuál facilita más el trabajo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre poleas y rampas? ¿Cómo lo aprendí comparando esfuerzos? ¿Para qué me sirve en la construcción de mi comunidad? ¿Qué dificultades tuve al medir la fuerza? Las máquinas simples hacen posible lo que sería muy pesado a mano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Cooperamos en equipo para resolver desafíos prácticos con máquinas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos la ventaja mecánica de la polea y el plano inclinado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construimos modelos de polea y rampa y medimos el esfuerzo requerido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Subimos cargas con menos esfuerzo.',
      'Analizamos poleas y planos inclinados y su ventaja mecánica.',
      'productiva',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Energía cinética y energía potencial
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='Energía cinética y energía potencial';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'Energía cinética y energía potencial',
      'Profundiza en la energía cinética del movimiento y la energía potencial almacenada por la posición, y en su transformación mutua. Sirve para explicar caídas, saltos y el aprovechamiento del agua de las alturas.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del agua que baja de las montañas hacia una represa y de una piedra que soltamos desde lo alto, y observamos cómo la altura se convierte en movimiento al caer. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la ENERGÍA CINÉTICA Y POTENCIAL: la energía del movimiento y la almacenada por la posición o altura, para comprender cómo una se transforma en la otra sin perderse. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un experimento soltando una canica por una rampa hacia un objeto, medimos su alcance según la altura y presentamos la relación observada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre energía cinética y potencial? ¿Cómo lo aprendí variando la altura? ¿Para qué me sirve al comprender las hidroeléctricas? ¿Qué dificultades tuve al relacionarlas? La energía se transforma sin desaparecer, moviendo el mundo que nos rodea. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Reflexionamos sobre el uso responsable de la energía en la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Diferenciamos energía cinética y potencial y su transformación mutua.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Relacionamos la altura de un cuerpo con la energía de su movimiento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La energía que se mueve y la que espera.',
      'Distinguimos energía cinética y potencial y su transformación.',
      'investigativa',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Fuentes de energía renovables y no renovables
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='Fuentes de energía renovables y no renovables';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'Fuentes de energía renovables y no renovables',
      'Aborda las fuentes de energía renovables (solar, hidráulica, eólica) y no renovables (gas, petróleo) y su impacto ambiental. Sirve para valorar el uso sostenible de los recursos energéticos de Bolivia.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la energía que llega a nuestra casa y comunidad (el gas de la garrafa, la luz de la represa, el sol sobre los techos) y conversamos sobre cuáles se agotan y cuáles no. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las FUENTES DE ENERGÍA: renovables como la solar, hidráulica y eólica, y no renovables como el gas y el petróleo, para valorar su impacto y el uso sostenible en Bolivia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos con la comunidad un mural que clasifica las fuentes de energía del país y proponemos, en asamblea, acciones de ahorro y cuidado energético. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre las fuentes de energía? ¿Cómo lo aprendí investigando mi entorno? ¿Para qué me sirve al cuidar los recursos de mi región? ¿Qué dificultades tuve al clasificarlas? Elegir energías limpias cuida nuestra Madre Tierra para las futuras generaciones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asumimos compromiso con el cuidado sostenible de los recursos energéticos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Clasificamos las fuentes de energía renovables y no renovables.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Investigamos las fuentes energéticas de Bolivia y su impacto ambiental.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'De dónde viene la energía que usamos.',
      'Clasificamos las fuentes de energía y valoramos su uso sostenible.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Formas de transferencia del calor
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='Formas de transferencia del calor';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'Formas de transferencia del calor',
      'Profundiza en la conducción, la convección y la radiación como formas de propagación del calor. Sirve para explicar la cocción de alimentos, el abrigo de la vivienda y el calentamiento del aire en el altiplano.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la cocina de casa (la cuchara que se calienta en la olla, el agua que hierve y sube, el calor del sol o del fogón que sentimos de lejos) y notamos que el calor viaja distinto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la TRANSFERENCIA DEL CALOR: conducción por contacto, convección en fluidos y radiación sin contacto, para explicar cómo el calor se propaga en la cocina y la vivienda. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos experimentos sencillos que muestran las tres formas de transferencia y presentamos una ficha con ejemplos de cada una en nuestro hogar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre la transferencia del calor? ¿Cómo lo aprendí con experimentos de cocina? ¿Para qué me sirve al abrigar mi casa? ¿Qué dificultades tuve al distinguir las tres formas? Entender cómo viaja el calor nos ayuda a aprovecharlo y ahorrar energía. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Mostramos interés por explicar los fenómenos térmicos del hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Distinguimos la conducción, la convección y la radiación del calor.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Realizamos experimentos que evidencian las formas de transferencia del calor.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El calor viaja de tres maneras.',
      'Reconocemos la conducción, convección y radiación del calor.',
      'investigativa',6,'naturales','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Escalas termométricas y dilatación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='Escalas termométricas y dilatación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'Escalas termométricas y dilatación',
      'Aborda las escalas Celsius y Kelvin, el uso del termómetro y la dilatación de los cuerpos con el calor. Sirve para medir la temperatura y comprender por qué los materiales cambian de tamaño según el clima.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de los cambios bruscos de temperatura del altiplano (frío de madrugada y calor al mediodía) y de rieles o cables que se dilatan, y medimos la temperatura con un termómetro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las ESCALAS TERMOMÉTRICAS: Celsius y Kelvin, la lectura del termómetro y la dilatación de sólidos, líquidos y gases, para medir y anticipar los efectos del calor en los materiales. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un registro de temperaturas del día en distintos horarios y un experimento de dilatación con un globo o metal, que presentamos con sus conclusiones. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre las escalas de temperatura? ¿Cómo lo aprendí midiendo y observando la dilatación? ¿Para qué me sirve ante el clima de mi región? ¿Qué dificultades tuve al convertir escalas? Medir la temperatura nos permite comprender y prever los efectos del calor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actuamos con precisión y paciencia al registrar temperaturas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos las escalas Celsius y Kelvin y el fenómeno de la dilatación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Medimos temperaturas con el termómetro y evidenciamos la dilatación.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Medimos la temperatura y sus efectos.',
      'Usamos escalas termométricas y observamos la dilatación.',
      'investigativa',6,'tecnológicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Reflexión y refracción de la luz
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='Reflexión y refracción de la luz';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'Reflexión y refracción de la luz',
      'Profundiza en la propagación rectilínea de la luz, su reflexión en espejos y su refracción al pasar de un medio a otro. Sirve para explicar imágenes, espejismos y el uso de lentes en la vida diaria.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de escenas cotidianas (nuestra imagen en el espejo, una cuchara que parece quebrada dentro del vaso con agua, el brillo del sol en un charco) y nos preguntamos cómo se comporta la luz. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la REFLEXIÓN Y REFRACCIÓN: la luz que rebota en espejos y la que se desvía al cambiar de medio, para explicar la formación de imágenes y el funcionamiento de las lentes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en parejas un experimento con espejos y un vaso con agua para observar reflexión y refracción, y presentamos dibujos de la trayectoria de la luz. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre la reflexión y la refracción? ¿Cómo lo aprendí con espejos y agua? ¿Para qué me sirve al entender los lentes y anteojos? ¿Qué dificultades tuve al trazar los rayos? La luz sigue reglas que explican lo que vemos cada día. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos la observación cuidadosa de los fenómenos luminosos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Explicamos la reflexión y la refracción de la luz en distintos medios.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Experimentamos con espejos y agua la trayectoria de la luz.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La luz rebota y se desvía.',
      'Estudiamos la reflexión y la refracción de la luz.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La luz blanca y los colores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=2
      AND titulo='La luz blanca y los colores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',2,
      'La luz blanca y los colores',
      'Aborda la descomposición de la luz blanca en el espectro de colores y la explicación del arcoíris. Sirve para comprender por qué percibimos los colores de los objetos y el fenómeno luminoso de la naturaleza.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del arcoíris que aparece tras la lluvia en el valle y del reflejo colorido en una burbuja o disco compacto, y nos preguntamos de dónde salen esos colores. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la DESCOMPOSICIÓN DE LA LUZ: la luz blanca formada por el espectro de colores, el papel del prisma y la percepción del color, para explicar el arcoíris y lo que vemos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un prisma casero con agua y un espejo para proyectar el espectro, y presentamos un disco de colores que al girar se ve blanco. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre la luz y los colores? ¿Cómo lo aprendí descomponiendo la luz? ¿Para qué me sirve al observar la naturaleza? ¿Qué dificultades tuve al proyectar el espectro? La luz blanca guarda todos los colores del arcoíris que nos maravilla. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Apreciamos la belleza de los fenómenos luminosos de la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos la descomposición de la luz blanca en el espectro de colores.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Descomponemos la luz con un prisma casero y observamos el espectro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los colores escondidos en la luz.',
      'Descubrimos que la luz blanca contiene todos los colores.',
      'creativa',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Propiedades y propagación del sonido
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='Propiedades y propagación del sonido';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'Propiedades y propagación del sonido',
      'Profundiza en el sonido como onda que necesita un medio, su velocidad y fenómenos como el eco y la reverberación. Sirve para explicar cómo escuchamos y por qué el sonido se comporta distinto en cada lugar.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos del eco al gritar frente a un cerro o en una cancha techada y del zumbido que sentimos al acercar el oído a una cuerda vibrando, y notamos que el sonido necesita algo para viajar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el SONIDO: la vibración que se propaga como onda en un medio, su velocidad y fenómenos como el eco y la reverberación, para comprender cómo se genera y se escucha. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un teléfono de vasos y cordel y un experimento de eco, medimos y presentamos cómo el sonido se propaga y rebota en distintos lugares. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre el sonido? ¿Cómo lo aprendí con vibraciones y ecos? ¿Para qué me sirve al comprender los espacios de mi comunidad? ¿Qué dificultades tuve al explicar la propagación? El sonido es vibración que viaja y nos conecta con el entorno. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos el silencio y el cuidado auditivo en la convivencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Explicamos el sonido como onda que se propaga en un medio material.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Experimentamos la propagación y el eco del sonido con materiales sencillos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El sonido viaja y a veces regresa.',
      'Reconocemos el sonido como onda y sus fenómenos.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El sonido en la música y los instrumentos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='El sonido en la música y los instrumentos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'El sonido en la música y los instrumentos',
      'Aborda el tono, la intensidad y el timbre del sonido y cómo se producen en los instrumentos musicales. Sirve para valorar la acústica de los instrumentos andinos y cuidar la salud auditiva.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de instrumentos de nuestra cultura (la zampoña, la quena, el charango, el bombo) y escuchamos cómo cambian el tono y el volumen según su tamaño y la fuerza con que los tocamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las CUALIDADES DEL SONIDO: tono, intensidad y timbre, y su relación con la vibración de cuerdas, columnas de aire y membranas, para comprender la acústica de los instrumentos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos con la comunidad instrumentos sencillos (flautas de caña, tambores) que producen distintos tonos, y ofrecemos una breve muestra explicando la física de cada sonido. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre las cualidades del sonido? ¿Cómo lo aprendí tocando instrumentos? ¿Para qué me sirve al valorar la música de mi pueblo? ¿Qué dificultades tuve al distinguir tono y timbre? La ciencia y la música de nuestros pueblos se encuentran en cada vibración. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos la música y los instrumentos de nuestras culturas originarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Relacionamos el tono, la intensidad y el timbre con la producción del sonido.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construimos instrumentos sencillos y explicamos las cualidades de su sonido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La física escondida en la música.',
      'Relacionamos las cualidades del sonido con los instrumentos.',
      'cultural',6,'naturales','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Circuitos eléctricos en serie y paralelo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='Circuitos eléctricos en serie y paralelo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'Circuitos eléctricos en serie y paralelo',
      'Profundiza en el circuito eléctrico, sus componentes y las conexiones en serie y paralelo. Sirve para comprender cómo funciona la instalación de luz del hogar y armar circuitos sencillos con seguridad.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la instalación de luz de la casa, donde unos focos se apagan juntos y otros de forma independiente, y nos preguntamos cómo está conectada la corriente que los enciende. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el CIRCUITO ELÉCTRICO: la pila, los cables, el interruptor y el foco, y las conexiones en serie y paralelo, para comprender el recorrido de la corriente y la instalación del hogar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un circuito con pila, cables y focos conectados en serie y en paralelo, y presentamos las diferencias observadas al encenderlos y apagarlos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre los circuitos eléctricos? ¿Cómo lo aprendí armándolos? ¿Para qué me sirve al entender la luz de mi casa? ¿Qué dificultades tuve al conectar los focos? Comprender los circuitos nos permite usar la electricidad con seguridad e ingenio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Actuamos con prudencia y seguridad al trabajar con electricidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Diferenciamos las conexiones eléctricas en serie y en paralelo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construimos circuitos eléctricos con pila, cables, interruptor y focos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Armamos caminos para la corriente.',
      'Construimos circuitos en serie y en paralelo.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Conductores, aislantes y seguridad eléctrica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='Conductores, aislantes y seguridad eléctrica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'Conductores, aislantes y seguridad eléctrica',
      'Aborda los materiales conductores y aislantes de la electricidad y las medidas de seguridad en el hogar. Sirve para prevenir accidentes eléctricos y usar la energía de manera responsable en la comunidad.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de situaciones de riesgo del hogar (un cable pelado, un enchufe con las manos mojadas, un tomacorriente recargado) y conversamos sobre qué materiales dejan pasar la corriente. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos los CONDUCTORES Y AISLANTES: materiales que permiten o impiden el paso de la corriente y las normas de seguridad eléctrica, para prevenir accidentes en el hogar y la escuela. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una prueba con un circuito para clasificar materiales en conductores y aislantes, y presentamos una cartilla de normas de seguridad eléctrica para la casa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre conductores y aislantes? ¿Cómo lo aprendí probando materiales? ¿Para qué me sirve al prevenir accidentes en mi hogar? ¿Qué dificultades tuve al clasificarlos? Conocer la electricidad nos ayuda a usarla sin poner en riesgo a nuestra familia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asumimos responsabilidad en la prevención de accidentes eléctricos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Identificamos materiales conductores y aislantes de la electricidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Clasificamos materiales según su conductividad con un circuito de prueba.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La electricidad segura en casa.',
      'Distinguimos conductores y aislantes y prevenimos accidentes.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El electroimán y el electromagnetismo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='El electroimán y el electromagnetismo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'El electroimán y el electromagnetismo',
      'Profundiza en la relación entre electricidad y magnetismo mediante el electroimán y sus aplicaciones. Sirve para comprender el funcionamiento de motores, timbres y aparatos de uso cotidiano.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de aparatos que usamos a diario (el timbre de la puerta, el motor de un ventilador, los parlantes) y nos preguntamos cómo la electricidad logra mover piezas y atraer metales. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el ELECTROMAGNETISMO: la corriente eléctrica que genera un campo magnético y el electroimán, para comprender el principio que hace funcionar motores, timbres y parlantes. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un electroimán con una pila, un clavo y alambre de cobre, medimos cuántos clips levanta y presentamos las aplicaciones que descubrimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre el electromagnetismo? ¿Cómo lo aprendí construyendo un electroimán? ¿Para qué me sirve al entender los aparatos de mi casa? ¿Qué dificultades tuve al armarlo? Electricidad y magnetismo unidos mueven gran parte de la tecnología actual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Mostramos creatividad e iniciativa al construir dispositivos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos la relación entre electricidad y magnetismo en el electroimán.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construimos un electroimán y comprobamos su fuerza magnética.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La corriente que crea imanes.',
      'Descubrimos el electromagnetismo construyendo un electroimán.',
      'creativa',6,'tecnológicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La brújula y el campo magnético terrestre
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='La brújula y el campo magnético terrestre';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'La brújula y el campo magnético terrestre',
      'Aborda el magnetismo de la Tierra, el funcionamiento de la brújula y su uso para la orientación. Sirve para comprender cómo nos ubicamos en el territorio y el papel del campo magnético en la naturaleza.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la orientación de nuestros abuelos por el sol y las estrellas al caminar por el campo, y observamos cómo una brújula siempre señala el norte sin importar dónde estemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos el CAMPO MAGNÉTICO TERRESTRE: los polos magnéticos de la Tierra y el funcionamiento de la brújula, para comprender la orientación y el papel del magnetismo en la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos una brújula casera con una aguja imantada flotando en agua, la calibramos con los puntos cardinales y presentamos un plano de orientación del entorno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre el magnetismo terrestre? ¿Cómo lo aprendí con una brújula casera? ¿Para qué me sirve al orientarme en mi territorio? ¿Qué dificultades tuve al calibrarla? La Tierra actúa como un gran imán que guía a quien sabe leer sus señales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos los saberes de orientación de nuestras culturas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos el campo magnético terrestre y el funcionamiento de la brújula.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Construimos una brújula casera y nos orientamos con los puntos cardinales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La Tierra es un gran imán.',
      'Usamos la brújula y comprendemos el magnetismo terrestre.',
      'integrada',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ahorro energético y eficiencia en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='Ahorro energético y eficiencia en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'Ahorro energético y eficiencia en la comunidad',
      'Profundiza en el uso eficiente de la energía eléctrica en el hogar y la comunidad y en las prácticas de ahorro. Sirve para reducir el consumo, cuidar el ambiente y valorar el trabajo colectivo sostenible.',
      4, 6, 'Educación para la producción', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de la factura de luz de nuestras casas y de aparatos que dejamos encendidos sin uso (focos, cargadores, televisores en espera), y calculamos cuánta energía se desperdicia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos la EFICIENCIA ENERGÉTICA: el consumo de los aparatos, los focos ahorradores y las prácticas de ahorro, para reducir el gasto de energía y cuidar el ambiente en la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos con la comunidad un plan de ahorro energético para la escuela, medimos consumos y presentamos compromisos concretos en una asamblea estudiantil. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre el ahorro de energía? ¿Cómo lo aprendí midiendo consumos? ¿Para qué me sirve en mi hogar y comunidad? ¿Qué dificultades tuve al calcular el gasto? Ahorrar energía es un acto colectivo que cuida la economía y la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Asumimos compromiso comunitario con el ahorro y la sostenibilidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Comprendemos el consumo eléctrico y las prácticas de eficiencia energética.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Elaboramos un plan de ahorro energético a partir del consumo real.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Usar la energía sin desperdiciarla.',
      'Proponemos prácticas de ahorro y eficiencia energética.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La física en la salud y el ambiente
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°' AND trimestre=3
      AND titulo='La física en la salud y el ambiente';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Física','1°',3,
      'La física en la salud y el ambiente',
      'Aborda aplicaciones de la física en instrumentos de salud y cuidado ambiental, como termómetros, sensores y medidores. Sirve para valorar cómo la ciencia mejora la vida y protege a la comunidad.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Práctica','Partimos de instrumentos que cuidan nuestra salud y entorno (el termómetro clínico, el medidor de presión, los sensores de temperatura y ruido) y observamos qué principios físicos aprovechan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Teoría','Sistematizamos las APLICACIONES DE LA FÍSICA: instrumentos de medición en salud y ambiente basados en calor, presión y sonido, para valorar cómo la ciencia mejora y protege la vida comunitaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Producción','Elaboramos en grupos un inventario ilustrado de instrumentos físicos usados en el centro de salud o el hogar, y lo exponemos explicando su principio de funcionamiento. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Física','Valoración','¿Qué aprendí sobre la física aplicada a la salud? ¿Cómo lo aprendí investigando instrumentos? ¿Para qué me sirve al cuidar a mi familia y entorno? ¿Qué dificultades tuve al explicar su funcionamiento? La física, bien usada, se convierte en aliada de la salud y del ambiente. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SER','Valoramos el aporte de la ciencia al bienestar de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','SABER','Reconocemos aplicaciones de la física en instrumentos de salud y ambiente.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Física','HACER','Investigamos instrumentos físicos y explicamos su principio de funcionamiento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La física al servicio de la vida.',
      'Reconocemos aportes de la física a la salud y el ambiente.',
      'integrada',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
