-- ════════════════════════════════════════════════════════════════════
-- Perú (prueba): acceso pagado por Hotmart + 3 sesiones gratis.
-- 2026-12-28 · pieza 6 del plan «PDCFaster en Perú».
--
-- ⚠ NO APLICADA. Necesita el «sí» del dueño que nombre este cambio.
-- Orden: primero el frontend (PERU con COBRO_ACTIVO = false no la usa), después
-- esta migración, después la Edge Function hotmart-webhook.
--
-- POR QUÉ por correo y no por user_id: el docente puede pagar en Hotmart antes
-- de tener cuenta en pdcfaster. El acceso se une a su cuenta cuando entra con
-- ese mismo correo (peru_mi_acceso usa auth.email()).
-- Idempotente.
-- ════════════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.peru_accesos (
  email              text PRIMARY KEY CHECK (email = lower(email)),
  plan               text NOT NULL CHECK (plan IN ('mensual', 'anual')),
  vence              timestamptz NOT NULL,
  estado             text NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo', 'cancelado', 'anulado')),
  ultima_transaccion text,
  actualizado        timestamptz NOT NULL DEFAULT now()
);
ALTER TABLE public.peru_accesos ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS peru_accesos_lee_admin ON public.peru_accesos;
CREATE POLICY peru_accesos_lee_admin ON public.peru_accesos
  FOR SELECT TO authenticated USING (public.is_admin());
-- Sin políticas de escritura: sólo la Edge Function (service role) escribe.

-- Todo lo que manda Hotmart, para revisar y para no procesar dos veces un reenvío.
CREATE TABLE IF NOT EXISTS public.peru_eventos_hotmart (
  id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  transaccion text,
  evento      text NOT NULL,
  email       text,
  producto_id text,
  cuerpo      jsonb,
  recibido    timestamptz NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX IF NOT EXISTS peru_eventos_hotmart_unico
  ON public.peru_eventos_hotmart (transaccion, evento) WHERE transaccion IS NOT NULL;
ALTER TABLE public.peru_eventos_hotmart ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS peru_eventos_lee_admin ON public.peru_eventos_hotmart;
CREATE POLICY peru_eventos_lee_admin ON public.peru_eventos_hotmart
  FOR SELECT TO authenticated USING (public.is_admin());

-- Sesiones gratis usadas por cada cuenta (3 sin pagar).
CREATE TABLE IF NOT EXISTS public.peru_sesiones_gratis (
  user_id uuid PRIMARY KEY REFERENCES public.users(id) ON DELETE CASCADE,
  usadas  int NOT NULL DEFAULT 0 CHECK (usadas >= 0)
);
ALTER TABLE public.peru_sesiones_gratis ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS peru_gratis_lee_propio ON public.peru_sesiones_gratis;
CREATE POLICY peru_gratis_lee_propio ON public.peru_sesiones_gratis
  FOR SELECT TO authenticated USING (user_id = auth.uid() OR public.is_admin());

-- ¿Puede descargar otra sesión? Con acceso vigente, siempre; si no, gasta una
-- de las 3 gratis. Devuelve lo que la pantalla necesita para explicarlo.
CREATE OR REPLACE FUNCTION public.peru_usar_sesion()
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  acceso public.peru_accesos;
  usadas int;
  gratis constant int := 3;
BEGIN
  IF auth.uid() IS NULL THEN
    RETURN jsonb_build_object('permitido', false, 'motivo', 'sin_sesion');
  END IF;
  SELECT * INTO acceso FROM public.peru_accesos
   WHERE email = lower(auth.email()) AND vence > now() AND estado <> 'anulado';
  IF FOUND THEN
    RETURN jsonb_build_object('permitido', true, 'plan', acceso.plan, 'vence', acceso.vence);
  END IF;
  INSERT INTO public.peru_sesiones_gratis (user_id, usadas) VALUES (auth.uid(), 0)
    ON CONFLICT (user_id) DO NOTHING;
  UPDATE public.peru_sesiones_gratis SET usadas = usadas + 1
   WHERE user_id = auth.uid() AND usadas < gratis
   RETURNING peru_sesiones_gratis.usadas INTO usadas;
  IF NOT FOUND THEN
    RETURN jsonb_build_object('permitido', false, 'motivo', 'sin_gratis', 'gratis_restantes', 0);
  END IF;
  RETURN jsonb_build_object('permitido', true, 'gratis_restantes', gratis - usadas);
END;
$$;
REVOKE ALL ON FUNCTION public.peru_usar_sesion() FROM public, anon;
GRANT EXECUTE ON FUNCTION public.peru_usar_sesion() TO authenticated;
