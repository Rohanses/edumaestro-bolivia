-- ════════════════════════════════════════════════════════════════════
-- Recursos del PDC: quitar los textos del Ministerio ya guardados
-- ════════════════════════════════════════════════════════════════════
-- La app dejó de listar los recursos transversales del Ministerio (texto de
-- aprendizaje, prontuario, cuaderno de trabajo) en la columna Recursos: esa
-- columna lista los MATERIALES que el maestro usa en los momentos del proceso
-- formativo, no bibliografía.
--
-- Los PDC guardados antes del cambio conservan esas líneas dentro de
-- `pdcs.semanas` (jsonb: [{contenido, momentos, recursos, periodos}] x4), así
-- que al re-descargar el .docx volverían a salir. Esta migración las borra.
--
-- Sólo toca las líneas que mencionan al Ministerio dentro del campo `recursos`;
-- no altera contenido, momentos, períodos ni ningún otro campo. Es idempotente:
-- volver a ejecutarla no cambia nada porque ya no quedan líneas que coincidan.
--
-- ⚠️ Modifica datos de los docentes. Conviene respaldar antes:
--    CREATE TABLE pdcs_respaldo_2026_08_15 AS SELECT id, semanas FROM public.pdcs;
-- ════════════════════════════════════════════════════════════════════

WITH limpio AS (
  SELECT
    p.id,
    jsonb_agg(
      CASE
        -- Sin campo `recursos` o nulo: la semana queda intacta.
        WHEN sem.valor->>'recursos' IS NULL THEN sem.valor
        ELSE jsonb_set(
          sem.valor,
          '{recursos}',
          to_jsonb(
            COALESCE(
              (
                SELECT string_agg(linea, E'\n' ORDER BY n)
                FROM unnest(string_to_array(sem.valor->>'recursos', E'\n'))
                     WITH ORDINALITY AS t(linea, n)
                WHERE linea !~* 'Ministerio de Educaci[oó]n'
              ),
              ''
            )
          )
        )
      END
      ORDER BY sem.ord
    ) AS semanas
  FROM public.pdcs p
  CROSS JOIN LATERAL jsonb_array_elements(p.semanas) WITH ORDINALITY AS sem(valor, ord)
  WHERE p.semanas IS NOT NULL
    AND jsonb_typeof(p.semanas) = 'array'
    AND p.semanas::text ~* 'Ministerio de Educaci[oó]n'
  GROUP BY p.id
)
UPDATE public.pdcs p
   SET semanas = limpio.semanas
  FROM limpio
 WHERE p.id = limpio.id;

-- Verificación: debe devolver 0.
-- SELECT count(*) FROM public.pdcs
--  WHERE semanas::text ~* 'Ministerio de Educaci[oó]n';
