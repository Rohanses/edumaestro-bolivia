-- Refuerzo en casa (dueño, 08-11-2026): el refuerzo de la Estrategia se hace
-- en el Espacio familia (prueba de inicio, juegos, actividades, prueba de
-- cierre) y al maestro le llega el informe final con el recorrido de cada
-- estudiante.
--
-- El avance de los juegos (familia_juego_progreso) y lo que la familia cuenta
-- de cada actividad (familia_registros con hijo_id) sólo los ve el padre. Esta
-- función deja que el MAESTRO lea ese avance, y sólo el de los hijos que una
-- familia unió con un código que ESE maestro creó para ESE curso. Nada de
-- otros hijos de la familia, nada de otros cursos, nada de datos del padre.
--
-- Sólo lectura: no cambia tablas ni permisos existentes. Idempotente.
-- Orden de despliegue: puede ir antes o después del frontend (sin esta
-- función, el informe final dice «todavía no se puede leer el avance»).

CREATE OR REPLACE FUNCTION public.familia_recorrido_docente(p_curso_id text)
RETURNS TABLE (
  codigo      text,
  hijo_id     uuid,
  hijo_creado timestamptz,
  progreso    jsonb,
  registros   jsonb
)
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT
    c.codigo,
    h.id,
    h.creado,
    COALESCE((
      SELECT jsonb_agg(jsonb_build_object(
               'aprendizaje', p.aprendizaje,
               'nivel',       p.nivel,
               'dias',        p.dias,
               'historial',   p.historial,
               'repaso_en',   p.repaso_en,
               'actualizado', p.actualizado))
        FROM public.familia_juego_progreso p
       WHERE p.hijo_id = h.id
    ), '[]'::jsonb),
    COALESCE((
      SELECT jsonb_agg(jsonb_build_object(
               'ind_id',    r.ind_id,
               'nivel',     r.nivel,
               'resultado', r.resultado,
               'nota',      r.nota,
               'creado',    r.creado) ORDER BY r.creado)
        FROM public.familia_registros r
       WHERE r.hijo_id = h.id
    ), '[]'::jsonb)
  FROM public.familia_codigos c
  JOIN public.familia_hijos h ON h.codigo = c.codigo
 WHERE c.docente_id = auth.uid()
   AND c.curso_id = p_curso_id;
$$;

REVOKE EXECUTE ON FUNCTION public.familia_recorrido_docente(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.familia_recorrido_docente(text) TO authenticated;
