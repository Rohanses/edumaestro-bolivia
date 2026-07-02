-- ════════════════════════════════════════════════════════════════════
-- Créditos: carga manual del admin + bienvenida ÚNICA por correo
-- ════════════════════════════════════════════════════════════════════
-- (2026-07-02, segunda parte del modelo de créditos)
--   A) admin_sumar_creditos(user, cantidad): el admin recarga (o descuenta)
--      créditos a cualquier usuario SIN comprobante, de forma atómica.
--   B) Cierra el hueco de "borrar cuenta y re-registrarse = otros 2 gratis":
--      se registra un hash del correo la primera vez que recibe bienvenida;
--      si ese correo vuelve a registrarse, entra con 0 créditos.
-- Idempotente. Aplicar en el SQL Editor de Supabase.
-- ════════════════════════════════════════════════════════════════════

-- ── A. Carga manual de créditos (solo admin, atómica) ────────────────
CREATE OR REPLACE FUNCTION public.admin_sumar_creditos(p_user_id uuid, p_cantidad integer)
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_saldo integer;
BEGIN
  IF NOT public.is_admin() THEN
    RAISE EXCEPTION 'No autorizado';
  END IF;
  IF p_cantidad IS NULL OR p_cantidad = 0 OR abs(p_cantidad) > 1000 THEN
    RAISE EXCEPTION 'cantidad_invalida';
  END IF;

  UPDATE public.users
     SET creditos = GREATEST(0, COALESCE(creditos, 0) + p_cantidad)
   WHERE id = p_user_id
  RETURNING creditos INTO v_saldo;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'usuario_no_encontrado';
  END IF;
  RETURN v_saldo;
END;
$$;
GRANT EXECUTE ON FUNCTION public.admin_sumar_creditos(uuid, integer) TO authenticated;

-- ── B. Bienvenida única por correo ───────────────────────────────────
-- Guarda un hash (md5) del correo, NO el correo: sobrevive a la eliminación
-- de la cuenta sin retener el dato personal en claro.
CREATE TABLE IF NOT EXISTS public.bienvenidas_otorgadas (
  email_hash  text PRIMARY KEY,
  otorgada_at timestamptz NOT NULL DEFAULT now()
);
-- Sin policies: solo la tocan funciones SECURITY DEFINER (nadie la lee/escribe
-- por la API).
ALTER TABLE public.bienvenidas_otorgadas ENABLE ROW LEVEL SECURITY;

-- Los usuarios ACTUALES ya recibieron su bienvenida → registrarlos.
INSERT INTO public.bienvenidas_otorgadas (email_hash)
SELECT md5(lower(email)) FROM public.users WHERE COALESCE(email, '') <> ''
ON CONFLICT DO NOTHING;

-- La bienvenida ahora la decide handle_new_user (no el DEFAULT de la columna).
ALTER TABLE public.users ALTER COLUMN creditos SET DEFAULT 0;

-- handle_new_user: 2 créditos SOLO la primera vez que ese correo se registra.
-- (Conserva la lectura del nombre de Google: full_name / name.)
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
DECLARE
  v_hash     text := md5(lower(COALESCE(new.email, '')));
  v_creditos integer := 0;
BEGIN
  IF COALESCE(new.email, '') <> '' AND NOT EXISTS (
    SELECT 1 FROM public.bienvenidas_otorgadas WHERE email_hash = v_hash
  ) THEN
    v_creditos := 2;
    INSERT INTO public.bienvenidas_otorgadas (email_hash) VALUES (v_hash)
    ON CONFLICT DO NOTHING;
  END IF;

  INSERT INTO public.users (id, nombre_completo, email, creditos)
  VALUES (
    new.id,
    COALESCE(
      NULLIF(new.raw_user_meta_data->>'nombre_completo', ''),
      NULLIF(new.raw_user_meta_data->>'full_name', ''),
      NULLIF(new.raw_user_meta_data->>'name', ''),
      ''
    ),
    COALESCE(new.email, ''),
    v_creditos
  );
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
