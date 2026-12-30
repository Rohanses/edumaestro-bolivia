-- Prueba local de 2026-12-30-colegio-sie-invitaciones.sql (datos por colegio,
-- paso 3). Va después de direccion-recojo.test.sql en
-- scripts/probar-sql-direccion.sh, sobre los mismos datos inventados:
-- director D y portero P de la UE 1, director X de la UE 2.
\set ON_ERROR_STOP 1
RESET ROLE;
DO $$ BEGIN CREATE ROLE anon; EXCEPTION WHEN duplicate_object THEN NULL; END $$;
-- Lo que la tabla users de producción ya tiene y el esquema mínimo no.
ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS nombre_completo text,
  ADD COLUMN IF NOT EXISTS unidad_educativa_id uuid REFERENCES public.unidades_educativas(id);
-- La lectura de colegios que ya está en producción (catalogo-schema.sql).
DROP POLICY IF EXISTS ue_lectura_propios ON public.unidades_educativas;
CREATE POLICY ue_lectura_propios ON public.unidades_educativas FOR SELECT TO authenticated
  USING (director_id = auth.uid() OR id IN (SELECT unidad_educativa_id FROM public.users WHERE id = auth.uid()));
\ir ../migrations/2026-12-30-colegio-sie-invitaciones.sql
-- Correrla dos veces no rompe nada.
\ir ../migrations/2026-12-30-colegio-sie-invitaciones.sql
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO authenticated;
REVOKE INSERT, DELETE ON public.direccion_invitaciones FROM authenticated;

-- Una maestra M sin colegio.
INSERT INTO users (id, nombre_completo) VALUES ('c0de0000-0000-0000-0000-00000000000a', 'Maestra Prueba');
UPDATE unidades_educativas SET codigo_sie = '80730001' WHERE id = 'a0000000-0000-0000-0000-000000000001';

SET ROLE authenticated;

-- El SIE: 8 dígitos y uno por colegio.
SET prueba.uid = 'e0000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  UPDATE unidades_educativas SET codigo_sie = '1234' WHERE id = 'a0000000-0000-0000-0000-000000000002';
  RAISE EXCEPTION 'FALLA: entró un SIE de 4 dígitos';
EXCEPTION WHEN check_violation THEN NULL; END $$;
DO $$ BEGIN
  UPDATE unidades_educativas SET codigo_sie = '80730001' WHERE id = 'a0000000-0000-0000-0000-000000000002';
  RAISE EXCEPTION 'FALLA: dos colegios con el mismo SIE';
EXCEPTION WHEN unique_violation THEN NULL; END $$;
-- Buscar por SIE (con espacios o guiones) dice el nombre, no quién dirige.
DO $$ BEGIN
  IF (SELECT nombre FROM colegio_por_sie('8073-0001')) <> 'U.E. Prueba Uno' THEN RAISE EXCEPTION 'FALLA: no encontró por SIE'; END IF;
  IF NOT (SELECT con_director FROM colegio_por_sie('80730001')) THEN RAISE EXCEPTION 'FALLA: con_director'; END IF;
END $$;

-- Sólo el director crea códigos: X no puede para la UE 1, el portero tampoco.
DO $$ BEGIN
  PERFORM direccion_crear_invitacion('a0000000-0000-0000-0000-000000000001', 'docente');
  RAISE EXCEPTION 'FALLA: otro director creó un código ajeno';
EXCEPTION WHEN raise_exception THEN IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF; END $$;
SET prueba.uid = 'b0000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  PERFORM direccion_crear_invitacion('a0000000-0000-0000-0000-000000000001', 'docente');
  RAISE EXCEPTION 'FALLA: el portero creó un código';
EXCEPTION WHEN raise_exception THEN IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF; END $$;
-- Nadie inserta códigos a mano.
DO $$ BEGIN
  INSERT INTO direccion_invitaciones (ue_id, codigo, rol) VALUES ('a0000000-0000-0000-0000-000000000001','ABCDEFGH','docente');
  RAISE EXCEPTION 'FALLA: insertó un código a mano';
EXCEPTION WHEN insufficient_privilege THEN NULL; END $$;

-- El director D crea un código de docente de 2 usos; no puede invitar «director».
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  PERFORM direccion_crear_invitacion('a0000000-0000-0000-0000-000000000001', 'director');
  RAISE EXCEPTION 'FALLA: invitó a otro director';
EXCEPTION WHEN check_violation THEN NULL; END $$;
SELECT direccion_crear_invitacion('a0000000-0000-0000-0000-000000000001', 'docente', 2) AS codigo \gset
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_invitaciones) <> 1 THEN RAISE EXCEPTION 'FALLA: el director no ve su código'; END IF;
END $$;
-- X no ve los códigos de la UE 1.
SET prueba.uid = 'e0000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_invitaciones) <> 0 THEN RAISE EXCEPTION 'FALLA: otro colegio ve los códigos'; END IF;
END $$;

-- La maestra canjea (en minúsculas y con guion): queda docente de la UE 1 y
-- ese pasa a ser su colegio. Canjear otra vez no gasta otro uso.
SET prueba.uid = 'c0de0000-0000-0000-0000-00000000000a';
SELECT set_config('prueba.codigo', :'codigo', false);
DO $$ DECLARE c text := current_setting('prueba.codigo'); r record; BEGIN
  SELECT * INTO r FROM direccion_unirme(lower(left(c, 4)) || '-' || lower(right(c, 4)));
  IF r.nombre <> 'U.E. Prueba Uno' OR r.rol <> 'docente' THEN RAISE EXCEPTION 'FALLA: no se unió'; END IF;
  PERFORM direccion_unirme(c);
  IF NOT EXISTS (SELECT 1 FROM direccion_miembros WHERE user_id = 'c0de0000-0000-0000-0000-00000000000a' AND rol = 'docente')
    THEN RAISE EXCEPTION 'FALLA: no quedó como docente'; END IF;
END $$;
RESET ROLE;
DO $$ BEGIN
  IF (SELECT usos FROM direccion_invitaciones) <> 1 THEN RAISE EXCEPTION 'FALLA: canjear dos veces gastó dos usos'; END IF;
  IF (SELECT unidad_educativa_id FROM users WHERE id = 'c0de0000-0000-0000-0000-00000000000a') <> 'a0000000-0000-0000-0000-000000000001'
    THEN RAISE EXCEPTION 'FALLA: el colegio no quedó en su perfil'; END IF;
END $$;
-- Un código vencido o gastado no sirve.
UPDATE direccion_invitaciones SET vence = now() - interval '1 day';
SET ROLE authenticated;
SET prueba.uid = 'e0000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  PERFORM direccion_unirme(current_setting('prueba.codigo'));
  RAISE EXCEPTION 'FALLA: sirvió un código vencido';
EXCEPTION WHEN raise_exception THEN IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF; END $$;

-- El director ve a su personal con nombre; X no ve el de la UE 1.
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM direccion_personal('a0000000-0000-0000-0000-000000000001') WHERE nombre = 'Maestra Prueba' AND rol = 'docente')
    THEN RAISE EXCEPTION 'FALLA: el director no ve a su personal'; END IF;
END $$;
SET prueba.uid = 'e0000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_personal('a0000000-0000-0000-0000-000000000001')) <> 0 THEN RAISE EXCEPTION 'FALLA: otro colegio ve el personal'; END IF;
END $$;
RESET ROLE;
SELECT 'colegio-sie: todo bien' AS resultado;
