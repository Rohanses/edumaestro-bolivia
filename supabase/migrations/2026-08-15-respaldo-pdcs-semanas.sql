-- ════════════════════════════════════════════════════════════════════
-- Respaldo de pdcs.semanas — ejecutar ANTES de la limpieza de recursos
-- ════════════════════════════════════════════════════════════════════
-- Guarda una copia del campo `semanas` de todos los PDC antes de correr
-- 2026-08-15-recursos-sin-textos-ministerio.sql, que modifica datos de los
-- docentes. Con esto la limpieza es reversible.
--
-- Si ya existe la tabla de respaldo, no la pisa: así una segunda ejecución no
-- destruye el respaldo bueno con datos ya limpios.
-- ════════════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.pdcs_respaldo_2026_08_15 AS
SELECT id, semanas, now() AS respaldado_en
FROM public.pdcs;

-- Cuántas filas quedaron respaldadas y cuántas traían textos del Ministerio.
SELECT
  (SELECT count(*) FROM public.pdcs_respaldo_2026_08_15) AS pdcs_respaldados,
  (SELECT count(*) FROM public.pdcs
    WHERE semanas::text ~ '\(Ministerio de Educaci[oó]n\)') AS con_textos_del_ministerio;

-- ── Para DESHACER la limpieza (sólo si algo salió mal) ──────────────
-- UPDATE public.pdcs p
--    SET semanas = r.semanas
--   FROM public.pdcs_respaldo_2026_08_15 r
--  WHERE p.id = r.id;
--
-- ── Cuando ya estés conforme, borrar el respaldo ────────────────────
-- DROP TABLE public.pdcs_respaldo_2026_08_15;
