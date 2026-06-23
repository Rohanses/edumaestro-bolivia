-- ════════════════════════════════════════════════════════════════════
-- ITERACIÓN 3ct — Secundaria · Biología-Geografía · 6° · Trimestre 2
-- MONO-ÁREA. Patrón seeds/ (bloques DO $$, origen='oficial').
-- 4 contenidos × 1 secuencia = 4 secuencias · 16 momentos · 12 criterios
-- Progresión desde 6° Sec T1 (genética) → la BIOTECNOLOGÍA, la EVOLUCIÓN y la
--   ECOLOGÍA: la biotecnología e ingeniería genética, la evolución, la
--   biodiversidad de Bolivia y la ecología global y el cambio climático.
-- ════════════════════════════════════════════════════════════════════
-- PRERREQUISITO: schema-v2.sql ejecutado.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────────────
-- 1. OBJETIVOS DE APRENDIZAJE (2 variantes)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_objetivos_aprendizaje
  (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas)
VALUES
('Secundaria','Biología-Geografía','6°',2,1,
 'Desarrollamos la comprensión científica de la vida mediante el estudio de la biotecnología, la evolución, la biodiversidad de Bolivia y la ecología global y el cambio climático, a través de la investigación, para comprender la transformación y la diversidad de la vida y asumir el cuidado de la Madre Tierra.',
 1, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante A: énfasis en biotecnología, evolución y ecología global. Verbo: Desarrollamos.'),
('Secundaria','Biología-Geografía','6°',2,1,
 'Investigamos la biotecnología y la ingeniería genética, la evolución de las especies, la biodiversidad de Bolivia y el cambio climático, mediante el análisis de casos, para comprender la vida y comprometernos con la sostenibilidad y la protección de la naturaleza.',
 2, ARRAY['Educación científica y tecnológica','Educación en convivencia con la Madre Tierra'],
 'Variante B: énfasis en la sostenibilidad y la protección de la vida. Verbo: Investigamos.');

-- ──────────────────────────────────────────────────────────────────
-- 2. CONTENIDOS (4)
-- ──────────────────────────────────────────────────────────────────

INSERT INTO public.cat_contenidos
  (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
VALUES
('Secundaria','Biología-Geografía','6°',2,
 'La biotecnología y la ingeniería genética',
 'La biotecnología tradicional (fermentación, cultivos) y moderna. La ingeniería genética y el ADN recombinante. Los organismos genéticamente modificados (OGM/transgénicos) y sus aplicaciones y debates. La clonación y las células madre (nociones). Las técnicas (PCR, secuenciación, edición génica CRISPR, nociones). Las aplicaciones en la medicina, la agricultura y la industria. La bioética y los límites de la biotecnología. La biotecnología y su potencial y sus riesgos para Bolivia.',
 1, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',2,
 'La evolución y el origen de las especies',
 'Las teorías sobre el origen de la vida y la evolución. El fijismo, el lamarckismo y el darwinismo. La teoría de Darwin: la selección natural y la adaptación. La teoría sintética de la evolución (genética y selección natural). Las pruebas de la evolución (paleontológicas, anatómicas, embriológicas, moleculares). La especiación y los mecanismos evolutivos. La evolución humana. La valoración científica de la evolución como explicación de la diversidad y la unidad de la vida.',
 2, 6, 'Educación científica y tecnológica', ''),
('Secundaria','Biología-Geografía','6°',2,
 'La biodiversidad y los ecosistemas de Bolivia',
 'La biodiversidad y sus niveles (genética, de especies, de ecosistemas). Bolivia como país megadiverso. Los pisos ecológicos y los ecosistemas de Bolivia (altiplano, valles, yungas, chaco, amazonía). Las especies endémicas y emblemáticas. Las áreas protegidas y los parques nacionales. Las amenazas a la biodiversidad (deforestación, caza, contaminación, incendios). La conservación y el uso sostenible. La biodiversidad como patrimonio natural y la responsabilidad de protegerla.',
 4, 6, 'Educación en convivencia con la Madre Tierra', ''),
('Secundaria','Biología-Geografía','6°',2,
 'La ecología global y el cambio climático',
 'La ecología y los grandes ciclos de la biosfera. Los ciclos biogeoquímicos (carbono, agua, nitrógeno). El cambio climático: causas, evidencias y consecuencias. El calentamiento global y el efecto invernadero. La crisis ambiental global (pérdida de biodiversidad, contaminación, agotamiento de recursos). Los acuerdos internacionales sobre el clima. La mitigación y la adaptación. El desarrollo sostenible y el Vivir Bien. La responsabilidad global y local frente a la crisis ambiental.',
 6, 6, 'Educación en convivencia con la Madre Tierra', '');

-- ══════════════════════════════════════════════════════════════════
-- 3. SECUENCIAS DIDÁCTICAS (4 — una por contenido)
-- ══════════════════════════════════════════════════════════════════

-- ────────────────────────────────────────────────────────
-- SEQ 1: C1 · "Reescribir la vida: la biotecnología"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La biotecnología y la ingeniería genética';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Hablamos de alimentos transgénicos, insulina producida por bacterias y la edición génica, y debatimos sus promesas y riesgos. Los estudiantes ven que ya podemos modificar la vida. Recuperan el ADN y la genética de T1 y descubren la biotecnología y la ingeniería genética. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIOTECNOLOGÍA tradicional y moderna, la INGENIERÍA GENÉTICA y el ADN RECOMBINANTE, los ORGANISMOS GENÉTICAMENTE MODIFICADOS (transgénicos) y sus debates, la CLONACIÓN y las CÉLULAS MADRE, las técnicas (PCR, secuenciación, CRISPR), las aplicaciones en MEDICINA, AGRICULTURA e INDUSTRIA y la BIOÉTICA y los límites, con su relevancia para Bolivia. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes investigan una aplicación de la biotecnología (insulina, vacunas, transgénicos, CRISPR) explicando su base genética, sus beneficios y sus riesgos. Realizan un debate argumentado sobre un dilema bioético (transgénicos, edición génica) y elaboran una posición fundamentada, que presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biotecnología? ¿Cómo lo aprendí? ¿Qué puede hacer la ingeniería genética? ¿Qué beneficios y riesgos tiene? ¿Qué límites éticos debe tener? Valoramos la biotecnología por su potencial para la salud y la producción, con responsabilidad bioética y precaución frente a sus riesgos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biotecnología con responsabilidad bioética y precaución, ponderando sus beneficios y sus riesgos.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biotecnología, la ingeniería genética, los transgénicos, las técnicas genéticas y la bioética.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga una aplicación biotecnológica y argumenta una posición fundamentada sobre un dilema bioético.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Reescribir la vida: la biotecnología',
    'Estudio de la biotecnología y la ingeniería genética con una investigación aplicada y un debate bioético argumentado.',
    'investigativa', 6, 'basicos', 'bs_0_10', 6,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 2: C2 · "El origen de las especies: la evolución"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La evolución y el origen de las especies';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Observamos cómo especies parecidas habitan lugares distintos y cómo los fósiles muestran formas que ya no existen. Los estudiantes se preguntan cómo surgió tanta diversidad de vida. Recuperan la variabilidad de T1 y descubren la evolución como su explicación. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos las teorías sobre el ORIGEN de la vida y la EVOLUCIÓN, el FIJISMO, el LAMARCKISMO y el DARWINISMO, la teoría de DARWIN (SELECCIÓN NATURAL y ADAPTACIÓN), la TEORÍA SINTÉTICA (genética y selección), las PRUEBAS de la evolución (paleontológicas, anatómicas, embriológicas, MOLECULARES), la ESPECIACIÓN y la EVOLUCIÓN HUMANA. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan pruebas de la evolución (fósiles, órganos homólogos, semejanzas moleculares) y explican un caso de adaptación por selección natural. Elaboran un esquema de la evolución de un grupo (o de la evolución humana) integrando la genética y la selección natural, y lo presentan. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la evolución? ¿Cómo lo aprendí? ¿Cómo explica la selección natural la diversidad de la vida? ¿Qué pruebas la sustentan? ¿Cómo se relaciona con la genética? Valoramos la evolución como la gran teoría que explica científicamente la diversidad y la unidad de toda la vida en la Tierra. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la evolución como teoría científica que explica la diversidad y la unidad de la vida y demuestra pensamiento científico.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende las teorías de la evolución, la selección natural, la teoría sintética y las pruebas de la evolución.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza pruebas de la evolución, explica un caso de adaptación y esquematiza la evolución de un grupo.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El origen de las especies: la evolución',
    'Estudio de la evolución y la selección natural con el análisis de pruebas y un esquema de la evolución de un grupo.',
    'investigativa', 6, 'basicos', 'bs_0_10', 7,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 3: C3 · "Bolivia megadiversa"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La biodiversidad y los ecosistemas de Bolivia';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Recorremos con imágenes los ecosistemas de Bolivia, del altiplano a la amazonía, y su enorme variedad de seres vivos. Los estudiantes se enorgullecen de vivir en un país megadiverso. Recuperan los ecosistemas y los pisos ecológicos de 4°-5° y los sistematizan como biodiversidad y patrimonio. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la BIODIVERSIDAD y sus NIVELES (genética, de ESPECIES, de ECOSISTEMAS), Bolivia como país MEGADIVERSO, los PISOS ECOLÓGICOS y ECOSISTEMAS (altiplano, valles, YUNGAS, CHACO, AMAZONÍA), las especies ENDÉMICAS, las ÁREAS PROTEGIDAS, las AMENAZAS (deforestación, caza, INCENDIOS, contaminación) y la CONSERVACIÓN y el uso sostenible. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'En grupos, los estudiantes investigan un ecosistema o área protegida de Bolivia (sus especies, su importancia, sus amenazas) y elaboran una ficha de biodiversidad. Diseñan una propuesta o campaña de conservación de la biodiversidad de su región frente a una amenaza concreta, que difunden en la comunidad. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la biodiversidad de Bolivia? ¿Cómo lo aprendí? ¿Por qué Bolivia es megadiversa? ¿Qué amenaza a nuestra biodiversidad? ¿Cómo la protejo? Valoramos la biodiversidad de Bolivia como un patrimonio natural invaluable y asumimos la responsabilidad de protegerla para las futuras generaciones. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Valora la biodiversidad de Bolivia como patrimonio natural y asume la responsabilidad de protegerla.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende la biodiversidad, sus niveles, los ecosistemas de Bolivia, las amenazas y la conservación.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Investiga un ecosistema de Bolivia y diseña una propuesta o campaña de conservación de la biodiversidad de su región.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'Bolivia megadiversa',
    'Estudio de la biodiversidad y los ecosistemas de Bolivia con una ficha de biodiversidad y una campaña de conservación.',
    'investigativa', 6, 'basicos', 'bs_0_10', 8,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ────────────────────────────────────────────────────────
-- SEQ 4: C4 · "El planeta en crisis: cambio climático"
-- ────────────────────────────────────────────────────────
DO $$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid;
  v_prod_id uuid; v_valr_id uuid;
  v_ser_id  uuid; v_sab_id  uuid; v_hac_id  uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Biología-Geografía' AND grado='6°'
      AND trimestre=2 AND titulo='La ecología global y el cambio climático';

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Práctica',
   'Analizamos evidencias del cambio climático que ya vivimos en Bolivia: el retroceso de los glaciares, las sequías, los incendios. Los estudiantes comprenden la urgencia de la crisis ambiental. Recuperan los ecosistemas y la contaminación de años previos y los integran en la ecología global. (Práctica)',
   '2 períodos') RETURNING id INTO v_prac_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Teoría',
   'Sistematizamos la ECOLOGÍA y los grandes CICLOS de la biosfera, los CICLOS BIOGEOQUÍMICOS (CARBONO, agua, nitrógeno), el CAMBIO CLIMÁTICO (causas, evidencias, consecuencias), el CALENTAMIENTO GLOBAL y el EFECTO INVERNADERO, la CRISIS ambiental global, los ACUERDOS internacionales, la MITIGACIÓN y la ADAPTACIÓN y el DESARROLLO SOSTENIBLE y el Vivir Bien. (Teoría)',
   '2 períodos') RETURNING id INTO v_teor_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Producción',
   'Los estudiantes analizan datos del cambio climático y su impacto en Bolivia (glaciares, agua, agricultura) y elaboran un esquema de un ciclo biogeoquímico afectado por la acción humana. Diseñan un plan de mitigación y adaptación al cambio climático para su comunidad y lo presentan con compromiso ambiental. (Producción)',
   '2 períodos') RETURNING id INTO v_prod_id;

  INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
  ('Secundaria','Biología-Geografía','Valoración',
   'Reflexionamos: ¿Qué aprendí sobre la ecología global y el cambio climático? ¿Cómo lo aprendí? ¿Cuáles son las causas y consecuencias del cambio climático? ¿Cómo afecta a Bolivia? ¿Qué puedo hacer? Valoramos el compromiso urgente con la mitigación y la adaptación al cambio climático y el cuidado de la Madre Tierra como responsabilidad de todos. (Valoración)',
   '1 período') RETURNING id INTO v_valr_id;

  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SER',
   'Asume el compromiso urgente con la mitigación y la adaptación al cambio climático y el cuidado de la Madre Tierra.',
   'actitudinal') RETURNING id INTO v_ser_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','SABER',
   'Comprende los ciclos biogeoquímicos, el cambio climático, el efecto invernadero y el desarrollo sostenible.',
   'conceptual') RETURNING id INTO v_sab_id;
  INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
  ('Secundaria','Biología-Geografía','HACER',
   'Analiza el impacto del cambio climático en Bolivia y diseña un plan de mitigación y adaptación para su comunidad.',
   'procedimental') RETURNING id INTO v_hac_id;

  INSERT INTO public.cat_secuencias_didacticas
    (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos,
     materiales_nivel, costo_aprox, estacion_mes_sugerido,
     practica_id, teoria_id, produccion_id, valoracion_id,
     criterios_sugeridos, recursos_sugeridos, origen)
  VALUES (v_cont_id,
    'El planeta en crisis: cambio climático',
    'Estudio de la ecología global y el cambio climático con su impacto en Bolivia y un plan de mitigación y adaptación.',
    'productiva', 6, 'basicos', 'bs_0_10', 9,
    v_prac_id, v_teor_id, v_prod_id, v_valr_id,
    ARRAY[v_ser_id, v_sab_id, v_hac_id], ARRAY[]::uuid[], 'oficial');
END $$;

-- ── VERIFICACIÓN ─────────────────────────────────────────────────────
SELECT 'Secundaria Biología-Geografía 6° T2' AS lote, count(*) AS secuencias
  FROM public.cat_secuencias_didacticas s
  JOIN public.cat_contenidos c ON c.id = s.contenido_id
 WHERE c.nivel = 'Secundaria' AND c.area = 'Biología-Geografía' AND c.grado = '6°' AND c.trimestre = 2;
