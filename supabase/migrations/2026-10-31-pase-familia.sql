-- Pase familia: por tiempo y por cada hijo registrado (dueño, 31-10-2026).
--
-- Bs 5 la semana (7 días), Bs 10 el mes (30 días), 3 días de prueba por hijo.
-- Se paga con el mismo QR que los maestros y se sube la foto del comprobante,
-- pero NO entra como créditos: el pase es de un hijo, no de la cuenta. Por eso
-- va en su propia tabla y no en `comprobantes_pago`, cuyo trigger adelanta
-- créditos al subir la foto.
--
-- QUÉ ABRE: los juegos de ese hijo. Siguen gratis siempre las actividades en
-- casa y el primer juego de cada materia. Eso y la prueba los decide el
-- frontend (src/lib/paseFamilia.js), porque los juegos corren en el celular.
--
-- AL INSTANTE, COMO EL MAESTRO: al subir el comprobante el pase se activa ya
-- (`adelantado`) y el admin lo confirma o lo rechaza después; rechazar quita
-- los días. Sólo una vez a la vez y nunca a quien ya tuvo uno rechazado: ahí
-- espera la revisión. Es la misma regla de `anticipar_creditos_comprobante`.
--
-- LOS PRECIOS VIVEN EN DOS LUGARES que deben coincidir: aquí (CHECK de
-- `familia_pagos` y `pase_familia_dias`) y `PLANES_PASE` en
-- src/lib/paseFamilia.js. Un test los compara.
--
-- Idempotente. Orden de despliegue: primero el frontend (sin `pase_hasta` la
-- app deja todo abierto), luego esta migración.

-- ── 1. Hasta cuándo tiene pase cada hijo ────────────────────────────────────
ALTER TABLE public.familia_hijos ADD COLUMN IF NOT EXISTS pase_hasta timestamptz;

-- El padre ya puede actualizar su hijo (apodo, curso…): que no se regale días.
CREATE OR REPLACE FUNCTION public.proteger_pase_hasta()
RETURNS trigger LANGUAGE plpgsql SET search_path TO 'public'
AS $$
BEGIN
  IF NEW.pase_hasta IS DISTINCT FROM OLD.pase_hasta
     AND current_setting('app.pase_familia', true) IS DISTINCT FROM '1'
     AND NOT public.is_admin() THEN
    NEW.pase_hasta := OLD.pase_hasta;
  END IF;
  RETURN NEW;
END; $$;

DROP TRIGGER IF EXISTS trg_proteger_pase_hasta ON public.familia_hijos;
CREATE TRIGGER trg_proteger_pase_hasta
  BEFORE UPDATE ON public.familia_hijos
  FOR EACH ROW EXECUTE FUNCTION public.proteger_pase_hasta();

-- Y que al crear un hijo no venga ya con pase.
CREATE OR REPLACE FUNCTION public.hijo_nace_sin_pase()
RETURNS trigger LANGUAGE plpgsql SET search_path TO 'public'
AS $$ BEGIN NEW.pase_hasta := NULL; RETURN NEW; END; $$;

DROP TRIGGER IF EXISTS trg_hijo_nace_sin_pase ON public.familia_hijos;
CREATE TRIGGER trg_hijo_nace_sin_pase
  BEFORE INSERT ON public.familia_hijos
  FOR EACH ROW EXECUTE FUNCTION public.hijo_nace_sin_pase();

-- ── 2. Los pagos ────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.familia_pagos (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  padre_id     uuid NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
  hijo_id      uuid NOT NULL REFERENCES public.familia_hijos(id) ON DELETE CASCADE,
  plan         text NOT NULL CHECK (plan IN ('semana', 'mes')),
  monto        numeric NOT NULL,
  imagen_path  text NOT NULL,
  estado       text NOT NULL DEFAULT 'pendiente'
               CHECK (estado IN ('pendiente', 'aprobado', 'rechazado')),
  adelantado   boolean NOT NULL DEFAULT false,
  creado       timestamptz NOT NULL DEFAULT now(),
  revisado     timestamptz,
  CONSTRAINT familia_pagos_precio CHECK (
    (plan = 'semana' AND monto = 5) OR (plan = 'mes' AND monto = 10))
);
CREATE INDEX IF NOT EXISTS familia_pagos_padre ON public.familia_pagos (padre_id, creado DESC);
CREATE INDEX IF NOT EXISTS familia_pagos_estado ON public.familia_pagos (estado, creado DESC);

ALTER TABLE public.familia_pagos ENABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT ON public.familia_pagos TO authenticated;

DROP POLICY IF EXISTS familia_pagos_ver ON public.familia_pagos;
CREATE POLICY familia_pagos_ver ON public.familia_pagos
  FOR SELECT TO authenticated USING (padre_id = auth.uid() OR public.is_admin());

-- Sólo para un hijo propio, sólo pendiente y con la foto en su carpeta.
DROP POLICY IF EXISTS familia_pagos_subir ON public.familia_pagos;
CREATE POLICY familia_pagos_subir ON public.familia_pagos
  FOR INSERT TO authenticated WITH CHECK (
    padre_id = auth.uid()
    AND estado = 'pendiente'
    AND adelantado = false
    AND split_part(imagen_path, '/', 1) = auth.uid()::text
    AND EXISTS (SELECT 1 FROM public.familia_hijos h
                 WHERE h.id = hijo_id AND h.padre_id = auth.uid())
  );

CREATE OR REPLACE FUNCTION public.pase_familia_dias(p_plan text)
RETURNS integer LANGUAGE sql IMMUTABLE SET search_path TO 'public'
AS $$ SELECT CASE p_plan WHEN 'semana' THEN 7 WHEN 'mes' THEN 30 END $$;

-- Suma (o resta) días al pase de un hijo. Se suma desde hoy si ya venció, y
-- desde el vencimiento si todavía tiene: pagar antes de tiempo no hace perder días.
CREATE OR REPLACE FUNCTION public._mover_pase_hijo(p_hijo uuid, p_dias integer)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
BEGIN
  PERFORM set_config('app.pase_familia', '1', true);
  UPDATE public.familia_hijos
     SET pase_hasta = CASE WHEN p_dias > 0
                           THEN GREATEST(COALESCE(pase_hasta, now()), now()) + make_interval(days => p_dias)
                           ELSE pase_hasta + make_interval(days => p_dias) END
   WHERE id = p_hijo;
  PERFORM set_config('app.pase_familia', '', true);
END; $$;
REVOKE ALL ON FUNCTION public._mover_pase_hijo(uuid, integer) FROM PUBLIC, anon, authenticated;

-- ── 3. Al subir el comprobante, el pase se activa ya ────────────────────────
CREATE OR REPLACE FUNCTION public.adelantar_pase_familia()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM public.familia_pagos
              WHERE padre_id = NEW.padre_id AND id <> NEW.id
                AND (estado = 'rechazado' OR (estado = 'pendiente' AND adelantado))) THEN
    RETURN NEW;
  END IF;
  PERFORM public._mover_pase_hijo(NEW.hijo_id, public.pase_familia_dias(NEW.plan));
  UPDATE public.familia_pagos SET adelantado = true WHERE id = NEW.id;
  RETURN NEW;
END; $$;

DROP TRIGGER IF EXISTS trg_adelantar_pase_familia ON public.familia_pagos;
CREATE TRIGGER trg_adelantar_pase_familia
  AFTER INSERT ON public.familia_pagos
  FOR EACH ROW EXECUTE FUNCTION public.adelantar_pase_familia();

-- ── 4. El admin confirma o rechaza ──────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.admin_revisar_pago_familia(p_pago uuid, p_aprobar boolean)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE pg public.familia_pagos%ROWTYPE;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT * INTO pg FROM public.familia_pagos WHERE id = p_pago AND estado = 'pendiente' FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Pago no encontrado o ya revisado'; END IF;

  IF p_aprobar AND NOT pg.adelantado THEN
    PERFORM public._mover_pase_hijo(pg.hijo_id, public.pase_familia_dias(pg.plan));
  ELSIF NOT p_aprobar AND pg.adelantado THEN
    PERFORM public._mover_pase_hijo(pg.hijo_id, -public.pase_familia_dias(pg.plan));
  END IF;

  UPDATE public.familia_pagos
     SET estado = CASE WHEN p_aprobar THEN 'aprobado' ELSE 'rechazado' END, revisado = now()
   WHERE id = p_pago;
END; $$;

-- Para la lista del admin: el pago con el padre y el hijo.
CREATE OR REPLACE FUNCTION public.admin_pagos_familia(p_estado text DEFAULT 'pendiente')
RETURNS TABLE (id uuid, creado timestamptz, plan text, monto numeric, imagen_path text,
               estado text, adelantado boolean, padre text, email text, hijo text, curso text,
               pase_hasta timestamptz)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $$
  SELECT p.id, p.creado, p.plan, p.monto, p.imagen_path, p.estado, p.adelantado,
         u.nombre_completo, u.email, h.apodo, h.grado || '.° ' || h.nivel, h.pase_hasta
    FROM public.familia_pagos p
    JOIN public.users u ON u.id = p.padre_id
    JOIN public.familia_hijos h ON h.id = p.hijo_id
   WHERE public.is_admin() AND p.estado = p_estado
   ORDER BY p.creado DESC
   LIMIT 200
$$;

REVOKE ALL ON FUNCTION public.admin_revisar_pago_familia(uuid, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_pagos_familia(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_revisar_pago_familia(uuid, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_pagos_familia(text) TO authenticated;
