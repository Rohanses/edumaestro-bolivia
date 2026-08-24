$base = Join-Path (Split-Path -Parent $PSScriptRoot) '_material-fuente\fuentes-oficiales-sep'

# Nuevas carpetas
$nuevasCarpetas = @(
  '00-prioridad-a\pdcs-llenos-ejemplo',
  '03-cuadernos-pedagogicos\excel',
  '03-cuadernos-pedagogicos\yanapiri',
  '03-cuadernos-pedagogicos\capturas-inicial',
  '03-cuadernos-pedagogicos\capturas-primaria',
  '03-cuadernos-pedagogicos\capturas-secundaria',
  '04-evaluaciones-ejemplo\diagnosticos-inicial',
  '04-evaluaciones-ejemplo\diagnosticos-primaria',
  '04-evaluaciones-ejemplo\diagnosticos-secundaria',
  '04-evaluaciones-ejemplo\modelos-planes-informes'
)
foreach ($c in $nuevasCarpetas) {
  New-Item -ItemType Directory -Force -Path (Join-Path $base $c) | Out-Null
}

# Archivos sueltos que mover/renombrar
$pares = @(
  @{ Patron = 'REGLAMENTO_EVALUACION_EDUCACION_REGULAR.pdf';     Destino = '00-prioridad-a\normativa\reglamento-evaluacion-educacion-regular.pdf' },
  @{ Patron = 'Ejemplo PDC_PRIMARIA.pdf';                        Destino = '00-prioridad-a\pdcs-llenos-ejemplo\pdc-lleno-primaria.pdf' },
  @{ Patron = 'Ejemplo PDC_Multigrado 2026.pdf';                 Destino = '00-prioridad-a\pdcs-llenos-ejemplo\pdc-lleno-multigrado-2026.pdf' },
  @{ Patron = 'Ejemplo_PDC_INICIAL.pdf';                         Destino = '00-prioridad-a\pdcs-llenos-ejemplo\pdc-lleno-inicial.pdf' },
  @{ Patron = 'Ejemplo_PCD_1_SECUNDARIA.pdf';                    Destino = '00-prioridad-a\pdcs-llenos-ejemplo\pdc-lleno-secundaria-1.pdf' },
  @{ Patron = 'Ejemplo_PDC_2_SECUNDARIA.pdf';                    Destino = '00-prioridad-a\pdcs-llenos-ejemplo\pdc-lleno-secundaria-2.pdf' },
  @{ Patron = 'Ejemplo_PDC_3_SECUNDARIA.pdf';                    Destino = '00-prioridad-a\pdcs-llenos-ejemplo\pdc-lleno-secundaria-3.pdf' },
  @{ Patron = 'Talleres*Planes*Educaci*Secundaria*.pdf';         Destino = '02-prioridad-c\talleres-capacitacion\talleres-planes-secundaria.pdf' },
  @{ Patron = 'Talleres*Proceso*Actualizaci*.pdf';               Destino = '02-prioridad-c\talleres-capacitacion\talleres-proceso-actualizacion-curricular.pdf' },
  @{ Patron = 'C. PEDAG*CEA GM*.xlsx';                           Destino = '03-cuadernos-pedagogicos\excel\cuaderno-pedagogico-cea-gm-2025.xlsx' },
  @{ Patron = 'C. PEDAG*CEA MOI 2024.xlsx';                      Destino = '03-cuadernos-pedagogicos\excel\cuaderno-pedagogico-cea-moi-2024.xlsx' },
  @{ Patron = 'C. PEDAG*CEA MOI 2025.xlsx';                      Destino = '03-cuadernos-pedagogicos\excel\cuaderno-pedagogico-cea-moi-2025.xlsx' },
  @{ Patron = 'cuaderno pedagogico yanapiri.cpy';                Destino = '03-cuadernos-pedagogicos\yanapiri\cuaderno-yanapiri.cpy' },
  @{ Patron = 'CUADERNO2025.cpy';                                Destino = '03-cuadernos-pedagogicos\yanapiri\cuaderno-2025.cpy' }
)

$movidos = 0
foreach ($p in $pares) {
  $encontrados = Get-ChildItem -LiteralPath $base -Filter $p.Patron -File -ErrorAction SilentlyContinue
  if ($encontrados.Count -ge 1) {
    Move-Item -LiteralPath $encontrados[0].FullName -Destination (Join-Path $base $p.Destino) -Force
    Write-Output ("OK : " + $p.Destino)
    $movidos++
  } else {
    Write-Output ("NO ENCONTRADO: " + $p.Patron)
  }
}

# Mover las 3 carpetas de capturas (renombrandolas)
$mapeoCarpetas = @{
  'ej. cuaderno pedagogico inicial'    = '03-cuadernos-pedagogicos\capturas-inicial'
  'ej. cuaderno pedagogico primaria'   = '03-cuadernos-pedagogicos\capturas-primaria'
  'ej. cuaderno pedagogico secundaria' = '03-cuadernos-pedagogicos\capturas-secundaria'
}
foreach ($par in $mapeoCarpetas.GetEnumerator()) {
  $origen = Join-Path $base $par.Key
  $destino = Join-Path $base $par.Value
  if (Test-Path -LiteralPath $origen) {
    # Mover contenido (las PNGs) y eliminar carpeta vacia
    Get-ChildItem -LiteralPath $origen -File | ForEach-Object {
      Move-Item -LiteralPath $_.FullName -Destination $destino -Force
    }
    Remove-Item -LiteralPath $origen -Recurse -Force
    Write-Output ("Carpeta movida: " + $par.Value)
  }
}

# Carpeta "ejemplo de evaluaciones" → 04-evaluaciones-ejemplo (limpiar nombres profundos minimo)
$srcEval = Join-Path $base 'ejemplo de evaluaciones'
if (Test-Path -LiteralPath $srcEval) {
  $dstEval = Join-Path $base '04-evaluaciones-ejemplo'
  # Mover contenido directamente sin tocar subcarpetas internas
  Get-ChildItem -LiteralPath $srcEval | ForEach-Object {
    $destName = $_.Name
    # Limpiar prefijos largos tipo "Para INICIAL-20260611T134427Z-3-001"
    if ($destName -match 'Para INICIAL') { $destName = 'diagnosticos-inicial' }
    elseif ($destName -match 'Para PRIMARIA') { $destName = 'diagnosticos-primaria' }
    elseif ($destName -match 'Para SECUNDARIA') { $destName = 'diagnosticos-secundaria' }
    elseif ($destName -match 'Modelos de planes') { $destName = 'modelos-planes-informes' }
    elseif ($destName -match 'Evaluaci.n Diagn.stica 2026') { $destName = 'evaluacion-diagnostica-2026-presentacion.pdf' }
    $destPath = Join-Path $dstEval $destName

    if ($_.PSIsContainer) {
      # Si la carpeta destino ya existe (porque la creamos arriba), copiamos su contenido
      if (Test-Path -LiteralPath $destPath) {
        Get-ChildItem -LiteralPath $_.FullName | ForEach-Object {
          Move-Item -LiteralPath $_.FullName -Destination $destPath -Force
        }
        Remove-Item -LiteralPath $_.FullName -Recurse -Force
      } else {
        Move-Item -LiteralPath $_.FullName -Destination $destPath -Force
      }
    } else {
      Move-Item -LiteralPath $_.FullName -Destination $destPath -Force
    }
  }
  Remove-Item -LiteralPath $srcEval -Recurse -Force -ErrorAction SilentlyContinue
  Write-Output 'Carpeta de evaluaciones movida y reorganizada'
}

# Limpiar nombres con sufijos largos -20260611T... dentro de 04-evaluaciones-ejemplo
$dstEval = Join-Path $base '04-evaluaciones-ejemplo'
Get-ChildItem -LiteralPath $dstEval -Directory -Recurse | ForEach-Object {
  $nuevoNombre = $_.Name -replace '-202\d{5}T\d+Z-\d+-\d+', ''
  if ($nuevoNombre -ne $_.Name) {
    $parent = $_.Parent.FullName
    $destino = Join-Path $parent $nuevoNombre
    if (-not (Test-Path -LiteralPath $destino)) {
      Rename-Item -LiteralPath $_.FullName -NewName $nuevoNombre
    }
  }
}

Write-Output ''
Write-Output ('Total archivos sueltos movidos: ' + $movidos)
Write-Output ''
Write-Output '=== ARCHIVOS SUELTOS RESTANTES EN LA RAIZ ==='
Get-ChildItem -LiteralPath $base -File | ForEach-Object { Write-Output ('  ' + $_.Name) }
Write-Output ''
Write-Output '=== CARPETAS EN LA RAIZ ==='
Get-ChildItem -LiteralPath $base -Directory | ForEach-Object { Write-Output ('  ' + $_.Name) }
