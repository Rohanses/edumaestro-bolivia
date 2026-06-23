-- ════════════════════════════════════════════════════════════════════
-- Ampliar criterios de evaluación al mínimo RM N°0001/2026
-- Contexto: Primaria · Comunicación y Lenguajes · 3° · Trimestre 1
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: los seeds crean 1 criterio por dimensión (SER/SABER/HACER) y todas
-- las secuencias del contexto los comparten → 1/1/1. La RM pide como mínimo
-- SER 2 · SABER 2 · HACER 2 (2 períodos/sem) o SER 2 · SABER 3 · HACER 3 (4+).
-- El validador de coherencia (src/lib/coherenciaPDC.js) lo marca en el editor.
--
-- QUÉ HACE: agrega los criterios faltantes (BORRADOR pedagógico derivado de los
-- contenidos reales del seed; revísalos/edítalos) y los añade a las secuencias
-- de este contexto SIN duplicar. Idempotente y transaccional: re-ejecutarlo no
-- crea duplicados.
--
-- CÓMO USAR: revisa los textos, ejecútalo en el SQL editor de Supabase.
-- Es un MODELO para replicar por contexto — no aplica a otras áreas/grados.
-- ════════════════════════════════════════════════════════════════════

DO $$
DECLARE
  v_nivel text     := 'Primaria';
  v_area  text     := 'Comunicación y Lenguajes';
  v_grado text     := '3°';
  v_trim  smallint := 1;
  v_add   uuid[]   := '{}';
  v_id    uuid;
  v_conts uuid[];
  i       int;

  -- Criterios a sumar (arrays paralelos). Total resultante: SER 2 · SABER 3 · HACER 3.
  v_dims  text[] := ARRAY['SER', 'SABER', 'SABER', 'HACER', 'HACER'];
  v_tipos text[] := ARRAY['actitudinal', 'conceptual', 'conceptual', 'procedimental', 'procedimental'];
  v_txts  text[] := ARRAY[
    'Demuestra responsabilidad y perseverancia en sus tareas de lectura y escritura, y cuida los textos y materiales del aula como bienes de la comunidad.',
    'Distingue las partes del cuento (inicio, nudo y desenlace) e identifica personajes principales y secundarios en textos narrativos breves.',
    'Comprende el uso del orden alfabético, las mayúsculas y los signos básicos de puntuación al escribir palabras y oraciones.',
    'Produce textos narrativos breves (cuentos, anécdotas y cartas) con inicio, desarrollo y cierre, de forma clara y creativa.',
    'Ordena palabras siguiendo el alfabeto y localiza su significado en el diccionario escolar.'
  ];
BEGIN
  -- Inserta cada criterio si no existe (por nivel/area/dimension/texto) y acumula
  -- su id para anexarlo luego a las secuencias.
  FOR i IN 1 .. array_length(v_txts, 1) LOOP
    SELECT id INTO v_id FROM public.cat_criterios_evaluacion
      WHERE nivel = v_nivel AND area = v_area AND dimension = v_dims[i] AND texto = v_txts[i];
    IF v_id IS NULL THEN
      INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido)
        VALUES (v_nivel, v_area, v_dims[i], v_txts[i], v_tipos[i])
        RETURNING id INTO v_id;
    END IF;
    v_add := array_append(v_add, v_id);
  END LOOP;

  -- Anexa los nuevos criterios a las secuencias del contexto, sin duplicar.
  SELECT array_agg(id) INTO v_conts FROM public.cat_contenidos
    WHERE nivel = v_nivel AND area = v_area AND grado = v_grado AND trimestre = v_trim;

  UPDATE public.cat_secuencias_didacticas s
     SET criterios_sugeridos = (
       SELECT array_agg(DISTINCT c)
       FROM unnest(COALESCE(s.criterios_sugeridos, '{}') || v_add) AS c
     )
   WHERE s.contenido_id = ANY(v_conts);

  RAISE NOTICE 'Criterios ampliados para % % % T%: % secuencias en el contexto.',
    v_nivel, v_area, v_grado, v_trim,
    (SELECT count(*) FROM public.cat_secuencias_didacticas WHERE contenido_id = ANY(v_conts));
END $$;
