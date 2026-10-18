-- El anticipo de créditos tampoco se da a quien ya tuvo un comprobante rechazado
--
-- POR QUÉ (revisión 18-10-2026). Al rechazar, `admin_rechazar_comprobante`
-- retira el anticipo, pero `_asentar_credito` no baja el saldo de 0: si el
-- maestro ya gastó los ⚡20, no se le quita nada. Como el anticipo sólo se
-- negaba a quien tenía un comprobante pendiente o ANULADO, bastaba subir otra
-- foto cualquiera tras el rechazo para recibir ⚡20 otra vez, sin límite.
-- Hoy no hay ningún comprobante rechazado en la base, así que no se usó.
--
-- A quien paga de verdad y le rechazaron una foto borrosa no le cambia el
-- precio: sus créditos entran completos cuando el admin aprueba
-- (`admin_aprobar_comprobante` acredita lo no adelantado).

CREATE OR REPLACE FUNCTION public.anticipar_creditos_comprobante()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_creditos integer; v_pendientes integer; v_cerrados_mal integer;
BEGIN
  IF NEW.estado <> 'pendiente' THEN RETURN NEW; END IF;

  SELECT count(*) FILTER (WHERE estado = 'pendiente'),
         count(*) FILTER (WHERE estado IN ('anulado', 'rechazado'))
    INTO v_pendientes, v_cerrados_mal
    FROM public.comprobantes_pago
   WHERE user_id = NEW.user_id AND id <> NEW.id;

  -- Uno vivo por persona, y nunca a quien ya tuvo uno anulado o rechazado.
  IF v_pendientes > 0 OR v_cerrados_mal > 0 THEN RETURN NEW; END IF;

  v_creditos := LEAST(
    GREATEST(COALESCE(NEW.creditos, GREATEST(COALESCE(NEW.meses, 1), 1) * 20), 0), 20);
  IF v_creditos <= 0 THEN RETURN NEW; END IF;

  -- `proteger_rol_plan` CONGELA `creditos` en cualquier UPDATE que no venga de
  -- un admin; esta ventana vale sólo para esta transacción.
  PERFORM set_config('app.gasto_credito', '1', true);
  PERFORM public._asentar_credito(
    NEW.user_id, v_creditos, 'anticipo_comprobante',
    'Creditos adelantados al subir el comprobante, a confirmar', NEW.id);
  PERFORM set_config('app.gasto_credito', '', true);
  RETURN NEW;
END; $function$;
