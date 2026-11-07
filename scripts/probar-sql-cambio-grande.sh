#!/bin/sh
# Prueba el trigger «cambio grande = PDC nuevo» en un Postgres local vacío.
# Uso: PSQL="psql -h /ruta/socket -p 5499 -U postgres" sh scripts/probar-sql-cambio-grande.sh
set -e
PSQL=${PSQL:-psql}
T=supabase/tests/pdc-cambio-grande.test.sql
$PSQL -q -X -c "DROP DATABASE IF EXISTS prueba_cambio_grande" -c "CREATE DATABASE prueba_cambio_grande"
sed '/^-- casos$/q' $T | $PSQL -q -X -v ON_ERROR_STOP=1 -d prueba_cambio_grande
$PSQL -q -X -v ON_ERROR_STOP=1 -d prueba_cambio_grande -f supabase/migrations/2026-11-04-pdc-cambio-grande.sql
sed '1,/^-- casos$/d' $T | $PSQL -q -X -v ON_ERROR_STOP=1 -d prueba_cambio_grande
