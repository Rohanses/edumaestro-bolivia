-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Química · 2° · T1/T2/T3 (+24 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Ciencias Naturales, 2° Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · La materia y sus propiedades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='La materia y sus propiedades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'La materia y sus propiedades',
      'Aborda la definición de materia, sus propiedades generales (masa, volumen, inercia) y específicas (densidad, dureza, punto de fusión). Sirve para reconocer y caracterizar las sustancias del entorno.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de objetos cotidianos (una piedra del río, agua en un vaso, aire en un globo) y medimos su masa, volumen y dureza para describir con qué propiedades reconocemos la materia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la MATERIA: sus propiedades generales (masa, volumen, inercia) y específicas (densidad, dureza, punto de fusión), para caracterizar cada sustancia de nuestro entorno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas una tabla ilustrada que clasifica cinco materiales de nuestra comunidad según sus propiedades generales y específicas, y la exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre las propiedades de la materia? ¿Cómo lo aprendí al medir y comparar? ¿Para qué me sirve en mi comunidad reconocer estos materiales? ¿Qué dificultades tuve? Comprendimos que toda la materia se distingue por propiedades medibles. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora con curiosidad y respeto los materiales de la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Distingue las propiedades generales y específicas de la materia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Mide y compara propiedades de distintos materiales del entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo lo que ocupa un lugar en el espacio.',
      'Descubrimos qué es la materia midiendo lo que nos rodea.',
      'investigativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Estados de agregación y cambios de estado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='Estados de agregación y cambios de estado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'Estados de agregación y cambios de estado',
      'Estudia los estados sólido, líquido, gaseoso y estados especiales, junto a los cambios de estado (fusión, vaporización, sublimación, condensación). Sirve para explicar el comportamiento de las sustancias según temperatura y presión.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Observamos el agua en tres formas del altiplano (hielo del nevado, agua del deshielo, vapor de la olla) y anotamos qué condiciones de temperatura provocan cada cambio de estado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ESTADOS DE AGREGACION: sólido, líquido y gaseoso, y sus cambios (fusión, vaporización, sublimación), para explicar la materia según la temperatura y la presión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un esquema circular de los cambios de estado con ejemplos del clima boliviano y lo compartimos con las familias en la feria de ciencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los cambios de estado? ¿Cómo lo aprendí observando el agua? ¿Para qué me sirve en mi comunidad andina? ¿Qué dificultades tuve? Entendimos que la temperatura y la presión transforman el estado de la materia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Aprecia el ciclo del agua como fuente de vida comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los estados de agregación y sus cambios según la energía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Identifica cambios de estado en fenómenos de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El agua que cambia de rostro en los Andes.',
      'Explicamos cómo la materia pasa de un estado a otro.',
      'cultural',6,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Fenómenos físicos, químicos y alotrópicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='Fenómenos físicos, químicos y alotrópicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'Fenómenos físicos, químicos y alotrópicos',
      'Diferencia los fenómenos físicos (reversibles) de los químicos (nuevas sustancias) y los alotrópicos. Sirve para reconocer las evidencias del cambio químico frente a un cambio físico.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de dos experiencias caseras (derretir una vela y quemar una hoja de papel) y observamos color, olor y humo para decidir cuál es reversible y cuál genera nuevas sustancias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los FENOMENOS: físicos (reversibles), químicos (nuevas sustancias con evidencias) y alotrópicos (azufre rómbico y monoclínico), para clasificar los cambios de la materia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Registramos en parejas una bitácora ilustrada de cinco fenómenos observados en casa, clasificándolos con sus evidencias, y la presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a diferenciar? ¿Cómo lo aprendí con los experimentos? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Concluimos que un cambio químico produce sustancias nuevas y evidencias observables. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Actúa con cuidado y responsabilidad al manipular el fuego.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Diferencia los fenómenos físicos, químicos y alotrópicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Clasifica cambios de la materia según sus evidencias.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando la materia cambia para siempre.',
      'Distinguimos cambios reversibles de transformaciones permanentes.',
      'investigativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Sustancias puras y mezclas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='Sustancias puras y mezclas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'Sustancias puras y mezclas',
      'Clasifica la materia en sustancias puras (simples y compuestas) y mezclas (homogéneas y heterogéneas). Sirve para reconocer la composición de los materiales de nuestro territorio.',
      4, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de materiales de la región (sal del Salar de Uyuni, agua de pozo, tierra, aire) y los observamos con lupa para decidir cuáles son sustancias puras y cuáles mezclas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la CLASIFICACION DE LA MATERIA: sustancias puras (simples y compuestas) y mezclas (homogéneas y heterogéneas), para reconocer la composición de los materiales del entorno. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Armamos en grupos una colección rotulada de muestras locales clasificadas como pura o mezcla, y la exhibimos como museo de aula para la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a clasificar? ¿Cómo lo aprendí con las muestras? ¿Para qué me sirve en mi territorio productivo? ¿Qué dificultades tuve? Comprendimos que la materia se ordena en sustancias puras y mezclas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los recursos materiales de su territorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Clasifica la materia en sustancias puras y mezclas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Identifica mezclas homogéneas y heterogéneas del entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Puro o mezclado: leyendo la materia boliviana.',
      'Clasificamos la materia según su composición química.',
      'productiva',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Métodos de separación de mezclas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='Métodos de separación de mezclas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'Métodos de separación de mezclas',
      'Presenta filtración, tamizado, imantación, decantación, destilación, evaporación, cristalización y cromatografía. Sirve para separar los componentes de una mezcla según sus propiedades, como en la minería y la cocina.',
      1, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de mezclas caseras (agua con arena, sal disuelta, limaduras de hierro con arena) y probamos filtrar, evaporar e imantar para recuperar cada componente por separado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la SEPARACION DE MEZCLAS: filtración, tamizado, imantación, decantación, destilación, evaporación y cristalización, para separar componentes según sus propiedades físicas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Diseñamos en grupos una estación de separación con tres métodos aplicados a recursos locales (agua salina del salar) y la demostramos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué métodos aprendí? ¿Cómo los aprendí experimentando? ¿Para qué me sirven en la minería o la cocina de mi comunidad? ¿Qué dificultades tuve? Entendimos que cada método separa según una propiedad física. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Coopera con orden y limpieza en el trabajo de laboratorio.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los métodos de separación según las propiedades de la mezcla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Aplica filtración, evaporación e imantación para separar mezclas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Separar para aprovechar lo que la tierra nos da.',
      'Aplicamos técnicas para separar los componentes de una mezcla.',
      'productiva',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Número atómico, número másico e iones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='Número atómico, número másico e iones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'Número atómico, número másico e iones',
      'Estudia las partículas subatómicas, el número atómico (Z) y másico (A), y la formación de cationes y aniones. Sirve para determinar protones, neutrones y electrones de un átomo.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la tabla periódica digital y elegimos elementos bolivianos (litio, hierro, estaño) para leer su número atómico y másico y calcular sus protones, neutrones y electrones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos el NUMERO ATOMICO Y MASICO: Z como cantidad de protones, A como protones más neutrones, y los iones (cationes y aniones), para determinar la composición de cualquier átomo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas fichas de ocho elementos con su Z, A y partículas calculadas, y construimos con ellas un tablero de consulta para el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a calcular? ¿Cómo lo aprendí con la tabla periódica? ¿Para qué me sirve conocer los elementos de mi país? ¿Qué dificultades tuve? Comprendimos que Z y A identifican y componen a cada átomo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Muestra precisión y honestidad en sus cálculos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Determina protones, neutrones y electrones con Z y A.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula partículas subatómicas e iones de distintos elementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El carnet de identidad de cada átomo.',
      'Contamos las partículas que definen a cada átomo.',
      'integrada',6,'tecnológicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Isótopos, isóbaros e isótonos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='Isótopos, isóbaros e isótonos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'Isótopos, isóbaros e isótonos',
      'Explica los isótopos (igual Z, distinto A), isóbaros e isótonos, y la masa atómica promedio. Sirve para comprender las variedades de un mismo elemento y sus aplicaciones.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de casos reales (el carbono-12 y el carbono-14 usado para datar restos, el hidrógeno y el deuterio) y comparamos sus protones y neutrones para hallar qué los diferencia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ISOTOPOS (igual Z, distinto A), ISOBAROS (igual A) e ISOTONOS (igual número de neutrones), y la masa atómica promedio, para entender las variedades de un elemento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un modelo comparativo con plastilina de dos isótopos y explicamos su uso en medicina o arqueología ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los isótopos? ¿Cómo lo aprendí con ejemplos reales? ¿Para qué sirven en la ciencia de mi país? ¿Qué dificultades tuve? Entendimos que un mismo elemento puede tener átomos con distinta masa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Reconoce el aporte de la ciencia al bienestar de la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Diferencia isótopos, isóbaros e isótonos según sus partículas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Compara átomos de un elemento y calcula la masa atómica promedio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hermanos con distinta masa en el mismo elemento.',
      'Comprendemos las variedades atómicas de un mismo elemento.',
      'investigativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Símbolos químicos y elementos de la naturaleza boliviana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=1
      AND titulo='Símbolos químicos y elementos de la naturaleza boliviana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',1,
      'Símbolos químicos y elementos de la naturaleza boliviana',
      'Aborda la notación de símbolos (una o más letras, nombres griegos y latinos) y la abundancia de elementos en el territorio boliviano. Sirve para nombrar los elementos y valorar los recursos del país.',
      4, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de recursos naturales del país (litio del Salar de Uyuni, hierro del Mutún, oro de Guanay, estaño) e investigamos sus símbolos químicos y de dónde provienen esos nombres. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los SIMBOLOS QUIMICOS: reglas de escritura, símbolos de nombres griegos y latinos, y la abundancia de elementos en Bolivia, para nombrar y valorar nuestros recursos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos con la comunidad un mapa ilustrado de Bolivia que ubica los elementos y minerales de cada región con sus símbolos, y lo exponemos en la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de los símbolos? ¿Cómo lo aprendí investigando recursos? ¿Para qué me sirve valorar los minerales de mi país? ¿Qué dificultades tuve? Comprendimos que los símbolos son el lenguaje universal de los elementos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la riqueza mineral de Bolivia como bien común.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Escribe correctamente los símbolos de los elementos químicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Relaciona elementos y símbolos con recursos del territorio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El lenguaje universal de los elementos de la Pachamama.',
      'Nombramos los elementos y reconocemos la riqueza boliviana.',
      'cultural',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La transformación química de la materia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='La transformación química de la materia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'La transformación química de la materia',
      'Introduce el cambio químico y sus evidencias (cambio de color, olor, desprendimiento de gas, formación de precipitado, liberación de calor). Sirve para reconocer cuándo ocurre una transformación química.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de reacciones caseras (vinagre con bicarbonato, oxidación de un clavo, leche cortada con limón) y observamos burbujas, cambios de color y calor como señales de transformación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la TRANSFORMACION QUIMICA: sus evidencias como cambio de color, desprendimiento de gas, formación de precipitado y liberación de calor, para reconocer un cambio químico. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un cartel con cinco transformaciones químicas fotografíadas en casa, señalando su evidencia, y lo presentamos como galería del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué evidencias aprendí a reconocer? ¿Cómo lo aprendí experimentando? ¿Para qué me sirve en la vida diaria de mi comunidad? ¿Qué dificultades tuve? Concluimos que las transformaciones químicas dejan señales observables. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Trabaja con seguridad y responsabilidad en los experimentos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Identifica las evidencias de una transformación química.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Reconoce transformaciones químicas en fenómenos cotidianos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Señales de que la materia se ha transformado.',
      'Reconocemos las evidencias de una transformación química.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Nomenclatura química inorgánica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='Nomenclatura química inorgánica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'Nomenclatura química inorgánica',
      'Presenta los tres sistemas de nomenclatura: tradicional, de Stock y sistemático (IUPAC). Sirve para nombrar y formular compuestos inorgánicos de manera coherente.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de sustancias conocidas (cal, óxido de hierro de la herrumbre, agua) y buscamos sus tres nombres posibles para descubrir por qué un mismo compuesto se nombra de varias formas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la NOMENCLATURA INORGANICA: el sistema tradicional (oso e ico), el de Stock (números romanos) y el sistemático (prefijos griegos), para nombrar y formular compuestos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos en grupos un tablero de triple entrada que nombra diez compuestos en los tres sistemas y lo usamos como material de consulta del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre nombrar compuestos? ¿Cómo lo aprendí comparando sistemas? ¿Para qué me sirve comunicarme en química? ¿Qué dificultades tuve? Comprendimos que existen tres sistemas para nombrar un mismo compuesto. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Demuestra orden y rigor en el uso del lenguaje químico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Reconoce los sistemas tradicional, de Stock y sistemático.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Nombra compuestos inorgánicos con los tres sistemas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres maneras de nombrar un mismo compuesto.',
      'Aprendemos a nombrar compuestos con los tres sistemas.',
      'integrada',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los hidruros metálicos y no metálicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='Los hidruros metálicos y no metálicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'Los hidruros metálicos y no metálicos',
      'Estudia la función hidruro: combinaciones del hidrógeno con metales y con no metales, su formulación y nomenclatura. Sirve para comprender una de las funciones químicas binarias fundamentales.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de casos cercanos (el amoniaco de los productos de limpieza, el gas de los pantanos) e investigamos cómo el hidrógeno se combina con metales y no metales para formar hidruros. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los HIDRUROS: metálicos (metal más hidrógeno) y no metálicos (no metal más hidrógeno), con su formulación y nomenclatura, para comprender esta función química binaria. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un fichero de ocho hidruros con su fórmula y nombre, y lo integramos al mural de funciones químicas del aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los hidruros? ¿Cómo lo aprendí con ejemplos cotidianos? ¿Para qué me sirve en mi entorno? ¿Qué dificultades tuve? Entendimos que el hidrógeno forma hidruros al unirse con metales y no metales. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Manifiesta constancia al aprender el lenguaje químico.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación de hidruros metálicos y no metálicos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra hidruros a partir de sus elementos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El hidrógeno que se une a todo.',
      'Formamos y nombramos los compuestos del hidrógeno.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los hidrácidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='Los hidrácidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'Los hidrácidos',
      'Aborda los ácidos hidrácidos (no metal del grupo VIA y VIIA con hidrógeno en solución acuosa), su formulación y nomenclatura. Sirve para reconocer ácidos presentes en el cuerpo y la industria.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de ácidos cercanos (el ácido clorhídrico del estómago, el ácido sulfhídrico de olor a huevo podrido) e indagamos cómo se forman al disolver ciertos gases en agua. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los HIDRACIDOS: unión de no metales de los grupos VIA y VIIA con hidrógeno en solución acuosa, con su nomenclatura terminada en hídrico, para reconocer estos ácidos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Investigamos con la comunidad tres usos y cuidados de los hidrácidos en el hogar y la salud, y elaboramos un tríptico informativo de prevención. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí de los hidrácidos? ¿Cómo lo aprendí con ejemplos del cuerpo? ¿Para qué me sirve cuidar mi salud y comunidad? ¿Qué dificultades tuve? Comprendimos que los hidrácidos son ácidos sin oxígeno de uso e impacto cotidiano. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Cuida su salud y la de la comunidad al manejar sustancias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la formación y nomenclatura de los hidrácidos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra ácidos hidrácidos de uso común.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ácidos sin oxígeno que nos rodean.',
      'Reconocemos los ácidos hidrácidos y sus usos.',
      'cultural',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los peróxidos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='Los peróxidos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'Los peróxidos',
      'Estudia la función peróxido (presencia del grupo O2 con oxígeno de valencia -1), su formulación y diferencia con los óxidos. Sirve para distinguir compuestos oxigenados especiales y sus aplicaciones.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos del peróxido de hidrógeno usado como desinfectante (agua oxigenada) y observamos su efervescencia sobre una herida o una papa para preguntarnos qué lo diferencia de un óxido. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los PEROXIDOS: compuestos con el grupo peróxido y oxígeno de valencia menos uno, y su diferencia con los óxidos, para distinguir estos compuestos oxigenados. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas un cartel comparativo entre óxido y peróxido con sus usos en salud e higiene, y lo exponemos en el rincón de ciencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los peróxidos? ¿Cómo lo aprendí con el agua oxigenada? ¿Para qué me sirve en la higiene de mi comunidad? ¿Qué dificultades tuve? Entendimos que el peróxido tiene oxígeno de más y se diferencia del óxido. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Emplea con prudencia las sustancias químicas del hogar.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Diferencia los peróxidos de los óxidos por su composición.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Formula y nombra peróxidos y reconoce sus aplicaciones.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Oxígeno de más: el secreto del agua oxigenada.',
      'Distinguimos los peróxidos de los óxidos comunes.',
      'investigativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Radicales, iones y grupos poliatómicos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='Radicales, iones y grupos poliatómicos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'Radicales, iones y grupos poliatómicos',
      'Presenta los radicales y iones poliatómicos frecuentes (sulfato, nitrato, carbonato, amonio) y su carga. Sirve para construir y comprender la formulación de sales y compuestos ternarios.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de etiquetas de productos cotidianos (bicarbonato, sulfato de cobre, nitrato) y localizamos los grupos de átomos que se repiten para descubrir los iones poliatómicos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los IONES POLIATOMICOS: grupos como sulfato, nitrato, carbonato y amonio con su carga eléctrica, para construir la formulación de sales y compuestos ternarios. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Creamos en grupos un juego de tarjetas con cationes y aniones que, al combinarse, forman compuestos, y lo jugamos con el curso para practicar la formulación. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre los iones poliatómicos? ¿Cómo lo aprendí con etiquetas y juegos? ¿Para qué me sirve entender los productos que uso? ¿Qué dificultades tuve? Comprendimos que los iones con carga son los ladrillos de muchos compuestos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Participa con entusiasmo y respeto en el trabajo en equipo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Reconoce los radicales e iones poliatómicos y su carga.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Combina iones para formular compuestos correctamente.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los ladrillos con carga de los compuestos.',
      'Identificamos los iones que arman los compuestos.',
      'creativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Formulación de compuestos binarios
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='Formulación de compuestos binarios';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'Formulación de compuestos binarios',
      'Enseña a construir fórmulas de compuestos de dos elementos usando las valencias y el intercambio de subíndices. Sirve para escribir correctamente óxidos, hidruros y sales binarias.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de compuestos conocidos (óxido de hierro de la herrumbre, sal común, agua) y practicamos el intercambio de valencias como un aspa para reconstruir sus fórmulas paso a paso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la FORMULACION BINARIA: uso de las valencias, intercambio de subíndices en aspa y simplificación, para escribir correctamente óxidos, hidruros y sales de dos elementos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en parejas una serie de fórmulas y elaboramos una guía práctica ilustrada del método del aspa que compartimos con los demás cursos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a formular? ¿Cómo lo aprendí con el método del aspa? ¿Para qué me sirve en el estudio de la química? ¿Qué dificultades tuve? Comprendimos que las valencias determinan la fórmula de un compuesto binario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Persevera con paciencia ante los ejercicios de formulación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el uso de las valencias en la formulación binaria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Construye fórmulas de compuestos binarios con el método del aspa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El cruce de valencias que arma la fórmula.',
      'Escribimos fórmulas binarias con el método del aspa.',
      'integrada',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Reacciones de obtención de las funciones inorgánicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=2
      AND titulo='Reacciones de obtención de las funciones inorgánicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',2,
      'Reacciones de obtención de las funciones inorgánicas',
      'Explica cómo se forman óxidos, hidróxidos, ácidos y sales a partir de reacciones (metal más oxígeno, óxido más agua, ácido más base). Sirve para integrar las funciones químicas en la producción de sustancias útiles.',
      4, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de procesos reales (la cal viva que se apaga con agua, el hierro que se oxida al aire) y seguimos cómo un elemento se convierte en óxido, luego en hidróxido o en sal. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las REACCIONES DE OBTENCION: metal más oxígeno da óxido básico, óxido más agua da hidróxido o ácido, y ácido más base da sal, para integrar las funciones químicas inorgánicas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Construimos con la comunidad un mapa conceptual gigante del árbol de las funciones químicas con ejemplos productivos locales, y lo exponemos en la feria educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a conectar? ¿Cómo lo aprendí con procesos reales? ¿Para qué me sirve en la producción de mi región? ¿Qué dificultades tuve? Comprendimos que las funciones químicas se enlazan mediante reacciones de obtención. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la química como base de la producción comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Relaciona las funciones inorgánicas por sus reacciones de obtención.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Escribe reacciones que originan óxidos, hidróxidos, ácidos y sales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El árbol de las funciones químicas.',
      'Conectamos las funciones químicas por sus reacciones.',
      'productiva',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Tipos de reacciones químicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='Tipos de reacciones químicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'Tipos de reacciones químicas',
      'Clasifica las reacciones en síntesis, descomposición, desplazamiento simple y doble desplazamiento. Sirve para predecir productos y reconocer patrones de transformación química.',
      1, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de reacciones observables (formación de herrumbre, descomposición del agua oxigenada, un metal en vinagre) y comparamos qué entra y qué sale para agruparlas por tipo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los TIPOS DE REACCION: síntesis, descomposición, desplazamiento simple y doble desplazamiento, para predecir productos y reconocer los patrones de la transformación química. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos un catálogo ilustrado con un ejemplo de cada tipo de reacción observado en el aula o el hogar, y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué tipos de reacción aprendí? ¿Cómo lo aprendí observando cambios? ¿Para qué me sirve predecir productos? ¿Qué dificultades tuve? Comprendimos que las reacciones siguen patrones que permiten clasificarlas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Observa con atención y método los fenómenos químicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Clasifica las reacciones químicas según su tipo.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Identifica el tipo de reacción a partir de sus reactivos y productos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las cuatro rutas de una transformación.',
      'Clasificamos las reacciones según cómo cambian las sustancias.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La ley de conservación de la masa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='La ley de conservación de la masa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'La ley de conservación de la masa',
      'Estudia la ley de Lavoisier: en toda reacción la masa de los reactivos es igual a la de los productos. Sirve para fundamentar el balanceo de ecuaciones y comprender que la materia se transforma.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de un experimento en frasco cerrado (bicarbonato con vinagre pesado antes y después en la balanza) y comprobamos si la masa total cambia tras la reacción. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la LEY DE CONSERVACION DE LA MASA de Lavoisier: la masa de los reactivos es igual a la de los productos, para fundamentar el balanceo de ecuaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Registramos en parejas los datos de masa antes y después en un informe con conclusiones, y lo compartimos como evidencia experimental ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué ley aprendí? ¿Cómo lo aprendí pesando en la balanza? ¿Para qué me sirve entender la transformación de la materia? ¿Qué dificultades tuve? Confirmamos que en una reacción la masa se conserva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Actúa con honestidad al registrar los datos experimentales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la ley de conservación de la masa de Lavoisier.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Comprueba experimentalmente la conservación de la masa.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'En la naturaleza nada se pierde, todo se transforma.',
      'Comprobamos que la masa se conserva en una reacción.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las leyes ponderales de las combinaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='Las leyes ponderales de las combinaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'Las leyes ponderales de las combinaciones',
      'Presenta las leyes de las proporciones definidas (Proust) y de las proporciones múltiples (Dalton). Sirve para comprender que los elementos se combinan en proporciones fijas de masa.',
      3, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de una receta comunitaria (la proporción fija de agua y harina para la masa) y la comparamos con la del agua, donde el hidrógeno y el oxígeno siempre guardan la misma relación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las LEYES PONDERALES: proporciones definidas de Proust y proporciones múltiples de Dalton, para comprender que los elementos se combinan siempre en proporciones fijas de masa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Resolvemos en grupos problemas de proporciones con datos de compuestos comunes y elaboramos un afiche que explica las leyes con analogías cotidianas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué leyes aprendí? ¿Cómo lo aprendí con analogías? ¿Para qué me sirven en la ciencia y la cocina? ¿Qué dificultades tuve? Comprendimos que los compuestos guardan proporciones fijas y constantes de masa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora la regularidad y el orden presentes en la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las leyes de las proporciones definidas y múltiples.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Resuelve problemas sencillos de proporciones ponderales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Las proporciones exactas de la materia.',
      'Descubrimos que los elementos se combinan en proporciones fijas.',
      'investigativa',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Composición porcentual y fórmula empírica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='Composición porcentual y fórmula empírica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'Composición porcentual y fórmula empírica',
      'Enseña a calcular el porcentaje en masa de cada elemento de un compuesto y a deducir la fórmula empírica. Sirve para determinar la composición de sustancias y minerales del entorno.',
      4, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de compuestos y minerales del país (el agua, la sal, la casiterita del estaño) y calculamos con la calculadora qué porcentaje de su masa aporta cada elemento. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la COMPOSICION PORCENTUAL: cálculo del porcentaje en masa de cada elemento con la masa molar, y la fórmula empírica, para determinar la composición de las sustancias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en parejas una infografía con la composición porcentual de tres minerales bolivianos y su fórmula empírica, y la exponemos en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí a calcular? ¿Cómo lo aprendí con minerales reales? ¿Para qué me sirve en la minería de mi país? ¿Qué dificultades tuve? Comprendimos que cada compuesto tiene una composición porcentual definida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Muestra rigor y precisión en los cálculos químicos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica el cálculo de la composición porcentual y la fórmula empírica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Calcula porcentajes en masa y deduce fórmulas empíricas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Qué proporción de cada elemento hay en un compuesto.',
      'Calculamos la composición y la fórmula empírica de un compuesto.',
      'investigativa',6,'tecnológicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Reacciones exotérmicas y endotérmicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='Reacciones exotérmicas y endotérmicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'Reacciones exotérmicas y endotérmicas',
      'Diferencia las reacciones que liberan calor (exotérmicas) de las que lo absorben (endotérmicas). Sirve para relacionar la energía con las transformaciones químicas de la vida diaria.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de dos experiencias (la combustión de una vela que calienta y la disolución de sal que enfría el agua) y medimos con el termómetro si la temperatura sube o baja. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la ENERGIA EN LAS REACCIONES: exotérmicas que liberan calor y endotérmicas que lo absorben, para relacionar la energía con las transformaciones químicas cotidianas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Elaboramos en grupos una tabla con cinco reacciones clasificadas por su intercambio de calor, medido con termómetro, y la presentamos con conclusiones al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre la energía? ¿Cómo lo aprendí midiendo temperatura? ¿Para qué me sirve en la vida de mi comunidad? ¿Qué dificultades tuve? Comprendimos que las reacciones absorben o liberan energía en forma de calor. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Reflexiona sobre el uso responsable de la energía.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Diferencia las reacciones exotérmicas y endotérmicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Mide y clasifica reacciones según su intercambio de calor.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El calor que entra y sale de las reacciones.',
      'Distinguimos reacciones que liberan o absorben energía.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Velocidad de reacción y sus factores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='Velocidad de reacción y sus factores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'Velocidad de reacción y sus factores',
      'Estudia la rapidez de las reacciones y los factores que la modifican (temperatura, concentración, superficie de contacto, catalizadores). Sirve para controlar procesos químicos cotidianos y productivos.',
      2, 6, 'Educación científica y tecnológica', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de la efervescencia de una pastilla en agua fría y caliente, entera y triturada, y cronometramos cuál reacciona más rápido para hallar qué factores influyen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos la VELOCIDAD DE REACCION: los factores que la modifican, como temperatura, concentración, superficie de contacto y catalizadores, para controlar los procesos químicos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Diseñamos en grupos un experimento que demuestra un factor y elaboramos un informe con datos cronometrados que socializamos ante la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué factores aprendí? ¿Cómo lo aprendí cronometrando? ¿Para qué me sirve en la conservación de alimentos de mi hogar? ¿Qué dificultades tuve? Comprendimos que varios factores aceleran o retardan una reacción. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Colabora con orden y método en la experimentación.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica los factores que modifican la velocidad de reacción.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Comprueba experimentalmente el efecto de un factor sobre la reacción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Reacciones que corren y reacciones que se demoran.',
      'Descubrimos qué acelera o retarda una reacción.',
      'investigativa',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ácidos, bases y la escala de pH
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='Ácidos, bases y la escala de pH';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'Ácidos, bases y la escala de pH',
      'Presenta las propiedades de ácidos y bases, la escala de pH y el uso de indicadores naturales. Sirve para medir la acidez de sustancias del entorno y cuidar la salud y los suelos.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de sustancias del hogar (jugo de limón, agua, jabón, vinagre) y probamos su acidez con un indicador natural de repollo morado para observar sus cambios de color. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos los ACIDOS Y BASES: sus propiedades, la escala de pH del cero al catorce y los indicadores naturales, para medir la acidez de las sustancias y cuidar la salud y los suelos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Preparamos con la comunidad un indicador de repollo morado y elaboramos una escala de pH ilustrada con sustancias locales que compartimos en la feria de ciencias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre el pH? ¿Cómo lo aprendí con indicadores naturales? ¿Para qué me sirve al cuidar suelos y salud? ¿Qué dificultades tuve? Comprendimos que la escala de pH mide la acidez de las sustancias. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Cuida el equilibrio de los suelos y el agua de su comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica las propiedades de ácidos y bases y la escala de pH.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Mide la acidez de sustancias con indicadores naturales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del limón al jaboncillo: midiendo la acidez.',
      'Medimos la acidez con la escala de pH e indicadores.',
      'cultural',6,'naturales','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Reacciones de óxido-reducción
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Química' AND grado='2°' AND trimestre=3
      AND titulo='Reacciones de óxido-reducción';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Química','2°',3,
      'Reacciones de óxido-reducción',
      'Introduce las reacciones redox como transferencia de electrones (oxidación y reducción) y su presencia en la corrosión y la metalurgia. Sirve para comprender procesos clave de la minería boliviana.',
      4, 6, 'Educación productiva territorial', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Práctica','Partimos de procesos del entorno (un clavo que se oxida, una moneda de cobre que se ennegrece, la extracción de un metal) y observamos cómo un elemento gana o pierde electrones. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Teoría','Sistematizamos las REACCIONES REDOX: la oxidación como pérdida de electrones y la reducción como ganancia, presentes en la corrosión y la metalurgia de la minería boliviana. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Producción','Investigamos con la comunidad un proceso redox de la metalurgia regional y elaboramos un esquema explicativo que exponemos en la feria productiva de la escuela. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Química','Valoración','¿Qué aprendí sobre las reacciones redox? ¿Cómo lo aprendí con la oxidación? ¿Para qué me sirve en la minería de mi territorio? ¿Qué dificultades tuve? Comprendimos que la oxidación y la reducción transfieren electrones. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SER','Valora los procesos metalúrgicos como parte del desarrollo del país.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','SABER','Explica la oxidación y la reducción como transferencia de electrones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Química','HACER','Reconoce reacciones redox en la corrosión y la metalurgia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Electrones que viajan en la minería.',
      'Comprendemos la oxidación y reducción como transferencia de electrones.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
