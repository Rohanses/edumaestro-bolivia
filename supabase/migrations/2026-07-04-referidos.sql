-- ════════════════════════════════════════════════════════════════════
-- Programa de referidos: "Invita a un colega y gana 1 crédito"
-- ════════════════════════════════════════════════════════════════════
-- MODELO: cada usuario tiene un código (users.ref_codigo). El invitado se
-- registra con pdcfaster.com/register?ref=CODIGO → queda users.referido_por.
-- Cuando el invitado GUARDA SU PRIMER PDC (o sea: gastó un crédito real, no
-- es una cuenta fantasma), el padrino gana +1 crédito, una sola vez por
-- invitado (users.recompensa_referido_at lo marca).
--
-- ANTI-ABUSO: la recompensa exige que el invitado consuma un crédito propio
-- (registrarse en cadena no paga nada), y la bienvenida única por correo
-- (bienvenidas_otorgadas) ya impide reciclar correos.
--
-- PRERREQUISITO: 2026-07-02-creditos*.sql (señal app.gasto_credito y
-- bienvenida única). Reemplaza handle_new_user CONSERVANDO su lógica.
-- Idempotente.
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Columnas ─────────────────────────────────────────────────────
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS ref_codigo text,
  ADD COLUMN IF NOT EXISTS referido_por uuid REFERENCES public.users(id) ON DELETE SET NULL,
  ADD COLUMN IF NOT EXISTS recompensa_referido_at timestamptz;

CREATE UNIQUE INDEX IF NOT EXISTS uq_users_ref_codigo ON public.users (ref_codigo);
CREATE INDEX IF NOT EXISTS idx_users_referido_por ON public.users (referido_por);

-- ── 2. Generador de códigos (8 caracteres legibles, único) ──────────
CREATE OR REPLACE FUNCTION public.generar_ref_codigo()
RETURNS text
LANGUAGE plpgsql
AS $$
DECLARE v text;
BEGIN
  LOOP
    v := upper(substr(md5(gen_random_uuid()::text), 1, 8));
    EXIT WHEN NOT EXISTS (SELECT 1 FROM public.users WHERE ref_codigo = v);
  END LOOP;
  RETURN v;
END;
$$;

-- Backfill para las cuentas existentes.
UPDATE public.users SET ref_codigo = public.generar_ref_codigo() WHERE ref_codigo IS NULL;

-- ── 3. handle_new_user: bienvenida única + código propio + padrino ──
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
DECLARE
  v_hash     text := md5(lower(COALESCE(new.email, '')));
  v_creditos integer := 0;
  v_padrino  uuid;
BEGIN
  -- Bienvenida: 2 créditos SOLO la primera vez que ese correo se registra.
  IF COALESCE(new.email, '') <> '' AND NOT EXISTS (
    SELECT 1 FROM public.bienvenidas_otorgadas WHERE email_hash = v_hash
  ) THEN
    v_creditos := 2;
    INSERT INTO public.bienvenidas_otorgadas (email_hash) VALUES (v_hash)
    ON CONFLICT DO NOTHING;
  END IF;

  -- Padrino: código de referido que llegó en los metadatos del registro.
  SELECT id INTO v_padrino
  FROM public.users
  WHERE ref_codigo = upper(trim(COALESCE(new.raw_user_meta_data->>'ref_codigo', '')))
  LIMIT 1;

  INSERT INTO public.users (id, nombre_completo, email, creditos, ref_codigo, referido_por)
  VALUES (
    new.id,
    COALESCE(
      NULLIF(new.raw_user_meta_data->>'nombre_completo', ''),
      NULLIF(new.raw_user_meta_data->>'full_name', ''),
      NULLIF(new.raw_user_meta_data->>'name', ''),
      ''
    ),
    COALESCE(new.email, ''),
    v_creditos,
    public.generar_ref_codigo(),
    v_padrino
  );
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ── 4. Recompensa: +1 crédito al padrino con el PRIMER PDC del invitado ──
CREATE OR REPLACE FUNCTION public.premiar_referido()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_padrino    uuid;
  v_recompensa timestamptz;
BEGIN
  SELECT referido_por, recompensa_referido_at INTO v_padrino, v_recompensa
  FROM users WHERE id = NEW.user_id;

  IF v_padrino IS NULL OR v_recompensa IS NOT NULL THEN
    RETURN NEW;
  END IF;
  -- Sólo el primer PDC guardado (este AFTER INSERT ya lo cuenta).
  IF (SELECT count(*) FROM pdcs WHERE user_id = NEW.user_id) > 1 THEN
    RETURN NEW;
  END IF;

  -- proteger_rol_plan congela `creditos` para no-admins salvo esta señal
  -- (la misma que usa el gate al descontar).
  PERFORM set_config('app.gasto_credito', '1', true);
  UPDATE users SET creditos = creditos + 1 WHERE id = v_padrino;
  UPDATE users SET recompensa_referido_at = now() WHERE id = NEW.user_id;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_premiar_referido ON public.pdcs;
CREATE TRIGGER trg_premiar_referido
  AFTER INSERT ON public.pdcs
  FOR EACH ROW EXECUTE FUNCTION public.premiar_referido();

-- ── 5. RPC para la UI: mi código y mis conteos ──────────────────────
CREATE OR REPLACE FUNCTION public.mis_referidos()
RETURNS jsonb
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE resultado jsonb;
BEGIN
  SELECT jsonb_build_object(
    'codigo',      (SELECT ref_codigo FROM users WHERE id = auth.uid()),
    'registrados', (SELECT count(*) FROM users WHERE referido_por = auth.uid()),
    'premiados',   (SELECT count(*) FROM users
                     WHERE referido_por = auth.uid() AND recompensa_referido_at IS NOT NULL)
  ) INTO resultado;
  RETURN resultado;
END;
$$;
GRANT EXECUTE ON FUNCTION public.mis_referidos() TO authenticated;
