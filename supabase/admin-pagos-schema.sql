-- ════════════════════════════════════════════════════════════════════
-- EduMaestro Bolivia — Pagos, vigencia de plan y gestión de usuarios
-- ════════════════════════════════════════════════════════════════════
-- Ejecutar DESPUÉS de admin-schema.sql. Idempotente.
--
-- Añade:
--   · users.plan_vence (date)  — vigencia del plan Pro. Pro activo = plan='pro'
--     AND plan_vence >= hoy. Al vencer, el gate trata al usuario como 'free'.
--   · users.email (text)       — para mostrarlo/buscarlo en el panel admin.
--   · comprobantes_pago        — el docente sube el respaldo del pago QR; el
--     admin lo aprueba (activa Pro por N meses) o lo rechaza.
--   · app_config (clave/valor) — QR de pago, precio e instrucciones editables.
--   · Buckets Storage: 'comprobantes' (privado) y 'publico' (QR visible).
--   · RPC admin_aprobar_comprobante() — atómica y gateada por is_admin().
--
-- Modelo de seguridad idéntico al de admin-schema.sql: las escrituras admin
-- van con anon key pero RLS sólo las permite si is_admin(). El trigger
-- proteger_rol_plan se extiende para congelar también plan_vence en no-admins.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Columnas nuevas en users ─────────────────────────────────────
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS plan_vence date,
  ADD COLUMN IF NOT EXISTS email text DEFAULT '';

-- Backfill del email desde auth.users para las cuentas ya existentes.
UPDATE public.users u
  SET email = au.email
  FROM auth.users au
  WHERE au.id = u.id AND COALESCE(u.email, '') = '';

-- ── 2. Mantener email al crear el perfil (extiende handle_new_user) ──
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.users (id, nombre_completo, email)
  VALUES (
    new.id,
    COALESCE(new.raw_user_meta_data->>'nombre_completo', ''),
    COALESCE(new.email, '')
  );
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ── 3. Congelar también plan_vence para no-admins ───────────────────
-- Sin esto, un docente podría auto-extender su vencimiento (la policy
-- solo_propio_users es FOR ALL). Reemplaza la función de admin-schema.sql.
CREATE OR REPLACE FUNCTION public.proteger_rol_plan()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NOT public.is_admin() THEN
    NEW.rol        := OLD.rol;
    NEW.plan       := OLD.plan;
    NEW.plan_vence := OLD.plan_vence;
  END IF;
  RETURN NEW;
END;
$$;

-- ── 4. Comprobantes de pago ─────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.comprobantes_pago (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  monto          numeric(10,2),
  meses          smallint NOT NULL DEFAULT 1 CHECK (meses BETWEEN 1 AND 12),
  imagen_path    text NOT NULL,                 -- ruta dentro del bucket 'comprobantes'
  nota           text DEFAULT '',               -- mensaje opcional del docente
  estado         text NOT NULL DEFAULT 'pendiente'
                   CHECK (estado IN ('pendiente','aprobado','rechazado')),
  motivo_rechazo text DEFAULT '',
  revisado_por   uuid REFERENCES public.users(id) ON DELETE SET NULL,
  revisado_at    timestamptz,
  created_at     timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_comprobantes_estado
  ON public.comprobantes_pago (estado, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_comprobantes_user
  ON public.comprobantes_pago (user_id, created_at DESC);

ALTER TABLE public.comprobantes_pago ENABLE ROW LEVEL SECURITY;

-- Docente: ve los suyos
DROP POLICY IF EXISTS comprobantes_lee_propios ON public.comprobantes_pago;
CREATE POLICY comprobantes_lee_propios ON public.comprobantes_pago
  FOR SELECT TO authenticated USING (user_id = auth.uid());

-- Docente: inserta sólo a su nombre y sólo en estado 'pendiente'
DROP POLICY IF EXISTS comprobantes_inserta_propios ON public.comprobantes_pago;
CREATE POLICY comprobantes_inserta_propios ON public.comprobantes_pago
  FOR INSERT TO authenticated
  WITH CHECK (user_id = auth.uid() AND estado = 'pendiente');

-- Admin: ve todos
DROP POLICY IF EXISTS admin_lee_comprobantes ON public.comprobantes_pago;
CREATE POLICY admin_lee_comprobantes ON public.comprobantes_pago
  FOR SELECT TO authenticated USING (public.is_admin());

-- Admin: actualiza (aprobar / rechazar)
DROP POLICY IF EXISTS admin_actualiza_comprobantes ON public.comprobantes_pago;
CREATE POLICY admin_actualiza_comprobantes ON public.comprobantes_pago
  FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ── 5. Configuración de la app (clave/valor) ────────────────────────
CREATE TABLE IF NOT EXISTS public.app_config (
  clave           text PRIMARY KEY,
  valor           text DEFAULT '',
  actualizado_at  timestamptz DEFAULT now()
);

ALTER TABLE public.app_config ENABLE ROW LEVEL SECURITY;

-- Lectura para autenticados (el docente necesita ver QR, precio e instrucciones)
DROP POLICY IF EXISTS config_lectura_auth ON public.app_config;
CREATE POLICY config_lectura_auth ON public.app_config
  FOR SELECT TO authenticated USING (true);

-- Sólo admin escribe
DROP POLICY IF EXISTS admin_escribe_config ON public.app_config;
CREATE POLICY admin_escribe_config ON public.app_config
  FOR ALL TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

INSERT INTO public.app_config (clave, valor) VALUES
  ('pro_precio_mes',   '25'),
  ('pro_qr_path',      ''),
  ('pro_instrucciones',
   'Escanea el QR y paga Bs. 25 por cada mes de plan Pro que desees. Luego sube una foto clara del comprobante. Activaremos tu plan al verificar el pago.')
ON CONFLICT (clave) DO NOTHING;

-- ── 6. Buckets de Storage ───────────────────────────────────────────
-- Privado: comprobantes de pago (cada docente en su carpeta {uid}/...)
INSERT INTO storage.buckets (id, name, public)
VALUES ('comprobantes', 'comprobantes', false)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS comprobantes_sube_propio ON storage.objects;
CREATE POLICY comprobantes_sube_propio ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (
    bucket_id = 'comprobantes'
    AND (storage.foldername(name))[1] = auth.uid()::text
  );

DROP POLICY IF EXISTS comprobantes_lee_propio_o_admin ON storage.objects;
CREATE POLICY comprobantes_lee_propio_o_admin ON storage.objects
  FOR SELECT TO authenticated
  USING (
    bucket_id = 'comprobantes'
    AND ((storage.foldername(name))[1] = auth.uid()::text OR public.is_admin())
  );

-- Público: imágenes visibles (el QR de pago). Sólo admin escribe.
INSERT INTO storage.buckets (id, name, public)
VALUES ('publico', 'publico', true)
ON CONFLICT (id) DO NOTHING;

DROP POLICY IF EXISTS publico_lee_todos ON storage.objects;
CREATE POLICY publico_lee_todos ON storage.objects
  FOR SELECT TO public USING (bucket_id = 'publico');

DROP POLICY IF EXISTS admin_sube_publico ON storage.objects;
CREATE POLICY admin_sube_publico ON storage.objects
  FOR INSERT TO authenticated WITH CHECK (bucket_id = 'publico' AND public.is_admin());

DROP POLICY IF EXISTS admin_actualiza_publico ON storage.objects;
CREATE POLICY admin_actualiza_publico ON storage.objects
  FOR UPDATE TO authenticated
  USING (bucket_id = 'publico' AND public.is_admin())
  WITH CHECK (bucket_id = 'publico' AND public.is_admin());

-- ── 7. Aprobar comprobante (atómico, gateado) ───────────────────────
-- Marca el comprobante 'aprobado' y activa el Pro por los meses pagados.
-- La vigencia se extiende desde el vencimiento vigente si aún no expiró
-- (no se pierden días si el docente renueva antes de tiempo).
CREATE OR REPLACE FUNCTION public.admin_aprobar_comprobante(p_comprobante_id uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_user  uuid;
  v_meses smallint;
  v_base  date;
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

  SELECT GREATEST(COALESCE(plan_vence, CURRENT_DATE), CURRENT_DATE) INTO v_base
  FROM users WHERE id = v_user;

  UPDATE users
    SET plan = 'pro',
        plan_vence = (v_base + (v_meses || ' months')::interval)::date
    WHERE id = v_user;

  UPDATE comprobantes_pago
    SET estado = 'aprobado', revisado_por = auth.uid(), revisado_at = now()
    WHERE id = p_comprobante_id;
END;
$$;
GRANT EXECUTE ON FUNCTION public.admin_aprobar_comprobante(uuid) TO authenticated;

-- ── 8. Métricas: añadir conteos de pagos al RPC existente ───────────
CREATE OR REPLACE FUNCTION public.admin_metricas()
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE resultado jsonb;
BEGIN
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'No autorizado';
  END IF;
  SELECT jsonb_build_object(
    'users_total',           (SELECT count(*) FROM users),
    'users_por_plan',        (SELECT COALESCE(jsonb_object_agg(plan, n), '{}'::jsonb)
                                FROM (SELECT plan, count(*) n FROM users GROUP BY plan) t),
    'users_por_rol',         (SELECT COALESCE(jsonb_object_agg(rol, n), '{}'::jsonb)
                                FROM (SELECT rol, count(*) n FROM users GROUP BY rol) t),
    'users_nuevos_mes',      (SELECT count(*) FROM users WHERE created_at >= date_trunc('month', now())),
    'pro_activos',           (SELECT count(*) FROM users WHERE plan = 'pro' AND plan_vence >= CURRENT_DATE),
    'pro_por_vencer_7d',     (SELECT count(*) FROM users WHERE plan = 'pro'
                                AND plan_vence BETWEEN CURRENT_DATE AND CURRENT_DATE + 7),
    'pdcs_total',            (SELECT count(*) FROM pdcs),
    'pdcs_mes_actual',       (SELECT count(*) FROM pdcs WHERE created_at >= date_trunc('month', now())),
    'pdcs_por_nivel',        (SELECT COALESCE(jsonb_object_agg(nivel, n), '{}'::jsonb)
                                FROM (SELECT nivel, count(*) n FROM pdcs GROUP BY nivel) t),
    'secuencias_total',      (SELECT count(*) FROM cat_secuencias_didacticas),
    'secuencias_reportadas', (SELECT count(*) FROM cat_secuencias_didacticas WHERE total_reportes > 0),
    'secuencias_comunidad',  (SELECT count(*) FROM cat_secuencias_didacticas WHERE origen = 'comunidad'),
    'adaptaciones_total',    (SELECT count(*) FROM cat_adaptaciones),
    'comprobantes_pendientes', (SELECT count(*) FROM comprobantes_pago WHERE estado = 'pendiente')
  ) INTO resultado;
  RETURN resultado;
END;
$$;
GRANT EXECUTE ON FUNCTION public.admin_metricas() TO authenticated;
