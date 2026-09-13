-- ─────────────────────────────────────────────────────────────────────────────
-- Respaldos: que no los lea cualquiera y que no sobrevivan a la baja de cuenta
-- ─────────────────────────────────────────────────────────────────────────────
--
-- Hallazgos de la auditoría del 2026-09-13:
--
-- 1. `_respaldo_contenidos_cea_20260901` estaba SIN RLS: con la clave pública
--    cualquiera podía leerla y BORRARLA. Son 9 filas de catálogo, sin datos de
--    nadie, pero era el único ERROR del linter de seguridad. RLS sin políticas =
--    sólo el service role la toca, que es lo que un respaldo necesita.
--
-- 2. `eliminar_mi_cuenta()` borra `auth.users` y la cascada se lleva `users` y
--    `pdcs`, pero NO los respaldos: `pdcs_respaldo_2026_08_15` guarda las semanas
--    de cada PDC (por id de PDC) y `_respaldo_planes_20260828` el plan y los
--    créditos (por id de usuario). La política de privacidad promete borrar los
--    datos al dar de baja la cuenta. Ahora la función limpia también sus filas
--    ANTES de borrar el usuario: después ya no se sabría qué PDC eran suyos.
--
-- No se borra ningún respaldo entero: decidir si ya cumplieron su función es del
-- dueño del proyecto.

ALTER TABLE public._respaldo_contenidos_cea_20260901 ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.eliminar_mi_cuenta()
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
DECLARE
  uid uuid := auth.uid();
BEGIN
  IF uid IS NULL THEN
    RAISE EXCEPTION 'no_autenticado';
  END IF;

  -- Los respaldos no tienen FK a la cuenta, así que la cascada no los alcanza.
  -- Se comprueba que existan: son tablas temporales y pueden desaparecer.
  IF to_regclass('public.pdcs_respaldo_2026_08_15') IS NOT NULL THEN
    DELETE FROM public.pdcs_respaldo_2026_08_15
     WHERE id IN (SELECT id FROM public.pdcs WHERE user_id = uid);
  END IF;
  IF to_regclass('public._respaldo_planes_20260828') IS NOT NULL THEN
    DELETE FROM public._respaldo_planes_20260828 WHERE id = uid;
  END IF;

  DELETE FROM auth.users WHERE id = uid;
END;
$function$;
