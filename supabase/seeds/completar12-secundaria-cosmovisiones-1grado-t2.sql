-- ════════════════════════════════════════════════════════════════════
-- AMPLIACIÓN — Secundaria · Cosmovisiones, Filosofía y Psicología · 1° · T1/T2/T3 (+1 temas oficiales)
-- ════════════════════════════════════════════════════════════════════
-- FUENTE OFICIAL: Texto de aprendizaje 2025, 1er año (unidad: Despatriarcalización, equidad de género y convivencia armónica — subtemas: relaciones de poder, roles impuestos, el mural de la igualdad).
-- Patrón idempotente: cada bloque crea el contenido solo si no existe y su
-- secuencia solo si el contenido no tiene una. Re-ejecutar es seguro.
-- ⚠️ semana_sugerida = posición 1-4 dentro del PDC (CHECK), NO semana del trimestre.
-- ════════════════════════════════════════════════════════════════════

-- ──────────────────────────────────────────────────────────
-- T2 · Roles de género impuestos y relaciones de poder: perspectiva crítica
-- ──────────────────────────────────────────────────────────
DO $do$
DECLARE
  v_cont_id uuid; v_prac_id uuid; v_teor_id uuid; v_prod_id uuid; v_valr_id uuid;
  v_ser_id uuid; v_sab_id uuid; v_hac_id uuid;
BEGIN
  SELECT id INTO v_cont_id FROM public.cat_contenidos
    WHERE nivel='Secundaria' AND area='Cosmovisiones, Filosofía y Psicología' AND grado='1°' AND trimestre=2
      AND titulo='Roles de género impuestos y relaciones de poder: perspectiva crítica';
  IF v_cont_id IS NULL THEN
    INSERT INTO public.cat_contenidos
      (nivel, area, grado, trimestre, titulo, descripción, semana_sugerida, periodos_sugeridos, eje_articulador, notas)
    VALUES ('Secundaria','Cosmovisiones, Filosofía y Psicología','1°',2,
      'Roles de género impuestos y relaciones de poder: perspectiva crítica',
      'Analizamos críticamente los roles de género impuestos en la familia, la escuela y los medios, y las relaciones de poder que sostienen la desigualdad. Construimos propuestas de convivencia armónica con igualdad de oportunidades en el Estado Plurinacional.',
      4, 6, 'Despatriarcalización', 'Ampliación 2026: unidad oficial del programa 2023.')
    RETURNING id INTO v_cont_id;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.cat_secuencias_didacticas WHERE contenido_id = v_cont_id) THEN
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Práctica','Observamos publicidades, canciones y situaciones cotidianas de nuestra comunidad (tareas del hogar, juegos, oficios) e identificamos qué roles se asignan a mujeres y hombres sin razón que los justifique. (Práctica)','2 períodos') RETURNING id INTO v_prac_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Teoría','Sistematizamos los ROLES DE GÉNERO y las relaciones de poder: estereotipos, mandatos sociales y desigualdad de oportunidades, comprendiendo cómo se aprenden y cómo pueden transformarse. (Teoría)','2 períodos') RETURNING id INTO v_teor_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Producción','Elaboramos en grupos el mural de la igualdad con imágenes y mensajes que cuestionan los roles impuestos, y lo exponemos en el patio para toda la comunidad educativa. (Producción)','1 período') RETURNING id INTO v_prod_id;
    INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','Valoración','¿Qué aprendí sobre los roles impuestos? ¿Cómo lo aprendí analizando mi entorno? ¿Para qué me sirve cuestionarlos en mi comunidad? ¿Qué dificultades tuve al reconocer mis propios prejuicios? Asumimos la equidad de género como base de la convivencia armónica. (Valoración)','1 período') RETURNING id INTO v_valr_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SER','Asume una postura crítica frente a los roles de género impuestos.','actitudinal') RETURNING id INTO v_ser_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','SABER','Comprende las relaciones de poder implicadas en las relaciones de género.','conceptual') RETURNING id INTO v_sab_id;
    INSERT INTO public.cat_criterios_evaluación (nivel, area, dimensión, texto, tipo_contenido) VALUES
    ('Secundaria','Cosmovisiones, Filosofía y Psicología','HACER','Elabora mensajes que promueven la equidad de género en su comunidad.','procedimental') RETURNING id INTO v_hac_id;
    INSERT INTO public.cat_secuencias_didacticas
      (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox, estacion_mes_sugerido,
       practica_id, teoria_id, produccion_id, valoracion_id, criterios_sugeridos, recursos_sugeridos, origen)
    VALUES (v_cont_id,'El mural de la igualdad.',
      'Cuestionamos los roles impuestos y construimos igualdad.',
      'investigativa',6,'básicos','bs_0_10',6,
      v_prac_id,v_teor_id,v_prod_id,v_valr_id,ARRAY[v_ser_id,v_sab_id,v_hac_id],ARRAY[]::uuid[],'oficial');
  END IF;
END $do$;
