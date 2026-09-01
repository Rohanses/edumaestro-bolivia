-- Tablero de ventas: las cifras que mueven dinero, no las de vanidad
--
-- POR QUÉ ESTAS Y NO OTRAS. Con 630 usuarios y 10 pagos (Bs. 240), el número de
-- registros no dice nada: lo que hay que vigilar es dónde se corta el camino
-- hasta el pago y a quién conviene escribirle hoy. Las cuatro cifras que
-- ordenan este tablero salieron de mirar los datos:
--
--   · CERO recompras. Nadie ha comprado dos veces: el paquete de 20 créditos
--     duraba media gestión. Es lo que justificó los tres tamaños del 01-09.
--   · Del alta al primer pago pasan DOS DÍAS de media. Quien va a pagar, paga
--     enseguida; el que no pagó en la primera semana, casi nunca vuelve.
--   · La conversión por cohorte cambia todo: la semana del 10-08 trajo 271
--     altas y pagaron 4 (1,5 %); la del 31-08 trajo 19 y pagaron 3 (16 %).
--     Sin cohortes, ese salto queda enterrado en el promedio.
--   · De 66 maestros sin créditos, 9 llegaron a abrir la recarga. Ese hueco es
--     el embudo de pago, y es donde está el dinero que falta.

CREATE OR REPLACE FUNCTION public.admin_ventas()
RETURNS jsonb LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE r jsonb;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;

  SELECT jsonb_build_object(
    -- ── Cabecera: mes contra mes, para saber si la aguja se mueve ──────────
    'mes', jsonb_build_object(
      'bs',    (SELECT COALESCE(sum(monto),0) FROM comprobantes_pago
                 WHERE estado <> 'anulado' AND created_at >= date_trunc('month', now())),
      'pagos', (SELECT count(*) FROM comprobantes_pago
                 WHERE estado <> 'anulado' AND created_at >= date_trunc('month', now())),
      'bs_previo', (SELECT COALESCE(sum(monto),0) FROM comprobantes_pago
                     WHERE estado <> 'anulado'
                       AND created_at >= date_trunc('month', now()) - interval '1 month'
                       AND created_at <  date_trunc('month', now())),
      'pagos_previo', (SELECT count(*) FROM comprobantes_pago
                        WHERE estado <> 'anulado'
                          AND created_at >= date_trunc('month', now()) - interval '1 month'
                          AND created_at <  date_trunc('month', now()))
    ),

    'bs_total',    (SELECT COALESCE(sum(monto),0) FROM comprobantes_pago WHERE estado <> 'anulado'),
    'pagos_total', (SELECT count(*) FROM comprobantes_pago WHERE estado <> 'anulado'),
    'compradores', (SELECT count(DISTINCT user_id) FROM comprobantes_pago WHERE estado <> 'anulado'),
    'ticket_medio',(SELECT COALESCE(round(avg(monto), 2), 0) FROM comprobantes_pago WHERE estado <> 'anulado'),
    -- Quien iba a pagar, pagó a los dos días. Si este número sube, algo se
    -- interpuso entre la decisión y el pago.
    'dias_hasta_pago', (SELECT COALESCE(round(avg(dias)), 0) FROM (
        SELECT extract(day FROM min(c.created_at) - u.created_at) AS dias
          FROM comprobantes_pago c JOIN users u ON u.id = c.user_id
         WHERE c.estado <> 'anulado' GROUP BY u.id, u.created_at) t),
    -- El indicador que hay que romper: hoy vale 0.
    'recompradores', (SELECT count(*) FROM (
        SELECT user_id FROM comprobantes_pago WHERE estado <> 'anulado'
         GROUP BY user_id HAVING count(*) > 1) t),

    -- ── El embudo del PAGO, que es distinto del embudo del producto ────────
    'embudo_pago', jsonb_build_object(
      'sin_saldo',   (SELECT count(*) FROM users WHERE COALESCE(creditos,0) = 0 AND rol <> 'admin'),
      'abrieron',    (SELECT count(DISTINCT user_id) FROM eventos_uso WHERE evento = 'recarga_abierta'),
      'enviaron',    (SELECT count(DISTINCT user_id) FROM comprobantes_pago),
      'aprobados',   (SELECT count(DISTINCT user_id) FROM comprobantes_pago WHERE estado = 'aprobado')
    ),

    -- ── Cohortes: la única forma de ver si un cambio funcionó ──────────────
    -- Compara semanas de alta, no totales: el promedio global mezcla a quien
    -- entró ayer con quien lleva dos meses y esconde cualquier mejora.
    'cohortes', (
      SELECT COALESCE(jsonb_agg(jsonb_build_object(
               'semana', semana, 'altas', altas, 'pagaron', pagaron) ORDER BY semana), '[]'::jsonb)
        FROM (
          SELECT date_trunc('week', u.created_at)::date AS semana,
                 count(*) AS altas,
                 count(*) FILTER (WHERE EXISTS (
                   SELECT 1 FROM comprobantes_pago c
                    WHERE c.user_id = u.id AND c.estado <> 'anulado')) AS pagaron
            FROM users u
           WHERE u.created_at > now() - interval '8 weeks'
           GROUP BY 1
        ) s
    ),

    -- ── Qué paquete se lleva la gente (los tres son del 01-09) ─────────────
    'por_paquete', (
      SELECT COALESCE(jsonb_agg(jsonb_build_object(
               'paquete', COALESCE(paquete_clave, 'antes del catálogo'),
               'pagos', n, 'bs', bs) ORDER BY bs DESC), '[]'::jsonb)
        FROM (SELECT paquete_clave, count(*) n, COALESCE(sum(monto),0) bs
                FROM comprobantes_pago WHERE estado <> 'anulado'
               GROUP BY paquete_clave) t
    ),

    'bs_dia', (
      SELECT COALESCE(jsonb_agg(jsonb_build_object('d', d::date, 'n', n) ORDER BY d), '[]'::jsonb)
        FROM (
          SELECT dia AS d, (SELECT COALESCE(sum(monto),0) FROM comprobantes_pago c
                             WHERE c.estado <> 'anulado'
                               AND c.created_at >= dia AND c.created_at < dia + 1) AS n
            FROM generate_series(date_trunc('day', now()) - interval '29 days',
                                 date_trunc('day', now()), interval '1 day') dia
        ) s
    ),

    -- ── A quién escribirle HOY ─────────────────────────────────────────────
    -- El maestro con nueve PDC y sin créditos vale infinitamente más que el que
    -- se registró y nunca entró: ya sabe para qué sirve la app. Se ordena por
    -- trabajo hecho y se exige haber DESCARGADO alguna vez —quien nunca se
    -- llevó un documento todavía no percibió el valor, y venderle es más caro—.
    'oportunidades', (
      SELECT COALESCE(jsonb_agg(o ORDER BY (o->>'pdcs')::int DESC), '[]'::jsonb)
        FROM (
          SELECT jsonb_build_object(
                   'id', u.id,
                   'nombre', COALESCE(NULLIF(u.nombre_completo,''), u.email),
                   'email', u.email,
                   'telefono', u.telefono,
                   'creditos', COALESCE(u.creditos,0),
                   'pdcs', (SELECT count(*) FROM pdcs p WHERE p.user_id = u.id),
                   'descargas', (SELECT count(*) FROM eventos_uso e
                                  WHERE e.user_id = u.id AND e.evento LIKE 'docx%descargado'),
                   'ultimo_pdc', (SELECT max(p.created_at) FROM pdcs p WHERE p.user_id = u.id)
                 ) AS o
            FROM users u
           WHERE u.rol <> 'admin'
             AND COALESCE(u.creditos,0) <= 2
             AND EXISTS (SELECT 1 FROM eventos_uso e
                          WHERE e.user_id = u.id AND e.evento LIKE 'docx%descargado')
             AND NOT EXISTS (SELECT 1 FROM comprobantes_pago c
                              WHERE c.user_id = u.id AND c.estado = 'pendiente')
           LIMIT 200
        ) t
    )
  ) INTO r;
  RETURN r;
END; $function$;
