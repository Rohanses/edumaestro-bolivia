-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3aq — Secundaria · Biología-Geografía · 3° · Trimestre 1
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec (célula, reinos, cuerpo humano) → la genética y
--   la herencia, la evolución de la vida, y la geografía física de Bolivia.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','3°',1,1,
 'Desarrollamos la comprensión científica de la vida y del territorio mediante el estudio de la genética y la herencia, la evolución de los seres vivos y la geografía física de Bolivia, a través de la investigación, para fortalecer el pensamiento científico y la valoración de la diversidad y el territorio.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en genética, evolución y geografía de Bolivia. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','3°',1,1,
 'Investigamos las leyes de la herencia, los mecanismos de la evolución y la geografía física del territorio boliviano, relacionando la biología y la geografía con la conservación de la vida y la identidad territorial, para asumir una conciencia científica y ambiental crítica.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante B: énfasis en investigación y conciencia científica. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','3°',1,
 'La genética y las leyes de la herencia',
 'La genética como ciencia de la herencia. El ADN, los genes y los cromosomas (repaso desde 2°). El genotipo y el fenotipo. Los caracteres hereditarios. Las leyes de Mendel (segregación y distribución independiente) con cruces sencillos (cuadro de Punnett). La herencia de los grupos sanguíneos y la determinación del sexo. Las nociones de dominancia, recesividad y herencia en la vida cotidiana.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','3°',1,
 'La evolución de la vida',
 'El origen y la evolución de la vida en la Tierra. Las pruebas de la evolución (fósiles, anatomía comparada). Las teorías evolutivas: Lamarck y, sobre todo, Darwin (la selección natural). La adaptación y la variabilidad. La especiación. La evolución humana (hominización, repaso ampliado). La biodiversidad como resultado de la evolución. El debate ciencia y sociedad en torno a la evolución.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','3°',1,
 'Genética, mutaciones y la diversidad de la vida',
 'Las mutaciones: cambios en el material genético y sus causas (naturales y ambientales). El papel de las mutaciones en la variabilidad y la evolución. La diversidad genética dentro de las especies. La importancia de conservar la diversidad genética (semillas nativas, razas locales). Los agentes mutagénicos y el cuidado de la salud. La relación entre genética, ambiente y biodiversidad de Bolivia.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','3°',1,
 'La geografía física de Bolivia',
 'El territorio boliviano: ubicación, límites y extensión. El relieve de Bolivia (cordilleras Occidental y Oriental, Altiplano, valles, llanos). La hidrografía: las cuencas del Amazonas, del Plata y endorreica (lago Titicaca, Poopó, salares). Los pisos ecológicos y los climas. Las ecorregiones de Bolivia. La relación entre el relieve, el clima y la vida. La lectura de mapas físicos del país.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Los secretos de la herencia"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='La genética y las leyes de la herencia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos parecidos y diferencias entre familiares (color de ojos, forma del cabello, hoyuelos) y nos preguntamos por qué un hijo se parece a sus padres pero no es idéntico. Los estudiantes registran caracteres propios y de su familia. Recuperan el ADN y la división celular de 2° y descubren la genética y las leyes de la herencia. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GENÉTICA: el ADN, los GENES y los CROMOSOMAS, y el GENOTIPO y el FENOTIPO. Estudiamos las LEYES DE MENDEL (segregación y distribución independiente) con cruces sencillos usando el CUADRO DE PUNNETT, y nociones de DOMINANCIA y RECESIVIDAD. Presentamos la herencia de los GRUPOS SANGUÍNEOS y la determinación del SEXO, conectando la genética con la vida cotidiana. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes resuelven cruces genéticos sencillos con el cuadro de Punnett y predicen proporciones de fenotipos (por ejemplo, color de un carácter). Analizan la herencia de un rasgo en su propia familia (árbol genealógico de un carácter) y presentan sus resultados explicando dominancia y recesividad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la genética y la herencia? ¿Cómo lo aprendí? ¿Por qué nos parecemos y a la vez somos distintos? ¿Cómo predice la genética la herencia de un carácter? ¿Qué implicaciones tiene conocer nuestra herencia? Valoramos el conocimiento de la vida con respeto, sin discriminación por características hereditarias. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el conocimiento de la herencia con respeto y rechaza toda discriminación por características hereditarias o de origen.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los genes, el genotipo y el fenotipo y las leyes de Mendel de la herencia con dominancia y recesividad.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Resuelve cruces genéticos con el cuadro de Punnett y analiza la herencia de un carácter en un árbol genealógico.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los secretos de la herencia',
    'Estudio de la genética y las leyes de Mendel con cruces en el cuadro de Punnett y el análisis de la herencia familiar.',
    'investigativa', 6, 'basicos', 'bs_0_10', 2,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El viaje de la evolución"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='La evolución de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos imágenes de fósiles y de animales con estructuras parecidas (la mano humana, la aleta de una ballena, el ala de un ave). Los estudiantes se preguntan por qué seres tan distintos comparten estructuras y por qué hay especies que ya no existen. Recuperan la biodiversidad de 1°-2° y descubren la evolución de la vida. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos el origen y la EVOLUCIÓN de la vida y sus PRUEBAS (fósiles, anatomía comparada). Estudiamos las TEORÍAS evolutivas: LAMARCK y sobre todo DARWIN (la SELECCIÓN NATURAL), la ADAPTACIÓN, la VARIABILIDAD y la ESPECIACIÓN. Abordamos la EVOLUCIÓN HUMANA (hominización) y la biodiversidad como resultado de la evolución, distinguiendo la explicación científica del debate social. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan un caso de adaptación y selección natural (por ejemplo, el camuflaje o la resistencia de bacterias a antibióticos) y explican cómo actúa la selección natural. Elaboran un esquema de las pruebas de la evolución o una línea de tiempo de la evolución de un grupo de seres vivos, y la presentan argumentando con evidencias. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la evolución de la vida? ¿Cómo lo aprendí? ¿Cómo explica la selección natural la diversidad de la vida? ¿Por qué la evolución es una teoría científica respaldada por evidencias? ¿Cómo distingo ciencia de creencia? Valoramos el pensamiento científico basado en evidencias y el respeto por las distintas miradas culturales sobre el origen de la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el pensamiento científico basado en evidencias y respeta las distintas miradas culturales sobre el origen de la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las pruebas y las teorías de la evolución, la selección natural, la adaptación y la especiación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza casos de adaptación y selección natural y representa las pruebas o la línea de tiempo de la evolución con evidencias.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El viaje de la evolución',
    'Estudio de la evolución y la selección natural con el análisis de casos de adaptación y las pruebas de la evolución.',
    'investigativa', 6, 'basicos', 'bs_0_10', 3,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Mutaciones y diversidad genética"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='Genética, mutaciones y la diversidad de la vida';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Mostramos ejemplos de variedad dentro de una especie: las muchas variedades de papa o de maíz de Bolivia, o colores y formas inusuales en plantas y animales. Los estudiantes se preguntan de dónde viene tanta variedad. Recuperan la genética y la evolución y descubren las mutaciones como fuente de variabilidad y diversidad. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las MUTACIONES: cambios en el material genético y sus CAUSAS (naturales y ambientales). Explicamos su papel en la VARIABILIDAD y la evolución y la DIVERSIDAD GENÉTICA dentro de las especies. Destacamos la importancia de CONSERVAR la diversidad genética (SEMILLAS NATIVAS, razas locales), los AGENTES MUTAGÉNICOS y el cuidado de la salud, y la relación entre genética, ambiente y biodiversidad de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan la diversidad genética de un cultivo nativo de Bolivia (papa, maíz, quinua) y su importancia para la seguridad alimentaria. Analizan cómo las mutaciones y la selección de los pueblos originaron esa diversidad, y elaboran un afiche o catálogo de variedades nativas con propuestas para conservarlas, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre las mutaciones y la diversidad genética? ¿Cómo lo aprendí? ¿Por qué es importante conservar las semillas nativas? ¿Cómo contribuyeron nuestros pueblos a la diversidad de cultivos? ¿Qué agentes dañan el material genético? Valoramos la diversidad genética y los saberes ancestrales como patrimonio para la seguridad alimentaria y la vida. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad genética y los saberes ancestrales como patrimonio para la seguridad alimentaria y la vida.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las mutaciones, sus causas y su papel en la variabilidad y la importancia de la diversidad genética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga la diversidad genética de un cultivo nativo y propone medidas para conservar las semillas y razas locales.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Mutaciones y diversidad genética',
    'Estudio de las mutaciones y la diversidad genética con la investigación de un cultivo nativo de Bolivia y su conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 4,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El territorio boliviano"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='3°'
      AND trimestre=1 AND titulo='La geografía física de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos un mapa físico de Bolivia y fotografías de sus paisajes (el Altiplano, los Yungas, la Amazonía, el Chaco, los salares). Los estudiantes ubican su región y comentan cómo cambia el paisaje de una zona a otra. Recuperan la geografía física del mundo y de América de 2° y la enfocan ahora en el territorio boliviano. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la GEOGRAFÍA FÍSICA de Bolivia: ubicación, límites y extensión; el RELIEVE (cordilleras Occidental y Oriental, ALTIPLANO, valles, llanos); la HIDROGRAFÍA (cuencas del AMAZONAS, del PLATA y ENDORREICA: Titicaca, Poopó, salares); los PISOS ECOLÓGICOS y los CLIMAS; y las ECORREGIONES de Bolivia. Analizamos la relación entre el relieve, el clima y la vida con la lectura de mapas físicos. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un mapa físico de Bolivia rotulando relieve, cuencas y ecorregiones, y una ficha de su propia ecorregión (relieve, clima, hidrografía, flora y fauna). Relacionan las características físicas con la vida y la producción de cada región y presentan sus mapas y fichas valorando la diversidad del territorio. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la geografía física de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia tiene una geografía tan diversa? ¿Cómo influye el relieve y el clima en la vida de cada región? ¿Qué aporta mi región al país? Valoramos la diversidad geográfica de Bolivia como riqueza natural y base de la identidad territorial. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la diversidad geográfica de Bolivia como riqueza natural y base de la identidad territorial.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende el relieve, la hidrografía, los pisos ecológicos y las ecorregiones de Bolivia y su relación con el clima y la vida.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Elabora un mapa físico de Bolivia, caracteriza su ecorregión y relaciona las condiciones físicas con la vida y la producción.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El territorio boliviano',
    'Estudio de la geografía física de Bolivia (relieve, cuencas, ecorregiones) con un mapa físico y la caracterización de la ecorregión propia.',
    'productiva', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 3° T1' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '3°' AND c.trimestre = 1;
