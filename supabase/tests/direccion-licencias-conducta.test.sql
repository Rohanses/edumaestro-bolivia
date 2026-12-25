-- Prueba local de 2026-12-24-direccion-licencias-conducta.sql. Corre DESPUÉS de
-- direccion-base.test.sql (usa su UE, su director y su estudiante inventados).
-- La arma scripts/probar-sql-direccion.sh.
\set ON_ERROR_STOP 1
INSERT INTO users VALUES ('5e000000-0000-0000-0000-000000000001'), ('d0c00000-0000-0000-0000-000000000001'), ('7e000000-0000-0000-0000-000000000001');
SET ROLE authenticated;
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
INSERT INTO direccion_miembros VALUES
 ('a0000000-0000-0000-0000-000000000001','5e000000-0000-0000-0000-000000000001','secretaria'),
 ('a0000000-0000-0000-0000-000000000001','d0c00000-0000-0000-0000-000000000001','docente'),
 ('a0000000-0000-0000-0000-000000000001','7e000000-0000-0000-0000-000000000001','regente');
INSERT INTO direccion_conducta_categorias (id, ue_id, nombre, tipo, gravedad) VALUES
 ('ca000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001','Llegó tarde sin aviso','incidente','leve');

-- La secretaría registra una licencia; aunque mande «aprobada», queda pendiente.
SET prueba.uid = '5e000000-0000-0000-0000-000000000001';
INSERT INTO direccion_licencias (id, ue_id, estudiante_id, tipo, desde, hasta, estado) VALUES
 ('1c000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','salud', current_date, current_date, 'aprobada');
DO $$ BEGIN
  IF (SELECT estado FROM direccion_licencias) <> 'pendiente' THEN RAISE EXCEPTION 'FALLA: la secretaría aprobó'; END IF;
  BEGIN
    UPDATE direccion_licencias SET estado = 'aprobada';
    RAISE EXCEPTION 'FALLA: la secretaría cambió el estado';
  EXCEPTION WHEN raise_exception THEN
    IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF;
  END;
  -- Y no ve conducta.
  IF (SELECT count(*) FROM direccion_conducta_categorias) <> 0 THEN RAISE EXCEPTION 'FALLA: secretaría ve conducta'; END IF;
END $$;

-- El director aprueba: queda quién y cuándo.
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
UPDATE direccion_licencias SET estado = 'aprobada';
DO $$ BEGIN
  IF (SELECT revisada_por FROM direccion_licencias) <> 'd0000000-0000-0000-0000-000000000001' THEN RAISE EXCEPTION 'FALLA: sin revisada_por'; END IF;
END $$;

-- El docente registra conducta y ve sólo lo suyo; el regente ve todo.
SET prueba.uid = 'd0c00000-0000-0000-0000-000000000001';
INSERT INTO direccion_conducta_registros (ue_id, estudiante_id, categoria_id, que_paso) VALUES
 ('a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','ca000000-0000-0000-0000-000000000001','Prueba');
SET prueba.uid = '7e000000-0000-0000-0000-000000000001';
INSERT INTO direccion_conducta_registros (ue_id, estudiante_id, categoria_id, que_paso) VALUES
 ('a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','ca000000-0000-0000-0000-000000000001','Del regente');
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_conducta_registros) <> 2 THEN RAISE EXCEPTION 'FALLA: el regente no ve todo'; END IF;
END $$;
SET prueba.uid = 'd0c00000-0000-0000-0000-000000000001';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_conducta_registros) <> 1 THEN RAISE EXCEPTION 'FALLA: el docente ve lo de otros'; END IF;
  IF (SELECT count(*) FROM direccion_licencias) <> 0 THEN RAISE EXCEPTION 'FALLA: el docente ve licencias'; END IF;
END $$;
-- El portero no ve nada de esto.
SET prueba.uid = 'b0000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_conducta_registros) + (SELECT count(*) FROM direccion_licencias) <> 0 THEN RAISE EXCEPTION 'FALLA: el portero ve conducta o licencias'; END IF;
END $$;
-- Otra UE tampoco.
SET prueba.uid = 'e0000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_conducta_registros) + (SELECT count(*) FROM direccion_licencias) <> 0 THEN RAISE EXCEPTION 'FALLA: otra UE ve'; END IF;
END $$;
RESET ROLE;
-- El borrado al año: se borran los textos de un estudiante que dejó el colegio hace más de un año.
UPDATE direccion_estudiantes SET estado = 'retirado', retirado_en = current_date - 400;
DO $$ BEGIN
  IF direccion_limpiar_conducta() <> 2 THEN RAISE EXCEPTION 'FALLA: no limpió'; END IF;
  IF (SELECT count(*) FROM direccion_conducta_registros WHERE que_paso IS NOT NULL) <> 0 THEN RAISE EXCEPTION 'FALLA: quedó texto'; END IF;
  IF (SELECT count(*) FROM direccion_conducta_registros) <> 2 THEN RAISE EXCEPTION 'FALLA: borró los totales'; END IF;
END $$;
SELECT 'direccion-licencias-conducta: todo bien' AS resultado;
