-- Prueba local de 2026-12-28-registro-errores.sql. Postgres vacío, nunca producción:
--   PSQL="psql -h /tmp/pg -p 5499 -U postgres" sh scripts/probar-sql-errores.sh
\set ON_ERROR_STOP 1
CREATE SCHEMA IF NOT EXISTS auth;
CREATE OR REPLACE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS
  $$ SELECT nullif(current_setting('prueba.uid', true), '')::uuid $$;
DO $$ BEGIN CREATE ROLE authenticated; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE anon; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
GRANT USAGE ON SCHEMA public, auth TO authenticated, anon;
CREATE TABLE public.users (id uuid PRIMARY KEY, rol text DEFAULT 'docente');
INSERT INTO public.users VALUES
  ('00000000-0000-0000-0000-00000000000a', 'docente'), ('00000000-0000-0000-0000-0000000000ad', 'admin');
CREATE FUNCTION public.is_admin() RETURNS boolean LANGUAGE sql SECURITY DEFINER STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM public.users WHERE id = auth.uid() AND rol = 'admin') $$;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO authenticated, anon;
-- casos
DO $$
DECLARE n int;
BEGIN
  -- Sin sesión (error en el login) se puede registrar.
  SET LOCAL ROLE anon;
  PERFORM public.registrar_error('TypeError: x', 'pila', '/login', 'pdcfaster', 'v1', 'Chrome');
  -- Pero no escribir directo ni leer.
  BEGIN
    INSERT INTO public.app_errores (mensaje) VALUES ('directo');
    RAISE EXCEPTION 'FALLA: anon insertó directo';
  EXCEPTION WHEN insufficient_privilege THEN NULL;
  END;
  RESET ROLE;
  -- Un docente registra, pero no ve nada.
  SET LOCAL ROLE authenticated;
  PERFORM set_config('prueba.uid', '00000000-0000-0000-0000-00000000000a', true);
  PERFORM public.registrar_error(repeat('m', 900), '', '/cuaderno', 'otro', '', '');
  PERFORM public.registrar_error('   ', '', '/', 'chispa', '', '');
  SELECT count(*) INTO n FROM public.app_errores;
  IF n <> 0 THEN RAISE EXCEPTION 'FALLA: el docente ve errores'; END IF;
  -- El admin ve los dos (el vacío no entró) y lo largo está cortado.
  PERFORM set_config('prueba.uid', '00000000-0000-0000-0000-0000000000ad', true);
  SELECT count(*) INTO n FROM public.app_errores;
  IF n <> 2 THEN RAISE EXCEPTION 'FALLA: el admin ve % errores', n; END IF;
  SELECT max(length(mensaje)) INTO n FROM public.app_errores;
  IF n <> 300 THEN RAISE EXCEPTION 'FALLA: no cortó el mensaje (%)', n; END IF;
  SELECT count(*) INTO n FROM public.app_errores WHERE sitio = 'pdcfaster';
  IF n <> 2 THEN RAISE EXCEPTION 'FALLA: sitio desconocido no quedó pdcfaster'; END IF;
  RESET ROLE;
  RAISE NOTICE 'registro-errores: todo bien';
END $$;
