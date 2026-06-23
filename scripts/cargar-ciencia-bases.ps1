$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Sql($desc, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  try {
    $r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($obj | ConvertTo-Json)
    Write-Output "OK : $desc"
    return $r
  } catch {
    Write-Output "ERR: $desc"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(300, $_.ErrorDetails.Message.Length))) }
    return $null
  }
}

Sql "objetivos Ciencia Tecnología y Producción" @"
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1, 1,
 'Explora atributos de objetos del entorno (color, forma, tamaño, textura) realizando conteos sencillos con elementos naturales y comparaciones de cantidades, mediante juegos y manipulación de materiales concretos, para desarrollar el pensamiento lógico-matemático y la resolución de problemas cotidianos.',
 1, ARRAY['Educación productiva','Educación científica']),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1, 1,
 'Reconoce los elementos tecnológicos de su entorno y formula preguntas a través de la observación, exploración y descripción de fenómenos naturales y objetos cotidianos, para desarrollar la curiosidad investigadora y el aprendizaje autónomo en el aula.',
 2, ARRAY['Educación productiva','Educación científica']);
"@ | Out-Null

$cri = Sql "criterios Ciencia Tecnología y Producción" @"
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
('Inicial', 'Ciencia Tecnología y Producción', 'SER',
 'Demuestra curiosidad, autonomía e iniciativa al explorar elementos del entorno y resolver pequeños problemas.',
 'actitudinal'),
('Inicial', 'Ciencia Tecnología y Producción', 'SABER',
 'Identifica atributos de objetos (color, forma, tamaño), reconoce cantidades del 1 al 10 y nombra elementos tecnológicos del entorno.',
 'conceptual'),
('Inicial', 'Ciencia Tecnología y Producción', 'HACER',
 'Realiza conteos sencillos con elementos del entorno, clasifica y seria objetos según sus atributos y formula preguntas exploratorias sobre el entorno natural.',
 'procedimental')
RETURNING id, dimension;
"@
$idCriSer = ($cri | Where-Object dimension -eq 'SER').id
$idCriSab = ($cri | Where-Object dimension -eq 'SABER').id
$idCriHac = ($cri | Where-Object dimension -eq 'HACER').id

$rec = Sql "recursos Ciencia Tecnología y Producción" @"
INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
('Ciencia Tecnología y Producción', 'Inicial', 'recurso_natural',
 'Elementos naturales del entorno',
 'Semillas (maíz, haba, frejol), piedritas pequeñas, hojas secas, ramitas, conchas. Para conteo, clasificación y seriación.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Tarjetas de números y formas',
 'Tarjetas con los números del 1 al 10 y figuras geométricas básicas (círculo, cuadrado, triángulo) para asociar con cantidades y objetos.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Bloques y vasos descartables',
 'Bloques de madera, plástico o cartón y vasos descartables para construir torres, secuencias y agrupaciones.'),
('Ciencia Tecnología y Producción', 'Inicial', 'material',
 'Lupas de papel o de plástico',
 'Lupas hechas con cartulina y papel celofán, o lupas de plástico baratas, para que los niños observen objetos pequeños como detectives.'),
('Ciencia Tecnología y Producción', 'Inicial', 'digital',
 'Imágenes y videos de elementos tecnológicos',
 'Selección de imágenes o videos cortos mostrando dispositivos del entorno: celular, computadora, refrigerador, foco, ventilador, bicicleta, auto.')
RETURNING id, titulo;
"@
$idRecNat = ($rec | Where-Object titulo -eq 'Elementos naturales del entorno').id
$idRecNum = ($rec | Where-Object titulo -eq 'Tarjetas de números y formas').id
$idRecBlo = ($rec | Where-Object titulo -eq 'Bloques y vasos descartables').id
$idRecLup = ($rec | Where-Object titulo -eq 'Lupas de papel o de plástico').id
$idRecDig = ($rec | Where-Object titulo -eq 'Imágenes y videos de elementos tecnológicos').id

$cont = Sql "contenidos Ciencia Tecnología y Producción" @"
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1,
 'Atributos de objetos del entorno',
 'Comparaciones entre elementos que varían en atributos: color, forma, tamaño, textura, longitud, volumen, temperatura y peso. Semejanzas y diferencias. Clasificación y seriación.',
 1, 4, 'Educación productiva'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1,
 'Conteo y cantidad con elementos del entorno',
 'Conteo con elementos naturales. Relación cantidad-numeral. Resolución de problemas simples del día a día.',
 2, 4, 'Educación científica'),
('Inicial', 'Ciencia Tecnología y Producción', '1°', 1,
 'Exploración del entorno tecnológico y natural',
 'Reconocimiento de elementos tecnológicos del entorno y su uso. Observación, exploración y descripción. Expresiones temporales.',
 3, 4, 'Educación productiva')
RETURNING id, titulo;
"@
$idCont1 = ($cont | Where-Object { $_.titulo -like 'Atributos*' }).id
$idCont2 = ($cont | Where-Object { $_.titulo -like 'Conteo*' }).id
$idCont3 = ($cont | Where-Object { $_.titulo -like 'Exploración*' }).id

$ids = @{
  cont1 = $idCont1; cont2 = $idCont2; cont3 = $idCont3
  criSer = $idCriSer; criSab = $idCriSab; criHac = $idCriHac
  recNat = $idRecNat; recNum = $idRecNum; recBlo = $idRecBlo; recLup = $idRecLup; recDig = $idRecDig
}
$ids | ConvertTo-Json | Set-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-ciencia.json"
Write-Output 'IDs Ciencia guardados'
