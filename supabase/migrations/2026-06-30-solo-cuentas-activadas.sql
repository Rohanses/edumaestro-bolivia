-- ════════════════════════════════════════════════════════════════════
-- Modelo de acceso: SOLO cuentas activadas por el administrador
-- ════════════════════════════════════════════════════════════════════
-- Cambio de modelo (2026-06-30): se elimina el freemium self-service (3/mes +
-- pago con QR). Ahora una cuenta puede generar PDC SOLO si el administrador la
-- activó (plan de pago vigente: Pro/Institucional no vencido). Una cuenta 'free'
-- o vencida queda BLOQUEADA.
--
-- Se redefine el trigger BEFORE INSERT sobre `pdcs` (antes limitaba a 3):
--   • plan efectivo 'free' (no activada / vencida) → RAISE 'cuenta_no_activada'.
--   • activada → permite; incrementa users.pdcs_mes solo como métrica.
-- La activación se hace desde el panel (Usuarios → plan pro + meses), que ya usa
-- actualizarPlanUsuario / RLS + trigger proteger_rol_plan. Idempotente.
-- ════════════════════════════════════════════════════════════════════

CREATE OR REPLACE FUNCTION public.limitar_pdc_free()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  u             public.users%ROWTYPE;
  mes_actual    text := to_char(now(), 'YYYY-MM');
  plan_efectivo text;
BEGIN
  SELECT * INTO u FROM public.users WHERE id = NEW.user_id FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'perfil_no_encontrado';
  END IF;

  plan_efectivo := CASE
    WHEN u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date)
      THEN u.plan
    ELSE 'free'
  END;

  -- Solo cuentas activadas (plan de pago vigente) pueden generar PDC. El admin
  -- siempre tiene acceso, aunque su plan sea free (para no bloquearse a sí mismo).
  IF plan_efectivo = 'free' AND COALESCE(u.rol, '') <> 'admin' THEN
    RAISE EXCEPTION 'cuenta_no_activada';
  END IF;

  -- Métrica: PDC del mes (sin límite para cuentas activadas).
  UPDATE public.users
     SET pdcs_mes     = CASE WHEN mes_contador = mes_actual THEN pdcs_mes + 1 ELSE 1 END,
         mes_contador = mes_actual
   WHERE id = NEW.user_id;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_limitar_pdc_free ON public.pdcs;
CREATE TRIGGER trg_limitar_pdc_free
  BEFORE INSERT ON public.pdcs
  FOR EACH ROW EXECUTE FUNCTION public.limitar_pdc_free();
