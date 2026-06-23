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

# Objetivos
Sql "objetivos Comunidad y Sociedad" @"
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
('Inicial', 'Comunidad y Sociedad', '1°', 1, 1,
 'Desarrolla la expresión oral, gestual y corporal mediante saludos, despedidas, frases de cortesía, canciones y rondas, comprendiendo relatos y mensajes a partir de la escucha atenta en lengua originaria o castellana, para comunicarse de manera respetuosa en distintas situaciones cotidianas.',
 1, ARRAY['Educación intracultural, intercultural y plurilingüe']),
('Inicial', 'Comunidad y Sociedad', '1°', 1, 1,
 'Manifiesta sus ideas, sentimientos y necesidades a través del lenguaje oral, las representaciones plásticas espontáneas, las canciones y las expresiones corporales, para fortalecer la creatividad y las capacidades comunicativas en el aula.',
 2, ARRAY['Educación comunitaria','Educación productiva']);
"@ | Out-Null

# Criterios
$cri = Sql "criterios Comunidad y Sociedad" @"
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
('Inicial', 'Comunidad y Sociedad', 'SER',
 'Asume actitudes de escucha atenta, respeto a los turnos para hablar y aprecio por las expresiones culturales de sus compañeros.',
 'actitudinal'),
('Inicial', 'Comunidad y Sociedad', 'SABER',
 'Comprende relatos y mensajes breves a través de la escucha atenta, identifica los colores primarios y diferencia los movimientos corporales básicos.',
 'conceptual'),
('Inicial', 'Comunidad y Sociedad', 'HACER',
 'Expresa ideas, emociones y necesidades a través del lenguaje oral, las representaciones plásticas, las canciones y los movimientos corporales coordinados.',
 'procedimental')
RETURNING id, dimension;
"@
$idCriSer = ($cri | Where-Object dimension -eq 'SER').id
$idCriSab = ($cri | Where-Object dimension -eq 'SABER').id
$idCriHac = ($cri | Where-Object dimension -eq 'HACER').id

# Recursos
$rec = Sql "recursos Comunidad y Sociedad" @"
INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
('Comunidad y Sociedad', 'Inicial', 'material',
 'Cuentos infantiles con imágenes',
 'Selección de cuentos breves de la tradición oral boliviana o universal, con imágenes grandes y coloridas. Adaptados a la edad.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Témperas y pinturas para dedos',
 'Témperas no tóxicas, pinturas para dedos, esponjas, pinceles gruesos, papel grueso para expresión plástica libre.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Instrumentos musicales sencillos',
 'Maracas con semillas, claves de madera, tambores de lata, panderetas caseras, cascabeles. Elaborados con materiales reciclados o tradicionales.'),
('Comunidad y Sociedad', 'Inicial', 'material',
 'Pelotas blandas y aros',
 'Pelotas de espuma o tela, aros de plástico o cartón para circuitos psicomotores y juegos de coordinación.')
RETURNING id, titulo;
"@
$idRecCuent = ($rec | Where-Object titulo -eq 'Cuentos infantiles con imágenes').id
$idRecTemp  = ($rec | Where-Object titulo -eq 'Témperas y pinturas para dedos').id
$idRecInstr = ($rec | Where-Object titulo -eq 'Instrumentos musicales sencillos').id
$idRecPel   = ($rec | Where-Object titulo -eq 'Pelotas blandas y aros').id

# Contenidos (4)
$cont = Sql "contenidos Comunidad y Sociedad" @"
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Formas naturales del lenguaje oral',
 'Saludos y despedidas. Frases de cortesía. Comunicación de necesidades. Expresión espontánea. Lenguaje oral, gestual y corporal en la expresión de emociones, sentimientos, necesidades y temores (incluye lengua de señas).',
 1, 4, 'Educación intracultural, intercultural y plurilingüe'),
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Representaciones plásticas espontáneas',
 'Diversidad de colores en el entorno familiar, natural y cultural. Colores primarios (amarillo, rojo, azul). Técnicas plásticas: pintado, rasgado, collage, arrugado, modelado. Líneas, garabatos y dibujos como manifestaciones personales de escritura.',
 2, 4, 'Educación productiva'),
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Canciones, rondas y expresiones musicales',
 'Vocalización de canciones y rondas culturales no estereotipadas. Sonidos y expresiones corporales con diferentes ritmos. Intensidades sonoras (fuerte-débil). Ritmo musical con el cuerpo y con diversos instrumentos.',
 3, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Comunidad y Sociedad', '1°', 1,
 'Movimiento corporal y desplazamientos',
 'Movimientos corporales libres, espontáneos y ejercicios de respiración. Desplazamientos: reptar, caminar, marchar, trotar, saltar. Orientación del cuerpo en el espacio y en relación con objetos y personas.',
 4, 4, 'Educación comunitaria')
RETURNING id, titulo;
"@
$idCont1 = ($cont | Where-Object { $_.titulo -like 'Formas naturales*' }).id
$idCont2 = ($cont | Where-Object { $_.titulo -like 'Representaciones plásticas*' }).id
$idCont3 = ($cont | Where-Object { $_.titulo -like 'Canciones, rondas*' }).id
$idCont4 = ($cont | Where-Object { $_.titulo -like 'Movimiento corporal*' }).id

$ids = @{
  cont1 = $idCont1; cont2 = $idCont2; cont3 = $idCont3; cont4 = $idCont4
  criSer = $idCriSer; criSab = $idCriSab; criHac = $idCriHac
  recCuent = $idRecCuent; recTemp = $idRecTemp; recInstr = $idRecInstr; recPel = $idRecPel
}
$ids | ConvertTo-Json | Set-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-comunidad.json"
Write-Output "IDs Comunidad guardados"
Write-Output "Contenidos: $idCont1 | $idCont2 | $idCont3 | $idCont4"
