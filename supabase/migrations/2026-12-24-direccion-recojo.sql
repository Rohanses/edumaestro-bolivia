-- MÓDULO DIRECCIÓN, PARTE 3: registro de recojo de niños (24-12-2026).
-- Diseño: https://claude.ai/artifact/JoKktu2sGh2Rt7UojPQJvP
-- NO APLICADA. Va DESPUÉS de direccion-base y direccion-licencias-conducta,
-- y del frontend, con su propio «sí» del dueño.
--
-- Ningún niño se entrega a alguien que no esté en la lista sin que el padre
-- o la madre lo apruebe. Del CI se guardan SÓLO los últimos 4 dígitos.
-- Las fotos son de ADULTOS autorizados, con su permiso, en almacenamiento
-- privado; nunca fotos de niños.

-- ── Familias ────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_familiares (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  nombre     text NOT NULL CHECK (length(nombre) BETWEEN 2 AND 80),
  telefono   text CHECK (telefono IS NULL OR telefono ~ '^[0-9+ ]{6,20}$'),
  user_id    uuid REFERENCES public.users(id) ON DELETE SET NULL,
  UNIQUE (ue_id, user_id)
);

CREATE TABLE IF NOT EXISTS public.direccion_estudiante_familiar (
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  familiar_id   uuid NOT NULL REFERENCES public.direccion_familiares(id) ON DELETE CASCADE,
  parentesco    text NOT NULL CHECK (length(parentesco) BETWEEN 2 AND 30),
  responsable   boolean NOT NULL DEFAULT true,
  PRIMARY KEY (estudiante_id, familiar_id)
);

-- ¿El usuario actual es familiar RESPONSABLE de este estudiante?
CREATE OR REPLACE FUNCTION public.direccion_es_responsable_de(p_est uuid)
RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.direccion_estudiante_familiar ef
      JOIN public.direccion_familiares f ON f.id = ef.familiar_id AND f.user_id = auth.uid()
     WHERE ef.estudiante_id = p_est AND ef.responsable);
$$;
REVOKE ALL ON FUNCTION public.direccion_es_responsable_de(uuid) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_es_responsable_de(uuid) TO authenticated;

-- ── Adultos autorizados y su QR ─────────────────────────────────────────────
-- Un adulto con UN QR puede llevar a varios niños (hermanos, furgón): la
-- autorización es por estudiante, el adulto y su credencial son uno.
CREATE TABLE IF NOT EXISTS public.direccion_adultos_recojo (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id       uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  nombre      text NOT NULL CHECK (length(nombre) BETWEEN 2 AND 80),
  ci_ultimos4 text CHECK (ci_ultimos4 IS NULL OR ci_ultimos4 ~ '^[0-9]{4}$'),
  foto_path   text,
  foto_consentida_en timestamptz,
  tipo        text NOT NULL DEFAULT 'familiar' CHECK (tipo IN ('familiar','transportista')),
  qr_token    text NOT NULL UNIQUE CHECK (qr_token ~ '^[A-Za-z0-9]{12,64}$'),
  qr_estado   text NOT NULL DEFAULT 'activo' CHECK (qr_estado IN ('activo','perdido','baja')),
  creado_por  uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  created_at  timestamptz NOT NULL DEFAULT now(),
  -- Sin foto no hay permiso que registrar, y sin permiso no hay foto.
  CHECK ((foto_path IS NULL) OR (foto_consentida_en IS NOT NULL))
);

CREATE TABLE IF NOT EXISTS public.direccion_autorizaciones_recojo (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  adulto_id     uuid NOT NULL REFERENCES public.direccion_adultos_recojo(id) ON DELETE CASCADE,
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  parentesco    text NOT NULL CHECK (length(parentesco) BETWEEN 2 AND 30),
  -- Un permiso de un solo día («hoy lo recoge su tía Rosa») es desde = hasta.
  valido_desde  date,
  valido_hasta  date,
  autorizado_por uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  activo        boolean NOT NULL DEFAULT true,
  created_at    timestamptz NOT NULL DEFAULT now(),
  UNIQUE (adulto_id, estudiante_id),
  CHECK (valido_hasta IS NULL OR valido_desde IS NULL OR valido_hasta >= valido_desde)
);

-- ── Restricciones y permisos de salida ──────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_restricciones_recojo (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id  uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  nombre         text NOT NULL CHECK (length(nombre) BETWEEN 2 AND 80),
  ci_ultimos4    text CHECK (ci_ultimos4 IS NULL OR ci_ultimos4 ~ '^[0-9]{4}$'),
  adulto_id      uuid REFERENCES public.direccion_adultos_recojo(id) ON DELETE SET NULL,
  motivo         text CHECK (length(motivo) <= 300),
  documento_path text,
  registrada_por uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  created_at     timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.direccion_permisos_salida_solo (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id  uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  desde          date NOT NULL,
  hasta          date NOT NULL,
  firmado_por    uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  documento_path text,
  created_at     timestamptz NOT NULL DEFAULT now(),
  CHECK (hasta >= desde)
);

-- ── Recojos, solicitudes y avisos ───────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_solicitudes_recojo (
  id            uuid PRIMARY KEY,
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  nombre        text NOT NULL CHECK (length(nombre) BETWEEN 2 AND 80),
  parentesco    text NOT NULL CHECK (length(parentesco) BETWEEN 2 AND 30),
  ci_ultimos4   text CHECK (ci_ultimos4 IS NULL OR ci_ultimos4 ~ '^[0-9]{4}$'),
  foto_path     text,
  respuesta     text NOT NULL DEFAULT 'pendiente' CHECK (respuesta IN ('pendiente','aprobada','rechazada')),
  respondida_por uuid REFERENCES public.users(id) ON DELETE SET NULL,
  respondida_en timestamptz,
  creada_por    uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  creada_en     timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.direccion_recojos (
  id            uuid PRIMARY KEY,
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  adulto_id     uuid REFERENCES public.direccion_adultos_recojo(id) ON DELETE SET NULL,
  solicitud_id  uuid REFERENCES public.direccion_solicitudes_recojo(id) ON DELETE SET NULL,
  hora_celular  timestamptz NOT NULL,
  hora_llegada  timestamptz NOT NULL DEFAULT now(),
  puerta        text,
  portero       uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  tipo          text NOT NULL DEFAULT 'normal' CHECK (tipo IN ('normal','anticipada','solo')),
  resultado     text NOT NULL CHECK (resultado IN ('entregado','rechazado'))
);
CREATE INDEX IF NOT EXISTS direccion_recojos_dia ON public.direccion_recojos (ue_id, hora_celular);

CREATE TABLE IF NOT EXISTS public.direccion_avisos (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  user_id    uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  tipo       text NOT NULL CHECK (tipo IN ('recojo','solicitud','salida_solo','restriccion')),
  texto      text NOT NULL,
  ref_id     uuid,
  canal      text NOT NULL DEFAULT 'app' CHECK (canal IN ('app','whatsapp')),
  enviado    timestamptz NOT NULL DEFAULT now(),
  leido      timestamptz
);
CREATE INDEX IF NOT EXISTS direccion_avisos_user ON public.direccion_avisos (user_id, enviado DESC);

-- ── Funciones de la puerta ──────────────────────────────────────────────────
-- Pasar el QR del adulto: quién es y a qué niños puede llevar HOY, con la
-- alerta si alguno tiene una restricción contra esa persona. El motivo de la
-- restricción no viaja: sólo lo ve el director.
CREATE OR REPLACE FUNCTION public.direccion_recojo_por_token(p_ue uuid, p_token text, p_fecha date DEFAULT current_date)
RETURNS jsonb LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = public AS $$
DECLARE a public.direccion_adultos_recojo; ninos jsonb; alerta boolean;
BEGIN
  IF NOT public.direccion_tiene_rol(p_ue, ARRAY['director','secretaria','regente','portero']) THEN
    RAISE EXCEPTION 'Sin permiso para la puerta de esta unidad educativa';
  END IF;
  SELECT * INTO a FROM public.direccion_adultos_recojo WHERE ue_id = p_ue AND qr_token = p_token AND qr_estado = 'activo';
  IF a.id IS NULL THEN RETURN NULL; END IF;
  SELECT EXISTS (SELECT 1 FROM public.direccion_restricciones_recojo r WHERE r.ue_id = p_ue AND r.adulto_id = a.id)
    INTO alerta;
  SELECT coalesce(jsonb_agg(jsonb_build_object(
           'estudiante_id', e.id,
           'nombre', trim(e.nombres || ' ' || left(e.apellidos, 1) || CASE WHEN e.apellidos <> '' THEN '.' ELSE '' END),
           'parentesco', au.parentesco,
           'restringido', EXISTS (SELECT 1 FROM public.direccion_restricciones_recojo r
                                   WHERE r.estudiante_id = e.id AND (r.adulto_id = a.id
                                         OR (r.ci_ultimos4 IS NOT NULL AND r.ci_ultimos4 = a.ci_ultimos4
                                             AND lower(r.nombre) = lower(a.nombre))))
         ) ORDER BY e.nombres), '[]'::jsonb)
    INTO ninos
    FROM public.direccion_autorizaciones_recojo au
    JOIN public.direccion_estudiantes e ON e.id = au.estudiante_id AND e.estado = 'activo'
   WHERE au.adulto_id = a.id AND au.activo
     AND (au.valido_desde IS NULL OR au.valido_desde <= p_fecha)
     AND (au.valido_hasta IS NULL OR au.valido_hasta >= p_fecha);
  RETURN jsonb_build_object('adulto_id', a.id, 'nombre', a.nombre, 'ci_ultimos4', a.ci_ultimos4,
                            'tipo', a.tipo, 'foto_path', a.foto_path, 'alerta', alerta, 'ninos', ninos);
END $$;
REVOKE ALL ON FUNCTION public.direccion_recojo_por_token(uuid, text, date) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_recojo_por_token(uuid, text, date) TO authenticated;

-- Avisa a cada familiar responsable con cuenta.
CREATE OR REPLACE FUNCTION public.direccion_avisar_familia(p_ue uuid, p_est uuid, p_tipo text, p_texto text, p_ref uuid)
RETURNS void LANGUAGE sql SECURITY DEFINER SET search_path = public AS $$
  INSERT INTO public.direccion_avisos (ue_id, user_id, tipo, texto, ref_id)
  SELECT p_ue, f.user_id, p_tipo, p_texto, p_ref
    FROM public.direccion_estudiante_familiar ef
    JOIN public.direccion_familiares f ON f.id = ef.familiar_id AND f.user_id IS NOT NULL
   WHERE ef.estudiante_id = p_est AND ef.responsable;
$$;
REVOKE ALL ON FUNCTION public.direccion_avisar_familia(uuid, uuid, text, text, uuid) FROM public, authenticated;

-- Registrar una entrega. Se valida AQUÍ que el adulto esté autorizado hoy, o
-- que haya una solicitud aprobada, o un permiso de salida solo: la pantalla
-- puede fallar, la regla no. Repetir el mismo id no duplica (sin señal).
CREATE OR REPLACE FUNCTION public.direccion_registrar_recojo(p_ue uuid, p_recojo jsonb)
RETURNS text LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE r record; ok boolean; adulto text; parentesco text; n int;
BEGIN
  IF NOT public.direccion_tiene_rol(p_ue, ARRAY['director','secretaria','regente','portero']) THEN
    RAISE EXCEPTION 'Sin permiso para la puerta de esta unidad educativa';
  END IF;
  SELECT * INTO r FROM jsonb_to_record(p_recojo) AS x(id uuid, estudiante_id uuid, adulto_id uuid, solicitud_id uuid,
    hora_celular timestamptz, puerta text, tipo text, resultado text);
  IF NOT public.direccion_estudiante_es_de(r.estudiante_id, p_ue) THEN RAISE EXCEPTION 'Estudiante de otro colegio'; END IF;
  IF r.resultado = 'entregado' THEN
    ok := CASE coalesce(r.tipo, 'normal')
      WHEN 'solo' THEN EXISTS (SELECT 1 FROM public.direccion_permisos_salida_solo p
                                WHERE p.estudiante_id = r.estudiante_id AND (r.hora_celular AT TIME ZONE 'America/La_Paz')::date BETWEEN p.desde AND p.hasta)
      ELSE (r.adulto_id IS NOT NULL AND EXISTS (
              SELECT 1 FROM public.direccion_autorizaciones_recojo au
               WHERE au.adulto_id = r.adulto_id AND au.estudiante_id = r.estudiante_id AND au.activo
                 AND (au.valido_desde IS NULL OR au.valido_desde <= (r.hora_celular AT TIME ZONE 'America/La_Paz')::date)
                 AND (au.valido_hasta IS NULL OR au.valido_hasta >= (r.hora_celular AT TIME ZONE 'America/La_Paz')::date))
            AND NOT EXISTS (SELECT 1 FROM public.direccion_restricciones_recojo x
                             WHERE x.estudiante_id = r.estudiante_id AND x.adulto_id = r.adulto_id))
        OR (r.solicitud_id IS NOT NULL AND EXISTS (
              SELECT 1 FROM public.direccion_solicitudes_recojo s
               WHERE s.id = r.solicitud_id AND s.estudiante_id = r.estudiante_id AND s.respuesta = 'aprobada'))
    END;
    IF NOT ok THEN RAISE EXCEPTION 'No autorizado: este adulto no puede llevar a este estudiante hoy'; END IF;
  END IF;
  INSERT INTO public.direccion_recojos (id, ue_id, estudiante_id, adulto_id, solicitud_id, hora_celular, puerta, tipo, resultado)
  VALUES (r.id, p_ue, r.estudiante_id, r.adulto_id, r.solicitud_id, r.hora_celular, r.puerta, coalesce(r.tipo, 'normal'), r.resultado)
  ON CONFLICT (id) DO NOTHING;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n = 1 AND r.resultado = 'entregado' THEN
    SELECT a.nombre, au.parentesco INTO adulto, parentesco
      FROM public.direccion_adultos_recojo a
      LEFT JOIN public.direccion_autorizaciones_recojo au ON au.adulto_id = a.id AND au.estudiante_id = r.estudiante_id
     WHERE a.id = r.adulto_id;
    IF adulto IS NULL THEN
      SELECT s.nombre, s.parentesco INTO adulto, parentesco FROM public.direccion_solicitudes_recojo s WHERE s.id = r.solicitud_id;
    END IF;
    PERFORM public.direccion_avisar_familia(p_ue, r.estudiante_id,
      CASE WHEN r.tipo = 'solo' THEN 'salida_solo' ELSE 'recojo' END,
      (SELECT e.nombres FROM public.direccion_estudiantes e WHERE e.id = r.estudiante_id)
        -- Sin «recogido/recogida»: el texto no sabe si es niño o niña.
        || CASE WHEN r.tipo = 'solo' THEN ' salió sin acompañante' ELSE ' salió con ' || coalesce(parentesco || ' ', '') || coalesce(adulto, '') END
        || ' a las ' || to_char(r.hora_celular AT TIME ZONE 'America/La_Paz', 'HH24:MI'),
      r.id);
  END IF;
  RETURN CASE WHEN n = 1 THEN 'registrado' ELSE 'ya_estaba' END;
END $$;
REVOKE ALL ON FUNCTION public.direccion_registrar_recojo(uuid, jsonb) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_registrar_recojo(uuid, jsonb) TO authenticated;

-- Persona nueva en la puerta: la solicitud y el aviso a la familia.
CREATE OR REPLACE FUNCTION public.direccion_pedir_aprobacion(p_ue uuid, p_sol jsonb)
RETURNS uuid LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE s record;
BEGIN
  IF NOT public.direccion_tiene_rol(p_ue, ARRAY['director','secretaria','regente','portero']) THEN
    RAISE EXCEPTION 'Sin permiso para la puerta de esta unidad educativa';
  END IF;
  SELECT * INTO s FROM jsonb_to_record(p_sol) AS x(id uuid, estudiante_id uuid, nombre text, parentesco text, ci_ultimos4 text, foto_path text);
  IF NOT public.direccion_estudiante_es_de(s.estudiante_id, p_ue) THEN RAISE EXCEPTION 'Estudiante de otro colegio'; END IF;
  INSERT INTO public.direccion_solicitudes_recojo (id, ue_id, estudiante_id, nombre, parentesco, ci_ultimos4, foto_path)
  VALUES (s.id, p_ue, s.estudiante_id, s.nombre, s.parentesco, s.ci_ultimos4, s.foto_path)
  ON CONFLICT (id) DO NOTHING;
  IF FOUND THEN
    PERFORM public.direccion_avisar_familia(p_ue, s.estudiante_id, 'solicitud',
      s.nombre || ' (' || s.parentesco || ') quiere recoger a '
        || (SELECT e.nombres FROM public.direccion_estudiantes e WHERE e.id = s.estudiante_id) || '. ¿Lo apruebas?', s.id);
  END IF;
  RETURN s.id;
END $$;
REVOKE ALL ON FUNCTION public.direccion_pedir_aprobacion(uuid, jsonb) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_pedir_aprobacion(uuid, jsonb) TO authenticated;

-- El padre o la madre responde. Sólo un responsable de ESE niño.
CREATE OR REPLACE FUNCTION public.direccion_responder_solicitud(p_id uuid, p_aprobar boolean, p_agregar boolean DEFAULT false)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE s public.direccion_solicitudes_recojo; a uuid;
BEGIN
  SELECT * INTO s FROM public.direccion_solicitudes_recojo WHERE id = p_id;
  IF s.id IS NULL OR NOT public.direccion_es_responsable_de(s.estudiante_id) THEN
    RAISE EXCEPTION 'Sólo un familiar responsable puede responder';
  END IF;
  IF s.respuesta <> 'pendiente' THEN RAISE EXCEPTION 'Esta solicitud ya fue respondida'; END IF;
  UPDATE public.direccion_solicitudes_recojo
     SET respuesta = CASE WHEN p_aprobar THEN 'aprobada' ELSE 'rechazada' END,
         respondida_por = auth.uid(), respondida_en = now()
   WHERE id = p_id;
  -- «Agregar a la lista»: la persona queda autorizada (con su foto) para
  -- las próximas veces, con un QR nuevo que la secretaría imprime.
  IF p_aprobar AND p_agregar THEN
    INSERT INTO public.direccion_adultos_recojo (ue_id, nombre, ci_ultimos4, foto_path, foto_consentida_en, qr_token, creado_por)
    VALUES (s.ue_id, s.nombre, s.ci_ultimos4, s.foto_path, CASE WHEN s.foto_path IS NULL THEN NULL ELSE s.creada_en END,
            replace(gen_random_uuid()::text, '-', ''), auth.uid())
    RETURNING id INTO a;
    INSERT INTO public.direccion_autorizaciones_recojo (ue_id, adulto_id, estudiante_id, parentesco)
    VALUES (s.ue_id, a, s.estudiante_id, s.parentesco);
  END IF;
END $$;
REVOKE ALL ON FUNCTION public.direccion_responder_solicitud(uuid, boolean, boolean) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_responder_solicitud(uuid, boolean, boolean) TO authenticated;

-- Para la lista sin señal: adultos activos con sus niños (sin foto ni CI).
CREATE OR REPLACE FUNCTION public.direccion_padron_recojo(p_ue uuid)
RETURNS TABLE (token text, adulto_id uuid, nombre text, ninos jsonb)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF NOT public.direccion_tiene_rol(p_ue, ARRAY['director','secretaria','regente','portero']) THEN
    RAISE EXCEPTION 'Sin permiso para la puerta de esta unidad educativa';
  END IF;
  RETURN QUERY
    SELECT a.qr_token, a.id, a.nombre,
           coalesce(jsonb_agg(jsonb_build_object('estudiante_id', e.id, 'nombre', e.nombres,
                    'parentesco', au.parentesco, 'desde', au.valido_desde, 'hasta', au.valido_hasta))
                    FILTER (WHERE e.id IS NOT NULL), '[]'::jsonb)
      FROM public.direccion_adultos_recojo a
      LEFT JOIN public.direccion_autorizaciones_recojo au ON au.adulto_id = a.id AND au.activo
      LEFT JOIN public.direccion_estudiantes e ON e.id = au.estudiante_id AND e.estado = 'activo'
     WHERE a.ue_id = p_ue AND a.qr_estado = 'activo'
       AND NOT EXISTS (SELECT 1 FROM public.direccion_restricciones_recojo r WHERE r.adulto_id = a.id)
     GROUP BY a.id;
END $$;
REVOKE ALL ON FUNCTION public.direccion_padron_recojo(uuid) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_padron_recojo(uuid) TO authenticated;

-- Fotos de personas nuevas: a los 30 días se borran si no se agregaron a la
-- lista (decisión por defecto del diseño). Devuelve las rutas a borrar del
-- almacenamiento; se corre a mano o con un cron cuando se active.
CREATE OR REPLACE FUNCTION public.direccion_fotos_vencidas()
RETURNS SETOF text LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE s record;
BEGIN
  FOR s IN
    SELECT id, foto_path FROM public.direccion_solicitudes_recojo
     WHERE foto_path IS NOT NULL AND creada_en < now() - interval '30 days'
       AND NOT EXISTS (SELECT 1 FROM public.direccion_adultos_recojo a WHERE a.foto_path = direccion_solicitudes_recojo.foto_path)
  LOOP
    UPDATE public.direccion_solicitudes_recojo SET foto_path = NULL WHERE id = s.id;
    RETURN NEXT s.foto_path;
  END LOOP;
END $$;
REVOKE ALL ON FUNCTION public.direccion_fotos_vencidas() FROM public, authenticated;

DROP TRIGGER IF EXISTS auditar ON public.direccion_autorizaciones_recojo;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_autorizaciones_recojo
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();
DROP TRIGGER IF EXISTS auditar ON public.direccion_restricciones_recojo;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_restricciones_recojo
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();

-- ── Reglas de acceso (RLS) ──────────────────────────────────────────────────
ALTER TABLE public.direccion_familiares            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_estudiante_familiar   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_adultos_recojo        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_autorizaciones_recojo ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_restricciones_recojo  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_permisos_salida_solo  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_solicitudes_recojo    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_recojos               ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_avisos                ENABLE ROW LEVEL SECURITY;

-- Familiares y vínculos: los cargan dirección y secretaría; cada familiar
-- con cuenta se ve a sí mismo y sus vínculos.
DROP POLICY IF EXISTS ver ON public.direccion_familiares;
CREATE POLICY ver ON public.direccion_familiares FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']));
DROP POLICY IF EXISTS cambiar ON public.direccion_familiares;
CREATE POLICY cambiar ON public.direccion_familiares FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']));
DROP POLICY IF EXISTS ver ON public.direccion_estudiante_familiar;
CREATE POLICY ver ON public.direccion_estudiante_familiar FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
         OR familiar_id IN (SELECT id FROM public.direccion_familiares WHERE user_id = auth.uid()));
-- Papá y mamá separados: sólo la dirección quita a un responsable.
DROP POLICY IF EXISTS cambiar ON public.direccion_estudiante_familiar;
CREATE POLICY cambiar ON public.direccion_estudiante_familiar FOR INSERT TO authenticated
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']));
DROP POLICY IF EXISTS quitar ON public.direccion_estudiante_familiar;
CREATE POLICY quitar ON public.direccion_estudiante_familiar FOR DELETE TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']));
DROP POLICY IF EXISTS editar ON public.direccion_estudiante_familiar;
CREATE POLICY editar ON public.direccion_estudiante_familiar FOR UPDATE TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director']));

-- El familiar responsable ve los nombres de SUS hijos (no la tabla entera).
DROP POLICY IF EXISTS familia_ve ON public.direccion_estudiantes;
CREATE POLICY familia_ve ON public.direccion_estudiantes FOR SELECT TO authenticated
  USING (public.direccion_es_responsable_de(id));

-- Adultos autorizados: dirección y secretaría todo; el responsable, los que
-- autorizan a sus hijos y los que él creó. Portero: sólo por las funciones.
DROP POLICY IF EXISTS ver ON public.direccion_adultos_recojo;
CREATE POLICY ver ON public.direccion_adultos_recojo FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
         OR creado_por = auth.uid()
         OR EXISTS (SELECT 1 FROM public.direccion_autorizaciones_recojo au
                     WHERE au.adulto_id = direccion_adultos_recojo.id AND public.direccion_es_responsable_de(au.estudiante_id)));
DROP POLICY IF EXISTS crear ON public.direccion_adultos_recojo;
CREATE POLICY crear ON public.direccion_adultos_recojo FOR INSERT TO authenticated
  WITH CHECK (creado_por = auth.uid()
              AND (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
                   OR EXISTS (SELECT 1 FROM public.direccion_familiares f WHERE f.ue_id = direccion_adultos_recojo.ue_id AND f.user_id = auth.uid())));
DROP POLICY IF EXISTS editar ON public.direccion_adultos_recojo;
CREATE POLICY editar ON public.direccion_adultos_recojo FOR UPDATE TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']) OR creado_por = auth.uid())
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']) OR creado_por = auth.uid());

DROP POLICY IF EXISTS ver ON public.direccion_autorizaciones_recojo;
CREATE POLICY ver ON public.direccion_autorizaciones_recojo FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
         OR public.direccion_es_responsable_de(estudiante_id));
DROP POLICY IF EXISTS cambiar ON public.direccion_autorizaciones_recojo;
CREATE POLICY cambiar ON public.direccion_autorizaciones_recojo FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
         OR public.direccion_es_responsable_de(estudiante_id))
  WITH CHECK ((public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria'])
               OR public.direccion_es_responsable_de(estudiante_id))
              AND public.direccion_estudiante_es_de(estudiante_id, ue_id));

-- Restricciones: SÓLO el director (lleva documento y motivo).
DROP POLICY IF EXISTS director ON public.direccion_restricciones_recojo;
CREATE POLICY director ON public.direccion_restricciones_recojo FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director']));

-- Salida sola (Secundaria): la firma un responsable; la ve dirección.
DROP POLICY IF EXISTS ver ON public.direccion_permisos_salida_solo;
CREATE POLICY ver ON public.direccion_permisos_salida_solo FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente'])
         OR public.direccion_es_responsable_de(estudiante_id));
DROP POLICY IF EXISTS firmar ON public.direccion_permisos_salida_solo;
CREATE POLICY firmar ON public.direccion_permisos_salida_solo FOR INSERT TO authenticated
  WITH CHECK (firmado_por = auth.uid() AND public.direccion_es_responsable_de(estudiante_id)
              AND public.direccion_estudiante_es_de(estudiante_id, ue_id));
DROP POLICY IF EXISTS quitar ON public.direccion_permisos_salida_solo;
CREATE POLICY quitar ON public.direccion_permisos_salida_solo FOR DELETE TO authenticated
  USING (public.direccion_es_responsable_de(estudiante_id) OR public.direccion_tiene_rol(ue_id, ARRAY['director']));

-- Solicitudes y recojos: se crean SÓLO por las funciones de arriba.
DROP POLICY IF EXISTS ver ON public.direccion_solicitudes_recojo;
CREATE POLICY ver ON public.direccion_solicitudes_recojo FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente','portero'])
         OR public.direccion_es_responsable_de(estudiante_id));
DROP POLICY IF EXISTS ver ON public.direccion_recojos;
CREATE POLICY ver ON public.direccion_recojos FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente'])
         OR public.direccion_es_responsable_de(estudiante_id));

-- Avisos: cada uno los suyos; puede marcarlos leídos.
DROP POLICY IF EXISTS mios ON public.direccion_avisos;
CREATE POLICY mios ON public.direccion_avisos FOR SELECT TO authenticated USING (user_id = auth.uid());
DROP POLICY IF EXISTS leer ON public.direccion_avisos;
CREATE POLICY leer ON public.direccion_avisos FOR UPDATE TO authenticated
  USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

-- ── Fotos de adultos (sólo en Supabase) ─────────────────────────────────────
-- Ruta <ue_id>/<archivo>. Las ven dirección, secretaría y la puerta (para
-- comparar la cara al momento del recojo); las suben ellos y las familias.
DO $$
BEGIN
  IF to_regclass('storage.buckets') IS NULL THEN RETURN; END IF;
  INSERT INTO storage.buckets (id, name, public) VALUES ('direccion-recojo', 'direccion-recojo', false)
    ON CONFLICT (id) DO NOTHING;
  EXECUTE 'DROP POLICY IF EXISTS direccion_recojo_ver ON storage.objects';
  EXECUTE $p$CREATE POLICY direccion_recojo_ver ON storage.objects FOR SELECT TO authenticated
    USING (bucket_id = 'direccion-recojo'
           AND (public.direccion_tiene_rol(((storage.foldername(name))[1])::uuid, ARRAY['director','secretaria','regente','portero'])
                OR owner = auth.uid()))$p$;
  EXECUTE 'DROP POLICY IF EXISTS direccion_recojo_subir ON storage.objects';
  EXECUTE $p$CREATE POLICY direccion_recojo_subir ON storage.objects FOR INSERT TO authenticated
    WITH CHECK (bucket_id = 'direccion-recojo'
           AND (public.direccion_tiene_rol(((storage.foldername(name))[1])::uuid, ARRAY['director','secretaria','regente','portero'])
                OR EXISTS (SELECT 1 FROM public.direccion_familiares f
                            WHERE f.user_id = auth.uid() AND f.ue_id = ((storage.foldername(name))[1])::uuid)))$p$;
END $$;
