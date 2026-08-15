-- ════════════════════════════════════════════════════════════════════
-- Recursos del PDC: quitar los textos del Ministerio ya guardados
-- ════════════════════════════════════════════════════════════════════
-- ✅ YA APLICADA en producción el 2026-08-15 (proyecto eduSEN,
--    rxoytgfxibpdzdxgynkb). Se deja versionada como registro de lo que se hizo.
--    Volver a ejecutarla es inofensivo: ya no queda nada que coincida.
--
-- La app dejó de listar los textos del Ministerio en la columna Recursos: esa
-- columna lista los MATERIALES que el maestro usa en los momentos del proceso
-- formativo, no bibliografía. Los PDC guardados antes del cambio conservaban
-- esas líneas dentro de `pdcs.semanas`, así que al re-descargar el .docx
-- volvían a salir.
--
-- ⚠️ OJO — la primera versión de esta migración estaba MAL, y el error sólo se
-- vio al mirar los datos reales. Asumía que los textos transversales llevaban
-- «(Ministerio de Educación)» dentro del título, y que los materiales podían
-- traer una cita « — Autor (año)» que había que recortar. En la base real el
-- formato es otro:
--
--     Texto de aprendizaje de Matemática - 3° Primaria — Ministerio de Educación (2025)
--     Prontuario de mis aprendizajes - 3° Primaria — Ministerio de Educación (2024)
--
-- Con la regla vieja, esas líneas NO se borraban: sólo perdían la cita y
-- quedaba «Texto de aprendizaje de Matemática - 3° Primaria» en la columna,
-- que es justo lo que había que sacar.
--
-- Lo que dicen los datos (2511 líneas de recursos en 167 PDC):
--   · 920 mencionan al Ministerio
--   · 920 empiezan por «Texto de aprendizaje» o «Prontuario de mis aprendizajes»
--   · 920 son las únicas que llevan cita « — Autor (año)»
-- Los tres conjuntos coinciden, así que basta UNA regla: borrar las líneas que
-- empiezan por esos dos títulos. El resto son materiales sueltos sin cita
-- («Balones (fútbol, básquet, vóley)», «Conos de señalización», «Colchonetas»)
-- y no hay que tocarlos. Resultado: 2511 → 1591 líneas, 167 PDC intactos.
--
-- No toca contenido, momentos ni períodos. Es idempotente.
--
-- ⚠️ Modifica datos de los docentes. Respaldar antes:
--    supabase/migrations/2026-08-15-respaldo-pdcs-semanas.sql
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
                SELECT string_agg(btrim(linea), E'\n' ORDER BY n)
                FROM unnest(string_to_array(sem.valor->>'recursos', E'\n'))
                     WITH ORDINALITY AS t(linea, n)
                WHERE btrim(linea) <> ''
                  AND btrim(linea) !~* '^(Texto de aprendizaje|Prontuario de mis aprendizajes)'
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

-- Verificación: debe devolver 0.
-- SELECT count(*) FROM public.pdcs p, jsonb_array_elements(p.semanas) s,
--        unnest(string_to_array(s->>'recursos', E'\n')) t(l)
--  WHERE jsonb_typeof(p.semanas)='array'
--    AND btrim(l) ~* '^(Texto de aprendizaje|Prontuario de mis aprendizajes)';
