-- ════════════════════════════════════════════════════════════════════
-- Bitácora de créditos y reversión de decisiones del admin (2026-08-24)
-- ════════════════════════════════════════════════════════════════════
-- Hoy los créditos son un entero suelto en `users.creditos`. Se suman y se
-- restan, pero NO queda rastro de quién lo hizo, cuándo, por qué, ni contra
-- qué comprobante. La consecuencia práctica, en palabras del admin:
--
--   · Hay solicitudes «por confirmar» que ya se atendieron por fuera de la
--     plataforma (pago por otro medio, activación manual). Rechazarlas es
--     mentirle al docente —«fue rechazado»— y aprobarlas duplica créditos.
--     Falta una salida honesta: la solicitud queda SIN EFECTO.
--   · Un docente pide reembolso y no hay forma de quitarle los créditos.
--   · Nada de lo hecho se puede deshacer, porque nada quedó registrado.
--
-- El origen de los tres problemas es el mismo: no hay libro de movimientos.
-- Esta migración lo crea y cuelga de él las operaciones de reversión.
--
-- ── Lo que NO cambia ─────────────────────────────────────────────────
-- El saldo sigue viviendo en `users.creditos` (es lo que lee toda la app y
-- lo que cobra `gastar_creditos()`). La bitácora es un registro paralelo:
-- si se borrara, la app seguiría funcionando igual. Eso la hace segura de
-- añadir y barata de revertir.
--
-- ── Ojo con el clamp ─────────────────────────────────────────────────
-- `admin_sumar_creditos` nunca deja el saldo por debajo de 0. Si a alguien
-- con 5 créditos se le restan 20, el delta REAL es -5, no -20. La bitácora
-- guarda el delta real aplicado, no el pedido; si no, deshacer devolvería
-- 20 créditos que nunca se quitaron.
--
-- ── Reversión de esta migración ──────────────────────────────────────
--   DROP FUNCTION admin_anular_comprobante(uuid, text);
--   DROP FUNCTION admin_revertir_movimiento(uuid, text);
--   DROP TABLE creditos_movimientos;
--   -- y restaurar admin_sumar_creditos / admin_aprobar_comprobante desde
--   -- supabase/admin-pagos-schema.sql (las versiones sin bitácora).
--
-- Idempotente: re-ejecutar es seguro. El backfill de §6 se protege solo.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. El libro de movimientos ───────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.creditos_movimientos (
  id                uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id           uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  -- Delta REALMENTE aplicado al saldo (ver nota del clamp arriba).
  cantidad          integer NOT NULL,
  -- Saldo tras aplicar el movimiento. NULL sólo en las filas de backfill,
  -- donde el saldo de aquel momento es desconocido.
  saldo_resultante  integer,
  tipo              text NOT NULL CHECK (tipo IN (
                      'recarga_manual',          -- el admin sumó a mano
                      'aprobacion_comprobante',  -- aprobó un comprobante
                      'anulacion_comprobante',   -- dejó sin efecto una aprobación
                      'reverso',                 -- deshizo otro movimiento
                      'ajuste'                   -- corrección suelta / reembolso
                    )),
  motivo            text NOT NULL DEFAULT '',
  comprobante_id    uuid REFERENCES public.comprobantes_pago(id) ON DELETE SET NULL,
  admin_id          uuid REFERENCES public.users(id) ON DELETE SET NULL,
  -- Si esta fila ES un reverso, a qué movimiento revierte.
  revierte_a        uuid REFERENCES public.creditos_movimientos(id) ON DELETE SET NULL,
  -- Si esta fila FUE revertida, por qué movimiento. Evita el doble deshacer.
  revertido_por     uuid REFERENCES public.creditos_movimientos(id) ON DELETE SET NULL,
  created_at        timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_credmov_user    ON public.creditos_movimientos (user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_credmov_fecha   ON public.creditos_movimientos (created_at DESC);
CREATE INDEX IF NOT EXISTS idx_credmov_compro  ON public.creditos_movimientos (comprobante_id);

COMMENT ON TABLE public.creditos_movimientos IS
  'Libro de movimientos de créditos. Registro paralelo a users.creditos: permite auditar y deshacer.';

-- ── 2. RLS ───────────────────────────────────────────────────────────
ALTER TABLE public.creditos_movimientos ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS credmov_admin_todo ON public.creditos_movimientos;
CREATE POLICY credmov_admin_todo ON public.creditos_movimientos
  FOR ALL USING (public.is_admin()) WITH CHECK (public.is_admin());

-- El docente puede ver su propio historial (transparencia sobre su saldo),
-- pero nunca escribirlo: todas las escrituras pasan por las RPC de abajo.
DROP POLICY IF EXISTS credmov_dueno_lee ON public.creditos_movimientos;
CREATE POLICY credmov_dueno_lee ON public.creditos_movimientos
  FOR SELECT USING (user_id = auth.uid());

-- ── 3. Motor común: mueve el saldo y lo asienta en el libro ──────────
-- Interna: todas las RPC de admin pasan por aquí, así ningún camino puede
-- mover créditos sin dejar rastro. Devuelve el id del movimiento.
CREATE OR REPLACE FUNCTION public._asentar_credito(
  p_user_id        uuid,
  p_cantidad       integer,
  p_tipo           text,
  p_motivo         text    DEFAULT '',
  p_comprobante_id uuid    DEFAULT NULL,
  p_revierte_a     uuid    DEFAULT NULL
) RETURNS uuid
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE
  v_antes  integer;
  v_despues integer;
  v_delta  integer;
  v_mov    uuid;
BEGIN
  SELECT COALESCE(creditos, 0) INTO v_antes
    FROM public.users WHERE id = p_user_id FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'usuario_no_encontrado';
  END IF;

  -- El saldo nunca baja de 0; el delta real puede ser menor que el pedido.
  v_despues := GREATEST(0, v_antes + p_cantidad);
  v_delta   := v_despues - v_antes;

  UPDATE public.users SET creditos = v_despues WHERE id = p_user_id;

  INSERT INTO public.creditos_movimientos
    (user_id, cantidad, saldo_resultante, tipo, motivo, comprobante_id, admin_id, revierte_a)
  VALUES
    (p_user_id, v_delta, v_despues, p_tipo, COALESCE(p_motivo, ''), p_comprobante_id, auth.uid(), p_revierte_a)
  RETURNING id INTO v_mov;

  RETURN v_mov;
END;
$function$;

REVOKE ALL ON FUNCTION public._asentar_credito(uuid, integer, text, text, uuid, uuid) FROM PUBLIC, anon, authenticated;

-- ── 4. Recarga / descuento manual, ahora con motivo y rastro ─────────
-- `p_motivo` es nuevo y opcional. OJO: añadir un parámetro con DEFAULT no
-- reemplaza la función, crea una SOBRECARGA — y entonces una llamada de dos
-- argumentos queda ambigua entre las dos («function is not unique»). Por eso
-- la versión de 2 argumentos se borra explícitamente antes de crear la nueva.
DROP FUNCTION IF EXISTS public.admin_sumar_creditos(uuid, integer);

CREATE OR REPLACE FUNCTION public.admin_sumar_creditos(
  p_user_id  uuid,
  p_cantidad integer,
  p_motivo   text DEFAULT ''
) RETURNS integer
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE
  v_saldo integer;
BEGIN
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'No autorizado';
  END IF;
  IF p_cantidad IS NULL OR p_cantidad = 0 OR abs(p_cantidad) > 1000 THEN
    RAISE EXCEPTION 'cantidad_invalida';
  END IF;

  PERFORM public._asentar_credito(
    p_user_id, p_cantidad,
    CASE WHEN p_cantidad > 0 THEN 'recarga_manual' ELSE 'ajuste' END,
    p_motivo);

  SELECT creditos INTO v_saldo FROM public.users WHERE id = p_user_id;
  RETURN v_saldo;
END;
$function$;

-- ── 5. Aprobar comprobante: igual que antes, pero deja asiento ───────
CREATE OR REPLACE FUNCTION public.admin_aprobar_comprobante(p_comprobante_id uuid)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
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

  PERFORM public._asentar_credito(
    v_user,
    GREATEST(COALESCE(v_meses, 1), 1) * 20,
    'aprobacion_comprobante',
    'Aprobación del comprobante',
    p_comprobante_id);

  UPDATE comprobantes_pago
     SET estado = 'aprobado', revisado_por = auth.uid(), revisado_at = now()
   WHERE id = p_comprobante_id;
END;
$function$;

-- ── 6. Backfill: las aprobaciones históricas también se pueden deshacer ──
-- Sin esto, los comprobantes ya aprobados quedarían fuera de la bitácora y
-- el botón «deshacer» no podría tocarlos. `saldo_resultante` queda NULL:
-- el saldo de aquel momento es desconocido y no se va a inventar.
INSERT INTO public.creditos_movimientos
  (user_id, cantidad, saldo_resultante, tipo, motivo, comprobante_id, admin_id, created_at)
SELECT c.user_id,
       GREATEST(COALESCE(c.meses, 1), 1) * 20,
       NULL,
       'aprobacion_comprobante',
       'Asiento reconstruido al crear la bitácora (2026-08-24)',
       c.id,
       c.revisado_por,
       COALESCE(c.revisado_at, c.created_at)
FROM public.comprobantes_pago c
WHERE c.estado = 'aprobado'
  AND NOT EXISTS (
    SELECT 1 FROM public.creditos_movimientos m WHERE m.comprobante_id = c.id
  );

-- ── 7. «Anulado»: la solicitud queda sin efecto ──────────────────────
ALTER TABLE public.comprobantes_pago DROP CONSTRAINT IF EXISTS comprobantes_pago_estado_check;
ALTER TABLE public.comprobantes_pago ADD CONSTRAINT comprobantes_pago_estado_check
  CHECK (estado IN ('pendiente', 'aprobado', 'rechazado', 'anulado'));

-- Un solo verbo para los dos casos que el admin necesita:
--   · PENDIENTE → ya se atendió por fuera. No se tocan créditos (nunca se
--     dieron por aquí) y el docente NO ve un «rechazado» que sería falso.
--   · APROBADO  → deshacer la aprobación: se restan los créditos que otorgó
--     y el asiento original queda marcado como revertido.
CREATE OR REPLACE FUNCTION public.admin_anular_comprobante(
  p_comprobante_id uuid,
  p_motivo         text DEFAULT ''
) RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE
  v_estado text;
  v_user   uuid;
  v_mov    record;
  v_nuevo  uuid;
BEGIN
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'No autorizado';
  END IF;

  SELECT estado, user_id INTO v_estado, v_user
    FROM comprobantes_pago WHERE id = p_comprobante_id FOR UPDATE;
  IF v_estado IS NULL THEN
    RAISE EXCEPTION 'comprobante_no_encontrado';
  END IF;
  IF v_estado = 'anulado' THEN
    RAISE EXCEPTION 'comprobante_ya_anulado';
  END IF;

  -- Si otorgó créditos, devolverlos: se revierte cada asiento vivo suyo.
  FOR v_mov IN
    SELECT * FROM public.creditos_movimientos
     WHERE comprobante_id = p_comprobante_id
       AND tipo = 'aprobacion_comprobante'
       AND revertido_por IS NULL
  LOOP
    v_nuevo := public._asentar_credito(
      v_mov.user_id, -v_mov.cantidad, 'anulacion_comprobante',
      COALESCE(NULLIF(p_motivo, ''), 'Aprobación dejada sin efecto'),
      p_comprobante_id, v_mov.id);
    UPDATE public.creditos_movimientos SET revertido_por = v_nuevo WHERE id = v_mov.id;
  END LOOP;

  UPDATE comprobantes_pago
     SET estado = 'anulado',
         motivo_rechazo = COALESCE(NULLIF(p_motivo, ''), 'Atendido fuera de la plataforma'),
         revisado_por = auth.uid(),
         revisado_at  = now()
   WHERE id = p_comprobante_id;
END;
$function$;

-- ── 8. Deshacer un movimiento suelto (recarga a mano, ajuste…) ───────
CREATE OR REPLACE FUNCTION public.admin_revertir_movimiento(
  p_movimiento_id uuid,
  p_motivo        text DEFAULT ''
) RETURNS integer
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE
  v_mov   record;
  v_nuevo uuid;
  v_saldo integer;
BEGIN
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'No autorizado';
  END IF;

  SELECT * INTO v_mov FROM public.creditos_movimientos
   WHERE id = p_movimiento_id FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'movimiento_no_encontrado';
  END IF;
  IF v_mov.revertido_por IS NOT NULL THEN
    RAISE EXCEPTION 'movimiento_ya_revertido';
  END IF;
  IF v_mov.tipo = 'reverso' THEN
    RAISE EXCEPTION 'no_se_revierte_un_reverso';
  END IF;
  IF v_mov.cantidad = 0 THEN
    RAISE EXCEPTION 'movimiento_sin_efecto';
  END IF;

  v_nuevo := public._asentar_credito(
    v_mov.user_id, -v_mov.cantidad, 'reverso',
    COALESCE(NULLIF(p_motivo, ''), 'Movimiento deshecho'),
    v_mov.comprobante_id, v_mov.id);

  UPDATE public.creditos_movimientos SET revertido_por = v_nuevo WHERE id = v_mov.id;

  SELECT creditos INTO v_saldo FROM public.users WHERE id = v_mov.user_id;
  RETURN v_saldo;
END;
$function$;

GRANT EXECUTE ON FUNCTION public.admin_anular_comprobante(uuid, text)  TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_revertir_movimiento(uuid, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_sumar_creditos(uuid, integer, text) TO authenticated;
