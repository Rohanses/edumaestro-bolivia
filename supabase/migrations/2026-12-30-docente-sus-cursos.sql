-- DATOS POR COLEGIO, PASO 4: el docente ve sólo a los estudiantes de SUS
-- cursos (30-12-2026).
--
-- Informe: https://claude.ai/artifact/84oZZjmV2UfHwotKF4hEwz (paso 4).
-- NO APLICADA. Va DESPUÉS de 2026-12-30-colegio-sie-invitaciones.sql (paso 3)
-- y del frontend, con su propio «sí» del dueño.
--
-- POR QUÉ. Hasta hoy el docente de un colegio no veía a ningún estudiante
-- (estaba bien, pero no le servía). Ahora la dirección le asigna sus cursos y
-- él lee a esos estudiantes y a ningún otro, ni de su colegio ni de otro.
-- Lo lee por una función que devuelve sólo nombre, apellido y curso: el RUDE
-- y lo demás de la ficha siguen siendo de dirección y secretaría.
-- El padre ya ve sólo a su hijo (política familia_ve de direccion-recojo.sql).
-- Idempotente.

CREATE TABLE IF NOT EXISTS public.direccion_docente_cursos (
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  curso_id   uuid NOT NULL REFERENCES public.direccion_cursos(id) ON DELETE CASCADE,
  user_id    uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  -- Vacío = tutor o maestro de aula (Primaria); en Secundaria, el área.
  area       text NOT NULL DEFAULT '' CHECK (length(area) <= 60),
  asignado_por uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (curso_id, user_id, area)
);
CREATE INDEX IF NOT EXISTS direccion_docente_cursos_user_idx
  ON public.direccion_docente_cursos (user_id);

-- El curso tiene que ser del mismo colegio y la persona, docente de ese
-- colegio: si no, la dirección de A podría «asignar» un curso de B.
CREATE OR REPLACE FUNCTION public.direccion_asignacion_valida(p_ue uuid, p_curso uuid, p_user uuid)
RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (SELECT 1 FROM public.direccion_cursos WHERE id = p_curso AND ue_id = p_ue)
     AND EXISTS (SELECT 1 FROM public.direccion_miembros
                  WHERE ue_id = p_ue AND user_id = p_user AND rol = 'docente');
$$;
REVOKE ALL ON FUNCTION public.direccion_asignacion_valida(uuid, uuid, uuid) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.direccion_asignacion_valida(uuid, uuid, uuid) TO authenticated;

ALTER TABLE public.direccion_docente_cursos ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS ver ON public.direccion_docente_cursos;
CREATE POLICY ver ON public.direccion_docente_cursos FOR SELECT TO authenticated
  USING (user_id = auth.uid()
         OR public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente']));
DROP POLICY IF EXISTS asignar ON public.direccion_docente_cursos;
CREATE POLICY asignar ON public.direccion_docente_cursos FOR INSERT TO authenticated
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
              AND public.direccion_asignacion_valida(ue_id, curso_id, user_id));
DROP POLICY IF EXISTS quitar ON public.direccion_docente_cursos;
CREATE POLICY quitar ON public.direccion_docente_cursos FOR DELETE TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']));
-- Sin UPDATE: cambiar un curso es quitar uno y asignar otro.

-- Quién cambió qué (el mismo registro de Dirección).
DROP TRIGGER IF EXISTS auditar ON public.direccion_docente_cursos;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_docente_cursos
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();

-- Los estudiantes de MIS cursos en ese colegio: sólo nombre, apellido y
-- curso. Si la dirección le quita el rol de docente, deja de verlos aunque
-- la asignación siga ahí.
CREATE OR REPLACE FUNCTION public.direccion_mis_estudiantes(p_ue uuid)
RETURNS TABLE (estudiante_id uuid, nombres text, apellidos text, curso_id uuid, area text)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT e.id, e.nombres, e.apellidos, dc.curso_id, dc.area
    FROM public.direccion_docente_cursos dc
    JOIN public.direccion_matriculas m ON m.curso_id = dc.curso_id AND m.ue_id = dc.ue_id
    JOIN public.direccion_estudiantes e ON e.id = m.estudiante_id AND e.ue_id = dc.ue_id
   WHERE dc.ue_id = p_ue
     AND dc.user_id = auth.uid()
     AND e.estado = 'activo'
     AND EXISTS (SELECT 1 FROM public.direccion_miembros mm
                  WHERE mm.ue_id = p_ue AND mm.user_id = auth.uid() AND mm.rol = 'docente')
   ORDER BY dc.curso_id, e.apellidos, e.nombres;
$$;
REVOKE ALL ON FUNCTION public.direccion_mis_estudiantes(uuid) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.direccion_mis_estudiantes(uuid) TO authenticated;
