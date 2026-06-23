$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Invoke-Sql($descripcion, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  $payload = $obj | ConvertTo-Json
  try {
    $res = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $payload
    Write-Output "OK : $descripcion"
    return $res
  } catch {
    Write-Output "ERR: $descripcion"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(300, $_.ErrorDetails.Message.Length))) }
    return $null
  }
}

# ── 1. OBJETIVOS (2 variantes) ──────────────────────────────────────
Invoke-Sql "objetivos Cosmos" @"
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes) VALUES
('Inicial', 'Cosmos y Pensamiento', '1°', 1, 1,
 'Fortalece su identidad personal, familiar y comunitaria reconociendo su nombre, su grupo familiar y los valores sociocomunitarios de respeto, solidaridad y empatía, a través de actividades lúdicas y dinámicas grupales en el aula, para desarrollar la autoestima y la convivencia armónica.',
 1, ARRAY['Educación intracultural e intercultural','Despatriarcalización']),
('Inicial', 'Cosmos y Pensamiento', '1°', 1, 1,
 'Practica valores sociocomunitarios y principios de convivencia inclusiva mediante juegos, rondas y actividades cotidianas de la familia y la escuela, para asumir actitudes de respeto, autonomía y toma de decisiones en armonía con la comunidad.',
 2, ARRAY['Educación descolonizadora','Educación comunitaria']);
"@ | Out-Null

# ── 2. CRITERIOS ────────────────────────────────────────────────────
$cri = Invoke-Sql "criterios Cosmos (returning ids)" @"
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
('Inicial', 'Cosmos y Pensamiento', 'SER',
 'Demuestra respeto, solidaridad y empatía en las interacciones con sus compañeros, participando activamente en las actividades grupales del aula.',
 'actitudinal'),
('Inicial', 'Cosmos y Pensamiento', 'SABER',
 'Reconoce su nombre, los miembros de su familia y las normas de convivencia armónica en el aula y la unidad educativa.',
 'conceptual'),
('Inicial', 'Cosmos y Pensamiento', 'HACER',
 'Practica acciones de saludo, despedida y cuidado del otro en situaciones cotidianas, expresando sus emociones de manera adecuada.',
 'procedimental')
RETURNING id, dimension;
"@
$idCriSer = ($cri | Where-Object dimension -eq 'SER').id
$idCriSab = ($cri | Where-Object dimension -eq 'SABER').id
$idCriHac = ($cri | Where-Object dimension -eq 'HACER').id

# ── 3. RECURSOS ─────────────────────────────────────────────────────
$rec = Invoke-Sql "recursos Cosmos (returning ids)" @"
INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Tarjetas con nombres y fotografías',
 'Tarjetas con los nombres de los niños y niñas escritos con letra clara y legible, acompañadas de su fotografía o un dibujo propio.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Caritas de emociones',
 'Cartulinas con caritas que representen alegría, tristeza, enojo, calma y sorpresa. Con velcro o imanes para el cuadro del aula.'),
('Cosmos y Pensamiento', 'Inicial', 'material',
 'Títeres de mano',
 'Títeres de mano elaborados con calcetines, fieltro o medias rellenas. Usados para dramatizar situaciones de convivencia.'),
('Cosmos y Pensamiento', 'Inicial', 'recurso_natural',
 'Aguayo o tela colorida tradicional',
 'Aguayo, manta tradicional o tela con motivos andinos para usar como sustento de círculo (ronda) y trabajo en grupos.')
RETURNING id, titulo;
"@
$idRecTarj    = ($rec | Where-Object titulo -eq 'Tarjetas con nombres y fotografías').id
$idRecCar     = ($rec | Where-Object titulo -eq 'Caritas de emociones').id
$idRecTit     = ($rec | Where-Object titulo -eq 'Títeres de mano').id
$idRecAgu     = ($rec | Where-Object titulo -eq 'Aguayo o tela colorida tradicional').id

# ── 4. CONTENIDOS (3 piezas) ────────────────────────────────────────
$cont = Invoke-Sql "contenidos Cosmos (returning ids)" @"
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Inicial', 'Cosmos y Pensamiento', '1°', 1,
 'Mi derecho a la identidad: mi nombre, mi familia y mi autoestima',
 'Reconocimiento del propio nombre y apellido. Identificación de los miembros de la familia. Autoestima: soy especial y diferente. Reconocimiento del otro como persona única.',
 1, 4, 'Educación intracultural e intercultural'),
('Inicial', 'Cosmos y Pensamiento', '1°', 1,
 'Relaciones interpersonales y valores sociocomunitarios',
 'Respeto, solidaridad, honestidad, empatía, amistad e inclusión. Expresión de ideas y opiniones en el aula. Práctica de los valores en la familia y la escuela.',
 2, 4, 'Educación comunitaria'),
('Inicial', 'Cosmos y Pensamiento', '1°', 1,
 'Convivencia armónica y autonomía',
 'Derecho a una vida armónica y pacífica en corresponsabilidad con la familia y la comunidad, libre de violencia. Autonomía en actividades cotidianas y toma de decisiones. Normas de convivencia inclusiva en el aula.',
 3, 4, 'Despatriarcalización')
RETURNING id, titulo;
"@
$idCont1 = ($cont | Where-Object { $_.titulo -like 'Mi derecho a la identidad*' }).id
$idCont2 = ($cont | Where-Object { $_.titulo -like 'Relaciones interpersonales*' }).id
$idCont3 = ($cont | Where-Object { $_.titulo -like 'Convivencia armónica*' }).id

Write-Output ''
Write-Output "Contenidos creados: $idCont1, $idCont2, $idCont3"
Write-Output "Criterios: SER=$idCriSer SABER=$idCriSab HACER=$idCriHac"
Write-Output "Recursos: tarjetas=$idRecTarj caritas=$idRecCar títeres=$idRecTit aguayo=$idRecAgu"

# Guardamos los IDs para usarlos en la fase de momentos+secuencias
$global:ids = @{
  cont1 = $idCont1; cont2 = $idCont2; cont3 = $idCont3
  criSer = $idCriSer; criSab = $idCriSab; criHac = $idCriHac
  recTarj = $idRecTarj; recCar = $idRecCar; recTit = $idRecTit; recAgu = $idRecAgu
}
$global:ids | ConvertTo-Json | Set-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-cosmos.json"
Write-Output "IDs guardados en .ids-cosmos.json"
