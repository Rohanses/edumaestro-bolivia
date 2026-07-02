-- ════════════════════════════════════════════════════════════════════
-- Modelo de CRÉDITOS (2026-07-02) — saldo sin caducidad
-- ════════════════════════════════════════════════════════════════════
-- Decisiones (usuario, 2026-07-02):
--   · 1 PDC nuevo guardado/descargado = 1 crédito. Los DERIVADOS de ese PDC
--     (re-descarga, evaluaciones, actividades, cuadernillo, WhatsApp) son
--     gratis: no insertan en `pdcs`, así que no tocan este gate.
--   · Saldo SIN caducidad (tipo recarga): paquete de 20 créditos = Bs. 25.
--   · Bienvenida: 2 créditos al registrarse (DEFAULT de la columna).
--   · Legado: un plan Pro/Institucional VIGENTE sigue ILIMITADO hasta vencer
--     (respeto a quienes ya pagaron); al vencer pasa al modelo de créditos.
--   · Recarga: aprobar un comprobante suma 20 créditos por paquete (el campo
--     `meses` de comprobantes_pago pasa a significar "paquetes").
-- Seguridad:
--   · proteger_rol_plan congela también `creditos` para no-admins; el descuento
--     legítimo del trigger se autoriza con la señal de sesión app.gasto_credito.
-- Idempotente. Aplicar en el SQL Editor de Supabase (o scripts/ejecutar-sql-archivo.ps1).
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Saldo de créditos (DEFAULT 2 = bienvenida; el ADD COLUMN también deja
--       en 2 a las cuentas existentes, que hoy están bloqueadas → pueden probar) ──
ALTER TABLE public.users ADD COLUMN IF NOT EXISTS creditos integer NOT NULL DEFAULT 2;

-- ── 2. Congelar `creditos` para no-admins (anti auto-regalo) ─────────
-- La policy solo_propio_users permite UPDATE de la propia fila: sin esto un
-- docente podría ponerse créditos. El trigger del gate descuenta con la señal.
CREATE OR REPLACE FUNCTION public.proteger_rol_plan()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NOT public.is_admin() THEN
    NEW.rol        := OLD.rol;
    NEW.plan       := OLD.plan;
    NEW.plan_vence := OLD.plan_vence;
    IF COALESCE(current_setting('app.gasto_credito', true), '') <> '1' THEN
      NEW.creditos := OLD.creditos;
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

-- ── 3. Gate por créditos (redefine el BEFORE INSERT de `pdcs`) ───────
--   · admin o plan vigente (legado) → ilimitado, no descuenta.
--   · sin saldo → RAISE 'sin_creditos' (el frontend redirige a /suscripcion).
--   · con saldo → descuenta 1 de forma atómica (FOR UPDATE evita carreras).
CREATE OR REPLACE FUNCTION public.limitar_pdc_free()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  u          public.users%ROWTYPE;
  mes_actual text := to_char(now(), 'YYYY-MM');
  ilimitado  boolean;
BEGIN
  SELECT * INTO u FROM public.users WHERE id = NEW.user_id FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'perfil_no_encontrado';
  END IF;

  ilimitado := COALESCE(u.rol, '') = 'admin'
            OR (u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date));

  IF NOT ilimitado AND COALESCE(u.creditos, 0) < 1 THEN
    RAISE EXCEPTION 'sin_creditos';
  END IF;

  PERFORM set_config('app.gasto_credito', '1', true);
  UPDATE public.users
     SET creditos     = CASE WHEN ilimitado THEN creditos ELSE creditos - 1 END,
         pdcs_mes     = CASE WHEN mes_contador = mes_actual THEN pdcs_mes + 1 ELSE 1 END,
         mes_contador = mes_actual
   WHERE id = NEW.user_id;
  PERFORM set_config('app.gasto_credito', '', true);

  RETURN NEW;
END;
$$;

-- (El trigger trg_limitar_pdc_free ya existe sobre pdcs; basta redefinir la función.)

-- ── 4. Aprobar comprobante = SUMAR créditos (20 por paquete) ─────────
-- Antes extendía plan_vence; ahora recarga saldo. `meses` = paquetes pagados.
CREATE OR REPLACE FUNCTION public.admin_aprobar_comprobante(p_comprobante_id uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_user  uuid;
  v_meses smallint;
BEGIN
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'No autorizado';
  END IF;

  SELECT user_id, meses INTO v_user, v_meses
  FROM comprobantes_pago
  WHERE id = p_comprobante_id AND estado = 'pendiente';

  IF v_user IS NULL THEN
    RAISE EXCEPTION 'Comprobante no encontrado o ya revisado';
  END IF;

  UPDATE users
     SET creditos = COALESCE(creditos, 0) + (GREATEST(COALESCE(v_meses, 1), 1) * 20)
   WHERE id = v_user;

  UPDATE comprobantes_pago
     SET estado = 'aprobado', revisado_por = auth.uid(), revisado_at = now()
   WHERE id = p_comprobante_id;
END;
$$;
GRANT EXECUTE ON FUNCTION public.admin_aprobar_comprobante(uuid) TO authenticated;
