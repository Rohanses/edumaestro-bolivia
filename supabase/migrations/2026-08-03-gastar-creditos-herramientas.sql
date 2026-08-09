-- ════════════════════════════════════════════════════════════════════
-- Cobro de créditos para HERRAMIENTAS (2026-08-03)
-- ════════════════════════════════════════════════════════════════════
-- Motivo: la pestaña "Cuaderno pedagógico" cobra créditos al exportar, pero a
-- diferencia del PDC no inserta en `pdcs` (no pasa por el gate limitar_pdc_free).
-- Necesita descontar créditos de forma directa y segura desde el cliente.
--
-- `gastar_creditos(cantidad, concepto)`:
--   · Descuenta `cantidad` créditos al usuario autenticado (auth.uid()).
--   · admin o plan de pago vigente (legado) → ILIMITADO: no descuenta.
--   · saldo insuficiente → RAISE 'sin_creditos' (el frontend redirige a
--     /suscripcion), mismo contrato que limitar_pdc_free.
--   · Atómico con FOR UPDATE (evita carreras entre dos exportaciones).
--   · Autoriza el UPDATE ante proteger_rol_plan con la señal app.gasto_credito.
--   · Devuelve el saldo restante (para refrescar la UI sin releer todo).
--
-- `concepto` es una etiqueta libre (p. ej. 'cuaderno') reservada para métricas
-- futuras; hoy no se persiste.
--
-- Idempotente. Aplicar en el SQL Editor de Supabase (o
-- scripts/ejecutar-sql-archivo.ps1). NO cobra si cantidad < 1.
-- ════════════════════════════════════════════════════════════════════

CREATE OR REPLACE FUNCTION public.gastar_creditos(
  p_cantidad integer,
  p_concepto text DEFAULT NULL
)
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  u         public.users%ROWTYPE;
  ilimitado boolean;
  restante  integer;
BEGIN
  IF p_cantidad IS NULL OR p_cantidad < 1 THEN
    RAISE EXCEPTION 'cantidad_invalida';
  END IF;

  SELECT * INTO u FROM public.users WHERE id = auth.uid() FOR UPDATE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'perfil_no_encontrado';
  END IF;

  ilimitado := COALESCE(u.rol, '') = 'admin'
            OR (u.plan <> 'free' AND (u.plan_vence IS NULL OR u.plan_vence >= current_date));

  -- Ilimitado: no descuenta, devuelve el saldo tal cual.
  IF ilimitado THEN
    RETURN COALESCE(u.creditos, 0);
  END IF;

  IF COALESCE(u.creditos, 0) < p_cantidad THEN
    RAISE EXCEPTION 'sin_creditos';
  END IF;

  PERFORM set_config('app.gasto_credito', '1', true);
  UPDATE public.users
     SET creditos = creditos - p_cantidad
   WHERE id = auth.uid()
   RETURNING creditos INTO restante;
  PERFORM set_config('app.gasto_credito', '', true);

  RETURN restante;
END;
$$;

GRANT EXECUTE ON FUNCTION public.gastar_creditos(integer, text) TO authenticated;
