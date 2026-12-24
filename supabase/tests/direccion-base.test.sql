-- Prueba local de 2026-12-24-direccion-base.sql (reglas de acceso del módulo
-- Dirección). Se corre en un Postgres vacío, nunca en producción:
--   PSQL="psql -h /ruta/socket -p 5499 -U postgres" sh scripts/probar-sql-direccion.sh
-- Un esquema mínimo imita lo de Supabase: auth.uid() lee un ajuste y el rol
-- «authenticated» es el que usa la app. Todos los datos son inventados.
\set ON_ERROR_STOP 1
CREATE SCHEMA IF NOT EXISTS auth;
CREATE OR REPLACE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS
  $$ SELECT nullif(current_setting('prueba.uid', true), '')::uuid $$;
DO $$ BEGIN CREATE ROLE authenticated; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
GRANT USAGE ON SCHEMA public, auth TO authenticated;
CREATE TABLE public.users (id uuid PRIMARY KEY, rol text DEFAULT 'docente');
CREATE TABLE public.unidades_educativas (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(), nombre text NOT NULL, distrito text DEFAULT '',
  director_id uuid REFERENCES public.users(id) ON DELETE SET NULL, codigo_invitacion text UNIQUE,
  created_at timestamptz DEFAULT now());
ALTER TABLE public.unidades_educativas ENABLE ROW LEVEL SECURITY;
-- casos
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO authenticated;

-- Director D de la UE 1, portero P de la UE 1, director X de la UE 2.
INSERT INTO users VALUES
 ('d0000000-0000-0000-0000-000000000001'), ('b0000000-0000-0000-0000-000000000001'),
 ('e0000000-0000-0000-0000-000000000002');
INSERT INTO unidades_educativas (id, nombre, director_id) VALUES
 ('a0000000-0000-0000-0000-000000000001', 'U.E. Prueba Uno', 'd0000000-0000-0000-0000-000000000001'),
 ('a0000000-0000-0000-0000-000000000002', 'U.E. Prueba Dos', 'e0000000-0000-0000-0000-000000000002');

SET ROLE authenticated;
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
INSERT INTO direccion_miembros VALUES ('a0000000-0000-0000-0000-000000000001','b0000000-0000-0000-0000-000000000001','portero');
INSERT INTO direccion_gestiones (id, ue_id, anio) VALUES ('c0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001',2027);
INSERT INTO direccion_turnos (id, ue_id, nombre, hora_entrada) VALUES ('f0000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001','Mañana','07:45');
INSERT INTO direccion_cursos (id, ue_id, gestion_id, nivel, grado, paralelo, turno_id) VALUES
 ('c1000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001','c0000000-0000-0000-0000-000000000001','Primaria',3,'A','f0000000-0000-0000-0000-000000000001');
INSERT INTO direccion_estudiantes (id, ue_id, nombres, apellidos, rude) VALUES
 ('50000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001','Ana','Prueba','80000001');
INSERT INTO direccion_matriculas VALUES ('50000000-0000-0000-0000-000000000001','c1000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001');
INSERT INTO direccion_tarjetas (ue_id, estudiante_id, qr_token) VALUES
 ('a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','AbCdEfGhJkMnPqRsTuVw');

-- Una segunda tarjeta activa para la misma estudiante no entra.
DO $$ BEGIN
  INSERT INTO direccion_tarjetas (ue_id, estudiante_id, qr_token) VALUES
   ('a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','ZzZzZzZzZzZzZzZzZzZz');
  RAISE EXCEPTION 'FALLA: entró una segunda tarjeta activa';
EXCEPTION WHEN unique_violation THEN NULL; END $$;

-- El portero: no ve la tabla de estudiantes, sí el padrón (sin RUDE).
SET prueba.uid = 'b0000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_estudiantes) <> 0 THEN RAISE EXCEPTION 'FALLA: el portero ve estudiantes'; END IF;
  IF (SELECT count(*) FROM direccion_padron_puerta('a0000000-0000-0000-0000-000000000001')) <> 1 THEN RAISE EXCEPTION 'FALLA: padrón vacío'; END IF;
  IF (SELECT curso FROM direccion_padron_puerta('a0000000-0000-0000-0000-000000000001')) <> '3.° A de Primaria' THEN RAISE EXCEPTION 'FALLA: curso sin nivel'; END IF;
  IF (SELECT nombre FROM direccion_padron_puerta('a0000000-0000-0000-0000-000000000001')) <> 'Ana P.' THEN RAISE EXCEPTION 'FALLA: nombre corto'; END IF;
END $$;

-- El portero sube una marca, y subirla dos veces no la duplica.
DO $$ DECLARE lote jsonb := jsonb_build_array(jsonb_build_object(
  'id','11000000-0000-0000-0000-000000000001','estudiante_id','50000000-0000-0000-0000-000000000001',
  'metodo','qr','hora_celular', now()));
BEGIN
  IF direccion_subir_marcas('a0000000-0000-0000-0000-000000000001', lote) <> 1 THEN RAISE EXCEPTION 'FALLA: no entró la marca'; END IF;
  IF direccion_subir_marcas('a0000000-0000-0000-0000-000000000001', lote) <> 0 THEN RAISE EXCEPTION 'FALLA: se duplicó'; END IF;
  -- Una marca con un estudiante de otro colegio se descarta.
  IF direccion_subir_marcas('a0000000-0000-0000-0000-000000000001', jsonb_build_array(jsonb_build_object(
    'id', gen_random_uuid(), 'estudiante_id', gen_random_uuid(), 'metodo','qr','hora_celular', now()))) <> 0
    THEN RAISE EXCEPTION 'FALLA: entró un estudiante ajeno'; END IF;
END $$;
-- El portero no puede borrar ni cambiar marcas (no hay política: 0 filas).
DO $$ DECLARE n int; BEGIN
  UPDATE direccion_marcas SET metodo = 'manual'; GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 0 THEN RAISE EXCEPTION 'FALLA: el portero cambió una marca'; END IF;
END $$;
-- Ni marcar a nombre de otro.
DO $$ BEGIN
  INSERT INTO direccion_marcas (id, ue_id, estudiante_id, metodo, hora_celular, registrada_por) VALUES
   (gen_random_uuid(),'a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','qr', now(),'d0000000-0000-0000-0000-000000000001');
  RAISE EXCEPTION 'FALLA: marcó a nombre de otro';
EXCEPTION WHEN insufficient_privilege THEN NULL; END $$;

-- El director de OTRA UE no ve nada de la UE 1 ni puede marcar allí.
SET prueba.uid = 'e0000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_estudiantes) + (SELECT count(*) FROM direccion_marcas) + (SELECT count(*) FROM direccion_tarjetas) <> 0
    THEN RAISE EXCEPTION 'FALLA: otra UE ve datos'; END IF;
  BEGIN
    PERFORM * FROM direccion_padron_puerta('a0000000-0000-0000-0000-000000000001');
    RAISE EXCEPTION 'FALLA: otra UE bajó el padrón';
  EXCEPTION WHEN raise_exception THEN
    IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF;
  END;
  BEGIN
    INSERT INTO direccion_marcas (id, ue_id, estudiante_id, metodo, hora_celular) VALUES
     (gen_random_uuid(),'a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','qr', now());
    RAISE EXCEPTION 'FALLA: otra UE marcó';
  EXCEPTION WHEN insufficient_privilege THEN NULL; END;
  BEGIN
    PERFORM direccion_subir_marcas('a0000000-0000-0000-0000-000000000001', '[]'::jsonb);
    RAISE EXCEPTION 'FALLA: otra UE subió marcas';
  EXCEPTION WHEN raise_exception THEN
    IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF;
  END;
END $$;

-- El director de la UE 1 ve la marca (una sola), corrige y queda en auditoría.
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_marcas) <> 1 THEN RAISE EXCEPTION 'FALLA: la marca se duplicó o no se ve'; END IF;
END $$;
INSERT INTO direccion_asistencia_diaria (ue_id, estudiante_id, fecha, estado, motivo) VALUES
 ('a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001', current_date, 'licencia', 'Cita médica');
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_auditoria WHERE tabla = 'direccion_asistencia_diaria') <> 1 THEN RAISE EXCEPTION 'FALLA: corrección sin auditoría'; END IF;
END $$;
RESET ROLE;
SELECT 'direccion-base: todo bien' AS resultado;
