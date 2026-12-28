#!/bin/sh
# Prueba el registro de errores en un Postgres local vacío.
# Uso: PSQL="psql -h /tmp/pg -p 5499 -U postgres" sh scripts/probar-sql-errores.sh
set -e
PSQL=${PSQL:-psql}
T=supabase/tests/registro-errores.test.sql
DB="-q -X -v ON_ERROR_STOP=1 -d prueba_errores"
$PSQL -q -X -c "DROP DATABASE IF EXISTS prueba_errores" -c "CREATE DATABASE prueba_errores"
sed '/^-- casos$/q' $T | $PSQL $DB
$PSQL $DB -f supabase/migrations/2026-12-28-registro-errores.sql
sed '1,/^-- casos$/d' $T | $PSQL $DB
