<#
.SYNOPSIS
  Un solo comando: pide el token UNA vez y deja Supabase al día.

.DESCRIPTION
  Corre en orden:
    1. cargar-seeds-lengua-originaria.ps1  — catálogo de Lengua Originaria (1° y 2°)
    2. aplicar-limpieza-recursos.ps1       — saca los textos del Ministerio de
                                             los PDC ya guardados

  Son independientes entre sí; van juntos sólo para no pedir el token dos veces.

  El token se pide con Read-Host -AsSecureString: no se muestra al escribirlo,
  no queda en el historial de PowerShell, no se guarda en disco y nunca sale de
  tu máquina. Se pasa a los dos scripts como SecureString y se libera al final.

  REVOCALO al terminar: https://supabase.com/dashboard/account/tokens

.PARAMETER SoloVerificar
  No modifica nada: informa qué haría cada paso.

.EXAMPLE
  .\scripts\aplicar-todo-supabase.ps1 -SoloVerificar
  .\scripts\aplicar-todo-supabase.ps1
#>

[CmdletBinding()]
param(
  [switch]$SoloVerificar,
  [string]$Ref = 'rxoytgfxibpdzdxgynkb'
)

$ErrorActionPreference = 'Stop'
$aqui = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }

$pasos = @(
  @{ nombre = 'Catálogo de Lengua Originaria'; script = 'cargar-seeds-lengua-originaria.ps1' },
  @{ nombre = 'Limpieza de recursos del PDC'; script = 'aplicar-limpieza-recursos.ps1' }
)

$faltan = $pasos | Where-Object { -not (Test-Path (Join-Path $aqui $_.script)) }
if ($faltan) {
  Write-Host "`n✖ Faltan scripts:" -ForegroundColor Red
  $faltan | ForEach-Object { Write-Host ("    {0}" -f $_.script) -ForegroundColor Red }
  Write-Host '  Actualizá el repo:  git pull origin main' -ForegroundColor Yellow
  exit 1
}

Write-Host ''
Write-Host 'Token de acceso de Supabase (no se mostrará al escribirlo).' -ForegroundColor Cyan
Write-Host 'Sacalo de https://supabase.com/dashboard/account/tokens' -ForegroundColor DarkGray
$token = Read-Host -Prompt 'SUPABASE_ACCESS_TOKEN' -AsSecureString
if (-not $token -or $token.Length -eq 0) {
  Write-Host '✖ No ingresaste ningún token.' -ForegroundColor Red
  exit 1
}

$fallos = 0
try {
  foreach ($p in $pasos) {
    Write-Host ''
    Write-Host ('══════ {0} ══════' -f $p.nombre) -ForegroundColor Magenta
    $args = @{ Token = $token; Ref = $Ref }
    if ($SoloVerificar) { $args['SoloVerificar'] = $true }
    try {
      & (Join-Path $aqui $p.script) @args
      if ($LASTEXITCODE -and $LASTEXITCODE -ne 0) { throw "terminó con código $LASTEXITCODE" }
    } catch {
      # Un paso que falla no debe impedir el otro: son independientes.
      $fallos++
      Write-Host ("✖ {0}: {1}" -f $p.nombre, $_.Exception.Message) -ForegroundColor Red
    }
  }
} finally {
  $token.Dispose()
  Remove-Variable token -ErrorAction SilentlyContinue
  Write-Host ''
  Write-Host 'Revocá el token ahora: https://supabase.com/dashboard/account/tokens' -ForegroundColor Yellow
}

if ($fallos -gt 0) {
  Write-Host ("`n{0} de {1} pasos fallaron. Revisá el detalle de arriba." -f $fallos, $pasos.Count) -ForegroundColor Red
  exit 1
}
Write-Host "`n✔ Listo." -ForegroundColor Green
