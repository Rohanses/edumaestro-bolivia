-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cl — Secundaria · Ciencias Sociales · 5° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre de 5° Sec: la ECONOMÍA POLÍTICA y el DESARROLLO — la economía
--   política, la economía de Bolivia, los modelos de desarrollo y el Vivir
--   Bien, y la globalización e integración.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',3,1,
 'Desarrollamos la conciencia crítica y económica mediante el estudio de la economía política, la economía plural de Bolivia, los modelos de desarrollo y el Vivir Bien y la globalización, a través del análisis, para comprender la realidad económica y asumir el compromiso con un desarrollo soberano y sostenible.',
 1, ARRAY['Educación productiva territorial','Educación para la convivencia con valores sociocomunitarios'],
 'Variante A: énfasis en economía política, desarrollo y Vivir Bien. Verbo: Desarrollamos.'),
('Secundaria','Ciencias Sociales','5°',3,1,
 'Analizamos la economía política, la economía plural de Bolivia, los modelos de desarrollo y la globalización con una mirada crítica, valorando el horizonte del Vivir Bien, para comprender la realidad económica y comprometernos con un desarrollo justo y sostenible al concluir el quinto grado.',
 2, ARRAY['Educación productiva territorial','Educación para la convivencia con valores sociocomunitarios'],
 'Variante B: énfasis en análisis económico crítico y desarrollo soberano. Verbo: Analizamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Ciencias Sociales','5°',3,
 'La economía política y los sistemas económicos',
 'La economía política como ciencia social. Los conceptos económicos básicos: producción, distribución, circulación y consumo. Los factores de producción y las relaciones de producción. Los sistemas económicos a lo largo de la historia (comunidad primitiva, esclavismo, feudalismo, capitalismo, socialismo). El mercado y el Estado en la economía. Las corrientes del pensamiento económico (liberal, marxista, keynesiana, nociones). El análisis crítico de la economía.',
 1, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','5°',3,
 'La economía plural de Bolivia',
 'El modelo económico social comunitario productivo. La economía plural: la economía estatal, privada, comunitaria y social cooperativa. Los recursos naturales y su nacionalización. La industrialización y el valor agregado. El comercio interno y externo. La distribución de la riqueza y la redistribución (los bonos y las políticas sociales). El rol del Estado en la economía boliviana. Los logros, los desafíos y los debates de la economía de Bolivia.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Ciencias Sociales','5°',3,
 'El desarrollo y el Vivir Bien',
 'El concepto de desarrollo y sus enfoques (crecimiento económico, desarrollo humano, desarrollo sostenible). Los indicadores del desarrollo (PIB, IDH, pobreza, desigualdad). Las críticas al desarrollismo y al extractivismo. El Vivir Bien (Suma Qamaña, Sumak Kawsay) como paradigma alternativo. La relación armónica con la Madre Tierra. El desarrollo sostenible y los Objetivos de Desarrollo Sostenible. El horizonte de un desarrollo integral, comunitario y en equilibrio con la naturaleza.',
 4, 6, 'Educación para la convivencia con valores sociocomunitarios', ''),
('Secundaria','Ciencias Sociales','5°',3,
 'La globalización y la integración',
 'La globalización: dimensiones económica, política, cultural y tecnológica. Las ventajas y los problemas de la globalización. Las transnacionales y los organismos internacionales (FMI, Banco Mundial, OMC). La división internacional del trabajo y la dependencia. Los procesos de integración regional (CAN, MERCOSUR, UNASUR, ALBA, CELAC). Bolivia en la economía mundial y latinoamericana. La soberanía y la integración de los pueblos. El lugar de Bolivia en un mundo globalizado.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Entender la economía: economía política"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='La economía política y los sistemas económicos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Partimos de cómo se produce, distribuye y consume lo que usamos, y de cómo han cambiado las formas de organizar la economía a lo largo de la historia. Los estudiantes reconocen los sistemas económicos. Recuperan la economía de 3°-4° y profundizan en la economía política y sus corrientes. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la ECONOMÍA POLÍTICA como ciencia social, los conceptos básicos (PRODUCCIÓN, DISTRIBUCIÓN, circulación, CONSUMO), los FACTORES y las RELACIONES de producción, los SISTEMAS ECONÓMICOS en la historia (comunidad primitiva, esclavismo, feudalismo, CAPITALISMO, SOCIALISMO), el MERCADO y el ESTADO, y las corrientes del pensamiento económico (LIBERAL, MARXISTA, KEYNESIANA). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes elaboran un cuadro comparativo de los sistemas económicos (relaciones de producción, propiedad, distribución) y analizan un fenómeno económico actual (la inflación, el desempleo, la riqueza) desde distintas corrientes del pensamiento económico, presentando un análisis crítico argumentado. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía política? ¿Cómo lo aprendí? ¿Por qué la economía es también política? ¿Cómo se diferencian los sistemas económicos? ¿Qué aportan las distintas corrientes? Valoramos la economía política como herramienta para comprender críticamente cómo se organiza la producción y la riqueza en la sociedad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Asume una mirada crítica y valora la economía política para comprender cómo se organiza la producción y la riqueza.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la economía política, los factores y relaciones de producción, los sistemas económicos y las corrientes del pensamiento.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara los sistemas económicos y analiza un fenómeno económico actual desde distintas corrientes del pensamiento.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Entender la economía: economía política',
    'Estudio de la economía política y los sistemas económicos con el análisis crítico de un fenómeno económico actual.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "La economía plural de Bolivia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='La economía plural de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Identificamos los distintos tipos de economía que conviven en Bolivia: las empresas estatales, las privadas, las cooperativas y la economía comunitaria. Los estudiantes reconocen la economía plural. Recuperan los recursos y la economía de Bolivia de 4° y profundizan en el modelo económico social comunitario productivo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el MODELO ECONÓMICO SOCIAL COMUNITARIO PRODUCTIVO y la ECONOMÍA PLURAL (estatal, privada, COMUNITARIA, social cooperativa), los RECURSOS NATURALES y su NACIONALIZACIÓN, la INDUSTRIALIZACIÓN y el VALOR AGREGADO, el COMERCIO, la DISTRIBUCIÓN de la riqueza y la REDISTRIBUCIÓN (bonos, políticas sociales), el ROL DEL ESTADO y los logros, desafíos y debates de la economía de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan la economía plural de Bolivia con datos (sectores, exportaciones, bonos, indicadores) y elaboran un esquema del modelo económico con sus logros y desafíos. Debaten o investigan un tema económico vigente de Bolivia (la industrialización, la redistribución, los recursos) y presentan una posición argumentada. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la economía plural de Bolivia? ¿Cómo lo aprendí? ¿Qué es la economía plural? ¿Por qué importa la nacionalización y la industrialización? ¿Cómo se redistribuye la riqueza? Valoramos la economía comunitaria y el debate informado sobre el modelo económico para un desarrollo justo y soberano de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora la economía comunitaria y el debate informado sobre el modelo económico para un desarrollo justo y soberano.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende el modelo económico social comunitario productivo, la economía plural, la nacionalización y la redistribución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza la economía plural de Bolivia con datos y argumenta una posición sobre un tema económico vigente del país.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'La economía plural de Bolivia',
    'Estudio de la economía plural y el modelo económico de Bolivia con el análisis de datos y un debate económico argumentado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Desarrollo y Vivir Bien"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='El desarrollo y el Vivir Bien';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Nos preguntamos qué significa "desarrollo": ¿crecer económicamente a cualquier costo o vivir bien en armonía? Los estudiantes contrastan el desarrollismo con el Vivir Bien. Recuperan el desarrollo sostenible y el Vivir Bien de 3°-4° y los profundizan como paradigmas en debate. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos el concepto de DESARROLLO y sus enfoques (CRECIMIENTO económico, desarrollo HUMANO, desarrollo SOSTENIBLE), los INDICADORES (PIB, IDH, pobreza, desigualdad), las CRÍTICAS al desarrollismo y al EXTRACTIVISMO, el VIVIR BIEN (Suma Qamaña, Sumak Kawsay) como paradigma alternativo, la relación con la MADRE TIERRA, los ODS y el horizonte de un desarrollo integral y comunitario. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes comparan indicadores de desarrollo (PIB e IDH de Bolivia y otros países) e interpretan qué miden y qué omiten. Contrastan el modelo desarrollista con el Vivir Bien y elaboran una propuesta de "buen vivir" para su comunidad que equilibre bienestar, comunidad y Madre Tierra, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el desarrollo y el Vivir Bien? ¿Cómo lo aprendí? ¿Qué miden y qué ocultan los indicadores como el PIB? ¿Qué propone el Vivir Bien frente al desarrollismo? ¿Cómo equilibrar bienestar y naturaleza? Valoramos el Vivir Bien como horizonte de un desarrollo integral, comunitario y en armonía con la Madre Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora el Vivir Bien como horizonte de un desarrollo integral, comunitario y en armonía con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende los enfoques e indicadores del desarrollo, las críticas al extractivismo y el paradigma del Vivir Bien.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Compara indicadores de desarrollo y elabora una propuesta de buen vivir para su comunidad en armonía con la naturaleza.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Desarrollo y Vivir Bien',
    'Estudio de los modelos de desarrollo y el Vivir Bien con la comparación de indicadores y una propuesta de buen vivir.',
    'productiva', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Bolivia en un mundo globalizado"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Ciencias Sociales' AND grado='5°'
      AND trimestre=3 AND titulo='La globalización y la integración';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Práctica',
   'Rastreamos de dónde vienen los productos, las tecnologías y las modas que usamos, y cómo el mundo está interconectado. Los estudiantes reconocen la globalización y sus efectos. Recuperan la globalización de 4° y la profundizan con la integración regional y el lugar de Bolivia en el mundo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Teoría',
   'Sistematizamos la GLOBALIZACIÓN (económica, política, cultural, tecnológica), sus VENTAJAS y PROBLEMAS, las TRANSNACIONALES y los ORGANISMOS internacionales (FMI, Banco Mundial, OMC), la DIVISIÓN internacional del trabajo y la DEPENDENCIA, los procesos de INTEGRACIÓN regional (CAN, MERCOSUR, UNASUR, ALBA, CELAC) y el lugar de BOLIVIA en la economía mundial y latinoamericana, con la soberanía y la integración de los pueblos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Producción',
   'Los estudiantes analizan un efecto de la globalización en Bolivia (en la economía, la cultura, la tecnología) ponderando ventajas y problemas, e investigan un proceso de integración regional y su importancia para Bolivia. Elaboran una conclusión argumentada sobre cómo Bolivia puede integrarse con soberanía, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Ciencias Sociales','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la globalización y la integración? ¿Cómo lo aprendí? ¿Qué ventajas y problemas trae la globalización? ¿Por qué importa la integración regional? ¿Cómo se integra Bolivia con soberanía? Valoramos una integración de los pueblos basada en la soberanía, la justicia y la complementariedad al concluir el quinto grado. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SER',
   'Valora una integración de los pueblos basada en la soberanía, la justicia y la complementariedad.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','SABER',
   'Comprende la globalización, los organismos internacionales, la dependencia y los procesos de integración regional.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Ciencias Sociales','HACER',
   'Analiza un efecto de la globalización en Bolivia e investiga un proceso de integración regional y su importancia.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en un mundo globalizado',
    'Estudio de la globalización y la integración regional con el análisis de un efecto en Bolivia y la integración soberana.',
    'investigativa', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Ciencias Sociales 5° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Ciencias Sociales' AND c.grado = '5°' AND c.trimestre = 3;
