-- Pase familia con CRÉDITOS (dueño, 06-11-2026). Reemplaza el pago por QR con
-- comprobante de cada hijo (2026-10-31-pase-familia.sql): ahora el padre
-- recarga créditos con el mismo QR de los maestros y paga el pase de cada hijo
-- con su saldo. 5 créditos la semana (7 días), 10 créditos el mes (30 días).
--
-- LOS PRECIOS VIVEN EN DOS LUGARES que deben coincidir: aquí
-- (`pase_familia_creditos`) y `PLANES_PASE` en src/lib/paseFamilia.js. Un test
-- los compara.
--
-- Lo de antes queda: `familia_pagos` guarda los pagos por QR ya hechos y el
-- admin los puede seguir revisando. Las cuentas de padres reciben 5 créditos
-- de regalo (4 de bienvenida + 1, sección 4): justo 1 semana de pase.
--
-- Idempotente. Orden de despliegue: PRIMERO esta migración, después el
-- frontend (la pantalla nueva llama a `pagar_pase_con_creditos`).

-- ── 1. Un tipo más en el libro de créditos ──────────────────────────────────
-- El CHECK de `creditos_movimientos.tipo` se amplía leyendo el que está en la
-- base (no se reescribe a mano: así no se pierde ningún tipo agregado después).
DO $$
DECLARE def text;
BEGIN
  SELECT pg_get_constraintdef(oid) INTO def
    FROM pg_constraint
   WHERE conname = 'creditos_movimientos_tipo_check'
     AND conrelid = 'public.creditos_movimientos'::regclass;
  IF def IS NULL THEN RAISE EXCEPTION 'No encuentro creditos_movimientos_tipo_check'; END IF;
  IF position('consumo_pase' IN def) > 0 THEN RETURN; END IF;
  IF position('''consumo_cuaderno''::text' IN def) = 0 THEN
    RAISE EXCEPTION 'CHECK inesperado: %', def;
  END IF;
  EXECUTE 'ALTER TABLE public.creditos_movimientos DROP CONSTRAINT creditos_movimientos_tipo_check';
  EXECUTE 'ALTER TABLE public.creditos_movimientos ADD CONSTRAINT creditos_movimientos_tipo_check '
       || replace(def, '''consumo_cuaderno''::text',
                       '''consumo_cuaderno''::text, ''consumo_pase''::text');
END $$;

-- ── 2. Cuánto cuesta cada pase ──────────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.pase_familia_creditos(p_plan text)
RETURNS integer LANGUAGE sql IMMUTABLE SET search_path TO 'public'
AS $$ SELECT CASE p_plan WHEN 'semana' THEN 5 WHEN 'mes' THEN 10 END $$;

-- ── 3. Pagar el pase de un hijo con el saldo ────────────────────────────────
-- Descuenta los créditos y suma los días en la misma transacción: o pasan las
-- dos cosas o ninguna. El administrador no paga (igual que en los PDC).
CREATE OR REPLACE FUNCTION public.pagar_pase_con_creditos(p_hijo uuid, p_plan text)
RETURNS json LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE
  u public.users%ROWTYPE;
  h public.familia_hijos%ROWTYPE;
  v_costo integer := public.pase_familia_creditos(p_plan);
  v_dias integer := public.pase_familia_dias(p_plan);
  v_cobrado integer := 0;
BEGIN
  IF v_costo IS NULL OR v_dias IS NULL THEN RAISE EXCEPTION 'plan_invalido'; END IF;

  SELECT * INTO u FROM public.users WHERE id = auth.uid() FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'perfil_no_encontrado'; END IF;

  SELECT * INTO h FROM public.familia_hijos WHERE id = p_hijo AND padre_id = auth.uid();
  IF NOT FOUND THEN RAISE EXCEPTION 'hijo_no_encontrado'; END IF;

  IF COALESCE(u.rol, '') <> 'admin' THEN
    IF COALESCE(u.creditos, 0) < v_costo THEN RAISE EXCEPTION 'sin_creditos'; END IF;
    PERFORM set_config('app.gasto_credito', '1', true);
    PERFORM public._asentar_credito(
      auth.uid(), -v_costo, 'consumo_pase',
      'Pase familia · ' || COALESCE(NULLIF(btrim(h.apodo), ''), 'hijo') || ' · '
        || CASE p_plan WHEN 'semana' THEN '1 semana' ELSE '1 mes' END);
    PERFORM set_config('app.gasto_credito', '', true);
    v_cobrado := v_costo;
  END IF;

  PERFORM public._mover_pase_hijo(p_hijo, v_dias);

  RETURN json_build_object(
    'cobrado', v_cobrado,
    'creditos', (SELECT creditos FROM public.users WHERE id = auth.uid()),
    'pase_hasta', (SELECT pase_hasta FROM public.familia_hijos WHERE id = p_hijo));
END; $$;

REVOKE ALL ON FUNCTION public.pagar_pase_con_creditos(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.pagar_pase_con_creditos(uuid, text) TO authenticated;

-- ── 4. Regalo de 5 créditos para las cuentas de padres (dueño, 06-11-2026) ──
-- Toda cuenta nueva recibe 4 de bienvenida (handle_new_user). Cuando la cuenta
-- se marca como de familia, se le suma 1 más: 5 en total = 1 semana de pase.
-- Los maestros siguen con 4. Sólo a quien SÍ recibió la bienvenida (un correo
-- que ya la usó no la recibe de nuevo) y una sola vez por cuenta.
CREATE OR REPLACE FUNCTION public.marcar_cuenta_familia()
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid uuid := auth.uid();
BEGIN
  IF v_uid IS NULL THEN
    RETURN false;
  END IF;
  UPDATE public.users u
     SET tipo_cuenta = 'familia'
   WHERE u.id = v_uid
     AND u.created_at > now() - interval '1 day'
     AND NOT EXISTS (SELECT 1 FROM public.pdcs p WHERE p.user_id = v_uid);
  IF NOT FOUND THEN
    RETURN false;
  END IF;

  IF EXISTS (SELECT 1 FROM public.creditos_movimientos m
              WHERE m.user_id = v_uid AND m.tipo = 'apertura' AND m.cantidad > 0
                AND m.motivo = 'Creditos de bienvenida al registrarse')
     AND NOT EXISTS (SELECT 1 FROM public.creditos_movimientos m
              WHERE m.user_id = v_uid AND m.tipo = 'apertura'
                AND m.motivo = 'Regalo para familias: 1 credito mas') THEN
    PERFORM set_config('app.gasto_credito', '1', true);
    PERFORM public._asentar_credito(v_uid, 1, 'apertura', 'Regalo para familias: 1 credito mas');
    PERFORM set_config('app.gasto_credito', '', true);
  END IF;
  RETURN true;
END;
$$;
REVOKE EXECUTE ON FUNCTION public.marcar_cuenta_familia() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.marcar_cuenta_familia() TO authenticated;
