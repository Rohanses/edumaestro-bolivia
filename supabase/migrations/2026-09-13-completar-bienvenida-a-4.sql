-- Completar hasta 4 créditos a quien se registró con la bienvenida de 2 y nunca
-- llegó a hacer un PDC.
--
-- POR QUÉ. La bienvenida pasó a 4 (2026-09-13-bienvenida-4-creditos.sql) porque
-- con 2 un maestro de Inicial o Primaria no podía probar un PDC completo. Esa
-- migración sólo alcanza a las cuentas nuevas; el usuario pidió completar
-- también a las que ya estaban (287 cuentas, 578 créditos al 13-09-2026).
--
-- A QUIÉN. Saldo entre 1 y 3 y ningún PDC guardado. Quien ya hizo un PDC ya
-- probó la app; quien tiene 0 lo gastó y quien tiene 4 o más no lo necesita.
--
-- CÓMO. Por `_asentar_credito`, para que cada regalo quede en el libro como
-- 'ajuste' y `creditos_descuadrados()` siga vacío. `proteger_rol_plan` congela
-- `creditos` fuera de un admin y en una migración `is_admin()` es FALSE: se abre
-- la ventana `app.gasto_credito` sólo para esta transacción.
--
-- Idempotente: quien ya tiene este asiento no vuelve a entrar.
DO $$
DECLARE
  r      record;
  v_n    integer := 0;
  v_suma integer := 0;
  c_motivo constant text := 'Bienvenida completada a 4 creditos (antes eran 2)';
BEGIN
  PERFORM set_config('app.gasto_credito', '1', true);
  FOR r IN
    SELECT u.id, u.creditos
      FROM public.users u
     WHERE u.creditos BETWEEN 1 AND 3
       AND NOT EXISTS (SELECT 1 FROM public.pdcs p WHERE p.user_id = u.id)
       AND NOT EXISTS (SELECT 1 FROM public.creditos_movimientos m
                        WHERE m.user_id = u.id AND m.motivo = c_motivo)
     ORDER BY u.created_at
  LOOP
    PERFORM public._asentar_credito(r.id, 4 - r.creditos, 'ajuste', c_motivo);
    v_n := v_n + 1;
    v_suma := v_suma + (4 - r.creditos);
  END LOOP;
  RAISE NOTICE 'Cuentas completadas: %, creditos regalados: %', v_n, v_suma;
END $$;
