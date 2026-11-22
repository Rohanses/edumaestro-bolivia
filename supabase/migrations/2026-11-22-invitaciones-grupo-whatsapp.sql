-- Grupo de WhatsApp de las familias (dueño, 22-11-2026).
--
-- En /admin → Importar familias, aparte de la invitación con el código, el
-- dueño manda a cada familia el enlace del grupo de WhatsApp y anota quién ya
-- está en el grupo y quién no. WhatsApp no avisa quién se unió: la marca la
-- pone el dueño a mano.
--   • grupo_enviado: cuándo se le mandó el enlace del grupo.
--   • en_grupo: true = está, false = no está, null = sin marcar.
-- El enlace mismo vive en app_config ('familia_grupo_whatsapp'): no hace falta
-- columna. Las marcas NO van en app_config porque esa tabla la leen todos los
-- usuarios con sesión, y la invitación lleva el código y el celular.
--
-- Idempotente. Orden: primero el frontend, luego esto.

ALTER TABLE public.familia_invitaciones ADD COLUMN IF NOT EXISTS grupo_enviado timestamptz;
ALTER TABLE public.familia_invitaciones ADD COLUMN IF NOT EXISTS en_grupo boolean;

CREATE OR REPLACE FUNCTION public.admin_grupo_invitacion(p_codigo text, p_enviado boolean, p_en_grupo boolean)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  -- p_enviado: true marca ahora (sin pisar la primera vez), null no lo toca.
  -- p_en_grupo: siempre se guarda lo que llega (null = sin marcar).
  UPDATE public.familia_invitaciones
     SET grupo_enviado = CASE WHEN p_enviado THEN coalesce(grupo_enviado, now()) ELSE grupo_enviado END,
         en_grupo = CASE WHEN p_enviado IS NULL THEN p_en_grupo ELSE en_grupo END
   WHERE codigo = p_codigo;
END; $$;

-- La lista del admin ahora trae el grupo (cambia lo que devuelve: hay que
-- borrarla y crearla de nuevo).
DROP FUNCTION IF EXISTS public.admin_invitaciones_familia();
CREATE FUNCTION public.admin_invitaciones_familia()
RETURNS TABLE (codigo text, tutor text, celular text, monto numeric, hijos jsonb,
               unidad_educativa text, creado timestamptz, enviado timestamptz,
               canjeado timestamptz, padre text, email text,
               pagado boolean, pagado_marcado timestamptz, respaldo_path text,
               acceso_quitado timestamptz, hijos_en_cuenta integer,
               grupo_enviado timestamptz, en_grupo boolean)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $$
  SELECT i.codigo, i.tutor, i.celular, i.monto, i.hijos, i.unidad_educativa,
         i.creado, i.enviado, i.canjeado, u.nombre_completo, u.email,
         i.pagado, i.pagado_marcado, i.respaldo_path,
         i.acceso_quitado, coalesce(array_length(i.hijo_ids, 1), 0),
         i.grupo_enviado, i.en_grupo
    FROM public.familia_invitaciones i
    LEFT JOIN public.users u ON u.id = i.canjeado_por
   WHERE public.is_admin()
   ORDER BY i.creado DESC, i.tutor
   LIMIT 1000
$$;

REVOKE ALL ON FUNCTION public.admin_grupo_invitacion(text, boolean, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_invitaciones_familia() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_grupo_invitacion(text, boolean, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_invitaciones_familia() TO authenticated;
