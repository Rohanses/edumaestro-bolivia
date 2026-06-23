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

Sql "objetivos Vida Tierra Territorio" @"
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
('Inicial', 'Vida Tierra Territorio', '1°', 1, 1,
 'Reconoce las partes de su cuerpo, los sentidos y los hábitos de higiene personal (lavado de manos, higiene bucodental, cortado de uñas) en la familia, la escuela y la comunidad, para asumir el cuidado de su salud integral en armonía con la Madre Tierra.',
 1, ARRAY['Educación productiva territorial','Educación inclusiva']),
('Inicial', 'Vida Tierra Territorio', '1°', 1, 1,
 'Practica una alimentación saludable, nutritiva y culturalmente apropiada, reconociendo los alimentos producidos en la comunidad y la importancia del cuidado del agua de ríos, lagos y ojos de agua, para fortalecer hábitos sostenibles desde la familia y la escuela.',
 2, ARRAY['Educación productiva territorial','Educación intracultural']);
"@ | Out-Null

$cri = Sql "criterios Vida Tierra Territorio" @"
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
('Inicial', 'Vida Tierra Territorio', 'SER',
 'Demuestra hábitos de higiene personal y cuidado del entorno natural en las actividades cotidianas de la familia, la escuela y la comunidad.',
 'actitudinal'),
('Inicial', 'Vida Tierra Territorio', 'SABER',
 'Identifica las partes del cuerpo humano, los sentidos y los alimentos saludables propios de su comunidad.',
 'conceptual'),
('Inicial', 'Vida Tierra Territorio', 'HACER',
 'Practica el lavado correcto de manos, el cepillado bucal y el consumo de alimentos nutritivos en su rutina diaria.',
 'procedimental')
RETURNING id, dimension;
"@

$idCriSer = ($cri | Where-Object dimension -eq 'SER').id
$idCriSab = ($cri | Where-Object dimension -eq 'SABER').id
$idCriHac = ($cri | Where-Object dimension -eq 'HACER').id

$rec = Sql "recursos Vida Tierra Territorio" @"
INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
('Vida Tierra Territorio', 'Inicial', 'material',
 'Lámina secuencial de lavado de manos',
 'Lámina ilustrada con los 5 pasos del lavado de manos: mojar, jabonar, frotar, enjuagar, secar.'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Modelo dental y cepillo grande',
 'Maqueta de boca o dientes en cartón con cepillo grande para enseñar la técnica de cepillado.'),
('Vida Tierra Territorio', 'Inicial', 'recurso_natural',
 'Frutas, verduras y cereales de la región',
 'Muestras reales o réplicas de alimentos saludables de la comunidad: papa, choclo, quinua, plátano, naranja, manzana, zanahoria.'),
('Vida Tierra Territorio', 'Inicial', 'recurso_natural',
 'Vasitos con tierra y semillas',
 'Vasitos descartables o reciclados con tierra para sembrar habas, frejoles o lechugas y observar el crecimiento.'),
('Vida Tierra Territorio', 'Inicial', 'material',
 'Materiales para experimento del agua',
 'Recipientes transparentes, agua limpia, agua sucia, embudo, algodón, piedritas para experimento de filtración del agua.')
RETURNING id, titulo;
"@

$idRecLav = ($rec | Where-Object titulo -eq 'Lámina secuencial de lavado de manos').id
$idRecDent = ($rec | Where-Object titulo -eq 'Modelo dental y cepillo grande').id
$idRecAlim = ($rec | Where-Object titulo -eq 'Frutas, verduras y cereales de la región').id
$idRecSem = ($rec | Where-Object titulo -eq 'Vasitos con tierra y semillas').id
$idRecAgua = ($rec | Where-Object titulo -eq 'Materiales para experimento del agua').id

$cont = Sql "contenidos Vida Tierra Territorio" @"
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Vida Tierra Territorio', '1°', 1,
 'Cuerpo humano, cuidado e higiene personal',
 'Partes del cuerpo, características, funciones, cuidado. Materiales y hábitos de higiene: aseo del cuerpo, lavado de manos, cortado de uñas, higiene bucodental, sonar la nariz. Los sentidos: su cuidado, protección e higiene.',
 1, 4, 'Educación inclusiva'),
('Inicial', 'Vida Tierra Territorio', '1°', 1,
 'Alimentación saludable y nutritiva',
 'Alimentación saludable, nutritiva y culturalmente apropiada en la familia, escuela y comunidad. Hábitos alimentarios saludables. Producción de alimentos naturales (frutas y verduras) según el ciclo agrícola de la región.',
 2, 4, 'Educación productiva territorial'),
('Inicial', 'Vida Tierra Territorio', '1°', 1,
 'Cuidado del agua y de la Madre Tierra',
 'Cuidado y protección del agua de los ríos, lagos y ojos de agua dulce necesaria para la vida. Salud integral. Vínculos de cuidado y armonía con la Madre Tierra.',
 3, 4, 'Educación productiva territorial')
RETURNING id, titulo;
"@

$idCont1 = ($cont | Where-Object { $_.titulo -like 'Cuerpo humano*' }).id
$idCont2 = ($cont | Where-Object { $_.titulo -like 'Alimentación*' }).id
$idCont3 = ($cont | Where-Object { $_.titulo -like 'Cuidado del agua*' }).id

$ids = @{
  cont1 = $idCont1; cont2 = $idCont2; cont3 = $idCont3
  criSer = $idCriSer; criSab = $idCriSab; criHac = $idCriHac
  recLav = $idRecLav; recDent = $idRecDent; recAlim = $idRecAlim; recSem = $idRecSem; recAgua = $idRecAgua
}
$ids | ConvertTo-Json | Set-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-vida.json"
Write-Output "IDs Vida Tierra guardados"
