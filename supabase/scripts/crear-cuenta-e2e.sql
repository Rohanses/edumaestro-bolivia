-- CÓMO SE EJECUTA. La contraseña NO está escrita aquí: se pasa como variable,
-- porque este archivo está versionado y la cuenta es real.
--
--   psql "$DATABASE_URL" -v password_e2e="$E2E_PASSWORD" \n--        -f supabase/scripts/crear-cuenta-e2e.sql
--
-- Desde el editor SQL de Supabase, que no admite variables, sustituye a mano
-- :'password_e2e' por la contraseña entrecomillada y NO guardes esa versión.
--
-- Cuenta dedicada para las pruebas E2E (Playwright). Idempotente.
-- Email confirmado de fábrica (no hay OTP en tests) y plan Pro hasta 2099:
-- genera PDCs sin consumir créditos ni ensuciar la contabilidad.
DO $$
DECLARE
  uid uuid;
BEGIN
  SELECT id INTO uid FROM auth.users WHERE email = 'e2e.playwright@pdcfaster.com';

  IF uid IS NULL THEN
    uid := gen_random_uuid();
    INSERT INTO auth.users (
      instance_id, id, aud, role, email, encrypted_password,
      email_confirmed_at, created_at, updated_at,
      raw_app_meta_data, raw_user_meta_data,
      confirmation_token, recovery_token, email_change,
      email_change_token_new, email_change_token_current
    ) VALUES (
      '00000000-0000-0000-0000-000000000000', uid, 'authenticated', 'authenticated',
      'e2e.playwright@pdcfaster.com',
      crypt(:'password_e2e', gen_salt('bf')),
      now(), now(), now(),
      '{"provider":"email","providers":["email"]}'::jsonb,
      '{"nombre_completo":"Cuenta de pruebas E2E","terminos_version":"1.2","acepto_terminos_at":"2026-07-25T00:00:00Z","ref_codigo":""}'::jsonb,
      '', '', '', '', ''
    );
    INSERT INTO auth.identities (
      id, user_id, provider_id, identity_data, provider,
      last_sign_in_at, created_at, updated_at
    ) VALUES (
      gen_random_uuid(), uid, uid::text,
      jsonb_build_object('sub', uid::text, 'email', 'e2e.playwright@pdcfaster.com', 'email_verified', true),
      'email', now(), now(), now()
    );
  END IF;

  -- Datos de perfil (rol/plan los protege el trigger trg_proteger_rol_plan;
  -- no se pueden cambiar por UPDATE directo, y no hace falta: basta con créditos).
  UPDATE public.users
     SET nombre_completo = 'Cuenta de pruebas E2E',
         distrito = 'Distrito E2E', unidad_educativa = 'U.E. de Pruebas'
   WHERE id = uid;

  -- Créditos abundantes para que el flujo de guardar PDC no se agote entre
  -- corridas. `app.gasto_credito=1` es el escape previsto por proteger_rol_plan()
  -- para operaciones de crédito autorizadas (la misma vía que la recarga real).
  PERFORM set_config('app.gasto_credito', '1', true);
  UPDATE public.users SET creditos = 9999 WHERE id = uid;
END $$;
