-- Pago y respaldo de cada familia importada (dueño, 16-11-2026).
--
-- El dueño cobra en mano o por QR fuera de la plataforma. En /admin → Importar
-- familias marca si cada familia le pagó o no y, si tiene, sube la foto del
-- respaldo. Es su registro: NO cierra el acceso de la familia (eso lo decide
-- el dueño aparte).
--
-- La foto va al bucket privado 'comprobantes', en la carpeta del admin
-- ({uid del admin}/invitaciones/...): las políticas de ese bucket ya dejan al
-- admin subir a su carpeta y leer todo. No hace falta tocar Storage.
--
-- QUITAR O BORRAR UN ACCESO YA CANJEADO (dueño, 16-11-2026): una familia que
-- entró por error o que ya no lo quiere.
--   • «Quitar acceso»: el pase de sus hijos vence ya. Los hijos y su avance
--     quedan en la cuenta del papá; «Devolver acceso» los abre otra vez.
--   • «Borrar todo»: borra a esos hijos de la cuenta del papá con todo su
--     avance (juegos, actividades, pagos del pase, por ON DELETE CASCADE) y la
--     invitación. No se puede deshacer. La cuenta del papá queda.
-- Para saber qué hijos son, la invitación guarda sus ids al canjear
-- (`hijo_ids`); las ya canjeadas se rellenan por la hora del canje.
--
-- Idempotente. Orden: primero el frontend, luego esto.

ALTER TABLE public.familia_invitaciones ADD COLUMN IF NOT EXISTS pagado boolean;      -- null = sin marcar
ALTER TABLE public.familia_invitaciones ADD COLUMN IF NOT EXISTS pagado_marcado timestamptz;
ALTER TABLE public.familia_invitaciones ADD COLUMN IF NOT EXISTS respaldo_path text;
ALTER TABLE public.familia_invitaciones ADD COLUMN IF NOT EXISTS hijo_ids uuid[] NOT NULL DEFAULT '{}';
ALTER TABLE public.familia_invitaciones ADD COLUMN IF NOT EXISTS acceso_quitado timestamptz;

-- Las ya canjeadas: sus hijos son los que esa cuenta creó en el minuto del canje.
UPDATE public.familia_invitaciones i
   SET hijo_ids = coalesce((SELECT array_agg(h.id) FROM public.familia_hijos h
                             WHERE h.padre_id = i.canjeado_por
                               AND h.creado BETWEEN i.canjeado - interval '1 minute'
                                                AND i.canjeado + interval '1 minute'), '{}')
 WHERE i.canjeado_por IS NOT NULL AND i.hijo_ids = '{}';

-- Canjear: igual que antes, y ahora anota los ids de los hijos creados.
CREATE OR REPLACE FUNCTION public.canjear_invitacion_familia(p_codigo text)
RETURNS SETOF public.familia_hijos
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE
  inv public.familia_invitaciones%ROWTYPE;
  yo uuid := auth.uid();
  e jsonb;
  nuevo uuid;
  ids uuid[] := '{}';
BEGIN
  IF yo IS NULL THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT * INTO inv FROM public.familia_invitaciones
   WHERE codigo = upper(regexp_replace(p_codigo, '[^A-Za-z0-9]', '', 'g'))
   FOR UPDATE;
  IF NOT FOUND THEN RETURN; END IF;
  IF inv.canjeado_por IS NOT NULL AND inv.canjeado_por <> yo THEN
    RAISE EXCEPTION 'invitacion_usada';
  END IF;
  IF inv.canjeado_por = yo THEN
    -- Volvió a tocar el enlace: sus hijos ya están (con o sin acceso).
    RETURN QUERY SELECT h.* FROM public.familia_hijos h
      WHERE h.padre_id = yo AND h.id = ANY (inv.hijo_ids) ORDER BY h.creado;
    RETURN;
  END IF;

  FOR e IN SELECT * FROM jsonb_array_elements(inv.hijos) LOOP
    INSERT INTO public.familia_hijos
      (padre_id, apodo, nivel, grado, paralelo, departamento, municipio, unidad_educativa, consentimiento)
    VALUES
      (yo, left(btrim(e->>'apodo'), 40), e->>'nivel', (e->>'grado')::smallint,
       left(coalesce(e->>'paralelo', ''), 3), inv.departamento, inv.municipio,
       inv.unidad_educativa, now())
    RETURNING id INTO nuevo;
    ids := ids || nuevo;
  END LOOP;

  PERFORM set_config('app.pase_familia', '1', true);
  UPDATE public.familia_hijos SET pase_hasta = inv.pagado_hasta WHERE id = ANY (ids);
  PERFORM set_config('app.pase_familia', '', true);

  UPDATE public.familia_invitaciones
     SET canjeado_por = yo, canjeado = now(), hijo_ids = ids
   WHERE codigo = inv.codigo;
  UPDATE public.users SET tipo_cuenta = 'familia'
   WHERE id = yo AND tipo_cuenta IS DISTINCT FROM 'familia'
     AND NOT EXISTS (SELECT 1 FROM public.pdcs p WHERE p.user_id = yo);

  RETURN QUERY SELECT h.* FROM public.familia_hijos h WHERE h.id = ANY (ids) ORDER BY h.creado;
END; $$;

-- Quitar (p_quitar = true) o devolver el acceso de los hijos de una invitación.
CREATE OR REPLACE FUNCTION public.admin_acceso_invitacion(p_codigo text, p_quitar boolean)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE inv public.familia_invitaciones%ROWTYPE;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT * INTO inv FROM public.familia_invitaciones WHERE codigo = p_codigo FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Invitación no encontrada'; END IF;
  PERFORM set_config('app.pase_familia', '1', true);
  UPDATE public.familia_hijos
     SET pase_hasta = CASE WHEN p_quitar THEN now() ELSE inv.pagado_hasta END
   WHERE id = ANY (inv.hijo_ids);
  PERFORM set_config('app.pase_familia', '', true);
  UPDATE public.familia_invitaciones
     SET acceso_quitado = CASE WHEN p_quitar THEN now() END
   WHERE codigo = p_codigo;
END; $$;

-- Borrar a los hijos de una invitación (con su avance) y la invitación.
CREATE OR REPLACE FUNCTION public.admin_borrar_acceso_invitacion(p_codigo text)
RETURNS integer LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE inv public.familia_invitaciones%ROWTYPE; n integer;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT * INTO inv FROM public.familia_invitaciones WHERE codigo = p_codigo FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Invitación no encontrada'; END IF;
  DELETE FROM public.familia_hijos
   WHERE id = ANY (inv.hijo_ids) AND padre_id = inv.canjeado_por;
  GET DIAGNOSTICS n = ROW_COUNT;
  DELETE FROM public.familia_invitaciones WHERE codigo = p_codigo;
  RETURN n;
END; $$;

CREATE OR REPLACE FUNCTION public.admin_pago_invitacion(p_codigo text, p_pagado boolean)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  UPDATE public.familia_invitaciones
     SET pagado = p_pagado, pagado_marcado = CASE WHEN p_pagado IS NULL THEN NULL ELSE now() END
   WHERE codigo = p_codigo;
END; $$;

CREATE OR REPLACE FUNCTION public.admin_respaldo_invitacion(p_codigo text, p_path text)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  UPDATE public.familia_invitaciones SET respaldo_path = p_path WHERE codigo = p_codigo;
END; $$;

-- La lista del admin ahora trae el pago y el respaldo (cambia lo que devuelve:
-- hay que borrarla y crearla de nuevo).
DROP FUNCTION IF EXISTS public.admin_invitaciones_familia();
CREATE FUNCTION public.admin_invitaciones_familia()
RETURNS TABLE (codigo text, tutor text, celular text, monto numeric, hijos jsonb,
               unidad_educativa text, creado timestamptz, enviado timestamptz,
               canjeado timestamptz, padre text, email text,
               pagado boolean, pagado_marcado timestamptz, respaldo_path text,
               acceso_quitado timestamptz, hijos_en_cuenta integer)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $$
  SELECT i.codigo, i.tutor, i.celular, i.monto, i.hijos, i.unidad_educativa,
         i.creado, i.enviado, i.canjeado, u.nombre_completo, u.email,
         i.pagado, i.pagado_marcado, i.respaldo_path,
         i.acceso_quitado, coalesce(array_length(i.hijo_ids, 1), 0)
    FROM public.familia_invitaciones i
    LEFT JOIN public.users u ON u.id = i.canjeado_por
   WHERE public.is_admin()
   ORDER BY i.creado DESC, i.tutor
   LIMIT 1000
$$;

REVOKE ALL ON FUNCTION public.admin_pago_invitacion(text, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_respaldo_invitacion(text, text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_invitaciones_familia() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_acceso_invitacion(text, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_borrar_acceso_invitacion(text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.canjear_invitacion_familia(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_acceso_invitacion(text, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_borrar_acceso_invitacion(text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.canjear_invitacion_familia(text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_pago_invitacion(text, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_respaldo_invitacion(text, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_invitaciones_familia() TO authenticated;
