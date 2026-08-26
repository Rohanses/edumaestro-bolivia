-- CEA · abre el nivel en todas las restricciones que enumeran niveles válidos.
--
-- Mismo motivo que con BTH: cada tabla del catálogo lleva su CHECK con la lista
-- escrita a mano, y sin ampliarla ni se puede cargar el catálogo ni el maestro
-- puede guardar su planificación.
--
-- Se hace en dos pasos porque las definiciones NO son todas iguales:
--
--   * La mayoría es `CHECK ((nivel = ANY (ARRAY[...])))` y se amplía sola con el
--     bloque de abajo, que reescribe la lista conservando lo que ya permitía.
--   * `cat_adaptaciones` y `cat_recursos_didacticos` son
--     `CHECK (((nivel IS NULL) OR (nivel = ANY (ARRAY[...]))))` —admiten NULL— y
--     terminan con un paréntesis más, así que el patrón no las alcanza. Van
--     explícitas.
--
-- Idempotente: el bloque salta las que ya tienen 'CEA' y los ALTER explícitos
-- usan DROP IF EXISTS.

DO $$
DECLARE r record; nueva text;
BEGIN
  FOR r IN
    SELECT rel.relname AS t, con.conname AS c, pg_get_constraintdef(con.oid) AS d
      FROM pg_constraint con
      JOIN pg_class rel ON rel.oid = con.conrelid
      JOIN pg_namespace n ON n.oid = rel.relnamespace
     WHERE n.nspname = 'public' AND con.contype = 'c'
       AND pg_get_constraintdef(con.oid) LIKE '%nivel = ANY%'
       AND pg_get_constraintdef(con.oid) NOT LIKE '%''CEA''%'
  LOOP
    nueva := regexp_replace(r.d, '\]\)\)\)$', ', ''CEA''::text])))');
    IF nueva <> r.d THEN
      EXECUTE format('ALTER TABLE public.%I DROP CONSTRAINT %I', r.t, r.c);
      EXECUTE format('ALTER TABLE public.%I ADD CONSTRAINT %I %s', r.t, r.c, nueva);
    END IF;
  END LOOP;
END $$;

ALTER TABLE public.cat_adaptaciones DROP CONSTRAINT IF EXISTS cat_adaptaciones_nivel_check;
ALTER TABLE public.cat_adaptaciones ADD CONSTRAINT cat_adaptaciones_nivel_check
  CHECK (nivel IS NULL OR nivel = ANY (ARRAY['Inicial', 'Primaria', 'Secundaria', 'Especial', 'BTH', 'CEA']));

ALTER TABLE public.cat_recursos_didacticos DROP CONSTRAINT IF EXISTS cat_recursos_didacticos_nivel_check;
ALTER TABLE public.cat_recursos_didacticos ADD CONSTRAINT cat_recursos_didacticos_nivel_check
  CHECK (nivel IS NULL OR nivel = ANY (ARRAY['Inicial', 'Primaria', 'Secundaria', 'Especial', 'BTH', 'CEA']));
