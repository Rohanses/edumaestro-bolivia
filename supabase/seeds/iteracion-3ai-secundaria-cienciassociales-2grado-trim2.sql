-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ai — Secundaria · Ciencias Sociales · 2° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1 (mundo moderno) → el mundo contemporáneo: la
--   Ilustración y las revoluciones liberales, la Revolución Industrial y la
--   cuestión social, el imperialismo y las guerras mundiales, y la geografía
--   económica y la globalización.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',2,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de la Ilustración y las revoluciones liberales, la Revolución Industrial, el imperialismo y las guerras mundiales y la geografía económica, a través del análisis crítico de fuentes, para comprender el mundo contemporáneo con pensamiento crítico.',
 1, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación intracultural, intercultural y plurilingüe'],
 'Variante A: énfasis en revoluciones, mundo contemporáneo y economía. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','2°',2,1,
 'Analizamos los procesos de las revoluciones liberales e industrial, el imperialismo y los conflictos mundiales y la geografía económica del mundo, valorando las luchas por los derechos y la justicia social, para construir una mirada crítica del mundo contemporáneo.',
 2, ARRAY['Educación para la convivencia con valores sociocomunitarios','Educación descolonizadora'],
 'Variante B: énfasis en luchas por los derechos y justicia social. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',2,
 'La Ilustración y las revoluciones liberales',
 'La Ilustración: la razón, la libertad y la igualdad; pensadores (Montesquieu, Rousseau, Voltaire). La división de poderes y la soberanía popular. La independencia de los Estados Unidos. La Revolución Francesa (1789): causas, etapas, la Declaración de los Derechos del Hombre y del Ciudadano. El fin del absolutismo y el nacimiento del liberalismo. La influencia de estas ideas en la independencia de América Latina.',
 1, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','2°',2,
 'La Revolución Industrial y la cuestión social',
 'La Revolución Industrial: la máquina de vapor, las fábricas y el paso de la producción artesanal a la industrial. El capitalismo industrial y la burguesía. Las nuevas condiciones de vida y trabajo: la clase obrera, la explotación, el trabajo infantil. La cuestión social y el surgimiento del movimiento obrero y los sindicatos. Las ideas sociales (liberalismo y socialismo, nociones). Los cambios en la sociedad y el ambiente.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','2°',2,
 'El imperialismo y las guerras mundiales',
 'El imperialismo y el colonialismo del siglo XIX: el reparto de África y Asia por las potencias europeas. La Primera Guerra Mundial: causas y consecuencias. La Revolución Rusa (noción). La crisis de 1929. La Segunda Guerra Mundial: el fascismo y el nazismo, el Holocausto, las consecuencias y la creación de la ONU. La Guerra Fría (noción). La descolonización del siglo XX.',
 4, 6, 'Educación descolonizadora', ''),
('Secundaria','Ciencias Sociales','2°',2,
 'La geografía económica y la globalización',
 'La geografía económica: las actividades económicas (sectores primario, secundario y terciario). Los sistemas económicos y el mercado. El comercio mundial y la globalización. El desarrollo desigual: países desarrollados y en desarrollo, el norte y el sur. La división internacional del trabajo. Bolivia y América Latina en la economía mundial. El comercio justo y el desarrollo sostenible.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Las ideas que cambiaron el mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='La Ilustración y las revoluciones liberales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Leemos frases como "todos los seres humanos nacen libres e iguales" y "el poder reside en el pueblo". Los estudiantes reconocen ideas que hoy parecen obvias pero que en su época fueron revolucionarias. Recuperan el mundo moderno y las monarquías absolutas de 2° T1 y descubren cómo nuevas ideas desafiaron al absolutismo y encendieron grandes revoluciones. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ILUSTRACIÓN (la razón, la libertad y la igualdad; Montesquieu, Rousseau, Voltaire), la DIVISIÓN DE PODERES y la SOBERANÍA POPULAR. Estudiamos la INDEPENDENCIA DE ESTADOS UNIDOS y la REVOLUCIÓN FRANCESA (1789): causas, etapas y la DECLARACIÓN DE LOS DERECHOS DEL HOMBRE Y DEL CIUDADANO. Analizamos el fin del absolutismo, el nacimiento del LIBERALISMO y su influencia en la independencia de América Latina. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes comparan la Declaración de los Derechos del Hombre (1789) con los derechos de la CPE boliviana e identifican ideas heredadas de la Ilustración. En grupos, analizan cómo estas ideas influyeron en la independencia de América Latina y de Bolivia (vista en 1°), y presentan un mapa conceptual de las revoluciones liberales y su legado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Ilustración y las revoluciones liberales? ¿Cómo lo aprendí? ¿Por qué ideas como la libertad y la igualdad fueron revolucionarias? ¿Qué derechos actuales nacieron de esas luchas? ¿Cómo se conectan con la independencia de Bolivia? Valoramos las luchas históricas por la libertad y los derechos como herencia que debemos defender. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las luchas históricas por la libertad y los derechos como una herencia que se debe conocer y defender.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Ilustración, la división de poderes, la Revolución Francesa y su influencia en las independencias americanas.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara declaraciones de derechos y analiza la influencia de las ideas ilustradas en la independencia de América Latina.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las ideas que cambiaron el mundo',
    'Estudio de la Ilustración y las revoluciones liberales con la comparación de declaraciones de derechos y su legado en América.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Máquinas, fábricas y trabajadores"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='La Revolución Industrial y la cuestión social';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Comparamos cómo se hacía la ropa antes (a mano, en el hogar) y después (en grandes fábricas con máquinas). Vemos imágenes de obreros, incluidos niños, trabajando largas jornadas. Los estudiantes conversan sobre lo que ganaron y lo que sufrieron las personas con la industria. Recuperan el mundo moderno de 2° T1 y descubren la gran transformación de la Revolución Industrial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la REVOLUCIÓN INDUSTRIAL (la máquina de vapor, las FÁBRICAS, el paso de lo artesanal a lo industrial) y el CAPITALISMO industrial y la burguesía. Estudiamos las nuevas condiciones de vida y trabajo: la CLASE OBRERA, la explotación y el TRABAJO INFANTIL. Analizamos la CUESTIÓN SOCIAL, el surgimiento del MOVIMIENTO OBRERO y los sindicatos y las ideas sociales (liberalismo y socialismo) y el impacto ambiental. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan testimonios o datos de las condiciones de trabajo en las fábricas y las comparan con los derechos laborales actuales (jornada de 8 horas, prohibición del trabajo infantil). Investigan cómo el movimiento obrero conquistó esos derechos y elaboran una línea de tiempo o afiche sobre las luchas laborales, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Revolución Industrial y la cuestión social? ¿Cómo lo aprendí? ¿Por qué los derechos laborales que hoy tenemos son fruto de luchas? ¿Qué injusticias laborales persisten? ¿Cómo valoro el trabajo digno? Valoramos las conquistas del movimiento obrero y el derecho a un trabajo digno y justo para todas las personas. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora las conquistas del movimiento obrero y el derecho a un trabajo digno y justo y rechaza la explotación laboral.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la Revolución Industrial, el capitalismo, la cuestión social y el surgimiento del movimiento obrero.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza las condiciones de trabajo industriales, las compara con los derechos actuales e investiga las luchas del movimiento obrero.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Máquinas, fábricas y trabajadores',
    'Estudio de la Revolución Industrial y la cuestión social con el análisis de las luchas obreras y los derechos laborales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Imperios, guerras y el siglo XX"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='El imperialismo y las guerras mundiales';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de África repartida entre potencias europeas y fotografías de las guerras mundiales. Los estudiantes se preguntan por qué unos países dominaron a otros y cómo el mundo llegó a guerras tan devastadoras. Recuperan la Revolución Industrial y descubren que la búsqueda de mercados y materias primas llevó al imperialismo y a grandes conflictos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el IMPERIALISMO y el COLONIALISMO del siglo XIX (el reparto de África y Asia). Estudiamos la PRIMERA GUERRA MUNDIAL (causas y consecuencias), la REVOLUCIÓN RUSA (noción), la CRISIS DE 1929 y la SEGUNDA GUERRA MUNDIAL (el fascismo y el nazismo, el HOLOCAUSTO, las consecuencias y la creación de la ONU). Presentamos la GUERRA FRÍA y la DESCOLONIZACIÓN del siglo XX. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo del siglo XX con sus grandes hitos y analizan, a partir de fuentes, las consecuencias de una guerra mundial o del Holocausto, reflexionando sobre los derechos humanos. Investigan la descolonización de un país de África o Asia y la relacionan con la lucha de los pueblos, presentando sus conclusiones. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el imperialismo y las guerras mundiales? ¿Cómo lo aprendí? ¿Por qué debemos recordar tragedias como el Holocausto? ¿Qué nos enseñan las guerras sobre el valor de la paz? ¿Cómo se relaciona el imperialismo con las desigualdades actuales? Valoramos la paz, los derechos humanos y la condena de toda forma de dominación y violencia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la paz y los derechos humanos y condena toda forma de dominación, discriminación y violencia entre los pueblos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el imperialismo, las dos guerras mundiales, el Holocausto, la Guerra Fría y la descolonización del siglo XX.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo del siglo XX, analiza fuentes sobre los conflictos mundiales e investiga un proceso de descolonización.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Imperios, guerras y el siglo XX',
    'Estudio del imperialismo y las guerras mundiales con una línea de tiempo del siglo XX y la reflexión sobre la paz y los DDHH.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La economía del mundo globalizado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=2 AND titulo='La geografía económica y la globalización';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Revisamos de dónde vienen los productos que usamos (la ropa, el celular, la comida) y notamos que el mundo está conectado por el comercio. Los estudiantes conversan sobre por qué unos países venden materias primas baratas y otros productos elaborados caros. Recuperan la geografía de la población de 2° T1 y descubren la geografía económica y la globalización. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOGRAFÍA ECONÓMICA: las ACTIVIDADES ECONÓMICAS (sectores primario, secundario y terciario), los SISTEMAS ECONÓMICOS y el mercado. Estudiamos el COMERCIO MUNDIAL y la GLOBALIZACIÓN, el DESARROLLO DESIGUAL (países desarrollados y en desarrollo, norte y sur) y la división internacional del trabajo. Situamos a Bolivia y América Latina en la economía mundial y reflexionamos sobre el COMERCIO JUSTO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan la "ruta" de un producto desde la materia prima hasta el consumidor identificando qué países ganan más en la cadena. Comparan indicadores de un país desarrollado y uno en desarrollo, analizan el lugar de Bolivia (exportadora de materias primas) y proponen ideas para un comercio más justo y un desarrollo sostenible, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía económica y la globalización? ¿Cómo lo aprendí? ¿Por qué hay tanta desigualdad económica entre los países? ¿Qué significa que Bolivia exporte materias primas? ¿Cómo sería un comercio más justo? Valoramos una economía al servicio de las personas, el comercio justo y el desarrollo sostenible y soberano de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una economía al servicio de las personas y el comercio justo y asume el compromiso con el desarrollo sostenible y soberano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las actividades económicas, el comercio mundial, la globalización y el desarrollo desigual entre los países.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza la cadena económica de un producto, compara países y propone ideas de comercio justo y desarrollo sostenible para Bolivia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía del mundo globalizado',
    'Estudio de la geografía económica y la globalización con el análisis de la cadena de un producto y propuestas de comercio justo.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '2°' AND c.trimestre = 2;
