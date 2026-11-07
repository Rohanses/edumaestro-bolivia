-- Un PDC muy cambiado ya no se puede «corregir» gratis desde fuera de la app
-- (decisión del dueño, 04-11-2026: «Cambio grande = PDC nuevo»).
--
-- POR QUÉ. Cobrar vive en los triggers de INSERT (`limitar_pdc_free`,
-- `premiar_referido`). Corregir un PDC ya pagado es un UPDATE y no cobra, a
-- propósito. Desde el PR #66 la app decide cuándo un cambio ya es otro PDC
-- (lib/identidadPDC.js) y entonces inserta y cobra. Pero esa decisión estaba
-- sólo en el navegador: con la llave pública cualquiera podía mandar un UPDATE
-- a mano y convertir su PDC 1 en el de un colega sin pagar. Este trigger pone
-- la misma regla en la base.
--
-- LA REGLA DE LA BASE ES MÁS FLOJA QUE LA DE LA APP, a propósito: la base ve
-- las filas guardadas (no el editor) y no debe rechazar nunca una corrección
-- que la app dejó pasar. Así, en el uso normal la app ya habrá insertado antes
-- de llegar aquí; esto sólo frena a quien se salta la app.
--   · otro nivel, trimestre o N° de PDC;
--   · otro año (el número del grado; el paralelo sí se puede corregir, el
--     cuaderno lo hace al guardar adaptaciones);
--   · una materia que antes no estaba (quitar una sí se puede);
--   · otro maestro u otra unidad educativa, si los dos estaban llenos;
--   · quedan menos de la cuarta parte de los contenidos (la app cobra ya con
--     menos de la mitad).
-- Los admin y el servicio (sin usuario) no pasan por la regla.
--
-- Orden de despliegue: el frontend del 04-11-2026 ya está publicado (la app
-- traduce `pdc_es_otro`), así que esto se aplica después, como pide la guía.

-- jsonpath en modo `lax`, no `strict`: en `strict` una clave que falta (un área
-- sin `area`, una semana sin `contenido`) es un ERROR y frenaba cualquier
-- UPDATE. Pasó al aplicarlo el 04-11-2026 y se corrigió a los dos minutos.

-- Texto comparable: sin tildes, mayúsculas, sin «U.E.» ni signos.
CREATE OR REPLACE FUNCTION public.pdc_texto_comparable(t text)
RETURNS text
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT regexp_replace(
           regexp_replace(
             upper(translate(coalesce(t, ''), 'áéíóúüñÁÉÍÓÚÜÑ', 'aeiouunAEIOUUN')),
             '\mU\.?\s*E\.?\M|UNIDAD\s+EDUCATIVA', '', 'g'),
           '[^A-Z0-9]', '', 'g');
$$;

-- Las materias de un PDC, en sus dos formas (array plano u objeto con
-- {clave: {areas: [...]}}), más la columna `area`.
CREATE OR REPLACE FUNCTION public.pdc_materias(p_area text, p_areas jsonb)
RETURNS text[]
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT coalesce(array_agg(DISTINCT m) FILTER (WHERE m <> ''), '{}')
  FROM (
    SELECT public.pdc_texto_comparable(p_area) AS m
    UNION ALL
    SELECT public.pdc_texto_comparable(v #>> '{}')
    FROM jsonb_path_query(
           coalesce(p_areas, '[]'::jsonb),
           CASE WHEN jsonb_typeof(p_areas) = 'object'
                THEN 'lax $.*.areas[*].area' ELSE 'lax $[*].area' END::jsonpath) AS v
    WHERE jsonb_typeof(v) = 'string'
  ) x;
$$;

-- Los contenidos de un PDC: todo `contenido` (o `contenido.titulo`) que haya en
-- sus semanas y en sus áreas, comparables y sin repetir.
CREATE OR REPLACE FUNCTION public.pdc_contenidos(p_semanas jsonb, p_areas jsonb)
RETURNS text[]
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT coalesce(array_agg(DISTINCT c) FILTER (WHERE length(c) > 2), '{}')
  FROM (
    SELECT public.pdc_texto_comparable(
             CASE jsonb_typeof(v)
               WHEN 'string' THEN v #>> '{}'
               WHEN 'object' THEN v ->> 'titulo'
             END) AS c
    FROM jsonb_path_query(
           jsonb_build_array(coalesce(p_semanas, 'null'::jsonb), coalesce(p_areas, 'null'::jsonb)),
           'lax $.**.contenido') AS v
  ) x;
$$;

-- ¿Por qué esta fila nueva ya es otro PDC? NULL si sigue siendo el mismo.
CREATE OR REPLACE FUNCTION public.pdc_motivo_otro(o public.pdcs, n public.pdcs)
RETURNS text
LANGUAGE plpgsql
IMMUTABLE
AS $$
DECLARE
  antes text[];
  ahora text[];
  quedan integer;
BEGIN
  IF coalesce(o.nivel, '') IS DISTINCT FROM coalesce(n.nivel, '') THEN RETURN 'nivel'; END IF;
  IF o.trimestre IS DISTINCT FROM n.trimestre THEN RETURN 'trimestre'; END IF;
  IF o.num_pdc IS DISTINCT FROM n.num_pdc THEN RETURN 'num_pdc'; END IF;
  IF substring(coalesce(o.grado, '') from '[0-9]+') IS DISTINCT FROM
     substring(coalesce(n.grado, '') from '[0-9]+') THEN RETURN 'grado'; END IF;

  antes := public.pdc_materias(o.area, o.pdc_areas);
  ahora := public.pdc_materias(n.area, n.pdc_areas);
  IF cardinality(antes) > 0 AND NOT (ahora <@ antes) THEN RETURN 'materias'; END IF;

  IF public.pdc_texto_comparable(o.maestro) <> '' AND public.pdc_texto_comparable(n.maestro) <> ''
     AND public.pdc_texto_comparable(o.maestro) <> public.pdc_texto_comparable(n.maestro) THEN
    RETURN 'maestro';
  END IF;
  IF public.pdc_texto_comparable(o.unidad_educativa) <> ''
     AND public.pdc_texto_comparable(n.unidad_educativa) <> ''
     AND public.pdc_texto_comparable(o.unidad_educativa) <> public.pdc_texto_comparable(n.unidad_educativa) THEN
    RETURN 'unidad_educativa';
  END IF;

  antes := public.pdc_contenidos(o.semanas, o.pdc_areas);
  ahora := public.pdc_contenidos(n.semanas, n.pdc_areas);
  IF cardinality(antes) >= 3 AND cardinality(ahora) > 0 THEN
    SELECT count(*) INTO quedan FROM unnest(antes) a WHERE a = ANY (ahora);
    IF quedan * 4 < cardinality(antes) THEN RETURN 'contenidos'; END IF;
  END IF;
  RETURN NULL;
END;
$$;

CREATE OR REPLACE FUNCTION public.pdcs_frenar_cambio_grande()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  motivo text;
BEGIN
  -- El servicio (scripts, panel con service role) y los admin quedan fuera.
  IF auth.uid() IS NULL OR public.is_admin() THEN RETURN NEW; END IF;
  motivo := public.pdc_motivo_otro(OLD, NEW);
  IF motivo IS NOT NULL THEN
    RAISE EXCEPTION 'pdc_es_otro' USING DETAIL = motivo,
      HINT = 'Ese cambio ya es otro PDC: guárdalo como nuevo (INSERT), que cobra sus créditos.';
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_pdcs_frenar_cambio_grande ON public.pdcs;
CREATE TRIGGER trg_pdcs_frenar_cambio_grande
  BEFORE UPDATE ON public.pdcs
  FOR EACH ROW EXECUTE FUNCTION public.pdcs_frenar_cambio_grande();

-- Para deshacer:
--   DROP TRIGGER IF EXISTS trg_pdcs_frenar_cambio_grande ON public.pdcs;
--   DROP FUNCTION IF EXISTS public.pdcs_frenar_cambio_grande(), public.pdc_motivo_otro(public.pdcs, public.pdcs),
--     public.pdc_contenidos(jsonb, jsonb), public.pdc_materias(text, jsonb), public.pdc_texto_comparable(text);
