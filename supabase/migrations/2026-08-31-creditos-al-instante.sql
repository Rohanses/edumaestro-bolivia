-- Los créditos se acreditan AL SUBIR el comprobante, no al aprobarlo.
--
-- POR QUÉ. De los 63 maestros que se quedaron sin créditos, UNO solo llegó a
-- subir un comprobante. Y no es por lentitud: las seis aprobaciones hechas
-- hasta hoy tardaron menos de 40 minutos, casi todas minutos. El problema es
-- que el maestro NO SABE que vas a tardar minutos. Paga con su banco, sube la
-- foto, y se queda mirando un «pendiente de revisión» sin plazo. Ese hueco es
-- donde se pierde el impulso de compra.
--
-- Ahora el saldo entra en el momento, y la revisión pasa a ser una confirmación
-- posterior en vez de un peaje. Si el comprobante resulta falso o duplicado, al
-- anularlo se revierte, que es lo que el libro de movimientos ya sabía hacer.
--
-- EL RIESGO ESTÁ ACOTADO A PROPÓSITO, en tres puntos:
--
--   · Sólo se anticipa si el maestro NO tiene ya otro comprobante pendiente.
--     Así nadie puede encadenar comprobantes falsos: como mucho hay uno vivo
--     por persona hasta que lo revises.
--   · Sólo se anticipan hasta 3 paquetes (60 créditos, Bs. 75). Quien declare
--     más recibe el resto al aprobarse. Los nueve comprobantes subidos hasta
--     hoy fueron todos de un paquete, así que a nadie real le afecta.
--   · A quien ya tuvo un comprobante ANULADO no se le anticipa nunca más:
--     vuelve al flujo de revisión previa, sin decírselo con esas palabras.
--
-- El peor caso es perder Bs. 75 con una persona, una sola vez. La conversión
-- que hoy se pierde en ese hueco vale bastante más que eso.

-- ── 0. El libro tiene que admitir el tipo nuevo ─────────────────────────────
-- `creditos_movimientos.tipo` está cerrado por un CHECK, y es bueno que lo esté:
-- obliga a declarar cada clase de movimiento en vez de dejar que aparezcan
-- tipos sueltos por error de escritura. Se le suma el anticipo.
ALTER TABLE public.creditos_movimientos
  DROP CONSTRAINT IF EXISTS creditos_movimientos_tipo_check;
ALTER TABLE public.creditos_movimientos
  ADD CONSTRAINT creditos_movimientos_tipo_check CHECK (tipo = ANY (ARRAY[
    'recarga_manual', 'aprobacion_comprobante', 'anticipo_comprobante',
    'anulacion_comprobante', 'reverso', 'ajuste', 'venta_directa',
    'consumo_pdc', 'consumo_cuaderno', 'apertura']));

-- ── 1. El anticipo no lo firma ningún admin ─────────────────────────────────
-- `_asentar_credito` guarda en `admin_id` quién movió el saldo, y lo deja en
-- NULL para los consumos porque los hace el propio maestro. El anticipo es
-- igual: lo dispara el maestro al subir su comprobante, y anotarlo como si él
-- fuera el administrador que lo aprobó ensuciaría la auditoría.
CREATE OR REPLACE FUNCTION public._asentar_credito(
  p_user_id uuid, p_cantidad integer, p_tipo text, p_motivo text DEFAULT ''::text,
  p_comprobante_id uuid DEFAULT NULL::uuid, p_revierte_a uuid DEFAULT NULL::uuid)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_antes integer; v_despues integer; v_delta integer; v_mov uuid;
BEGIN
  SELECT COALESCE(creditos,0) INTO v_antes FROM public.users WHERE id=p_user_id FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'usuario_no_encontrado'; END IF;
  v_despues := GREATEST(0, v_antes + p_cantidad);
  v_delta := v_despues - v_antes;
  UPDATE public.users SET creditos = v_despues WHERE id = p_user_id;
  INSERT INTO public.creditos_movimientos
    (user_id,cantidad,saldo_resultante,tipo,motivo,comprobante_id,admin_id,revierte_a)
  VALUES (p_user_id,v_delta,v_despues,p_tipo,COALESCE(p_motivo,''),p_comprobante_id,
          CASE WHEN p_tipo LIKE 'consumo\_%' OR p_tipo = 'anticipo_comprobante'
               THEN NULL ELSE auth.uid() END, p_revierte_a)
  RETURNING id INTO v_mov;
  RETURN v_mov;
END; $function$;

-- ── 2. El anticipo, al subir el comprobante ─────────────────────────────────
CREATE OR REPLACE FUNCTION public.anticipar_creditos_comprobante()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_paquetes integer; v_pendientes integer; v_anulados integer;
BEGIN
  IF NEW.estado <> 'pendiente' THEN RETURN NEW; END IF;

  SELECT count(*) FILTER (WHERE estado = 'pendiente'),
         count(*) FILTER (WHERE estado = 'anulado')
    INTO v_pendientes, v_anulados
    FROM public.comprobantes_pago
   WHERE user_id = NEW.user_id AND id <> NEW.id;

  -- Uno vivo por persona, y nunca a quien ya tuvo uno anulado.
  IF v_pendientes > 0 OR v_anulados > 0 THEN RETURN NEW; END IF;

  v_paquetes := LEAST(GREATEST(COALESCE(NEW.meses, 1), 1), 3);

  -- `proteger_rol_plan` CONGELA `creditos` en cualquier UPDATE que no venga de
  -- un admin, y quien sube el comprobante no lo es. Sin abrir esta ventana el
  -- asiento quedaba escrito y el saldo NO subía: un descuadre silencioso, peor
  -- que no acreditar nada. Es la misma llave que usa `gastar_creditos`, y se
  -- cierra enseguida: `set_config(..., true)` sólo vale para esta transacción.
  PERFORM set_config('app.gasto_credito', '1', true);
  PERFORM public._asentar_credito(
    NEW.user_id, v_paquetes * 20, 'anticipo_comprobante',
    'Creditos adelantados al subir el comprobante, a confirmar', NEW.id);
  PERFORM set_config('app.gasto_credito', '', true);
  RETURN NEW;
END; $function$;

DROP TRIGGER IF EXISTS trg_anticipar_creditos ON public.comprobantes_pago;
CREATE TRIGGER trg_anticipar_creditos
  AFTER INSERT ON public.comprobantes_pago
  FOR EACH ROW EXECUTE FUNCTION public.anticipar_creditos_comprobante();

-- ── 3. Aprobar ya no suma dos veces ─────────────────────────────────────────
-- Sólo acredita lo que el anticipo no cubrió: cero en el caso normal, y la
-- diferencia cuando alguien declaró más de tres paquetes o cuando no hubo
-- anticipo (tenía otro pendiente, o un anulado en su historial).
CREATE OR REPLACE FUNCTION public.admin_aprobar_comprobante(p_comprobante_id uuid)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_user uuid; v_paquetes smallint; v_anticipado integer; v_resto integer;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT user_id, meses INTO v_user, v_paquetes FROM comprobantes_pago
   WHERE id = p_comprobante_id AND estado = 'pendiente' FOR UPDATE;
  IF v_user IS NULL THEN RAISE EXCEPTION 'Comprobante no encontrado o ya revisado'; END IF;

  SELECT COALESCE(sum(cantidad), 0) INTO v_anticipado
    FROM public.creditos_movimientos
   WHERE comprobante_id = p_comprobante_id AND tipo = 'anticipo_comprobante'
     AND revertido_por IS NULL;

  v_resto := GREATEST(COALESCE(v_paquetes,1),1) * 20 - v_anticipado;
  IF v_resto > 0 THEN
    PERFORM public._asentar_credito(v_user, v_resto, 'aprobacion_comprobante',
      CASE WHEN v_anticipado > 0
           THEN 'Aprobacion del comprobante (resto no adelantado)'
           ELSE 'Aprobacion del comprobante' END,
      p_comprobante_id);
  END IF;

  UPDATE comprobantes_pago SET estado='aprobado', revisado_por=auth.uid(), revisado_at=now()
   WHERE id = p_comprobante_id;
END; $function$;

-- ── 4. Anular revierte también el anticipo ──────────────────────────────────
-- Antes sólo deshacía los movimientos de aprobación, que eran los únicos que
-- existían. Sin esto, anular un comprobante falso le dejaría los créditos.
CREATE OR REPLACE FUNCTION public.admin_anular_comprobante(
  p_comprobante_id uuid, p_motivo text DEFAULT ''::text)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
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
