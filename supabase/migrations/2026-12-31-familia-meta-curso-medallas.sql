-- Meta del curso por TEMAS CON MEDALLA (dueño, 31-12-2026: «Sí, los cinco»,
-- punto 5: «una meta común del curso, sin ranking: entre todos, 50 temas con
-- medalla»). Hasta hoy la meta sumaba chispas, y las chispas se ganan también
-- por jugar; un tema con medalla sólo se gana aprobando su prueba de 10.
--
-- Misma función y mismas reglas de 2026-11-14-familia-meta-curso.sql: sólo
-- totales del curso de un hijo del que llama, ningún nombre ni id de otro
-- niño, y con menos de 3 niños no da totales. Agrega tres números:
--   • medallas     — temas con medalla del curso (un tema cuenta una vez por
--                    niño, sea bronce, plata u oro),
--   • con_medalla  — cuántos niños ya tienen al menos una,
--   • dias_reto    — días del reto de vacaciones 2027 hechos entre todos.
-- Las medallas ya se guardan en familia_cartilla (claves saber:…:<medalla>).
--
-- Sólo lectura: no cambia tablas ni permisos. Idempotente (CREATE OR REPLACE).
-- Orden de despliegue: primero el frontend (sin estos números sigue mostrando
-- la meta en chispas, como hoy), después esta migración.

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
  medallas int;
  con_medalla int;
  dias_reto int;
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

  -- Un tema cuenta UNA vez por niño, sea bronce, plata u oro: la meta premia
  -- aprender temas nuevos, no repetir la prueba del mismo para subir de medalla.
  SELECT count(DISTINCT (fc.hijo_id, regexp_replace(e.clave, ':(oro|plata|bronce)$', ''))),
         count(DISTINCT fc.hijo_id)
    INTO medallas, con_medalla
    FROM public.familia_cartilla fc
   CROSS JOIN LATERAL jsonb_array_elements_text(fc.jugados) AS e(clave)
   WHERE fc.hijo_id = ANY (grupo)
     AND e.clave ~ '^saber:.+:(oro|plata|bronce)$';

  SELECT count(*) INTO dias_reto
    FROM public.familia_cartilla fc
   CROSS JOIN LATERAL jsonb_array_elements_text(fc.jugados) AS e(clave)
   WHERE fc.hijo_id = ANY (grupo)
     AND e.clave LIKE 'reto:vac27:%';

  RETURN jsonb_build_object(
    'ninos', ninos,
    'jugaron_semana', jugaron,
    'monedas', monedas,
    'medallas', COALESCE(medallas, 0),
    'con_medalla', COALESCE(con_medalla, 0),
    'dias_reto', COALESCE(dias_reto, 0),
    'curso', etiqueta
  );
END;
$$;

REVOKE EXECUTE ON FUNCTION public.familia_meta_curso(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.familia_meta_curso(uuid) TO authenticated;
