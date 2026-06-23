$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"
$ids = Get-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-ciencia.json" | ConvertFrom-Json

function Crear($contId, $titulo, $descCorta, $enfoque, $duracion, $matNivel, $costo, $salirAula, $fueraDesc, $mesSug,
               $tp, $tt, $tpr, $tv, $recArr, $criArr) {
  $tpE = $tp.Replace("'", "''")
  $ttE = $tt.Replace("'", "''")
  $tprE = $tpr.Replace("'", "''")
  $tvE = $tv.Replace("'", "''")
  $titE = $titulo.Replace("'", "''")
  $descE = $descCorta.Replace("'", "''")
  $fueraE = $fueraDesc.Replace("'", "''")
  $sql = @"
WITH p AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Ciencia Tecnología y Producción', 'Práctica', '$tpE', '30 min', '$contId') RETURNING id),
     t AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Ciencia Tecnología y Producción', 'Teoría', '$ttE', '40 min', '$contId') RETURNING id),
     pr AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
            VALUES ('Inicial', 'Ciencia Tecnología y Producción', 'Producción', '$tprE', '60 min', '$contId') RETURNING id),
     v AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Ciencia Tecnología y Producción', 'Valoración', '$tvE', '15 min', '$contId') RETURNING id)
INSERT INTO public.cat_secuencias_didacticas
  (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
   requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
   practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
SELECT '$contId', '$titE', '$descE', '$enfoque', $duracion, '$matNivel', '$costo',
       $salirAula, '$fueraE', $(if ($mesSug -eq 'NULL') {'NULL'} else {$mesSug}),
       (SELECT id FROM p), (SELECT id FROM t), (SELECT id FROM pr), (SELECT id FROM v),
       ARRAY[$recArr]::uuid[], ARRAY[$criArr]::uuid[];
"@
  $obj = [PSCustomObject]@{ query = $sql }
  try { Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($obj | ConvertTo-Json) | Out-Null; Write-Output "OK: $titulo" }
  catch { Write-Output "ERR: $titulo"; if ($_.ErrorDetails) { Write-Output ('   ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(250, $_.ErrorDetails.Message.Length))) } }
}

$recArr = "'$($ids.recNat)','$($ids.recNum)','$($ids.recBlo)','$($ids.recLup)','$($ids.recDig)'"
$criArr = "'$($ids.criSer)','$($ids.criSab)','$($ids.criHac)'"

# ════ CONTENIDO 1: Atributos de objetos del entorno ════
Crear $ids.cont1 'El juego de las cualidades' `
  'Juegos de clasificación por color, forma, tamaño y textura. Usamos elementos del aula y del patio. Diversión sin material costoso.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 2 `
  'Salimos al patio y recogemos elementos naturales (hojas, piedritas, semillas, ramitas, palitos). De vuelta al aula, los esparcimos en el piso sobre una manta. Jugamos a "Yo veo": cada niño elige un objeto y dice una cualidad (color, forma, tamaño). Los demás buscan otro objeto que tenga la misma cualidad. Después jugamos a agrupar por color, por forma y por tamaño, formando montoncitos. (Práctica)' `
  'Aprendemos qué son los "atributos" de los objetos: cosas que podemos observar y describir. Conocemos los atributos básicos: COLOR (amarillo, rojo, azul, verde, etc.), FORMA (redondo, cuadrado, triangular), TAMAÑO (grande, mediano, pequeño), TEXTURA (suave, áspero, liso, rugoso), PESO (pesado, liviano). Tocamos objetos con los ojos cerrados y los describimos por su textura. (Teoría)' `
  'Elaboramos en grupos un "Cuadro de clasificación" en cartulina dividida en columnas. Cada grupo elige un atributo (color/forma/tamaño) y pega o dibuja objetos en su columna correspondiente. Hacemos también el juego del "Acertijo del objeto": un niño piensa en un objeto del aula y describe sus atributos sin nombrarlo; los demás adivinan. (Producción)' `
  'Reflexionamos en círculo: ¿Qué objeto descubrí hoy que tiene atributos interesantes? ¿Por qué los objetos se parecen y se diferencian? ¿Qué atributo me costó más identificar? ¿Qué objeto del aula quiero observar mañana? Cada uno comparte su atributo favorito. (Valoración)' `
  $recArr $criArr

Crear $ids.cont1 'Pequeños científicos exploradores' `
  'Con lupas y libretas de investigación, los niños observan objetos del entorno como científicos. Enfoque exploratorio.' `
  'investigativa' 4 'basicos' 'bs_0_10' 'true' 'Recorrido por el patio, jardín o pasillos de la unidad educativa.' 3 `
  'Nos preparamos como "Pequeños científicos" con lupas de papel y libretas hechas con hojas dobladas. Salimos al patio o jardín y observamos detenidamente con la lupa: una hoja (¿tiene venas? ¿de qué color?), una piedra (¿es lisa o rugosa? ¿qué forma tiene?), un palito (¿es duro o blando?). Apuntamos en nuestras libretas con dibujos lo que descubrimos. (Práctica)' `
  'De vuelta al aula, conversamos sobre lo que descubrimos como científicos. Aprendemos qué hace un científico: observa con atención, hace preguntas, busca diferencias y semejanzas, prueba ideas. Conocemos las "herramientas del científico": lupa, libreta, lápiz, paciencia, curiosidad. Practicamos hacer preguntas: ¿Por qué? ¿Cómo? ¿Qué pasa si...? ¿En qué se parece a...? (Teoría)' `
  'Elaboramos en parejas una "Ficha de descubrimientos": cada pareja elige 3 objetos diferentes y los describe con dibujo + atributos (color, forma, tamaño, textura). Después armamos un "Museo del aula" pegando todas las fichas en una pared y cada pareja "guía" a otros niños mostrando sus descubrimientos como en un museo de verdad. (Producción)' `
  'Reflexionamos como científicos: ¿Qué fue lo más interesante que descubrí hoy? ¿Qué objeto me sorprendió más? ¿Qué pregunta nueva tengo ahora? ¿Qué quiero seguir explorando mañana? Guardamos las libretas para seguir usándolas. (Valoración)' `
  $recArr $criArr

Crear $ids.cont1 'Esculturas del entorno' `
  'Combinamos atributos y arte: elaboramos esculturas usando elementos naturales clasificados por atributos. Enfoque creativo.' `
  'creativa' 4 'naturales' 'bs_0_10' 'false' '' 3 `
  'Sentados alrededor de una mesa grande con elementos naturales recolectados (hojas de distintos tamaños, piedritas de varios colores, palitos, semillas, ramas curvas), exploramos las posibilidades. Cada niño elige libremente los elementos que más le llaman la atención. Sin pegamento aún, hacemos pequeñas pruebas: ¿qué pasa si pongo esta hoja sobre estas piedras? ¿qué forma sale si junto estas semillas? (Práctica)' `
  'Aprendemos qué es una escultura: una obra de arte en tres dimensiones, hecha con objetos. Conocemos que las esculturas pueden ser de muchas formas: pueden representar algo (un animal, una persona, un árbol) o ser abstractas (solo formas y colores juntos). Identificamos cómo el artista elige los elementos: por color para hacer contraste, por tamaño para hacer equilibrio, por forma para crear movimiento. (Teoría)' `
  'Cada niño elabora su propia "Escultura del entorno" en una base de cartón o plato de cartón usando los elementos naturales recolectados, pegándolos con pegamento blanco. Pueden hacer una escultura realista (un pájaro, una flor, una casa) o abstracta. Al terminar, montamos una "Galería de esculturas naturales" en una mesa del aula y cada niño le pone un título a su obra. (Producción)' `
  'Reflexionamos visitando la galería: ¿Qué elementos elegí para mi escultura y por qué? ¿Qué historia cuenta? ¿Qué escultura de mis compañeros me llamó la atención? ¿Cómo me sentí siendo artista? ¿Qué quiero crear la próxima vez? Cada uno presenta su obra en una frase. (Valoración)' `
  $recArr $criArr

# ════ CONTENIDO 2: Conteo y cantidad ════
Crear $ids.cont2 'Juegos con números del 1 al 10' `
  'Juegos corporales, canciones y dados gigantes para aprender los números y las cantidades de manera divertida.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 4 `
  'Cantamos la canción "Un elefante se balanceaba" añadiendo elefantes uno a uno hasta llegar a 10. Después jugamos a "El gusano de los números": nos formamos en fila y cantamos del 1 al 10 mientras caminamos. La maestra muestra una tarjeta con un número y todos saltamos ese número de veces. Jugamos también a "Cuántos somos en cada grupo": nos agrupamos rápido de a 2, de a 3, de a 5. (Práctica)' `
  'Aprendemos los números del 1 al 10 con tarjetas grandes mostrando el numeral y la cantidad (1 sol, 2 flores, 3 estrellas, etc.). Asociamos cada número con los dedos de las manos. Conocemos qué significa "más", "menos" e "igual" comparando grupos pequeños de objetos: ¿hay más manzanas o más plátanos en el dibujo? Reconocemos los números en el entorno: en los relojes, en los libros, en los carteles. (Teoría)' `
  'Elaboramos cada niño su "Cuadernillo del 1 al 10": dobla una hoja en 10 partes y en cada parte escribimos un número (con ayuda) y dibujamos esa cantidad de elementos (1 sol, 2 nubes, 3 flores, 4 mariposas...). Decoramos y plastificamos con cinta adhesiva. Hacemos también un dado gigante con una caja, escribiendo del 1 al 6 en sus caras, para jugar más tarde. (Producción)' `
  'Reflexionamos: ¿Qué número me costó más aprender? ¿Qué cantidad puedo contar con mis manos? ¿Dónde veo números en mi casa y en la calle? ¿Para qué nos sirven los números? Jugamos por última vez con el dado gigante saltando la cantidad que sale. (Valoración)' `
  $recArr $criArr

Crear $ids.cont2 'Cuento con cantidades' `
  'Inventamos cuentos en grupo donde los números son protagonistas. Vinculamos lectura y matemática. Enfoque integrado.' `
  'integrada' 4 'basicos' 'bs_0_10' 'false' '' 4 `
  'Sentados en círculo, escuchamos un cuento corto donde aparecen números: "Había una vez una niña que tenía 3 conejos. Un día encontró 2 más en el campo. Ahora tiene...". Mientras escuchamos, mostramos con los dedos los números que aparecen. Después jugamos al "Cuento entre todos": cada niño aporta una frase con un número (yo tengo 5 dedos, vi 7 nubes en el cielo, etc.) y la maestra une todo en una historia. (Práctica)' `
  'Aprendemos que los números nos sirven para contar y resolver problemas en la vida diaria: cuántos somos en el aula, cuántas frutas necesitamos para la merienda, cuántos pasos hay hasta la puerta. Conocemos los conceptos "agregar" (sumar) y "quitar" (restar) con ejemplos sencillos: si tengo 3 dulces y mamá me da 2 más, tengo 5 dulces (sumar). Si tengo 5 y como 2, me quedan 3 (restar). (Teoría)' `
  'Elaboramos en grupos un "Cuento ilustrado con números" en un libro de hojas grandes. Cada grupo inventa una historia corta con personajes y situaciones que usen números (ej: "La familia de las gallinas: la mamá tenía 6 pollitos, un día se perdieron 2..."). Dibujamos las escenas y escribimos las frases simples (con ayuda). Encuadernamos con grapas y lo guardamos en la "biblioteca matemática" del aula. (Producción)' `
  'Reflexionamos: ¿Qué cuento me gustó más? ¿Cómo usamos los números en nuestro cuento? ¿Qué problema matemático resolvimos? ¿Para qué nos sirven los números en la vida? ¿Qué cuento quiero inventar la próxima vez? (Valoración)' `
  $recArr $criArr

Crear $ids.cont2 'El mercadito del aula' `
  'Simulamos un mercado con alimentos de la región y aprendemos a contar, agrupar y comparar mientras compramos y vendemos. Enfoque productivo.' `
  'productiva' 6 'mixto' 'bs_10_30' 'false' '' 4 `
  'Conversamos sobre los mercados de nuestra ciudad o pueblo: ¿qué se vende? ¿quién vende? ¿cómo se pide? Decidimos organizar un mercadito en el aula con elementos: frutas y verduras de juguete o réplicas hechas con plastilina, semillas en bolsitas, hojitas como "verdura". Definimos quiénes serán vendedores y quiénes compradores (rotaremos). Preparamos "monedas" con cartulina recortada con el número 1, 2, 3, 5 y 10. (Práctica)' `
  'Aprendemos cómo funciona un mercado: hay productos con precios, vendedores que ofrecen, compradores que eligen y pagan. Conocemos los números importantes del dinero (1, 2, 5, 10) y aprendemos a contar de a uno hasta 10. Practicamos frases del mercado: "¿Cuánto cuesta?", "¿Cuántos quiere?", "Aquí tiene", "Gracias". Identificamos los alimentos saludables que vamos a "vender" y aprendemos sus nombres. (Teoría)' `
  'Montamos el "Mercadito del aula" con mesas y mantelitos: cada vendedor pone sus productos con cartel de precio (1, 2 o 3 monedas). Los compradores reciben 10 monedas y van comprando. Cada vez que compran cuentan las monedas que pagan y las que les quedan. Cambiamos los roles. Al final, hacemos un balance: ¿quién vendió más? ¿qué fue lo más comprado? Volvemos a contar todas las monedas juntos. (Producción)' `
  'Reflexionamos como compradores y vendedores: ¿Cuántas monedas tenía al inicio y al final? ¿Qué fue lo más difícil de contar? ¿Cómo me sentí siendo vendedor? ¿Cómo me sentí siendo comprador? ¿Para qué nos sirven los números en el mercado de verdad? (Valoración)' `
  $recArr $criArr

# ════ CONTENIDO 3: Exploración del entorno tecnológico y natural ════
Crear $ids.cont3 'Detectives de la tecnología' `
  'Recorrido por la unidad educativa identificando elementos tecnológicos y dialogando sobre su función. Enfoque exploratorio.' `
  'investigativa' 4 'tecnologicos' 'bs_0_10' 'true' 'Recorrido por las distintas áreas de la unidad educativa: dirección, biblioteca, secretaria, sala de profesores.' 5 `
  'Nos convertimos en "Detectives de la tecnología" con lupas y libretas. Recorremos las distintas áreas de la unidad educativa (con permiso): la dirección, la biblioteca, la sala de profesores, la cocina. Observamos qué objetos tecnológicos hay y para qué sirven: computadora, impresora, teléfono, televisor, microondas, refrigerador, foco. Anotamos en nuestra libreta con dibujos. (Práctica)' `
  'De vuelta al aula, conversamos sobre lo que descubrimos. Aprendemos qué es la "tecnología": objetos que las personas hemos inventado para resolver problemas y hacernos la vida más fácil. Identificamos tecnología "antigua" (rueda, fuego, cuchillo) y tecnología "moderna" (celular, computadora, internet). Conversamos sobre cómo usar la tecnología de manera saludable: no mucho tiempo en pantallas, pedir permiso a los adultos, no compartir información con desconocidos. (Teoría)' `
  'Elaboramos en grupos un "Mural de la tecnología del aula y la casa": cada grupo dibuja en cartulina los objetos tecnológicos que vio en la unidad educativa o tiene en casa, con flechas que indican para qué sirve cada uno. Hacemos también un cuadro grande con dos columnas: "Tecnología que ayuda" y "Cuándo cuidarme con la tecnología". Pegamos los murales en el aula. (Producción)' `
  'Reflexionamos como detectives de la tecnología: ¿Qué objeto tecnológico me sorprendió más? ¿Cuál uso yo en casa? ¿Qué pasa cuando no tenemos tecnología? ¿Cuál es la tecnología más importante de la escuela? Cada uno comparte un dato curioso que descubrió. (Valoración)' `
  $recArr $criArr

Crear $ids.cont3 'El día del experimento' `
  'Realizamos varios experimentos sencillos con materiales del aula para aprender por descubrimiento. Enfoque integrado.' `
  'integrada' 4 'mixto' 'bs_10_30' 'false' '' 5 `
  'Sentados en grupos pequeños, exploramos los materiales para nuestros experimentos: vasos con agua, aceite, colorante, hielo, sal, papel, esponjas. La maestra explica que vamos a ser "pequeños científicos" y vamos a observar qué pasa cuando hacemos cosas con los materiales. Las reglas: observar con calma, no tocar todo al mismo tiempo, esperar nuestro turno. (Práctica)' `
  'Aprendemos qué es un experimento: una forma de descubrir cosas observando y probando. Conocemos las partes: pregunta (¿qué quiero saber?), prueba (¿qué hago?), observación (¿qué veo?), conclusión (¿qué aprendí?). Hacemos juntos el primer experimento: ponemos agua en un vaso, añadimos colorante, vemos cómo se mezcla. Después ponemos aceite encima y observamos cómo se separan. ¿Por qué será? (Teoría)' `
  'Cada grupo realiza un experimento sencillo: Grupo 1 = mezclar colores en vasos con agua, Grupo 2 = ver qué objetos flotan y cuáles se hunden en un balde, Grupo 3 = hacer "música" llenando vasos con distinta cantidad de agua y tocándolos con una cuchara, Grupo 4 = derretir hielo con sol y con sal. Cada grupo anota en su "libreta de científico" lo que observa con dibujos y palabras. Al final, cada grupo presenta su experimento a los demás. (Producción)' `
  'Reflexionamos como científicos: ¿Qué experimento me sorprendió más? ¿Qué descubrí que no sabía antes? ¿Qué pregunta tengo ahora? ¿Qué experimento quiero hacer en casa? ¿Cómo me sentí siendo científico? Guardamos las libretas de científico para seguir usándolas. (Valoración)' `
  $recArr $criArr

Crear $ids.cont3 'Inventores en miniatura' `
  'Los niños inventan herramientas o máquinas sencillas usando material reciclado. Combina creatividad, ciencia y producción.' `
  'creativa' 6 'mixto' 'bs_10_30' 'false' '' 5 `
  'Conversamos sobre los inventos: ¿qué cosas inventaron las personas? Los niños responden: el auto, la bicicleta, la rueda, el avión, el teléfono. Conversamos sobre qué problemas resolvieron esos inventos. Después exploramos en una mesa los materiales reciclados que tenemos: cajas de cartón, tapas, rollos de papel higiénico, palitos, hilos, botones, latas vacías. ¿Qué podríamos inventar con esto? (Práctica)' `
  'Aprendemos que las personas inventamos cosas para resolver problemas o hacer mejor las cosas. Conocemos algunos inventores famosos de Bolivia y el mundo en imágenes simples. Identificamos problemas pequeños que podríamos resolver con un invento: "necesito guardar mis lápices ordenados", "necesito mover mi cuaderno sin tocarlo", "necesito recordar a qué hora salgo". Hacemos lluvia de ideas para cada problema. (Teoría)' `
  'Cada niño elabora "Mi invento personal" usando los materiales reciclados, con ayuda de la maestra y los compañeros: un porta-lápices (rollo de papel decorado), un robot pequeño (cajitas pegadas), un instrumento musical (lata con semillas), un coche (caja con tapas como ruedas). Le ponemos nombre a nuestro invento y explicamos para qué sirve. Montamos una "Feria de inventos" con todos los trabajos. (Producción)' `
  'Reflexionamos como inventores: ¿Qué problema resolví con mi invento? ¿Qué fue lo más difícil de construir? ¿Qué invento de mis compañeros me gustó más? ¿Cómo me sentí siendo inventor? ¿Qué quiero inventar la próxima vez? Cada uno presenta su invento al grupo. (Valoración)' `
  $recArr $criArr

Write-Output ''
Write-Output 'Ciencia Tecnologia y Produccion: 9 secuencias creadas'
