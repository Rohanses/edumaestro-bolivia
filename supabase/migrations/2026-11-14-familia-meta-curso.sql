-- Meta del curso (dueño, 14-11-2026). Pidió un ranking con el nombre de cada
-- estudiante; después de ver los riesgos (nombres de menores a la vista de
-- otras familias, el último del ranking todos los días, monedas que dependen
-- del Pase y del celular) eligió «Meta del curso, sin nombres»: el curso ve
-- cuántas monedas juntaron ENTRE TODOS y cuántos niños jugaron esta semana.
--
-- Cada padre sigue viendo sólo a sus hijos (RLS de familia_hijos y
-- familia_juego_progreso sin cambios). Esta función devuelve SÓLO totales del
-- curso de un hijo del que llama: ningún nombre, ningún id, ninguna fila de
-- otro niño. Con menos de 3 niños no da totales, porque con 2 se deduciría lo
-- del otro.
--
-- El curso es el del código del maestro cuando el hijo está unido a uno
-- (mismo maestro y mismo curso); si no, el mismo colegio, grado y paralelo que
-- la familia escribió al agregarlo.
--
-- Sólo lectura: no cambia tablas ni permisos existentes. Idempotente.
-- Orden de despliegue: primero el frontend (sin la función no muestra la
-- tarjeta), después esta migración.

CREATE OR REPLACE FUNCTION public.familia_meta_curso(p_hijo uuid)
RETURNS jsonb
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  h        public.familia_hijos%ROWTYPE;
  c        public.familia_codigos%ROWTYPE;
  grupo    uuid[];
  etiqueta text;
  ninos    int;
  jugaron  int;
  monedas  bigint;
BEGIN
  SELECT * INTO h FROM public.familia_hijos WHERE id = p_hijo AND padre_id = auth.uid();
  IF NOT FOUND THEN
    RETURN NULL;
  END IF;

  IF h.codigo IS NOT NULL THEN
    SELECT * INTO c FROM public.familia_codigos WHERE codigo = h.codigo;
  END IF;

  IF c.codigo IS NOT NULL THEN
    SELECT array_agg(x.id) INTO grupo
      FROM public.familia_hijos x
      JOIN public.familia_codigos y ON y.codigo = x.codigo
     WHERE y.docente_id = c.docente_id AND y.curso_id = c.curso_id;
    etiqueta := NULLIF(btrim(c.curso_label), '');
  ELSE
    SELECT array_agg(x.id) INTO grupo
      FROM public.familia_hijos x
     WHERE x.departamento = h.departamento
       AND lower(btrim(x.unidad_educativa)) = lower(btrim(h.unidad_educativa))
       AND x.nivel = h.nivel
       AND x.grado = h.grado
       AND upper(btrim(x.paralelo)) = upper(btrim(h.paralelo));
  END IF;
  etiqueta := COALESCE(etiqueta, btrim(h.grado || '.° ' || upper(btrim(h.paralelo))));

  ninos := COALESCE(array_length(grupo, 1), 0);
  IF ninos < 3 THEN
    RETURN jsonb_build_object('ninos', ninos, 'pocos', true, 'curso', etiqueta);
  END IF;

  SELECT COALESCE(sum(p.monedas), 0),
         count(DISTINCT p.hijo_id) FILTER (WHERE p.actualizado >= now() - interval '7 days')
    INTO monedas, jugaron
    FROM public.familia_juego_progreso p
   WHERE p.hijo_id = ANY (grupo);

  RETURN jsonb_build_object(
    'ninos', ninos,
    'jugaron_semana', jugaron,
    'monedas', monedas,
    'curso', etiqueta
  );
END;
$$;

REVOKE EXECUTE ON FUNCTION public.familia_meta_curso(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.familia_meta_curso(uuid) TO authenticated;
