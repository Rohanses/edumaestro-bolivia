-- ─────────────────────────────────────────────────────────────────────────────
-- Nivel "Multigrado" (aula multiaño de Educación Primaria Comunitaria Vocacional)
--
-- No confundir con 'Modular' (Modalidad de Atención Modular Multigrado de
-- Secundaria, ya soportada): aquí es UNA maestra o maestro que atiende en la
-- misma aula a dos o más años de escolaridad, típicamente en el área rural
-- dispersa. Se guarda en la misma tabla `pdcs` con:
--   nivel      = 'Multigrado'
--   area       = primera área del plan (retrocompatibilidad del listado)
--   grado      = años atendidos, p. ej. '1°, 2°, 3°'
--   trimestre  = trimestre del catálogo de Primaria
--   pdc_areas  = payload completo del editor multigrado (jsonb, clave `multigrado`)
--
-- Además se guarda el Proyecto Socioproductivo en el perfil del maestro: es el
-- mismo todo el año y en multigrado el núcleo común suele salir de ahí, así que
-- se escribe una vez y se autocompleta en cada PDC.
--
-- Idempotente: re-ejecutar es seguro.
-- ─────────────────────────────────────────────────────────────────────────────

ALTER TABLE public.pdcs DROP CONSTRAINT IF EXISTS pdcs_nivel_check;
ALTER TABLE public.pdcs
  ADD CONSTRAINT pdcs_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Modular', 'Especial', 'Multigrado'));

-- PSP del maestro (se reutiliza en todos sus PDC de la gestión).
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS psp_titulo text DEFAULT '';
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS psp_objetivo text DEFAULT '';

COMMENT ON COLUMN public.users.psp_titulo IS
  'Título del Proyecto Socioproductivo de la unidad educativa (gestión en curso).';
COMMENT ON COLUMN public.users.psp_objetivo IS
  'Objetivo del PSP. En multigrado el núcleo común del PDC suele derivarse de él.';
