-- Cuándo se modificó cada PDC (pedido del usuario, 02-10-2026).
--
-- POR QUÉ. El cuaderno arma la guía, el cuadernillo, las evaluaciones y el
-- registro con los PDC del momento de la descarga; lo que no sabía es si un
-- PDC cambió DESPUÉS de que el maestro imprimió esos papeles. Con esta fecha,
-- «Documentos por actualizar» le dice qué volver a descargar.
--
-- Sólo cuenta el CONTENIDO: elegir el formato de descarga (formato_salida) o
-- guardar el enlace del Word (docx_url) no es cambiar el PDC.
--
-- Orden: se aplica DESPUÉS de publicar el frontend, que usa
-- `updated_at ?? created_at` y funciona sin la columna.

ALTER TABLE public.pdcs ADD COLUMN IF NOT EXISTS updated_at timestamptz;
UPDATE public.pdcs SET updated_at = created_at WHERE updated_at IS NULL;
ALTER TABLE public.pdcs ALTER COLUMN updated_at SET DEFAULT now();

CREATE OR REPLACE FUNCTION public.pdcs_tocar_updated_at()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  IF (to_jsonb(NEW) - 'updated_at' - 'formato_salida' - 'docx_url')
     IS DISTINCT FROM
     (to_jsonb(OLD) - 'updated_at' - 'formato_salida' - 'docx_url') THEN
    NEW.updated_at := now();
  ELSE
    NEW.updated_at := OLD.updated_at;
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_pdcs_updated_at ON public.pdcs;
CREATE TRIGGER trg_pdcs_updated_at
  BEFORE UPDATE ON public.pdcs
  FOR EACH ROW EXECUTE FUNCTION public.pdcs_tocar_updated_at();
