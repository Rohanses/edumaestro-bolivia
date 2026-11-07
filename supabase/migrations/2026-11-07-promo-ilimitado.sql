-- «Última promoción» (dueño, 07-11-2026): todo ilimitado hasta el 31-12-2026
-- por Bs 33, a la venta hasta el 22-11-2026.
--
-- Es un paquete más del catálogo, con 0 créditos:
--   · `fijar_importe_comprobante` pone monto = 33 y creditos = 0 desde aquí.
--   · `anticipar_creditos_comprobante` no adelanta nada (v_creditos <= 0).
--   · `admin_aprobar_comprobante` no suma créditos; el panel, al aprobarlo,
--     deja la cuenta en plan 'pro' con plan_vence = 2026-12-31
--     (src/lib/promoIlimitado.js). Ese plan vigente ya es ilimitado para los
--     PDC (`limitar_pdc_free`) y el Cuaderno/Packs (`gastar_creditos`).
-- La fecha límite de compra la aplica el frontend; después del 22-11 se puede
-- apagar desde el panel (Paquetes) o con:
--   UPDATE public.cat_paquetes SET activo = false WHERE clave = 'ilimitado-2026';
--
-- Lo único que cambia en la base: el catálogo acepta un paquete de 0 créditos
-- y entra la fila de la promo.

ALTER TABLE public.cat_paquetes DROP CONSTRAINT IF EXISTS cat_paquetes_creditos_check;
ALTER TABLE public.cat_paquetes ADD CONSTRAINT cat_paquetes_creditos_check CHECK (creditos >= 0);

INSERT INTO public.cat_paquetes (clave, nombre, descripcion, creditos, precio, destacado, activo, orden)
VALUES ('ilimitado-2026', 'Todo ilimitado hasta el 31 de diciembre',
        'PDC, herramientas del Cuaderno y Packs didácticos sin gastar créditos. Última promoción del año.',
        0, 33, false, true, 90)
ON CONFLICT (clave) DO UPDATE
  SET nombre = EXCLUDED.nombre, descripcion = EXCLUDED.descripcion,
      creditos = 0, precio = 33, activo = true, actualizado_at = now();

-- La de las cuentas de familia (dueño, 07-11-2026): Bs 20, todos los hijos
-- ilimitados hasta el 31-12. Mismo plan al aprobar; el candado del Pase vive en
-- el frontend y se abre con cualquier plan vigente.
INSERT INTO public.cat_paquetes (clave, nombre, descripcion, creditos, precio, destacado, activo, orden)
VALUES ('ilimitado-familia-2026', 'Todos tus hijos ilimitados hasta el 31 de diciembre',
        'Los juegos del Espacio familia abiertos para todos tus hijos, sin pagar el Pase de cada uno. Última promoción del año.',
        0, 20, false, true, 91)
ON CONFLICT (clave) DO UPDATE
  SET nombre = EXCLUDED.nombre, descripcion = EXCLUDED.descripcion,
      creditos = 0, precio = 20, activo = true, actualizado_at = now();
