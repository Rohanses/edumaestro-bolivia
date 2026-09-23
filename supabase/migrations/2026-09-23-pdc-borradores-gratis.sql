-- Los PDC a medias, guardados en la cuenta del maestro y SIN cobrar.
--
-- POR QUÉ. De 425 maestros que guardaron un PDC en 60 días, sólo 187 se
-- llevaron el Word: 238 creyeron que terminaban al guardar. El cobro estaba
-- justo en el paso equivocado. Ahora armar y guardar es gratis, y el crédito se
-- cobra al descargar, que es cuando el maestro tiene algo en la mano.
--
-- El cobro NO cambia de sitio en la base: sigue en `limitar_pdc_free`, sobre el
-- INSERT en `pdcs`. Lo que cambia es que un borrador ya no entra en `pdcs`;
-- vive aquí hasta que el maestro descarga, y entonces se inserta y se cobra.
--
-- APLICADA en producción el 2026-09-23 (RLS de dueño verificada: anon ve 0).
CREATE TABLE IF NOT EXISTS public.pdc_borradores (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id        uuid NOT NULL REFERENCES auth.users (id) ON DELETE CASCADE,
  payload        jsonb NOT NULL,
  actualizado_en timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS pdc_borradores_user_idx
  ON public.pdc_borradores (user_id, actualizado_en DESC);

ALTER TABLE public.pdc_borradores ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "pdc_borradores_dueno" ON public.pdc_borradores;
CREATE POLICY "pdc_borradores_dueno" ON public.pdc_borradores
  FOR ALL TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Un borrador son unos 30 KB. 1 MB por borrador y 30 borradores por maestro
-- dejan margen de sobra y evitan que la tabla crezca sin control.
CREATE OR REPLACE FUNCTION public.limitar_pdc_borrador()
RETURNS trigger LANGUAGE plpgsql SET search_path TO 'public' AS $$
DECLARE cuantos integer;
BEGIN
  IF pg_column_size(NEW.payload) > 1024 * 1024 THEN
    RAISE EXCEPTION 'borrador_demasiado_grande';
  END IF;
  IF TG_OP = 'INSERT' THEN
    SELECT count(*) INTO cuantos FROM public.pdc_borradores WHERE user_id = NEW.user_id;
    IF cuantos >= 30 THEN
      -- Se va el más viejo: el maestro no tiene por qué limpiar borradores.
      DELETE FROM public.pdc_borradores
       WHERE id = (SELECT id FROM public.pdc_borradores
                    WHERE user_id = NEW.user_id ORDER BY actualizado_en ASC LIMIT 1);
    END IF;
  END IF;
  NEW.actualizado_en := now();
  RETURN NEW;
END; $$;

DROP TRIGGER IF EXISTS trg_limitar_pdc_borrador ON public.pdc_borradores;
CREATE TRIGGER trg_limitar_pdc_borrador
  BEFORE INSERT OR UPDATE ON public.pdc_borradores
  FOR EACH ROW EXECUTE FUNCTION public.limitar_pdc_borrador();
