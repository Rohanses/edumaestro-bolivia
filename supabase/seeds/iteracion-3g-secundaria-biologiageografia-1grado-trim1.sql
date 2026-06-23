-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3g — Secundaria · Biología-Geografía · 1° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Currículo 1° Sec T1: la biología y la célula, niveles de organización y
--   clasificación, la geografía y la representación de la Tierra, y la
--   estructura y dinámica de la Tierra.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','1°',1,1,
 'Desarrollamos la comprensión científica de la vida y del planeta mediante el estudio de la célula y los niveles de organización de los seres vivos, la geografía y la estructura de la Tierra, a través de la observación y la investigación, para fortalecer el pensamiento científico y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en célula, clasificación y estructura de la Tierra. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','1°',1,1,
 'Investigamos la estructura celular y la clasificación de los seres vivos, la representación de la Tierra y su dinámica interna, relacionando la biología y la geografía con la conservación de la vida y el territorio, para asumir una conciencia ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y conciencia ambiental. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','1°',1,
 'La biología y la célula',
 'La biología como ciencia de la vida y el método científico. Las características de los seres vivos. La célula como unidad de la vida (teoría celular). Tipos de célula: procariota y eucariota; célula animal y vegetal. Las partes de la célula y sus funciones (membrana, citoplasma, núcleo, organelos). El microscopio como instrumento de observación.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','1°',1,
 'Niveles de organización y clasificación de los seres vivos',
 'Los niveles de organización de la materia viva: célula, tejido, órgano, sistema, organismo. Población, comunidad y ecosistema (introducción). La clasificación de los seres vivos: los reinos (mónera, protista, hongos, plantas, animales). Criterios de clasificación. La biodiversidad de Bolivia como país megadiverso.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','1°',1,
 'La geografía y la representación de la Tierra',
 'La geografía como ciencia del espacio y el territorio. La representación de la Tierra: el globo terráqueo y los mapas. Las líneas imaginarias: ecuador, meridianos y paralelos; latitud y longitud (coordenadas geográficas). Los husos horarios. Los tipos de mapas y la escala. La ubicación de Bolivia en el mundo y en América del Sur.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','1°',1,
 'La Tierra: estructura y dinámica',
 'El planeta Tierra: su origen y sus capas (geósfera: corteza, manto, núcleo). La litósfera y las placas tectónicas. La dinámica interna: terremotos y volcanes. La dinámica externa: la erosión y el modelado del relieve. Las formas del relieve (montañas, mesetas, llanuras, valles). El relieve de Bolivia y la cordillera de los Andes.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Exploradores de la célula"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='La biología y la célula';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos seres vivos y no vivos del entorno y los comparamos: ¿qué hace que algo esté vivo? Si hay microscopio o lupas, observamos una muestra (catáfila de cebolla, agua de charco); si no, usamos imágenes y videos de células. Los estudiantes describen lo que ven y plantean preguntas sobre la unidad básica de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la BIOLOGÍA y el método científico, y las características de los SERES VIVOS. Conocemos la TEORÍA CELULAR y la CÉLULA como unidad de la vida. Distinguimos la célula PROCARIOTA de la EUCARIOTA y la célula ANIMAL de la VEGETAL, con sus partes y funciones (membrana, citoplasma, núcleo, organelos). Aprendemos el uso del MICROSCOPIO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran una maqueta o un esquema rotulado de la célula animal y vegetal, comparando sus partes y funciones en un cuadro. Si observaron muestras, dibujan lo visto al microscopio. Cada grupo explica una organela y su función. Presentan sus modelos en una "feria celular". (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biología y la célula? ¿Cómo lo aprendí? ¿En qué se diferencian la célula animal y la vegetal? ¿Por qué la célula es la unidad de la vida? Valoramos la ciencia como forma de comprender la vida y el método científico para investigar. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Demuestra curiosidad científica y rigor en la observación y valora la vida y el método científico para comprenderla.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la teoría celular, los tipos de célula y las partes y funciones de la célula animal y vegetal.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Observa o modela células, elabora esquemas rotulados y compara la célula animal y vegetal.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Exploradores de la célula',
    'Estudio de la célula y sus tipos con observación o modelado y una feria celular comparando célula animal y vegetal.',
    'investigativa', 6, 'mixto', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El árbol de la vida"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='Niveles de organización y clasificación de los seres vivos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de la célula estudiada y preguntamos: ¿cómo se organiza un ser vivo completo? Los estudiantes ordenan tarjetas (célula, tejido, órgano, sistema, organismo). Observan imágenes de seres vivos muy distintos (una bacteria, un hongo, una planta, un animal) y proponen criterios para agruparlos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos los NIVELES DE ORGANIZACIÓN de la materia viva (célula → tejido → órgano → sistema → organismo) e introducimos población, comunidad y ecosistema. Conocemos la CLASIFICACIÓN de los seres vivos en REINOS (mónera, protista, hongos, plantas, animales) y sus criterios. Reconocemos a Bolivia como país MEGADIVERSO y su gran biodiversidad. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un esquema de los niveles de organización con un ejemplo concreto. En grupos, construyen un "árbol de los reinos" clasificando seres vivos de Bolivia (la llama, el cóndor, un hongo, la quinua, una bacteria) con sus criterios. Cada grupo investiga una especie endémica boliviana y la ubica en su reino. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los niveles de organización y la clasificación de los seres vivos? ¿Cómo lo aprendí? ¿Por qué es útil clasificar la vida? ¿Qué significa que Bolivia sea megadiverso y por qué debemos cuidarlo? Valoramos la diversidad de la vida como patrimonio natural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad de Bolivia como patrimonio natural y asume una actitud de respeto y cuidado por la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los niveles de organización de los seres vivos y la clasificación en reinos con sus criterios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Esquematiza los niveles de organización y clasifica seres vivos de Bolivia en sus reinos según criterios.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El árbol de la vida',
    'Estudio de los niveles de organización y la clasificación en reinos con un árbol de los reinos de la biodiversidad boliviana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Cartógrafos del planeta"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='La geografía y la representación de la Tierra';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un globo terráqueo y distintos mapas. Los estudiantes localizan Bolivia y conversan: ¿cómo sabemos dónde queda un lugar exactamente? ¿por qué cuando aquí es de día en otro lugar es de noche? Buscan coordenadas de ciudades y notan la utilidad de las líneas imaginarias y los husos horarios. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la GEOGRAFÍA como ciencia del espacio. Conocemos la REPRESENTACIÓN de la Tierra (globo y mapas), las LÍNEAS IMAGINARIAS (ecuador, meridianos, paralelos) y las COORDENADAS GEOGRÁFICAS (latitud y longitud). Aprendemos los HUSOS HORARIOS, los tipos de MAPAS y la ESCALA. Ubicamos Bolivia en el mundo y en América del Sur. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes localizan lugares dados sus coordenadas y determinan las coordenadas de ciudades de Bolivia y el mundo. Resuelven problemas sencillos de husos horarios. Cada grupo elabora un mapa (de Bolivia o un continente) con su escala, leyenda y coordenadas, y lo presenta explicando cómo se lee. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía y la representación de la Tierra? ¿Cómo lo aprendí? ¿Para qué sirven las coordenadas y los mapas en la vida real (GPS, viajes)? ¿Cómo ubico mi país y mi región en el mundo? Valoramos la geografía como herramienta para conocer y cuidar el territorio. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la geografía como herramienta para conocer y cuidar el territorio y muestra precisión en el trabajo con mapas.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la representación de la Tierra, las líneas imaginarias, las coordenadas geográficas, los husos horarios y la escala.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Localiza lugares con coordenadas, resuelve problemas de husos horarios y elabora un mapa con escala, leyenda y coordenadas.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Cartógrafos del planeta',
    'Estudio de la representación de la Tierra, las coordenadas y los husos horarios con la elaboración de un mapa con escala.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El planeta vivo y dinámico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='1°'
      AND trimestre=1 AND titulo='La Tierra: estructura y dinámica';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de volcanes, terremotos y montañas, y conversamos sobre sismos que han ocurrido en Bolivia o la región. Los estudiantes plantean: ¿por qué tiembla la tierra?, ¿cómo se formaron los Andes? Con una manzana o un modelo, representamos las capas de la Tierra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Estudiamos la estructura de la TIERRA: las capas de la geósfera (corteza, manto, núcleo). Conocemos la LITÓSFERA y las PLACAS TECTÓNICAS, y la DINÁMICA INTERNA (terremotos y volcanes) y EXTERNA (erosión, modelado del relieve). Identificamos las FORMAS DEL RELIEVE (montañas, mesetas, llanuras, valles) y estudiamos el relieve de Bolivia y la cordillera de los Andes. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un modelo o esquema de las capas de la Tierra y un perfil del relieve de Bolivia (de los Andes a los llanos). En grupos investigan un fenómeno (un volcán, un sismo) o una forma del relieve de Bolivia y explican su origen. Elaboran una guía sencilla de qué hacer ante un sismo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la estructura y la dinámica de la Tierra? ¿Cómo lo aprendí? ¿Por qué ocurren los sismos y cómo se formó el relieve de Bolivia? ¿Cómo me preparo ante un sismo? Valoramos el conocimiento del planeta para vivir en armonía con la Madre Tierra y prevenir riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento del planeta para la prevención de riesgos y la convivencia armónica con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las capas de la Tierra, las placas tectónicas, la dinámica interna y externa y las formas del relieve de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Modela las capas de la Tierra y el relieve de Bolivia, investiga un fenómeno geológico y elabora una guía ante sismos.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta vivo y dinámico',
    'Estudio de la estructura y dinámica de la Tierra y el relieve de Bolivia con modelos y una guía de prevención de sismos.',
    'investigativa', 6, 'mixto', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 1° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '1°' AND c.trimestre = 1;
