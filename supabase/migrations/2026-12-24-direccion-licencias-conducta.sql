-- MÓDULO DIRECCIÓN, PARTE 2: licencias y conducta (24-12-2026).
-- Diseño: https://claude.ai/artifact/5wQnadY1DZj5ZfNZ33cCVs (pasos 4 y 5).
-- NO APLICADA. Va DESPUÉS de 2026-12-24-direccion-base.sql y del frontend, y
-- necesita su propio «sí» del dueño.
--
-- Salud en una palabra: la licencia dice sólo «salud»; el certificado va a un
-- almacenamiento privado que sólo abre la dirección.

-- ── Licencias ───────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_licencias (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  tipo          text NOT NULL CHECK (tipo IN ('salud','familiar','otro')),
  desde         date NOT NULL,
  hasta         date NOT NULL,
  motivo        text NOT NULL DEFAULT '' CHECK (length(motivo) <= 120),
  pedida_por    uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  estado        text NOT NULL DEFAULT 'pendiente' CHECK (estado IN ('pendiente','aprobada','rechazada')),
  revisada_por  uuid REFERENCES public.users(id) ON DELETE SET NULL,
  revisada_en   timestamptz,
  created_at    timestamptz NOT NULL DEFAULT now(),
  CHECK (hasta >= desde AND hasta - desde <= 90)
);
CREATE INDEX IF NOT EXISTS direccion_licencias_fechas ON public.direccion_licencias (ue_id, desde, hasta);

CREATE TABLE IF NOT EXISTS public.direccion_licencia_adjuntos (
  id           uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id        uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  licencia_id  uuid NOT NULL REFERENCES public.direccion_licencias(id) ON DELETE CASCADE,
  archivo_path text NOT NULL,
  created_at   timestamptz NOT NULL DEFAULT now()
);

-- Aprobar o rechazar es SÓLO del director, y la secretaría no puede tocar
-- el estado al registrar: este trigger lo fija, sea quien sea.
CREATE OR REPLACE FUNCTION public.direccion_licencia_estado()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.estado <> 'pendiente' AND NOT public.direccion_tiene_rol(NEW.ue_id, ARRAY['director']) THEN
      NEW.estado := 'pendiente';
    END IF;
  ELSIF NEW.estado IS DISTINCT FROM OLD.estado THEN
    IF NOT public.direccion_tiene_rol(NEW.ue_id, ARRAY['director']) THEN
      RAISE EXCEPTION 'Sólo la dirección aprueba o rechaza licencias';
    END IF;
  END IF;
  IF NEW.estado <> 'pendiente' AND (TG_OP = 'INSERT' OR NEW.estado IS DISTINCT FROM OLD.estado) THEN
    NEW.revisada_por := auth.uid();
    NEW.revisada_en := now();
  END IF;
  RETURN NEW;
END $$;
DROP TRIGGER IF EXISTS estado ON public.direccion_licencias;
CREATE TRIGGER estado BEFORE INSERT OR UPDATE ON public.direccion_licencias
  FOR EACH ROW EXECUTE FUNCTION public.direccion_licencia_estado();

-- ── Conducta ────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_conducta_categorias (
  id       uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id    uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  nombre   text NOT NULL CHECK (length(nombre) BETWEEN 2 AND 60),
  tipo     text NOT NULL CHECK (tipo IN ('merito','incidente')),
  gravedad text CHECK (gravedad IN ('leve','grave','muy_grave')),
  UNIQUE (ue_id, nombre),
  CHECK ((tipo = 'merito') = (gravedad IS NULL))
);

CREATE TABLE IF NOT EXISTS public.direccion_conducta_registros (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id  uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  categoria_id   uuid NOT NULL REFERENCES public.direccion_conducta_categorias(id) ON DELETE RESTRICT,
  fecha          date NOT NULL DEFAULT current_date,
  que_paso       text CHECK (length(que_paso) <= 600),
  que_se_hizo    text CHECK (length(que_se_hizo) <= 600),
  visible_padre  boolean NOT NULL DEFAULT false,
  estado         text NOT NULL DEFAULT 'abierto' CHECK (estado IN ('abierto','seguimiento','cerrado')),
  registrado_por uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  created_at     timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS direccion_conducta_est ON public.direccion_conducta_registros (ue_id, estudiante_id, fecha);

CREATE TABLE IF NOT EXISTS public.direccion_citaciones (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  registro_id   uuid REFERENCES public.direccion_conducta_registros(id) ON DELETE SET NULL,
  fecha_hora    timestamptz NOT NULL,
  motivo        text NOT NULL CHECK (length(motivo) BETWEEN 3 AND 200),
  asistio       boolean,
  creada_por    uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL
);

-- ¿Es el usuario tutor del curso del estudiante (gestión activa)?
CREATE OR REPLACE FUNCTION public.direccion_es_tutor_de(p_est uuid)
RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.direccion_matriculas m
      JOIN public.direccion_cursos c ON c.id = m.curso_id AND c.tutor_id = auth.uid()
      JOIN public.direccion_gestiones g ON g.id = c.gestion_id AND g.activa
     WHERE m.estudiante_id = p_est);
$$;
REVOKE ALL ON FUNCTION public.direccion_es_tutor_de(uuid) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_es_tutor_de(uuid) TO authenticated;

-- Borrado (diseño, por defecto): un año después de que el estudiante deja el
-- colegio se borra lo que pasó y lo que se hizo; quedan la categoría y la
-- fecha para los totales. Se corre a mano o con un cron cuando se active.
CREATE OR REPLACE FUNCTION public.direccion_limpiar_conducta()
RETURNS int LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE n int;
BEGIN
  UPDATE public.direccion_conducta_registros r
     SET que_paso = NULL, que_se_hizo = NULL
    FROM public.direccion_estudiantes e
   WHERE e.id = r.estudiante_id AND e.estado <> 'activo'
     AND e.retirado_en IS NOT NULL AND e.retirado_en < current_date - 365
     AND (r.que_paso IS NOT NULL OR r.que_se_hizo IS NOT NULL);
  GET DIAGNOSTICS n = ROW_COUNT;
  RETURN n;
END $$;
REVOKE ALL ON FUNCTION public.direccion_limpiar_conducta() FROM public, authenticated;

DROP TRIGGER IF EXISTS auditar ON public.direccion_licencias;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_licencias
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();
DROP TRIGGER IF EXISTS auditar ON public.direccion_conducta_registros;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_conducta_registros
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();

-- ── Reglas de acceso (RLS) ──────────────────────────────────────────────────
ALTER TABLE public.direccion_licencias           ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_licencia_adjuntos   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_conducta_categorias ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_conducta_registros  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_citaciones          ENABLE ROW LEVEL SECURITY;

-- Licencias: ven dirección, secretaría y regente; registran dirección y
-- secretaría; el estado lo cuida el trigger de arriba.
DROP POLICY IF EXISTS ver ON public.direccion_licencias;
CREATE POLICY ver ON public.direccion_licencias FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente']));
DROP POLICY IF EXISTS registrar ON public.direccion_licencias;
CREATE POLICY registrar ON public.direccion_licencias FOR INSERT TO authenticated
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
              AND public.direccion_estudiante_es_de(estudiante_id, ue_id));
DROP POLICY IF EXISTS cambiar ON public.direccion_licencias;
CREATE POLICY cambiar ON public.direccion_licencias FOR UPDATE TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']));

-- Certificados: sólo la dirección.
DROP POLICY IF EXISTS director ON public.direccion_licencia_adjuntos;
CREATE POLICY director ON public.direccion_licencia_adjuntos FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director']));

-- Categorías: las ve el personal que registra; las define dirección.
DROP POLICY IF EXISTS ver ON public.direccion_conducta_categorias;
CREATE POLICY ver ON public.direccion_conducta_categorias FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','regente','docente']));
DROP POLICY IF EXISTS cambiar ON public.direccion_conducta_categorias;
CREATE POLICY cambiar ON public.direccion_conducta_categorias FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director']));

-- Conducta reservada: dirección y regente ven todo; el tutor, su curso; el
-- docente, lo que él registró. La secretaría y el portero, nada.
DROP POLICY IF EXISTS ver ON public.direccion_conducta_registros;
CREATE POLICY ver ON public.direccion_conducta_registros FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','regente'])
         OR registrado_por = auth.uid()
         OR public.direccion_es_tutor_de(estudiante_id));
DROP POLICY IF EXISTS registrar ON public.direccion_conducta_registros;
CREATE POLICY registrar ON public.direccion_conducta_registros FOR INSERT TO authenticated
  WITH CHECK (registrado_por = auth.uid()
              AND public.direccion_tiene_rol(ue_id, ARRAY['director','regente','docente'])
              AND public.direccion_estudiante_es_de(estudiante_id, ue_id));
DROP POLICY IF EXISTS seguir ON public.direccion_conducta_registros;
CREATE POLICY seguir ON public.direccion_conducta_registros FOR UPDATE TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','regente']) OR registrado_por = auth.uid())
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','regente']) OR registrado_por = auth.uid());

-- Citaciones: dirección y regente.
DROP POLICY IF EXISTS direccion ON public.direccion_citaciones;
CREATE POLICY direccion ON public.direccion_citaciones FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','regente']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','regente'])
              AND public.direccion_estudiante_es_de(estudiante_id, ue_id));

-- ── Almacenamiento privado de certificados (sólo en Supabase) ───────────────
DO $$
BEGIN
  IF to_regclass('storage.buckets') IS NULL THEN RETURN; END IF;
  INSERT INTO storage.buckets (id, name, public) VALUES ('direccion-certificados', 'direccion-certificados', false)
    ON CONFLICT (id) DO NOTHING;
  -- La ruta es <ue_id>/<licencia_id>/<archivo>: el primer tramo dice el colegio.
  EXECUTE 'DROP POLICY IF EXISTS direccion_certificados ON storage.objects';
  EXECUTE $p$CREATE POLICY direccion_certificados ON storage.objects FOR ALL TO authenticated
    USING (bucket_id = 'direccion-certificados'
           AND public.direccion_tiene_rol(((storage.foldername(name))[1])::uuid, ARRAY['director']))
    WITH CHECK (bucket_id = 'direccion-certificados'
           AND public.direccion_tiene_rol(((storage.foldername(name))[1])::uuid, ARRAY['director']))$p$;
END $$;
