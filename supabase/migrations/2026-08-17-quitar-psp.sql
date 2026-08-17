-- ════════════════════════════════════════════════════════════════════
-- Quitar el PSP del perfil (2026-08-17)
-- ════════════════════════════════════════════════════════════════════
-- La migración 2026-08-16-nivel-multigrado.sql agregó `users.psp_titulo` y
-- `users.psp_objetivo` para reutilizar el Proyecto Socioproductivo entre los
-- PDC de la gestión. Eso contradice la normativa vigente y el propio análisis
-- del proyecto (docs/analisis-pedagogico.md §1.3):
--
--   Art. 5, RM 0001/2026 — el PDC SUSTITUYE Y UNIFICA la intencionalidad que
--   antes cumplían el Proyecto Socioproductivo (PSP) y el Plan de Convivencia
--   Pacífica y Armónica (PCPA).
--
-- A nivel de unidad educativa, las actividades del PSP pasaron al POA; a nivel
-- de aula, la intencionalidad la absorbe el PDC mismo. Pedir un PSP aparte era
-- pedir un instrumento que esta gestión ya no contempla.
--
-- En multigrado esa intencionalidad la carga el NÚCLEO COMÚN (el problema,
-- experiencia o producto que viven todos los años), que ya está implementado y
-- es obligatorio por `validarMultigrado()`.
--
-- Sin pérdida de datos: al momento de aplicar esto, 0 de 335 cuentas tenían
-- `psp_titulo` cargado. La app nunca llegó a escribir esas columnas.
--
-- Idempotente: re-ejecutar es seguro.
-- ════════════════════════════════════════════════════════════════════

ALTER TABLE public.users DROP COLUMN IF EXISTS psp_titulo;
ALTER TABLE public.users DROP COLUMN IF EXISTS psp_objetivo;
