-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3k — Secundaria · Física · 1° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec T1: trabajo y máquinas simples, la energía, el
--   calor y la temperatura, y la luz.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Física','1°',2,1,
 'Desarrollamos el pensamiento científico mediante el estudio del trabajo y las máquinas simples, la energía y sus transformaciones, el calor y la luz, a través de la experimentación, para comprender los fenómenos físicos y su aplicación en la tecnología y la vida productiva.',
 1, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante A: énfasis en máquinas, energía, calor y luz. Verbo: Desarrollamos.'),
('Secundaria','Física','1°',2,1,
 'Investigamos el funcionamiento de las máquinas simples, las transformaciones de la energía y los fenómenos del calor y la luz, mediante experimentos, para relacionar la física con la tecnología, el ahorro de energía y la vida cotidiana.',
 2, ARRAY['Educación científica y tecnológica','Educación productiva territorial'],
 'Variante B: énfasis experimental y aplicación tecnológica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Física','1°',2,
 'El trabajo y las máquinas simples',
 'El trabajo mecánico como producto de la fuerza por la distancia (noción y fórmula W = F·d). Las máquinas simples: palanca (géneros), polea (fija y móvil), plano inclinado, rueda, cuña y tornillo. La ventaja mecánica: cómo las máquinas facilitan el trabajo. La potencia (noción). Las máquinas en el trabajo y la producción de la comunidad.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','1°',2,
 'La energía y sus transformaciones',
 'La energía como capacidad de producir cambios o realizar trabajo. Formas de energía: mecánica (cinética y potencial), térmica, lumínica, sonora, eléctrica, química, nuclear. Las transformaciones de la energía. La conservación de la energía. Las fuentes de energía renovables y no renovables de Bolivia. El uso eficiente y el ahorro de energía.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Física','1°',2,
 'El calor y la temperatura',
 'La diferencia entre calor y temperatura. La medición de la temperatura: el termómetro y las escalas (Celsius, Kelvin). La transferencia del calor: conducción, convección y radiación. La dilatación de los cuerpos por el calor. El efecto del calor en los cambios de estado de la materia. Aplicaciones cotidianas (cocción, abrigo, clima).',
 4, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Física','1°',2,
 'La luz',
 'La luz como forma de energía. Las fuentes de luz naturales y artificiales. La propagación rectilínea de la luz y las sombras. La velocidad de la luz (noción). La reflexión (espejos planos) y la refracción (lentes, el lápiz "quebrado" en el agua). La descomposición de la luz blanca y los colores. El ojo y la visión. Instrumentos ópticos.',
 6, 6, 'Educación científica y tecnológica', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Máquinas que facilitan el trabajo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='El trabajo y las máquinas simples';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Levantamos un objeto pesado directamente y luego con una tabla inclinada o una palanca. Los estudiantes comparan el esfuerzo y descubren que las máquinas simples facilitan el trabajo. Identifican máquinas simples en herramientas cotidianas (tijera, carretilla, rampa, sacapuntas). (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos el TRABAJO mecánico (W = F·d) y la POTENCIA (noción). Estudiamos las MÁQUINAS SIMPLES: la PALANCA (géneros), la POLEA (fija y móvil), el PLANO INCLINADO, la RUEDA, la CUÑA y el TORNILLO. Comprendemos la VENTAJA MECÁNICA: cómo las máquinas multiplican o cambian la dirección de la fuerza para facilitar el trabajo en la producción. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes construyen una máquina simple con materiales reciclados (una palanca, una polea, un plano inclinado) y comprueban cómo reduce el esfuerzo. Resuelven problemas sencillos de trabajo (W = F·d). Cada grupo identifica las máquinas simples en una herramienta del trabajo de su comunidad y explica su funcionamiento. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el trabajo y las máquinas simples? ¿Cómo lo aprendí? ¿Cómo facilitan las máquinas el trabajo? ¿Qué máquinas simples se usan en el trabajo de mi comunidad? Valoramos la física y la tecnología al servicio del trabajo productivo. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora la física y las máquinas simples al servicio del trabajo productivo y muestra ingenio y cuidado al construir.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende el trabajo mecánico, las máquinas simples y la ventaja mecánica que facilita el trabajo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Construye una máquina simple, comprueba su ventaja y resuelve problemas sencillos de trabajo mecánico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas que facilitan el trabajo',
    'Estudio del trabajo y las máquinas simples con construcción de una máquina y análisis de herramientas de la comunidad.',
    'productiva', 6, 'mixto', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La energía que mueve el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='La energía y sus transformaciones';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Observamos transformaciones de energía cotidianas: una linterna (química→eléctrica→lumínica), un molino (eólica→mecánica), una olla al fuego (química→térmica). Los estudiantes identifican qué energía entra y qué sale en cada caso. Conversan sobre de dónde viene la energía que usan en casa. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Definimos la ENERGÍA como capacidad de producir cambios o realizar trabajo. Estudiamos sus FORMAS (mecánica: cinética y potencial; térmica, lumínica, sonora, eléctrica, química, nuclear) y sus TRANSFORMACIONES, y el principio de CONSERVACIÓN de la energía. Conocemos las FUENTES renovables y no renovables de Bolivia y la importancia del uso eficiente y el AHORRO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes elaboran "cadenas de transformación de energía" de objetos y procesos cotidianos. En grupos investigan una fuente de energía de Bolivia (solar, hidroeléctrica, gas) y sus ventajas y desventajas. Cada estudiante elabora un plan de ahorro de energía para el hogar y la escuela. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la energía y sus transformaciones? ¿Cómo lo aprendí? ¿Por qué la energía no se crea ni se destruye, solo se transforma? ¿Cómo puedo ahorrar energía? ¿Qué fuentes limpias podría aprovechar Bolivia? Valoramos el uso responsable de la energía. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Valora el uso eficiente y el ahorro de la energía y aprecia las fuentes de energía limpias de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la energía, sus formas y transformaciones, su conservación y las fuentes renovables y no renovables.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Identifica cadenas de transformación de energía, investiga una fuente de Bolivia y propone acciones de ahorro.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La energía que mueve el mundo',
    'Estudio de la energía y sus transformaciones con cadenas de energía, investigación de fuentes de Bolivia y un plan de ahorro.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Calor y temperatura"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='El calor y la temperatura';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Tocamos objetos de metal y de madera a la misma temperatura ambiente y notamos que se sienten distintos. Medimos con un termómetro la temperatura de agua fría, tibia y caliente. Observamos cómo se derrite un hielo. Los estudiantes plantean: ¿calor y temperatura son lo mismo? (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Distinguimos CALOR (energía en tránsito) de TEMPERATURA (nivel térmico). Estudiamos el TERMÓMETRO y las escalas (Celsius, Kelvin). Conocemos las formas de TRANSFERENCIA del calor (conducción, convección, radiación), la DILATACIÓN de los cuerpos y el efecto del calor en los CAMBIOS DE ESTADO. Vemos aplicaciones cotidianas (cocción, abrigo, clima). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan experimentos: medir cómo cambia la temperatura del agua al calentarse, observar la conducción en distintos materiales y la convección. Registran datos y elaboran una gráfica de temperatura vs tiempo. Cada grupo explica un fenómeno cotidiano de transferencia de calor (por qué la ropa abriga, por qué hierve el agua). (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el calor y la temperatura? ¿Cómo lo aprendí experimentando? ¿En qué se diferencian calor y temperatura? ¿Dónde aplico esto en la cocina y el clima de mi región? Valoramos la física para entender los fenómenos térmicos de la vida diaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra rigor experimental y cuidado en el manejo del calor y valora la física para comprender los fenómenos térmicos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la diferencia entre calor y temperatura, las escalas, la transferencia del calor y la dilatación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Mide temperaturas, experimenta con la transferencia del calor, registra datos y elabora gráficas temperatura-tiempo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Calor y temperatura',
    'Estudio del calor, la temperatura y su transferencia con experimentos y gráficas de temperatura vs tiempo.',
    'investigativa', 6, 'mixto', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La luz y los colores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Física' AND grado='1°'
      AND trimestre=2 AND titulo='La luz';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Práctica',
   'Con una linterna formamos sombras y observamos cómo la luz viaja en línea recta. Nos miramos en un espejo y metemos un lápiz en un vaso con agua para verlo "quebrado". Hacemos pasar luz por agua o un prisma para ver colores. Los estudiantes plantean preguntas sobre cómo se comporta la luz. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Teoría',
   'Estudiamos la LUZ como forma de energía, sus FUENTES (naturales y artificiales) y su PROPAGACIÓN rectilínea (sombras), y la velocidad de la luz (noción). Conocemos la REFLEXIÓN (espejos) y la REFRACCIÓN (lentes, el lápiz quebrado), la DESCOMPOSICIÓN de la luz blanca y los COLORES, y el OJO y la VISIÓN, con instrumentos ópticos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Producción',
   'Los estudiantes realizan experimentos de reflexión y refracción y construyen un instrumento óptico sencillo (periscopio o cámara oscura) o un disco de Newton para los colores. Registran sus observaciones y explican el fenómeno físico de cada uno. Presentan sus construcciones en una "feria de la luz". (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Física','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la luz y los colores? ¿Cómo lo aprendí construyendo? ¿Por qué se forma una sombra y por qué el lápiz se ve quebrado en el agua? ¿Cómo vemos los colores? Valoramos la física para comprender la luz y cuidar nuestra vista. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SER',
   'Demuestra curiosidad científica e ingenio al estudiar la luz y valora el cuidado de la vista y la física aplicada.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','SABER',
   'Comprende la luz como energía, su propagación, la reflexión, la refracción y la descomposición en colores.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Física','HACER',
   'Experimenta con la reflexión y refracción, construye un instrumento óptico sencillo y explica los fenómenos de la luz.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La luz y los colores',
    'Estudio de la luz, la reflexión y la refracción con experimentos y la construcción de un instrumento óptico sencillo.',
    'investigativa', 6, 'mixto', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Física 1° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Física' AND c.grado = '1°' AND c.trimestre = 2;
