-- Aprobar un comprobante con el paquete que el maestro PAGÓ, no con el que eligió,
-- y que rechazar devuelva el anticipo.
--
-- POR QUÉ. Al subir el comprobante se adelantan hasta 20 créditos (trigger
-- `anticipar_creditos_comprobante`). Tres huecos salieron en la revisión del
-- 2026-10-07:
--   1. Hay quien elige el paquete de 20 (Bs 25) y paga el de 10 (Bs 15). El panel
--      sólo podía aprobar lo elegido: o se le regalaban 10 créditos o se le
--      rechazaba un pago real.
--   2. Rechazar era un UPDATE directo desde el navegador: el anticipo quedaba en la
--      cuenta. Un comprobante falso se llevaba sus créditos igual.
--   3. La aprobación no decía cuánto sumaba. El panel anunciaba «se acreditarán 20»
--      aunque 20 ya se habían adelantado y la base no sumaba nada: parecía que se
--      daban dos veces.
--
-- Al corregir a un paquete MENOR se asienta sólo la diferencia (negativa). Revertir
-- el anticipo entero y volver a acreditar dejaría el saldo mal si el maestro ya
-- gastó parte, porque el saldo no baja de 0.

DROP FUNCTION IF EXISTS public.admin_aprobar_comprobante(uuid);

CREATE OR REPLACE FUNCTION public.admin_aprobar_comprobante(
  p_comprobante_id uuid,
  p_paquete_clave text DEFAULT NULL
)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE
  v_user uuid; v_total integer; v_meses integer; v_clave text;
  v_anticipado integer; v_paq record;
  v_acreditado integer := 0;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT user_id, COALESCE(creditos, GREATEST(COALESCE(meses, 1), 1) * 20),
         GREATEST(COALESCE(meses, 1), 1), paquete_clave
    INTO v_user, v_total, v_meses, v_clave
    FROM comprobantes_pago
   WHERE id = p_comprobante_id AND estado = 'pendiente' FOR UPDATE;
  IF v_user IS NULL THEN RAISE EXCEPTION 'Comprobante no encontrado o ya revisado'; END IF;

  -- El paquete que de verdad pagó. Se acepta uno apagado: el maestro pudo
  -- pagarlo antes de que se retirara.
  IF p_paquete_clave IS NOT NULL AND p_paquete_clave IS DISTINCT FROM v_clave THEN
    SELECT * INTO v_paq FROM cat_paquetes WHERE clave = p_paquete_clave;
    IF NOT FOUND THEN RAISE EXCEPTION 'paquete_no_disponible'; END IF;
    v_total := v_paq.creditos * v_meses;
    UPDATE comprobantes_pago
       SET paquete_clave = v_paq.clave, creditos = v_total, monto = v_paq.precio * v_meses,
           nota = btrim(COALESCE(nota, '') || ' [Elegido: ' || COALESCE(v_clave, 'sin paquete')
                  || '; aprobado como ' || v_paq.clave || ' según el pago]')
     WHERE id = p_comprobante_id;
  END IF;

  SELECT COALESCE(sum(cantidad), 0) INTO v_anticipado
    FROM creditos_movimientos
   WHERE comprobante_id = p_comprobante_id AND tipo = 'anticipo_comprobante'
     AND revertido_por IS NULL;

  IF v_anticipado > v_total THEN
    -- Se adelantó más de lo pagado: se descuenta la diferencia, de una vez. Como
    -- es una `aprobacion_comprobante`, «Deshacer aprobación» la revierte junto
    -- con el anticipo y el saldo vuelve a cuadrar.
    PERFORM public._asentar_credito(v_user, v_total - v_anticipado, 'aprobacion_comprobante',
      'Aprobacion del comprobante: pagó un paquete menor que el elegido, se descuenta lo adelantado de más',
      p_comprobante_id);
    v_acreditado := v_total - v_anticipado;
  ELSIF v_total > v_anticipado THEN
    PERFORM public._asentar_credito(v_user, v_total - v_anticipado, 'aprobacion_comprobante',
      CASE WHEN v_anticipado > 0
           THEN 'Aprobacion del comprobante (resto no adelantado)'
           ELSE 'Aprobacion del comprobante' END,
      p_comprobante_id);
    v_acreditado := v_total - v_anticipado;
  END IF;

  UPDATE comprobantes_pago SET estado = 'aprobado', revisado_por = auth.uid(), revisado_at = now()
   WHERE id = p_comprobante_id;

  RETURN jsonb_build_object('total', v_total, 'anticipado', v_anticipado, 'acreditado', v_acreditado);
END; $function$;

REVOKE ALL ON FUNCTION public.admin_aprobar_comprobante(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_aprobar_comprobante(uuid, text) TO authenticated;

-- Rechazar devuelve lo adelantado. Antes era un UPDATE desde el navegador.
CREATE OR REPLACE FUNCTION public.admin_rechazar_comprobante(p_comprobante_id uuid, p_motivo text DEFAULT '')
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE v_estado text; v_mov record; v_nuevo uuid; v_quitado integer := 0;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT estado INTO v_estado FROM comprobantes_pago WHERE id = p_comprobante_id FOR UPDATE;
  IF v_estado IS NULL THEN RAISE EXCEPTION 'comprobante_no_encontrado'; END IF;
  IF v_estado <> 'pendiente' THEN RAISE EXCEPTION 'Comprobante no encontrado o ya revisado'; END IF;
  FOR v_mov IN SELECT * FROM creditos_movimientos
     WHERE comprobante_id = p_comprobante_id AND tipo = 'anticipo_comprobante'
       AND revertido_por IS NULL
  LOOP
    v_nuevo := public._asentar_credito(v_mov.user_id, -v_mov.cantidad, 'anulacion_comprobante',
      'Comprobante rechazado: se retira el anticipo', p_comprobante_id, v_mov.id);
    UPDATE creditos_movimientos SET revertido_por = v_nuevo WHERE id = v_mov.id;
    v_quitado := v_quitado + v_mov.cantidad;
  END LOOP;
  UPDATE comprobantes_pago
     SET estado = 'rechazado', motivo_rechazo = COALESCE(p_motivo, ''),
         revisado_por = auth.uid(), revisado_at = now()
   WHERE id = p_comprobante_id;
  RETURN v_quitado;
END; $function$;

REVOKE ALL ON FUNCTION public.admin_rechazar_comprobante(uuid, text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_rechazar_comprobante(uuid, text) TO authenticated;

-- «Deshacer aprobación» revierte primero los movimientos NEGATIVOS (el descuento
-- de un paquete corregido) y después los positivos. Al revés, el anticipo se
-- revertía antes, el saldo chocaba con 0 (`_asentar_credito` no baja de ahí) y
-- el maestro se quedaba con créditos de más: 2 → 22 → 12 → 10 en vez de 2.
CREATE OR REPLACE FUNCTION public.admin_anular_comprobante(p_comprobante_id uuid, p_motivo text DEFAULT ''::text)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE v_estado text; v_user uuid; v_mov record; v_nuevo uuid;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT estado, user_id INTO v_estado, v_user FROM comprobantes_pago WHERE id=p_comprobante_id FOR UPDATE;
  IF v_estado IS NULL THEN RAISE EXCEPTION 'comprobante_no_encontrado'; END IF;
  IF v_estado = 'anulado' THEN RAISE EXCEPTION 'comprobante_ya_anulado'; END IF;
  FOR v_mov IN SELECT * FROM public.creditos_movimientos
     WHERE comprobante_id = p_comprobante_id
       AND tipo IN ('aprobacion_comprobante','anticipo_comprobante')
       AND revertido_por IS NULL
     ORDER BY cantidad ASC, created_at
  LOOP
    v_nuevo := public._asentar_credito(v_mov.user_id, -v_mov.cantidad, 'anulacion_comprobante',
      COALESCE(NULLIF(p_motivo,''),'Aprobacion dejada sin efecto'), p_comprobante_id, v_mov.id);
    UPDATE public.creditos_movimientos SET revertido_por = v_nuevo WHERE id = v_mov.id;
  END LOOP;
  UPDATE comprobantes_pago SET estado='anulado',
      motivo_rechazo=COALESCE(NULLIF(p_motivo,''),'Atendido fuera de la plataforma'),
      revisado_por=auth.uid(), revisado_at=now()
   WHERE id=p_comprobante_id;
END; $function$;
