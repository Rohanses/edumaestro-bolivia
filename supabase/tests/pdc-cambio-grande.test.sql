-- Prueba local del trigger de 2026-11-04-pdc-cambio-grande.sql.
-- Se corre en un Postgres vacío (no en producción):
--   psql -v ON_ERROR_STOP=1 -f supabase/tests/pdc-cambio-grande.test.sql
--   (antes: este archivo hasta «-- casos», luego la migración, luego el resto)
-- El orden lo arma scripts/probar-sql-cambio-grande.sh.
-- Un esquema mínimo imita lo de Supabase: auth.uid() lee un ajuste.
\set ON_ERROR_STOP 1
CREATE SCHEMA IF NOT EXISTS auth;
CREATE OR REPLACE FUNCTION auth.uid() RETURNS uuid LANGUAGE sql STABLE AS
  $$ SELECT nullif(current_setting('prueba.uid', true), '')::uuid $$;
CREATE TABLE public.users (id uuid PRIMARY KEY, rol text DEFAULT 'docente');
CREATE OR REPLACE FUNCTION public.is_admin() RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM public.users WHERE id = auth.uid() AND rol = 'admin') $$;
CREATE TABLE public.pdcs (
  id serial PRIMARY KEY, user_id uuid, nivel text, area text, grado text, trimestre smallint,
  num_pdc smallint, maestro text, unidad_educativa text, objetivo_aprendizaje text,
  semanas jsonb, pdc_areas jsonb, adaptaciones jsonb, formato_salida jsonb, docx_url text
);

-- casos
INSERT INTO users VALUES ('11111111-1111-1111-1111-111111111111','docente'),('22222222-2222-2222-2222-222222222222','admin');
INSERT INTO pdcs (user_id,nivel,area,grado,trimestre,num_pdc,maestro,unidad_educativa,semanas,pdc_areas) VALUES
('11111111-1111-1111-1111-111111111111','Primaria','Matemática','3° A',3,1,'Ana Quispe','U.E. San José',
 '[{"contenido":"Números hasta el 1000"},{"contenido":"Suma con llevadas"},{"contenido":"Resta"},{"contenido":"Problemas de la feria"}]',
 '[{"area":"Matemática","temas":[{"titulo":"Números hasta el 1000"}]},{"area":"Ciencias Naturales"}]');
SET prueba.uid = '11111111-1111-1111-1111-111111111111';
-- probar(caso, sql, ¿debe frenar?): corre el UPDATE, lo deshace y falla la
-- prueba si el trigger no hizo lo esperado.
CREATE OR REPLACE FUNCTION probar(caso text, sql text, frena boolean) RETURNS void LANGUAGE plpgsql AS $$
DECLARE frenado boolean := false;
BEGIN
  BEGIN
    EXECUTE sql;
    RAISE EXCEPTION 'deshacer';
  EXCEPTION WHEN OTHERS THEN
    frenado := SQLERRM = 'pdc_es_otro';
    IF NOT frenado AND SQLERRM <> 'deshacer' THEN RAISE; END IF;
  END;
  IF frenado <> frena THEN
    RAISE EXCEPTION 'FALLA «%»: se esperaba %', caso, CASE WHEN frena THEN 'que frene' ELSE 'que pase' END;
  END IF;
  RAISE NOTICE 'ok: %', caso;
END $$;
SELECT probar('corregir objetivo', $q$UPDATE pdcs SET objetivo_aprendizaje='nuevo' WHERE id=1$q$, false);
SELECT probar('cambiar 1 contenido', $q$UPDATE pdcs SET semanas='[{"contenido":"Números hasta el 1000"},{"contenido":"Suma con llevadas"},{"contenido":"Multiplicación"},{"contenido":"Problemas de la feria"}]' WHERE id=1$q$, false);
SELECT probar('cambiar 3 de 4 contenidos (app cobra, base deja)', $q$UPDATE pdcs SET semanas='[{"contenido":"Fracciones"},{"contenido":"Decimales"},{"contenido":"Geometría"},{"contenido":"Problemas de la feria"}]', pdc_areas='[{"area":"Matemática"},{"area":"Ciencias Naturales"}]' WHERE id=1$q$, false);
SELECT probar('cambiar todos los contenidos', $q$UPDATE pdcs SET semanas='[{"contenido":"Fracciones"},{"contenido":"Decimales"},{"contenido":"Geometría"},{"contenido":"Medidas"}]', pdc_areas='[{"area":"Matemática"},{"area":"Ciencias Naturales"}]' WHERE id=1$q$, true);
SELECT probar('otro maestro', $q$UPDATE pdcs SET maestro='Luis Mamani' WHERE id=1$q$, true);
SELECT probar('maestro escrito distinto', $q$UPDATE pdcs SET maestro='ana  quispe', unidad_educativa='Unidad Educativa San Jose' WHERE id=1$q$, false);
SELECT probar('otra unidad educativa', $q$UPDATE pdcs SET unidad_educativa='Simón Bolívar' WHERE id=1$q$, true);
SELECT probar('corregir paralelo (cuaderno)', $q$UPDATE pdcs SET grado='3° A, B y C' WHERE id=1$q$, false);
SELECT probar('otro año', $q$UPDATE pdcs SET grado='4° A' WHERE id=1$q$, true);
SELECT probar('otro N° de PDC', $q$UPDATE pdcs SET num_pdc=2 WHERE id=1$q$, true);
SELECT probar('otro trimestre', $q$UPDATE pdcs SET trimestre=2 WHERE id=1$q$, true);
SELECT probar('quitar una materia', $q$UPDATE pdcs SET pdc_areas='[{"area":"Matemática","temas":[{"titulo":"Números hasta el 1000"}]}]' WHERE id=1$q$, false);
SELECT probar('agregar una materia', $q$UPDATE pdcs SET pdc_areas='[{"area":"Matemática"},{"area":"Ciencias Naturales"},{"area":"Música"}]' WHERE id=1$q$, true);
SELECT probar('formato y Word', $q$UPDATE pdcs SET formato_salida='{"o":"h"}', docx_url='x' WHERE id=1$q$, false);
SELECT probar('adaptaciones (cuaderno)', $q$UPDATE pdcs SET adaptaciones='{"general":"x"}' WHERE id=1$q$, false);
SET prueba.uid = '22222222-2222-2222-2222-222222222222';
SELECT probar('admin cambia todo', $q$UPDATE pdcs SET maestro='Otro', num_pdc=3 WHERE id=1$q$, false);
RESET prueba.uid;
SELECT probar('servicio cambia todo', $q$UPDATE pdcs SET maestro='Otro', num_pdc=3 WHERE id=1$q$, false);
SET prueba.uid = '11111111-1111-1111-1111-111111111111';
INSERT INTO pdcs (user_id,nivel,area,grado,trimestre,num_pdc,maestro,pdc_areas,semanas) VALUES
('11111111-1111-1111-1111-111111111111','Multigrado','Matemática','1°, 2°',1,1,'',
 '{"multigrado":{"areas":[{"area":"Matemática"},{"area":"Lenguaje"}],"porColumna":{"x":{"area":"Otra"}}}}', null);
INSERT INTO pdcs (user_id,nivel,area,grado,trimestre,num_pdc,pdc_areas,semanas) VALUES
('11111111-1111-1111-1111-111111111111','Primaria','Música','2°',1,1,'[{"area":"Música"},{"objetivo":"sin area"}]','[{"periodos":2},{"contenido":"Ritmo"}]');
SELECT probar('claves que faltan (área sin area, semana sin contenido)', $q$UPDATE pdcs SET objetivo_aprendizaje='x' WHERE id=3$q$, false);
SELECT probar('multigrado: llenar maestro vacío', $q$UPDATE pdcs SET maestro='Ana' WHERE id=2$q$, false);
SELECT probar('multigrado: agregar materia', $q$UPDATE pdcs SET pdc_areas='{"multigrado":{"areas":[{"area":"Matemática"},{"area":"Lenguaje"},{"area":"Música"}]}}' WHERE id=2$q$, true);
