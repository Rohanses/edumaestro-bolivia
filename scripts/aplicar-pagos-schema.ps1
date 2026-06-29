# Aplica supabase/admin-pagos-schema.sql en el proyecto de producción vía la
# Management API de Supabase.
#
# Uso:
#   $env:SUPABASE_ACCESS_TOKEN = "<tu token de https://supabase.com/dashboard/account/tokens>"
#   pwsh scripts/aplicar-pagos-schema.ps1
#
# El token es personal (no lo subas al repo). El endpoint acepta SQL multi-sentencia,
# así que se envía el archivo completo en una sola llamada (la migración es idempotente).

$ErrorActionPreference = "Stop"
$token = $env:SUPABASE_ACCESS_TOKEN
if (-not $token) {
  Write-Error "Falta SUPABASE_ACCESS_TOKEN. Genera uno en https://supabase.com/dashboard/account/tokens"
  exit 1
}

$ref = "rxoytgfxibpdzdxgynkb"
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }

$sqlPath = Join-Path $PSScriptRoot "..\supabase\admin-pagos-schema.sql"
$sql = Get-Content -Raw -Path $sqlPath
$payload = (@{ query = $sql } | ConvertTo-Json -Compress)

Write-Output "Aplicando admin-pagos-schema.sql ..."
try {
  Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $payload | Out-Null
  Write-Output "OK: migracion aplicada."
} catch {
  Write-Output "ERR al aplicar la migracion:"
  if ($_.ErrorDetails) { Write-Output "     $($_.ErrorDetails.Message)" } else { Write-Output "     $($_.Exception.Message)" }
  exit 1
}

# Verificacion
$verif = (@{ query = "SELECT to_regclass('public.app_config') AS app_config, to_regclass('public.comprobantes_pago') AS comprobantes, (SELECT count(*) FROM information_schema.columns WHERE table_name='users' AND column_name='plan_vence') AS tiene_plan_vence;" } | ConvertTo-Json -Compress)
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $verif
Write-Output ""
Write-Output "Verificacion:"
Write-Output "  app_config:        $($r.app_config)"
Write-Output "  comprobantes_pago: $($r.comprobantes)"
Write-Output "  users.plan_vence:  $(if ($r.tiene_plan_vence -ge 1) { 'OK' } else { 'FALTA' })"
