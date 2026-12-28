-- Registro de errores de la app (propuesta 6 de nuevas tecnologías, 28-12-2026).
--
-- Orden: primero esta migración o la app, da igual: sin la función, la app
-- falla en silencio al registrar y /admin → Errores dice que falta la tabla.
--
-- app_errores guarda mensaje, pila, pantalla, sitio, versión y navegador; nunca
-- datos del PDC, del cuaderno ni de estudiantes (lib/registroErrores.js los
-- limpia antes de mandar). Escribe cualquiera (también sin sesión: el error
-- puede pasar en el login) SÓLO por registrar_error(), que corta los largos y
-- borra lo de más de 30 días. Lee sólo el admin.

CREATE TABLE IF NOT EXISTS public.app_errores (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  creado     timestamptz NOT NULL DEFAULT now(),
  usuario_id uuid,
  sitio      text NOT NULL DEFAULT 'pdcfaster',
  ruta       text NOT NULL DEFAULT '',
  mensaje    text NOT NULL,
  pila       text NOT NULL DEFAULT '',
  version    text NOT NULL DEFAULT '',
  navegador  text NOT NULL DEFAULT ''
);
CREATE INDEX IF NOT EXISTS app_errores_creado_idx ON public.app_errores (creado DESC);
ALTER TABLE public.app_errores ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.app_errores FROM anon, authenticated;
GRANT SELECT ON public.app_errores TO authenticated;

DROP POLICY IF EXISTS app_errores_admin_lee ON public.app_errores;
CREATE POLICY app_errores_admin_lee ON public.app_errores
  FOR SELECT TO authenticated
  USING (public.is_admin());

CREATE OR REPLACE FUNCTION public.registrar_error(
  p_mensaje text, p_pila text, p_ruta text, p_sitio text, p_version text, p_navegador text
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF coalesce(btrim(p_mensaje), '') = '' THEN
    RETURN;
  END IF;
  -- Freno: si un error se repite en bucle en muchos celulares, como mucho
  -- 2000 filas por hora (una tabla gigante no ayuda a nadie).
  IF (SELECT count(*) FROM public.app_errores WHERE creado > now() - interval '1 hour') >= 2000 THEN
    RETURN;
  END IF;
  INSERT INTO public.app_errores (usuario_id, sitio, ruta, mensaje, pila, version, navegador)
  VALUES (
    auth.uid(),
    CASE WHEN p_sitio = 'chispa' THEN 'chispa' ELSE 'pdcfaster' END,
    left(coalesce(p_ruta, ''), 200),
    left(p_mensaje, 300),
    left(coalesce(p_pila, ''), 1500),
    left(coalesce(p_version, ''), 40),
    left(coalesce(p_navegador, ''), 250)
  );
  DELETE FROM public.app_errores WHERE creado < now() - interval '30 days';
END
$$;
REVOKE ALL ON FUNCTION public.registrar_error(text, text, text, text, text, text) FROM public;
GRANT EXECUTE ON FUNCTION public.registrar_error(text, text, text, text, text, text) TO anon, authenticated;
