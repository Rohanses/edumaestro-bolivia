-- ════════════════════════════════════════════════════════════════════
-- Gate freemium REAL: límite de PDC gratis por mes para el plan 'free'.
-- ════════════════════════════════════════════════════════════════════
-- Contexto: el límite vivía SOLO en la Edge Function generar-pdc, que ya no se
-- invoca (el flujo de PDC es 100% por catálogo). Resultado: los usuarios free
-- creaban PDC ilimitados. Este trigger BEFORE INSERT sobre `pdcs` es la fuente
-- de verdad e inviolable desde el cliente:
--   • Cuenta con un contador MONOTÓNICO mensual (users.pdcs_mes / mes_contador)
--     que NO se "refunda" al borrar un PDC (anti-abuso).
--   • Bloquea al 4º PDC del mes de un free con RAISE EXCEPTION 'limite_free'
--     (el frontend detecta ese texto y muestra el paywall).
--   • Plan efectivo: un Pro/Institucional VENCIDO se trata como free.
--   • Un PDC multiárea es UN registro → cuenta como 1.
-- Idempotente. Aplicar en Supabase (SQL Editor o Management API).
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
  usados        integer;
  plan_efectivo text;
BEGIN
  -- Bloquea la fila del usuario para serializar inserciones concurrentes.
  SELECT * INTO u FROM public.users WHERE id = NEW.user_id FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'perfil_no_encontrado';
  END IF;

  -- Plan efectivo: Pro/Institucional con vencimiento pasado vuelve a free.
  plan_efectivo := CASE
    WHEN u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date)
      THEN u.plan
    ELSE 'free'
  END;

  usados := CASE WHEN u.mes_contador = mes_actual THEN u.pdcs_mes ELSE 0 END;

  IF plan_efectivo = 'free' AND usados >= 3 THEN
    RAISE EXCEPTION 'limite_free';
  END IF;

  -- Incrementa el contador del mes (se reinicia al cambiar de mes).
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
