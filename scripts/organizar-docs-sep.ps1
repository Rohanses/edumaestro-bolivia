# La carpeta plana original ya no existe; pásala con -src si aún la tienes en algún respaldo.
param([string]$src = (Join-Path (Split-Path -Parent $PSScriptRoot) '_material-fuente'))
$dst = Join-Path (Split-Path -Parent $PSScriptRoot) '_material-fuente\sep-bolivia-docs'

New-Item -ItemType Directory -Force -Path $dst | Out-Null
$carpetas = @(
  '00-prioridad-a\normativa',
  '00-prioridad-a\curriculo-base',
  '00-prioridad-a\plantillas-pdc-oficiales',
  '01-prioridad-b\programas-inicial',
  '01-prioridad-b\programas-primaria',
  '01-prioridad-b\programas-secundaria',
  '02-prioridad-c\talleres-capacitacion',
  '02-prioridad-c\ejemplos'
)
foreach ($c in $carpetas) {
  New-Item -ItemType Directory -Force -Path (Join-Path $dst $c) | Out-Null
}

# Tabla de mapeo: cada fila = origen, destino-relativo
$pares = @(
  @('1_RM_0001_EDUCACIN_REGULAR.pdf',                                          '00-prioridad-a\normativa\rm-0001-educacion-regular.pdf'),
  @('Currículo Base del SEP [2023].pdf',                                       '00-prioridad-a\curriculo-base\curriculo-base-sep-2023.pdf'),
  @('Lineamientos Curriculares del SEP [2023].pdf',                            '00-prioridad-a\curriculo-base\lineamientos-curriculares-sep-2023.pdf'),
  @('PDC_SECUNDARIA_GUIA.pdf',                                                 '00-prioridad-a\plantillas-pdc-oficiales\guia-pdc-secundaria.pdf'),
  @('PLANTILLA_PDC_INICIAL.docx',                                              '00-prioridad-a\plantillas-pdc-oficiales\plantilla-pdc-inicial.docx'),
  @('Plantilla PDC_Primaria.docx',                                             '00-prioridad-a\plantillas-pdc-oficiales\plantilla-pdc-primaria.docx'),
  @('Plantilla PDC_Secundaria_2026.docx',                                      '00-prioridad-a\plantillas-pdc-oficiales\plantilla-pdc-secundaria-2026.docx'),
  @('Plantilla Multigrado 2026.docx',                                          '00-prioridad-a\plantillas-pdc-oficiales\plantilla-multigrado-2026.docx'),
  @('Planes y programas - Nivel Inicial [2023].pdf',                           '01-prioridad-b\programas-inicial\planes-programas-inicial-2023.pdf'),
  @('Planes y programas - Nivel Primaria [2023].pdf',                          '01-prioridad-b\programas-primaria\planes-programas-primaria-2023.pdf'),
  @('Planes y programas - Nivel Secundaria [2023].pdf',                        '01-prioridad-b\programas-secundaria\planes-programas-secundaria-2023.pdf'),
  @('Talleres_de_Capacitación_Lineamientos_Curriculares_del_Susbsistema.pdf',  '02-prioridad-c\talleres-capacitacion\talleres-lineamientos-curriculares.pdf'),
  @('Talleres_de_Capacitación_Planes_y_Programas_de_Educación_Inicial.pdf',    '02-prioridad-c\talleres-capacitacion\talleres-planes-inicial.pdf'),
  @('Talleres_de_Capacitación_Planes_y_Programas_de_Educación_Primaria.pdf',   '02-prioridad-c\talleres-capacitacion\talleres-planes-primaria.pdf'),
  @('plan_clase_ciencias_4primaria.docx',                                      '02-prioridad-c\ejemplos\ejemplo-plan-clase-ciencias-4primaria.docx')
)

$copiados = 0
$faltantes = @()
foreach ($p in $pares) {
  $origen = Join-Path $src $p[0]
  $destino = Join-Path $dst $p[1]
  if (Test-Path -LiteralPath $origen) {
    Copy-Item -LiteralPath $origen -Destination $destino -Force
    Write-Output ("OK : " + $p[1])
    $copiados++
  } else {
    Write-Output ("NO ENCONTRADO: " + $p[0])
    $faltantes += $p[0]
  }
}

Write-Output ""
Write-Output ("Copiados: " + $copiados)
Write-Output ("Faltantes: " + $faltantes.Count)
