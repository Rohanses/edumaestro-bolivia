-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Valores, Espiritualidades y Religiones · 1° · T1/T2/T3 (+36 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025 (Valores, Espiritualidades y Religiones, Secundaria).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T1 · Desarrollo espiritual para una vida armoniosa: cuerpo, alma y espíritu
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Desarrollo espiritual para una vida armoniosa: cuerpo, alma y espíritu';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Desarrollo espiritual para una vida armoniosa: cuerpo, alma y espíritu',
      'Exploramos la espiritualidad como fuego interior que impulsa a crecer y las tres partes del ser humano: cuerpo, alma y espíritu. Sirve para comprendernos como seres enraizados en la naturaleza y el cosmos y buscar una vida plena.',
      1, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Contemplamos un paisaje boliviano cercano (los Andes, el Salar de Uyuni, un río de la comunidad) y compartimos qué sentimos al mirar el cielo y la Madre Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la ESPIRITUALIDAD como semilla interior y sus tres partes: cuerpo (la casa que habitamos), alma (emociones y pensamientos) y espíritu (lo que nos une a lo trascendente), para vivir en armonía. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un dibujo de nuestra «semilla espiritual», señalando cuerpo, alma y espíritu, y lo exponemos en un mural del curso ante la comunidad. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mi espiritualidad? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el cuidado del cuerpo, el alma y el espíritu como camino de vida armoniosa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora su espiritualidad como fuerza interior que lo impulsa a crecer y a vivir en armonía.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende la relación entre cuerpo, alma y espíritu en el desarrollo espiritual del ser humano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una representación gráfica de sus tres dimensiones espirituales.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'La semilla que llevamos dentro.',
      'Descubrimos la espiritualidad como semilla que florece al cuidar cuerpo, alma y espíritu.',
      'investigativa',6,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Las dimensiones del ser humano: biológica, psicológica, social y espiritual
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Las dimensiones del ser humano: biológica, psicológica, social y espiritual';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Las dimensiones del ser humano: biológica, psicológica, social y espiritual',
      'Estudiamos cómo crecemos y cambiamos en lo biológico, psicológico, social y espiritual, y cómo cada dimensión afecta al conjunto. Sirve para cuidarnos de manera integral y convivir mejor con los demás.',
      2, 6, 'Educación en convivencia con la naturaleza y salud comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recordamos cómo éramos de niñas y niños y cómo somos hoy, y conversamos sobre qué cambió en nuestro cuerpo, en lo que pensamos y en cómo nos relacionamos (juegos, amistades). (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las DIMENSIONES del ser humano: desarrollo biológico (el cuerpo que crece), psicológico (pensar y sentir), social (relacionarnos) y espiritual (buscar sentido), para comprendernos de forma integral. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Construimos en grupos un cuadro de las cuatro dimensiones con ejemplos de nuestra vida en la comunidad, y lo presentamos al curso explicando cómo se conectan. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mis dimensiones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el cuidado equilibrado de todas nuestras dimensiones como personas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el cuidado integral de sus dimensiones como parte de su bienestar personal.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las dimensiones biológica, psicológica, social y espiritual del ser humano.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Construye un cuadro que relaciona sus cuatro dimensiones con ejemplos concretos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Somos un todo que crece.',
      'Reconocemos nuestras cuatro dimensiones y por qué debemos cuidarlas todas.',
      'integrada',6,'básicos','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Encuentro con las deidades de las Tierras Altas en la naturaleza y el cosmos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Encuentro con las deidades de las Tierras Altas en la naturaleza y el cosmos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Encuentro con las deidades de las Tierras Altas en la naturaleza y el cosmos',
      'Conocemos la cosmovisión andina de aimaras y quechuas y sus deidades (Pachamama, Wiracocha, Inti, Mama Quilla, Illapa, achachilas). Sirve para valorar la reciprocidad con la Madre Tierra que expresan la chʼalla y las ofrendas de agosto.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recordamos rituales de agosto que vemos en nuestra región (la chʼalla, la ofrenda a la Pachamama, el Tinku de Macha) y comentamos cómo la gente agradece a la Madre Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la COSMOVISIÓN andina y sus deidades: Pachamama (Madre Tierra), Wiracocha (creador), Inti (sol), Mama Quilla (luna) e Illapa (rayo y lluvia), para entender la relación de reciprocidad con la naturaleza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Averiguamos y escribimos en grupos una breve leyenda de una deidad andina, la ilustramos y la compartimos con la comunidad del curso en un pequeño libro. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las deidades andinas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la reciprocidad con la Pachamama como sabiduría de nuestros pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la sabiduría espiritual de los pueblos andinos y su vínculo con la Madre Tierra.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las principales deidades de la cosmovisión de las Tierras Altas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una leyenda ilustrada sobre una deidad andina.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo unido en una red de vida.',
      'Descubrimos las deidades andinas y el respeto recíproco a la Pachamama.',
      'cultural',6,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Encuentro con las deidades y espíritus tutelares de las Tierras Bajas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Encuentro con las deidades y espíritus tutelares de las Tierras Bajas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Encuentro con las deidades y espíritus tutelares de las Tierras Bajas',
      'Conocemos la espiritualidad de pueblos de las Tierras Bajas (mojeño, guaraní, chiquitano) y sus deidades y espíritus del bosque y del agua, como el Jichi. Sirve para valorar el respeto y el pedir permiso a la naturaleza antes de cazar o pescar.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos la leyenda del Bufeo del agua dulce y comentamos cómo los pueblos amazónicos piden permiso a los espíritus del bosque (el Jichi, el Tigre dueño de los animales) antes de cazar o pescar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las DEIDADES de las Tierras Bajas: Ivi Pöra (buena madre guaraní), el Jichi (amo del agua), el Tigre (dueño del bosque) y los Aña, para comprender la coexistencia entre creencias indígenas y catolicismo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una historieta sobre un espíritu tutelar de las Tierras Bajas que enseña a cuidar la naturaleza, y la exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos espíritus? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto y la gratitud hacia la naturaleza que enseñan estos pueblos. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta la cosmovisión de los pueblos de las Tierras Bajas y su cuidado de la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue las deidades y espíritus tutelares de las Tierras Bajas de la Plurinacionalidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una historieta sobre un espíritu tutelar amazónico y su enseñanza.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los dueños del monte y del agua.',
      'Reconocemos a los espíritus tutelares que cuidan la selva y los ríos.',
      'cultural',6,'naturales','bs_0_10',2,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La espiritualidad de las religiones monoteístas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='La espiritualidad de las religiones monoteístas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'La espiritualidad de las religiones monoteístas',
      'Estudiamos el judaísmo, el cristianismo y el islamismo como religiones que creen en un solo Dios, y la diferencia con el politeísmo y el panteísmo. Sirve para comprender y respetar la diversidad de creencias del contexto boliviano.',
      1, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos símbolos religiosos que conocemos en nuestra comunidad (la cruz, la estrella, la media luna) e investigamos a qué religión pertenecen y qué significan para sus fieles. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el MONOTEÍSMO y sus tres religiones: judaísmo (La Torá, la sinagoga), cristianismo (la Biblia, el templo) e islamismo (el Corán, la mezquita), distinguiéndolo del politeísmo y el panteísmo. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Completamos en parejas un cuadro comparativo de diferencias y similitudes entre las religiones monoteístas, indagando además una creencia adicional del contexto, y lo socializamos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las religiones monoteístas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la diversidad religiosa como riqueza de la humanidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las distintas creencias religiosas presentes en su contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue el monoteísmo del politeísmo y del panteísmo, y sus principales religiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro comparativo de las religiones monoteístas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Creer en un solo Dios.',
      'Comparamos las tres grandes religiones monoteístas y sus libros sagrados.',
      'investigativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Respeto a la identidad espiritual del ser humano
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Respeto a la identidad espiritual del ser humano';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Respeto a la identidad espiritual del ser humano',
      'Reflexionamos sobre cómo cada persona vive su espiritualidad de forma única y por qué merece respeto. Sirve para practicar la tolerancia ante celebraciones y ritos diferentes a los nuestros en la comunidad.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato de María, que observa con respeto una celebración religiosa de su vecino, y compartimos alguna vez que presenciamos un rito distinto al nuestro y cómo reaccionamos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la IDENTIDAD ESPIRITUAL como la forma única de cada persona de conectarse con lo trascendente: se refleja en gestos cotidianos, valores y tradiciones familiares, y todas las expresiones merecen respeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente nuestro «árbol de creencias», donde cada rama representa un aspecto de nuestra identidad espiritual, y lo compartimos en grupos con actitud de escucha. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre el respeto espiritual? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto a la identidad espiritual como base de la convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud de respeto y tolerancia hacia la identidad espiritual de los demás.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende qué es la identidad espiritual y por qué es única en cada persona.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora su árbol de creencias reflejando su identidad espiritual.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cada quien a su manera.',
      'Aprendemos a respetar la forma en que cada persona se conecta con lo espiritual.',
      'investigativa',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · La identidad espiritual y sus diversas expresiones
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='La identidad espiritual y sus diversas expresiones';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'La identidad espiritual y sus diversas expresiones',
      'Conocemos distintas formas válidas de expresar la espiritualidad: cristiana, islámica, budista, judía, hindú, andina y amazónica. Sirve para valorar la libertad de cada persona de vivir sus creencias y prácticas.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Comparamos prácticas espirituales concretas (rezar antes de dormir, ayunar en Ramadán, meditar, encender la menorá, la chʼalla a la Pachamama) y buscamos cuáles conocemos en nuestro entorno. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las EXPRESIONES de la identidad espiritual: religiosas (cristiana, islámica, judía, hindú, budista) y de los pueblos (andina y amazónica), reconociendo que todas son válidas y merecen respeto. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un collage creativo de las distintas expresiones espirituales del mundo y de Bolivia, y lo exponemos explicando su significado con respeto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estas expresiones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos la diversidad de expresiones espirituales como libertad de cada persona. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora la libertad de cada persona para expresar su espiritualidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica diversas expresiones espirituales y religiosas del mundo y de Bolivia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un collage de las expresiones espirituales y explica su significado.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Muchos caminos, un mismo respeto.',
      'Reconocemos que hay muchas formas de expresar la espiritualidad y todas son válidas.',
      'creativa',6,'mixto','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Respeto a la diversidad religiosa y no a la discriminación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Respeto a la diversidad religiosa y no a la discriminación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Respeto a la diversidad religiosa y no a la discriminación',
      'Analizamos qué es la discriminación espiritual o religiosa y cómo prevenirla para construir una convivencia pacífica. Sirve para celebrar la diversidad de creencias y evitar burlas o exclusiones en la escuela y la comunidad.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos situaciones concretas de discriminación (burlarse de un compañero por su religión, rechazar a alguien por llevar un símbolo religioso) y proponemos cómo actuar con respeto. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la DISCRIMINACIÓN religiosa (exclusión, burlas, negación de oportunidades por las creencias) y las actitudes que la previenen: respetar los lugares de culto, celebrar la diversidad y promover el diálogo respetuoso. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en equipos un mapeo de las prácticas espirituales y religiosas de nuestra comunidad, identificando sus características, y lo presentamos promoviendo el respeto mutuo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la no discriminación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto a la diversidad religiosa como derecho de todas las personas. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una postura de rechazo a toda forma de discriminación religiosa.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende qué es la discriminación espiritual y cómo prevenirla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mapeo de las prácticas espirituales de su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Puentes de entendimiento.',
      'Rechazamos la discriminación religiosa y construimos convivencia pacífica.',
      'cultural',6,'básicos','bs_0_10',3,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · El carácter sagrado de la Madre Tierra y los lugares sagrados
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='El carácter sagrado de la Madre Tierra y los lugares sagrados';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'El carácter sagrado de la Madre Tierra y los lugares sagrados',
      'Comprendemos por qué los pueblos indígenas consideran sagrados ciertos lugares naturales (cuevas, ríos, lagunas, cerros) y realizan en ellos ceremonias de agradecimiento. Sirve para valorar y preservar el patrimonio espiritual del territorio.',
      1, 6, 'Vida Tierra Territorio', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Averiguamos qué lugares sagrados o de respeto existen en nuestra zona (una peña, un cerro, una laguna, un calvario) y conversamos sobre las ceremonias que allí se realizan. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los LUGARES SAGRADOS como espacios naturales o construidos (cuevas, ríos, lagunas, templos, cementerios) donde las personas se conectan con lo divino y con los ancestros para agradecer a la Madre Tierra. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una infografía de un lugar sagrado de nuestro territorio y su significado, comprometiéndonos a respetarlo y preservarlo, y la exponemos en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre los lugares sagrados? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el cuidado de los lugares sagrados como parte de nuestra identidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los lugares sagrados como parte de la identidad y la historia de su pueblo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el carácter sagrado de la Madre Tierra y de los lugares sagrados.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía de un lugar sagrado de su territorio.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lugares donde late lo sagrado.',
      'Descubrimos por qué ciertos lugares naturales son sagrados para nuestros pueblos.',
      'cultural',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Lugares y espacios sagrados de las Tierras Altas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Lugares y espacios sagrados de las Tierras Altas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Lugares y espacios sagrados de las Tierras Altas',
      'Conocemos los lugares sagrados de las Tierras Altas: achachilas, apachetas, huacas, apus y mama qutas, y su función como guías espirituales. Sirve para comprender la conexión de los pueblos andinos con su historia y su territorio.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos imágenes de apachetas y montañas nevadas cercanas y averiguamos si en nuestra región se colocan piedras u ofrendas antes de un viaje, y qué se pide al hacerlo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los LUGARES SAGRADOS de las Tierras Altas: achachilas y apus (montañas protectoras), apachetas (montículos de ofrenda), huacas (sitios de veneración) y mama qutas (lagunas sagradas), guías espirituales de los pueblos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una maqueta o dibujo comentado de un espacio sagrado andino con su nombre y significado, y lo presentamos al curso con respeto. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos lugares? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los espacios sagrados andinos como legado de nuestros ancestros. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta los espacios sagrados de las Tierras Altas como legado ancestral.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los lugares sagrados andinos: achachilas, apachetas, huacas y apus.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una maqueta o dibujo comentado de un espacio sagrado andino.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Montañas que nos protegen.',
      'Recorremos los espacios sagrados andinos y su sentido espiritual.',
      'investigativa',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Lugares y espacios sagrados de las Tierras Bajas
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Lugares y espacios sagrados de las Tierras Bajas';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Lugares y espacios sagrados de las Tierras Bajas',
      'Conocemos los lugares sagrados de las Tierras Bajas: la selva, el bosque, las lagunas artificiales y los espíritus guardianes del agua. Sirve para valorar la relación de los pueblos amazónicos con su territorio y sus relatos míticos.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos relatos de espíritus guardianes del agua (la boa, el bufeo, la sirena) y comentamos cómo los pueblos de las Tierras Bajas piden permiso antes de entrar al bosque para cazar o pescar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los LUGARES SAGRADOS de las Tierras Bajas: la selva y el bosque (morada de espíritus protectores), las lagunas artificiales mojeñas (entierros ancestrales) y los ríos con sus guardianes, base de su cosmovisión. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Escribimos y ilustramos en grupos un relato mítico propio sobre un lugar sagrado de la selva que enseñe a respetar la naturaleza, y lo compartimos en un libro colectivo. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos lugares? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el respeto a los territorios sagrados amazónicos y su biodiversidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los espacios sagrados amazónicos y la biodiversidad que albergan.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los lugares sagrados de las Tierras Bajas y su significado espiritual.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un relato mítico ilustrado sobre un lugar sagrado de la selva.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Guardianes de la selva y del río.',
      'Exploramos los espacios sagrados de la Amazonía y sus espíritus guardianes.',
      'creativa',6,'naturales','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T1 · Jerusalén, las congregaciones religiosas y el encuentro con lo espiritual
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=1
      AND titulo='Jerusalén, las congregaciones religiosas y el encuentro con lo espiritual';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',1,
      'Jerusalén, las congregaciones religiosas y el encuentro con lo espiritual',
      'Conocemos los lugares sagrados de las religiones (Jerusalén, sinagoga, mezquita, iglesia) y cómo cada tradición busca el encuentro con lo divino, incluso en retiros o en la naturaleza. Sirve para comprender y respetar la fe de los demás.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato del camino a Cotoca y comentamos a qué lugar acuden los creyentes de nuestra comunidad (una iglesia, un santuario) para encontrarse con lo divino y qué sienten allí. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los LUGARES de encuentro con lo divino: Jerusalén (Muro de las Lamentaciones, Santo Sepulcro, Cúpula de la Roca) y las congregaciones (sinagoga, mezquita, iglesia), como puentes entre lo terrenal y lo trascendente. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una presentación digital o infografía sobre un lugar sagrado religioso, investigando su ubicación e importancia, y la exponemos ante el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos lugares? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los lugares de encuentro espiritual como patrimonio de la humanidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta los lugares sagrados de las distintas religiones del mundo.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los principales lugares de encuentro con lo divino de las religiones.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una presentación sobre un lugar sagrado religioso y su importancia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Puentes entre lo terrenal y lo divino.',
      'Recorremos los lugares donde las religiones se encuentran con lo sagrado.',
      'investigativa',6,'tecnológicos','bs_0_10',4,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Principios de convivencia de nuestros pueblos ancestrales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Principios de convivencia de nuestros pueblos ancestrales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Principios de convivencia de nuestros pueblos ancestrales',
      'Estudiamos los principios que guían la convivencia en los pueblos ancestrales: complementariedad, relacionalidad, correspondencia y dualidad. Sirve para comprender cómo vivir en armonía con los demás y con la naturaleza.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el cuento «Todo comienza en casa» y compartimos qué valores aprendemos en el hogar; preguntamos a un adulto mayor cómo se convivía antes en su comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PRINCIPIOS ancestrales de convivencia: complementariedad (complementarse sin anularse), relacionalidad (todo está conectado), correspondencia (intercambio amable) y dualidad (dos aspectos en armonía), para vivir bien. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un afiche que explique un principio ancestral con un ejemplo de nuestra comunidad, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos principios? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos los principios ancestrales como guía para la convivencia armónica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los principios ancestrales como guía para la convivencia comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los principios de complementariedad, relacionalidad, correspondencia y dualidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche que explica un principio ancestral con un ejemplo real.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Todo está conectado.',
      'Descubrimos los principios ancestrales que sostienen la vida en comunidad.',
      'cultural',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · La reciprocidad en la práctica: ayni, minkʼa, waki y tʼinka
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='La reciprocidad en la práctica: ayni, minkʼa, waki y tʼinka';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'La reciprocidad en la práctica: ayni, minkʼa, waki y tʼinka',
      'Conocemos las prácticas de reciprocidad de nuestros pueblos: el ayni, la minkʼa, el waki y la tʼinka. Sirve para comprender cómo la ayuda mutua sostiene la vida comunitaria y para valorarla en nuestro entorno.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recordamos ocasiones en que las familias de la comunidad se ayudan (la siembra, la cosecha, una construcción) y conversamos sobre cómo se devuelve esa ayuda entre vecinos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las prácticas de RECIPROCIDAD: ayni (ayuda que se devuelve), minkʼa (trabajo comunitario con recursos propios), waki (acuerdo de siembra con semillas comunes) y tʼinka (regalo de agradecimiento), que sostienen el vivir bien. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Organizamos con el curso una pequeña acción de ayni (limpiar un espacio, apoyar a un compañero) y luego elaboramos un registro de la experiencia para compartir. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de la reciprocidad? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el ayni y la ayuda mutua como práctica viva en nuestra vida diaria. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la reciprocidad y la ayuda mutua como práctica de vida comunitaria.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue las prácticas de ayni, minkʼa, waki y tʼinka en la vida de los pueblos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Organiza y registra una acción de reciprocidad con su curso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hoy por ti, mañana por mí.',
      'Vivimos la reciprocidad ancestral como práctica que une a la comunidad.',
      'productiva',6,'naturales','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Valores y principios de las Tierras Altas: ama suwa, ama llulla, ama qhilla
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Valores y principios de las Tierras Altas: ama suwa, ama llulla, ama qhilla';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Valores y principios de las Tierras Altas: ama suwa, ama llulla, ama qhilla',
      'Estudiamos los tres principios éticos andinos reconocidos en la Constitución: ama suwa (no seas ladrón), ama llulla (no seas mentiroso) y ama qhilla (no seas flojo). Sirve para orientar nuestras acciones hacia la honradez y el esfuerzo.',
      3, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos situaciones de nuestra vida escolar donde se rompe o se cumple un principio andino (copiar en un examen, decir la verdad, esforzarse en las tareas) y debatimos sus consecuencias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PRINCIPIOS de las Tierras Altas: ama suwa (no seas ladrón, respeto a lo ajeno), ama llulla (no seas mentiroso, cuida la armonía social) y ama qhilla (no seas flojo, promueve el esfuerzo y el progreso). (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un mural con ejemplos actuales de cómo practicamos los tres principios andinos en la escuela y la familia, y lo exponemos en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos principios? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos ama suwa, ama llulla y ama qhilla como guía de nuestra conducta. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume los principios éticos andinos en su conducta cotidiana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el significado de ama suwa, ama llulla y ama qhilla.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un mural con ejemplos actuales de los tres principios andinos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tres reglas de oro andinas.',
      'Asumimos los principios éticos andinos como guía de nuestra conducta.',
      'cultural',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Valores y principios de las Tierras Bajas: mboroaiu, yomboete y yopoepi
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Valores y principios de las Tierras Bajas: mboroaiu, yomboete y yopoepi';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Valores y principios de las Tierras Bajas: mboroaiu, yomboete y yopoepi',
      'Conocemos los valores guaraníes y de las Tierras Bajas: mboroaiu (amor), yomboete (respeto) y yopoepi (reciprocidad). Sirve para valorar la convivencia en unidad, la solidaridad y la honestidad de estos pueblos.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Comentamos refranes o dichos populares de nuestra región que hablan de amor, respeto o ayuda, y los relacionamos con la forma en que las familias conviven en unidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los VALORES de las Tierras Bajas: mboroaiu (amor que crea armonía interna), yomboete (respeto a los antepasados y la naturaleza) y yopoepi (reciprocidad en el intercambio), que permiten vivir como una sola familia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cuaderno de valores con frases o refranes que reflejen mboroaiu, yomboete y yopoepi, y lo compartimos con la comunidad del curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos valores? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el amor, el respeto y la reciprocidad como base de la vida en unidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los valores guaraníes de amor, respeto y reciprocidad en la convivencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los valores de mboroaiu, yomboete y yopoepi de las Tierras Bajas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuaderno de valores con refranes que reflejen estos principios.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Vivir como una gran familia.',
      'Descubrimos los valores guaraníes que crean armonía y unidad comunitaria.',
      'cultural',6,'básicos','bs_0_10',5,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los valores en la familia, la escuela y la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Los valores en la familia, la escuela y la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Los valores en la familia, la escuela y la comunidad',
      'Comprendemos qué son los valores y cómo se aprenden primero en la familia, se refuerzan en la escuela y se consolidan en la comunidad. Sirve para reconocer los valores que guían nuestras actitudes y decisiones.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Realizamos el juego «Valores en acción»: sacamos una tarjeta con un valor (honestidad, respeto, solidaridad) y representamos en equipos una situación real donde se demuestre. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los VALORES como cualidades que guían nuestro comportamiento: nacen en la familia, se desarrollan en la escuela y se consolidan en la comunidad, siendo esenciales para la armonía y las buenas decisiones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un árbol de valores familiares con los valores que más practicamos en casa y en la escuela, y lo exponemos al curso explicando por qué los elegimos. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre los valores? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la práctica de valores como camino para una convivencia armoniosa. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la práctica de valores en la familia, la escuela y la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende cómo se forman y se consolidan los valores en los tres ámbitos.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un árbol de valores familiares y lo sustenta ante el curso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Los valores empiezan en casa.',
      'Rastreamos cómo se forman y practican los valores en los tres ámbitos.',
      'integrada',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Antivalores que generan conflictos en la familia, la escuela y la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Antivalores que generan conflictos en la familia, la escuela y la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Antivalores que generan conflictos en la familia, la escuela y la comunidad',
      'Analizamos los antivalores (bullying, deshonestidad, corrupción, discriminación, falta de respeto y empatía) y sus consecuencias en los distintos ámbitos. Sirve para identificar y prevenir aquello que rompe la convivencia.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos casos reales del entorno escolar (el bullying, la deshonestidad académica, la falta de respeto a los maestros) e identificamos qué antivalor está presente y a quién afecta. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los ANTIVALORES que generan conflictos: en la familia (deshonestidad, egoísmo), en la escuela (bullying, falta de respeto) y en la comunidad (corrupción, discriminación, intolerancia), por su impacto negativo en la convivencia. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en equipos un cuadro que relacione cada ámbito con sus antivalores y sus consecuencias, y proponemos acciones para prevenirlos, socializándolo en el aula. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre los antivalores? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el rechazo a los antivalores para cuidar la convivencia pacífica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una postura crítica frente a los antivalores que dañan la convivencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los antivalores y sus consecuencias en la familia, la escuela y la comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro de antivalores, consecuencias y acciones de prevención.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Lo que rompe la armonía.',
      'Reconocemos los antivalores y el daño que causan en cada ámbito.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Práctica de virtudes para solucionar conflictos: respeto, honestidad y humildad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Práctica de virtudes para solucionar conflictos: respeto, honestidad y humildad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Práctica de virtudes para solucionar conflictos: respeto, honestidad y humildad',
      'Estudiamos las virtudes que ayudan a resolver conflictos en la familia, la escuela y la comunidad, como el respeto, la honestidad, la humildad, la empatía y la tolerancia. Sirve para transformar los conflictos en oportunidades de crecimiento.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Realizamos la dinámica de la «búsqueda del tesoro» de virtudes: buscamos tarjetas con virtudes escondidas en el aula y representamos cómo cada una ayuda a resolver un conflicto real. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las VIRTUDES para resolver conflictos: en la familia (empatía, humildad, paciencia), en la escuela (responsabilidad, tolerancia) y en la comunidad (honestidad, solidaridad), como cualidades que promueven el bienestar. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un guion de teatro breve donde una virtud resuelve un conflicto de la vida real, lo representamos ante el curso y dialogamos sobre la enseñanza. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las virtudes? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos las virtudes como el verdadero tesoro para convivir en paz. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la práctica de virtudes como camino para resolver conflictos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las virtudes adecuadas para cada ámbito de convivencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora y representa un guion donde una virtud resuelve un conflicto.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El verdadero tesoro.',
      'Cultivamos virtudes como camino para solucionar conflictos.',
      'ludica',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Habilidades para la resolución pacífica de conflictos
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Habilidades para la resolución pacífica de conflictos';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Habilidades para la resolución pacífica de conflictos',
      'Aprendemos habilidades para resolver conflictos sin violencia: la comunicación asertiva, la escucha activa, la empatía y el diálogo. Sirve para construir relaciones saludables y contrarrestar la violencia en la familia y la comunidad.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Simulamos en parejas un conflicto cotidiano (una discusión con un amigo o hermano) y practicamos expresar lo que sentimos con claridad y respeto, sin herir al otro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las HABILIDADES para la resolución pacífica: comunicación asertiva (expresar ideas sin herir), escucha activa (prestar atención al otro), empatía (ponernos en su lugar) y el diálogo como camino no violento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una guía práctica de pasos para resolver un conflicto de forma pacífica, la ponemos a prueba en una dramatización y la compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre resolver conflictos? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el diálogo y la escucha como herramientas para una convivencia sin violencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el diálogo y la escucha como medios para resolver conflictos sin violencia.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las habilidades de comunicación asertiva, escucha activa y empatía.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora y aplica una guía de pasos para la resolución pacífica de conflictos.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Hablar y escuchar para entendernos.',
      'Practicamos el diálogo y la escucha para resolver conflictos en paz.',
      'integrada',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Los principios que guían la convivencia humana
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Los principios que guían la convivencia humana';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Los principios que guían la convivencia humana',
      'Reflexionamos sobre los principios universales que sostienen la convivencia: la vida, la libertad, la humanidad, el bien, la moralidad y la comunidad. Sirve para reconocer los valores comunes que nos unen más allá de nuestras diferencias.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos el relato de la familia de Jhuliana y su momento de encuentro sin celulares, e identificamos qué principios o normas de convivencia priman en ese hogar y en el nuestro. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los PRINCIPIOS que guían la convivencia: vida, libertad, humanidad, bien, moralidad y comunidad, como pilares universales que, aunque se apliquen distinto en cada cultura, nos unen como seres humanos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un listado de las normas de convivencia de nuestro hogar y una opinión crítica escrita sobre su importancia, y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de estos principios? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos los principios universales como base común de la convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los principios universales como base común de la convivencia humana.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los principios de vida, libertad, humanidad, bien, moralidad y comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un listado de normas de convivencia del hogar y su valoración crítica.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Pilares invisibles que nos sostienen.',
      'Descubrimos los principios que hacen posible vivir juntos en armonía.',
      'investigativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Normas religiosas de las confesionalidades del contexto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Normas religiosas de las confesionalidades del contexto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Normas religiosas de las confesionalidades del contexto',
      'Conocemos las normas que guían a los seguidores de distintas religiones (cristianismo, islam, judaísmo, hinduismo) y cómo influyen en sus decisiones diarias. Sirve para comprender y respetar las prácticas religiosas del entorno.',
      2, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Observamos normas concretas de distintas religiones (amar al prójimo, la oración diaria, la observancia del Shabat) y buscamos en qué se parecen a pesar de sus diferencias. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las NORMAS religiosas escritas en los textos sagrados: cristianismo (amar al prójimo), islam (misericordia y justicia), judaísmo (oración y Shabat) e hinduismo (evitar vicios), que orientan la conducta de sus seguidores. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una infografía con las normas religiosas de la fe que profesamos o conocemos, y proponemos actividades de respeto interreligioso, socializándola. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí de las normas religiosas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos las normas religiosas como orientación ética de cada tradición. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Respeta las normas religiosas de las distintas confesionalidades del contexto.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las normas de las principales religiones y sus semejanzas.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una infografía de las normas religiosas de una confesionalidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Normas que nacen de la fe.',
      'Comparamos las normas religiosas y lo que tienen en común.',
      'investigativa',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · Actitudes respetuosas consigo mismo, con los demás y con la naturaleza
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='Actitudes respetuosas consigo mismo, con los demás y con la naturaleza';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'Actitudes respetuosas consigo mismo, con los demás y con la naturaleza',
      'Reflexionamos sobre las actitudes que promueven la comunicación pacífica: respetarnos a nosotros mismos, valorar a los demás y cuidar la naturaleza. Sirve para fortalecer relaciones sanas y evitar comparaciones que hacen daño.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Compartimos situaciones en que las comparaciones o las palabras hirientes afectaron a alguien, y proponemos frases amables que fortalezcan la confianza y el respeto mutuo. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las ACTITUDES respetuosas: hacia uno mismo (aceptarse sin compararse), hacia los demás (palabras amables y motivadoras) y hacia la naturaleza (cuidar la Madre Tierra), que promueven la comunicación pacífica. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cartel creativo con compromisos de respeto hacia uno mismo, los demás y la naturaleza, y lo colocamos en el aula para recordarlo cada día. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre el respeto? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos actitudes respetuosas como base de la comunicación pacífica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume actitudes respetuosas hacia sí mismo, los demás y la naturaleza.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende las actitudes que promueven la comunicación pacífica.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cartel de compromisos de respeto para el aula.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Respeto en tres direcciones.',
      'Cultivamos el respeto hacia nosotros, los demás y la Madre Tierra.',
      'creativa',6,'básicos','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T2 · El diálogo interreligioso y la comunicación pacífica en la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=2
      AND titulo='El diálogo interreligioso y la comunicación pacífica en la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',2,
      'El diálogo interreligioso y la comunicación pacífica en la comunidad',
      'Aprendemos a promover el diálogo entre personas de distintas creencias para fomentar la comprensión mutua y la paz. Sirve para tender puentes de entendimiento y convivir en armonía en una comunidad diversa.',
      4, 6, 'Educación intracultural, intercultural y plurilingüe', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Organizamos un círculo de diálogo en el aula donde compartimos, con respeto, creencias distintas que conocemos en la comunidad y escuchamos sin juzgar a los demás. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el DIÁLOGO INTERRELIGIOSO como intercambio respetuoso entre personas de distintas creencias: fomenta la comprensión mutua, respeta los lugares de culto y promueve la paz y la convivencia en la comunidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una lista de acciones prácticas para promover el respeto interreligioso (visitas a lugares de culto, debates, círculos de diálogo) y las presentamos al curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del diálogo interreligioso? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el diálogo respetuoso como puente para la convivencia pacífica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el diálogo interreligioso como camino de comprensión y paz.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el valor del diálogo interreligioso para la convivencia comunitaria.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una lista de acciones prácticas para promover el respeto interreligioso.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Tender puentes entre creencias.',
      'Practicamos el diálogo interreligioso como camino hacia la paz.',
      'cultural',6,'mixto','bs_0_10',7,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Beneficios y riesgos de la tecnología y las TIC
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Beneficios y riesgos de la tecnología y las TIC';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Beneficios y riesgos de la tecnología y las TIC',
      'Analizamos los beneficios y los riesgos del uso de la tecnología y las TIC en nuestra vida. Sirve para asumir un uso ético y responsable que aproveche sus ventajas y evite sus peligros, especialmente en la adolescencia.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Realizamos la dinámica del «semáforo digital»: ante situaciones reales de uso de las TIC (ciberacoso, compartir datos ajenos, contenido inapropiado) decidimos en grupos cómo reaccionar. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las TIC como herramientas de comunicación e información con BENEFICIOS (acceso al conocimiento, aprendizaje, creatividad) y RIESGOS (contenido inapropiado, adicción, ciberacoso, sedentarismo), que exigen un uso responsable. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un cuadro de beneficios y riesgos de la tecnología con ejemplos de nuestra vida, y proponemos acuerdos de uso responsable, socializándolo en el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre las TIC? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos un uso ético y equilibrado de la tecnología en nuestra vida. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume un uso ético y responsable de la tecnología y las TIC.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica los beneficios y riesgos del uso de la tecnología.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro de beneficios, riesgos y acuerdos de uso responsable.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Una herramienta de doble filo.',
      'Sopesamos beneficios y riesgos de la tecnología para usarla con responsabilidad.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Responsabilidad y cuidado de la información personal en las redes sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Responsabilidad y cuidado de la información personal en las redes sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Responsabilidad y cuidado de la información personal en las redes sociales',
      'Comprendemos qué es la identidad digital y cómo proteger nuestra información personal en las redes sociales. Sirve para prevenir usos indebidos de nuestros datos y navegar de forma segura.',
      2, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Revisamos qué información compartimos en nuestras redes (fotos, ubicación, datos personales) y conversamos sobre qué podría pasar si esa información llega a personas malintencionadas. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la IDENTIDAD DIGITAL (datos, fotos y comentarios que forman cómo nos ven en línea) y los cuidados: limitar la información compartida, ajustar la privacidad, no aceptar desconocidos y proteger las contraseñas. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un decálogo de cuidado de la información personal en redes y lo difundimos con carteles en la comunidad educativa para concientizar a otros. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mi identidad digital? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el cuidado responsable de nuestra información personal en línea. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume responsabilidad en el cuidado de su información personal en línea.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende qué es la identidad digital y cómo proteger sus datos en redes.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un decálogo de cuidado de la información personal en redes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuido mi huella digital.',
      'Protegemos nuestra identidad y datos personales en el mundo digital.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Integridad física, psicológica y emocional frente a las redes sociales
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Integridad física, psicológica y emocional frente a las redes sociales';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Integridad física, psicológica y emocional frente a las redes sociales',
      'Analizamos cómo el uso descontrolado de las redes afecta la integridad de las y los adolescentes: adicción, comparación, ansiedad, depresión y bullying en línea. Sirve para usar las redes de forma consciente y proteger nuestro bienestar.',
      3, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Compartimos cómo nos sentimos al comparar nuestra vida con las publicaciones «perfectas» de otros, o al buscar likes, e identificamos cuándo el uso de redes nos hace daño. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los EFECTOS de las redes en nuestra integridad: pérdida de privacidad, adicción, comparación constante, bullying en línea, y emociones como ansiedad, depresión y soledad, que exigen establecer límites saludables. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un afiche o video corto que muestre cómo cuidar el bienestar emocional al usar las redes, y lo compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mi bienestar digital? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el uso consciente de las redes para proteger nuestra integridad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el cuidado de su integridad emocional en el uso de las redes sociales.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los efectos de las redes en la integridad física, psicológica y emocional.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un afiche o video sobre el cuidado del bienestar en las redes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Cuidar mi bienestar en la red.',
      'Reconocemos los efectos de las redes en nuestra salud emocional.',
      'integrada',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Las noticias falsas y su impacto en la sociedad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Las noticias falsas y su impacto en la sociedad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Las noticias falsas y su impacto en la sociedad',
      'Estudiamos qué son las noticias falsas y cómo generan desinformación, polarización y daño a la reputación. Sirve para desarrollar pensamiento crítico y verificar la información antes de compartirla.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Analizamos ejemplos de mensajes o noticias que circularon en redes o grupos de la comunidad y discutimos cómo saber si son verdaderos o falsos antes de reenviarlos. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las NOTICIAS FALSAS y sus consecuencias: desinformación (creer datos incorrectos), polarización (dividir a la sociedad), daño a la reputación y desconfianza en los medios, frente a lo cual debemos verificar la información. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una guía para detectar noticias falsas con pasos de verificación, la ponemos a prueba con un caso y la compartimos con la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre las noticias falsas? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el pensamiento crítico y la verificación como responsabilidad ciudadana. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume una actitud crítica y responsable frente a la información que comparte.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende qué son las noticias falsas y sus consecuencias sociales.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora y aplica una guía para detectar noticias falsas.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'No todo lo que circula es verdad.',
      'Desarrollamos pensamiento crítico frente a las noticias falsas.',
      'investigativa',6,'tecnológicos','bs_0_10',9,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Prevención de la violencia escolar y digital en adolescentes
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Prevención de la violencia escolar y digital en adolescentes';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Prevención de la violencia escolar y digital en adolescentes',
      'Conocemos las formas de violencia digital (ciberacoso, grooming) y aprendemos a prevenirlas y a actuar ante ellas. Sirve para construir espacios seguros y libres de toda forma de violencia en la escuela y en línea.',
      1, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Simulamos en grupos situaciones de acoso digital (mensajes intimidantes, difusión de imágenes) e identificamos las señales de alerta y las respuestas concretas para protegernos y pedir ayuda. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la VIOLENCIA DIGITAL como el daño a otra persona mediante tecnologías: ciberacoso, grooming y difusión de contenido dañino, frente a la cual debemos informarnos, prevenir y recurrir a personas adultas de confianza. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos una guía de seguridad para el uso responsable de las redes y la socializamos con carteles y una charla breve para la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la violencia digital? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la prevención de la violencia para una vida segura y libre de violencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el compromiso de prevenir y rechazar la violencia escolar y digital.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las formas de violencia digital y las estrategias de prevención.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora y socializa una guía de seguridad para el uso de redes.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Espacios seguros dentro y fuera de la pantalla.',
      'Aprendemos a prevenir y enfrentar la violencia escolar y digital.',
      'creativa',6,'tecnológicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · El día del abrazo en familia y el poder del afecto
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='El día del abrazo en familia y el poder del afecto';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'El día del abrazo en familia y el poder del afecto',
      'Reflexionamos sobre el valor del abrazo y del afecto como gestos que fortalecen los vínculos y sanan. Sirve para reconectar con la familia y valorar el contacto humano como camino de bienestar y sanación.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Recordamos un momento en que un abrazo nos reconfortó y compartimos cómo nos sentimos; conversamos sobre por qué el afecto es importante en nuestra familia y comunidad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el DÍA DEL ABRAZO (segundo domingo de noviembre en Bolivia) y el poder del afecto: los abrazos liberan oxitocina, reducen el estrés y transmiten amor, consuelo y pertenencia, fortaleciendo nuestras relaciones. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Organizamos con el curso una jornada del abrazo en familia: elaboramos tarjetas de afecto para nuestros seres queridos y luego compartimos la experiencia vivida. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre el afecto? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos el abrazo y el afecto como gestos que sanan y unen a la familia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora el afecto y el abrazo como expresiones que fortalecen los vínculos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende el valor del afecto y del contacto humano para el bienestar.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora tarjetas de afecto y comparte una jornada del abrazo en familia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Un abrazo que sana.',
      'Redescubrimos el afecto y el abrazo como gestos que unen y sanan.',
      'ludica',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · La reconciliación como proceso de sanación
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='La reconciliación como proceso de sanación';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'La reconciliación como proceso de sanación',
      'Distinguimos el perdón de la reconciliación y comprendemos las fases de este proceso para restaurar relaciones heridas. Sirve para sanar conflictos, liberarnos del rencor y crecer espiritualmente en la convivencia.',
      3, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Compartimos alguna vez que perdonamos o fuimos perdonados y cómo nos sentimos, y conversamos sobre la diferencia entre dejar de lado el rencor y volver a convivir con alguien. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la RECONCILIACIÓN como proceso de sanación y sus fases: reconocer el conflicto, expresar emociones, comunicarse con apertura, tener empatía, aceptar el error, perdonar y construir una nueva relación restaurada. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un esquema de las fases de la reconciliación aplicado a un conflicto real, lo dramatizamos con un desenlace de paz y lo compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la reconciliación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el perdón y la reconciliación como camino de sanación y crecimiento. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el perdón y la reconciliación como camino de sanación de las relaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Distingue el perdón de la reconciliación y comprende sus fases.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un esquema de las fases de la reconciliación aplicado a un caso real.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Del rencor a la restauración.',
      'Comprendemos el perdón y la reconciliación como caminos de sanación.',
      'integrada',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Reconocimiento de los estados emocionales y su manejo
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Reconocimiento de los estados emocionales y su manejo';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Reconocimiento de los estados emocionales y su manejo',
      'Aprendemos a reconocer nuestras emociones en lo emocional, racional y conductual, y a manejarlas mediante la inteligencia emocional. Sirve para sanar heridas, tomar mejores decisiones y mejorar nuestras relaciones.',
      4, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Identificamos cómo sentimos las emociones en el cuerpo (el miedo como nudo en el estómago, la alegría como ligereza) y compartimos situaciones que nos provocan ira, alegría o ansiedad. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos los ESTADOS EMOCIONALES y sus tres niveles: emocional (lo que sentimos en el cuerpo), racional (lo que pensamos) y conductual (cómo actuamos); la inteligencia emocional, según Goleman, nos ayuda a manejarlos. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en grupos un proyecto de concientización sobre la importancia de la inteligencia emocional en la vida diaria, y lo presentamos a la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mis emociones? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el manejo de nuestras emociones como camino hacia el bienestar y la sana convivencia. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el manejo responsable de sus emociones para su bienestar y sus relaciones.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende los estados emocionales en sus niveles emocional, racional y conductual.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un proyecto de concientización sobre la inteligencia emocional.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Conocer para manejar mis emociones.',
      'Reconocemos y manejamos nuestras emociones con inteligencia emocional.',
      'investigativa',6,'básicos','bs_0_10',10,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Habilidades sociales y resiliencia frente a la adversidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Habilidades sociales y resiliencia frente a la adversidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Habilidades sociales y resiliencia frente a la adversidad',
      'Estudiamos las habilidades sociales (comunicación, empatía, trabajo en equipo, asertividad) y la resiliencia como capacidad de superar la adversidad. Sirve para enfrentar los desafíos de la adolescencia y vencer la violencia.',
      1, 6, 'Educación para la convivencia con valores sociocomunitarios', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Leemos la historia del árbol Cedric que resiste la tormenta y compartimos situaciones difíciles que superamos, reconociendo qué fuerza interior nos ayudó a seguir adelante. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las HABILIDADES SOCIALES (comunicación efectiva, empatía, trabajo en equipo, asertividad) y la RESILIENCIA (adaptabilidad, manejo del estrés, perseverancia, autocontrol), que nos permiten superar la adversidad. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos en parejas un cuadro comparativo de nuestras habilidades sociales existentes y las que necesitamos fortalecer, y un cartel de resiliencia para la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la resiliencia? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos la resiliencia y las habilidades sociales como fuerza para vencer la adversidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume la resiliencia como fuerza para enfrentar y superar la adversidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las habilidades sociales y las características de la resiliencia.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora un cuadro de sus habilidades sociales y un cartel de resiliencia.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Firmes como el árbol en la tormenta.',
      'Fortalecemos habilidades sociales y resiliencia para superar la adversidad.',
      'integrada',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Testimonios de vida: profesiones y ocupaciones del entorno
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Testimonios de vida: profesiones y ocupaciones del entorno';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Testimonios de vida: profesiones y ocupaciones del entorno',
      'Conocemos testimonios de vida de personas del entorno (maestra, chef, periodista, ingeniero) para explorar qué las inspiró y los desafíos de su vocación. Sirve para reflexionar sobre nuestros talentos y sueños profesionales.',
      2, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Reflexionamos sobre qué actividades disfrutamos hacer y qué personas admiramos, y comentamos qué habilidades o talentos creemos tener para una futura profesión u oficio. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos la VOCACIÓN a partir de testimonios de vida del entorno: cada profesión u oficio (maestra, chef, periodista, ingeniero) tiene una inspiración, desafíos y satisfacciones, y desarrollarla requiere paciencia y acompañamiento. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Entrevistamos en parejas a un familiar, emprendedor o profesional del entorno sobre qué lo inspiró y sus retos, y elaboramos un informe o video que compartimos con el curso. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre la vocación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Valoramos los testimonios de vida como guía para descubrir nuestra propia vocación. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Valora los testimonios de vida como inspiración para su proyecto vocacional.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende que la vocación se descubre con paciencia y acompañamiento.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una entrevista sobre la vocación de una persona del entorno.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Historias que inspiran mi camino.',
      'Escuchamos testimonios de vida para descubrir nuestra vocación.',
      'investigativa',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Instituciones de servicio a la comunidad y el voluntariado
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Instituciones de servicio a la comunidad y el voluntariado';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Instituciones de servicio a la comunidad y el voluntariado',
      'Conocemos instituciones de servicio a la comunidad (hogares de niños y ancianos, bomberos, Cruz Roja, Caritas) y el valor del voluntariado. Sirve para valorar el servicio desinteresado y su aporte al bienestar colectivo.',
      3, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Averiguamos qué instituciones de servicio existen en nuestra zona o barrio (hogares, bomberos, fundaciones) y conversamos sobre a quiénes ayudan y por qué es importante su labor. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos las INSTITUCIONES de servicio como organizaciones sin fines de lucro que apoyan a los más necesitados: hogares de niños y de ancianos, Cruz Roja, Caritas y bomberos, movidas por el amor al prójimo y el bien común. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Organizamos con el curso una jornada de servicio voluntario en la comunidad (limpieza, apoyo a un hogar) y elaboramos un informe con los logros y las dificultades vividas. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí del servicio? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos el voluntariado y el servicio desinteresado como valor comunitario. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume el servicio desinteresado como valor de aporte a la comunidad.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Identifica las instituciones de servicio y el valor del voluntariado.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Organiza una jornada de servicio voluntario y elabora su informe.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Servir por amor al prójimo.',
      'Descubrimos el valor del servicio y del voluntariado en la comunidad.',
      'productiva',6,'básicos','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;

-- ──────────────────────────────────────────────────────────
-- T3 · Mi vocación al servicio de la comunidad
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Valores, Espiritualidades y Religiones' AND grado='1°' AND trimestre=3
      AND titulo='Mi vocación al servicio de la comunidad';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Valores, Espiritualidades y Religiones','1°',3,
      'Mi vocación al servicio de la comunidad',
      'Integramos lo aprendido para identificar nuestra posible vocación uniendo nuestros talentos con las necesidades de la comunidad. Sirve para trazar un proyecto de vida con sentido de servicio y bienestar colectivo.',
      4, 6, 'Educación comunitaria', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Práctica','Reflexionamos sobre qué nos gustaría cambiar en el mundo y cómo nuestras habilidades y pasiones podrían aportar al bienestar de nuestra comunidad y de la Madre Tierra. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Teoría','Sistematizamos el PROYECTO DE VIDA vocacional: nuestra vocación cobra sentido cuando une nuestros talentos, gustos y sueños con el servicio a la comunidad, apoyándonos en la familia, los maestros y los compañeros. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Producción','Elaboramos individualmente una ficha de hobbies, gustos, dificultades y sueños para identificar nuestra posible vocación profesional, y la compartimos en grupos de confianza. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','Valoración','Respondemos: ¿Qué aprendí sobre mi vocación? ¿Cómo lo aprendí? ¿Para qué me sirve en mi comunidad? ¿Qué dificultades tuve? Asumimos nuestra vocación como camino de realización personal y servicio a la comunidad. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SER','Asume su vocación como camino de realización personal y de servicio comunitario.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','SABER','Comprende que la vocación une los talentos personales con el bien de la comunidad.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Valores, Espiritualidades y Religiones','HACER','Elabora una ficha vocacional de sus hobbies, gustos, dificultades y sueños.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'Mis talentos al servicio de todos.',
      'Unimos nuestros dones con las necesidades de la comunidad en un proyecto de vida.',
      'productiva',6,'mixto','bs_0_10',11,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
