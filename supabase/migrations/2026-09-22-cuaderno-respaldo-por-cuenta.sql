-- El cuaderno del maestro guardado en SU cuenta, para abrirlo en otro equipo.
--
-- POR QUÉ. La lista, el horario y las asistencias vivían sólo en el navegador
-- donde se cargaron: el maestro subía su lista en la computadora y en el celular
-- no veía nada (lo reportó el usuario, 22-09-2026). Guardarlo en la cuenta es
-- OPCIONAL y lo enciende cada maestro: aquí van nombres, RUDE y C.I. de menores.
--
-- Una fila por maestro. Se borra con la cuenta (ON DELETE CASCADE): un respaldo
-- que sobreviva al borrado de la cuenta ya fue un hallazgo de auditoría antes.
--
-- APLICADA Y VERIFICADA en producción el 2026-09-22 (RLS activa, una política,
-- trigger de tamaño y borrado en cascada).
CREATE TABLE IF NOT EXISTS public.cuaderno_respaldos (
  user_id        uuid PRIMARY KEY REFERENCES auth.users (id) ON DELETE CASCADE,
  payload        jsonb NOT NULL,
  actualizado_en timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.cuaderno_respaldos ENABLE ROW LEVEL SECURITY;

-- Sólo el dueño. Ni siquiera hay política para admin: el cuaderno es del maestro.
DROP POLICY IF EXISTS "cuaderno_respaldos_dueno" ON public.cuaderno_respaldos;
CREATE POLICY "cuaderno_respaldos_dueno" ON public.cuaderno_respaldos
  FOR ALL TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

-- Tope de tamaño: un cuaderno son unos 300 KB; 2 MB deja margen de sobra y evita
-- que un archivo raro llene la base. Va en trigger porque las funciones que miden
-- el tamaño no son inmutables y no sirven en un CHECK.
CREATE OR REPLACE FUNCTION public.limitar_cuaderno_respaldo()
RETURNS trigger LANGUAGE plpgsql SET search_path TO 'public' AS $$
BEGIN
  IF pg_column_size(NEW.payload) > 2 * 1024 * 1024 THEN
    RAISE EXCEPTION 'cuaderno_demasiado_grande';
  END IF;
  NEW.actualizado_en := now();
  RETURN NEW;
END; $$;

DROP TRIGGER IF EXISTS trg_limitar_cuaderno_respaldo ON public.cuaderno_respaldos;
CREATE TRIGGER trg_limitar_cuaderno_respaldo
  BEFORE INSERT OR UPDATE ON public.cuaderno_respaldos
  FOR EACH ROW EXECUTE FUNCTION public.limitar_cuaderno_respaldo();
