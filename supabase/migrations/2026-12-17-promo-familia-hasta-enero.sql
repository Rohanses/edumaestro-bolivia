-- «Pase vacaciones» (dueño, 17-12-2026): la promo de familias (Bs 30 el primer
-- hijo, Bs 20 cada hermano) sigue hasta el 31-01-2027, mismo precio, y quien
-- ya la pagó también juega hasta el 31-01 sin pagar más. La promo de maestros
-- (Bs 33) NO cambia: sigue hasta el 31-12.
--
-- Va DESPUÉS del frontend (PR con venceFamilia = 2027-01-31): al revés, la app
-- seguiría diciendo «31 de diciembre» a quien la base ya extendió.

BEGIN;

-- 1. Los nombres del catálogo que ve la familia al pagar.
UPDATE public.cat_paquetes
   SET nombre = replace(nombre, '31 de diciembre', '31 de enero'),
       actualizado_at = now()
 WHERE clave LIKE 'ilimitado-familia-2026%'
   AND nombre LIKE '%31 de diciembre%';

-- 2. Quien ya pagó la promo de familia: de 31-12 a 31-01. Sólo cuentas con un
--    comprobante de familia aprobado; el maestro de la promo Bs 33 no se toca.
UPDATE public.users u
   SET plan_vence = DATE '2027-01-31'
 WHERE u.plan = 'pro'
   AND u.plan_vence = DATE '2026-12-31'
   AND EXISTS (
     SELECT 1 FROM public.comprobantes_pago c
      WHERE c.user_id = u.id
        AND c.estado = 'aprobado'
        AND c.paquete_clave LIKE 'ilimitado-familia-2026%'
   );

-- 3. Familias importadas desde la hoja (invitación ya pagada): su pase vencía
--    el 31-12 a medianoche de Bolivia (= 01-01 04:00 UTC).
ALTER TABLE public.familia_invitaciones
  ALTER COLUMN pagado_hasta SET DEFAULT '2027-02-01 04:00:00+00';

UPDATE public.familia_invitaciones
   SET pagado_hasta = '2027-02-01 04:00:00+00'
 WHERE pagado_hasta = '2027-01-01 04:00:00+00';

-- trg_proteger_pase_hasta devuelve el valor viejo en silencio si no se abre
-- la llave (así pasó la primera vez, 17-12-2026: 0 hijos cambiados).
SELECT set_config('app.pase_familia', '1', true);
UPDATE public.familia_hijos
   SET pase_hasta = '2027-02-01 04:00:00+00'
 WHERE pase_hasta = '2027-01-01 04:00:00+00';
SELECT set_config('app.pase_familia', '', true);

COMMIT;

-- Comprobar:
-- SELECT clave, nombre, precio, activo FROM cat_paquetes WHERE clave LIKE 'ilimitado-familia-2026%' ORDER BY orden;
-- SELECT plan_vence, count(*) FROM users WHERE plan = 'pro' GROUP BY 1;
-- SELECT pase_hasta, count(*) FROM familia_hijos WHERE pase_hasta > now() GROUP BY 1;
