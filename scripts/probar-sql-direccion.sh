#!/bin/sh
# Prueba las reglas de acceso del módulo Dirección en un Postgres local vacío.
# Uso: PSQL="psql -h /ruta/socket -p 5499 -U postgres" sh scripts/probar-sql-direccion.sh
set -e
PSQL=${PSQL:-psql}
T=supabase/tests/direccion-base.test.sql
DB="-q -X -v ON_ERROR_STOP=1 -d prueba_direccion"
$PSQL -q -X -c "DROP DATABASE IF EXISTS prueba_direccion" -c "CREATE DATABASE prueba_direccion"
sed '/^-- casos$/q' $T | $PSQL $DB
$PSQL $DB -f supabase/migrations/2026-12-24-direccion-base.sql
[ -f supabase/migrations/2026-12-24-direccion-licencias-conducta.sql ] &&
  $PSQL $DB -f supabase/migrations/2026-12-24-direccion-licencias-conducta.sql
[ -f supabase/migrations/2026-12-24-direccion-recojo.sql ] &&
  $PSQL $DB -f supabase/migrations/2026-12-24-direccion-recojo.sql
sed '1,/^-- casos$/d' $T | $PSQL $DB
[ -f supabase/tests/direccion-licencias-conducta.test.sql ] &&
  $PSQL $DB -f supabase/tests/direccion-licencias-conducta.test.sql
[ -f supabase/tests/direccion-recojo.test.sql ] &&
  $PSQL $DB -f supabase/tests/direccion-recojo.test.sql
# Datos por colegio, paso 3 (30-12-2026): la prueba aplica su migración.
[ -f supabase/tests/colegio-sie.test.sql ] &&
  $PSQL $DB -f supabase/tests/colegio-sie.test.sql
# Paso 4: el docente ve sólo sus cursos (sobre los datos del paso 3).
[ -f supabase/tests/docente-sus-cursos.test.sql ] &&
  $PSQL $DB -f supabase/tests/docente-sus-cursos.test.sql
true
