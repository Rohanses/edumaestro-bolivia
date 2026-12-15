-- Los planes vencen a la medianoche de BOLIVIA, no a las 20:00 (revisión del
-- 14-12-2026).
--
-- La base corre en UTC: `current_date` cambia a las 20:00 de Bolivia (UTC-4),
-- así que `plan_vence >= current_date` daba por vencido un plan a las 8 de la
-- noche de su último día. El 31-12-2026 todas las promos «ilimitado hasta el 31
-- de diciembre» se habrían cerrado a esa hora y el siguiente PDC se cobraba.
--
-- En vez de reescribir cada función (gastar_creditos, limitar_pdc_free, los
-- tableros del admin…) con el riesgo de pisar una versión más nueva que la del
-- repositorio, se fija la zona horaria SÓLO mientras corren las funciones que
-- comparan `plan_vence`: `ALTER FUNCTION … SET timezone` no toca su cuerpo ni
-- cambia nada fuera de ellas. Dentro, `current_date` y `now()::date` pasan a ser
-- los de Bolivia (también el corte de mes de los contadores, que es lo correcto).
-- La app hace lo mismo en src/lib/fechaBolivia.js.
--
-- Idempotente: se puede correr otra vez y sólo vuelve a fijar el mismo valor.
-- Para deshacer: ALTER FUNCTION <firma> RESET timezone; en las mismas funciones.

DO $$
DECLARE
  f record;
BEGIN
  FOR f IN
    SELECT p.oid::regprocedure AS firma
      FROM pg_proc p
      JOIN pg_namespace n ON n.oid = p.pronamespace
     WHERE n.nspname = 'public'
       AND p.prokind = 'f'
       AND p.prosrc ILIKE '%plan_vence%'
       AND (p.prosrc ILIKE '%current_date%' OR p.prosrc ILIKE '%now()%')
  LOOP
    EXECUTE format('ALTER FUNCTION %s SET timezone = %L', f.firma, 'America/La_Paz');
    RAISE NOTICE 'Hora de Bolivia en %', f.firma;
  END LOOP;
END $$;

-- Comprobación (debe listar gastar_creditos, limitar_pdc_free y compañía, cada
-- una con timezone=America/La_Paz):
-- SELECT p.oid::regprocedure, p.proconfig FROM pg_proc p
--  JOIN pg_namespace n ON n.oid = p.pronamespace
--  WHERE n.nspname = 'public' AND p.prosrc ILIKE '%plan_vence%';
