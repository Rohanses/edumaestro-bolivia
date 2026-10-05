-- Los tableros del panel de administración no abrían (revisión del 05-10-2026).
--
-- `dia + 1` con `dia` timestamptz (sale de generate_series con intervalos) no
-- existe en Postgres: «operator does not exist: timestamp with time zone +
-- integer». PostgREST convierte ese error (42883) en un 404, así que «Ventas»
-- (admin_ventas, desde el 01-09) y el tablero general (admin_tablero) terminaban
-- en error sin decir por qué. Se encontró probando cada función del panel sin el
-- control de admin, en una copia temporal.
--
-- Se toma cada función TAL COMO ESTÁ en la base y se cambia sólo esa suma: las
-- versiones vivas tienen más que los archivos de origen y no hay que pisarlas.
-- CREATE OR REPLACE conserva los permisos. Reejecutarlo no cambia nada.
DO $$
DECLARE
  f text;
  def text;
BEGIN
  FOREACH f IN ARRAY ARRAY['admin_ventas', 'admin_tablero'] LOOP
    def := pg_get_functiondef(('public.' || f || '()')::regprocedure);
    IF position('dia + 1)' IN def) > 0 THEN
      EXECUTE replace(def, 'dia + 1)', 'dia + interval ''1 day'')');
    END IF;
  END LOOP;
END $$;
