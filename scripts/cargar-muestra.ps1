$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"

function Invoke-Sql($descripcion, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  $payload = $obj | ConvertTo-Json
  try {
    Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $payload | Out-Null
    Write-Output "OK : $descripcion"
  } catch {
    Write-Output "ERR: $descripcion"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(200, $_.ErrorDetails.Message.Length))) }
  }
}

# Limpiar antes (por si ya hay piezas de prueba)
Invoke-Sql "limpiar muestras anteriores" @"
DELETE FROM public.cat_recursos_didacticos WHERE area = 'Matemática' AND nivel = 'Primaria';
DELETE FROM public.cat_criterios_evaluacion WHERE area = 'Matemática' AND nivel = 'Primaria';
DELETE FROM public.cat_momentos_formativos WHERE area = 'Matemática' AND nivel = 'Primaria';
DELETE FROM public.cat_contenidos WHERE area = 'Matemática' AND nivel = 'Primaria' AND grado = '3°';
DELETE FROM public.cat_objetivos_aprendizaje WHERE area = 'Matemática' AND nivel = 'Primaria' AND grado = '3°';
"@

# 2 Objetivos
Invoke-Sql "2 objetivos" @"
INSERT INTO public.cat_objetivos_aprendizaje (nivel, area, grado, trimestre, num_pdc, texto, variante, ejes, notas) VALUES
('Primaria', 'Matemática', '3°', 1, 1,
 'Comprende la lectura, escritura y comparación de números naturales hasta cuatro cifras, aplicando el sistema de numeración decimal en situaciones cotidianas de la comunidad, para fortalecer el pensamiento lógico-matemático y la resolución de problemas en el aula.',
 1, ARRAY['Educación productiva territorial'],
 'Variante A: enfoque en sistema numérico. Verbo central: Comprende.'),
('Primaria', 'Matemática', '3°', 1, 1,
 'Resuelve adiciones y sustracciones con números naturales hasta cuatro cifras, aplicando procedimientos ordenados en situaciones de compra-venta de la familia y la comunidad, con el propósito de desarrollar el cálculo mental y la autonomía matemática.',
 2, ARRAY['Educación productiva territorial', 'Educación intracultural e intercultural'],
 'Variante B: enfoque en operaciones aplicadas. Verbo central: Resuelve.');
"@

# 2 Contenidos
Invoke-Sql "2 contenidos" @"
INSERT INTO public.cat_contenidos (nivel, area, grado, trimestre, titulo, descripcion, semana_sugerida, periodos_sugeridos, eje_articulador) VALUES
('Primaria', 'Matemática', '3°', 1,
 'Números naturales hasta cuatro cifras',
 'Lectura y escritura de números naturales. Valor posicional en la unidad, decena, centena y unidad de mil. Comparación y orden de números: mayor que, menor que, igual a. Composición y descomposición numérica.',
 1, 4, 'Educación productiva territorial'),
('Primaria', 'Matemática', '3°', 1,
 'Adición y sustracción con números de hasta cuatro cifras',
 'Adición sin y con reagrupación. Sustracción sin y con desagrupación. Resolución de problemas con una y dos operaciones del contexto familiar y comunitario. Estimación y verificación de resultados.',
 2, 4, 'Educación productiva territorial');
"@

# 4 Momentos
Invoke-Sql "Momento: Práctica" @"
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
('Primaria', 'Matemática', 'Práctica',
'Recuperamos saberes previos preguntando a los estudiantes: ¿Cuántos años tiene tu hermana o hermano mayor? ¿Cuántos panes compra tu familia en un día? ¿Cuántos estudiantes hay en la unidad educativa? Observamos billetes y monedas reales (o réplicas) y los agrupamos en unidades, decenas, centenas y miles. Organizados en grupos, ordenamos tarjetas con números de cuatro cifras de menor a mayor en una recta numérica en el piso del aula. (Práctica)',
'40 min');
"@

Invoke-Sql "Momento: Teoría" @"
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
('Primaria', 'Matemática', 'Teoría',
'Construimos colectivamente, en la pizarra, una tabla de valor posicional: UM | C | D | U. Explicamos que cada posición vale diez veces más que la siguiente a su derecha. Conceptualizamos las palabras unidad de mil, centena, decena y unidad con ejemplos del entorno: la cantidad de habitantes del distrito (millares), los días del año (centenas), las semanas del mes (decenas), los miembros de una familia (unidades). Diferenciamos los signos mayor, menor e igual con ejemplos contextualizados. (Teoría)',
'40 min');
"@

Invoke-Sql "Momento: Producción" @"
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox) VALUES
('Primaria', 'Matemática', 'Producción',
'Elaboramos en grupos un ábaco de papel con vasos descartables y semillas (o piedritas, fideos secos, tapas de gaseosa) representando unidades, decenas, centenas y unidades de mil. Resolvemos en el cuaderno tres situaciones problemáticas: el costo de los útiles escolares de un grupo, la cantidad de litros de leche que produce la comunidad en una semana, y la suma de habitantes de dos comunidades vecinas. Compartimos nuestros procedimientos y resultados con la clase. (Producción)',
'80 min');
"@

Invoke-Sql "Momento: Valoración" @"
INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, notas) VALUES
('Primaria', 'Matemática', 'Valoración',
'Reflexionamos en círculo sobre el trabajo realizado y respondemos en nuestro cuaderno: ¿Qué aprendí sobre los números hasta cuatro cifras? ¿Cómo lo aprendí: trabajando solo, con mis compañeros o con material concreto? ¿En qué situaciones de mi vida diaria me servirá saber comparar y operar con números grandes? ¿Qué dificultades tuve al resolver los problemas? ¿Cómo puedo superar esas dificultades en la próxima clase? (Valoración)',
'30 min', 'OBLIGATORIO en Semana 4');
"@

# 3 Criterios
Invoke-Sql "3 criterios SER/SABER/HACER" @"
INSERT INTO public.cat_criterios_evaluacion (nivel, area, dimension, texto, tipo_contenido) VALUES
('Primaria', 'Matemática', 'SER',
'Demuestra responsabilidad y compromiso al trabajar en grupos comunitarios durante las actividades matemáticas, respetando los aportes y ritmos de aprendizaje de sus compañeros.',
'actitudinal'),
('Primaria', 'Matemática', 'SABER',
'Identifica el valor posicional de cada cifra en números naturales hasta cuatro cifras (unidad, decena, centena, unidad de mil) y compara correctamente cantidades usando los signos mayor, menor e igual.',
'conceptual'),
('Primaria', 'Matemática', 'HACER',
'Resuelve adiciones y sustracciones con números naturales hasta cuatro cifras, con y sin reagrupación, aplicando procedimientos ordenados en situaciones problemáticas del contexto familiar y comunitario.',
'procedimental');
"@

# 1 Recurso específico (los 2 transversales del MinEdu ya están en cat_recursos_transversales)
Invoke-Sql "1 recurso material concreto" @"
INSERT INTO public.cat_recursos_didacticos (area, nivel, tipo, titulo, descripcion) VALUES
('Matemática', 'Primaria', 'material',
 'Material concreto del entorno',
 'Semillas (maíz, frejol, habas), piedritas, tapas plásticas, vasos descartables, billetes y monedas didácticas, fideos secos. Usados como base 10 para representar valor posicional.');
"@

# Resumen
Write-Output ''
Write-Output 'Resumen final:'
$obj = [PSCustomObject]@{ query = "SELECT 'objetivos' AS tabla, count(*) AS n FROM public.cat_objetivos_aprendizaje UNION ALL SELECT 'contenidos', count(*) FROM public.cat_contenidos UNION ALL SELECT 'momentos', count(*) FROM public.cat_momentos_formativos UNION ALL SELECT 'criterios', count(*) FROM public.cat_criterios_evaluacion UNION ALL SELECT 'recursos', count(*) FROM public.cat_recursos_didacticos UNION ALL SELECT 'recursos_transversales', count(*) FROM public.cat_recursos_transversales;" }
$verif = $obj | ConvertTo-Json
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body $verif
$r | ForEach-Object { Write-Output ('  ' + $_.tabla + ': ' + $_.n + ' piezas') }
