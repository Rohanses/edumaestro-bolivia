-- MÓDULO DIRECCIÓN, PARTE 1: la puerta y la asistencia del día (24-12-2026).
--
-- Diseño: https://claude.ai/artifact/5wQnadY1DZj5ZfNZ33cCVs (pasos 1 a 3).
-- NO APLICADA. Necesita el «sí» del dueño que nombre esta migración, y va
-- DESPUÉS de publicar el frontend (CLAUDE.md: primero la app, luego la base).
--
-- Todas las tablas llevan el prefijo direccion_ para no chocar con las del
-- Cuaderno y del Espacio familia, y todas llevan ue_id: cada colegio ve sólo
-- lo suyo, y eso lo decide la base (RLS), no la pantalla.
--
-- Datos de menores: sólo nombres, apellidos y el RUDE opcional. La tarjeta
-- guarda un número de serie y el QR un código al azar: ninguno dice quién es.

-- La tabla de colegios ya existe (catalogo-schema.sql): se le suma lo oficial.
ALTER TABLE public.unidades_educativas
  ADD COLUMN IF NOT EXISTS codigo_sie text,
  ADD COLUMN IF NOT EXISTS departamento text;

-- El director de la UE puede crearla y editarla. La lectura ya existía.
DROP POLICY IF EXISTS ue_director_crea ON public.unidades_educativas;
CREATE POLICY ue_director_crea ON public.unidades_educativas
  FOR INSERT TO authenticated WITH CHECK (director_id = auth.uid());
DROP POLICY IF EXISTS ue_director_edita ON public.unidades_educativas;
CREATE POLICY ue_director_edita ON public.unidades_educativas
  FOR UPDATE TO authenticated USING (director_id = auth.uid()) WITH CHECK (director_id = auth.uid());

-- ── Personal y roles ────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_miembros (
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  user_id    uuid NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  rol        text NOT NULL CHECK (rol IN ('director','secretaria','regente','portero','docente')),
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (ue_id, user_id, rol)
);

-- ¿El usuario actual tiene alguno de estos roles en la UE? El director de la
-- tabla de colegios cuenta siempre como director. SECURITY DEFINER para que
-- las políticas de las demás tablas puedan preguntarlo sin abrir miembros.
CREATE OR REPLACE FUNCTION public.direccion_tiene_rol(p_ue uuid, p_roles text[])
RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.direccion_miembros
     WHERE ue_id = p_ue AND user_id = auth.uid() AND rol = ANY (p_roles)
  ) OR (
    'director' = ANY (p_roles)
    AND EXISTS (SELECT 1 FROM public.unidades_educativas WHERE id = p_ue AND director_id = auth.uid())
  );
$$;
REVOKE ALL ON FUNCTION public.direccion_tiene_rol(uuid, text[]) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_tiene_rol(uuid, text[]) TO authenticated;

-- ── Configuración ───────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_gestiones (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  anio       int  NOT NULL CHECK (anio BETWEEN 2020 AND 2100),
  inicio     date,
  fin        date,
  activa     boolean NOT NULL DEFAULT true,
  UNIQUE (ue_id, anio)
);

CREATE TABLE IF NOT EXISTS public.direccion_turnos (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  nombre         text NOT NULL CHECK (nombre IN ('Mañana','Tarde','Noche')),
  hora_entrada   time NOT NULL,
  tolerancia_min int  NOT NULL DEFAULT 5 CHECK (tolerancia_min BETWEEN 0 AND 60),
  hora_salida    time,
  UNIQUE (ue_id, nombre)
);

CREATE TABLE IF NOT EXISTS public.direccion_cursos (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  gestion_id uuid NOT NULL REFERENCES public.direccion_gestiones(id) ON DELETE CASCADE,
  nivel      text NOT NULL CHECK (nivel IN ('Inicial','Primaria','Secundaria')),
  grado      int  NOT NULL CHECK (grado BETWEEN 1 AND 6),
  paralelo   text NOT NULL DEFAULT '',
  turno_id   uuid REFERENCES public.direccion_turnos(id) ON DELETE SET NULL,
  tutor_id   uuid REFERENCES public.users(id) ON DELETE SET NULL,
  UNIQUE (gestion_id, nivel, grado, paralelo, turno_id)
);

-- ── Estudiantes, matrícula y tarjetas ───────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_estudiantes (
  id         uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id      uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  nombres    text NOT NULL CHECK (length(nombres) BETWEEN 1 AND 80),
  apellidos  text NOT NULL DEFAULT '' CHECK (length(apellidos) <= 80),
  rude       text CHECK (rude IS NULL OR rude ~ '^[0-9A-Za-z]{6,20}$'),
  estado     text NOT NULL DEFAULT 'activo' CHECK (estado IN ('activo','retirado','egresado')),
  retirado_en date,
  created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.direccion_matriculas (
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  curso_id      uuid NOT NULL REFERENCES public.direccion_cursos(id) ON DELETE CASCADE,
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  PRIMARY KEY (estudiante_id, curso_id)
);

CREATE TABLE IF NOT EXISTS public.direccion_tarjetas (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id         uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  qr_token      text NOT NULL UNIQUE CHECK (qr_token ~ '^[A-Za-z0-9]{12,64}$'),
  nfc_serie     text,
  estado        text NOT NULL DEFAULT 'activa' CHECK (estado IN ('activa','perdida','baja')),
  created_at    timestamptz NOT NULL DEFAULT now()
);
-- Una sola tarjeta activa por estudiante: dar otra obliga a anular la vieja.
CREATE UNIQUE INDEX IF NOT EXISTS direccion_tarjeta_activa_unica
  ON public.direccion_tarjetas (estudiante_id) WHERE estado = 'activa';
CREATE UNIQUE INDEX IF NOT EXISTS direccion_nfc_unica
  ON public.direccion_tarjetas (ue_id, nfc_serie) WHERE nfc_serie IS NOT NULL AND estado = 'activa';

CREATE TABLE IF NOT EXISTS public.direccion_dispositivos (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  nombre         text NOT NULL,
  activo         boolean NOT NULL DEFAULT true,
  ultima_subida  timestamptz
);

-- ── Marcas y asistencia del día ─────────────────────────────────────────────
-- Cada pasada tal como llegó. El id lo crea el celular: subir dos veces la
-- misma marca no la duplica (upsert con ignore-duplicates).
CREATE TABLE IF NOT EXISTS public.direccion_marcas (
  id             uuid PRIMARY KEY,
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id  uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  tipo           text NOT NULL DEFAULT 'entrada' CHECK (tipo IN ('entrada','salida')),
  metodo         text NOT NULL CHECK (metodo IN ('qr','nfc','manual')),
  hora_celular   timestamptz NOT NULL,
  hora_llegada   timestamptz NOT NULL DEFAULT now(),
  dispositivo_id uuid REFERENCES public.direccion_dispositivos(id) ON DELETE SET NULL,
  registrada_por uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  -- Reloj del celular muy distinto del servidor: queda señalada para revisar.
  revisar        boolean GENERATED ALWAYS AS (abs(extract(epoch FROM hora_llegada - hora_celular)) > 600) STORED
);
CREATE INDEX IF NOT EXISTS direccion_marcas_dia ON public.direccion_marcas (ue_id, hora_celular);

-- Sólo las CORRECCIONES de secretaría: el resto se calcula de las marcas, así
-- una corrección nunca borra lo que pasó en la puerta.
CREATE TABLE IF NOT EXISTS public.direccion_asistencia_diaria (
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id  uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  fecha          date NOT NULL,
  estado         text NOT NULL CHECK (estado IN ('presente','atraso','falta','licencia')),
  minutos_atraso int  NOT NULL DEFAULT 0,
  motivo         text NOT NULL CHECK (length(motivo) BETWEEN 3 AND 200),
  corregido_por  uuid DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE SET NULL,
  corregido_en   timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (estudiante_id, fecha)
);

-- ── Consentimiento y auditoría ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.direccion_consentimientos (
  id             uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  ue_id          uuid NOT NULL REFERENCES public.unidades_educativas(id) ON DELETE CASCADE,
  estudiante_id  uuid NOT NULL REFERENCES public.direccion_estudiantes(id) ON DELETE CASCADE,
  firmado_por    text NOT NULL,
  fecha          date NOT NULL DEFAULT current_date,
  version_texto  text NOT NULL,
  archivo_path   text
);

CREATE TABLE IF NOT EXISTS public.direccion_auditoria (
  id         bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  ue_id      uuid NOT NULL,
  user_id    uuid DEFAULT auth.uid(),
  tabla      text NOT NULL,
  registro   text NOT NULL,
  accion     text NOT NULL,
  detalle    jsonb,
  cuando     timestamptz NOT NULL DEFAULT now()
);

CREATE OR REPLACE FUNCTION public.direccion_auditar()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE fila jsonb := to_jsonb(COALESCE(NEW, OLD));
BEGIN
  INSERT INTO public.direccion_auditoria (ue_id, tabla, registro, accion, detalle)
  VALUES ((fila->>'ue_id')::uuid, TG_TABLE_NAME,
          COALESCE(fila->>'id', fila->>'estudiante_id', fila->>'user_id', '?'), TG_OP,
          CASE WHEN TG_OP = 'UPDATE' THEN jsonb_build_object('antes', to_jsonb(OLD), 'despues', to_jsonb(NEW)) ELSE fila END);
  RETURN COALESCE(NEW, OLD);
END $$;

DROP TRIGGER IF EXISTS auditar ON public.direccion_asistencia_diaria;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_asistencia_diaria
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();
DROP TRIGGER IF EXISTS auditar ON public.direccion_tarjetas;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_tarjetas
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();
DROP TRIGGER IF EXISTS auditar ON public.direccion_miembros;
CREATE TRIGGER auditar AFTER INSERT OR UPDATE OR DELETE ON public.direccion_miembros
  FOR EACH ROW EXECUTE FUNCTION public.direccion_auditar();

-- ── Padrón de la puerta ─────────────────────────────────────────────────────
-- El portero no puede leer las tablas de estudiantes: sólo esto, y sólo lo
-- justo para marcar sin señal (código, nombre corto, curso y la hora de
-- entrada de su turno, para avisar el atraso). Nunca el RUDE.
CREATE OR REPLACE FUNCTION public.direccion_padron_puerta(p_ue uuid)
RETURNS TABLE (token text, estudiante_id uuid, nombre text, curso text, hora_entrada time, tolerancia_min int)
LANGUAGE plpgsql STABLE SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF NOT public.direccion_tiene_rol(p_ue, ARRAY['director','secretaria','regente','portero']) THEN
    RAISE EXCEPTION 'Sin permiso para la puerta de esta unidad educativa';
  END IF;
  RETURN QUERY
    SELECT t.qr_token, e.id,
           trim(e.nombres || ' ' || left(e.apellidos, 1) || CASE WHEN e.apellidos <> '' THEN '.' ELSE '' END),
           c.grado || '.° ' || c.paralelo || ' de ' || c.nivel,
           tu.hora_entrada, tu.tolerancia_min
      FROM public.direccion_tarjetas t
      JOIN public.direccion_estudiantes e ON e.id = t.estudiante_id AND e.estado = 'activo'
      LEFT JOIN LATERAL (
        SELECT cu.* FROM public.direccion_matriculas m
          JOIN public.direccion_cursos cu ON cu.id = m.curso_id
          JOIN public.direccion_gestiones g ON g.id = cu.gestion_id AND g.activa
         WHERE m.estudiante_id = e.id LIMIT 1
      ) c ON true
      LEFT JOIN public.direccion_turnos tu ON tu.id = c.turno_id
     WHERE t.ue_id = p_ue AND t.estado = 'activa';
END $$;
REVOKE ALL ON FUNCTION public.direccion_padron_puerta(uuid) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_padron_puerta(uuid) TO authenticated;

-- ── Reglas de acceso (RLS) ──────────────────────────────────────────────────
ALTER TABLE public.direccion_miembros          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_gestiones         ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_turnos            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_cursos            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_estudiantes       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_matriculas        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_tarjetas          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_dispositivos      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_marcas            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_asistencia_diaria ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_consentimientos   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.direccion_auditoria         ENABLE ROW LEVEL SECURITY;

-- Miembros: el director administra; cada uno ve sus propios roles.
DROP POLICY IF EXISTS miembros_ver ON public.direccion_miembros;
CREATE POLICY miembros_ver ON public.direccion_miembros FOR SELECT TO authenticated
  USING (user_id = auth.uid() OR public.direccion_tiene_rol(ue_id, ARRAY['director']));
DROP POLICY IF EXISTS miembros_director ON public.direccion_miembros;
CREATE POLICY miembros_director ON public.direccion_miembros FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director']));

-- Configuración (gestiones, turnos, cursos): la ve el personal, la cambia el director.
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['direccion_gestiones','direccion_turnos','direccion_cursos'] LOOP
    EXECUTE format('DROP POLICY IF EXISTS ver ON public.%I', t);
    EXECUTE format($p$CREATE POLICY ver ON public.%I FOR SELECT TO authenticated
      USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente','docente']))$p$, t);
    EXECUTE format('DROP POLICY IF EXISTS cambiar ON public.%I', t);
    EXECUTE format($p$CREATE POLICY cambiar ON public.%I FOR ALL TO authenticated
      USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']))
      WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']))$p$, t);
  END LOOP;
END $$;

-- Estudiantes, matrículas y tarjetas: editan dirección y secretaría; el
-- regente ve. El docente verá sólo sus cursos en el paso 3 (aún no).
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['direccion_estudiantes','direccion_matriculas','direccion_tarjetas','direccion_consentimientos'] LOOP
    EXECUTE format('DROP POLICY IF EXISTS ver ON public.%I', t);
    EXECUTE format($p$CREATE POLICY ver ON public.%I FOR SELECT TO authenticated
      USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente']))$p$, t);
    EXECUTE format('DROP POLICY IF EXISTS cambiar ON public.%I', t);
    EXECUTE format($p$CREATE POLICY cambiar ON public.%I FOR ALL TO authenticated
      USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']))
      WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']))$p$, t);
  END LOOP;
END $$;

DROP POLICY IF EXISTS ver ON public.direccion_dispositivos;
CREATE POLICY ver ON public.direccion_dispositivos FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente','portero']));
DROP POLICY IF EXISTS cambiar ON public.direccion_dispositivos;
CREATE POLICY cambiar ON public.direccion_dispositivos FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director']));

-- El portero no lee estudiantes, así que la comprobación de que la marca es
-- de un estudiante de SU colegio se hace aquí, con permisos de la función.
CREATE OR REPLACE FUNCTION public.direccion_estudiante_es_de(p_est uuid, p_ue uuid)
RETURNS boolean LANGUAGE sql STABLE SECURITY DEFINER SET search_path = public AS $$
  SELECT EXISTS (SELECT 1 FROM public.direccion_estudiantes WHERE id = p_est AND ue_id = p_ue);
$$;
REVOKE ALL ON FUNCTION public.direccion_estudiante_es_de(uuid, uuid) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_estudiante_es_de(uuid, uuid) TO authenticated;

-- Marcas: la puerta sólo AGREGA (nunca cambia ni borra) y como sí misma.
DROP POLICY IF EXISTS puerta_agrega ON public.direccion_marcas;
CREATE POLICY puerta_agrega ON public.direccion_marcas FOR INSERT TO authenticated
  WITH CHECK (
    registrada_por = auth.uid()
    AND public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente','portero'])
    AND public.direccion_estudiante_es_de(estudiante_id, ue_id)
  );
DROP POLICY IF EXISTS ver ON public.direccion_marcas;
CREATE POLICY ver ON public.direccion_marcas FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente']));

-- La subida de la puerta. POR QUÉ UNA FUNCIÓN: «INSERT … ON CONFLICT DO
-- NOTHING» exige que quien sube pueda LEER la tabla, y el portero no debe
-- leer marcas. Aquí se valida cada fila con las mismas reglas de la política
-- y la repetida (mismo id) se ignora. Devuelve cuántas entraron nuevas.
CREATE OR REPLACE FUNCTION public.direccion_subir_marcas(p_ue uuid, p_marcas jsonb)
RETURNS int LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE n int;
BEGIN
  IF NOT public.direccion_tiene_rol(p_ue, ARRAY['director','secretaria','regente','portero']) THEN
    RAISE EXCEPTION 'Sin permiso para la puerta de esta unidad educativa';
  END IF;
  IF jsonb_array_length(p_marcas) > 200 THEN RAISE EXCEPTION 'Demasiadas marcas en un lote'; END IF;
  INSERT INTO public.direccion_marcas (id, ue_id, estudiante_id, tipo, metodo, hora_celular, dispositivo_id, registrada_por)
  SELECT m.id, p_ue, m.estudiante_id, coalesce(m.tipo, 'entrada'), m.metodo, m.hora_celular, m.dispositivo_id, auth.uid()
    FROM jsonb_to_recordset(p_marcas)
      AS m(id uuid, estudiante_id uuid, tipo text, metodo text, hora_celular timestamptz, dispositivo_id uuid)
   WHERE public.direccion_estudiante_es_de(m.estudiante_id, p_ue)
  ON CONFLICT (id) DO NOTHING;
  GET DIAGNOSTICS n = ROW_COUNT;
  UPDATE public.direccion_dispositivos SET ultima_subida = now()
   WHERE ue_id = p_ue AND id IN (SELECT (x->>'dispositivo_id')::uuid FROM jsonb_array_elements(p_marcas) x);
  RETURN n;
END $$;
REVOKE ALL ON FUNCTION public.direccion_subir_marcas(uuid, jsonb) FROM public;
GRANT EXECUTE ON FUNCTION public.direccion_subir_marcas(uuid, jsonb) TO authenticated;

-- Correcciones: secretaría y dirección; el regente ve.
DROP POLICY IF EXISTS ver ON public.direccion_asistencia_diaria;
CREATE POLICY ver ON public.direccion_asistencia_diaria FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria','regente']));
DROP POLICY IF EXISTS cambiar ON public.direccion_asistencia_diaria;
CREATE POLICY cambiar ON public.direccion_asistencia_diaria FOR ALL TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']))
  WITH CHECK (public.direccion_tiene_rol(ue_id, ARRAY['director','secretaria']) AND corregido_por = auth.uid());

-- Auditoría: sólo el director la lee; nadie la escribe a mano (lo hace el trigger).
DROP POLICY IF EXISTS ver ON public.direccion_auditoria;
CREATE POLICY ver ON public.direccion_auditoria FOR SELECT TO authenticated
  USING (public.direccion_tiene_rol(ue_id, ARRAY['director']));
