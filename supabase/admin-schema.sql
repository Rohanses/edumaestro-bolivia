-- ════════════════════════════════════════════════════════════════════
-- EduMaestro Bolivia — Panel super-admin: seguridad por rol
-- ════════════════════════════════════════════════════════════════════
-- Ejecutar DESPUÉS de schema.sql + catalogo-schema.sql + adaptaciones-schema.sql.
-- Idempotente. NO expone datos a docentes: todo gateado por is_admin().
--
-- Modelo: las escrituras admin van directo desde el cliente con la anon key,
-- pero RLS sólo las permite si el JWT corresponde a un usuario con rol='admin'.
-- is_admin() es SECURITY DEFINER para leer users.rol sin recursión de RLS.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. ¿El usuario actual es admin? ─────────────────────────────────
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE sql
SECURITY DEFINER
STABLE
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.users WHERE id = auth.uid() AND rol = 'admin'
  );
$$;
GRANT EXECUTE ON FUNCTION public.is_admin() TO authenticated;

-- ── 2. Cerrar el hueco de auto-promoción ────────────────────────────
-- La policy solo_propio_users es FOR ALL, así que un docente puede hacer
-- UPDATE de su propia fila. Sin esto podría cambiarse rol/plan a sí mismo.
-- El trigger congela rol y plan para cualquiera que NO sea admin.
CREATE OR REPLACE FUNCTION public.proteger_rol_plan()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NOT public.is_admin() THEN
    NEW.rol  := OLD.rol;
    NEW.plan := OLD.plan;
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_proteger_rol_plan ON public.users;
CREATE TRIGGER trg_proteger_rol_plan
  BEFORE UPDATE ON public.users
  FOR EACH ROW EXECUTE FUNCTION public.proteger_rol_plan();

-- ── 3. Lectura admin de TODA la base (se suma con OR a las existentes) ─
DROP POLICY IF EXISTS admin_lee_users ON public.users;
CREATE POLICY admin_lee_users ON public.users
  FOR SELECT TO authenticated USING (public.is_admin());

DROP POLICY IF EXISTS admin_lee_pdcs ON public.pdcs;
CREATE POLICY admin_lee_pdcs ON public.pdcs
  FOR SELECT TO authenticated USING (public.is_admin());

-- Un admin también puede actualizar rol/plan de cualquier usuario
DROP POLICY IF EXISTS admin_actualiza_users ON public.users;
CREATE POLICY admin_actualiza_users ON public.users
  FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ── 4. Moderación de secuencias de la comunidad ─────────────────────
DROP POLICY IF EXISTS admin_modera_secuencias ON public.cat_secuencias_didacticas;
CREATE POLICY admin_modera_secuencias ON public.cat_secuencias_didacticas
  FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

-- ── 5. CRUD del banco de adaptaciones (sólo admin escribe) ──────────
DROP POLICY IF EXISTS admin_inserta_adaptaciones ON public.cat_adaptaciones;
CREATE POLICY admin_inserta_adaptaciones ON public.cat_adaptaciones
  FOR INSERT TO authenticated WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS admin_actualiza_adaptaciones ON public.cat_adaptaciones;
CREATE POLICY admin_actualiza_adaptaciones ON public.cat_adaptaciones
  FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());

DROP POLICY IF EXISTS admin_borra_adaptaciones ON public.cat_adaptaciones;
CREATE POLICY admin_borra_adaptaciones ON public.cat_adaptaciones
  FOR DELETE TO authenticated USING (public.is_admin());

-- ── 6. Métricas del negocio (una sola llamada, gateada) ─────────────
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
    'pdcs_total',            (SELECT count(*) FROM pdcs),
    'pdcs_mes_actual',       (SELECT count(*) FROM pdcs WHERE created_at >= date_trunc('month', now())),
    'pdcs_por_nivel',        (SELECT COALESCE(jsonb_object_agg(nivel, n), '{}'::jsonb)
                                FROM (SELECT nivel, count(*) n FROM pdcs GROUP BY nivel) t),
    'secuencias_total',      (SELECT count(*) FROM cat_secuencias_didacticas),
    'secuencias_reportadas', (SELECT count(*) FROM cat_secuencias_didacticas WHERE total_reportes > 0),
    'secuencias_comunidad',  (SELECT count(*) FROM cat_secuencias_didacticas WHERE origen = 'comunidad'),
    'adaptaciones_total',    (SELECT count(*) FROM cat_adaptaciones)
  ) INTO resultado;
  RETURN resultado;
END;
$$;
GRANT EXECUTE ON FUNCTION public.admin_metricas() TO authenticated;
