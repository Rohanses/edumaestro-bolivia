-- ════════════════════════════════════════════════════════════════════
-- Recursos del PDC: quitar los textos del Ministerio ya guardados
-- ════════════════════════════════════════════════════════════════════
-- La app dejó de listar los recursos transversales del Ministerio (texto de
-- aprendizaje, prontuario, cuaderno de trabajo) en la columna Recursos, y dejó
-- de imprimir la cita «— Autor (año)»: esa columna lista los MATERIALES que el
-- maestro usa en los momentos del proceso formativo, no bibliografía.
--
-- Los PDC guardados antes del cambio conservan todo eso dentro de
-- `pdcs.semanas` (jsonb: [{contenido, momentos, recursos, periodos}] x4), así
-- que al re-descargar el .docx volvería a salir. Esta migración lo limpia.
--
-- DOS reglas distintas, y la diferencia importa:
--
--   1. BORRAR la línea entera sólo si es uno de los CINCO textos transversales,
--      identificados por su título exacto. No sirve buscar «Ministerio» en la
--      línea: hay materiales legítimos cuyo autor es el Ministerio (los videos
--      del catálogo, «Cartelera de fiestas y tradiciones andinas»), y borrarlos
--      perdería el material.
--
--   2. En las demás líneas, QUITAR SÓLO LA CITA del autor. Hay dos formatos
--      según el nivel, porque los arma código distinto:
--        · Inicial / Primaria / Secundaria → «Material — Autor (2025)»
--        · Modular / Especial             → «Material (Autor)»
--      Se recortan ambos, y sólo cuando la cita es del Ministerio en el segundo
--      caso, para no mutilar títulos que ya terminan en paréntesis («Aros
--      (ulas)», «Balones (fútbol, básquet, vóley)»).
--
-- El recorte nunca cruza otro «—», así que un título que ya contenga una raya
-- («Cuaderno de trabajo — Educación Primaria…») no se parte por la mitad.
--
-- No toca contenido, momentos ni períodos. Es idempotente: volver a ejecutarla
-- no cambia nada porque ya no queda nada que coincida.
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
                SELECT string_agg(limpia, E'\n' ORDER BY n)
                FROM (
                  SELECT
                    n,
                    btrim(
                      -- Regla 2c: « (Ministerio…)» al final → modular/especial.
                      regexp_replace(
                        -- Regla 2b: « — Ministerio…» sin año al final.
                        regexp_replace(
                          -- Regla 2a: « — Autor (2025)» al final.
                          regexp_replace(linea, '\s+—\s+[^—]*\(\d{4}\)\s*$', ''),
                          '\s+—\s+[^—]*Ministerio[^—]*$', ''
                        ),
                        '\s+\([^()]*Ministerio[^()]*\)\s*$', ''
                      )
                    ) AS limpia
                  FROM unnest(string_to_array(sem.valor->>'recursos', E'\n'))
                       WITH ORDINALITY AS t(linea, n)
                  -- Regla 1: fuera los CINCO textos transversales, por título.
                  WHERE btrim(linea) !~ ('^(' || array_to_string(ARRAY[
                          'Texto de aprendizaje del nivel y área',
                          'Prontuario de mis aprendizajes',
                          'Material de aprendizaje — Nivel Inicial en Familia Comunitaria',
                          'Cuaderno de trabajo — Educación Primaria Comunitaria Vocacional',
                          'Texto de aprendizaje — Educación Secundaria Comunitaria Productiva'
                        ], '|') || ')\s*\(Ministerio de Educaci[oó]n\)')
                ) AS lineas
                WHERE limpia <> ''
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
  GROUP BY p.id
)
UPDATE public.pdcs p
   SET semanas = limpio.semanas
  FROM limpio
 WHERE p.id = limpio.id
   AND p.semanas IS DISTINCT FROM limpio.semanas;

-- Verificación: ambas deben devolver 0.
-- SELECT count(*) FROM public.pdcs WHERE semanas::text ~ '\(Ministerio de Educaci[oó]n\)';
-- SELECT count(*) FROM public.pdcs, jsonb_array_elements(semanas) s
--  WHERE s->>'recursos' ~ '\s+—\s+[^—]*\(\d{4}\)';
