-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Valores, Espiritualidades y Religiones · 2° · T1/T2/T3 (+36 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Valores, Espiritualidades y Religiones, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Prevención de la violencia física, psicológica y sexual
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Prevención de la violencia física, psicológica y sexual';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Prevención de la violencia física, psicológica y sexual',
      'Reconocemos las distintas formas de violencia en la familia, la escuela y la comunidad, y las leyes bolivianas que protegen a las víctimas. Buscamos construir espacios seguros y libres de agresión.',
      1, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de casos reales de nuestro barrio (una amiga acosada, gritos en casa, burlas en el aula) y los describimos sin juzgar, nombrando qué daño causa cada situación. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las FORMAS DE VIOLENCIA: física, psicológica, sexual, feminicida, contra la dignidad y en el sistema educativo, junto a las leyes 348, 548 y 045 que nos protegen. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un tríptico con rutas de denuncia y líneas de auxilio, que difundimos en el aula y compartimos con nuestras familias en la reunión de padres. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos que prevenir la violencia empieza por nombrarla y denunciarla. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud de rechazo a toda forma de violencia y de protección a las víctimas.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las formas de violencia y las leyes bolivianas que protegen ante ellas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora materiales de difusión con rutas de denuncia para su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Nombrar la violencia para poder prevenirla.',
      'Reconocemos las formas de violencia y las leyes que nos protegen.',
      'investigativa',6,'mixto','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Equidad de género en igualdad de oportunidades
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Equidad de género en igualdad de oportunidades';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Equidad de género en igualdad de oportunidades',
      'Comprendemos la equidad de género como igualdad real de derechos y oportunidades entre mujeres y hombres. Reflexionamos sobre el reparto justo de tareas y decisiones desde el chacha-warmi.',
      2, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recogemos en casa y en el mercado testimonios sobre el reparto de tareas entre hombres y mujeres (quién cocina, quién decide, quién cobra) y los contrastamos en clase. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la EQUIDAD DE GÉNERO: igualdad real de derechos y oportunidades, corrección de desigualdades y el principio chacha-warmi, para construir relaciones justas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en parejas un mural comparativo «antes y ahora» del rol de la mujer boliviana, que exponemos en el pasillo de la unidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la equidad como camino hacia una sociedad justa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la igualdad de oportunidades entre mujeres y hombres en la vida cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el concepto de equidad de género y su base en el chacha-warmi.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un mural comparativo sobre el rol de la mujer en su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Chacha-warmi: dos alas del mismo vuelo.',
      'Descubrimos la equidad de género como igualdad real de oportunidades.',
      'investigativa',6,'tecnológicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Respeto por uno mismo y por los demás
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Respeto por uno mismo y por los demás';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Respeto por uno mismo y por los demás',
      'Desarrollamos la comunicación asertiva como estilo de trato respetuoso, honesto y directo. Practicamos la empatía, la escucha activa y la tolerancia para una convivencia armoniosa en el curso.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Dramatizamos situaciones del aula (una burla, un desacuerdo, una disculpa) y clasificamos las frases en agresivas, pasivas o asertivas pintándolas de rojo o verde. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la COMUNICACIÓN ASERTIVA: expresar pensamientos y sentimientos de forma directa, honesta y respetuosa, con empatía, escucha activa y tolerancia, para convivir bien. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un decálogo del buen trato con frases asertivas propias, que firmamos y colgamos como norma de convivencia del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto mutuo como base de la convivencia pacífica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta a sí mismo y a los demás en sus interacciones diarias.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la comunicación asertiva de la agresiva y la pasiva.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un decálogo del buen trato para el aula.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Palabras que cuidan, palabras que hieren.',
      'Aprendemos a comunicarnos con respeto y firmeza.',
      'ludica',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Desarrollo de la autoestima para afrontar situaciones de violencia
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Desarrollo de la autoestima para afrontar situaciones de violencia';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Desarrollo de la autoestima para afrontar situaciones de violencia',
      'Fortalecemos la autoestima como recurso para poner límites, pedir ayuda y afrontar la violencia. Reconocemos nuestras fortalezas, la resiliencia y el autocuidado como escudo personal.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de un caso hipotético de violencia entre compañeros y, en pequeños grupos, proponemos cómo una autoestima firme ayudaría a poner límites y pedir ayuda. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la AUTOESTIMA: conocerse, creer en las propias capacidades, comunicarse con firmeza, la resiliencia y el autocuidado, para afrontar y prevenir la violencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos con la comunidad del curso un mural de la autoestima con virtudes y frases positivas de cada estudiante, que decora nuestra aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la autoestima como escudo ante la violencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el autocuidado y la valoración de sí mismo como un derecho.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo la autoestima fortalece frente a situaciones de violencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un mural de la autoestima con aportes de todo el curso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La autoestima como escudo ante la violencia.',
      'Fortalecemos el valor propio para poner límites sanos.',
      'creativa',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Factores que atentan a la vida comunitaria: individualismo y egoísmo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Factores que atentan a la vida comunitaria: individualismo y egoísmo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Factores que atentan a la vida comunitaria: individualismo y egoísmo',
      'Identificamos el individualismo y el egoísmo como actitudes que rompen la unidad comunitaria. Reflexionamos sobre cómo las pequeñas acciones afectan la armonía y el ayni del grupo.',
      1, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos con la dinámica «efecto mariposa» cómo pequeñas actitudes egoístas (no compartir, no escuchar, buscar solo el beneficio propio) rompen la armonía del curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los FACTORES QUE DAÑAN LA VIDA COMUNITARIA: el individualismo, el egoísmo y la falta de valores compartidos, que debilitan la solidaridad y el ayni. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una cadena de acciones solidarias escritas en eslabones de papel, que unimos en el aula como compromiso comunitario. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la solidaridad frente al individualismo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la solidaridad y el bien común por encima del interés individual.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica el individualismo y el egoísmo como factores que dañan la comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye una cadena de compromisos solidarios con sus compañeros.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El efecto mariposa de nuestras actitudes.',
      'Descubrimos cómo el egoísmo rompe la vida comunitaria.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Competencia desleal y armonía social
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Competencia desleal y armonía social';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Competencia desleal y armonía social',
      'Analizamos la competencia desleal como práctica injusta que genera desconfianza y conflicto. Valoramos el juego limpio y el comercio justo como formas de cuidar la armonía social.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de situaciones del mercado y del deporte escolar (hacer trampa, engañar, aprovecharse) y debatimos cómo la competencia desleal genera desconfianza y conflicto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la COMPETENCIA DESLEAL: prácticas injustas y engañosas que buscan ventaja indebida y dañan las relaciones y la armonía económica y social de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un afiche con reglas de juego limpio y comercio justo, que colocamos en la cancha y en la tienda escolar. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la honestidad frente a la competencia desleal. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la honestidad y el juego limpio en la competencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo la competencia desleal afecta la armonía social.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora afiches sobre juego limpio y comercio justo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ganar sin trampas, crecer en comunidad.',
      'Reflexionamos sobre la competencia desleal y el juego limpio.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ecocidio y biocidio: daño a la Madre Tierra y el Cosmos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Ecocidio y biocidio: daño a la Madre Tierra y el Cosmos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Ecocidio y biocidio: daño a la Madre Tierra y el Cosmos',
      'Comprendemos el ecocidio y el biocidio como destrucción del medio ambiente y de la vida por acciones humanas. Actuamos para restaurar la armonía del ser humano con la Madre Tierra.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos y fotografíamos daños ambientales cercanos (basura en el río, tala, quema) y nombramos qué prácticas humanas rompen la armonía con la Madre Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ECOCIDIO y el BIOCIDIO: destrucción del medio ambiente y de la vida biológica por acciones humanas, que rompen el equilibrio con el Cosmos y la Pachamama. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Organizamos con la comunidad una jornada de limpieza con carteles de sensibilización, que ejecutamos en un espacio de nuestro barrio o unidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos ser responsables con la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud responsable y de cuidado hacia la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue el ecocidio del biocidio y sus efectos en el equilibrio ecológico.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Organiza una jornada de limpieza y sensibilización ambiental.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La herida de la Madre Tierra.',
      'Comprendemos el ecocidio y el biocidio y actuamos frente a ellos.',
      'investigativa',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El consumismo y el hedonismo, desequilibrio con la Madre Tierra
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='El consumismo y el hedonismo, desequilibrio con la Madre Tierra';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'El consumismo y el hedonismo, desequilibrio con la Madre Tierra',
      'Analizamos el consumismo ligado al hedonismo como fuente de contaminación y agotamiento de recursos. Elegimos un consumo consciente que cuida el equilibrio con la Pachamama.',
      4, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Revisamos qué compramos sin necesitar (ropa de moda, juguetes, comida extra) y calculamos los recursos naturales y los residuos que ese consumo genera. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el CONSUMISMO y el hedonismo: comprar más de lo necesario buscando placer, que provoca contaminación, pérdida de biodiversidad y agotamiento de recursos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos bolsas de tela o del pan con material reciclable o reutilizable, que usamos en el mercado y regalamos a nuestras familias. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el consumo consciente y responsable. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el consumo responsable frente al consumismo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la relación entre consumismo, hedonismo y desequilibrio ambiental.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora productos reutilizables que reducen el impacto del consumo.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Comprar menos, vivir mejor con la Pachamama.',
      'Analizamos el consumismo y elegimos un consumo responsable.',
      'productiva',6,'naturales','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La meditación y la contemplación como diálogo con lo divino
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='La meditación y la contemplación como diálogo con lo divino';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'La meditación y la contemplación como diálogo con lo divino',
      'Conocemos la meditación y la contemplación como medios de diálogo interior y espiritual en distintas religiones. Valoramos el silencio y la reflexión como caminos de conexión con lo sagrado.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Describimos imágenes de personas orando, meditando y contemplando la naturaleza, y compartimos cómo dialogamos interiormente en momentos de silencio o gratitud. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los MEDIOS DE DIÁLOGO con lo divino: la meditación y la contemplación en el budismo, el hinduismo y el cristianismo, como reflexión profunda y conexión espiritual. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas una guía ilustrada de una práctica de meditación o contemplación, que compartimos y ensayamos brevemente en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el silencio interior como camino espiritual. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las distintas formas de diálogo espiritual con lo divino.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la meditación y la contemplación en diversas religiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una guía ilustrada de una práctica de reflexión espiritual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El silencio que habla con lo divino.',
      'Conocemos la meditación y la contemplación como diálogo espiritual.',
      'integrada',6,'mixto','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La oración como diálogo con lo divino en las religiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='La oración como diálogo con lo divino en las religiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'La oración como diálogo con lo divino en las religiones',
      'Descubrimos la oración como medio de diálogo con lo divino en el cristianismo, el islam, el judaísmo y la ritualidad andina. Valoramos las diversas formas de comunicarse con lo sagrado.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recogemos formas de oración de distintas familias del curso (una oración cristiana, el salat musulmán, una petición a la Pachamama) y las comparamos con respeto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la ORACIÓN: diálogo con lo divino mediante palabras sagradas, peticiones, alabanzas o silencio, presente en el cristianismo, el islam, el judaísmo y la ritualidad andina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Redactamos individualmente una oración según nuestra confesión o creencia por alguien que necesita apoyo, y las reunimos en un cuadernillo del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la oración como diálogo sincero e íntimo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las diversas formas de oración de las religiones del contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la oración como medio de diálogo con lo divino en distintas religiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Redacta una oración según su confesión o creencia espiritual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La oración, puente hacia lo sagrado.',
      'Descubrimos la oración en distintas religiones del contexto.',
      'cultural',6,'básicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ritualidades y celebraciones según las regiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Ritualidades y celebraciones según las regiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Ritualidades y celebraciones según las regiones',
      'Recorremos las ritualidades y fiestas de Bolivia según las regiones, ligadas al calendario solar y agrícola. Valoramos las ofrendas a la Pachamama y las chʼallas como identidad viva.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Ubicamos en un calendario las fiestas que conocemos (Ekeko en enero, Carnaval de Oruro, Tinku en mayo, Año Nuevo Andino, Chutillos de Potosí) y contamos cómo se viven. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las RITUALIDADES Y CELEBRACIONES según las regiones: ofrendas a la Pachamama, chʼallas, mesas y wakʼas, ligadas al calendario solar y agrícola de los pueblos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un calendario ritual ilustrado de Bolivia, con la fecha, la región y el significado de cada fiesta, que exponemos en la feria cultural del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos nuestras ritualidades como identidad viva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora las ritualidades y celebraciones de las distintas regiones de Bolivia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las principales ritualidades ligadas al calendario solar y agrícola.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un calendario ritual ilustrado del contexto boliviano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El calendario ritual de nuestros pueblos.',
      'Recorremos las ritualidades y fiestas según las regiones.',
      'cultural',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Ritos de gratitud del oriente boliviano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=1
      AND titulo='Ritos de gratitud del oriente boliviano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',1,
      'Ritos de gratitud del oriente boliviano',
      'Vivimos los ritos de gratitud del oriente boliviano que agradecen a la tierra y a los espíritus protectores. Reconocemos la Chʼalla, la bendición de las cosechas y el Ibirapitá guaraní.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del Martes de Chʼalla y de la bendición de las cosechas, y describimos cómo en el oriente se agradece a la tierra y a los espíritus protectores del bosque. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los RITOS DE GRATITUD del oriente: la Chʼalla, la ofrenda a los espíritus, la bendición de las cosechas y el Ibirapitá guaraní, que expresan equilibrio con la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Plantamos en grupos una semilla en maceta o en el suelo como símbolo de gratitud y renovación, y la cuidamos como diálogo vivo con la naturaleza. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la gratitud cotidiana con la Madre Tierra. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud de gratitud hacia la tierra y sus ciclos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los ritos de agradecimiento del oriente boliviano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Realiza la siembra de una semilla como gesto ritual de gratitud.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Gracias a la tierra que nos sostiene.',
      'Vivimos los ritos de gratitud del oriente boliviano.',
      'cultural',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El sentido comunitario: chacha-warmi
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='El sentido comunitario: chacha-warmi';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'El sentido comunitario: chacha-warmi',
      'Vivimos el chacha-warmi como complementariedad de hombre y mujer que forma una persona completa o jaqi. Valoramos la igualdad y el trabajo compartido como base de la comunidad andina.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del trabajo de la siembra, donde el chacha ara y la warmi siembra, y compartimos ejemplos de nuestras casas donde hombre y mujer se complementan en las tareas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el CHACHA-WARMI: la complementariedad de hombre y mujer como dos partes de un jaqi o persona completa, base de la igualdad y la armonía en la cosmovisión andina. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Dibujamos en parejas el árbol del chacha-warmi con sus raíces y ramas, escribiendo tareas compartidas de nuestra familia, y lo exponemos en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el chacha-warmi como equilibrio comunitario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la complementariedad entre hombre y mujer en la vida comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el principio chacha-warmi y su sentido de persona completa.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora el árbol del chacha-warmi con tareas compartidas de su familia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Chacha-warmi: la persona completa.',
      'Vivimos la complementariedad como base de la comunidad.',
      'cultural',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Wila masi: la familia extendida y la conexión con las raíces
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Wila masi: la familia extendida y la conexión con las raíces';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Wila masi: la familia extendida y la conexión con las raíces',
      'Reconocemos el wila masi como la gran familia que une a parientes, animales, plantas y espíritus. Valoramos el linaje y la conexión con los antepasados como enseñanza de cuidado mutuo.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Elaboramos nuestro árbol genealógico incluyendo abuelos, tíos y bisabuelos, y dialogamos sobre por qué la sangre y el linaje nos conectan con los antepasados. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el WILA MASI: wila (sangre) y masi (compañero), la gran familia que incluye a parientes, animales, plantas y espíritus, enseñando el cuidado mutuo y el respeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Creamos en grupos un collage familiar y comunitario que muestra a quiénes consideramos wila masi, y lo compartimos contando una historia de nuestros mayores. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos que somos parte de una gran familia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la familia extendida y la conexión con sus raíces y antepasados.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el wila masi como red de vida que une personas y naturaleza.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Crea un collage sobre su wila masi y la historia de sus mayores.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Wila masi: el río que nos une.',
      'Reconocemos la gran familia que nos conecta con las raíces.',
      'investigativa',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Interrelación armoniosa desde las cosmovisiones indígenas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Interrelación armoniosa desde las cosmovisiones indígenas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Interrelación armoniosa desde las cosmovisiones indígenas',
      'Vivimos la interrelación armoniosa con uno mismo, la familia, la comunidad, la vida y la naturaleza. Analizamos un dilema ético sobre el precio justo al pequeño productor y la Madre Tierra.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos un dilema ético sobre el precio justo al pequeño productor (¿pedir rebaja o no?) y decidimos qué opción respeta más a la Madre Tierra y a la población. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la INTERRELACIÓN ARMONIOSA: el respeto y la gratitud con uno mismo, la familia, los amigos, la comunidad, la vida, los ancestros y la naturaleza, en equilibrio. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Escribimos en grupos, en lengua originaria del contexto, formas de mostrar respeto en la familia, la escuela y la comunidad, y las compartimos en un panel. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el respeto como base del equilibrio. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el respeto y la gratitud con todos los seres de su entorno.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la interrelación armoniosa desde las cosmovisiones indígenas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un panel de expresiones de respeto en lengua originaria.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Respeto y gratitud con todo lo que vive.',
      'Vivimos la interrelación armoniosa desde las cosmovisiones.',
      'investigativa',6,'mixto','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Encuentro y diálogo intercultural: intraculturalidad e interculturalidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Encuentro y diálogo intercultural: intraculturalidad e interculturalidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Encuentro y diálogo intercultural: intraculturalidad e interculturalidad',
      'Diferenciamos la intraculturalidad, que fortalece la cultura propia, de la interculturalidad, que dialoga entre culturas distintas. Valoramos la diversidad como fuente de fortaleza y creatividad.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Elaboramos un carnet de identidad cultural con nuestro nombre, los idiomas de casa, las creencias y los valores, y lo compartimos para conocer la diversidad del curso. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el DIÁLOGO INTERCULTURAL: la intraculturalidad (fortalecer la cultura propia) y la interculturalidad (intercambio respetuoso entre culturas), para una sociedad justa. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un infograma que compara la intraculturalidad y la interculturalidad con ejemplos del contexto, y lo publicamos en el mural del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la diversidad como fuente de fortaleza. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta y valora la diversidad cultural propia y ajena.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la intraculturalidad de la interculturalidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un infograma comparativo con ejemplos de su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Puentes entre culturas.',
      'Diferenciamos la intraculturalidad de la interculturalidad.',
      'investigativa',6,'tecnológicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La alienación cultural y el papel de la tecnología
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='La alienación cultural y el papel de la tecnología';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'La alienación cultural y el papel de la tecnología',
      'Comprendemos la alienación cultural como pérdida de la propia identidad a nivel individual y colectivo. Reflexionamos sobre la dependencia tecnológica y el uso consciente de los dispositivos.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de casos donde alguien abandona su idioma, vestimenta o creencias para encajar, y del uso excesivo del celular, y debatimos cómo eso nos desconecta de quiénes somos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la ALIENACIÓN CULTURAL: pérdida de la propia identidad a nivel individual y colectivo, agravada por la dependencia tecnológica, que aísla y confunde a la persona. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un ensayo o un video corto sobre cómo cuidar nuestra identidad usando la tecnología con conciencia, y lo presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el cuidado de nuestra identidad cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el cuidado de su identidad frente a la alienación cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la alienación cultural y el papel de la tecnología en ella.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un ensayo o video sobre el uso consciente de la tecnología.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'No perderse a uno mismo.',
      'Reflexionamos sobre la alienación cultural y la tecnología.',
      'investigativa',6,'tecnológicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Reconocemos y asumimos nuestra identidad religiosa, espiritual y cultural
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Reconocemos y asumimos nuestra identidad religiosa, espiritual y cultural';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Reconocemos y asumimos nuestra identidad religiosa, espiritual y cultural',
      'Reconocemos nuestra identidad religiosa, espiritual y cultural desde la lengua, las creencias y las tradiciones familiares. Asumimos con orgullo lo que nos define y nos da pertenencia.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la pregunta «¿qué me define?» y reconocemos nuestra identidad religiosa, espiritual y cultural desde la lengua, las creencias y las tradiciones familiares. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los TIPOS DE IDENTIDAD: religiosa, espiritual y cultural, como conjunto de creencias, prácticas y valores que dan sentido a la vida y sentido de pertenencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas diapositivas o un collage que refleja los saberes y prácticas importantes para nosotros y su influencia diaria, y los socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos con orgullo nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume con orgullo su identidad religiosa, espiritual y cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la identidad religiosa, espiritual y cultural.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora diapositivas o un collage sobre su identidad y sus prácticas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Yo soy: mi identidad con raíces.',
      'Reconocemos y asumimos nuestra identidad religiosa y cultural.',
      'creativa',6,'mixto','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Principio de laicidad y respeto a las expresiones religiosas y culturales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Principio de laicidad y respeto a las expresiones religiosas y culturales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Principio de laicidad y respeto a las expresiones religiosas y culturales',
      'Comprendemos el principio de laicidad y la libertad de conciencia garantizada por la Constitución. Valoramos el respeto a toda creencia como garantía de convivencia pacífica y democrática.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del Art. 4 de la Constitución sobre la libertad de religión y analizamos situaciones donde se respeta o se impone una creencia en la escuela o el barrio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el PRINCIPIO DE LAICIDAD: el Estado separa la religión de sus funciones, garantiza la libertad de conciencia, la igualdad ante la ley y el respeto a toda creencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un rompecabezas con una frase sobre el respeto a la diversidad religiosa, y lo armamos y exponemos de forma creativa en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la laicidad como garantía de convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las distintas expresiones religiosas y culturales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el principio de laicidad y la libertad de conciencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un rompecabezas con una frase sobre respeto a la diversidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un Estado que respeta todas las creencias.',
      'Comprendemos la laicidad y el respeto a la diversidad religiosa.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Respeto y valoración a abuelas y abuelos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Respeto y valoración a abuelas y abuelos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Respeto y valoración a abuelas y abuelos',
      'Honramos a las abuelas y abuelos como guardianes de la sabiduría ancestral y del linaje. Reconocemos el Día del Amauta Boliviano y su servicio a la familia y la comunidad.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recordando el Día del Amauta Boliviano (3 de mayo), conversamos sobre lo que nos han enseñado nuestros abuelos (agricultura, medicina herbal, valores) y lo agradecemos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el RESPETO A LOS MAYORES: las abuelas y abuelos son guardianes de la sabiduría ancestral y del linaje, y su servicio sostiene la identidad y la cohesión de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Realizamos en parejas una entrevista a un adulto mayor sobre sus saberes y la transcribimos en un cuadernillo de homenaje que compartimos con la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto y el cuidado a los mayores. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora y respeta a las abuelas y abuelos por su servicio y sabiduría.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el papel de los mayores como guardianes de la sabiduría ancestral.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Realiza una entrevista de homenaje a un adulto mayor de su contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La sabiduría de las canas.',
      'Honramos a las abuelas y abuelos por su servicio.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sabios responsables de ritualidades: yatiris y amautas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Sabios responsables de ritualidades: yatiris y amautas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Sabios responsables de ritualidades: yatiris y amautas',
      'Conocemos a los yatiris, guías espirituales que hacen ofrendas a la Pachamama, y a los amautas, maestros que transmiten la cosmovisión. Valoramos su rol como guardianes de la cultura.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato del ajayu de Kusi y del yatiri que lo sana, y reconocemos qué autoridades espirituales realizan rituales en nuestra comunidad y qué hacen. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos a los SABIOS ESPIRITUALES: los yatiris, curanderos y guías que hacen ofrendas a la Pachamama y los apus, y los amautas o maestros que transmiten cosmovisión y valores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Creamos en grupos un libro de historietas ilustradas sobre un yatiri o un amauta del contexto, con dibujos y descripción cultural, que compartimos en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos a los sabios como guardianes de la cultura. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora a los sabios espirituales como guardianes de la cultura.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue el rol del yatiri y del amauta en la comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Crea un libro de historietas ilustradas sobre un sabio del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Yatiris y amautas, guardianes del saber.',
      'Conocemos a los sabios responsables de las ritualidades.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los chamanes: intermediarios y sanadores
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Los chamanes: intermediarios y sanadores';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Los chamanes: intermediarios y sanadores',
      'Valoramos al chamán como intermediario entre el mundo físico y espiritual y como sanador de los pueblos de tierras bajas. Reconocemos su conexión con el mundo natural y el equilibrio ecológico.',
      2, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de las prácticas de los chamanes de las tierras bajas y compartimos qué sanadores conocemos y cómo se conectan con el mundo natural para curar y orientar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el rol del CHAMÁN: intermediario entre el mundo físico y el espiritual, iniciado por un llamado, que sana y preserva la cultura y el equilibrio ecológico de los pueblos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un herbario con plantas medicinales de la región para enfermedades estacionarias, con su nombre y uso, que exponemos a la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el saber medicinal de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el saber ancestral del chamán y la medicina natural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el rol del chamán como intermediario y sanador.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un herbario con plantas medicinales de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El chamán, puente entre dos mundos.',
      'Valoramos al chamán como intermediario y sanador.',
      'investigativa',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Sabios de la salud y armonía espiritual: kallawayas y payeretas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Sabios de la salud y armonía espiritual: kallawayas y payeretas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Sabios de la salud y armonía espiritual: kallawayas y payeretas',
      'Reconocemos a los kallawayas, médicos itinerantes de medicina ancestral, y a los payeretas guaraníes, responsables del bienestar comunitario. Valoramos la medicina tradicional boliviana.',
      3, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de los kallawayas, sanadores itinerantes reconocidos, y de los payeretas guaraníes, y averiguamos qué saberes de salud protegen a sus comunidades. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos a los SABIOS DE LA SALUD: los kallawayas, sanadores itinerantes de medicina ancestral, y los payeretas, responsables del bienestar y de eventos como el Arete guaraní. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Realizamos en parejas una entrevista a un sabio o adulto mayor sobre medicina tradicional y elaboramos una ficha de saberes que sumamos a un archivo del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la medicina ancestral boliviana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la medicina ancestral y a sus sabios como patrimonio vivo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica a kallawayas y payeretas como sabios de la salud comunitaria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una ficha de saberes de medicina tradicional del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Kallawayas y payeretas, salud de los pueblos.',
      'Reconocemos a los sabios de la salud y la armonía espiritual.',
      'investigativa',6,'naturales','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Autoridades religiosas: líderes, pastores y sacerdotes del contexto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=2
      AND titulo='Autoridades religiosas: líderes, pastores y sacerdotes del contexto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',2,
      'Autoridades religiosas: líderes, pastores y sacerdotes del contexto',
      'Identificamos los roles del líder religioso, el pastor evangélico y el sacerdote católico con su jerarquía. Valoramos el liderazgo religioso al servicio del bien común de la comunidad.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato «Jesús líder» y reconocemos qué autoridades religiosas hay en nuestro contexto (sacerdotes, pastores, catequistas) y qué servicios prestan a la comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las AUTORIDADES RELIGIOSAS: el líder religioso, el pastor evangélico y el sacerdote católico con su jerarquía (diáconos, presbíteros, obispos), y sus roles de servicio y guía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un collage sobre las responsabilidades y cualidades de un líder religioso, y escribimos una carta al líder de nuestra confesión. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el liderazgo religioso al servicio del bien común. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta a las autoridades religiosas de las distintas confesiones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los roles del líder, el pastor y el sacerdote en su contexto.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un collage y una carta a un líder religioso del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Liderar con amor y servicio.',
      'Conocemos las autoridades religiosas del contexto.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Sincretismo religioso en las festividades patronales y litúrgicas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Sincretismo religioso en las festividades patronales y litúrgicas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Sincretismo religioso en las festividades patronales y litúrgicas',
      'Comprendemos el sincretismo religioso como fusión de la fe católica con tradiciones indígenas en las fiestas patronales. Reconocemos santos, ofrendas a la Pachamama, música y danzas.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos «El viaje de la fe» de la familia Quispe, que chʼalla su camioneta y la lleva a bendecir a Copacabana, y compartimos ritos parecidos de nuestras familias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el SINCRETISMO RELIGIOSO: la fusión de la fe católica con las tradiciones indígenas en las fiestas patronales, con santos, ofrendas a la Pachamama, música y danzas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en grupos una fiesta sincrética del contexto y elaboramos un collage interactivo con sus ritos y ceremonias, que exponemos en la feria del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el sincretismo como identidad cultural. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el sincretismo religioso como parte de la identidad cultural.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el sincretismo en las festividades patronales y litúrgicas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un collage interactivo sobre una fiesta sincrética del contexto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuando la Virgen y la Pachamama se abrazan.',
      'Comprendemos el sincretismo en las fiestas patronales.',
      'cultural',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ceremonias del nacimiento en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Ceremonias del nacimiento en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Ceremonias del nacimiento en la comunidad',
      'Conocemos las ceremonias que reciben y protegen la vida nueva, como el Tojore, el Kʼanaku, la rutucha y el bautismo. Valoramos los ritos que dan bienvenida al recién nacido.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de rituales de nacimiento como el Tojore guaraní, el Kʼanaku andino y la rutucha del primer corte de cabello, y contamos cómo se recibe a un bebé en nuestra familia. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las CEREMONIAS DEL NACIMIENTO: el Tojore, el Kʼanaku de purificación, la rutucha de presentación y el bautismo, que dan bienvenida y protección al recién nacido. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Averiguamos en grupos los elementos del sacramento del bautismo y de un rito andino de nacimiento, y elaboramos un cuadro comparativo que compartimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los ritos que celebran la vida nueva. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora las ceremonias que reciben y protegen la vida nueva.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los ritos de nacimiento del contexto y su significado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro comparativo entre el bautismo y un rito andino.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Ritos que dan la bienvenida a la vida.',
      'Conocemos las ceremonias del nacimiento en la comunidad.',
      'cultural',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Ceremonias y cultos de la muerte en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Ceremonias y cultos de la muerte en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Ceremonias y cultos de la muerte en la comunidad',
      'Comprendemos los cultos de la muerte y su sincretismo en la fiesta de Todos Santos. Reconocemos los altares, las ofrendas, los rezos y las ñatitas que honran la memoria de los difuntos.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de las ñatitas, las mesas de ofrendas y la creencia de que las almas regresan en noviembre, y describimos cómo se despide a los difuntos en nuestra comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los CULTOS DE LA MUERTE: la fiesta de Todos Santos, mezcla de tradiciones indígenas y católicas, con altares, ofrendas, rezos y las ñatitas, que honran a los difuntos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en grupos el significado de los elementos de la mesa de Todos Santos (tʼantawawas, caña, fruta) y elaboramos una ficha explicativa para la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la memoria de nuestros difuntos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las ceremonias que honran la memoria de los difuntos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los cultos de la muerte y su sincretismo en Todos Santos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una ficha del significado de los elementos de la mesa de Todos Santos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Honrar a quienes ya partieron.',
      'Reconocemos los cultos de la muerte en Todos Santos.',
      'cultural',6,'básicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La Pachamama y las advocaciones marianas: sincretismo vivo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='La Pachamama y las advocaciones marianas: sincretismo vivo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'La Pachamama y las advocaciones marianas: sincretismo vivo',
      'Descubrimos cómo la Pachamama se identifica con advocaciones marianas como Copacabana, Urkupiña y el Socavón. Valoramos la devoción sincrética entre la Madre Tierra y la Virgen María.',
      4, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la fiesta de la Alasita y del Ekeko, y de cómo la Pachamama se identifica con vírgenes como Copacabana, Urkupiña y del Socavón, y comentamos estos vínculos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las ADVOCACIONES MARIANAS y la Pachamama: manifestaciones donde la Madre Tierra se une a la Virgen María como intermediaria, con santuarios y festividades propias. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mapa de advocaciones marianas de Bolivia (Copacabana, Urkupiña, Socavón, Candelaria) con su región y fiesta, que exponemos en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el sincretismo mariano y andino. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la devoción sincrética entre la Pachamama y la Virgen María.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las advocaciones marianas de Bolivia y su vínculo con la Pachamama.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapa de advocaciones marianas del contexto boliviano.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vírgenes con rostro de Pachamama.',
      'Descubrimos las advocaciones marianas de Bolivia.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Sentido cíclico de vida y muerte en las NPIOCs
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Sentido cíclico de vida y muerte en las NPIOCs';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Sentido cíclico de vida y muerte en las NPIOCs',
      'Comprendemos el sentido cíclico de vida y muerte en la cosmovisión de las NPIOCs, donde la muerte es un tránsito y no un final. Reconocemos el paralelo con los ciclos de la naturaleza.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Dialogamos sobre imágenes del mastʼaku y de los ciclos de la naturaleza (semilla, planta, cosecha) y compartimos qué representa la muerte para los pueblos originarios. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el SENTIDO CÍCLICO de vida y muerte: en la cosmovisión de las NPIOCs la muerte no es un final sino un tránsito, como la semilla que germina en nueva vida. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un esquema del ciclo de vida y muerte en la naturaleza y en la cosmovisión originaria, que explicamos con ejemplos de nuestro entorno. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la vida y la muerte como un solo ciclo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una mirada respetuosa del ciclo de vida y muerte.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el sentido cíclico de vida y muerte en las NPIOCs.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un esquema del ciclo de vida y muerte con ejemplos de su entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La muerte, semilla de nueva vida.',
      'Comprendemos el sentido cíclico de vida y muerte.',
      'investigativa',6,'naturales','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Alax, Aka y Manqa Pacha: los tres mundos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Alax, Aka y Manqa Pacha: los tres mundos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Alax, Aka y Manqa Pacha: los tres mundos',
      'Distinguimos los tres mundos de la cosmovisión andina: el Alax Pacha celestial, el Aka Pacha del presente y el Manqa Pacha de los ancestros. Valoramos su interrelación en equilibrio y armonía.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la palabra Pacha, que une espacio y tiempo, e identificamos en imágenes los tres mundos: el de arriba, el presente y el de abajo en la cosmovisión andina. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los TRES MUNDOS: el Alax (Janaq) Pacha celestial, el Aka (Kay) Pacha del presente y el Manqa (Ukhu) Pacha de los ancestros, interconectados en equilibrio y armonía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos y escribimos en grupos el concepto de Pacha desde nuestra cosmovisión y elaboramos un mural de los tres mundos con sus deidades, que exponemos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la visión holística andina del cosmos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la visión holística del cosmos de la cultura andina.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue el Alax, el Aka y el Manqa Pacha y su interrelación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural de los tres mundos de la cosmovisión andina.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los tres mundos del Pacha.',
      'Distinguimos el Alax, el Aka y el Manqa Pacha.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Nayra, Jichha y Jutiri Pacha: el tiempo cíclico
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Nayra, Jichha y Jutiri Pacha: el tiempo cíclico';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Nayra, Jichha y Jutiri Pacha: el tiempo cíclico',
      'Comprendemos el tiempo cíclico aymara: Nayra Pacha del pasado, Jichha Pacha del presente y Jutiri Pacha del futuro. Valoramos vivir en armonía con nuestra historia y proyectos.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la idea del tiempo como círculo y no como línea recta, y ubicamos en nuestra vida el pasado (Nayra), el presente (Jichha) y el futuro (Jutiri). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el TIEMPO CÍCLICO aymara: Nayra Pacha (pasado y ancestros), Jichha Pacha (presente que vivimos) y Jutiri Pacha (futuro por venir), conectados entre sí. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente una línea circular de nuestra vida con hechos del pasado, el presente y el futuro, y la compartimos como proyecto personal en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos vivir en armonía con nuestra historia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una relación armónica entre su pasado, presente y futuro.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el tiempo cíclico aymara: Nayra, Jichha y Jutiri Pacha.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una línea circular de vida con pasado, presente y futuro.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El tiempo que gira como un círculo.',
      'Comprendemos el Nayra, Jichha y Jutiri Pacha.',
      'investigativa',6,'mixto','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Encuentro entre vivos y muertos: Todos Santos y la Wallunkʼa
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Encuentro entre vivos y muertos: Todos Santos y la Wallunkʼa';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Encuentro entre vivos y muertos: Todos Santos y la Wallunkʼa',
      'Vivimos el encuentro entre vivos y muertos en la Solemnidad de Todos Santos, el mastʼaku y la Wallunkʼa. Valoramos la memoria y el legado de los seres queridos fallecidos.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de la Wallunkʼa de Cochabamba y de la visita al cementerio el 2 de noviembre, y compartimos cómo nuestra familia recibe a las almas que regresan cada año. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el ENCUENTRO entre vivos y muertos: la Solemnidad de Todos Santos, el mastʼaku y la Wallunkʼa, ritos que unen ambos mundos y mantienen viva la memoria de los ancestros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Redactamos en grupos un texto sobre cómo celebramos Todos Santos en nuestra comunidad y escribimos una carta a un ser querido fallecido, que compartimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el valor de recordar a quienes partieron. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la memoria y el legado de los seres queridos fallecidos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el encuentro entre vivos y muertos en Todos Santos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Redacta un texto sobre Todos Santos y una carta a un ser querido.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El reencuentro de Todos Santos.',
      'Vivimos el encuentro entre vivos y muertos.',
      'cultural',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Vidas ejemplares de nuestro contexto para inspirar vocaciones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Vidas ejemplares de nuestro contexto para inspirar vocaciones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Vidas ejemplares de nuestro contexto para inspirar vocaciones',
      'Descubrimos vidas ejemplares de bolivianos destacados en ciencia, arte, deporte, educación y liderazgo. Reconocemos sus trayectorias como guía para nuestros intereses vocacionales.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Conversamos sobre héroes locales de distintas áreas (Jaime Escalante en educación, Domitila Barrios en liderazgo social, Israel Ramos en tecnología) que nos inspiran. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las VIDAS EJEMPLARES: personajes bolivianos destacados en ciencia, arte, deporte, educación, liderazgo y emprendimiento, cuyas trayectorias orientan nuestra vocación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Investigamos en parejas la vida de una persona ejemplar de nuestra región y elaboramos una exposición con sus cualidades y logros, que presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los modelos que inspiran nuestra vocación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora las vidas ejemplares como fuente de inspiración vocacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica personajes destacados de Bolivia en distintas vocaciones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una exposición sobre una persona ejemplar de su región.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Héroes locales que inspiran.',
      'Descubrimos vidas ejemplares para orientar la vocación.',
      'investigativa',6,'tecnológicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Superando adversidades para realizar la vocación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Superando adversidades para realizar la vocación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Superando adversidades para realizar la vocación',
      'Aprendemos pautas para superar adversidades y perseguir nuestra vocación: mentalidad positiva, resiliencia y perseverancia. Nos inspiramos en historias de superación bolivianas.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos de historias de superación como la de María José Pers en gimnasia o Israel Ramos con prótesis de bajo costo, y compartimos obstáculos que hemos enfrentado. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las PAUTAS para superar adversidades: mentalidad positiva, objetivos claros, aprender del fracaso, buscar apoyo, resiliencia y perseverancia hacia la vocación. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un mural de la resiliencia con frases y pautas propias para enfrentar los desafíos, que colocamos en el aula como motivación diaria. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la perseverancia ante las adversidades. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la resiliencia y la perseverancia ante las dificultades.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las pautas para superar adversidades y perseguir su vocación.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural de la resiliencia con pautas para enfrentar desafíos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Caer, levantarse y seguir.',
      'Aprendemos a superar adversidades hacia nuestra vocación.',
      'creativa',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Mi vocación y mi misión: proyecto de vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Mi vocación y mi misión: proyecto de vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Mi vocación y mi misión: proyecto de vida',
      'Distinguimos la vocación como llamado interno y la misión como el aporte al bien común. Elaboramos una declaración personal con nuestros talentos, visión y plan de acción.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Partimos del ejemplo de Sofía, que quiere ser artista, y de su plan de acción diario, y reflexionamos sobre qué actividades nos apasionan y nos levantan con entusiasmo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos VOCACIÓN y MISIÓN: la vocación es el llamado interno hacia lo que nos apasiona, y la misión es cómo usamos ese talento para aportar al bien de la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente una declaración de misión personal con talentos, visión y plan de acción, y la compartimos como brújula de nuestro proyecto de vida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos nuestra vocación como aporte al mundo. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume su vocación como camino de aporte a la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue la vocación de la misión en su proyecto de vida.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una declaración de misión personal con su plan de acción.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mi vocación, mi aporte al mundo.',
      'Definimos nuestra vocación y misión personal.',
      'productiva',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Desarrollo de la autoestima y autoconocimiento: Árbol de la Vida
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='2°' AND trimestre=3
      AND titulo='Desarrollo de la autoestima y autoconocimiento: Árbol de la Vida';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','2°',3,
      'Desarrollo de la autoestima y autoconocimiento: Árbol de la Vida',
      'Fortalecemos la autoestima y el autoconocimiento aceptándonos, reconociendo fortalezas y aprendiendo de los errores. Elaboramos nuestro «Árbol de la Vida» como proyecto personal.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Realizamos una exploración personal escribiendo lo que disfrutamos, nuestras habilidades y valores, y dibujamos las actividades en las que nos sentimos buenos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la AUTOESTIMA y el AUTOCONOCIMIENTO: aceptarse, reconocer fortalezas y logros, aprender de los errores y practicar la autoobservación, para una vida equilibrada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos de manera creativa el «Árbol de la Vida» con tronco, raíces, ramas, hojas y frutos que reflejan nuestro nombre, apoyos, fortalezas, metas y alegrías. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el autoconocimiento como base del crecimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el autoconocimiento y la autoestima para su crecimiento personal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo desarrollar la autoestima y el autoconocimiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora su «Árbol de la Vida» como proyecto de autoconocimiento.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El árbol de mi vida.',
      'Fortalecemos la autoestima y el autoconocimiento.',
      'creativa',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
