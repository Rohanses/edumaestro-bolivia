-- Avisos al celular de CHISPA (propuesta 2 de nuevas tecnologías, 28-12-2026).
--
-- Orden: primero publicar la app (PR) y desplegar la función avisos-familia
-- con verify_jwt = false; después esta migración. Hasta que exista la clave
-- pública, la app no ofrece los avisos.
--
-- Qué crea:
--   push_claves         una sola fila: claves VAPID (las crea la función la
--                       primera vez) y el secreto con que la tarea programada
--                       llama a la función. Sin políticas: sólo el service role.
--   push_suscripciones  un celular por fila; cada usuario ve sólo las suyas.
--   push_clave_publica()  la clave pública para suscribirse (no es secreta).
--   push_suscribir / push_desuscribir  si el celular ya estaba con otra
--                       cuenta (celular compartido), pasa a la cuenta actual.
--   una tarea de pg_cron cada hora en punto que llama a la función.

CREATE TABLE IF NOT EXISTS public.push_claves (
  id       smallint PRIMARY KEY DEFAULT 1 CHECK (id = 1),
  publica  text,
  privada  text,
  secreto  text NOT NULL DEFAULT replace(gen_random_uuid()::text || gen_random_uuid()::text, '-', '')
);
INSERT INTO public.push_claves (id) VALUES (1) ON CONFLICT (id) DO NOTHING;
ALTER TABLE public.push_claves ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.push_claves FROM anon, authenticated;

CREATE TABLE IF NOT EXISTS public.push_suscripciones (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id    uuid NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
  endpoint      text NOT NULL UNIQUE CHECK (endpoint ~ '^https://' AND char_length(endpoint) <= 1000),
  p256dh        text NOT NULL CHECK (char_length(p256dh) BETWEEN 20 AND 200),
  auth          text NOT NULL CHECK (char_length(auth) BETWEEN 8 AND 100),
  hora          smallint NOT NULL DEFAULT 18 CHECK (hora BETWEEN 0 AND 23),
  activa        boolean NOT NULL DEFAULT true,
  ultimo_envio  date,
  creado        timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS push_suscripciones_hora_idx ON public.push_suscripciones (hora) WHERE activa;
CREATE INDEX IF NOT EXISTS push_suscripciones_usuario_idx ON public.push_suscripciones (usuario_id);
ALTER TABLE public.push_suscripciones ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS push_suscripciones_propias ON public.push_suscripciones;
CREATE POLICY push_suscripciones_propias ON public.push_suscripciones
  FOR ALL TO authenticated
  USING (usuario_id = auth.uid())
  WITH CHECK (usuario_id = auth.uid());

CREATE OR REPLACE FUNCTION public.push_clave_publica()
RETURNS text
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$ SELECT publica FROM public.push_claves WHERE id = 1 $$;
REVOKE ALL ON FUNCTION public.push_clave_publica() FROM public;
GRANT EXECUTE ON FUNCTION public.push_clave_publica() TO authenticated;

CREATE OR REPLACE FUNCTION public.push_suscribir(p_endpoint text, p_p256dh text, p_auth text, p_hora smallint)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF auth.uid() IS NULL THEN
    RAISE EXCEPTION 'sin sesión';
  END IF;
  INSERT INTO public.push_suscripciones (usuario_id, endpoint, p256dh, auth, hora, activa)
  VALUES (auth.uid(), p_endpoint, p_p256dh, p_auth, p_hora, true)
  ON CONFLICT (endpoint) DO UPDATE
    SET usuario_id = auth.uid(), p256dh = EXCLUDED.p256dh, auth = EXCLUDED.auth,
        hora = EXCLUDED.hora, activa = true;
END
$$;
REVOKE ALL ON FUNCTION public.push_suscribir(text, text, text, smallint) FROM public;
GRANT EXECUTE ON FUNCTION public.push_suscribir(text, text, text, smallint) TO authenticated;

-- Sólo el dueño de la suscripción la puede quitar (por eso no es SECURITY DEFINER).
CREATE OR REPLACE FUNCTION public.push_desuscribir(p_endpoint text)
RETURNS void
LANGUAGE sql
SECURITY INVOKER
SET search_path = public
AS $$ DELETE FROM public.push_suscripciones WHERE endpoint = p_endpoint AND usuario_id = auth.uid() $$;
REVOKE ALL ON FUNCTION public.push_desuscribir(text) FROM public;
GRANT EXECUTE ON FUNCTION public.push_desuscribir(text) TO authenticated;

-- La tarea de cada hora. pg_net hace la llamada sin esperar la respuesta.
CREATE EXTENSION IF NOT EXISTS pg_net WITH SCHEMA extensions;
CREATE EXTENSION IF NOT EXISTS pg_cron;

SELECT cron.unschedule(jobid) FROM cron.job WHERE jobname = 'avisos-familia';
SELECT cron.schedule(
  'avisos-familia',
  '0 * * * *',
  $$
  SELECT net.http_post(
    url := 'https://rxoytgfxibpdzdxgynkb.supabase.co/functions/v1/avisos-familia',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'x-aviso-secreto', (SELECT secreto FROM public.push_claves WHERE id = 1)
    ),
    body := '{}'::jsonb,
    timeout_milliseconds := 60000
  );
  $$
);
