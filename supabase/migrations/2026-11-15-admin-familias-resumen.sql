-- Panel de control del Espacio familia (dueño, 15-11-2026).
--
-- El bloque «familias» de admin_tablero() es del 14-10 y se quedó corto:
--   · «Con su hijo vinculado» sólo contaba familia_vinculos (hijos que entraron
--     con el código del maestro), no los que el papá agregó solo (familia_hijos).
--   · «Actividades en 7 días» sólo contaba familia_registros (lo de casa), no
--     los juegos (familia_juego_progreso), que hoy son casi todo el uso.
--   · No decía cuántos hijos están en prueba, con pase o promo, o vencidos,
--     ni cuánto entró de las familias.
--
-- Función aparte (no se reescribe admin_tablero) para no pisar la versión que
-- corre en producción. Sólo lee; no cambia ninguna tabla.

CREATE OR REPLACE FUNCTION public.admin_familias_resumen()
 RETURNS jsonb
 LANGUAGE plpgsql
 STABLE SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  r jsonb;
  -- Los hijos registrados antes del estreno del pase empezaron su prueba ese día
  -- (src/lib/paseFamilia.js, ESTRENO_PASE y DIAS_PRUEBA: deben coincidir).
  estreno constant timestamptz := '2026-11-01 04:00:00+00';
  dias_prueba constant interval := interval '3 days';
  inicio_mes constant timestamptz := date_trunc('month', now() AT TIME ZONE 'America/La_Paz') AT TIME ZONE 'America/La_Paz';
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;

  WITH familias AS (
    SELECT id, created_at FROM users WHERE tipo_cuenta = 'familia'
  ),
  hijos AS (
    SELECT h.id, h.padre_id, h.creado, h.pase_hasta,
           CASE
             WHEN h.pase_hasta > now() THEN 'pase'
             WHEN GREATEST(h.creado, estreno) + dias_prueba > now() THEN 'prueba'
             ELSE 'vencido'
           END AS estado
      FROM familia_hijos h
  ),
  promo AS (
    SELECT c.user_id,
           -- La promo (-hN) y los hermanos sumados después (-masN) se suman;
           -- la de antes sin sufijo abre 5 (src/lib/promoIlimitado.js).
           sum(COALESCE((substring(c.paquete_clave FROM '-h(\d+)$'))::int,
                        (substring(c.paquete_clave FROM '-mas(\d+)$'))::int, 5)) AS hijos
      FROM comprobantes_pago c
     WHERE c.estado = 'aprobado' AND c.paquete_clave LIKE 'ilimitado-familia-2026%'
     GROUP BY c.user_id
  ),
  activos_7d AS (
    SELECT padre_id FROM familia_juego_progreso WHERE actualizado >= now() - interval '7 days'
    UNION
    SELECT padre_id FROM familia_registros WHERE creado >= now() - interval '7 days'
  )
  SELECT jsonb_build_object(
    'cuentas',          (SELECT count(*) FROM familias),
    'cuentas_30d',      (SELECT count(*) FROM familias WHERE created_at >= now() - interval '30 days'),
    'con_hijo',         (SELECT count(*) FROM (
                           SELECT padre_id FROM familia_hijos
                           UNION SELECT padre_id FROM familia_vinculos) x),
    'hijos',            (SELECT count(*) FROM hijos),
    'hijos_prueba',     (SELECT count(*) FROM hijos WHERE estado = 'prueba'),
    'hijos_pase',       (SELECT count(*) FROM hijos WHERE estado = 'pase'),
    'hijos_vencidos',   (SELECT count(*) FROM hijos WHERE estado = 'vencido'),
    'familias_promo',   (SELECT count(*) FROM promo),
    'hijos_promo',      (SELECT COALESCE(sum(hijos), 0) FROM promo),
    'activas_7d',       (SELECT count(*) FROM activos_7d),
    'jugaron_7d',       (SELECT count(DISTINCT hijo_id) FROM familia_juego_progreso
                          WHERE actualizado >= now() - interval '7 days'),
    'casa_7d',          (SELECT count(*) FROM familia_registros
                          WHERE creado >= now() - interval '7 days'),
    'bs_mes',           (SELECT COALESCE(sum(c.monto), 0) FROM comprobantes_pago c
                           JOIN familias f ON f.id = c.user_id
                          WHERE c.estado = 'aprobado' AND c.created_at >= inicio_mes)
                        + (SELECT COALESCE(sum(monto), 0) FROM familia_pagos
                            WHERE estado = 'aprobado' AND creado >= inicio_mes),
    'bs_total',         (SELECT COALESCE(sum(c.monto), 0) FROM comprobantes_pago c
                           JOIN familias f ON f.id = c.user_id
                          WHERE c.estado = 'aprobado')
                        + (SELECT COALESCE(sum(monto), 0) FROM familia_pagos WHERE estado = 'aprobado'),
    'creditos_pase_30d', (SELECT COALESCE(-sum(cantidad), 0) FROM creditos_movimientos
                           WHERE tipo = 'consumo_pase' AND created_at >= now() - interval '30 days'),
    'pagos_pendientes', (SELECT count(*) FROM comprobantes_pago c JOIN familias f ON f.id = c.user_id
                          WHERE c.estado = 'pendiente')
                        + (SELECT count(*) FROM familia_pagos WHERE estado = 'pendiente')
  ) INTO r;
  RETURN r;
END;
$function$;

REVOKE EXECUTE ON FUNCTION public.admin_familias_resumen() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_familias_resumen() TO authenticated;
