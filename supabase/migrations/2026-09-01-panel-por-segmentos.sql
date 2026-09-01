-- El panel deja de ser una lista plana: segmentos, actividad y embudo
--
-- POR QUÉ. La pestaña de usuarios traía 500 filas ordenadas por fecha de alta
-- con nombre, correo, plan y saldo — nada de lo que la persona HIZO. Para saber
-- si alguien usa la app había que salir a otra pantalla, y para encontrar a
-- quién venderle no había forma.
--
-- Y las métricas seguían contando el modelo viejo (`pro_activos`,
-- `pro_por_vencer_7d`), que murió con la unificación en créditos del 28-08.
--
-- Lo que los datos dicen hoy, y que el panel no enseñaba:
--   · 307 de 626 usuarios (49 %) NUNCA crearon un PDC.
--   · 241 andan con 1 o 2 créditos: chocan esta semana.
--   · 403 llevan más de 14 días sin volver.
--   · 13 han pagado alguna vez, indistinguibles del resto en la lista.
--
-- Todo se calcula EN LA BASE. Traerse 626 usuarios con sus PDC y sus eventos
-- para agrupar en el navegador es mover diez veces más datos por la red que
-- devolver el agregado ya hecho.

-- ── 1. Usuarios con su actividad, por segmento ──────────────────────────────
CREATE OR REPLACE FUNCTION public.admin_usuarios_panel(
  p_segmento text DEFAULT 'todos',
  p_filtro   text DEFAULT '',
  p_limite   integer DEFAULT 200)
RETURNS TABLE (
  id uuid, nombre_completo text, email text, telefono text,
  unidad_educativa text, distrito text, rol text, plan text, plan_vence date,
  creditos integer, created_at timestamptz,
  pdcs_total bigint, ultimo_pdc timestamptz, descargas bigint,
  creditos_comprados bigint, creditos_gastados bigint, guia_completada boolean
)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $function$
  WITH act AS (
    SELECT u.id,
           (SELECT count(*) FROM pdcs p WHERE p.user_id = u.id) AS pdcs_total,
           (SELECT max(p.created_at) FROM pdcs p WHERE p.user_id = u.id) AS ultimo_pdc,
           -- Las descargas viven en `eventos_uso`, no en `pdcs`: un PDC puede
           -- guardarse y no descargarse nunca, que es justo el hueco que
           -- interesa ver (de 325 que guardan, 123 descargan).
           (SELECT count(*) FROM eventos_uso e
             WHERE e.user_id = u.id AND e.evento LIKE 'docx%descargado') AS descargas,
           (SELECT COALESCE(sum(m.cantidad), 0) FROM creditos_movimientos m
             WHERE m.user_id = u.id AND m.cantidad > 0
               AND m.tipo IN ('aprobacion_comprobante','anticipo_comprobante','venta_directa')
           ) AS creditos_comprados,
           (SELECT COALESCE(-sum(m.cantidad), 0) FROM creditos_movimientos m
             WHERE m.user_id = u.id AND m.cantidad < 0 AND m.tipo LIKE 'consumo\_%'
           ) AS creditos_gastados
      FROM users u
  )
  SELECT u.id, u.nombre_completo, u.email, u.telefono,
         u.unidad_educativa, u.distrito, u.rol, u.plan, u.plan_vence,
         COALESCE(u.creditos, 0), u.created_at,
         a.pdcs_total, a.ultimo_pdc, a.descargas,
         a.creditos_comprados, a.creditos_gastados,
         COALESCE(u.guia_pdc_completada, false)
    FROM users u
    JOIN act a ON a.id = u.id
   WHERE public.is_admin()
     AND (COALESCE(btrim(p_filtro), '') = ''
          OR u.nombre_completo ILIKE '%' || p_filtro || '%'
          OR u.email ILIKE '%' || p_filtro || '%'
          OR u.unidad_educativa ILIKE '%' || p_filtro || '%')
     AND CASE p_segmento
           -- Los parados: ya no pueden generar. Es la lista de venta.
           WHEN 'sin_creditos'  THEN COALESCE(u.creditos,0) = 0 AND u.rol <> 'admin'
           -- Van a chocar: 2 créditos no alcanzan para el siguiente PDC de varias materias.
           WHEN 'pocos_creditos' THEN COALESCE(u.creditos,0) BETWEEN 1 AND 2
           -- La mitad de los registrados. Aquí se pierde más gente que en el pago.
           WHEN 'sin_pdc'       THEN a.pdcs_total = 0
           -- Pagó su crédito y no se llevó el documento: no percibe el valor.
           WHEN 'sin_descargar' THEN a.pdcs_total > 0 AND a.descargas = 0
           WHEN 'dormidos'      THEN u.created_at < now() - interval '14 days'
                                     AND (a.ultimo_pdc IS NULL OR a.ultimo_pdc < now() - interval '14 days')
           WHEN 'activos'       THEN a.ultimo_pdc >= now() - interval '7 days'
           WHEN 'compradores'   THEN a.creditos_comprados > 0
           WHEN 'nuevos'        THEN u.created_at >= now() - interval '7 days'
           ELSE true
         END
   ORDER BY
     -- Dentro de cada segmento manda lo más accionable: en los parados y en
     -- los dormidos, quien más trabajo tiene hecho (más probable que vuelva);
     -- en el resto, los más recientes.
     CASE WHEN p_segmento IN ('sin_creditos','pocos_creditos','dormidos','sin_descargar')
          THEN a.pdcs_total ELSE 0 END DESC,
     u.created_at DESC
   LIMIT GREATEST(1, LEAST(p_limite, 500));
$function$;

-- ── 2. Cuánta gente hay en cada segmento ────────────────────────────────────
-- Los contadores de los chips. Una sola pasada en vez de nueve consultas.
CREATE OR REPLACE FUNCTION public.admin_conteo_segmentos()
RETURNS jsonb LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $function$
  SELECT CASE WHEN NOT public.is_admin() THEN '{}'::jsonb ELSE (
    WITH act AS (
      SELECT u.id, COALESCE(u.creditos,0) AS creditos, u.created_at, u.rol,
             (SELECT count(*) FROM pdcs p WHERE p.user_id = u.id) AS pdcs,
             (SELECT max(p.created_at) FROM pdcs p WHERE p.user_id = u.id) AS ultimo,
             (SELECT count(*) FROM eventos_uso e
               WHERE e.user_id = u.id AND e.evento LIKE 'docx%descargado') AS descargas,
             (SELECT count(*) FROM creditos_movimientos m
               WHERE m.user_id = u.id AND m.cantidad > 0
                 AND m.tipo IN ('aprobacion_comprobante','anticipo_comprobante','venta_directa')
             ) AS compras
        FROM users u
    )
    SELECT jsonb_build_object(
      'todos',          count(*),
      'sin_creditos',   count(*) FILTER (WHERE creditos = 0 AND rol <> 'admin'),
      'pocos_creditos', count(*) FILTER (WHERE creditos BETWEEN 1 AND 2),
      'sin_pdc',        count(*) FILTER (WHERE pdcs = 0),
      'sin_descargar',  count(*) FILTER (WHERE pdcs > 0 AND descargas = 0),
      'dormidos',       count(*) FILTER (WHERE created_at < now() - interval '14 days'
                                           AND (ultimo IS NULL OR ultimo < now() - interval '14 days')),
      'activos',        count(*) FILTER (WHERE ultimo >= now() - interval '7 days'),
      'compradores',    count(*) FILTER (WHERE compras > 0),
      'nuevos',         count(*) FILTER (WHERE created_at >= now() - interval '7 days')
    ) FROM act
  ) END;
$function$;

-- ── 3. El tablero: embudo, series y dinero ──────────────────────────────────
-- Sustituye a `admin_metricas`, que contaba el plan Pro (muerto desde el 28-08)
-- y no tenía ni una cifra del embudo. La vieja se conserva: el panel anterior
-- sigue llamándola mientras no esté desplegado el nuevo.
CREATE OR REPLACE FUNCTION public.admin_tablero()
RETURNS jsonb LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $function$
DECLARE r jsonb;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT jsonb_build_object(
    'usuarios',        (SELECT count(*) FROM users),
    'usuarios_30d',    (SELECT count(*) FROM users WHERE created_at >= now() - interval '30 days'),
    'pdcs',            (SELECT count(*) FROM pdcs),
    'pdcs_30d',        (SELECT count(*) FROM pdcs WHERE created_at >= now() - interval '30 days'),
    'comprobantes_pendientes', (SELECT count(*) FROM comprobantes_pago WHERE estado = 'pendiente'),
    'reportes_abiertos', (SELECT count(*) FROM sugerencias WHERE estado IN ('nuevo','en_curso')),

    -- El embudo en PERSONAS, no en veces: lo que importa es cuánta gente pasa
    -- de un escalón al siguiente.
    'embudo', jsonb_build_object(
      'registrados', (SELECT count(*) FROM users),
      'empezaron',   (SELECT count(DISTINCT user_id) FROM eventos_uso WHERE evento LIKE 'pdc%paso2'),
      'guardaron',   (SELECT count(DISTINCT user_id) FROM pdcs),
      'descargaron', (SELECT count(DISTINCT user_id) FROM eventos_uso WHERE evento LIKE 'docx%descargado'),
      'sin_saldo',   (SELECT count(*) FROM users WHERE COALESCE(creditos,0) = 0 AND rol <> 'admin'),
      'pagaron',     (SELECT count(DISTINCT user_id) FROM comprobantes_pago WHERE estado <> 'anulado')
    ),

    -- Series de 30 días con los días vacíos incluidos: sin ellos la curva
    -- miente, porque une dos picos separados por una semana muerta.
    'altas_dia', (
      SELECT COALESCE(jsonb_agg(jsonb_build_object('d', d::date, 'n', n) ORDER BY d), '[]'::jsonb)
        FROM (
          SELECT dia AS d, (SELECT count(*) FROM users u
                             WHERE u.created_at >= dia AND u.created_at < dia + 1) AS n
            FROM generate_series(date_trunc('day', now()) - interval '29 days',
                                 date_trunc('day', now()), interval '1 day') dia
        ) s
    ),
    'pdcs_dia', (
      SELECT COALESCE(jsonb_agg(jsonb_build_object('d', d::date, 'n', n) ORDER BY d), '[]'::jsonb)
        FROM (
          SELECT dia AS d, (SELECT count(*) FROM pdcs p
                             WHERE p.created_at >= dia AND p.created_at < dia + 1) AS n
            FROM generate_series(date_trunc('day', now()) - interval '29 days',
                                 date_trunc('day', now()), interval '1 day') dia
        ) s
    ),

    'pdcs_por_nivel', (SELECT COALESCE(jsonb_object_agg(nivel, n), '{}'::jsonb)
                         FROM (SELECT nivel, count(*) n FROM pdcs GROUP BY nivel) t),

    -- Dinero: lo cobrado sale de los comprobantes; los créditos, del libro.
    'dinero', jsonb_build_object(
      'bs_mes',      (SELECT COALESCE(sum(monto), 0) FROM comprobantes_pago
                       WHERE estado <> 'anulado' AND created_at >= date_trunc('month', now())),
      'bs_total',    (SELECT COALESCE(sum(monto), 0) FROM comprobantes_pago WHERE estado <> 'anulado'),
      'vendidos',    (SELECT COALESCE(sum(cantidad), 0) FROM creditos_movimientos
                       WHERE cantidad > 0 AND tipo IN ('aprobacion_comprobante','anticipo_comprobante','venta_directa')),
      'regalados',   (SELECT COALESCE(sum(cantidad), 0) FROM creditos_movimientos
                       WHERE cantidad > 0 AND tipo IN ('recarga_manual','ajuste')),
      'consumidos',  (SELECT COALESCE(-sum(cantidad), 0) FROM creditos_movimientos
                       WHERE cantidad < 0 AND tipo LIKE 'consumo\_%'),
      'en_circulacion', (SELECT COALESCE(sum(creditos), 0) FROM users)
    )
  ) INTO r;
  RETURN r;
END; $function$;
