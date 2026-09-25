-- Tope al adelanto de créditos por comprobante, y a la cantidad comprada
--
-- POR QUÉ (auditoría 25-09-2026). Desde el 31-08 los créditos entran al subir
-- el comprobante, antes de que el admin lo vea. El adelanto tenía topes (uno
-- por cuenta, nunca a quien tuvo un anulado, máximo 60) pero crear una cuenta
-- es gratis: con una foto cualquiera, cada cuenta nueva sacaba hasta 60.
-- No hubo abuso todavía (ningún comprobante anulado), y 19 de los 20 que
-- compraron eligieron paquetes de 10 o 20 créditos. Con el tope en 20 al que
-- paga de verdad no le cambia nada; sólo el paquete de 50 recibe 20 al instante
-- y los otros 30 al aprobarse (`admin_aprobar_comprobante` ya acredita el resto
-- no adelantado).
--
-- `meses` (la cantidad de paquetes) llega del navegador y no tenía techo: el
-- monto y los créditos crecían con él. La app manda siempre 1; se acota a 5.

CREATE OR REPLACE FUNCTION public.fijar_importe_comprobante()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_cant integer; v_paq record; v_precio numeric;
BEGIN
  v_cant := LEAST(GREATEST(COALESCE(NEW.meses, 1), 1), 5);
  NEW.meses := v_cant;

  IF NEW.paquete_clave IS NOT NULL THEN
    SELECT * INTO v_paq FROM public.cat_paquetes
     WHERE clave = NEW.paquete_clave AND activo;
    -- Un paquete retirado del catálogo no se puede seguir comprando: si no,
    -- una pestaña abierta desde ayer cobraría el precio de ayer.
    IF NOT FOUND THEN RAISE EXCEPTION 'paquete_no_disponible'; END IF;
    NEW.creditos := v_paq.creditos * v_cant;
    NEW.monto    := v_paq.precio   * v_cant;
  ELSE
    -- Sin paquete: el trato de siempre (20 créditos al precio de `app_config`).
    SELECT NULLIF(valor, '')::numeric INTO v_precio
      FROM public.app_config WHERE clave = 'pro_precio_mes';
    NEW.creditos := v_cant * 20;
    NEW.monto    := COALESCE(v_precio, 25) * v_cant;
  END IF;
  RETURN NEW;
END; $function$;

CREATE OR REPLACE FUNCTION public.anticipar_creditos_comprobante()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_creditos integer; v_pendientes integer; v_anulados integer;
BEGIN
  IF NEW.estado <> 'pendiente' THEN RETURN NEW; END IF;

  SELECT count(*) FILTER (WHERE estado = 'pendiente'),
         count(*) FILTER (WHERE estado = 'anulado')
    INTO v_pendientes, v_anulados
    FROM public.comprobantes_pago
   WHERE user_id = NEW.user_id AND id <> NEW.id;

  -- Uno vivo por persona, y nunca a quien ya tuvo uno anulado.
  IF v_pendientes > 0 OR v_anulados > 0 THEN RETURN NEW; END IF;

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
