# Genera los íconos PWA (192 y 512 px): cuadrado azul #003DA5 con escuela blanca
$dir = Join-Path $PSScriptRoot "..\public\icons"
New-Item -ItemType Directory -Force $dir | Out-Null
Add-Type -AssemblyName System.Drawing

function New-Icono([int]$tam, [string]$ruta) {
  $bmp = New-Object System.Drawing.Bitmap($tam, $tam)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'
  $azul = [System.Drawing.Color]::FromArgb(0, 61, 165)
  $g.Clear($azul)
  $blanco = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
  $u = $tam / 24.0

  # Techo (triángulo)
  $techo = [System.Drawing.PointF[]]@(
    [System.Drawing.PointF]::new([float](12 * $u), [float](4 * $u)),
    [System.Drawing.PointF]::new([float](3 * $u), [float](10 * $u)),
    [System.Drawing.PointF]::new([float](21 * $u), [float](10 * $u))
  )
  $g.FillPolygon($blanco, $techo)

  # Cuerpo del edificio
  $g.FillRectangle($blanco, [float](5 * $u), [float](10.8 * $u), [float](14 * $u), [float](9 * $u))

  # Puerta y ventanas (azul)
  $azulBrush = New-Object System.Drawing.SolidBrush($azul)
  $g.FillRectangle($azulBrush, [float](10.2 * $u), [float](13.5 * $u), [float](3.6 * $u), [float](6.3 * $u))
  $g.FillRectangle($azulBrush, [float](6.5 * $u), [float](12.2 * $u), [float](2.2 * $u), [float](2.2 * $u))
  $g.FillRectangle($azulBrush, [float](15.3 * $u), [float](12.2 * $u), [float](2.2 * $u), [float](2.2 * $u))

  $g.Dispose()
  $bmp.Save($ruta, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
}

New-Icono 512 (Join-Path $dir "pwa-512x512.png")
New-Icono 192 (Join-Path $dir "pwa-192x192.png")
Write-Output "Iconos generados en $dir"
