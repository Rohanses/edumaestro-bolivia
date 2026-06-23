-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3z — Secundaria · Biología-Geografía · 2° · Trimestre 2
-- MONO-ÁREA (área integrada Biología-Geografía del SEP).
-- Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 2° Sec T1: los microorganismos (mónera, protista,
--   hongos), el reino vegetal, el reino animal y los recursos naturales y
--   la sostenibilidad.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','2°',2,1,
 'Desarrollamos la comprensión científica de la diversidad de la vida mediante el estudio de los microorganismos, el reino vegetal, el reino animal y los recursos naturales, para fortalecer el pensamiento científico, la valoración de la biodiversidad y el cuidado de la Madre Tierra.',
 1, ARRAY['Educación en convivencia con la Madre Tierra','Educación científica y tecnológica'],
 'Variante A: énfasis en la diversidad de los reinos y los recursos. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','2°',2,1,
 'Investigamos los microorganismos, las plantas y los animales y el aprovechamiento sostenible de los recursos naturales, relacionando la biodiversidad con la conservación de la vida y el territorio, para asumir una conciencia ambiental crítica y productiva.',
 2, ARRAY['Educación en convivencia con la Madre Tierra','Educación productiva territorial'],
 'Variante B: énfasis en investigación, biodiversidad y sostenibilidad. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','2°',2,
 'Los microorganismos: móneras, protistas y hongos',
 'La diversidad de los seres microscópicos. El reino MÓNERA: las bacterias (estructura, formas, reproducción) y su papel beneficioso y perjudicial. El reino PROTISTA: protozoos y algas. El reino de los HONGOS (fungi): mohos, levaduras y setas. La importancia de los microorganismos: en la salud (enfermedades y antibióticos), en la alimentación (fermentación: pan, yogur, chicha) y en el ambiente (descomponedores).',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','2°',2,
 'El reino vegetal: las plantas',
 'La clasificación de las plantas: sin semilla (musgos y helechos) y con semilla (gimnospermas y angiospermas). La morfología vegetal: raíz, tallo, hoja, flor, fruto y semilla y sus funciones. La fisiología de las plantas: la fotosíntesis (profundización), la respiración, la transpiración y el transporte de savia. La reproducción de las plantas (polinización, fecundación, dispersión). La importancia de las plantas y la flora de Bolivia.',
 2, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','2°',2,
 'El reino animal: invertebrados y vertebrados',
 'La clasificación del reino animal. Los INVERTEBRADOS: poríferos, celentéreos, gusanos, moluscos, artrópodos (insectos, arácnidos, crustáceos) y equinodermos. Los VERTEBRADOS: peces, anfibios, reptiles, aves y mamíferos, con sus características y adaptaciones. La función de cada grupo en los ecosistemas. La fauna de Bolivia y las especies emblemáticas y en peligro.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','2°',2,
 'Los recursos naturales y la sostenibilidad',
 'Los recursos naturales: renovables (agua, suelo, bosques, flora, fauna) y no renovables (minerales, hidrocarburos). La distribución de los recursos en Bolivia (minería, gas, litio, biodiversidad, agua). El aprovechamiento racional y el manejo sostenible. La sobreexplotación y sus consecuencias. El desarrollo sostenible y el Vivir Bien. La responsabilidad intergeneracional en el uso de los recursos.',
 6, 6, 'Educación productiva territorial', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "El mundo invisible de los microorganismos"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='Los microorganismos: móneras, protistas y hongos';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de hechos cotidianos: el pan que leuda, el yogur y la chicha que fermentan, el moho que aparece en la fruta, una infección que nos enferma. Los estudiantes conversan: ¿qué tienen en común? Descubren que hay seres vivos invisibles a simple vista —los microorganismos— que influyen en nuestra vida, a veces ayudándonos y a veces perjudicándonos. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los REINOS de los microorganismos: MÓNERA (las BACTERIAS: estructura, formas, reproducción y su papel beneficioso y perjudicial), PROTISTA (protozoos y algas) y HONGOS (mohos, levaduras y setas). Estudiamos su IMPORTANCIA: en la salud (enfermedades y antibióticos), en la alimentación (FERMENTACIÓN: pan, yogur, chicha) y en el ambiente (descomponedores). (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan un microorganismo y su importancia (una bacteria útil, un hongo de la fermentación, un protozoo causante de enfermedad) y elaboran una ficha o afiche. Realizan o documentan un proceso de fermentación casera (yogur o pan) explicando el papel del microorganismo, y proponen medidas de higiene para prevenir enfermedades. Presentan sus trabajos. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los microorganismos? ¿Cómo lo aprendí? ¿Por qué no todos los microorganismos son "malos"? ¿Cómo aprovechamos los microbios en la alimentación de nuestros pueblos? ¿Qué hábitos de higiene me protegen de los dañinos? Valoramos el conocimiento científico para cuidar la salud y aprovechar la vida microscópica con responsabilidad. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora el papel de los microorganismos en la vida y la cultura y asume hábitos de higiene para el cuidado de la salud.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los reinos mónera, protista y hongos y la importancia de los microorganismos en la salud, la alimentación y el ambiente.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga y explica microorganismos y procesos de fermentación y propone medidas de higiene para prevenir enfermedades.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El mundo invisible de los microorganismos',
    'Estudio de móneras, protistas y hongos y su importancia con la documentación de un proceso de fermentación y medidas de higiene.',
    'investigativa', 6, 'basicos', 'bs_0_10', 5,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El reino de las plantas"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='El reino vegetal: las plantas';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos plantas reales del entorno (una hierba, un helecho, un árbol con flores y frutos) e identificamos sus partes. Los estudiantes se preguntan cómo se alimenta una planta, cómo "bebe" agua del suelo y cómo se reproduce. Recuperan la fotosíntesis vista en 1° y profundizan en cómo funcionan las plantas, base de la vida en la Tierra. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la CLASIFICACIÓN de las plantas (sin semilla: musgos y helechos; con semilla: gimnospermas y angiospermas) y la MORFOLOGÍA vegetal (raíz, tallo, hoja, flor, fruto, semilla y sus funciones). Estudiamos la FISIOLOGÍA: la FOTOSÍNTESIS en profundidad, la respiración, la transpiración y el transporte de savia, y la REPRODUCCIÓN (polinización, fecundación, dispersión). Valoramos la flora de Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes elaboran un herbario sencillo o un esquema rotulado de una planta con sus partes y funciones, y explican el proceso de la fotosíntesis con un diagrama. Investigan una planta útil de su región (alimenticia, medicinal) y su importancia cultural, y presentan sus trabajos relacionando las plantas con la alimentación, la salud y el equilibrio ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el reino vegetal? ¿Cómo lo aprendí? ¿Por qué las plantas son la base de la vida y productoras de oxígeno? ¿Qué plantas útiles conozco en mi comunidad? ¿Cómo puedo cuidar y valorar la flora? Valoramos las plantas y la sabiduría de nuestros pueblos sobre ellas como patrimonio natural y cultural. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora las plantas como base de la vida y la sabiduría de los pueblos sobre la flora y asume el cuidado del patrimonio natural.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la clasificación, la morfología y la fisiología de las plantas y su reproducción y su importancia para la vida.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Identifica y rotula las partes de las plantas, explica la fotosíntesis e investiga plantas útiles de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reino de las plantas',
    'Estudio de la morfología y la fisiología vegetal con un herbario y la investigación de plantas útiles de la región.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "El reino animal y su diversidad"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='El reino animal: invertebrados y vertebrados';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hacemos una lista de animales que conocemos (una hormiga, una lombriz, un pez, una rana, un cóndor, una llama) y tratamos de agruparlos. Los estudiantes notan que algunos tienen "huesos" y otros no, y que cada grupo vive y se mueve distinto. Descubren la enorme diversidad del reino animal y la necesidad de clasificarlo para estudiarlo. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la CLASIFICACIÓN del reino animal. Los INVERTEBRADOS: poríferos, celentéreos, gusanos, moluscos, ARTRÓPODOS (insectos, arácnidos, crustáceos) y equinodermos. Los VERTEBRADOS: peces, anfibios, reptiles, aves y mamíferos, con sus características y ADAPTACIONES. Analizamos la función de cada grupo en los ecosistemas y la FAUNA de Bolivia, con especies emblemáticas y en peligro. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes construyen una clave o cuadro de clasificación de animales con ejemplos de cada grupo, y elaboran una ficha de una especie de la fauna boliviana (hábitat, características, grupo, estado de conservación). En grupos, proponen acciones para proteger una especie en peligro de su región y presentan su campaña. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre el reino animal y su diversidad? ¿Cómo lo aprendí? ¿Por qué es importante clasificar a los animales? ¿Qué papel cumple cada grupo en el equilibrio de la naturaleza? ¿Cómo puedo proteger la fauna de mi región? Valoramos la biodiversidad animal de Bolivia como patrimonio y asumimos su conservación. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad animal de Bolivia como patrimonio y asume compromisos para la conservación de la fauna.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la clasificación de los invertebrados y vertebrados, sus características y adaptaciones y la fauna de Bolivia.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Clasifica animales según sus características, elabora fichas de especies bolivianas y propone acciones de conservación de la fauna.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El reino animal y su diversidad',
    'Estudio de la clasificación de invertebrados y vertebrados con fichas de la fauna boliviana y una campaña de conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "Los recursos de la Madre Tierra"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='2°'
      AND trimestre=2 AND titulo='Los recursos naturales y la sostenibilidad';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Partimos de productos que usamos a diario (el gas de la cocina, el agua, los minerales del celular, la madera, los alimentos) y rastreamos de dónde vienen. Los estudiantes conversan sobre cuáles se agotan y cuáles se renuevan, y sobre la riqueza natural de Bolivia (gas, litio, biodiversidad). Descubren la diferencia entre recursos renovables y no renovables. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos los RECURSOS NATURALES: RENOVABLES (agua, suelo, bosques, flora, fauna) y NO RENOVABLES (minerales, hidrocarburos). Estudiamos la DISTRIBUCIÓN de los recursos en Bolivia (minería, gas, LITIO, biodiversidad, agua), el aprovechamiento RACIONAL y el MANEJO SOSTENIBLE, la SOBREEXPLOTACIÓN y sus consecuencias. Reflexionamos sobre el DESARROLLO SOSTENIBLE, el Vivir Bien y la responsabilidad intergeneracional. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes elaboran un mapa de los recursos naturales de Bolivia por región y analizan un caso de aprovechamiento (la minería, el gas, el litio o un bosque) identificando beneficios, riesgos y medidas sostenibles. Proponen un decálogo de uso responsable de un recurso de su comunidad (el agua, el suelo) y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre los recursos naturales y la sostenibilidad? ¿Cómo lo aprendí? ¿Por qué debo cuidar los recursos no renovables? ¿Qué significa aprovechar un recurso de manera sostenible? ¿Cómo cuido los recursos de mi comunidad pensando en las futuras generaciones? Valoramos los recursos como bienes de la Madre Tierra y asumimos un uso responsable y solidario. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el uso responsable y solidario de los recursos naturales con responsabilidad intergeneracional y compromiso con la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los recursos renovables y no renovables, su distribución en Bolivia y los principios del desarrollo sostenible.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Mapea los recursos de Bolivia, analiza casos de aprovechamiento y propone medidas de uso sostenible de un recurso de su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Los recursos de la Madre Tierra',
    'Estudio de los recursos naturales y la sostenibilidad con un mapa de recursos de Bolivia y un decálogo de uso responsable.',
    'productiva', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 2° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '2°' AND c.trimestre = 2;
