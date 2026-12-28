#!/bin/sh
# Prueba las reglas de acceso de los avisos al celular en un Postgres local vacío.
# Uso: PSQL="psql -h /tmp/pg -p 5499 -U postgres" sh scripts/probar-sql-avisos.sh
set -e
PSQL=${PSQL:-psql}
T=supabase/tests/avisos-familia.test.sql
DB="-q -X -v ON_ERROR_STOP=1 -d prueba_avisos"
$PSQL -q -X -c "DROP DATABASE IF EXISTS prueba_avisos" -c "CREATE DATABASE prueba_avisos"
sed '/^-- casos$/q' $T | $PSQL $DB
# pg_net y pg_cron sólo existen en Supabase: se prueba hasta antes de la tarea.
sed '/^-- La tarea de cada hora/q' supabase/migrations/2026-12-28-avisos-familia.sql | $PSQL $DB
sed '1,/^-- casos$/d' $T | $PSQL $DB
