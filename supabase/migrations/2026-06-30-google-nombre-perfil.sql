-- ════════════════════════════════════════════════════════════════════
-- Autocompletar el nombre del perfil al entrar con Google
-- ════════════════════════════════════════════════════════════════════
-- El registro con Google (OAuth) NO entrega el nombre en 'nombre_completo'
-- sino en 'full_name' / 'name' del metadata. Antes el trigger solo leía
-- 'nombre_completo', así que los usuarios de Google quedaban SIN nombre.
-- Esta migración:
--   1) Reemplaza handle_new_user para leer también full_name / name.
--   2) Rellena (backfill) el nombre vacío de usuarios ya existentes.
-- Idempotente. Aplicar en Supabase.
-- ════════════════════════════════════════════════════════════════════

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.users (id, nombre_completo, email)
  VALUES (
    new.id,
    COALESCE(
      NULLIF(new.raw_user_meta_data->>'nombre_completo', ''),
      NULLIF(new.raw_user_meta_data->>'full_name', ''),
      NULLIF(new.raw_user_meta_data->>'name', ''),
      ''
    ),
    COALESCE(new.email, '')
  );
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Backfill: usuarios existentes con nombre vacío (típicamente los de Google).
UPDATE public.users u
SET nombre_completo = COALESCE(
  NULLIF(au.raw_user_meta_data->>'full_name', ''),
  NULLIF(au.raw_user_meta_data->>'name', ''),
  u.nombre_completo
)
FROM auth.users au
WHERE au.id = u.id AND COALESCE(u.nombre_completo, '') = '';
