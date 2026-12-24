#!/bin/sh
# Prueba las reglas de acceso del módulo Dirección en un Postgres local vacío.
# Uso: PSQL="psql -h /ruta/socket -p 5499 -U postgres" sh scripts/probar-sql-direccion.sh
set -e
PSQL=${PSQL:-psql}
T=supabase/tests/direccion-base.test.sql
$PSQL -q -X -c "DROP DATABASE IF EXISTS prueba_direccion" -c "CREATE DATABASE prueba_direccion"
sed '/^-- casos$/q' $T | $PSQL -q -X -v ON_ERROR_STOP=1 -d prueba_direccion
$PSQL -q -X -v ON_ERROR_STOP=1 -d prueba_direccion -f supabase/migrations/2026-12-24-direccion-base.sql
sed '1,/^-- casos$/d' $T | $PSQL -q -X -v ON_ERROR_STOP=1 -d prueba_direccion
