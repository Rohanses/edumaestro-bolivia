-- ─────────────────────────────────────────────────────────────────────────────
-- Nivel "Modular" en pdcs (Modalidad de Atención Modular Multigrado, Secundaria)
--
-- La modalidad modular multigrado (Diplomado 2017, Módulos 1-4) es un PDC
-- estructuralmente distinto: un maestro por CAMPO de saberes atiende varios
-- años de escolaridad a la vez (aula multigrado) rotando entre comunidades por
-- bimestres ("rotes", 4 por gestión). Se guarda en la misma tabla `pdcs` con:
--   nivel      = 'Modular'
--   area       = campo de saberes (p. ej. 'Cosmos y Pensamiento')
--   grado      = años unidos, p. ej. '1°, 2°, 4°'
--   trimestre  = trimestre del catálogo deducido de las fechas del rote
--   num_pdc    = N° de PDC dentro del rote (el CHECK 1-9 ya lo permite)
--   pdc_areas  = payload completo del editor modular (jsonb, clave `modular`)
-- Idempotente: re-ejecutar es seguro.
-- ─────────────────────────────────────────────────────────────────────────────

ALTER TABLE public.pdcs DROP CONSTRAINT IF EXISTS pdcs_nivel_check;
ALTER TABLE public.pdcs
  ADD CONSTRAINT pdcs_nivel_check
  CHECK (nivel IN ('Inicial', 'Primaria', 'Secundaria', 'Modular'));
