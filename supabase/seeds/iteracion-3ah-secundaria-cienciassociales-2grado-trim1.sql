-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ah — Secundaria · Ciencias Sociales · 2° · Trimestre 1
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 1° Sec (que saltó de la Antigüedad a la conquista):
--   llena el vacío de la historia mundial medieval y moderna — la Edad Media
--   y el feudalismo, las civilizaciones del mundo medieval, el Renacimiento
--   y el mundo moderno, y la geografía de la población mundial.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',1,1,
 'Desarrollamos la conciencia histórica y social mediante el estudio de la Edad Media, las civilizaciones del mundo medieval, el Renacimiento y el mundo moderno y la geografía de la población, a través de la investigación y el análisis de fuentes, para comprender la formación del mundo actual con pensamiento crítico.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en Edad Media, mundo moderno y población. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','2°',1,1,
 'Analizamos los procesos de la Edad Media, la diversidad de civilizaciones medievales, el Renacimiento y la formación del mundo moderno y la dinámica de la población mundial, valorando la diversidad cultural, para construir una mirada crítica y descolonizadora de la historia.',
 2, ARRAY['Educación intracultural, intercultural y plurilingüe','Educación descolonizadora'],
 'Variante B: énfasis en análisis histórico y mirada descolonizadora. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','2°',1,
 'La Edad Media y el feudalismo',
 'La caída del Imperio Romano de Occidente y el inicio de la Edad Media. Los reinos germánicos. El feudalismo: la organización social (señores, vasallos, siervos), el feudo y la economía agraria. La sociedad estamental y las relaciones de servidumbre. El poder de la Iglesia en la Europa medieval. La vida cotidiana en el campo y el castillo. Una mirada crítica a la desigualdad feudal.',
 1, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','2°',1,
 'Las civilizaciones del mundo medieval',
 'La diversidad de civilizaciones más allá de Europa. El mundo islámico: el surgimiento del islam, su expansión, su cultura, ciencia y aportes (matemáticas, medicina, álgebra). El Imperio Bizantino. Los grandes imperios y reinos de África (Mali, Songhai) y de Asia (China e India). Los intercambios culturales y comerciales (la Ruta de la Seda). Una visión no eurocéntrica de la historia.',
 2, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','2°',1,
 'El Renacimiento y el mundo moderno',
 'La Baja Edad Media: el resurgir de las ciudades, el comercio y la burguesía, y la crisis del feudalismo. El Renacimiento y el Humanismo: el arte, la ciencia y una nueva visión del ser humano. Los avances técnicos (la imprenta) y los grandes viajes. La formación de los Estados modernos y las monarquías. La Reforma religiosa. El inicio de la expansión europea y el contexto de la llegada a América.',
 4, 6, 'Educación intracultural, intercultural y plurilingüe', ''),
('Secundaria','Ciencias Sociales','2°',1,
 'La geografía de la población mundial',
 'La geografía de la población: distribución, densidad, crecimiento y estructura (pirámides de población). Los movimientos migratorios y sus causas y consecuencias. La población urbana y rural y la urbanización en el mundo. Los indicadores demográficos. La diversidad de los pueblos del mundo. La relación entre la población, los recursos y el territorio. La lectura e interpretación de mapas y gráficos de población.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Del fin de Roma al mundo feudal"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='La Edad Media y el feudalismo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos imágenes de castillos, caballeros y campesinos medievales y vemos la pirámide social del feudalismo. Los estudiantes conversan: ¿quién tenía la tierra y el poder?, ¿quién trabajaba?, ¿se podía cambiar de posición social? Recuperan las civilizaciones antiguas de 1° y descubren cómo, tras la caída de Roma, Europa se organizó de una forma muy desigual. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la CAÍDA del Imperio Romano de Occidente y el inicio de la EDAD MEDIA y los reinos germánicos. Estudiamos el FEUDALISMO: la organización social (señores, vasallos, siervos), el FEUDO y la economía agraria, la sociedad ESTAMENTAL y la servidumbre, y el poder de la IGLESIA. Analizamos críticamente la DESIGUALDAD del orden feudal y la vida cotidiana en el campo y el castillo. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un esquema de la pirámide feudal con los derechos y obligaciones de cada grupo y comparan la situación del señor y del siervo. En grupos, analizan un texto o imagen de la época y discuten la desigualdad feudal, relacionándola con formas de desigualdad que persisten hoy. Presentan sus análisis al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la Edad Media y el feudalismo? ¿Cómo lo aprendí? ¿Por qué era tan difícil cambiar de posición social en el feudalismo? ¿Qué desigualdades de aquella época me recuerdan a problemas actuales? ¿Cómo me ayuda la historia a entender las injusticias? Valoramos el estudio crítico de la historia para construir una sociedad más justa e igualitaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el estudio crítico de la historia para construir una sociedad más justa y rechaza las desigualdades y las injusticias sociales.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la caída de Roma, el inicio de la Edad Media y la organización social y económica del feudalismo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Representa la pirámide feudal, analiza fuentes de la época y relaciona críticamente la desigualdad feudal con problemas actuales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Del fin de Roma al mundo feudal',
    'Estudio de la Edad Media y el feudalismo con el análisis crítico de la desigualdad estamental y su relación con el presente.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Las civilizaciones del mundo medieval"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='Las civilizaciones del mundo medieval';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Mostramos aportes que usamos hoy: los números "arábigos", el álgebra, el papel, la brújula. Los estudiantes se sorprenden al descubrir que muchos vienen de civilizaciones no europeas. Conversan sobre por qué la historia suele contarse solo desde Europa. Recuperan las primeras civilizaciones de 1° y descubren la riqueza del mundo medieval islámico, africano y asiático. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos las CIVILIZACIONES del mundo medieval más allá de Europa. El MUNDO ISLÁMICO: el surgimiento y la expansión del islam y sus aportes (matemáticas, ÁLGEBRA, medicina, astronomía). El Imperio BIZANTINO. Los grandes imperios y reinos de ÁFRICA (Mali, Songhai) y de ASIA (China e India) y los intercambios de la RUTA DE LA SEDA. Promovemos una visión NO EUROCÉNTRICA de la historia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'En grupos, los estudiantes investigan una civilización medieval no europea (el mundo islámico, un imperio africano, China) y elaboran una ficha o exposición sobre su cultura, aportes e intercambios. Construyen un mapa de las grandes civilizaciones medievales y las rutas comerciales, y lo presentan valorando la diversidad de los pueblos del mundo. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las civilizaciones del mundo medieval? ¿Cómo lo aprendí? ¿Por qué es importante conocer la historia de los pueblos no europeos? ¿Qué aportes de estas civilizaciones uso hoy? ¿Por qué debemos cuestionar una historia contada solo desde Europa? Valoramos la diversidad cultural de la humanidad y una historia descolonizada e inclusiva. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la diversidad cultural de la humanidad y asume una mirada descolonizada e inclusiva de la historia mundial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende las civilizaciones medievales no europeas (mundo islámico, Bizancio, imperios de África y Asia) y sus aportes e intercambios.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Investiga y expone una civilización medieval no europea y representa en un mapa las civilizaciones y rutas comerciales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Las civilizaciones del mundo medieval',
    'Estudio de las civilizaciones medievales no europeas con una investigación y un mapa de culturas y rutas comerciales.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El Renacimiento y el mundo moderno"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='El Renacimiento y el mundo moderno';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos obras del Renacimiento y la primera imprenta, y conversamos sobre cómo habría cambiado el mundo cuando los libros dejaron de copiarse a mano. Los estudiantes notan un giro: el ser humano y la razón en el centro. Recuperan la conquista de América de 1° y descubren que ese hecho fue parte de un gran cambio: el paso del mundo medieval al moderno. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la BAJA EDAD MEDIA (el resurgir de las CIUDADES, el comercio y la BURGUESÍA y la crisis del feudalismo). Estudiamos el RENACIMIENTO y el HUMANISMO (el arte, la ciencia y una nueva visión del ser humano), los avances técnicos (la IMPRENTA) y los grandes viajes, la formación de los ESTADOS MODERNOS y las monarquías, y la REFORMA religiosa, situando en este marco la expansión europea hacia América. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran una línea de tiempo de la transición del mundo medieval al moderno con sus hitos (caída de Constantinopla, imprenta, llegada a América, Reforma). Investigan un personaje o invento del Renacimiento y su impacto, y analizan cómo estos cambios prepararon el mundo moderno, incluida la conquista de América. Presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el Renacimiento y el mundo moderno? ¿Cómo lo aprendí? ¿Por qué la imprenta cambió tanto la difusión del conocimiento? ¿Cómo se conecta este período con la llegada de los europeos a América? ¿Qué ideas de la modernidad seguimos viviendo? Valoramos la comprensión de los grandes cambios históricos para entender nuestro presente. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la comprensión de los grandes cambios históricos para entender el presente y demuestra interés por el conocimiento y la cultura.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la crisis del feudalismo, el Renacimiento, el Humanismo y la formación del mundo moderno y su relación con la expansión europea.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Construye una línea de tiempo de la transición a la modernidad e investiga un aporte del Renacimiento y su impacto histórico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El Renacimiento y el mundo moderno',
    'Estudio del Renacimiento y la formación del mundo moderno con una línea de tiempo de la transición a la modernidad.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "La población del mundo"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='2°'
      AND trimestre=1 AND titulo='La geografía de la población mundial';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Observamos un mapa de la población mundial y notamos que la gente se concentra en ciertas zonas y casi no habita otras. Los estudiantes conversan sobre por qué la gente migra del campo a la ciudad o de un país a otro, con ejemplos de su propia comunidad. Recuperan la geografía de América de 1° y amplían la mirada a la población del mundo entero. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GEOGRAFÍA DE LA POBLACIÓN: distribución, DENSIDAD, crecimiento y estructura (PIRÁMIDES DE POBLACIÓN). Estudiamos los MOVIMIENTOS MIGRATORIOS y sus causas y consecuencias, la población urbana y rural y la URBANIZACIÓN, y los principales INDICADORES demográficos. Reflexionamos sobre la relación entre la población, los recursos y el territorio y aprendemos a leer mapas y gráficos de población. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes interpretan pirámides de población y mapas de densidad y comparan la situación de dos países. Investigan un caso de migración (interna o internacional) que afecte a su comunidad, identificando causas y consecuencias, y elaboran un gráfico o informe con propuestas frente a sus efectos, que presentan al curso. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población mundial? ¿Cómo lo aprendí? ¿Por qué la gente migra y qué consecuencias tiene? ¿Cómo afecta la migración a mi comunidad? ¿Por qué debemos tratar con respeto a quienes migran? Valoramos la comprensión de la población para construir una convivencia solidaria y sin discriminación hacia los migrantes. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la convivencia solidaria y el respeto hacia los migrantes y rechaza la discriminación por origen o procedencia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la distribución, la estructura y los movimientos de la población mundial y los indicadores demográficos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Interpreta pirámides y mapas de población e investiga un caso de migración de su contexto con sus causas y consecuencias.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La población del mundo',
    'Estudio de la geografía de la población mundial con la interpretación de pirámides y mapas y una investigación sobre migración.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 2° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '2°' AND c.trimestre = 1;
