-- ════════════════════════════════════════════════════════════════════
-- Créditos proporcionales a las MATERIAS del PDC (2026-08-16)
-- ════════════════════════════════════════════════════════════════════
-- Hasta hoy todo PDC costaba 1 crédito, sin importar si llevaba una materia
-- o diez. Eso regala trabajo: un PDC de Primaria con 10 áreas consume diez
-- veces más catálogo y generación que uno de Secundaria con una.
--
-- Pero cobrar 1 crédito POR materia (la idea inicial) subiría el precio ×3
-- sólo a Primaria e Inicial —los niveles donde una sola maestra dicta todas
-- las materias del grado— y dejaría intacto a Secundaria, que siempre lleva
-- una. Se castigaría a quien más trabajo tiene. Medido sobre los 362 PDCs
-- existentes: 362 → 624 créditos (+72%).
--
-- Fórmula adoptada: la primera materia cuesta 1 y cada materia adicional
-- media, con TOPE de 4.
--
--     costo = mín( 1 + techo((n - 1) / 2), 4 )
--
--     1 materia → 1     4-5 materias → 3
--     2-3       → 2     6 o más      → 4
--
-- Sobre los mismos 362 PDCs: 362 → 490 créditos (+35%). Secundaria, que es
-- el 63% del volumen, no cambia en nada.
--
-- ── CUIDADO al contar materias ──────────────────────────────────────
-- `pdcs.pdc_areas` tiene DOS estructuras según el flujo que lo creó:
--   · ARRAY  (342 filas) — PDC regular multi-área: una entrada por materia.
--   · OBJECT  (19 filas) — flujos con formato propio, donde las áreas van
--     anidadas bajo una única clave raíz: {"modular":{"areas":[…]}},
--     {"especial":{"areas":[…]}}, {"multigrado":{"areas":[…]}}.
-- Contar sólo la forma de array daría 1 a esas 19 filas (Modular llega a 4
-- áreas, Especial a 5 y Multigrado a 10), cobrando de menos. La función de
-- abajo resuelve las dos formas y NO asume los nombres de las claves raíz,
-- para que un flujo nuevo no vuelva a cobrar mal por olvido.
--
-- Reversión: `limitar_pdc_free_v1()` conserva el cobro fijo de 1 crédito.
-- Para volver atrás basta reapuntar el trigger a esa función (ver §4).
--
-- Idempotente: re-ejecutar es seguro (la compensación de §5 se aplica una
-- sola vez, protegida por la tabla `ajustes_aplicados`).
-- ════════════════════════════════════════════════════════════════════

-- ── 1. Cuántas materias lleva un PDC ────────────────────────────────
CREATE OR REPLACE FUNCTION public.materias_de_pdc(p_areas jsonb)
RETURNS integer
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT GREATEST(
    CASE
      WHEN p_areas IS NULL THEN 1
      WHEN jsonb_typeof(p_areas) = 'array' THEN jsonb_array_length(p_areas)
      WHEN jsonb_typeof(p_areas) = 'object' THEN COALESCE((
        -- Mayor arreglo `areas` entre las claves raíz. Sirve para
        -- modular/especial/multigrado y para cualquier flujo futuro que
        -- respete la convención {clave: {areas: [...]}}.
        SELECT max(jsonb_array_length(v -> 'areas'))
        FROM jsonb_each(p_areas) AS e(k, v)
        WHERE jsonb_typeof(v -> 'areas') = 'array'
      ), 1)
      ELSE 1
    END, 1)::integer;
$$;

COMMENT ON FUNCTION public.materias_de_pdc(jsonb) IS
  'Materias de un PDC. Resuelve las dos formas de pdcs.pdc_areas: array plano y objeto con {clave:{areas:[…]}}. Mínimo 1.';

-- ── 2. Cuánto cuesta ese PDC ────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.costo_creditos_pdc(p_areas jsonb)
RETURNS integer
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT LEAST(1 + ceil((public.materias_de_pdc(p_areas) - 1)::numeric / 2), 4)::integer;
$$;

COMMENT ON FUNCTION public.costo_creditos_pdc(jsonb) IS
  'Créditos que cuesta un PDC: 1 la primera materia, media cada adicional, tope 4. Debe coincidir con costoCreditosPDC() de src/lib/planes.js.';

GRANT EXECUTE ON FUNCTION public.materias_de_pdc(jsonb)     TO authenticated;
GRANT EXECUTE ON FUNCTION public.costo_creditos_pdc(jsonb)  TO authenticated;

-- ── 3. Respaldo del cobro anterior (para revertir) ──────────────────
CREATE OR REPLACE FUNCTION public.limitar_pdc_free_v1()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  u          public.users%ROWTYPE;
  mes_actual text := to_char(now(), 'YYYY-MM');
  ilimitado  boolean;
BEGIN
  SELECT * INTO u FROM public.users WHERE id = NEW.user_id FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'perfil_no_encontrado';
  END IF;

  ilimitado := COALESCE(u.rol, '') = 'admin'
            OR (u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date));

  IF NOT ilimitado AND COALESCE(u.creditos, 0) < 1 THEN
    RAISE EXCEPTION 'sin_creditos';
  END IF;

  PERFORM set_config('app.gasto_credito', '1', true);
  UPDATE public.users
     SET creditos     = CASE WHEN ilimitado THEN creditos ELSE creditos - 1 END,
         pdcs_mes     = CASE WHEN mes_contador = mes_actual THEN pdcs_mes + 1 ELSE 1 END,
         mes_contador = mes_actual
   WHERE id = NEW.user_id;
  PERFORM set_config('app.gasto_credito', '', true);

  RETURN NEW;
END;
$$;

COMMENT ON FUNCTION public.limitar_pdc_free_v1() IS
  'Cobro anterior (1 crédito fijo por PDC). Sólo respaldo: para revertir, reapuntar trg_limitar_pdc_free a esta función.';

-- ── 4. Cobro nuevo: descuenta el costo por materias ─────────────────
-- Mismo contrato de errores que antes ('sin_creditos', 'perfil_no_encontrado')
-- para no romper el manejo del frontend, que redirige a /suscripcion.
CREATE OR REPLACE FUNCTION public.limitar_pdc_free()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  u          public.users%ROWTYPE;
  mes_actual text := to_char(now(), 'YYYY-MM');
  ilimitado  boolean;
  costo      integer := public.costo_creditos_pdc(NEW.pdc_areas);
BEGIN
  SELECT * INTO u FROM public.users WHERE id = NEW.user_id FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'perfil_no_encontrado';
  END IF;

  ilimitado := COALESCE(u.rol, '') = 'admin'
            OR (u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date));

  IF NOT ilimitado AND COALESCE(u.creditos, 0) < costo THEN
    RAISE EXCEPTION 'sin_creditos';
  END IF;

  PERFORM set_config('app.gasto_credito', '1', true);
  UPDATE public.users
     SET creditos     = CASE WHEN ilimitado THEN creditos ELSE creditos - costo END,
         pdcs_mes     = CASE WHEN mes_contador = mes_actual THEN pdcs_mes + 1 ELSE 1 END,
         mes_contador = mes_actual
   WHERE id = NEW.user_id;
  PERFORM set_config('app.gasto_credito', '', true);

  RETURN NEW;
END;
$$;

-- El trigger trg_limitar_pdc_free ya existe sobre pdcs y sigue apuntando a
-- limitar_pdc_free(): basta con haber redefinido la función.

-- ── 5. Compensación única a las cuentas existentes ──────────────────
-- El 81% de los usuarios tenía entre 1 y 3 créditos: con el cobro nuevo
-- muchos no podrían completar un plan multi-materia que ayer sí podían.
-- Se les suma un saldo de ajuste UNA sola vez para que el cambio no les
-- quite capacidad de un día para el otro.
CREATE TABLE IF NOT EXISTS public.ajustes_aplicados (
  clave       text PRIMARY KEY,
  aplicado_at timestamptz NOT NULL DEFAULT now(),
  detalle     text
);
ALTER TABLE public.ajustes_aplicados ENABLE ROW LEVEL SECURITY;
-- Sin políticas: sólo accesible por service_role / SECURITY DEFINER. Es una
-- bitácora interna de migraciones, no debe leerla ni escribirla el cliente.

COMMENT ON TABLE public.ajustes_aplicados IS
  'Bitácora de ajustes de datos de una sola vez (compensaciones, backfills). Evita que re-ejecutar una migración vuelva a aplicarlos.';

DO $$
DECLARE
  afectados integer;
BEGIN
  IF EXISTS (SELECT 1 FROM public.ajustes_aplicados WHERE clave = 'creditos-por-materia-2026-08-16') THEN
    RAISE NOTICE 'Compensación ya aplicada antes; no se repite.';
    RETURN;
  END IF;

  -- `proteger_rol_plan` congela `creditos` para no-admins: hay que autorizar
  -- el UPDATE con la misma señal de sesión que usa el gate.
  PERFORM set_config('app.gasto_credito', '1', true);
  UPDATE public.users
     SET creditos = COALESCE(creditos, 0) + 3
   WHERE COALESCE(rol, '') <> 'admin'
     AND NOT (plan <> 'free' AND (plan_vence IS NULL OR plan_vence >= current_date));
  GET DIAGNOSTICS afectados = ROW_COUNT;
  PERFORM set_config('app.gasto_credito', '', true);

  INSERT INTO public.ajustes_aplicados (clave, detalle)
  VALUES ('creditos-por-materia-2026-08-16',
          format('+3 créditos de ajuste a %s cuentas al pasar al cobro por materias', afectados));

  RAISE NOTICE 'Compensación aplicada a % cuentas.', afectados;
END $$;
