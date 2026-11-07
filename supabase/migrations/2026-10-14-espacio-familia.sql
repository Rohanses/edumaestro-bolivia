-- Espacio familia · Fase 1 (pedido del usuario, 14-10-2026)
--
-- La «alianza con la familia» de la Estrategia Nacional de Fortalecimiento de
-- Logro de Aprendizajes, llevada a la casa: el maestro marca a cada estudiante
-- en la Ruta de refuerzo del Cuaderno, le entrega a cada familia un código de
-- SU hijo, y el padre hace en casa una actividad corta y le cuenta cómo les fue.
--
-- Decisiones que sostienen el diseño:
--   • Sólo el padre o la madre tiene cuenta. El niño no tiene cuenta, ni correo,
--     ni se guardan fotos, audios ni videos suyos.
--   • Un código por ESTUDIANTE, no por curso: con uno por curso cualquier padre
--     vería a todos los niños. El padre nunca puede listar códigos: sólo canjear
--     uno que ya conoce, por la función vincular_familia().
--   • La familia ve la etapa en lenguaje positivo (lo traduce la app); aquí se
--     guarda el nivel del Ministerio tal cual (N / P / L) para que el maestro
--     no pierda el dato.
--
-- Idempotente. Orden de despliegue: primero el frontend (tolera que esto no
-- exista todavía), después esta migración.

-- ── Cuentas de familia ─────────────────────────────────────────────────────
-- Para mandar al padre a /familia y no al Inicio del maestro. No es un dato de
-- seguridad (no da permisos): sólo decide qué pantalla ve primero.
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS tipo_cuenta text NOT NULL DEFAULT 'docente';
ALTER TABLE public.users DROP CONSTRAINT IF EXISTS users_tipo_cuenta_check;
ALTER TABLE public.users
  ADD CONSTRAINT users_tipo_cuenta_check CHECK (tipo_cuenta IN ('docente', 'familia'));

-- Marca como familia la cuenta recién creada desde /familia. Sólo una cuenta
-- nueva (menos de un día) y sin ningún PDC: un maestro que vincula a su propio
-- hijo con su cuenta de siempre no pierde su Inicio.
CREATE OR REPLACE FUNCTION public.marcar_cuenta_familia()
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid uuid := auth.uid();
BEGIN
  IF v_uid IS NULL THEN
    RETURN false;
  END IF;
  UPDATE public.users u
     SET tipo_cuenta = 'familia'
   WHERE u.id = v_uid
     AND u.created_at > now() - interval '1 day'
     AND NOT EXISTS (SELECT 1 FROM public.pdcs p WHERE p.user_id = v_uid);
  RETURN FOUND;
END;
$$;

-- ── Códigos por estudiante ─────────────────────────────────────────────────
-- Lo que el maestro comparte con cada familia. `clave` es la del estudiante en
-- el Cuaderno (claveEstudiante): así el código sobrevive a que el maestro
-- vuelva a generar o actualice el indicador.
CREATE TABLE IF NOT EXISTS public.familia_codigos (
  codigo           text PRIMARY KEY CHECK (codigo ~ '^[A-Z0-9]{8}$'),
  docente_id       uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  curso_id         text NOT NULL,
  clave            text NOT NULL,
  estudiante       text NOT NULL,
  curso_label      text NOT NULL DEFAULT '',
  grado            text NOT NULL DEFAULT '',
  area_clave       text NOT NULL CHECK (area_clave IN ('mat', 'cyl', 'ini')),
  ind_id           text NOT NULL,
  indicador        text NOT NULL,
  -- Sin marca del diagnóstico todavía: la familia ve el tema, sin etapa.
  nivel            text CHECK (nivel IN ('N', 'P', 'L')),
  docente_nombre   text NOT NULL DEFAULT '',
  unidad_educativa text NOT NULL DEFAULT '',
  creado           timestamptz NOT NULL DEFAULT now(),
  actualizado      timestamptz NOT NULL DEFAULT now(),
  UNIQUE (docente_id, curso_id, clave)
);
CREATE INDEX IF NOT EXISTS familia_codigos_docente_idx ON public.familia_codigos (docente_id, curso_id);

-- ── Qué familia está vinculada a qué código ────────────────────────────────
CREATE TABLE IF NOT EXISTS public.familia_vinculos (
  padre_id uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  codigo   text NOT NULL REFERENCES public.familia_codigos(codigo) ON DELETE CASCADE,
  creado   timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (padre_id, codigo)
);
CREATE INDEX IF NOT EXISTS familia_vinculos_codigo_idx ON public.familia_vinculos (codigo);

-- ── Cómo les fue en casa ───────────────────────────────────────────────────
-- Lo que el padre marca al terminar: «lo hicimos», «le costó» o «no pudimos»,
-- y una nota corta para el maestro. Es la evidencia: sin fotos de niños.
CREATE TABLE IF NOT EXISTS public.familia_registros (
  id        bigserial PRIMARY KEY,
  codigo    text NOT NULL REFERENCES public.familia_codigos(codigo) ON DELETE CASCADE,
  padre_id  uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  ind_id    text NOT NULL,
  nivel     text CHECK (nivel IN ('N', 'P', 'L')),
  resultado text NOT NULL CHECK (resultado IN ('si', 'costo', 'no')),
  nota      text NOT NULL DEFAULT '' CHECK (char_length(nota) <= 300),
  creado    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS familia_registros_codigo_idx ON public.familia_registros (codigo, creado DESC);

-- ── Permisos (RLS) ─────────────────────────────────────────────────────────
-- Las políticas de códigos y de vínculos se miran una a la otra; consultadas
-- directamente, Postgres entra en recursión infinita. Estas dos funciones
-- (SECURITY DEFINER, sin RLS por dentro) cortan el ciclo.
CREATE OR REPLACE FUNCTION public.familia_tengo_vinculo(p_codigo text)
RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.familia_vinculos
     WHERE codigo = p_codigo AND padre_id = auth.uid()
  );
$$;
CREATE OR REPLACE FUNCTION public.familia_es_mi_codigo(p_codigo text)
RETURNS boolean
LANGUAGE sql STABLE SECURITY DEFINER
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.familia_codigos
     WHERE codigo = p_codigo AND docente_id = auth.uid()
  );
$$;
REVOKE EXECUTE ON FUNCTION public.familia_tengo_vinculo(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.familia_tengo_vinculo(text) TO authenticated;
REVOKE EXECUTE ON FUNCTION public.familia_es_mi_codigo(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.familia_es_mi_codigo(text) TO authenticated;

ALTER TABLE public.familia_codigos   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.familia_vinculos  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.familia_registros ENABLE ROW LEVEL SECURITY;

-- El maestro maneja los códigos de sus estudiantes.
DROP POLICY IF EXISTS familia_codigos_docente ON public.familia_codigos;
CREATE POLICY familia_codigos_docente ON public.familia_codigos
  FOR ALL TO authenticated
  USING (docente_id = auth.uid())
  WITH CHECK (docente_id = auth.uid());

-- La familia sólo lee los códigos que ya canjeó.
DROP POLICY IF EXISTS familia_codigos_padre ON public.familia_codigos;
CREATE POLICY familia_codigos_padre ON public.familia_codigos
  FOR SELECT TO authenticated
  USING (public.familia_tengo_vinculo(codigo));

-- Vínculos: la familia ve y quita los suyos (se crean sólo con
-- vincular_familia); el maestro ve cuántas familias tiene cada código.
DROP POLICY IF EXISTS familia_vinculos_padre_ver ON public.familia_vinculos;
CREATE POLICY familia_vinculos_padre_ver ON public.familia_vinculos
  FOR SELECT TO authenticated
  USING (padre_id = auth.uid());
DROP POLICY IF EXISTS familia_vinculos_padre_quitar ON public.familia_vinculos;
CREATE POLICY familia_vinculos_padre_quitar ON public.familia_vinculos
  FOR DELETE TO authenticated
  USING (padre_id = auth.uid());
DROP POLICY IF EXISTS familia_vinculos_docente_ver ON public.familia_vinculos;
CREATE POLICY familia_vinculos_docente_ver ON public.familia_vinculos
  FOR SELECT TO authenticated
  USING (public.familia_es_mi_codigo(codigo));

-- Registros: la familia escribe y lee los suyos, sólo de un código vinculado;
-- el maestro lee los de sus códigos.
DROP POLICY IF EXISTS familia_registros_padre_ver ON public.familia_registros;
CREATE POLICY familia_registros_padre_ver ON public.familia_registros
  FOR SELECT TO authenticated
  USING (padre_id = auth.uid());
DROP POLICY IF EXISTS familia_registros_padre_crear ON public.familia_registros;
CREATE POLICY familia_registros_padre_crear ON public.familia_registros
  FOR INSERT TO authenticated
  WITH CHECK (
    padre_id = auth.uid()
    AND public.familia_tengo_vinculo(codigo)
  );
DROP POLICY IF EXISTS familia_registros_docente_ver ON public.familia_registros;
CREATE POLICY familia_registros_docente_ver ON public.familia_registros
  FOR SELECT TO authenticated
  USING (public.familia_es_mi_codigo(codigo));

-- ── Canjear un código ──────────────────────────────────────────────────────
-- La única puerta para vincularse: la familia escribe el código que le dio el
-- maestro y recibe sólo ESE estudiante. Acepta guiones, espacios y minúsculas
-- («k7q2-m9xd»). Devuelve NULL si el código no existe, sin decir más.
CREATE OR REPLACE FUNCTION public.vincular_familia(p_codigo text)
RETURNS SETOF public.familia_codigos
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid    uuid := auth.uid();
  v_codigo text := upper(regexp_replace(COALESCE(p_codigo, ''), '[^A-Za-z0-9]', '', 'g'));
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'sin_sesion';
  END IF;
  -- Freno a quien prueba códigos al azar: más de 20 vínculos por cuenta no es
  -- una familia.
  IF (SELECT count(*) FROM public.familia_vinculos WHERE padre_id = v_uid) >= 20 THEN
    RAISE EXCEPTION 'demasiados_vinculos';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.familia_codigos WHERE codigo = v_codigo) THEN
    RETURN;
  END IF;
  INSERT INTO public.familia_vinculos (padre_id, codigo)
  VALUES (v_uid, v_codigo)
  ON CONFLICT DO NOTHING;
  RETURN QUERY SELECT * FROM public.familia_codigos WHERE codigo = v_codigo;
END;
$$;

REVOKE EXECUTE ON FUNCTION public.vincular_familia(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.vincular_familia(text) TO authenticated;
REVOKE EXECUTE ON FUNCTION public.marcar_cuenta_familia() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.marcar_cuenta_familia() TO authenticated;

-- ── Panel de admin: maestros y familias por separado ─────────────────────
-- Las cuentas de familia también reciben los créditos de bienvenida (para el
-- futuro), pero no son maestros: «Maestros», el embudo y los segmentos de
-- trabajo cuentan sólo maestros, y las familias tienen su propio dato y su
-- propio segmento. Mismas funciones que en producción al 2026-10-14, con el
-- filtro agregado.

CREATE OR REPLACE FUNCTION public.admin_tablero()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE r jsonb;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  WITH maestros AS (SELECT * FROM users WHERE tipo_cuenta IS DISTINCT FROM 'familia')
  SELECT jsonb_build_object(
    'usuarios',        (SELECT count(*) FROM maestros),
    'usuarios_30d',    (SELECT count(*) FROM maestros WHERE created_at >= now() - interval '30 days'),
    'pdcs',            (SELECT count(*) FROM pdcs),
    'pdcs_30d',        (SELECT count(*) FROM pdcs WHERE created_at >= now() - interval '30 days'),
    'comprobantes_pendientes', (SELECT count(*) FROM comprobantes_pago WHERE estado = 'pendiente'),
    'reportes_abiertos', (SELECT count(*) FROM sugerencias WHERE estado IN ('nuevo','en_curso')),
    'embudo', jsonb_build_object(
      'registrados', (SELECT count(*) FROM maestros),
      'empezaron',   (SELECT count(DISTINCT user_id) FROM eventos_uso WHERE evento LIKE 'pdc%paso2'),
      'guardaron',   (SELECT count(DISTINCT user_id) FROM pdcs),
      'descargaron', (SELECT count(DISTINCT user_id) FROM eventos_uso WHERE evento LIKE 'docx%descargado'),
      'sin_saldo',   (SELECT count(*) FROM maestros WHERE COALESCE(creditos,0) = 0 AND rol <> 'admin'),
      'pagaron',     (SELECT count(DISTINCT user_id) FROM comprobantes_pago WHERE estado <> 'anulado')
    ),
    'familias', jsonb_build_object(
      'cuentas',      (SELECT count(*) FROM users WHERE tipo_cuenta = 'familia'),
      'cuentas_30d',  (SELECT count(*) FROM users WHERE tipo_cuenta = 'familia'
                                                   AND created_at >= now() - interval '30 days'),
      'vinculadas',   (SELECT count(DISTINCT padre_id) FROM familia_vinculos),
      'registros_7d', (SELECT count(*) FROM familia_registros WHERE creado >= now() - interval '7 days')
    ),
    'altas_dia', (
      SELECT COALESCE(jsonb_agg(jsonb_build_object('d', d::date, 'n', n) ORDER BY d), '[]'::jsonb)
        FROM (
          SELECT dia AS d, (SELECT count(*) FROM maestros u
                             WHERE u.created_at >= dia AND u.created_at < dia + interval '1 day') AS n
            FROM generate_series(date_trunc('day', now()) - interval '29 days',
                                 date_trunc('day', now()), interval '1 day') dia
        ) s
    ),
    'pdcs_dia', (
      SELECT COALESCE(jsonb_agg(jsonb_build_object('d', d::date, 'n', n) ORDER BY d), '[]'::jsonb)
        FROM (
          SELECT dia AS d, (SELECT count(*) FROM pdcs p
                             WHERE p.created_at >= dia AND p.created_at < dia + interval '1 day') AS n
            FROM generate_series(date_trunc('day', now()) - interval '29 days',
                                 date_trunc('day', now()), interval '1 day') dia
        ) s
    ),
    'pdcs_por_nivel', (SELECT COALESCE(jsonb_object_agg(nivel, n), '{}'::jsonb)
                         FROM (SELECT nivel, count(*) n FROM pdcs GROUP BY nivel) t),
    'dinero', jsonb_build_object(
      'bs_mes',      (SELECT COALESCE(sum(monto), 0) FROM comprobantes_pago
                       WHERE estado <> 'anulado' AND created_at >= date_trunc('month', now())),
      'bs_total',    (SELECT COALESCE(sum(monto), 0) FROM comprobantes_pago WHERE estado <> 'anulado'),
      'vendidos',    (SELECT COALESCE(sum(cantidad), 0) FROM creditos_movimientos
                       WHERE cantidad > 0 AND tipo IN ('aprobacion_comprobante','anticipo_comprobante','venta_directa')),
      'regalados',   (SELECT COALESCE(sum(cantidad), 0) FROM creditos_movimientos
                       WHERE cantidad > 0 AND tipo IN ('recarga_manual','ajuste')),
      'consumidos',  (SELECT COALESCE(-sum(cantidad), 0) FROM creditos_movimientos
                       WHERE cantidad < 0 AND tipo LIKE 'consumo\_%'),
      'en_circulacion', (SELECT COALESCE(sum(creditos), 0) FROM users)
    )
  ) INTO r;
  RETURN r;
END; $function$;

CREATE OR REPLACE FUNCTION public.admin_conteo_segmentos()
 RETURNS jsonb
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
  SELECT CASE WHEN NOT public.is_admin() THEN '{}'::jsonb ELSE (
    WITH act AS (
      SELECT u.id, COALESCE(u.creditos,0) AS creditos, u.created_at, u.rol,
             (SELECT count(*) FROM pdcs p WHERE p.user_id = u.id) AS pdcs,
             (SELECT max(p.created_at) FROM pdcs p WHERE p.user_id = u.id) AS ultimo,
             (SELECT count(*) FROM eventos_uso e
               WHERE e.user_id = u.id AND e.evento LIKE 'docx%descargado') AS descargas,
             (SELECT count(*) FROM creditos_movimientos m
               WHERE m.user_id = u.id AND m.cantidad > 0
                 AND m.tipo IN ('aprobacion_comprobante','anticipo_comprobante','venta_directa')
             ) AS compras
        FROM users u
       WHERE u.tipo_cuenta IS DISTINCT FROM 'familia'
    )
    SELECT jsonb_build_object(
      'todos',          count(*),
      'sin_creditos',   count(*) FILTER (WHERE creditos = 0 AND rol <> 'admin'),
      'pocos_creditos', count(*) FILTER (WHERE creditos BETWEEN 1 AND 2),
      'sin_pdc',        count(*) FILTER (WHERE pdcs = 0),
      'sin_descargar',  count(*) FILTER (WHERE pdcs > 0 AND descargas = 0),
      'dormidos',       count(*) FILTER (WHERE created_at < now() - interval '14 days'
                                           AND (ultimo IS NULL OR ultimo < now() - interval '14 days')),
      'activos',        count(*) FILTER (WHERE ultimo >= now() - interval '7 days'),
      'compradores',    count(*) FILTER (WHERE compras > 0),
      'nuevos',         count(*) FILTER (WHERE created_at >= now() - interval '7 days'),
      'familias',       (SELECT count(*) FROM users WHERE tipo_cuenta = 'familia')
    ) FROM act
  ) END;
$function$;

CREATE OR REPLACE FUNCTION public.admin_usuarios_panel(p_segmento text DEFAULT 'todos'::text, p_filtro text DEFAULT ''::text, p_limite integer DEFAULT 200)
 RETURNS TABLE(id uuid, nombre_completo text, email text, telefono text, unidad_educativa text, distrito text, rol text, plan text, plan_vence date, creditos integer, created_at timestamp with time zone, pdcs_total bigint, ultimo_pdc timestamp with time zone, descargas bigint, creditos_comprados bigint, creditos_gastados bigint, guia_completada boolean)
 LANGUAGE sql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
  WITH act AS (
    SELECT u.id,
           (SELECT count(*) FROM pdcs p WHERE p.user_id = u.id) AS pdcs_total,
           (SELECT max(p.created_at) FROM pdcs p WHERE p.user_id = u.id) AS ultimo_pdc,
           (SELECT count(*) FROM eventos_uso e
             WHERE e.user_id = u.id AND e.evento LIKE 'docx%descargado') AS descargas,
           (SELECT COALESCE(sum(m.cantidad), 0) FROM creditos_movimientos m
             WHERE m.user_id = u.id AND m.cantidad > 0
               AND m.tipo IN ('aprobacion_comprobante','anticipo_comprobante','venta_directa')
           ) AS creditos_comprados,
           (SELECT COALESCE(-sum(m.cantidad), 0) FROM creditos_movimientos m
             WHERE m.user_id = u.id AND m.cantidad < 0 AND m.tipo LIKE 'consumo\_%'
           ) AS creditos_gastados
      FROM users u
  )
  SELECT u.id, u.nombre_completo, u.email, u.telefono,
         u.unidad_educativa, u.distrito, u.rol, u.plan, u.plan_vence,
         COALESCE(u.creditos, 0), u.created_at,
         a.pdcs_total, a.ultimo_pdc, a.descargas,
         a.creditos_comprados, a.creditos_gastados,
         COALESCE(u.guia_pdc_completada, false)
    FROM users u
    JOIN act a ON a.id = u.id
   WHERE public.is_admin()
     AND (COALESCE(btrim(p_filtro), '') = ''
          OR u.nombre_completo ILIKE '%' || p_filtro || '%'
          OR u.email ILIKE '%' || p_filtro || '%'
          OR u.unidad_educativa ILIKE '%' || p_filtro || '%')
     -- Familias sólo en su segmento; los demás son listas de trabajo con maestros.
     AND (u.tipo_cuenta = 'familia') = (p_segmento = 'familias')
     AND CASE p_segmento
           WHEN 'sin_creditos'  THEN COALESCE(u.creditos,0) = 0 AND u.rol <> 'admin'
           WHEN 'pocos_creditos' THEN COALESCE(u.creditos,0) BETWEEN 1 AND 2
           WHEN 'sin_pdc'       THEN a.pdcs_total = 0
           WHEN 'sin_descargar' THEN a.pdcs_total > 0 AND a.descargas = 0
           WHEN 'dormidos'      THEN u.created_at < now() - interval '14 days'
                                     AND (a.ultimo_pdc IS NULL OR a.ultimo_pdc < now() - interval '14 days')
           WHEN 'activos'       THEN a.ultimo_pdc >= now() - interval '7 days'
           WHEN 'compradores'   THEN a.creditos_comprados > 0
           WHEN 'nuevos'        THEN u.created_at >= now() - interval '7 days'
           ELSE true
         END
   ORDER BY
     CASE WHEN p_segmento IN ('sin_creditos','pocos_creditos','dormidos','sin_descargar')
          THEN a.pdcs_total ELSE 0 END DESC,
     u.created_at DESC
   LIMIT GREATEST(1, LEAST(p_limite, 500));
$function$;
