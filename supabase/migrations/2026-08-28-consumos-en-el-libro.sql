-- El libro de créditos registra también lo que se GASTA.
--
-- POR QUÉ: `creditos_movimientos` recogía recargas, aprobaciones, ajustes y
-- ventas —todo lo que ENTRA— pero los consumos se descontaban con un UPDATE
-- directo a `users.creditos`. Consecuencia: el saldo de un maestro no se podía
-- reconstruir desde su historial, no había forma de decirle en qué se le fueron
-- los créditos, y un descuento equivocado no dejaba rastro.

-- ── 1. Los tipos que faltaban ───────────────────────────────────────────────
ALTER TABLE public.creditos_movimientos
  DROP CONSTRAINT IF EXISTS creditos_movimientos_tipo_check;

ALTER TABLE public.creditos_movimientos
  ADD CONSTRAINT creditos_movimientos_tipo_check
  CHECK (tipo = ANY (ARRAY[
    'recarga_manual', 'aprobacion_comprobante', 'anulacion_comprobante',
    'reverso', 'ajuste', 'venta_directa',
    'consumo_pdc', 'consumo_cuaderno', 'apertura'
  ]));

-- ── 2. Un consumo no lo hace ningún admin ───────────────────────────────────
-- `admin_id` se rellenaba con quien ejecuta. En un consumo ese es el propio
-- maestro, así que el historial diría que un admin le quitó créditos. La regla
-- se deriva del tipo para que no haya que acordarse de pasar un parámetro.
CREATE OR REPLACE FUNCTION public._asentar_credito(
  p_user_id uuid, p_cantidad integer, p_tipo text, p_motivo text DEFAULT '',
  p_comprobante_id uuid DEFAULT NULL, p_revierte_a uuid DEFAULT NULL
) RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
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
          CASE WHEN p_tipo LIKE 'consumo\_%' THEN NULL ELSE auth.uid() END,
          p_revierte_a)
  RETURNING id INTO v_mov;
  RETURN v_mov;
END; $$;

-- ── 3. El PDC deja su línea al cobrarse ─────────────────────────────────────
-- Sigue siendo BEFORE INSERT: si el guardado falla después, la transacción se
-- lleva también el movimiento. Y la señal `app.gasto_credito` tiene que envolver
-- la llamada, porque `_asentar_credito` escribe en `users` y `proteger_rol_plan`
-- congela los créditos de quien no sea admin: sin la señal, el descuento se
-- revertiría solo, sin error.
CREATE OR REPLACE FUNCTION public.limitar_pdc_free()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE
  u public.users%ROWTYPE; mes_actual text := to_char(now(), 'YYYY-MM'); ilimitado boolean;
  costo integer := public.costo_creditos_pdc(NEW.pdc_areas);
  detalle text;
BEGIN
  SELECT * INTO u FROM public.users WHERE id = NEW.user_id FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'perfil_no_encontrado'; END IF;

  ilimitado := COALESCE(u.rol,'') = 'admin'
            OR (u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date));

  IF NOT ilimitado AND COALESCE(u.creditos,0) < costo THEN RAISE EXCEPTION 'sin_creditos'; END IF;

  PERFORM set_config('app.gasto_credito','1',true);

  IF NOT ilimitado THEN
    -- Lo que el maestro reconocerá en su historial: qué documento le costó esto.
    detalle := concat_ws(' · ', 'PDC', NULLIF(NEW.area,''), NULLIF(NEW.grado,''),
                         'T' || COALESCE(NEW.trimestre::text,'?'));
    PERFORM public._asentar_credito(NEW.user_id, -costo, 'consumo_pdc', detalle);
  END IF;

  UPDATE public.users
     SET pdcs_mes     = CASE WHEN mes_contador = mes_actual THEN pdcs_mes + 1 ELSE 1 END,
         mes_contador = mes_actual
   WHERE id = NEW.user_id;

  PERFORM set_config('app.gasto_credito','',true);
  RETURN NEW;
END; $$;

-- ── 4. El Cuaderno, igual ───────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.gastar_creditos(p_cantidad integer, p_concepto text DEFAULT NULL)
RETURNS integer LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE u public.users%ROWTYPE; ilimitado boolean; restante integer;
BEGIN
  IF p_cantidad IS NULL OR p_cantidad < 1 THEN RAISE EXCEPTION 'cantidad_invalida'; END IF;

  SELECT * INTO u FROM public.users WHERE id = auth.uid() FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'perfil_no_encontrado'; END IF;

  ilimitado := COALESCE(u.rol, '') = 'admin'
            OR (u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date));

  IF ilimitado THEN RETURN COALESCE(u.creditos, 0); END IF;
  IF COALESCE(u.creditos, 0) < p_cantidad THEN RAISE EXCEPTION 'sin_creditos'; END IF;

  PERFORM set_config('app.gasto_credito', '1', true);
  PERFORM public._asentar_credito(auth.uid(), -p_cantidad, 'consumo_cuaderno',
                                  COALESCE(NULLIF(btrim(p_concepto), ''), 'Cuaderno pedagógico'));
  PERFORM set_config('app.gasto_credito', '', true);

  SELECT creditos INTO restante FROM public.users WHERE id = auth.uid();
  RETURN restante;
END; $$;

-- ── 5. La línea de apertura ─────────────────────────────────────────────────
-- Sin esto el libro no cuadraría nunca: los consumos de estos meses no están
-- registrados y la suma de movimientos no daría el saldo actual. Se asienta la
-- diferencia UNA vez, sin tocar el saldo de nadie.
INSERT INTO public.creditos_movimientos (user_id, cantidad, saldo_resultante, tipo, motivo)
SELECT u.id,
       COALESCE(u.creditos,0) - COALESCE(m.suma,0),
       COALESCE(u.creditos,0),
       'apertura',
       'Saldo al empezar a registrar los consumos'
FROM public.users u
LEFT JOIN (
  SELECT user_id, sum(cantidad) AS suma FROM public.creditos_movimientos GROUP BY user_id
) m ON m.user_id = u.id
WHERE COALESCE(u.creditos,0) - COALESCE(m.suma,0) <> 0;

-- ── 6. El vigilante ─────────────────────────────────────────────────────────
-- Si un día el saldo deja de coincidir con el libro, es que hay un descuento
-- que no pasó por aquí: justo el fallo que esta migración cierra.
CREATE OR REPLACE FUNCTION public.creditos_descuadrados()
RETURNS TABLE (user_id uuid, saldo integer, segun_el_libro integer)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $$
  SELECT u.id, COALESCE(u.creditos,0), COALESCE(m.suma,0)::integer
  FROM public.users u
  LEFT JOIN (SELECT cm.user_id, sum(cm.cantidad) AS suma
               FROM public.creditos_movimientos cm GROUP BY cm.user_id) m ON m.user_id = u.id
  WHERE COALESCE(u.creditos,0) <> COALESCE(m.suma,0);
$$;
