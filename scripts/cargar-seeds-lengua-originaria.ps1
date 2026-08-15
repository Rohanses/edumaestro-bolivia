<#
.SYNOPSIS
  Carga en Supabase los seeds del catálogo de Lengua Originaria
  (Primaria 1° y 2°, tres trimestres cada uno), pidiendo el token de forma
  segura.

.DESCRIPTION
  Verificación previa → carga de los 6 archivos en orden → verificación final
  contra los totales esperados.

  Cada seed trae su propia guarda anti-duplicado: si ese grado/trimestre ya
  está sembrado, aborta con RAISE en vez de duplicar el catálogo. El script
  reconoce ese caso y lo informa como «ya estaba», no como error, así que
  volver a ejecutarlo es inofensivo y sirve para retomar una carga a medias.

  Importante: la API ejecuta cada archivo por separado, no hay una transacción
  que los envuelva a los seis. Si uno falla, los anteriores YA quedaron
  cargados; por eso conviene volver a correr el script, que saltará los que ya
  estén y seguirá con los que falten.

  El token se pide con Read-Host -AsSecureString: no se muestra, no queda en el
  historial de PowerShell, no se guarda en disco. Se descifra sólo el instante
  de firmar cada llamada y se libera con ZeroFreeBSTR.
  REVOCALO al terminar: https://supabase.com/dashboard/account/tokens

.PARAMETER SoloVerificar
  No carga nada: sólo informa qué hay hoy en el catálogo de Lengua Originaria.

.EXAMPLE
  .\scripts\cargar-seeds-lengua-originaria.ps1 -SoloVerificar
  .\scripts\cargar-seeds-lengua-originaria.ps1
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
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$raiz = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }

# Orden de carga: 1° T1-T3, luego 2° T1-T3.
$archivos = @(
  '1-trim1', '1-trim2', '1-trim3',
  '2-trim1', '2-trim2', '2-trim3'
) | ForEach-Object { Join-Path $raiz "seed-lengua-originaria-primaria-$_.sql" }

$faltan = $archivos | Where-Object { -not (Test-Path $_) }
if ($faltan) {
  Write-Host "`n✖ No encuentro estos seeds:" -ForegroundColor Red
  $faltan | ForEach-Object { Write-Host "    $_" -ForegroundColor Red }
  Write-Host '  Actualizá el repo:  git pull origin main' -ForegroundColor Yellow
  exit 1
}

# Totales verificados cargando los 6 seeds en un PostgreSQL limpio.
$esperado = [ordered]@{
  objetivos  = 24
  contenidos = 24
  momentos   = 288
  criterios  = 72
  recursos   = 44
  secuencias = 72
}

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

$SQL_CONTEO = @"
SELECT
  (SELECT count(*) FROM public.cat_objetivos_aprendizaje WHERE area = 'Lengua Originaria') AS objetivos,
  (SELECT count(*) FROM public.cat_contenidos            WHERE area = 'Lengua Originaria') AS contenidos,
  (SELECT count(*) FROM public.cat_momentos_formativos   WHERE area = 'Lengua Originaria') AS momentos,
  (SELECT count(*) FROM public.cat_criterios_evaluacion  WHERE area = 'Lengua Originaria') AS criterios,
  (SELECT count(*) FROM public.cat_recursos_didacticos   WHERE area = 'Lengua Originaria') AS recursos,
  (SELECT count(*) FROM public.cat_secuencias_didacticas s
     JOIN public.cat_contenidos c ON c.id = s.contenido_id
    WHERE c.area = 'Lengua Originaria') AS secuencias
"@

function Show-Conteo {
  param($fila, [string]$titulo)
  Write-Host "      $titulo" -ForegroundColor DarkGray
  foreach ($k in $esperado.Keys) {
    $v = [int]$fila.$k
    $e = $esperado[$k]
    $marca = if ($v -eq $e) { '✔' } elseif ($v -eq 0) { '·' } else { '≠' }
    $color = if ($v -eq $e) { 'Green' } elseif ($v -eq 0) { 'DarkGray' } else { 'Yellow' }
    Write-Host ("        {0} {1,-11} {2,4} / {3}" -f $marca, $k, $v, $e) -ForegroundColor $color
  }
}

try {
  # ── 1. Estado actual ──────────────────────────────────────────────
  Write-Host "`n[1/3] Catálogo de Lengua Originaria hoy..." -ForegroundColor Cyan
  $antes = Invoke-SqlSupabase -Sql $SQL_CONTEO | Select-Object -First 1
  Show-Conteo -fila $antes -titulo 'actual / esperado tras la carga'

  if ($SoloVerificar) {
    Write-Host "`n(-SoloVerificar: no se cargó nada.)" -ForegroundColor Yellow
    return
  }
  if ([int]$antes.contenidos -ge $esperado.contenidos) {
    Write-Host "`n✔ El catálogo ya está cargado. No hay nada que hacer." -ForegroundColor Green
    return
  }

  # ── 2. Carga ──────────────────────────────────────────────────────
  Write-Host "`n[2/3] Cargando los 6 seeds..." -ForegroundColor Cyan
  $cargados = 0; $saltados = 0
  foreach ($a in $archivos) {
    $nombre = [System.IO.Path]::GetFileNameWithoutExtension($a) -replace '^seed-lengua-originaria-primaria-', ''
    # ReadAllText con UTF8 explícito: el quechua lleva acentos y apóstrofos.
    $sql = [System.IO.File]::ReadAllText($a, [System.Text.Encoding]::UTF8)
    try {
      Invoke-SqlSupabase -Sql $sql | Out-Null
      $cargados++
      Write-Host ("      ✔ {0}" -f $nombre) -ForegroundColor Green
    } catch {
      $detalle = if ($_.ErrorDetails) { $_.ErrorDetails.Message } else { $_.Exception.Message }
      # El cuerpo viene en JSON y puede traer los acentos escapados
      # («ya está cargado»), así que se parsea para comparar contra el
      # texto ya decodificado. Además se busca «no se vuelve a sembrar», que es
      # ASCII puro y sólo aparece en la guarda de estos seeds.
      $mensaje = $detalle
      try { $mensaje = ($detalle | ConvertFrom-Json).message } catch { }
      if ($mensaje -match 'no se vuelve a sembrar' -or $mensaje -match 'ya est.{0,6} cargado') {
        $saltados++
        Write-Host ("      · {0} — ya estaba, se salta" -f $nombre) -ForegroundColor DarkGray
      } else {
        Write-Host ("      ✖ {0}" -f $nombre) -ForegroundColor Red
        Write-Host "        $detalle" -ForegroundColor Red
        throw "Falló $nombre. Los seeds anteriores YA quedaron cargados; volvé a correr el script para continuar desde donde quedó."
      }
    }
  }
  Write-Host ("      {0} cargados, {1} ya estaban" -f $cargados, $saltados)

  # ── 3. Verificación ───────────────────────────────────────────────
  Write-Host "`n[3/3] Verificando..." -ForegroundColor Cyan
  $despues = Invoke-SqlSupabase -Sql $SQL_CONTEO | Select-Object -First 1
  Show-Conteo -fila $despues -titulo 'final / esperado'

  $ok = $true
  foreach ($k in $esperado.Keys) { if ([int]$despues.$k -ne $esperado[$k]) { $ok = $false } }
  if ($ok) {
    Write-Host "`n✔ Catálogo de Lengua Originaria cargado y verificado." -ForegroundColor Green
    Write-Host '  Ya aparece en la app para Primaria 1° y 2°, los tres trimestres.' -ForegroundColor DarkGray
  } else {
    Write-Warning 'Los totales no coinciden con lo esperado. Revisá antes de darlo por bueno.'
  }
} catch {
  Write-Host "`n✖ $($_.Exception.Message)" -ForegroundColor Red
  if ($_.ErrorDetails) { Write-Host $_.ErrorDetails.Message -ForegroundColor Red }
  exit 1
} finally {
  if ($tokenPropio) {
    if ($tokenSeguro) { $tokenSeguro.Dispose() }
    Write-Host "`nRecordá revocar el token: https://supabase.com/dashboard/account/tokens" -ForegroundColor DarkGray
  }
  Remove-Variable tokenSeguro -ErrorAction SilentlyContinue
}
