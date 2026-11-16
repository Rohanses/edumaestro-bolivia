-- Hermanos que se suman DESPUÉS de pagar la promo del Espacio familia (dueño,
-- 15-11-2026): la familia que pagó 1 hijo y a los días agrega otro paga Bs 20
-- por él, no la promo entera otra vez. Una fila por cantidad (1 a 4), para que
-- el trigger `fijar_importe_comprobante` ponga el monto desde la base.
-- Los hijos abiertos son la suma de todas las promos aprobadas de la cuenta
-- (src/lib/promoIlimitado.js, hijosPagadosDe).
-- Orden: primero el frontend, después esto.

INSERT INTO public.cat_paquetes (clave, nombre, descripcion, creditos, precio, destacado, activo, orden)
VALUES
  ('ilimitado-familia-2026-mas1', 'Sumar 1 hermano hasta el 31 de diciembre',
   'Bs 20 por hermano, para quien ya pagó la promo. Todos los juegos del Espacio familia.', 0, 20, false, true, 97),
  ('ilimitado-familia-2026-mas2', 'Sumar 2 hermanos hasta el 31 de diciembre',
   'Bs 20 por hermano, para quien ya pagó la promo. Todos los juegos del Espacio familia.', 0, 40, false, true, 98),
  ('ilimitado-familia-2026-mas3', 'Sumar 3 hermanos hasta el 31 de diciembre',
   'Bs 20 por hermano, para quien ya pagó la promo. Todos los juegos del Espacio familia.', 0, 60, false, true, 99),
  ('ilimitado-familia-2026-mas4', 'Sumar 4 hermanos hasta el 31 de diciembre',
   'Bs 20 por hermano, para quien ya pagó la promo. Todos los juegos del Espacio familia.', 0, 80, false, true, 100)
ON CONFLICT (clave) DO UPDATE
  SET nombre = EXCLUDED.nombre, descripcion = EXCLUDED.descripcion,
      creditos = 0, precio = EXCLUDED.precio, activo = true, actualizado_at = now();
