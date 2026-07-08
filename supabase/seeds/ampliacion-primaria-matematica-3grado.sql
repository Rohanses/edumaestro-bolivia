-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Primaria · Matemática · 3° · T1/T2/T3 (+6 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Planes y Programas 2023 (texto extraído del PDF).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Los ángulos: clasificación y medición
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='Los ángulos: clasificación y medición';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'Los ángulos: clasificación y medición',
      'El ángulo y sus elementos. Medición y estimación de medidas de ángulos. Clasificación: recto, agudo y obtuso, identificados en el entorno natural y arquitectónico.',
      3, 5, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Abrimos y cerramos la puerta, una tijera y nuestro brazo: se forman aberturas distintas. Con una esquina de hoja de papel probamos qué esquinas del aula son perfectas y cuáles más abiertas o cerradas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos el ÁNGULO con sus elementos (lados y vértice), su MEDICIÓN con el transportador, y su CLASIFICACIÓN: RECTO como la esquina del cuaderno, AGUDO más cerrado y OBTUSO más abierto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Cada estudiante fabrica su medidor de ángulos de papel, caza cinco ángulos del entorno, los mide y los clasifica en una tabla ilustrada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los ángulos? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Muestra curiosidad por la geometría de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Clasifica ángulos en rectos, agudos y obtusos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Mide y estima ángulos con el transportador y referencias propias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las esquinas tienen nombre.',
      'Ángulos rectos, agudos y obtusos descubiertos y medidos en el entorno.',
      'investigativa',5,'basicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Patrones numéricos en tablas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=1
      AND titulo='Patrones numéricos en tablas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',1,
      'Patrones numéricos en tablas',
      'Patrones con números pares e impares y tablas de secuencias numéricas: descubrir la regla en patrones de adición y sustracción, completar tablas y hacer predicciones.',
      4, 5, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Jugamos a la máquina misteriosa: entra 5 y sale 8, entra 10 y sale 13… ¿qué hace la máquina? Completamos tablas de números descubriendo el salto secreto de cada fila. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos los PATRONES NUMÉRICOS en TABLAS: encontrar la REGLA (sumar o restar siempre lo mismo), completar los espacios vacíos y PREDECIR qué número vendrá más adelante. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','En parejas creamos nuestra propia máquina de patrones con una regla secreta, la intercambiamos con otra pareja y descubrimos la regla ajena completando su tabla. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los patrones en tablas? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Persevera hasta descubrir la regla del patrón.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Identifica reglas de adición y sustracción en secuencias.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Completa tablas de patrones y predice términos siguientes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La regla escondida en la tabla.',
      'Patrones de suma y resta en tablas numéricas: descubrir la regla y predecir.',
      'ludica',5,'basicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Operaciones combinadas de las cuatro operaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='Operaciones combinadas de las cuatro operaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'Operaciones combinadas de las cuatro operaciones',
      'Operaciones combinadas de adición, sustracción, multiplicación y división. La prueba de la división. Resolución de problemas de la vida cotidiana que requieren más de una operación.',
      3, 5, 'Educación productiva', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Resolvemos el problema de la señora del puesto: compró 3 bolsas de 12 naranjas y vendió 20, ¿cuántas le quedan? Descubrimos que necesitamos dos operaciones seguidas, no una. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos las OPERACIONES COMBINADAS: qué se resuelve primero y cómo ordenar los pasos de un problema con suma, resta, MULTIPLICACIÓN y DIVISIÓN, comprobando la división con su PRUEBA. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Cada equipo inventa dos problemas de dos pasos con precios reales del mercado local, los resuelve mostrando el orden de las operaciones y los plantea al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las operaciones combinadas? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Asume honestidad en las cuentas del comercio cotidiano.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Comprende el orden de los pasos en problemas combinados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Resuelve problemas de dos operaciones con datos reales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Problemas de dos pasos.',
      'Las cuatro operaciones combinadas en problemas reales del mercado y la feria.',
      'productiva',5,'basicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Múltiplos y submúltiplos del metro, litro y gramo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=2
      AND titulo='Múltiplos y submúltiplos del metro, litro y gramo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',2,
      'Múltiplos y submúltiplos del metro, litro y gramo',
      'Múltiplos y submúltiplos de las medidas de longitud, capacidad y masa-peso. Medidas no convencionales de la comunidad y de las NyPIOs. El sistema monetario boliviano y las medidas de tiempo: trimestre, lustro, década y siglo.',
      4, 5, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Investigamos: ¿en qué se mide la distancia a la ciudad vecina?, ¿y el largo de una hormiga? Recolectamos medidas de la comunidad: la arroba, el quintal, la brazada de nuestros abuelos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos las FAMILIAS de medidas: los MÚLTIPLOS (kilómetro, kilogramo) para lo grande y los SUBMÚLTIPLOS (centímetro, mililitro, gramo) para lo pequeño, junto a las medidas propias de los pueblos y los tiempos largos: TRIMESTRE, LUSTRO, DÉCADA y SIGLO. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','En equipos armamos el escalón de las medidas (papelógrafo del km al mm) y una tabla con tres medidas de la comunidad y su equivalencia aproximada. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de los múltiplos y submúltiplos? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Valora las medidas propias de los pueblos y las de sus abuelos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Ordena los múltiplos y submúltiplos del metro, litro y gramo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Elige la unidad adecuada y convierte medidas sencillas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La familia completa de las medidas.',
      'Del kilómetro al milímetro: las familias del metro, el litro y el gramo.',
      'investigativa',5,'basicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Círculo y circunferencia: radio y diámetro
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Círculo y circunferencia: radio y diámetro';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Círculo y circunferencia: radio y diámetro',
      'El círculo y la circunferencia: diferencias y elementos (radio y diámetro). Trazado con compás y objetos del entorno. Perímetros y áreas sencillas de polígonos del contexto.',
      3, 5, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Trazamos círculos en el patio con una cuerda y una tiza: un compañero es el centro y otro dibuja girando. Medimos de un borde al otro pasando por el centro: ¡siempre es el doble que del centro al borde! (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos la CIRCUNFERENCIA (la línea de borde) y el CÍRCULO (todo lo de adentro), con sus elementos: el RADIO del centro al borde y el DIÁMETRO que lo cruza entero, y su trazado con el compás. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','Cada estudiante crea un diseño artístico de círculos con compás (flores, mandalas, chakanas circulares) marcando con colores un radio y un diámetro medidos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de el círculo y la circunferencia? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Aprecia las formas circulares en el arte y la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Distingue círculo de circunferencia y radio de diámetro.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Traza circunferencias con compás y mide radios y diámetros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La redondez tiene sus partes.',
      'Círculo y circunferencia con radio y diámetro, trazados con compás y cuerdas.',
      'investigativa',5,'basicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Tablas de doble entrada y gráficos de líneas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Primaria' AND area='Matemática' AND grado='3°' AND trimestre=3
      AND titulo='Tablas de doble entrada y gráficos de líneas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Primaria','Matemática','3°',3,
      'Tablas de doble entrada y gráficos de líneas',
      'Organización, representación e interpretación de datos: tablas de doble entrada, gráfico de barras y gráfico de líneas con datos de la vida cotidiana y del entorno productivo.',
      4, 5, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Práctica','Registramos la temperatura o la asistencia de cada día de la semana: los datos cambian día a día. ¿Cómo mostrar ese camino que sube y baja? Probamos uniendo puntos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Teoría','Sistematizamos la TABLA DE DOBLE ENTRADA (filas y columnas que se cruzan) y el GRÁFICO DE LÍNEAS: los puntos unidos muestran cómo un dato SUBE o BAJA con los días, distinto de las barras que comparan. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Producción','En equipos registramos un dato real durante una semana (clima, ventas del kiosco, minutos de lectura), lo organizamos en tabla de doble entrada y lo graficamos en líneas para interpretar su camino. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Primaria','Matemática','Valoración','Reflexionamos sobre nuestro aprendizaje: ¿Qué aprendí de las tablas y el gráfico de líneas? ¿Cómo lo aprendí: jugando, manipulando o resolviendo? ¿Para qué me sirve en mi vida y mi comunidad? ¿Qué dificultades tuve y cómo las superé? (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SER','Registra los datos con constancia y honestidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','SABER','Interpreta tablas de doble entrada y gráficos de líneas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
    ('Primaria','Matemática','HACER','Organiza datos semanales y los representa en gráfico de líneas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los datos también caminan en líneas.',
      'La tabla de doble entrada y el gráfico de líneas con datos que cambian en el tiempo.',
      'investigativa',5,'basicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
