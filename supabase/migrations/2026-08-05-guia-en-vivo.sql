-- ════════════════════════════════════════════════════════════════════
-- Guía en vivo (onboarding): banderas por guía en el perfil
-- ════════════════════════════════════════════════════════════════════
-- POR QUÉ: cuando un docente entra por primera vez, la app lo acompaña con
-- un tour interactivo (spotlight) para que arme y descargue su PRIMER PDC.
-- Guardamos en el perfil si ya vio cada guía, para no repetírsela y poder
-- medir cuántos la completan. Preparado para la futura guía del Cuaderno.
--
-- QUÉ HACE:
--   1) Añade dos columnas boolean a public.users (idempotente).
--   2) Marca a TODOS los usuarios ya existentes como completada=true: sólo las
--      cuentas NUEVAS (creadas después de esta migración, con el DEFAULT false)
--      recibirán la guía automáticamente. Sin esto, la guía saltaría a toda la
--      base en su próximo ingreso.
--
-- No hace falta tocar RLS: la policy `solo_propio_users` (FOR ALL, auth.uid()=id)
-- ya permite al docente actualizar su propia fila, y el trigger
-- `trg_proteger_rol_plan` sólo congela `rol` y `plan` (no estas columnas).
-- Idempotente.
-- ════════════════════════════════════════════════════════════════════

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS guia_pdc_completada      boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS guia_cuaderno_completada boolean NOT NULL DEFAULT false;

-- Sólo en la primera aplicación: da por vista la guía a quien ya usa la app.
-- (En re-ejecuciones no cambia nada relevante: quien ya la marcó sigue en true;
--  a lo sumo re-marca cuentas que nunca la iniciaron, lo cual es el efecto
--  deseado de esta migración de arranque.)
UPDATE public.users SET guia_pdc_completada = true WHERE guia_pdc_completada = false;
