-- Promo del Espacio familia POR ESTUDIANTE (dueño, 15-11-2026): Bs 30 el primer
-- hijo y Bs 20 cada hermano, juegos ilimitados hasta el 31-12-2026.
--
-- Una fila del catálogo por cantidad de hijos, para que el trigger
-- `fijar_importe_comprobante` siga poniendo el monto exacto desde la base (un
-- monto que viniera del celular se podría cambiar). Todas con 0 créditos, como
-- la promo de PR #85: al aprobar, el panel deja la cuenta en plan 'pro' hasta el
-- 31-12 y el frontend abre sólo los hijos pagados (src/lib/promoIlimitado.js).
--
-- La fila de antes (Bs 30 hasta 5 hijos) se apaga para que nadie más la compre;
-- quien ya la pagó conserva sus 5 hijos (hijosDePromo). Apagada, el trigger
-- rechaza un comprobante nuevo con ella ('paquete_no_disponible').
--
-- Orden: primero el frontend (que ya sabe leer estas filas), después esto.

INSERT INTO public.cat_paquetes (clave, nombre, descripcion, creditos, precio, destacado, activo, orden)
VALUES
  ('ilimitado-familia-2026-h1', 'Juegos ilimitados · 1 hijo hasta el 31 de diciembre',
   'Bs 30 por estudiante. Todos los juegos del Espacio familia, sin pagar el Pase.', 0, 30, false, true, 92),
  ('ilimitado-familia-2026-h2', 'Juegos ilimitados · 2 hijos hasta el 31 de diciembre',
   'Bs 30 el primero y Bs 20 el segundo. Todos los juegos del Espacio familia, sin pagar el Pase.', 0, 50, false, true, 93),
  ('ilimitado-familia-2026-h3', 'Juegos ilimitados · 3 hijos hasta el 31 de diciembre',
   'Bs 30 el primero y Bs 20 cada hermano. Todos los juegos del Espacio familia, sin pagar el Pase.', 0, 70, false, true, 94),
  ('ilimitado-familia-2026-h4', 'Juegos ilimitados · 4 hijos hasta el 31 de diciembre',
   'Bs 30 el primero y Bs 20 cada hermano. Todos los juegos del Espacio familia, sin pagar el Pase.', 0, 90, false, true, 95),
  ('ilimitado-familia-2026-h5', 'Juegos ilimitados · 5 hijos hasta el 31 de diciembre',
   'Bs 30 el primero y Bs 20 cada hermano. Todos los juegos del Espacio familia, sin pagar el Pase.', 0, 110, false, true, 96)
ON CONFLICT (clave) DO UPDATE
  SET nombre = EXCLUDED.nombre, descripcion = EXCLUDED.descripcion,
      creditos = 0, precio = EXCLUDED.precio, activo = true, actualizado_at = now();

UPDATE public.cat_paquetes SET activo = false, actualizado_at = now()
 WHERE clave = 'ilimitado-familia-2026';
