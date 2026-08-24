$base = Join-Path (Split-Path -Parent $PSScriptRoot) '_material-fuente\fuentes-oficiales-sep'

# Eliminar carpeta duplicada vacia si existe
$vacia = Join-Path $base '03-cuadernos-pedagogicos-ejemplos'
if (Test-Path -LiteralPath $vacia) {
  $contenido = Get-ChildItem -LiteralPath $vacia -Recurse -ErrorAction SilentlyContinue
  if (-not $contenido -or $contenido.Count -eq 0) {
    Remove-Item -LiteralPath $vacia -Recurse -Force
    Write-Output 'Eliminada carpeta vacia duplicada'
  }
}

Write-Output ''
Write-Output '=== RESUMEN POR CARPETA ==='
Get-ChildItem -LiteralPath $base -Directory | ForEach-Object {
  $archivos = Get-ChildItem -LiteralPath $_.FullName -Recurse -File -ErrorAction SilentlyContinue
  $count = ($archivos | Measure-Object).Count
  $bytes = ($archivos | Measure-Object Length -Sum).Sum
  $tamMB = [math]::Round($bytes / 1MB, 1)
  Write-Output ('  ' + $_.Name + ' -> ' + $count + ' archivos, ' + $tamMB + ' MB')
}

$todos = Get-ChildItem -LiteralPath $base -Recurse -File
$totalCount = ($todos | Measure-Object).Count
$totalMB = [math]::Round((($todos | Measure-Object Length -Sum).Sum) / 1MB, 1)
Write-Output ''
Write-Output ('TOTAL: ' + $totalCount + ' archivos | ' + $totalMB + ' MB')

Write-Output ''
Write-Output '=== SUBCARPETAS Y ARCHIVOS NIVEL 2 ==='
Get-ChildItem -LiteralPath $base -Directory | Sort-Object Name | ForEach-Object {
  Write-Output ('[' + $_.Name + ']')
  Get-ChildItem -LiteralPath $_.FullName | Sort-Object Name | ForEach-Object {
    if ($_.PSIsContainer) {
      $sub = (Get-ChildItem -LiteralPath $_.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object).Count
      Write-Output ('  [DIR] ' + $_.Name + ' (' + $sub + ' archivos)')
    } else {
      Write-Output ('  ' + $_.Name)
    }
  }
}
