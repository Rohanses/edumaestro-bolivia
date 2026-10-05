-- Borradores que ya no sirven (revisión de la plataforma, 05-10-2026).
--
-- Al descargar un PDC, su borrador de la cuenta no se borraba (arreglado en
-- acc8b94): 95 de 117 eran de PDC ya descargados, y desde ese commit la app
-- los esconde con la misma regla que aquí (src/lib/borradoresVigentes.js).
-- Esto sólo los quita de la base. Se van:
--
--   · los de un PDC que está en el historial, guardado DESPUÉS del último
--     cambio del borrador (mismo maestro, nivel, grado, trimestre, N° y
--     materias; un minuto de margen porque el borrador se sube justo antes);
--   · las copias más viejas del mismo PDC: queda la más reciente.
--
-- Un borrador que el maestro volvió a tocar después de descargar NO se toca.
-- Se aplica DESPUÉS del deploy del frontend: la app ya no los muestra.

WITH b AS (
  SELECT id, user_id, actualizado_en,
         lower(trim(payload -> 'datos' ->> 'nivel'))           AS nivel,
         substring(payload -> 'datos' ->> 'grado' FROM '\d+')   AS grado,
         payload -> 'datos' ->> 'trimestre'                     AS tri,
         payload -> 'datos' ->> 'num_pdc'                       AS num,
         lower(trim(coalesce(payload -> 'datos' ->> 'paralelo', ''))) AS par,
         (SELECT string_agg(DISTINCT lower(trim(a ->> 'area')), '+' ORDER BY lower(trim(a ->> 'area')))
            FROM jsonb_array_elements(
                   CASE WHEN jsonb_typeof(payload -> 'pdc' -> 'areas') = 'array'
                        THEN payload -> 'pdc' -> 'areas' ELSE '[]'::jsonb END) a) AS materias
    FROM public.pdc_borradores
),
p AS (
  SELECT user_id, created_at,
         lower(trim(nivel))                 AS nivel,
         substring(grado FROM '\d+')        AS grado,
         trimestre::text                    AS tri,
         num_pdc::text                      AS num,
         (SELECT string_agg(DISTINCT lower(trim(x)), '+' ORDER BY lower(trim(x)))
            FROM unnest(CASE WHEN jsonb_typeof(pdc_areas) = 'array'
                             THEN ARRAY(SELECT e ->> 'area' FROM jsonb_array_elements(pdc_areas) e)
                             ELSE ARRAY[area] END) x) AS materias
    FROM public.pdcs
),
descargados AS (
  SELECT b.id
    FROM b
    JOIN p ON p.user_id = b.user_id AND p.nivel = b.nivel AND p.grado = b.grado
          AND p.tri = b.tri AND p.num = b.num
          AND (b.materias IS NULL OR b.materias = p.materias)
          AND p.created_at >= b.actualizado_en - interval '1 minute'
),
copias AS (
  SELECT id FROM (
    SELECT id, row_number() OVER (
             PARTITION BY user_id, nivel, grado, tri, num, par, materias
             ORDER BY actualizado_en DESC) AS n
      FROM b) x
   WHERE n > 1
)
DELETE FROM public.pdc_borradores
 WHERE id IN (SELECT id FROM descargados UNION SELECT id FROM copias);
