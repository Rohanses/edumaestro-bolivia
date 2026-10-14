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
