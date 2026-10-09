-- Segunda barrera para las funciones SECURITY DEFINER (auditoría del 09-10-2026,
-- advisor «anon_security_definer_function_executable»).
--
-- Todas las admin_* ya verifican is_admin() por dentro y las «mis_*» usan
-- auth.uid() (nulo sin sesión), así que hoy nadie puede abusar de ellas. Pero
-- se podían LLAMAR sin iniciar sesión: si una función nueva olvida la
-- verificación, quedaría abierta al mundo. La app sólo las usa con sesión.
--
-- Las funciones de disparador (fijar_importe_comprobante, sellar_mensaje_soporte,
-- tocar_sugerencia_al_responder) no se llaman por RPC: un disparador no pide
-- EXECUTE al usuario que dispara, sólo al crearlo. Se cierran del todo.

REVOKE EXECUTE ON FUNCTION public.admin_conteo_segmentos() FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.admin_responder_reporte(bigint, text, text) FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.admin_tablero() FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.admin_usuarios_panel(text, text, integer) FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.admin_vender_paquetes(uuid, integer, text, text) FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.admin_ventas() FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.marcar_reporte_leido(bigint) FROM PUBLIC, anon;
REVOKE EXECUTE ON FUNCTION public.mis_respuestas_sin_leer() FROM PUBLIC, anon;

GRANT EXECUTE ON FUNCTION public.admin_conteo_segmentos() TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_responder_reporte(bigint, text, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_tablero() TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_usuarios_panel(text, text, integer) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_vender_paquetes(uuid, integer, text, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_ventas() TO authenticated;
GRANT EXECUTE ON FUNCTION public.marcar_reporte_leido(bigint) TO authenticated;
GRANT EXECUTE ON FUNCTION public.mis_respuestas_sin_leer() TO authenticated;

REVOKE EXECUTE ON FUNCTION public.fijar_importe_comprobante() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.sellar_mensaje_soporte() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.tocar_sugerencia_al_responder() FROM PUBLIC, anon, authenticated;
