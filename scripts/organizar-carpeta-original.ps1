$base = Join-Path (Split-Path -Parent $PSScriptRoot) '_material-fuente\fuentes-oficiales-sep'

if (-not (Test-Path -LiteralPath $base)) {
  Write-Output "NO EXISTE: $base"
  return
}

# Crear estructura A/B/C/D dentro de la misma carpeta
$carpetas = @(
  '00-prioridad-a\normativa',
  '00-prioridad-a\curriculo-base',
  '00-prioridad-a\plantillas-pdc-oficiales',
  '01-prioridad-b\programas-inicial',
  '01-prioridad-b\programas-primaria',
  '01-prioridad-b\programas-secundaria',
  '02-prioridad-c\talleres-capacitacion',
  '02-prioridad-c\ejemplos',
  '03-cuadernos-pedagogicos-ejemplos'
)
foreach ($c in $carpetas) {
  New-Item -ItemType Directory -Force -Path (Join-Path $base $c) | Out-Null
}

# Mapeo: patron de nombre -> destino-relativo + nombre limpio
$pares = @(
  @{ Patron = '*RM_0001*EDUCAC*REGULAR*.pdf';                  Destino = '00-prioridad-a\normativa\rm-0001-educacion-regular.pdf' },
  @{ Patron = 'Curr*Base*SEP*.pdf';                            Destino = '00-prioridad-a\curriculo-base\curriculo-base-sep-2023.pdf' },
  @{ Patron = 'Lineamientos*Curriculares*SEP*.pdf';            Destino = '00-prioridad-a\curriculo-base\lineamientos-curriculares-sep-2023.pdf' },
  @{ Patron = 'PDC_SECUNDARIA_GUIA.pdf';                       Destino = '00-prioridad-a\plantillas-pdc-oficiales\guia-pdc-secundaria.pdf' },
  @{ Patron = 'PLANTILLA_PDC_INICIAL.docx';                    Destino = '00-prioridad-a\plantillas-pdc-oficiales\plantilla-pdc-inicial.docx' },
  @{ Patron = 'Plantilla PDC_Primaria.docx';                   Destino = '00-prioridad-a\plantillas-pdc-oficiales\plantilla-pdc-primaria.docx' },
  @{ Patron = 'Plantilla PDC_Secundaria_2026.docx';            Destino = '00-prioridad-a\plantillas-pdc-oficiales\plantilla-pdc-secundaria-2026.docx' },
  @{ Patron = 'Plantilla Multigrado 2026.docx';                Destino = '00-prioridad-a\plantillas-pdc-oficiales\plantilla-multigrado-2026.docx' },
  @{ Patron = 'Planes*programas*Nivel*Inicial*.pdf';           Destino = '01-prioridad-b\programas-inicial\planes-programas-inicial-2023.pdf' },
  @{ Patron = 'Planes*programas*Nivel*Primaria*.pdf';          Destino = '01-prioridad-b\programas-primaria\planes-programas-primaria-2023.pdf' },
  @{ Patron = 'Planes*programas*Nivel*Secundaria*.pdf';        Destino = '01-prioridad-b\programas-secundaria\planes-programas-secundaria-2023.pdf' },
  @{ Patron = 'Talleres*Lineamientos*Curriculares*.pdf';       Destino = '02-prioridad-c\talleres-capacitacion\talleres-lineamientos-curriculares.pdf' },
  @{ Patron = 'Talleres*Planes*Educaci*Inicial*.pdf';          Destino = '02-prioridad-c\talleres-capacitacion\talleres-planes-inicial.pdf' },
  @{ Patron = 'Talleres*Planes*Educaci*Primaria*.pdf';         Destino = '02-prioridad-c\talleres-capacitacion\talleres-planes-primaria.pdf' },
  @{ Patron = 'plan_clase_ciencias_4primaria.docx';            Destino = '02-prioridad-c\ejemplos\ejemplo-plan-clase-ciencias-4primaria.docx' }
)

$movidos = 0
$noEncontrados = 0
$yaEnDestino = 0

foreach ($p in $pares) {
  # Buscar solo en la raiz de $base (no recursivo, para no remover los ya movidos)
  $encontrados = Get-ChildItem -LiteralPath $base -Filter $p.Patron -File -ErrorAction SilentlyContinue
  $destinoFull = Join-Path $base $p.Destino

  if ($encontrados.Count -eq 1) {
    if (Test-Path -LiteralPath $destinoFull) {
      Remove-Item -LiteralPath $destinoFull -Force
    }
    Move-Item -LiteralPath $encontrados[0].FullName -Destination $destinoFull -Force
    Write-Output ("MOVIDO -> " + $p.Destino)
    $movidos++
  } elseif ($encontrados.Count -eq 0) {
    if (Test-Path -LiteralPath $destinoFull) {
      Write-Output ("YA ESTA EN DESTINO: " + $p.Destino)
      $yaEnDestino++
    } else {
      Write-Output ("NO ENCONTRADO: " + $p.Patron)
      $noEncontrados++
    }
  } else {
    Write-Output ("AMBIGUO (" + $encontrados.Count + " coincidencias): " + $p.Patron)
  }
}

Write-Output ''
Write-Output ('Movidos: ' + $movidos + ' / Ya en destino: ' + $yaEnDestino + ' / No encontrados: ' + $noEncontrados)

# Crear README.md
$readme = @'
# Documentos oficiales del Sistema Educativo Plurinacional - Bolivia

Repositorio de documentos normativos y curriculares del Ministerio de Educacion
de Bolivia, utilizados como base para el catalogo pedagogico de **EduMaestro
Bolivia** (generador de Planes de Desarrollo Curricular y Cuaderno Pedagogico).

## Organizacion

### 00-prioridad-a/ - Documentos marco
Nucleo normativo y curricular. Define todo el catalogo.

- `normativa/` - RM N0001/2026 (Normas Generales para Gestion Educativa 2026)
- `curriculo-base/` - Curriculo Base del SEP 2023 + Lineamientos Curriculares 2023
- `plantillas-pdc-oficiales/` - Plantillas PDC oficiales: Inicial, Primaria, Secundaria 2026, Multigrado, Guia PDC Secundaria

### 01-prioridad-b/ - Programas de estudio por nivel
- `programas-inicial/` - Planes y Programas Educacion Inicial 2023
- `programas-primaria/` - Planes y Programas Educacion Primaria 2023
- `programas-secundaria/` - Planes y Programas Educacion Secundaria 2023

### 02-prioridad-c/ - Material de apoyo
- `talleres-capacitacion/` - Talleres sobre Lineamientos, Planes Inicial y Primaria
- `ejemplos/` - Ejemplo de plan de clase de Ciencias Naturales 4 Primaria

### 03-cuadernos-pedagogicos-ejemplos/ - PENDIENTE
Carpeta preparada para los ejemplos de Cuadernos Pedagogicos que se subiran proximamente.

## Periodo de vigencia

- Documentos curriculares: **2023** (vigentes para gestion 2026)
- Plantillas PDC: gestion **2026**
- RM 0001: **2026**

## Para que se usan

Estos archivos alimentan:
- El catalogo pedagogico del PDC (5 tablas en Supabase)
- El generador de plantilla Excel del Cuaderno Pedagogico por nivel
- El generador de Evaluaciones en Excel
'@

Set-Content -LiteralPath (Join-Path $base 'README.md') -Value $readme -Encoding UTF8
Write-Output ''
Write-Output 'README.md generado'
