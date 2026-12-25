-- Prueba local de 2026-12-24-direccion-recojo.sql. Corre DESPUÉS de las otras
-- pruebas del módulo (usa su UE, su director, su portero y su estudiante
-- inventados; la estudiante quedó «retirada», así que se reactiva).
\set ON_ERROR_STOP 1
UPDATE direccion_estudiantes SET estado = 'activo', retirado_en = NULL;
INSERT INTO users VALUES ('fa000000-0000-0000-0000-000000000001'), ('fa000000-0000-0000-0000-000000000002');
SET ROLE authenticated;
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
-- Mamá con cuenta (responsable); un vecino sin vínculo.
INSERT INTO direccion_familiares (id, ue_id, nombre, user_id) VALUES
 ('f1000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001','Mamá Prueba','fa000000-0000-0000-0000-000000000001');
INSERT INTO direccion_estudiante_familiar VALUES
 ('a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','f1000000-0000-0000-0000-000000000001','madre', true);

-- La mamá agrega a la tía como autorizada (con foto y permiso).
SET prueba.uid = 'fa000000-0000-0000-0000-000000000001';
INSERT INTO direccion_adultos_recojo (id, ue_id, nombre, ci_ultimos4, foto_path, foto_consentida_en, qr_token) VALUES
 ('ad000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000001','Tía Prueba','1234','a0000000-0000-0000-0000-000000000001/tia.jpg', now(),'TiaTiaTiaTiaTiaTia01');
INSERT INTO direccion_autorizaciones_recojo (ue_id, adulto_id, estudiante_id, parentesco) VALUES
 ('a0000000-0000-0000-0000-000000000001','ad000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','tía');
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_estudiantes) <> 1 THEN RAISE EXCEPTION 'FALLA: la mamá no ve a su hija'; END IF;
  -- CI completo no entra.
  BEGIN
    INSERT INTO direccion_adultos_recojo (ue_id, nombre, ci_ultimos4, qr_token) VALUES ('a0000000-0000-0000-0000-000000000001','X','1234567','XxXxXxXxXxXxXxXx');
    RAISE EXCEPTION 'FALLA: entró un CI completo';
  EXCEPTION WHEN check_violation THEN NULL; END;
END $$;

-- Un vecino con cuenta pero sin vínculo no ve nada ni autoriza.
SET prueba.uid = 'fa000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_estudiantes) + (SELECT count(*) FROM direccion_adultos_recojo) + (SELECT count(*) FROM direccion_autorizaciones_recojo) <> 0
    THEN RAISE EXCEPTION 'FALLA: el vecino ve datos'; END IF;
  BEGIN
    INSERT INTO direccion_autorizaciones_recojo (ue_id, adulto_id, estudiante_id, parentesco) VALUES
     ('a0000000-0000-0000-0000-000000000001','ad000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','vecino');
    RAISE EXCEPTION 'FALLA: el vecino autorizó';
  EXCEPTION WHEN insufficient_privilege OR unique_violation THEN NULL; END;
END $$;

-- El portero pasa el QR de la tía: ve a la niña y entrega; la mamá recibe el aviso.
SET prueba.uid = 'b0000000-0000-0000-0000-000000000001';
DO $$ DECLARE r jsonb;
BEGIN
  r := direccion_recojo_por_token('a0000000-0000-0000-0000-000000000001','TiaTiaTiaTiaTiaTia01');
  IF jsonb_array_length(r->'ninos') <> 1 OR (r->>'alerta')::boolean THEN RAISE EXCEPTION 'FALLA: QR de la tía %', r; END IF;
  IF direccion_recojo_por_token('a0000000-0000-0000-0000-000000000001','NoExisteNoExiste00') IS NOT NULL THEN RAISE EXCEPTION 'FALLA: QR inventado'; END IF;
  IF direccion_registrar_recojo('a0000000-0000-0000-0000-000000000001', jsonb_build_object(
      'id','2e000000-0000-0000-0000-000000000001','estudiante_id','50000000-0000-0000-0000-000000000001',
      'adulto_id','ad000000-0000-0000-0000-000000000001','hora_celular', now(),'resultado','entregado')) <> 'registrado'
    THEN RAISE EXCEPTION 'FALLA: no registró'; END IF;
  -- Subirlo dos veces (sin señal) no duplica ni avisa dos veces.
  IF direccion_registrar_recojo('a0000000-0000-0000-0000-000000000001', jsonb_build_object(
      'id','2e000000-0000-0000-0000-000000000001','estudiante_id','50000000-0000-0000-0000-000000000001',
      'adulto_id','ad000000-0000-0000-0000-000000000001','hora_celular', now(),'resultado','entregado')) <> 'ya_estaba'
    THEN RAISE EXCEPTION 'FALLA: duplicó'; END IF;
  -- Entregar sin adulto autorizado ni solicitud: la base lo frena.
  BEGIN
    PERFORM direccion_registrar_recojo('a0000000-0000-0000-0000-000000000001', jsonb_build_object(
      'id', gen_random_uuid(),'estudiante_id','50000000-0000-0000-0000-000000000001','hora_celular', now(),'resultado','entregado'));
    RAISE EXCEPTION 'FALLA: entregó sin autorización';
  EXCEPTION WHEN raise_exception THEN
    IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF;
  END;
  -- El portero no lee las tablas de adultos ni de recojos.
  IF (SELECT count(*) FROM direccion_adultos_recojo) + (SELECT count(*) FROM direccion_recojos) <> 0 THEN RAISE EXCEPTION 'FALLA: el portero lee tablas'; END IF;
  -- Persona nueva: pide aprobación.
  PERFORM direccion_pedir_aprobacion('a0000000-0000-0000-0000-000000000001', jsonb_build_object(
    'id','50100000-0000-0000-0000-000000000001','estudiante_id','50000000-0000-0000-0000-000000000001',
    'nombre','Tío Nuevo','parentesco','tío','ci_ultimos4','9876'));
END $$;

-- La mamá ve el aviso del recojo y la solicitud; el vecino no puede responder.
SET prueba.uid = 'fa000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  PERFORM direccion_responder_solicitud('50100000-0000-0000-0000-000000000001', true);
  RAISE EXCEPTION 'FALLA: el vecino respondió';
EXCEPTION WHEN raise_exception THEN
  IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF;
END $$;
SET prueba.uid = 'fa000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_avisos WHERE tipo = 'recojo' AND texto LIKE 'Ana salió con tía Tía Prueba a las %') <> 1
    THEN RAISE EXCEPTION 'FALLA: aviso de recojo: %', (SELECT string_agg(texto, ' | ') FROM direccion_avisos); END IF;
  IF (SELECT count(*) FROM direccion_avisos WHERE tipo = 'solicitud') <> 1 THEN RAISE EXCEPTION 'FALLA: sin aviso de solicitud'; END IF;
  PERFORM direccion_responder_solicitud('50100000-0000-0000-0000-000000000001', true, true);
  IF (SELECT count(*) FROM direccion_adultos_recojo) <> 2 THEN RAISE EXCEPTION 'FALLA: no se agregó a la lista'; END IF;
END $$;

-- Con la solicitud aprobada, el portero entrega.
SET prueba.uid = 'b0000000-0000-0000-0000-000000000001';
SELECT direccion_registrar_recojo('a0000000-0000-0000-0000-000000000001', jsonb_build_object(
  'id', gen_random_uuid(),'estudiante_id','50000000-0000-0000-0000-000000000001',
  'solicitud_id','50100000-0000-0000-0000-000000000001','hora_celular', now(),'resultado','entregado')) \gset

-- Restricción del director contra la tía: el QR muestra la alerta y la base
-- frena la entrega aunque la pantalla falle.
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
INSERT INTO direccion_restricciones_recojo (ue_id, estudiante_id, nombre, adulto_id, motivo) VALUES
 ('a0000000-0000-0000-0000-000000000001','50000000-0000-0000-0000-000000000001','Tía Prueba','ad000000-0000-0000-0000-000000000001','Orden judicial (prueba)');
SET prueba.uid = 'b0000000-0000-0000-0000-000000000001';
DO $$ DECLARE r jsonb;
BEGIN
  r := direccion_recojo_por_token('a0000000-0000-0000-0000-000000000001','TiaTiaTiaTiaTiaTia01');
  IF NOT (r->>'alerta')::boolean OR NOT (r->'ninos'->0->>'restringido')::boolean THEN RAISE EXCEPTION 'FALLA: sin alerta'; END IF;
  IF r::text LIKE '%Orden judicial%' THEN RAISE EXCEPTION 'FALLA: el portero ve el motivo'; END IF;
  BEGIN
    PERFORM direccion_registrar_recojo('a0000000-0000-0000-0000-000000000001', jsonb_build_object(
      'id', gen_random_uuid(),'estudiante_id','50000000-0000-0000-0000-000000000001',
      'adulto_id','ad000000-0000-0000-0000-000000000001','hora_celular', now(),'resultado','entregado'));
    RAISE EXCEPTION 'FALLA: entregó a una persona restringida';
  EXCEPTION WHEN raise_exception THEN
    IF SQLERRM LIKE 'FALLA%' THEN RAISE; END IF;
  END;
  -- Y la persona restringida no está en el padrón sin señal.
  IF EXISTS (SELECT 1 FROM direccion_padron_recojo('a0000000-0000-0000-0000-000000000001') WHERE adulto_id = 'ad000000-0000-0000-0000-000000000001')
    THEN RAISE EXCEPTION 'FALLA: restringida en el padrón'; END IF;
END $$;
-- La mamá no ve las restricciones (sólo el director).
SET prueba.uid = 'fa000000-0000-0000-0000-000000000001';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_restricciones_recojo) <> 0 THEN RAISE EXCEPTION 'FALLA: la familia ve restricciones'; END IF;
END $$;
RESET ROLE;
SELECT 'direccion-recojo: todo bien' AS resultado;
