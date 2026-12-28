-- Prueba local de 2026-12-28-avisos-familia.sql (sin pg_cron ni pg_net: esa
-- parte la corre sólo Supabase). Postgres vacío, nunca producción:
--   PSQL="psql -h /tmp/pg -p 5499 -U postgres" sh scripts/probar-sql-avisos.sh
\set ON_ERROR_STOP 1
CREATE SCHEMA IF NOT EXISTS auth;
CREATE OR REPLACE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS
  $$ SELECT nullif(current_setting('prueba.uid', true), '')::uuid $$;
DO $$ BEGIN CREATE ROLE authenticated; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
DO $$ BEGIN CREATE ROLE anon; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
GRANT USAGE ON SCHEMA public, auth TO authenticated, anon;
CREATE TABLE public.users (id uuid PRIMARY KEY);
INSERT INTO public.users VALUES
  ('00000000-0000-0000-0000-00000000000a'), ('00000000-0000-0000-0000-00000000000b');
-- Como Supabase: toda tabla nueva nace con permisos para la app (la RLS decide).
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO authenticated, anon;
-- casos
DO $$
DECLARE n int; v text;
BEGIN
  -- Nadie de la app lee las claves.
  SET LOCAL ROLE authenticated;
  PERFORM set_config('prueba.uid', '00000000-0000-0000-0000-00000000000a', true);
  BEGIN
    SELECT secreto INTO v FROM public.push_claves;
    RAISE EXCEPTION 'FALLA: authenticated leyó push_claves';
  EXCEPTION WHEN insufficient_privilege THEN NULL;
  END;
  -- La clave pública sí (todavía vacía).
  IF public.push_clave_publica() IS NOT NULL THEN RAISE EXCEPTION 'FALLA: clave antes de tiempo'; END IF;
  -- A se suscribe.
  PERFORM public.push_suscribir('https://push.example/1', repeat('p', 40), repeat('a', 16), 19::smallint);
  SELECT count(*) INTO n FROM public.push_suscripciones;
  IF n <> 1 THEN RAISE EXCEPTION 'FALLA: A no ve su suscripción'; END IF;
  -- B no ve la de A, pero si usa el mismo celular, pasa a su cuenta.
  PERFORM set_config('prueba.uid', '00000000-0000-0000-0000-00000000000b', true);
  SELECT count(*) INTO n FROM public.push_suscripciones;
  IF n <> 0 THEN RAISE EXCEPTION 'FALLA: B ve la suscripción de A'; END IF;
  PERFORM public.push_desuscribir('https://push.example/1');
  RESET ROLE;
  SELECT count(*) INTO n FROM public.push_suscripciones;
  IF n <> 1 THEN RAISE EXCEPTION 'FALLA: B borró la suscripción de A'; END IF;
  SET LOCAL ROLE authenticated;
  PERFORM public.push_suscribir('https://push.example/1', repeat('q', 40), repeat('b', 16), 18::smallint);
  SELECT count(*) INTO n FROM public.push_suscripciones;
  IF n <> 1 THEN RAISE EXCEPTION 'FALLA: el celular no pasó a B'; END IF;
  -- Una dirección que no es https no entra.
  BEGIN
    PERFORM public.push_suscribir('http://malo', repeat('p', 40), repeat('a', 16), 18::smallint);
    RAISE EXCEPTION 'FALLA: aceptó http';
  EXCEPTION WHEN check_violation THEN NULL;
  END;
  RESET ROLE;
  RAISE NOTICE 'avisos-familia: todo bien';
END $$;
