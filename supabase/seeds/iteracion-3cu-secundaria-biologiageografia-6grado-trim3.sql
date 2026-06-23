-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3cu — Secundaria · Biología-Geografía · 6° · Trimestre 3
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Cierre del área en Secundaria: la geografía física global, la geografía de
--   la población y las ciudades, la geopolítica y Bolivia en el mundo y los
--   desafíos globales y el desarrollo sostenible.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','6°',3,1,
 'Desarrollamos la comprensión del territorio y el mundo mediante el estudio de la geografía física global, la geografía de la población y las ciudades, la geopolítica y Bolivia en el mundo y los desafíos globales, a través del análisis, para comprender la dinámica planetaria y el lugar de Bolivia con conciencia geográfica y soberana.',
 1, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en geografía global, geopolítica y desafíos. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','6°',3,1,
 'Investigamos los grandes sistemas físicos de la Tierra, la población y las ciudades del mundo, la geopolítica y la posición de Bolivia y los desafíos globales, mediante el análisis cartográfico y de casos, para comprender el mundo y asumir el compromiso con la soberanía y el desarrollo sostenible al culminar la secundaria.',
 2, ARRAY['Educación productiva territorial','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en el análisis del mundo y la soberanía. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','6°',3,
 'La geografía física global',
 'La Tierra como sistema: litosfera, hidrosfera, atmósfera y biosfera. La dinámica de la litosfera (tectónica de placas, relieve, riesgos geológicos). La dinámica atmosférica y los climas del mundo. La hidrosfera: océanos, corrientes y agua dulce. La interacción de los sistemas terrestres. Los grandes paisajes y biomas del planeta. El análisis cartográfico y las herramientas geográficas (SIG, nociones). La comprensión integral de los sistemas físicos de la Tierra.',
 1, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','6°',3,
 'La geografía de la población y las ciudades',
 'La población mundial: distribución, crecimiento y estructura. La transición demográfica. Las migraciones internacionales y sus causas y efectos. La urbanización y las grandes ciudades del mundo. Los problemas urbanos (desigualdad, marginalidad, sostenibilidad). La población y las ciudades de Bolivia en el contexto mundial. La relación entre la población, los recursos y el territorio. Los desafíos demográficos y urbanos del siglo XXI.',
 2, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','6°',3,
 'La geopolítica y Bolivia en el mundo',
 'La geopolítica y la organización política del mundo. Los Estados, las fronteras y los conflictos territoriales. Los recursos estratégicos y la geopolítica (agua, energía, minerales, litio). Los bloques geopolíticos y las potencias. Bolivia en el contexto geopolítico sudamericano y mundial. La cuestión marítima y la integración. Los recursos estratégicos de Bolivia (gas, litio, agua, biodiversidad). La soberanía, los recursos y la posición geopolítica de Bolivia.',
 4, 6, 'Educación productiva territorial', ''),
('Secundaria','Biología-Geografía','6°',3,
 'Los desafíos globales y el desarrollo sostenible',
 'Los grandes desafíos globales del siglo XXI: la crisis ambiental y climática, la desigualdad, el agua, la energía, la seguridad alimentaria y las migraciones. Los Objetivos de Desarrollo Sostenible (ODS) y la Agenda 2030. La relación entre lo global y lo local. La geografía del desarrollo y las desigualdades mundiales. El rol de Bolivia y los pueblos frente a los desafíos globales. El Vivir Bien como propuesta. El proyecto de investigación geográfica sobre un desafío del territorio.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El planeta como sistema"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='La geografía física global';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Relacionamos un terremoto, un clima y una corriente marina con los grandes sistemas de la Tierra y vemos cómo interactúan. Los estudiantes integran lo aprendido sobre la geografía física. Recuperan el relieve, el clima y la hidrografía de años previos y los unifican como sistemas terrestres globales. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la TIERRA como SISTEMA (LITOSFERA, HIDROSFERA, ATMÓSFERA, BIOSFERA), la dinámica de la LITOSFERA (TECTÓNICA DE PLACAS, relieve, RIESGOS geológicos), la dinámica ATMOSFÉRICA y los CLIMAS del mundo, la HIDROSFERA (océanos, CORRIENTES, agua dulce), la INTERACCIÓN de los sistemas, los BIOMAS del planeta y el análisis CARTOGRÁFICO y los SIG. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran e interpretan mapas temáticos (de placas, climas, biomas o corrientes) y analizan cómo interactúan los sistemas terrestres en una región. Explican un fenómeno geográfico (un riesgo sísmico, un clima, una corriente) integrando varios sistemas, y presentan su análisis cartográfico. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física global? ¿Cómo lo aprendí? ¿Cómo interactúan los sistemas de la Tierra? ¿Cómo leo e interpreto un mapa temático? ¿Para qué sirven los SIG? Valoramos la Tierra como un sistema integrado y la geografía como ciencia para comprender la dinámica de nuestro planeta. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la Tierra como sistema integrado y la geografía como ciencia para comprender la dinámica del planeta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los sistemas terrestres, la tectónica, los climas, la hidrosfera, los biomas y el análisis cartográfico.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora e interpreta mapas temáticos y explica un fenómeno geográfico integrando varios sistemas terrestres.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta como sistema',
    'Estudio de la geografía física global con la elaboración e interpretación de mapas temáticos de los sistemas terrestres.',
    'investigativa', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "Población, migraciones y ciudades"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='La geografía de la población y las ciudades';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos por qué unas regiones del mundo están abarrotadas y otras vacías, por qué la gente migra y por qué las ciudades crecen sin parar. Los estudiantes relacionan población, migración y territorio. Recuperan la población de Bolivia de 5° y la sitúan en el contexto mundial. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la POBLACIÓN MUNDIAL (DISTRIBUCIÓN, CRECIMIENTO, ESTRUCTURA), la TRANSICIÓN DEMOGRÁFICA, las MIGRACIONES internacionales (causas y efectos), la URBANIZACIÓN y las grandes CIUDADES, los PROBLEMAS URBANOS (desigualdad, marginalidad, sostenibilidad), la población de BOLIVIA en el contexto mundial y la relación entre POBLACIÓN, RECURSOS y TERRITORIO. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan e interpretan pirámides de población y datos demográficos (del mundo y de Bolivia) y elaboran un mapa o gráfico de las migraciones o la urbanización. Investigan un problema demográfico o urbano (la migración, el crecimiento de una ciudad) y proponen ideas para abordarlo, presentando su análisis. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la población y las ciudades? ¿Cómo lo aprendí? ¿Qué es la transición demográfica? ¿Por qué migra la gente? ¿Qué desafíos traen las ciudades? Valoramos la geografía de la población para comprender los grandes movimientos humanos y los desafíos demográficos y urbanos con sentido social. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la geografía de la población para comprender los movimientos humanos con sentido social y empatía hacia el migrante.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la población mundial, la transición demográfica, las migraciones, la urbanización y los problemas urbanos.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Interpreta pirámides y datos demográficos, mapea migraciones o urbanización e investiga un problema demográfico o urbano.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Población, migraciones y ciudades',
    'Estudio de la geografía de la población con el análisis de pirámides y datos y la investigación de un problema demográfico o urbano.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia en el tablero mundial: geopolítica"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='La geopolítica y Bolivia en el mundo';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos por qué los países disputan recursos como el agua, el gas o el litio, y la posición estratégica de Bolivia, con sus recursos y su demanda marítima. Los estudiantes comprenden la geopolítica. Recuperan los recursos y las fronteras de Bolivia de años previos y los analizan geopolíticamente. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOPOLÍTICA y la organización política del mundo, los ESTADOS, las FRONTERAS y los CONFLICTOS territoriales, los RECURSOS ESTRATÉGICOS (AGUA, ENERGÍA, minerales, LITIO), los BLOQUES geopolíticos y las POTENCIAS, BOLIVIA en el contexto sudamericano y mundial, la CUESTIÓN MARÍTIMA y la integración y los RECURSOS ESTRATÉGICOS de Bolivia (gas, litio, agua, biodiversidad). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa geopolítico de Bolivia (recursos estratégicos, fronteras, posición regional) y analizan un tema geopolítico (el litio, el gas, el agua, la salida al mar) ponderando su importancia. Argumentan una posición sobre cómo Bolivia puede aprovechar sus recursos con soberanía, y la presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geopolítica y Bolivia en el mundo? ¿Cómo lo aprendí? ¿Por qué los recursos son estratégicos? ¿Qué posición geopolítica tiene Bolivia? ¿Cómo defiendo nuestros recursos y soberanía? Valoramos la conciencia geopolítica y el compromiso con la soberanía y el aprovechamiento estratégico de los recursos de Bolivia. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume la conciencia geopolítica y el compromiso con la soberanía y el aprovechamiento estratégico de los recursos de Bolivia.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la geopolítica, los recursos estratégicos, los bloques y la posición geopolítica de Bolivia en el mundo.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa geopolítico de Bolivia y argumenta una posición sobre el aprovechamiento soberano de un recurso estratégico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia en el tablero mundial: geopolítica',
    'Estudio de la geopolítica y Bolivia en el mundo con un mapa geopolítico y el análisis de un recurso estratégico.',
    'investigativa', 6, 'basicos', 'bs_0_10', 10,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Desafíos globales: proyecto geográfico"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=3 AND titulo='Los desafíos globales y el desarrollo sostenible';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Identificamos los grandes desafíos del siglo XXI (el clima, el agua, la desigualdad, las migraciones) y cómo conectan lo global con lo local. Los estudiantes asumen su rol como ciudadanos del mundo. Integran toda la biología y la geografía de la secundaria en un proyecto sobre un desafío del territorio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los DESAFÍOS GLOBALES del siglo XXI (crisis CLIMÁTICA, DESIGUALDAD, AGUA, ENERGÍA, SEGURIDAD ALIMENTARIA, MIGRACIONES), los OBJETIVOS DE DESARROLLO SOSTENIBLE y la AGENDA 2030, la relación entre lo GLOBAL y lo LOCAL, la geografía del DESARROLLO y las DESIGUALDADES mundiales, el rol de Bolivia y los pueblos y el VIVIR BIEN como propuesta. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Como proyecto final integrador, los estudiantes investigan un desafío global presente en su territorio (agua, biodiversidad, clima, residuos, alimentación): lo analizan con datos y mapas, lo vinculan con los ODS y proponen acciones locales viables. Presentan su proyecto de investigación geográfica como cierre del área. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los desafíos globales? ¿Cómo lo aprendí? ¿Cómo conectan lo global y lo local? ¿Qué proponen los ODS y el Vivir Bien? ¿Qué puedo hacer desde mi territorio? Valoramos el compromiso con el desarrollo sostenible y el Vivir Bien y nuestro rol como ciudadanos responsables del planeta al culminar la secundaria. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el compromiso con el desarrollo sostenible y el Vivir Bien y su rol como ciudadano responsable del planeta.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los desafíos globales del siglo XXI, los ODS, la relación global-local y el desarrollo sostenible.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Desarrolla un proyecto de investigación geográfica sobre un desafío del territorio vinculado a los ODS con acciones locales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Desafíos globales: proyecto geográfico',
    'Proyecto de investigación geográfica sobre un desafío global del territorio vinculado a los ODS como cierre del área.',
    'productiva', 6, 'basicos', 'bs_0_10', 11,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 6° T3' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '6°' AND c.trimestre = 3;
