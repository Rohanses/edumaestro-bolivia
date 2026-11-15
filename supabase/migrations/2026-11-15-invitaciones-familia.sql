-- Invitaciones del Espacio familia ya pagadas (dueño, 15-11-2026).
--
-- El dueño vende el Espacio familia fuera de la plataforma (formulario de
-- Google, pago en mano) y pega la hoja en /admin → «Importar familias». Cada
-- celular es UNA invitación con sus hijos (los hermanos juntos) y un código de
-- 8 caracteres. El papá toca /familia?codigo=…, crea SU cuenta y, al canjear,
-- sus hijos se crean en `familia_hijos` con el pase abierto hasta el 31-12.
--
-- Decisiones:
--   • Nada se crea a nombre del papá antes de que él tenga cuenta: el menor no
--     tiene cuenta y la cuenta del adulto la abre el adulto (consentimiento con
--     fecha al canjear, como «Agregar a mi hijo»).
--   • Una invitación la canjea UNA cuenta. Volver a tocar el enlace con la
--     misma cuenta no duplica nada.
--   • Pegar otra vez la hoja (con respuestas nuevas) no repite a nadie: por
--     celular, sólo entran los estudiantes que no estaban.
--   • La tabla tiene el nombre completo del estudiante y el celular: sólo la ve
--     el admin (RLS sin políticas; todo pasa por funciones). La familia ve el
--     nombre de pila, el curso y el colegio.
--
-- Idempotente. Orden: primero el frontend (sin estas funciones la pestaña
-- avisa que falta activar y /familia sigue con los códigos del maestro), luego esto.

CREATE TABLE IF NOT EXISTS public.familia_invitaciones (
  codigo           text PRIMARY KEY CHECK (codigo ~ '^[A-Z0-9]{8}$'),
  tutor            text NOT NULL DEFAULT '',
  celular          text NOT NULL,
  monto            numeric NOT NULL DEFAULT 0,
  hijos            jsonb NOT NULL CHECK (jsonb_typeof(hijos) = 'array' AND jsonb_array_length(hijos) BETWEEN 1 AND 10),
  departamento     text NOT NULL,
  municipio        text NOT NULL,
  unidad_educativa text NOT NULL,
  pagado_hasta     timestamptz NOT NULL DEFAULT '2027-01-01 04:00:00+00', -- 31-12 inclusive, hora de Bolivia
  creado           timestamptz NOT NULL DEFAULT now(),
  creado_por       uuid DEFAULT auth.uid(),
  enviado          timestamptz,
  canjeado_por     uuid REFERENCES public.users(id) ON DELETE SET NULL,
  canjeado         timestamptz
);
CREATE INDEX IF NOT EXISTS familia_invitaciones_celular_idx ON public.familia_invitaciones (celular);
ALTER TABLE public.familia_invitaciones ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON public.familia_invitaciones FROM anon, authenticated;

-- Mismo alfabeto que los códigos del maestro (src/lib/familia.js): sin 0/O ni
-- 1/I/L. Único también frente a `familia_codigos`, porque /familia?codigo=
-- prueba primero aquí y después allá.
CREATE OR REPLACE FUNCTION public._codigo_invitacion_nuevo()
RETURNS text LANGUAGE plpgsql VOLATILE SET search_path TO 'public'
AS $$
DECLARE
  alfabeto constant text := 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  b bytea;
  c text;
BEGIN
  LOOP
    b := uuid_send(gen_random_uuid());
    c := '';
    FOR i IN 0..7 LOOP
      c := c || substr(alfabeto, 1 + get_byte(b, i) % 31, 1);
    END LOOP;
    EXIT WHEN NOT EXISTS (SELECT 1 FROM public.familia_invitaciones WHERE codigo = c)
          AND NOT EXISTS (SELECT 1 FROM public.familia_codigos WHERE codigo = c);
  END LOOP;
  RETURN c;
END; $$;
REVOKE ALL ON FUNCTION public._codigo_invitacion_nuevo() FROM PUBLIC, anon, authenticated;

-- Nombre comparable: sin tildes, mayúsculas ni espacios de más.
CREATE OR REPLACE FUNCTION public._nombre_comparable(t text)
RETURNS text LANGUAGE sql IMMUTABLE SET search_path TO 'public'
AS $$
  SELECT regexp_replace(lower(translate(btrim(coalesce(t, '')),
           'ÁÉÍÓÚÜÑáéíóúüñ', 'AEIOUUNaeiouun')), '\s+', ' ', 'g')
$$;

-- ── Admin: importar ─────────────────────────────────────────────────────────
-- p_familias: [{tutor, celular, monto, departamento, municipio, unidad_educativa,
--               hijos: [{estudiante, apodo, nivel, grado, paralelo}]}]
-- Devuelve una fila por familia: 'nueva' (con su código) o 'ya_estaba'.
CREATE OR REPLACE FUNCTION public.admin_importar_familias(p_familias jsonb)
RETURNS TABLE (celular text, codigo text, estado text, hijos_nuevos integer)
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE
  f jsonb;
  nuevos jsonb;
  ya_pago boolean;
  n integer;
  c text;
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  FOR f IN SELECT * FROM jsonb_array_elements(p_familias) LOOP
    -- Los estudiantes de este celular que todavía no tienen invitación.
    SELECT coalesce(jsonb_agg(h), '[]'::jsonb) INTO nuevos
      FROM jsonb_array_elements(f->'hijos') h
     WHERE NOT EXISTS (
       SELECT 1 FROM public.familia_invitaciones i, jsonb_array_elements(i.hijos) e
        WHERE i.celular = f->>'celular'
          AND public._nombre_comparable(e->>'estudiante') = public._nombre_comparable(h->>'estudiante'));
    n := jsonb_array_length(nuevos);
    IF n = 0 THEN
      celular := f->>'celular'; codigo := NULL; estado := 'ya_estaba'; hijos_nuevos := 0;
      RETURN NEXT; CONTINUE;
    END IF;
    -- Un hermano que llega después ya no es «el primero»: Bs 20.
    ya_pago := EXISTS (SELECT 1 FROM public.familia_invitaciones i WHERE i.celular = f->>'celular');
    c := public._codigo_invitacion_nuevo();
    INSERT INTO public.familia_invitaciones
      (codigo, tutor, celular, monto, hijos, departamento, municipio, unidad_educativa)
    VALUES
      (c, coalesce(f->>'tutor', ''), f->>'celular',
       CASE WHEN ya_pago THEN 20 * n ELSE 30 + 20 * (n - 1) END,
       nuevos, f->>'departamento', f->>'municipio', f->>'unidad_educativa');
    celular := f->>'celular'; codigo := c; estado := 'nueva'; hijos_nuevos := n;
    RETURN NEXT;
  END LOOP;
END; $$;

-- La lista del admin: quién ya entró y a quién falta mandarle.
CREATE OR REPLACE FUNCTION public.admin_invitaciones_familia()
RETURNS TABLE (codigo text, tutor text, celular text, monto numeric, hijos jsonb,
               unidad_educativa text, creado timestamptz, enviado timestamptz,
               canjeado timestamptz, padre text, email text)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $$
  SELECT i.codigo, i.tutor, i.celular, i.monto, i.hijos, i.unidad_educativa,
         i.creado, i.enviado, i.canjeado, u.nombre_completo, u.email
    FROM public.familia_invitaciones i
    LEFT JOIN public.users u ON u.id = i.canjeado_por
   WHERE public.is_admin()
   ORDER BY i.creado DESC, i.tutor
   LIMIT 1000
$$;

CREATE OR REPLACE FUNCTION public.admin_marcar_invitacion(p_codigo text, p_enviado boolean)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  UPDATE public.familia_invitaciones
     SET enviado = CASE WHEN p_enviado THEN coalesce(enviado, now()) END
   WHERE codigo = p_codigo;
END; $$;

-- Borrar sólo lo que nadie canjeó (un número mal copiado, una fila de prueba).
CREATE OR REPLACE FUNCTION public.admin_borrar_invitacion(p_codigo text)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
BEGIN
  IF NOT public.is_admin() THEN RAISE EXCEPTION 'No autorizado'; END IF;
  DELETE FROM public.familia_invitaciones WHERE codigo = p_codigo AND canjeado_por IS NULL;
  IF NOT FOUND THEN RAISE EXCEPTION 'invitacion_usada'; END IF;
END; $$;

-- ── Familia: ver y canjear ──────────────────────────────────────────────────
-- Antes de canjear, el papá ve a quién está por agregar. Sólo nombre de pila,
-- curso y colegio. Sin filas si el código no es una invitación.
CREATE OR REPLACE FUNCTION public.ver_invitacion_familia(p_codigo text)
RETURNS TABLE (hijos jsonb, unidad_educativa text, pagado_hasta timestamptz,
               usada boolean, mia boolean)
LANGUAGE sql STABLE SECURITY DEFINER SET search_path TO 'public'
AS $$
  SELECT (SELECT jsonb_agg(jsonb_build_object('apodo', e->>'apodo', 'nivel', e->>'nivel',
                                              'grado', (e->>'grado')::int, 'paralelo', e->>'paralelo')))
            FROM jsonb_array_elements(i.hijos) e),
         i.unidad_educativa, i.pagado_hasta,
         i.canjeado_por IS NOT NULL, i.canjeado_por = auth.uid()
    FROM public.familia_invitaciones i
   WHERE auth.uid() IS NOT NULL AND i.codigo = upper(regexp_replace(p_codigo, '[^A-Za-z0-9]', '', 'g'))
$$;

CREATE OR REPLACE FUNCTION public.canjear_invitacion_familia(p_codigo text)
RETURNS SETOF public.familia_hijos
LANGUAGE plpgsql SECURITY DEFINER SET search_path TO 'public'
AS $$
DECLARE
  inv public.familia_invitaciones%ROWTYPE;
  yo uuid := auth.uid();
  e jsonb;
  nuevo uuid;
  ids uuid[] := '{}';
BEGIN
  IF yo IS NULL THEN RAISE EXCEPTION 'No autorizado'; END IF;
  SELECT * INTO inv FROM public.familia_invitaciones
   WHERE codigo = upper(regexp_replace(p_codigo, '[^A-Za-z0-9]', '', 'g'))
   FOR UPDATE;
  IF NOT FOUND THEN RETURN; END IF;
  IF inv.canjeado_por IS NOT NULL AND inv.canjeado_por <> yo THEN
    RAISE EXCEPTION 'invitacion_usada';
  END IF;
  IF inv.canjeado_por = yo THEN
    -- Volvió a tocar el enlace: sus hijos ya están.
    RETURN QUERY SELECT h.* FROM public.familia_hijos h
      WHERE h.padre_id = yo AND h.creado >= inv.canjeado - interval '1 minute'
        AND h.creado <= inv.canjeado + interval '1 minute';
    RETURN;
  END IF;

  FOR e IN SELECT * FROM jsonb_array_elements(inv.hijos) LOOP
    INSERT INTO public.familia_hijos
      (padre_id, apodo, nivel, grado, paralelo, departamento, municipio, unidad_educativa, consentimiento)
    VALUES
      (yo, left(btrim(e->>'apodo'), 40), e->>'nivel', (e->>'grado')::smallint,
       left(coalesce(e->>'paralelo', ''), 3), inv.departamento, inv.municipio,
       inv.unidad_educativa, now())
    RETURNING id INTO nuevo;
    ids := ids || nuevo;
  END LOOP;

  -- Nace sin pase (trg_hijo_nace_sin_pase); el pago ya está hecho: hasta el 31-12.
  PERFORM set_config('app.pase_familia', '1', true);
  UPDATE public.familia_hijos SET pase_hasta = inv.pagado_hasta WHERE id = ANY (ids);
  PERFORM set_config('app.pase_familia', '', true);

  UPDATE public.familia_invitaciones SET canjeado_por = yo, canjeado = now() WHERE codigo = inv.codigo;
  -- Quien canjea una invitación es una familia.
  UPDATE public.users SET tipo_cuenta = 'familia'
   WHERE id = yo AND tipo_cuenta IS DISTINCT FROM 'familia'
     AND NOT EXISTS (SELECT 1 FROM public.pdcs p WHERE p.user_id = yo);

  RETURN QUERY SELECT h.* FROM public.familia_hijos h WHERE h.id = ANY (ids) ORDER BY h.creado;
END; $$;

REVOKE ALL ON FUNCTION public.admin_importar_familias(jsonb) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_invitaciones_familia() FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_marcar_invitacion(text, boolean) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.admin_borrar_invitacion(text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.ver_invitacion_familia(text) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.canjear_invitacion_familia(text) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.admin_importar_familias(jsonb) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_invitaciones_familia() TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_marcar_invitacion(text, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.admin_borrar_invitacion(text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.ver_invitacion_familia(text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.canjear_invitacion_familia(text) TO authenticated;
