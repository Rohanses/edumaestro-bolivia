-- Limpieza de tablas que ya no usa nadie (pedido del usuario, 02-10-2026).
--
--   · Respaldos de una sola vez, de antes de migraciones que ya se aplicaron y
--     verificaron: pdcs del 15-08, planes del 28-08 y contenidos CEA del 01-09.
--   · Las cuatro avelino_*: de otra aplicación, huérfanas en esta base, con
--     correos y hashes; desde el 14-08 sólo estaban bloqueadas con RLS.
--
-- Nada depende de ellas: sin vistas, sin claves foráneas de fuera (las de
-- avelino_users vienen de las otras avelino_*) y la única función que nombra
-- dos de ellas, eliminar_mi_cuenta(), comprueba con to_regclass que existan.
DROP TABLE IF EXISTS public.pdcs_respaldo_2026_08_15;
DROP TABLE IF EXISTS public._respaldo_planes_20260828;
DROP TABLE IF EXISTS public._respaldo_contenidos_cea_20260901;
DROP TABLE IF EXISTS public.avelino_history;
DROP TABLE IF EXISTS public.avelino_transactions;
DROP TABLE IF EXISTS public.avelino_user_documents;
DROP TABLE IF EXISTS public.avelino_users;
