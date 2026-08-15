<#
.SYNOPSIS
  Aplica la limpieza de recursos del PDC (quitar los textos del Ministerio de
  los PDC ya guardados) pidiendo el token de forma segura.

.DESCRIPTION
  Hace, en orden: verificación previa → respaldo → confirmación → migración →
  verificación final. Se detiene ante el primer error.

  El token NUNCA se escribe: se pide oculto con Read-Host -AsSecureString, así
  que no queda en el historial de PowerShell (a diferencia de escribir
  $env:SUPABASE_ACCESS_TOKEN = "sbp_..."), no se guarda en disco y no se
  imprime en pantalla. Se descifra sólo en memoria, justo al firmar cada
  llamada, y se libera al terminar.

  Token personal: https://supabase.com/dashboard/account/tokens
  REVÓCALO en cuanto termines.

.PARAMETER SoloVerificar
  No modifica nada: sólo informa cuántos PDC traen textos del Ministerio.

.EXAMPLE
  .\scripts\aplicar-limpieza-recursos.ps1 -SoloVerificar
  .\scripts\aplicar-limpieza-recursos.ps1
#>

[CmdletBinding()]
param(
  [switch]$SoloVerificar,
  [string]$Ref = 'rxoytgfxibpdzdxgynkb',
  # Token ya pedido por quien invoca (lo usa aplicar-todo-supabase.ps1 para
  # preguntarlo una sola vez). Si no viene, se pide acá.
  [System.Security.SecureString]$Token
)

$ErrorActionPreference = 'Stop'
# Windows PowerShell 5.1 puede negociar TLS viejo; la API exige 1.2.
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# El script vive en <repo>\scripts, así que la raíz es su carpeta padre. Si se
# lo ejecuta desde otro lado, se cae a la carpeta actual para que el Test-Path
# de abajo dé un mensaje entendible en vez de un error de Split-Path.
$raiz = if ($PSScriptRoot) { Split-Path -Parent $PSScriptRoot } else { '' }
if ([string]::IsNullOrWhiteSpace($raiz)) { $raiz = (Get-Location).Path }
$fRespaldo = Join-Path $raiz 'supabase\migrations\2026-08-15-respaldo-pdcs-semanas.sql'
$fMigracion = Join-Path $raiz 'supabase\migrations\2026-08-15-recursos-sin-textos-ministerio.sql'

$faltan = @($fRespaldo, $fMigracion) | Where-Object { -not (Test-Path $_) }
if ($faltan) {
  Write-Host "`n✖ No encuentro estos archivos:" -ForegroundColor Red
  $faltan | ForEach-Object { Write-Host "    $_" -ForegroundColor Red }
  Write-Host '  Los trae la rama del cambio. Desde la carpeta del proyecto:' -ForegroundColor Yellow
  Write-Host '    git fetch origin claude/retomemos-ll5ljv' -ForegroundColor Yellow
  Write-Host '    git checkout claude/retomemos-ll5ljv' -ForegroundColor Yellow
  exit 1
}

# ── Token, pedido oculto ────────────────────────────────────────────
if ($Token) {
  $tokenSeguro = $Token
  $tokenPropio = $false   # lo maneja quien lo pidió; no lo liberamos nosotros
} else {
  Write-Host ''
  Write-Host 'Token de acceso de Supabase (no se mostrará al escribirlo).' -ForegroundColor Cyan
  Write-Host 'Sacalo de https://supabase.com/dashboard/account/tokens y revócalo al terminar.' -ForegroundColor DarkGray
  $tokenSeguro = Read-Host -Prompt 'SUPABASE_ACCESS_TOKEN' -AsSecureString
  $tokenPropio = $true
}
if (-not $tokenSeguro -or $tokenSeguro.Length -eq 0) { throw 'No ingresaste ningún token.' }

# Descifra el SecureString sólo el instante que dura la llamada y libera el
# buffer nativo enseguida, para no dejar el token suelto en memoria.
function Invoke-SqlSupabase {
  param([Parameter(Mandatory)][string]$Sql)

  $ptr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($tokenSeguro)
  try {
    $token = [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr)
    $headers = @{
      Authorization  = "Bearer $token"
      'Content-Type' = 'application/json; charset=utf-8'
    }
    $uri = "https://api.supabase.com/v1/projects/$Ref/database/query"
    $cuerpo = [System.Text.Encoding]::UTF8.GetBytes(
      ([PSCustomObject]@{ query = $Sql } | ConvertTo-Json -Compress -Depth 3)
    )
    return Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $cuerpo
  } finally {
    [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr)
    Remove-Variable token, headers -ErrorAction SilentlyContinue
  }
}

function Invoke-ArchivoSql {
  param([Parameter(Mandatory)][string]$Ruta)
  # ReadAllText con UTF8 explícito: el SQL lleva acentos y rayas «—».
  Invoke-SqlSupabase -Sql ([System.IO.File]::ReadAllText($Ruta, [System.Text.Encoding]::UTF8))
}

$SQL_CONTEO = @'
SELECT
  (SELECT count(*) FROM public.pdcs) AS total,
  (SELECT count(*) FROM public.pdcs
    WHERE semanas::text ~ '\(Ministerio de Educaci[oó]n\)') AS con_textos,
  (SELECT count(*) FROM public.pdcs, jsonb_array_elements(semanas) s
    WHERE s->>'recursos' ~ '\s+—\s+[^—]*\(\d{4}\)') AS con_citas
'@

try {
  # ── 1. Verificación previa ────────────────────────────────────────
  Write-Host "`n[1/4] Estado actual..." -ForegroundColor Cyan
  $antes = Invoke-SqlSupabase -Sql $SQL_CONTEO | Select-Object -First 1
  Write-Host ("      PDC en total ................... {0}" -f $antes.total)
  Write-Host ("      con textos del Ministerio ...... {0}" -f $antes.con_textos)
  Write-Host ("      con citas «— Autor (año)» ...... {0}" -f $antes.con_citas)

  if ($antes.con_textos -eq 0 -and $antes.con_citas -eq 0) {
    Write-Host "`n✔ No hay nada que limpiar." -ForegroundColor Green
    return
  }
  if ($SoloVerificar) {
    Write-Host "`n(-SoloVerificar: no se modificó nada.)" -ForegroundColor Yellow
    return
  }

  # ── 2. Respaldo ───────────────────────────────────────────────────
  Write-Host "`n[2/4] Respaldando pdcs.semanas..." -ForegroundColor Cyan
  Invoke-ArchivoSql -Ruta $fRespaldo | Out-Null
  Write-Host '      Copia en public.pdcs_respaldo_2026_08_15 ✔' -ForegroundColor Green

  # ── 3. Confirmación ───────────────────────────────────────────────
  Write-Host "`n[3/4] Se van a modificar PDC de docentes reales." -ForegroundColor Yellow
  if ((Read-Host 'Escribí SI para continuar') -cne 'SI') {
    Write-Host 'Cancelado. El respaldo queda hecho; no se modificó ningún PDC.' -ForegroundColor Yellow
    return
  }

  # ── 4. Migración y verificación ───────────────────────────────────
  Write-Host "`n[4/4] Aplicando la limpieza..." -ForegroundColor Cyan
  Invoke-ArchivoSql -Ruta $fMigracion | Out-Null

  $despues = Invoke-SqlSupabase -Sql $SQL_CONTEO | Select-Object -First 1
  Write-Host ("      con textos del Ministerio ...... {0}" -f $despues.con_textos)
  Write-Host ("      con citas «— Autor (año)» ...... {0}" -f $despues.con_citas)

  if ($despues.con_textos -eq 0 -and $despues.con_citas -eq 0) {
    Write-Host "`n✔ Limpieza aplicada y verificada." -ForegroundColor Green
    Write-Host '  Para deshacer:' -ForegroundColor DarkGray
    Write-Host '    UPDATE public.pdcs p SET semanas = r.semanas' -ForegroundColor DarkGray
    Write-Host '      FROM public.pdcs_respaldo_2026_08_15 r WHERE p.id = r.id;' -ForegroundColor DarkGray
    Write-Host '  Cuando estés conforme: DROP TABLE public.pdcs_respaldo_2026_08_15;' -ForegroundColor DarkGray
  } else {
    Write-Warning 'Quedaron filas sin limpiar. Revisá antes de borrar el respaldo.'
  }
} catch {
  Write-Host "`n✖ Falló: $($_.Exception.Message)" -ForegroundColor Red
  # La API devuelve el detalle del error en el cuerpo, no en el mensaje.
  if ($_.ErrorDetails) { Write-Host $_.ErrorDetails.Message -ForegroundColor Red }
  Write-Host 'No se completó. Si ya se hizo el respaldo, los datos siguen intactos.' -ForegroundColor Yellow
  exit 1
} finally {
  if ($tokenPropio) {
    if ($tokenSeguro) { $tokenSeguro.Dispose() }
    Write-Host "`nRecordá revocar el token: https://supabase.com/dashboard/account/tokens" -ForegroundColor DarkGray
  }
  Remove-Variable tokenSeguro -ErrorAction SilentlyContinue
}
