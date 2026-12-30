-- Prueba local de 2026-12-30-docente-sus-cursos.sql (datos por colegio,
-- paso 4). Va después de colegio-sie.test.sql en
-- scripts/probar-sql-direccion.sh: la maestra M ya es docente de la UE 1,
-- donde está Ana en 3.° A. Todo inventado.
\set ON_ERROR_STOP 1
RESET ROLE;
\ir ../migrations/2026-12-30-docente-sus-cursos.sql
\ir ../migrations/2026-12-30-docente-sus-cursos.sql
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO authenticated;

-- En la UE 1: otro curso (4.° A) con Beto; un maestro N que NO es docente
-- del colegio. En la UE 2: un curso de X.
INSERT INTO users (id, nombre_completo) VALUES ('c0de0000-0000-0000-0000-00000000000b', 'Otro Prueba');
INSERT INTO direccion_cursos (id, ue_id, gestion_id, nivel, grado, paralelo) VALUES
 ('c1000000-0000-0000-0000-000000000002','a0000000-0000-0000-0000-000000000001','c0000000-0000-0000-0000-000000000001','Primaria',4,'A');
INSERT INTO direccion_estudiantes (id, ue_id, nombres, apellidos, rude) VALUES
 ('50000000-0000-0000-0000-000000000002','a0000000-0000-0000-0000-000000000001','Beto','Prueba','80000002');
INSERT INTO direccion_matriculas VALUES ('50000000-0000-0000-0000-000000000002','c1000000-0000-0000-0000-000000000002','a0000000-0000-0000-0000-000000000001');
INSERT INTO direccion_gestiones (id, ue_id, anio) VALUES ('c0000000-0000-0000-0000-000000000002','a0000000-0000-0000-0000-000000000002',2027);
INSERT INTO direccion_cursos (id, ue_id, gestion_id, nivel, grado, paralelo) VALUES
 ('c2000000-0000-0000-0000-000000000001','a0000000-0000-0000-0000-000000000002','c0000000-0000-0000-0000-000000000002','Primaria',3,'A');

SET ROLE authenticated;

-- Antes de asignar, la maestra no ve a nadie.
SET prueba.uid = 'c0de0000-0000-0000-0000-00000000000a';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_mis_estudiantes('a0000000-0000-0000-0000-000000000001')) <> 0 THEN RAISE EXCEPTION 'FALLA: ve sin cursos'; END IF;
  IF (SELECT count(*) FROM direccion_estudiantes) <> 0 THEN RAISE EXCEPTION 'FALLA: el docente lee la tabla de estudiantes'; END IF;
END $$;
-- Ella no se asigna sola un curso.
DO $$ BEGIN
  INSERT INTO direccion_docente_cursos (ue_id, curso_id, user_id) VALUES
   ('a0000000-0000-0000-0000-000000000001','c1000000-0000-0000-0000-000000000001','c0de0000-0000-0000-0000-00000000000a');
  RAISE EXCEPTION 'FALLA: el docente se asignó un curso';
EXCEPTION WHEN insufficient_privilege THEN NULL; END $$;

-- El director D asigna 3.° A a la maestra.
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
INSERT INTO direccion_docente_cursos (ue_id, curso_id, user_id) VALUES
 ('a0000000-0000-0000-0000-000000000001','c1000000-0000-0000-0000-000000000001','c0de0000-0000-0000-0000-00000000000a');
-- No puede asignar a quien no es docente del colegio, ni un curso de otro colegio.
DO $$ BEGIN
  INSERT INTO direccion_docente_cursos (ue_id, curso_id, user_id) VALUES
   ('a0000000-0000-0000-0000-000000000001','c1000000-0000-0000-0000-000000000002','c0de0000-0000-0000-0000-00000000000b');
  RAISE EXCEPTION 'FALLA: asignó a alguien que no es docente del colegio';
EXCEPTION WHEN insufficient_privilege THEN NULL; END $$;
DO $$ BEGIN
  INSERT INTO direccion_docente_cursos (ue_id, curso_id, user_id) VALUES
   ('a0000000-0000-0000-0000-000000000001','c2000000-0000-0000-0000-000000000001','c0de0000-0000-0000-0000-00000000000a');
  RAISE EXCEPTION 'FALLA: asignó un curso de otro colegio';
EXCEPTION WHEN insufficient_privilege THEN NULL; END $$;
-- El director X de la UE 2 no asigna en la UE 1.
SET prueba.uid = 'e0000000-0000-0000-0000-000000000002';
DO $$ BEGIN
  INSERT INTO direccion_docente_cursos (ue_id, curso_id, user_id) VALUES
   ('a0000000-0000-0000-0000-000000000001','c1000000-0000-0000-0000-000000000002','c0de0000-0000-0000-0000-00000000000a');
  RAISE EXCEPTION 'FALLA: otro director asignó cursos ajenos';
EXCEPTION WHEN insufficient_privilege THEN NULL; END $$;

-- La maestra ve a Ana (3.° A) y no a Beto (4.° A); sin RUDE.
SET prueba.uid = 'c0de0000-0000-0000-0000-00000000000a';
DO $$ BEGIN
  IF (SELECT string_agg(nombres, ',') FROM direccion_mis_estudiantes('a0000000-0000-0000-0000-000000000001')) <> 'Ana'
    THEN RAISE EXCEPTION 'FALLA: no ve sólo a los de su curso'; END IF;
  IF (SELECT count(*) FROM direccion_docente_cursos) <> 1 THEN RAISE EXCEPTION 'FALLA: no ve su asignación'; END IF;
  IF (SELECT count(*) FROM direccion_mis_estudiantes('a0000000-0000-0000-0000-000000000002')) <> 0 THEN RAISE EXCEPTION 'FALLA: ve otro colegio'; END IF;
END $$;
-- El otro maestro no ve nada.
SET prueba.uid = 'c0de0000-0000-0000-0000-00000000000b';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_mis_estudiantes('a0000000-0000-0000-0000-000000000001')) <> 0 THEN RAISE EXCEPTION 'FALLA: ve sin ser docente'; END IF;
  IF (SELECT count(*) FROM direccion_docente_cursos) <> 0 THEN RAISE EXCEPTION 'FALLA: ve asignaciones ajenas'; END IF;
END $$;

-- Si la dirección le quita el rol de docente, deja de verlos.
SET prueba.uid = 'd0000000-0000-0000-0000-000000000001';
DELETE FROM direccion_miembros WHERE user_id = 'c0de0000-0000-0000-0000-00000000000a';
SET prueba.uid = 'c0de0000-0000-0000-0000-00000000000a';
DO $$ BEGIN
  IF (SELECT count(*) FROM direccion_mis_estudiantes('a0000000-0000-0000-0000-000000000001')) <> 0 THEN RAISE EXCEPTION 'FALLA: sigue viendo sin el rol'; END IF;
END $$;
RESET ROLE;
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM direccion_auditoria WHERE tabla = 'direccion_docente_cursos' AND accion = 'INSERT')
    THEN RAISE EXCEPTION 'FALLA: la asignación no quedó en el registro'; END IF;
END $$;
SELECT 'docente-sus-cursos: todo bien' AS resultado;
