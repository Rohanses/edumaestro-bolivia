-- Recuperar maestros que dejaron la app (29-12-2026, /admin → Recuperar).
--
-- POR QUÉ. En octubre, de 24 maestros que abrieron el Cuaderno, 20 se fueron
-- sin cargar su lista, y la mayoría de los que se registran prueban y no
-- vuelven. El panel de Usuarios ya tiene segmentos, pero no dice a quién
-- escribirle ESTA semana ni qué decirle, y no recuerda a quién ya se le
-- escribió: el dueño terminaba mandando dos veces el mismo mensaje.
--
-- QUÉ HACE.
--   1) Tabla maestros_contactos: a quién se le escribió, por qué y cuándo.
--      Sólo el admin lee y escribe (por las dos funciones de abajo).
--   2) admin_recuperar_maestros(): la lista de la semana, cada maestro en UN
--      solo motivo (el más fuerte), sin los que ya se escribió en 30 días
--      salvo que se pidan.
--   3) admin_marcar_contactado(): «Ya le escribí» / deshacer.
--
-- Orden de despliegue: primero el frontend, después esta migración (como
-- siempre). Sin la migración, la pestaña avisa que falta y no rompe nada.
-- Idempotente.

CREATE TABLE IF NOT EXISTS public.maestros_contactos (
  id          bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id     uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  motivo      text NOT NULL CHECK (char_length(motivo) BETWEEN 1 AND 40),
  contactado  timestamptz NOT NULL DEFAULT now(),
  admin_id    uuid DEFAULT auth.uid()
);
CREATE INDEX IF NOT EXISTS maestros_contactos_user_idx
  ON public.maestros_contactos (user_id, contactado DESC);

ALTER TABLE public.maestros_contactos ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.maestros_contactos FROM anon, authenticated;
GRANT SELECT ON public.maestros_contactos TO authenticated;
DROP POLICY IF EXISTS maestros_contactos_admin_lee ON public.maestros_contactos;
CREATE POLICY maestros_contactos_admin_lee ON public.maestros_contactos
  FOR SELECT TO authenticated USING (public.is_admin());

-- Los motivos, en orden de prioridad (un maestro sale sólo en el primero que
-- cumple):
--   compro_se_fue      pagó créditos alguna vez y no hace nada hace 21+ días
--                      (hasta 180: más atrás ya no se acuerda de la app).
--   cuaderno_sin_lista abrió el Cuaderno y nunca cargó a sus estudiantes
--                      (abierto hace 2+ días, para dejarle probar tranquilo).
--   sin_primer_pdc     se registró hace 2 a 30 días y no guardó ningún PDC.
--   dejo_los_pdc       hizo 2+ PDC y el último fue hace 30 a 120 días.
CREATE OR REPLACE FUNCTION public.admin_recuperar_maestros(
  p_incluir_contactados boolean DEFAULT false)
RETURNS TABLE (
  id uuid, nombre_completo text, email text, telefono text,
  unidad_educativa text, created_at timestamptz,
  motivo text, pdcs_total bigint, ultimo_uso timestamptz,
  creditos integer, creditos_comprados bigint, contactado timestamptz
)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $function$
  WITH base AS (
    SELECT u.id, u.nombre_completo, u.email, u.telefono, u.unidad_educativa,
           u.created_at, COALESCE(u.creditos, 0) AS creditos,
           (SELECT count(*) FROM pdcs p WHERE p.user_id = u.id) AS pdcs_total,
           (SELECT max(p.created_at) FROM pdcs p WHERE p.user_id = u.id) AS ultimo_pdc,
           (SELECT max(e.created_at) FROM eventos_uso e WHERE e.user_id = u.id) AS ultimo_evento,
           (SELECT COALESCE(sum(m.cantidad), 0) FROM creditos_movimientos m
             WHERE m.user_id = u.id AND m.cantidad > 0
               AND m.tipo IN ('aprobacion_comprobante','anticipo_comprobante','venta_directa')
           ) AS creditos_comprados,
           (SELECT min(e.created_at) FROM eventos_uso e
             WHERE e.user_id = u.id AND e.evento = 'cuaderno_abierto') AS cuaderno_desde,
           EXISTS (SELECT 1 FROM eventos_uso e
                    WHERE e.user_id = u.id
                      AND e.evento IN ('cuaderno_lista_cargada','cuaderno_estudiante_agregado',
                                       'cuaderno_sync_traido')) AS tiene_lista,
           (SELECT max(c.contactado) FROM maestros_contactos c WHERE c.user_id = u.id) AS contactado
      FROM users u
     WHERE COALESCE(u.tipo_cuenta, '') <> 'familia'
       AND COALESCE(u.rol, '') <> 'admin'
  ), conmotivo AS (
    SELECT b.*,
           GREATEST(b.ultimo_pdc, b.ultimo_evento, b.created_at) AS ultimo_uso,
           CASE
             WHEN b.creditos_comprados > 0
                  AND GREATEST(b.ultimo_pdc, b.ultimo_evento, b.created_at)
                      BETWEEN now() - interval '180 days' AND now() - interval '21 days'
               THEN 'compro_se_fue'
             WHEN b.cuaderno_desde IS NOT NULL AND NOT b.tiene_lista
                  AND b.cuaderno_desde BETWEEN now() - interval '90 days' AND now() - interval '2 days'
               THEN 'cuaderno_sin_lista'
             WHEN b.pdcs_total = 0
                  AND b.created_at BETWEEN now() - interval '30 days' AND now() - interval '2 days'
               THEN 'sin_primer_pdc'
             WHEN b.pdcs_total >= 2
                  AND b.ultimo_pdc BETWEEN now() - interval '120 days' AND now() - interval '30 days'
               THEN 'dejo_los_pdc'
           END AS motivo
      FROM base b
  )
  SELECT c.id, c.nombre_completo, c.email, c.telefono, c.unidad_educativa,
         c.created_at, c.motivo, c.pdcs_total, c.ultimo_uso,
         c.creditos, c.creditos_comprados, c.contactado
    FROM conmotivo c
   WHERE public.is_admin()
     AND c.motivo IS NOT NULL
     AND (p_incluir_contactados
          OR c.contactado IS NULL
          OR c.contactado < now() - interval '30 days')
   ORDER BY
     CASE c.motivo WHEN 'compro_se_fue' THEN 1 WHEN 'cuaderno_sin_lista' THEN 2
                   WHEN 'sin_primer_pdc' THEN 3 ELSE 4 END,
     -- Dentro de cada motivo, primero quien tiene número (se le puede
     -- escribir ya) y quien más hizo (más probable que vuelva).
     (NULLIF(regexp_replace(COALESCE(c.telefono, ''), '\D', '', 'g'), '') IS NULL),
     c.pdcs_total DESC,
     c.ultimo_uso DESC
   LIMIT 300;
$function$;
REVOKE ALL ON FUNCTION public.admin_recuperar_maestros(boolean) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.admin_recuperar_maestros(boolean) TO authenticated;

-- «Ya le escribí» (p_deshacer = false) o borrar la última marca (true).
CREATE OR REPLACE FUNCTION public.admin_marcar_contactado(
  p_user uuid, p_motivo text, p_deshacer boolean DEFAULT false)
RETURNS void
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $function$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  IF p_deshacer THEN
    DELETE FROM maestros_contactos
     WHERE id = (SELECT id FROM maestros_contactos WHERE user_id = p_user
                  ORDER BY contactado DESC LIMIT 1);
  ELSE
    INSERT INTO maestros_contactos (user_id, motivo)
    VALUES (p_user, left(COALESCE(NULLIF(btrim(p_motivo), ''), 'otro'), 40));
  END IF;
END
$function$;
REVOKE ALL ON FUNCTION public.admin_marcar_contactado(uuid, text, boolean) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.admin_marcar_contactado(uuid, text, boolean) TO authenticated;
