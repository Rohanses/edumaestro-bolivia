-- Paquetes de créditos: el precio deja de ser un número suelto
--
-- POR QUÉ. Hasta hoy existía UN solo precio —`app_config.pro_precio_mes` por
-- cada 20 créditos— y la cantidad se pedía con un campo numérico («¿cuántos
-- paquetes pagaste?»). Eso obliga al maestro a hacer una multiplicación antes
-- de pagar, y no permite premiar al que compra más. Ahora hay un catálogo:
--
--   Esencial  ⚡10  Bs. 15  (Bs. 1,50/crédito)
--   Completo  ⚡20  Bs. 25  (Bs. 1,25/crédito)  ← el precio de siempre, intacto
--   Máximo    ⚡50  Bs. 50  (Bs. 1,00/crédito)
--
-- El escalón de en medio NO cambia de precio a propósito: los dos cuellos del
-- embudo se destaparon hace días (el botón de descarga en móvil y los créditos
-- al instante) y si el precio se moviera a la vez no habría forma de saber qué
-- movió las ventas.
--
-- LO QUE ELIGE EL MAESTRO ES LA TARJETA, NO EL PRECIO. `comprobantes_pago` es
-- una tabla donde el propio docente inserta su fila (RLS
-- `comprobantes_inserta_propios`), así que si los créditos vinieran en el
-- INSERT podría pedir los que quisiera —y desde que se acreditan al instante,
-- cobrarlos—. El trigger los recalcula SIEMPRE desde este catálogo, ignorando
-- lo que llegue.

-- ── 1. El catálogo ──────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.cat_paquetes (
  clave          text PRIMARY KEY,
  nombre         text NOT NULL,
  descripcion    text NOT NULL DEFAULT '',
  creditos       integer NOT NULL CHECK (creditos > 0),
  precio         numeric(10,2) NOT NULL CHECK (precio >= 0),
  destacado      boolean NOT NULL DEFAULT false,
  activo         boolean NOT NULL DEFAULT true,
  orden          smallint NOT NULL DEFAULT 0,
  actualizado_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.cat_paquetes ENABLE ROW LEVEL SECURITY;

-- El docente ve los que están a la venta; el admin ve también los apagados,
-- que es como se prepara un paquete antes de publicarlo.
DROP POLICY IF EXISTS paquetes_lectura ON public.cat_paquetes;
CREATE POLICY paquetes_lectura ON public.cat_paquetes
  FOR SELECT TO authenticated USING (activo OR public.is_admin());

DROP POLICY IF EXISTS paquetes_admin ON public.cat_paquetes;
CREATE POLICY paquetes_admin ON public.cat_paquetes
  FOR ALL TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

-- Sembrado idempotente: si ya existen, esta migración no pisa los precios que
-- el admin haya cambiado desde el panel.
INSERT INTO public.cat_paquetes (clave, nombre, descripcion, creditos, precio, destacado, orden)
VALUES
  ('esencial', 'Esencial', 'Para empezar sin pensarlo mucho.',            10, 15, false, 1),
  ('completo', 'Completo', 'El que le sirve a la mayoría.',               20, 25, true,  2),
  ('maximo',   'Máximo',   'El mejor precio por crédito, sin caducidad.', 50, 50, false, 3)
ON CONFLICT (clave) DO NOTHING;

-- ── 2. El comprobante recuerda QUÉ se compró ────────────────────────────────
-- `meses` es el nombre histórico de la cantidad (fue meses de plan Pro, luego
-- paquetes de 20). Se queda como está —renombrarlo obligaría a tocar la RPC,
-- el panel y los nueve comprobantes ya emitidos— y a su lado entran las dos
-- columnas que sí dicen la verdad: qué paquete y cuántos créditos.
ALTER TABLE public.comprobantes_pago
  ADD COLUMN IF NOT EXISTS paquete_clave text REFERENCES public.cat_paquetes(clave) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS creditos integer;

-- Las filas anteriores al catálogo valían 20 créditos por unidad.
UPDATE public.comprobantes_pago
   SET creditos = GREATEST(COALESCE(meses, 1), 1) * 20
 WHERE creditos IS NULL;

-- ── 3. Los créditos y el monto los pone el servidor ─────────────────────────
CREATE OR REPLACE FUNCTION public.fijar_importe_comprobante()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_cant integer; v_paq record; v_precio numeric;
BEGIN
  v_cant := GREATEST(COALESCE(NEW.meses, 1), 1);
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
    -- Lo usan los comprobantes que llegan por otras vías y cualquier pestaña
    -- abierta antes de este cambio.
    SELECT NULLIF(valor, '')::numeric INTO v_precio
      FROM public.app_config WHERE clave = 'pro_precio_mes';
    NEW.creditos := v_cant * 20;
    NEW.monto    := COALESCE(v_precio, 25) * v_cant;
  END IF;
  RETURN NEW;
END; $function$;

DROP TRIGGER IF EXISTS trg_fijar_importe_comprobante ON public.comprobantes_pago;
CREATE TRIGGER trg_fijar_importe_comprobante
  BEFORE INSERT ON public.comprobantes_pago
  FOR EACH ROW EXECUTE FUNCTION public.fijar_importe_comprobante();

-- ── 4. El anticipo se mide en créditos, no en paquetes ──────────────────────
-- Antes el tope era «3 paquetes» y un paquete era siempre 20. Con tres tamaños
-- distintos esa cuenta ya no dice nada: el tope pasa a ser 60 créditos, que es
-- exactamente lo que se venía anticipando.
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
    GREATEST(COALESCE(NEW.creditos, GREATEST(COALESCE(NEW.meses, 1), 1) * 20), 0), 60);
  IF v_creditos <= 0 THEN RETURN NEW; END IF;

  -- `proteger_rol_plan` CONGELA `creditos` en cualquier UPDATE que no venga de
  -- un admin, y quien sube el comprobante no lo es. Sin abrir esta ventana el
  -- asiento quedaba escrito y el saldo NO subía: un descuadre silencioso, peor
  -- que no acreditar nada. Se cierra enseguida: vale sólo para esta transacción.
  PERFORM set_config('app.gasto_credito', '1', true);
  PERFORM public._asentar_credito(
    NEW.user_id, v_creditos, 'anticipo_comprobante',
    'Creditos adelantados al subir el comprobante, a confirmar', NEW.id);
  PERFORM set_config('app.gasto_credito', '', true);
  RETURN NEW;
END; $function$;

-- ── 5. Aprobar acredita lo que dice el comprobante ──────────────────────────
CREATE OR REPLACE FUNCTION public.admin_aprobar_comprobante(p_comprobante_id uuid)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_user uuid; v_total integer; v_anticipado integer; v_resto integer;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT user_id, COALESCE(creditos, GREATEST(COALESCE(meses, 1), 1) * 20)
    INTO v_user, v_total
    FROM comprobantes_pago
   WHERE id = p_comprobante_id AND estado = 'pendiente' FOR UPDATE;
  IF v_user IS NULL THEN RAISE EXCEPTION 'Comprobante no encontrado o ya revisado'; END IF;

  SELECT COALESCE(sum(cantidad), 0) INTO v_anticipado
    FROM public.creditos_movimientos
   WHERE comprobante_id = p_comprobante_id AND tipo = 'anticipo_comprobante'
     AND revertido_por IS NULL;

  v_resto := v_total - v_anticipado;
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

-- ── 6. La venta directa también vende paquetes del catálogo ─────────────────
-- El admin cobra por WhatsApp o en mano y acredita a mano. Con un solo tamaño
-- bastaba multiplicar por 20; ahora hay que decir CUÁL se vendió, y queda
-- escrito en la bitácora para poder cuadrar después.
--
-- La firma vieja se elimina en vez de convivir: dos funciones con el mismo
-- nombre y distinto número de argumentos obligan a PostgREST a adivinar. Con el
-- parámetro nuevo opcional, una llamada de tres argumentos —la del panel
-- anterior— sigue resolviendo aquí.
DROP FUNCTION IF EXISTS public.admin_vender_paquetes(uuid, integer, text);
CREATE OR REPLACE FUNCTION public.admin_vender_paquetes(
  p_user_id uuid, p_paquetes integer, p_nota text DEFAULT ''::text,
  p_paquete_clave text DEFAULT NULL)
RETURNS integer LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE v_saldo integer; v_paq record; v_creditos integer; v_motivo text;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  IF p_paquetes IS NULL OR p_paquetes < 1 OR p_paquetes > 50 THEN
    RAISE EXCEPTION 'paquetes_invalidos';
  END IF;

  IF p_paquete_clave IS NOT NULL THEN
    SELECT * INTO v_paq FROM public.cat_paquetes WHERE clave = p_paquete_clave;
    IF NOT FOUND THEN RAISE EXCEPTION 'paquete_no_disponible'; END IF;
    v_creditos := v_paq.creditos * p_paquetes;
    v_motivo := 'Venta directa · ' || v_paq.nombre ||
                CASE WHEN p_paquetes > 1 THEN ' x' || p_paquetes ELSE '' END;
  ELSE
    v_creditos := p_paquetes * 20;
    v_motivo := 'Venta directa';
  END IF;

  PERFORM public._asentar_credito(p_user_id, v_creditos, 'venta_directa',
    COALESCE(NULLIF(btrim(p_nota), ''), v_motivo));
  SELECT creditos INTO v_saldo FROM public.users WHERE id = p_user_id;
  RETURN v_saldo;
END; $function$;

-- ── 7. Las instrucciones seguían hablando de meses de plan Pro ──────────────
-- Ese texto lo lee el maestro justo debajo del QR. Hablaba de «cada mes de plan
-- Pro que desees» cuando hace un mes que se cobra por créditos.
UPDATE public.app_config
   SET valor = 'Escanea el QR con tu app bancaria y paga el monto exacto del paquete que elegiste. Luego sube la foto del comprobante: tus créditos entran al instante.',
       actualizado_at = now()
 WHERE clave = 'pro_instrucciones';
