-- Un solo modelo de cobro: CRÉDITOS.
--
-- POR QUÉ: convivían dos formas de cobrar y una apagaba a la otra. Es ilimitado
-- quien sea admin o tenga `plan <> 'free'` sin vencer, y a un ilimitado no se le
-- descuenta ningún crédito. Así que a los maestros que compraron su paquete y
-- además recibieron plan Pro no se les cobraba nada: 12 cuentas con 271 créditos
-- congelados que no se iban a gastar nunca.
--
-- El panel invitaba al error: al aprobar un comprobante decía «Activar Pro por N
-- mes(es)» cuando lo que hacía era asentar los créditos.

-- ── 1. Un tipo de movimiento para la venta directa ──────────────────────────
-- El admin cobra en persona o por WhatsApp y acredita el paquete a mano. Es una
-- VENTA, no una cortesía: separarla de `recarga_manual` es lo que permite cuadrar
-- después cuánto se vendió fuera de la plataforma.
ALTER TABLE public.creditos_movimientos
  DROP CONSTRAINT IF EXISTS creditos_movimientos_tipo_check;

ALTER TABLE public.creditos_movimientos
  ADD CONSTRAINT creditos_movimientos_tipo_check
  CHECK (tipo = ANY (ARRAY[
    'recarga_manual', 'aprobacion_comprobante', 'anulacion_comprobante',
    'reverso', 'ajuste', 'venta_directa'
  ]));

-- ── 2. Marca de quienes fueron Pro ──────────────────────────────────────────
-- Para agradecerles dentro de la app una sola vez. No es un permiso: sólo dice
-- «a esta persona hay que explicarle el cambio».
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS gracias_fundador_at timestamptz;

COMMENT ON COLUMN public.users.gracias_fundador_at IS
  'Fecha en que dejó de ser Pro ilimitado. Dispara el aviso de agradecimiento en la app.';

-- ── 3. Se acaba el ilimitado, sin que nadie pierda lo que compró ────────────
-- Los créditos NO se tocan: cada uno se queda con lo que pagó, intacto, y a
-- partir de ahora sí se le descuenta al usar la app.
--
-- `proteger_rol_plan` congela `plan` para quien no sea admin, y en una migración
-- `is_admin()` es FALSE (no hay auth.uid()): sin desactivar el trigger este
-- UPDATE se ejecutaría sin error y sin efecto. Ya pasó de sorpresa una vez.
ALTER TABLE public.users DISABLE TRIGGER trg_proteger_rol_plan;

UPDATE public.users
   SET gracias_fundador_at = now()
 WHERE plan <> 'free'
   AND COALESCE(rol, '') <> 'admin'
   AND (plan_vence IS NULL OR plan_vence >= current_date);

UPDATE public.users
   SET plan = 'free', plan_vence = NULL
 WHERE plan <> 'free'
   AND COALESCE(rol, '') <> 'admin';

ALTER TABLE public.users ENABLE TRIGGER trg_proteger_rol_plan;

-- ── 4. Venta directa: el paquete que se cobra fuera de la plataforma ────────
CREATE OR REPLACE FUNCTION public.admin_vender_paquetes(
  p_user_id uuid,
  p_paquetes integer,
  p_nota text DEFAULT ''
) RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $$
DECLARE v_saldo integer;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  -- El tope evita el resbalón de teclado en una pantalla de celular.
  IF p_paquetes IS NULL OR p_paquetes < 1 OR p_paquetes > 50 THEN
    RAISE EXCEPTION 'paquetes_invalidos';
  END IF;

  PERFORM public._asentar_credito(
    p_user_id,
    p_paquetes * 20,
    'venta_directa',
    COALESCE(NULLIF(btrim(p_nota), ''), 'Venta directa')
  );

  SELECT creditos INTO v_saldo FROM public.users WHERE id = p_user_id;
  RETURN v_saldo;
END;
$$;

REVOKE ALL ON FUNCTION public.admin_vender_paquetes(uuid, integer, text) FROM public;
GRANT EXECUTE ON FUNCTION public.admin_vender_paquetes(uuid, integer, text) TO authenticated;

-- ── 5. Aprobar un comprobante deja de poder cobrarse dos veces ──────────────
-- El SELECT no bloqueaba la fila: dos clics a la vez —o un doble toque en el
-- celular— podían asentar el crédito dos veces antes de que el primero marcara
-- el comprobante como aprobado. `FOR UPDATE` serializa a los dos.
CREATE OR REPLACE FUNCTION public.admin_aprobar_comprobante(p_comprobante_id uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $$
DECLARE v_user uuid; v_paquetes smallint;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;

  -- `meses` es el nombre histórico de la columna: hoy son PAQUETES de 20
  -- créditos. La pantalla del maestro ya lo dice así.
  SELECT user_id, meses INTO v_user, v_paquetes
    FROM comprobantes_pago
   WHERE id = p_comprobante_id AND estado = 'pendiente'
     FOR UPDATE;

  IF v_user IS NULL THEN RAISE EXCEPTION 'Comprobante no encontrado o ya revisado'; END IF;

  PERFORM public._asentar_credito(
    v_user, GREATEST(COALESCE(v_paquetes, 1), 1) * 20,
    'aprobacion_comprobante', 'Aprobacion del comprobante', p_comprobante_id
  );

  UPDATE comprobantes_pago
     SET estado = 'aprobado', revisado_por = auth.uid(), revisado_at = now()
   WHERE id = p_comprobante_id;
END;
$$;
