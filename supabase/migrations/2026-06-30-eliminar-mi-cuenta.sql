-- ════════════════════════════════════════════════════════════════════
-- Autoeliminación de cuenta (derecho de supresión / autodeterminación informática)
-- ════════════════════════════════════════════════════════════════════
-- RPC que el usuario autenticado llama para borrar SU propia cuenta. Borra de
-- auth.users; la cascada (ON DELETE CASCADE) limpia public.users, pdcs y
-- comprobantes_pago. SECURITY DEFINER para poder tocar auth.users; solo borra la
-- fila de auth.uid(), así que nadie puede borrar a otro. Idempotente.
-- Nota: los archivos de comprobantes en Storage NO se borran aquí (gestionar
-- aparte si se requiere retención mínima legal). Aplicar en Supabase.
-- ════════════════════════════════════════════════════════════════════

CREATE OR REPLACE FUNCTION public.eliminar_mi_cuenta()
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  uid uuid := auth.uid();
BEGIN
  IF uid IS NULL THEN
    RAISE EXCEPTION 'no_autenticado';
  END IF;
  DELETE FROM auth.users WHERE id = uid;
END;
$$;

-- Solo usuarios autenticados pueden invocarla (y solo borra su propia cuenta).
REVOKE ALL ON FUNCTION public.eliminar_mi_cuenta() FROM public, anon;
GRANT EXECUTE ON FUNCTION public.eliminar_mi_cuenta() TO authenticated;
