-- DATOS POR COLEGIO, PASO 3: el colegio oficial por código SIE y el personal
-- que entra con un código del director (30-12-2026).
--
-- Informe: https://claude.ai/artifact/84oZZjmV2UfHwotKF4hEwz (paso 3).
-- NO APLICADA. Va DESPUÉS de direccion-base/licencias-conducta/recojo (ya
-- aplicadas el 25-12-2026) y del frontend, con su propio «sí» del dueño.
--
-- POR QUÉ. El colegio era texto libre: «U.E. San José» y «San Jose» eran dos
-- colegios para la base, y cualquiera podía registrar «su» colegio otra vez.
-- Ahora el código SIE (8 dígitos, el del Ministerio) identifica al colegio y
-- no se repite, y el personal no se elige a sí mismo: el director genera un
-- código por rol y quien lo canjea queda como miembro de ESE colegio. Lo que
-- ya existe no se toca: users.unidad_educativa (texto) sigue igual.
-- Idempotente.

-- ── 1. El SIE: sólo 8 dígitos y uno por colegio ────────────────────────────
-- NOT VALID: si en la base ya hubiera un SIE mal escrito, no se rompe nada;
-- la regla vale para lo nuevo y lo que se edite.
DO $$ BEGIN
  ALTER TABLE public.unidades_educativas
    ADD CONSTRAINT unidades_educativas_sie_formato
    CHECK (codigo_sie IS NULL OR codigo_sie ~ '^[0-9]{8}$') NOT VALID;
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

-- Si ya hay dos colegios con el mismo SIE, el índice no se crea y se avisa:
-- hay que juntarlos a mano antes (y volver a correr esta migración).
DO $$ BEGIN
  IF EXISTS (SELECT codigo_sie FROM public.unidades_educativas
              WHERE codigo_sie IS NOT NULL GROUP BY codigo_sie HAVING count(*) > 1) THEN
    RAISE NOTICE 'Hay colegios con el mismo código SIE: el índice único no se creó.';
  ELSE
    CREATE UNIQUE INDEX IF NOT EXISTS unidades_educativas_sie_unico
      ON public.unidades_educativas (codigo_sie) WHERE codigo_sie IS NOT NULL;
  END IF;
END $$;

-- ¿Ya está registrado este colegio? Devuelve sólo nombre y si tiene director:
-- así quien llega con el mismo SIE pide el código al director en vez de
-- crear un duplicado. No devuelve quién es el director.
CREATE OR REPLACE FUNCTION public.colegio_por_sie(p_sie text)
RETURNS TABLE (id uuid, nombre text, con_director boolean)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT u.id, u.nombre, u.director_id IS NOT NULL
    FROM public.unidades_educativas u
   WHERE u.codigo_sie = regexp_replace(COALESCE(p_sie, ''), '\D', '', 'g')
     AND auth.uid() IS NOT NULL
   LIMIT 1;
$$;
REVOKE ALL ON FUNCTION public.colegio_por_sie(text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.colegio_por_sie(text) TO authenticated;

-- ── 2. Códigos de invitación del personal ──────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_invitaciones (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  codigo     text NOT NULL UNIQUE CHECK (codigo ~ '^[A-HJ-NP-Z2-9]{8}$'),
  -- El director no se invita: lo es quien registró el colegio.
  rol        text NOT NULL CHECK (rol IN ('secretaria','regente','portero','docente')),
  usos_max   int  NOT NULL DEFAULT 1 CHECK (usos_max BETWEEN 1 AND 200),
  usos       int  NOT NULL DEFAULT 0 CHECK (usos >= 0),
  vence      timestamptz NOT NULL DEFAULT now() + interval '7 days',
  anulada    boolean NOT NULL DEFAULT false,
  creada_por uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS direccion_invitaciones_ue_idx ON public.direccion_invitaciones (ue_id);

ALTER TABLE public.direccion_invitaciones ENABLE ROW LEVEL SECURITY;
-- Sólo el director ve y anula los códigos de su colegio. Se crean y canjean
-- por las funciones de abajo (nadie inserta a mano).
DROP POLICY IF EXISTS ver ON public.direccion_invitaciones;
CREATE POLICY ver ON public.direccion_invitaciones FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']));
DROP POLICY IF EXISTS anular ON public.direccion_invitaciones;
CREATE POLICY anular ON public.direccion_invitaciones FOR UPDATE TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director']));
REVOKE INSERT, DELETE ON public.direccion_invitaciones FROM authenticated, anon;

-- Sin letras que se confunden al dictarlas por teléfono (I, O, 0, 1).
CREATE OR REPLACE FUNCTION public._codigo_personal_nuevo()
RETURNS text LANGUAGE plpgsql VOLATILE SET search_path = public AS $$
DECLARE
  letras constant text := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  c text;
BEGIN
  LOOP
    SELECT string_agg(substr(letras, 1 + floor(random() * length(letras))::int, 1), '')
      INTO c FROM generate_series(1, 8);
    EXIT WHEN NOT EXISTS (SELECT 1 FROM public.direccion_invitaciones WHERE codigo = c);
  END LOOP;
  RETURN c;
END $$;
REVOKE ALL ON FUNCTION public._codigo_personal_nuevo() FROM public, anon, authenticated;

-- El director crea un código para un rol. Para docentes conviene un código
-- de varios usos (todo el plantel en una reunión); para portería, de uno.
CREATE OR REPLACE FUNCTION public.direccion_crear_invitacion(
  p_ue uuid, p_rol text, p_usos int DEFAULT 1, p_dias int DEFAULT 7)
RETURNS text LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE c text;
BEGIN
  IF NOT public.direccion_tiene_rol(p_ue, ARRAY['director']) THEN
    RAISE EXCEPTION 'Sólo el director o la directora crea códigos';
  END IF;
  c := public._codigo_personal_nuevo();
  INSERT INTO public.direccion_invitaciones (ue_id, codigo, rol, usos_max, vence)
  VALUES (p_ue, c, p_rol, LEAST(GREATEST(COALESCE(p_usos, 1), 1), 200),
          now() + make_interval(days => LEAST(GREATEST(COALESCE(p_dias, 7), 1), 30)));
  RETURN c;
END $$;
REVOKE ALL ON FUNCTION public.direccion_crear_invitacion(uuid, text, int, int) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.direccion_crear_invitacion(uuid, text, int, int) TO authenticated;

-- Quien canjea queda como miembro con ese rol. Si su perfil no tenía colegio
-- oficial, éste pasa a ser el suyo (no se pisa uno que ya tenía).
CREATE OR REPLACE FUNCTION public.direccion_unirme(p_codigo text)
RETURNS TABLE (ue_id uuid, nombre text, rol text)
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
#variable_conflict use_column
DECLARE
  inv public.direccion_invitaciones%ROWTYPE;
  yo uuid := auth.uid();
BEGIN
  IF yo IS NULL THEN RAISE EXCEPTION 'Inicia sesión para unirte'; END IF;
  SELECT * INTO inv FROM public.direccion_invitaciones
   WHERE codigo = upper(regexp_replace(COALESCE(p_codigo, ''), '[^A-Za-z0-9]', '', 'g'))
   FOR UPDATE;
  IF NOT FOUND OR inv.anulada OR inv.vence < now() OR inv.usos >= inv.usos_max THEN
    RAISE EXCEPTION 'Ese código no sirve: pide uno nuevo a la dirección';
  END IF;
  -- Canjear dos veces el mismo código no gasta otro uso.
  IF NOT EXISTS (SELECT 1 FROM public.direccion_miembros m
                  WHERE m.ue_id = inv.ue_id AND m.user_id = yo AND m.rol = inv.rol) THEN
    INSERT INTO public.direccion_miembros (ue_id, user_id, rol) VALUES (inv.ue_id, yo, inv.rol);
    UPDATE public.direccion_invitaciones SET usos = usos + 1 WHERE id = inv.id;
  END IF;
  UPDATE public.users SET unidad_educativa_id = inv.ue_id
   WHERE id = yo AND unidad_educativa_id IS NULL;
  RETURN QUERY SELECT u.id, u.nombre, inv.rol FROM public.unidades_educativas u WHERE u.id = inv.ue_id;
END $$;
REVOKE ALL ON FUNCTION public.direccion_unirme(text) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.direccion_unirme(text) TO authenticated;

-- El personal de la UE con su nombre, para la pantalla del director (la
-- tabla users no se abre: sólo nombre y rol de los de SU colegio).
CREATE OR REPLACE FUNCTION public.direccion_personal(p_ue uuid)
RETURNS TABLE (user_id uuid, nombre text, rol text, desde timestamptz)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT m.user_id, COALESCE(NULLIF(btrim(u.nombre_completo), ''), 'Sin nombre'), m.rol, m.created_at
    FROM public.direccion_miembros m JOIN public.users u ON u.id = m.user_id
   WHERE m.ue_id = p_ue AND public.direccion_tiene_rol(p_ue, ARRAY['director'])
   ORDER BY m.rol, 2;
$$;
REVOKE ALL ON FUNCTION public.direccion_personal(uuid) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.direccion_personal(uuid) TO authenticated;
