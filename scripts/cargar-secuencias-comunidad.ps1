$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"
$ids = Get-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-comunidad.json" | ConvertFrom-Json

function Sql($desc, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  try {
    Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($obj | ConvertTo-Json) | Out-Null
    Write-Output "OK: $desc"
  } catch {
    Write-Output "ERR: $desc"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(300, $_.ErrorDetails.Message.Length))) }
  }
}

function Crear-Secuencia($contId, $titulo, $descCorta, $enfoque, $duracion, $matNivel, $costo, $salirAula, $fueraDesc, $mesSug,
                         $textoPractica, $textoTeoria, $textoProduccion, $textoValoracion,
                         $recArr, $criArr) {
  $tp = $textoPractica.Replace("'", "''")
  $tt = $textoTeoria.Replace("'", "''")
  $tpr = $textoProduccion.Replace("'", "''")
  $tv = $textoValoracion.Replace("'", "''")
  $titEsc = $titulo.Replace("'", "''")
  $descEsc = $descCorta.Replace("'", "''")
  $fueraEsc = $fueraDesc.Replace("'", "''")

  $sql = @"
WITH p AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Comunidad y Sociedad', 'Práctica', '$tp', '30 min', '$contId') RETURNING id),
     t AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Comunidad y Sociedad', 'Teoría', '$tt', '40 min', '$contId') RETURNING id),
     pr AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
            VALUES ('Inicial', 'Comunidad y Sociedad', 'Producción', '$tpr', '60 min', '$contId') RETURNING id),
     v AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Comunidad y Sociedad', 'Valoración', '$tv', '15 min', '$contId') RETURNING id)
INSERT INTO public.cat_secuencias_didacticas
  (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
   requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
   practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
SELECT '$contId', '$titEsc', '$descEsc', '$enfoque', $duracion, '$matNivel', '$costo',
       $salirAula, '$fueraEsc', $(if ($mesSug -eq 'NULL') {'NULL'} else {$mesSug}),
       (SELECT id FROM p), (SELECT id FROM t), (SELECT id FROM pr), (SELECT id FROM v),
       ARRAY[$recArr]::uuid[], ARRAY[$criArr]::uuid[];
"@
  Sql $titulo $sql
}

$recArrFull = "'$($ids.recCuent)','$($ids.recTemp)','$($ids.recInstr)','$($ids.recPel)'"
$criArrFull = "'$($ids.criSer)','$($ids.criSab)','$($ids.criHac)'"

# ════════════════════════════════════════════════════════════════════
# CONTENIDO 1: Formas naturales del lenguaje oral
# ════════════════════════════════════════════════════════════════════
Crear-Secuencia $ids.cont1 `
  'El círculo de los saludos' `
  'Ronda diaria con saludos personales en distintos tonos y gestos. Aprendemos a esperar el turno y a escucharnos. Sin material costoso.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 2 `
  'Nos organizamos en una ronda al inicio de cada día y cantamos la canción del saludo: cada niño y niña dice su nombre y un gesto que lo representa (un aplauso, un salto, una sonrisa, un movimiento de manos). El resto del grupo repite el nombre y el gesto. Practicamos también las despedidas con frases como "Hasta mañana", "Que te vaya bien", "Cuídate mucho". (Práctica)' `
  'Conocemos las frases de cortesía mediante una dramatización con muñecos o títeres: por favor, gracias, disculpa, permiso. Aprendemos que el saludo es una forma de reconocer al otro y que las palabras amables nos hacen sentir bien. Identificamos los tonos de voz: voz suave (cuando hablamos con un amigo), voz fuerte (cuando saludamos al grupo), voz triste, voz alegre. (Teoría)' `
  'Elaboramos en grupos un "Mural de los saludos del mundo" con dibujos: saludo con la mano, saludo con un abrazo, saludo con beso en la mejilla, saludo con reverencia. Pegamos en el aula con cinta y cada vez que alguien llega usa un saludo del mural. Inventamos también nuestro "saludo del aula" mezclando movimientos preferidos de cada niño. (Producción)' `
  'Reflexionamos en círculo: ¿Qué saludo me gustó más? ¿Cómo me siento cuando me saludan? ¿Qué pasa cuando nadie me saluda? ¿A quién quiero saludar mañana de manera especial? Practicamos por última vez nuestro "saludo del aula" y nos despedimos con un abrazo grupal. (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont1 `
  'Pequeños narradores' `
  'Cada niño cuenta una historia corta de su familia o de su día. Trabajamos la escucha activa y la expresión oral. Enfoque exploratorio.' `
  'investigativa' 4 'basicos' 'bs_0_10' 'false' '' 3 `
  'Sentados en círculo, exploramos una "caja de historias" preparada por la maestra: tiene fotos sueltas, juguetes pequeños, ramas, hojas, una pluma. Cada niño elige un objeto y lo muestra al grupo. Le hacemos preguntas: ¿De dónde lo sacaste? ¿Quién te lo dio? ¿Te recuerda algo? Los niños responden libremente y los demás escuchamos con atención. (Práctica)' `
  'Aprendemos qué es una historia: tiene un inicio (¿cómo empezó?), un desarrollo (¿qué pasó?) y un final (¿cómo terminó?). Escuchamos un cuento sencillo y la maestra señala las tres partes con un gesto: mano arriba (inicio), mano al medio (desarrollo), mano abajo (final). Repetimos la historia con los niños tratando de identificar las partes. (Teoría)' `
  'Cada niño elabora oralmente "Mi historia del día" frente al grupo en máximo 1 minuto. Mientras habla, la maestra y un ayudante dibujan en una pizarra grande lo que está contando con líneas y formas sencillas. Al final, todos miramos el dibujo y reconocemos qué historias se contaron. Hacemos un álbum colectivo de las historias del día. (Producción)' `
  'Reflexionamos sobre nuestras historias: ¿Qué historia me gustó más escuchar? ¿Por qué? ¿Qué cosas pude contar hoy? ¿Qué quiero contar mañana? ¿Cómo me sentí escuchando con atención a mis amigos? Decidimos que cada día un niño diferente será el "narrador especial". (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont1 `
  'Las palabras de mi gente' `
  'Conocemos saludos y palabras de cortesía en distintas lenguas de Bolivia (castellano, quechua, aymara, guaraní, lengua de señas). Enfoque cultural.' `
  'cultural' 4 'basicos' 'bs_0_10' 'false' '' 3 `
  'Sentados en círculo, conversamos: ¿Cómo te saluda tu mamá en casa? ¿Cómo te saludan tus abuelos? ¿Conoces palabras en otro idioma? La maestra muestra tarjetas con palabras de saludos en distintas lenguas de Bolivia y todos las repetimos juntos. Los niños que conocen alguna palabra en lengua originaria la comparten. Aprendemos también el saludo en lengua de señas. (Práctica)' `
  'Conocemos que en Bolivia se hablan muchas lenguas: el castellano y las lenguas originarias (quechua, aymara, guaraní y otras). Aprendemos que también existe la lengua de señas para las personas que no escuchan. Observamos un video corto o láminas con imágenes de distintas regiones de Bolivia y los pueblos que viven allí, todos con su forma propia de saludar. (Teoría)' `
  'Elaboramos en grupos un "Diccionario ilustrado de palabras amables" con cartulinas: cada grupo elige 3 saludos o palabras de cortesía y las dibuja. En la parte de abajo escribimos la palabra en castellano y al lado, si conocemos, en lengua originaria o con seña dibujada. Colgamos el diccionario en la pared del aula. (Producción)' `
  'Reflexionamos sobre nuestro día: ¿Qué palabras aprendí hoy en otra lengua? ¿Qué pasa cuando nos comunicamos en distintos idiomas? ¿Cómo me sentí al aprender una palabra nueva? ¿Cómo nos sentimos al saludar a alguien en su propia lengua? Nos despedimos diciendo "gracias" en una lengua diferente cada uno. (Valoración)' `
  $recArrFull $criArrFull

# ════════════════════════════════════════════════════════════════════
# CONTENIDO 2: Representaciones plásticas espontáneas
# ════════════════════════════════════════════════════════════════════
Crear-Secuencia $ids.cont2 `
  'Pintando con los dedos' `
  'Sesión de pintura libre con témperas y dedos. Trabajamos los colores primarios y la expresión emocional. Enfoque artístico.' `
  'creativa' 4 'mixto' 'bs_10_30' 'false' '' 2 `
  'Preparamos el espacio cubriendo las mesas con periódicos. Cada niño recibe un papel grueso A3 y tres tazones pequeños con témperas amarilla, roja y azul. Ponemos música suave de fondo y los invitamos a pintar libremente con sus dedos, sin pinceles, sintiendo la textura de la pintura. Exploramos sin reglas: hacemos puntos, líneas, manchas, mezclas. (Práctica)' `
  'Conocemos los tres colores primarios: amarillo (como el sol y el plátano), rojo (como el tomate y la sandía), azul (como el cielo y los ríos). Aprendemos que cuando los mezclamos aparecen nuevos colores: amarillo + rojo = naranja, rojo + azul = morado, amarillo + azul = verde. Hacemos un pequeño experimento mezclando los colores en un platito y observamos. (Teoría)' `
  'Cada niño elabora un cuadro de "Mi paisaje favorito" usando solo los colores primarios y sus mezclas. La maestra acompaña sin corregir, animando a usar todos los dedos y a llenar todo el espacio del papel. Al terminar, dejamos secar y armamos una "galería de arte" en la pared del aula con todos los cuadros, cada uno con el nombre del niño debajo. (Producción)' `
  'Reflexionamos en círculo mirando la galería: ¿Cómo se siente pintar con los dedos? ¿Qué color me gustó más usar? ¿Qué representa mi paisaje? ¿Qué cuadro de mis compañeros me llamó la atención y por qué? Cada uno presenta su obra al grupo en una frase. (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont2 `
  'Collage de la naturaleza' `
  'Salimos al patio a recolectar elementos naturales y los combinamos con papel para crear obras de arte. Enfoque productivo y al aire libre.' `
  'productiva' 4 'naturales' 'bs_0_10' 'true' 'Patio o jardín de la unidad educativa para recolectar hojas, ramitas, semillas, piedritas y pétalos.' 3 `
  'Salimos al patio o jardín y exploramos lo que la naturaleza nos da hoy: hojas secas y verdes, ramitas, semillas, flores caídas, piedritas pequeñas, plumitas. Recolectamos en pequeños recipientes y conversamos sobre las formas, tamaños y colores de lo que encontramos. Volvemos al aula y ponemos todo en una mesa grande. (Práctica)' `
  'Aprendemos qué es un "collage": un cuadro hecho con muchos materiales pegados sobre una base. Conocemos a algunos artistas que usan elementos naturales y observamos imágenes de sus obras. Aprendemos las técnicas básicas: elegir, ordenar, pegar con cuidado, dejar espacio entre los elementos. Identificamos las texturas: lisa, rugosa, suave, áspera. (Teoría)' `
  'Cada niño elabora su propio "Collage de la naturaleza" en una hoja de cartulina o cartón reciclado, pegando con goma o pegamento blanco los elementos que recolectó. Pueden hacer formas libres o figuras concretas (un sol con hojas amarillas, un árbol con ramitas, un río con piedritas). Al terminar, escriben su nombre con pintura o lápiz grueso. (Producción)' `
  'Reflexionamos al lado de nuestros collages: ¿Qué elemento natural me gustó más usar? ¿Qué pasó cuando puse colores y texturas juntos? ¿Qué historia cuenta mi collage? ¿Qué aprendí sobre la naturaleza al recolectar y pegar? Compartimos un dato curioso que descubrimos en el patio. (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont2 `
  'Garabatos con historia' `
  'Los niños hacen garabatos libres y luego les ponen historia: identifican formas, les dan nombre, los convierten en cuentos. Enfoque integrado.' `
  'integrada' 4 'basicos' 'bs_0_10' 'false' '' 2 `
  'Cada niño recibe una hoja blanca grande y crayolas de colores. Ponemos música y los invitamos a hacer "garabatos libres": líneas largas, espirales, círculos, puntos, formas que aparezcan en su mente. No hay reglas, solo movimientos. Cuando termina la música, observamos qué dibujó cada uno. (Práctica)' `
  'Conocemos que todos podemos ser artistas: hasta los garabatos tienen significado y nos cuentan cosas. Aprendemos a "ver" formas en los garabatos: un caracol, una nube, una persona, un animal. Cada uno mira su propio garabato y trata de encontrar una forma escondida. La maestra acompaña con preguntas: ¿Y si esta línea fuera el camino de una hormiga? ¿Y si este círculo fuera la luna? (Teoría)' `
  'Cada niño elige una forma de su garabato y la transforma en un dibujo con detalle: agrega ojos, brazos, alas, lo que su imaginación quiera. Después inventa una pequeña historia: ¿quién es? ¿cómo se llama? ¿dónde vive? La maestra escribe la historia debajo del dibujo con dictado. Armamos un "Libro de garabatos con historia" del curso. (Producción)' `
  'Reflexionamos sobre nuestra creación: ¿Qué descubrí en mi garabato? ¿Qué historia inventé? ¿Qué dibujo de mis compañeros me hizo sonreír? ¿Cómo me sentí al imaginar cosas que no estaban planeadas? Cada uno comparte el nombre del personaje que creó. (Valoración)' `
  $recArrFull $criArrFull

# ════════════════════════════════════════════════════════════════════
# CONTENIDO 3: Canciones, rondas y expresiones musicales
# ════════════════════════════════════════════════════════════════════
Crear-Secuencia $ids.cont3 `
  'El gran concierto del aula' `
  'Aprendemos canciones, las cantamos en grupo y elaboramos instrumentos sencillos con material reciclado. Enfoque musical activo.' `
  'ludica' 4 'mixto' 'bs_0_10' 'false' '' 4 `
  'Empezamos el día con una canción tradicional infantil boliviana o universal (la maestra elige una conocida en la región). La cantamos juntos con gestos y palmadas. Después jugamos "Sonidos del cuerpo": chasqueamos los dedos, aplaudimos, golpeamos el pecho, taconeamos los pies. Cada niño propone un sonido y todos lo imitamos formando una pequeña sinfonía corporal. (Práctica)' `
  'Aprendemos qué son los sonidos fuertes y los suaves con ejemplos: el trueno (fuerte), el viento suave (débil), un grito (fuerte), un susurro (débil). Conocemos los instrumentos musicales: los de viento (flauta, quena), los de percusión (tambor, maracas), los de cuerda (guitarra, charango). Escuchamos cómo suena cada uno con audios cortos. (Teoría)' `
  'Elaboramos en grupos instrumentos musicales con material reciclado: maracas con botellas de plástico y semillas, tambores con latas y goma, palitos de lluvia con tubos de cartón y arroz. Decoramos los instrumentos con témperas. Después formamos una "orquesta del aula" y tocamos juntos una canción siguiendo el ritmo que marca la maestra. (Producción)' `
  'Reflexionamos después del concierto: ¿Qué instrumento me gustó más fabricar? ¿Cómo me sentí tocando en la orquesta? ¿Es difícil seguir el ritmo de todos? ¿Qué canción quiero aprender mañana? Guardamos los instrumentos para volver a usarlos. (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont3 `
  'Bailamos los ritmos de Bolivia' `
  'Conocemos ritmos musicales de distintas regiones de Bolivia y bailamos con sus pasos básicos. Enfoque cultural.' `
  'cultural' 4 'mixto' 'bs_0_10' 'false' '' 4 `
  'Escuchamos en clase fragmentos cortos de música de distintas regiones de Bolivia (la maestra elige según contexto): un huayño del altiplano, una saya de los Yungas, una cueca chuquisaqueña, un taquirari del oriente. Cada vez que cambia la música, nos movemos libremente sintiendo el ritmo. Observamos cómo nuestro cuerpo responde distinto a cada música. (Práctica)' `
  'Conocemos las regiones de Bolivia a través de su música: las melodías del altiplano son alegres y rápidas, las del oriente son cálidas y movidas, las de los valles son románticas. Aprendemos un paso sencillo de cada baile con la maestra: caminar al ritmo, dar un salto pequeño, girar con un compañero. Vemos imágenes de cómo se baila en cada región. (Teoría)' `
  'Practicamos un baile sencillo en el patio o aula grande: nos tomamos de las manos formando un círculo y bailamos con los pasos básicos aprendidos. La maestra puede pedir que algunos niños vengan al centro y muestren cómo bailan en su familia. Después, cada niño elabora un dibujo de cómo se ve a sí mismo bailando, con la música que más le gustó. (Producción)' `
  'Reflexionamos sobre el baile: ¿Qué música me hizo sentir alegre? ¿Cuál ritmo conozco de mi familia? ¿Qué pasa cuando bailamos en grupo? ¿Qué ritmo nuevo aprendí hoy? Nos despedimos cantando una canción tradicional sencilla que todos hayan reconocido. (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont3 `
  'Compositores en miniatura' `
  'Inventamos nuestras propias canciones y melodías sencillas usando palabras del aula. Enfoque artístico-creativo.' `
  'creativa' 4 'basicos' 'bs_0_10' 'false' '' 5 `
  'Sentados en círculo, jugamos a "Cómo suena mi nombre": cada niño dice su nombre en distintos tonos (cantando, susurrando, gritando suave, alargando las vocales). El resto del grupo repite. Después jugamos a inventar rimas con palabras del aula: silla-amarilla, mesa-fresa, ventana-mañana. Las rimas se cantan con melodía libre. (Práctica)' `
  'Aprendemos qué es una canción: tiene letra (las palabras) y melodía (los sonidos en orden). Comprendemos que cualquier palabra puede ser parte de una canción si la decimos con ritmo. Conocemos la estructura simple: la canción se repite (estribillo) y tiene partes que cambian (estrofas). Escuchamos una canción conocida señalando las partes. (Teoría)' `
  'En grupos pequeños, inventamos una "Canción del aula" con frases simples: el nombre del curso, lo que hacemos cada día, lo que más nos gusta. La maestra ayuda con la melodía, pero las palabras son de los niños. Cantamos nuestra canción juntos varias veces hasta memorizarla. Cada grupo presenta su canción al resto y aplaudimos. (Producción)' `
  'Reflexionamos: ¿Cómo se siente inventar una canción? ¿Qué palabra de la canción me gusta más? ¿Cuál canción de los otros grupos me gustó más y por qué? ¿Qué canción quiero inventar la próxima vez? Nos despedimos cantando la canción del aula que más nos gustó. (Valoración)' `
  $recArrFull $criArrFull

# ════════════════════════════════════════════════════════════════════
# CONTENIDO 4: Movimiento corporal y desplazamientos
# ════════════════════════════════════════════════════════════════════
Crear-Secuencia $ids.cont4 `
  'El circuito divertido' `
  'Armamos un circuito psicomotor en el patio o aula con estaciones simples. Trabajamos coordinación, equilibrio y desplazamientos. Material accesible.' `
  'ludica' 4 'mixto' 'bs_0_10' 'true' 'Patio de la unidad educativa o aula grande despejada.' 4 `
  'Salimos al patio (o despejamos el aula) y calentamos el cuerpo: estiramos los brazos hacia arriba, abajo, a los lados; movemos la cabeza despacio; saltamos en el lugar 10 veces; corremos suave de un lado al otro. Aprendemos a respirar profundo antes y después del movimiento. Conversamos sobre la importancia de cuidar nuestro cuerpo y no empujar a los compañeros. (Práctica)' `
  'Aprendemos los distintos tipos de desplazamiento mostrando cada uno con el cuerpo: caminar (lento), trotar (medio), correr (rápido), saltar con un pie, saltar con dos pies, gatear, reptar como una serpiente, marchar como soldado. Identificamos qué movimiento usamos en distintas situaciones: caminar a la escuela, correr a un partido, saltar de alegría, reptar para jugar al escondite. (Teoría)' `
  'Armamos un "circuito de aventura" con 5 estaciones usando lo que tengamos: 1) caminar sobre una línea de tiza, 2) saltar con los dos pies sobre 3 aros o círculos dibujados, 3) reptar por debajo de una mesa o cuerda, 4) lanzar una pelota a un balde, 5) correr en zig-zag entre conos o sillas. Cada niño pasa por todo el circuito sin tropezar. Repetimos varias veces. (Producción)' `
  'Reflexionamos sentados en el suelo: ¿Qué estación me gustó más? ¿Cuál fue más difícil? ¿Qué necesité para superar el reto? ¿Cómo se siente mi cuerpo después de moverme? ¿Qué movimiento nuevo aprendí? Hacemos juntos una pequeña meditación respirando profundo para terminar la sesión. (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont4 `
  'Detectives del movimiento' `
  'Observamos cómo se mueven los animales, las personas y los objetos. Investigamos y los imitamos. Enfoque exploratorio.' `
  'investigativa' 4 'basicos' 'bs_0_10' 'false' '' 4 `
  'Convertidos en "Detectives del movimiento", observamos imágenes o videos cortos de cómo se mueven distintos seres: una mariposa volando, un gusano arrastrándose, un sapo saltando, un caballo galopando, una persona caminando, un bebé gateando. Después de observar cada uno, todos juntos imitamos el movimiento, primero despacio y después rápido. (Práctica)' `
  'Aprendemos que cada ser vivo se mueve de manera distinta porque tiene un cuerpo diferente. Las aves vuelan con alas, los peces nadan con aletas, las personas caminamos con dos piernas, los gusanos no tienen patas y se arrastran. Conocemos también el movimiento de cosas que no son seres vivos: el viento sopla, el río fluye, las ramas se mueven con el viento, las ruedas giran. (Teoría)' `
  'En grupos pequeños elaboramos una "Coreografía del bosque": cada grupo elige tres seres o cosas (por ejemplo: el árbol, el viento y un pájaro) y crea una pequeña secuencia de movimientos que represente una historia. Los demás adivinan qué representan. Hacemos también una "Galería de movimientos" donde cada niño es un ser distinto y los demás caminan observando. (Producción)' `
  'Reflexionamos como detectives: ¿Qué descubrí sobre cómo se mueven los seres vivos? ¿Cuál movimiento fue el más difícil de imitar? ¿Cuál fue el más divertido? ¿Por qué los animales se mueven distinto a nosotros? ¿Qué quiero observar mañana en el patio o en casa? (Valoración)' `
  $recArrFull $criArrFull

Crear-Secuencia $ids.cont4 `
  'Mi cuerpo es una orquesta' `
  'Combinamos movimiento, música y arte: bailamos pintando con los pies y las manos. Enfoque integrado equilibrando todas las dimensiones.' `
  'integrada' 6 'mixto' 'bs_10_30' 'false' '' 5 `
  'Preparamos el aula extendiendo papel craft o periódicos grandes en el piso. Cada niño se quita los zapatos y se pone ropa cómoda (con permiso previo de los padres). Calentamos con movimientos suaves al ritmo de la música. Mojamos suavemente las manos o pies con témpera de un color y caminamos, saltamos o nos movemos al ritmo de la música sobre el papel. (Práctica)' `
  'Aprendemos que nuestro cuerpo puede crear arte mientras se mueve, como los pintores que bailan al pintar. Conocemos también que la música cambia nuestro movimiento: con música rápida nos movemos rápido, con música lenta nos movemos lento. Identificamos las partes del cuerpo que dejaron huellas en el papel: las palmas, los dedos, los pies, los talones. (Teoría)' `
  'Cada niño elabora con la maestra su "Cuadro del movimiento": observa las huellas que dejó en el papel y agrega líneas, formas o detalles con pinceles o crayolas para convertirlo en una obra de arte personal. Después armamos una exposición grande en el aula con todos los cuadros pegados juntos formando un mural enorme del curso. (Producción)' `
  'Reflexionamos en círculo después de limpiarnos: ¿Cómo me sentí pintando con todo mi cuerpo? ¿Qué movimientos hice mientras pintaba? ¿Qué descubrí en las huellas que dejé? ¿Cómo se ve el mural grande del aula con todos juntos? ¿Qué movimiento quiero volver a hacer? Nos despedimos abrazando suavemente a un compañero. (Valoración)' `
  $recArrFull $criArrFull

Write-Output ''
Write-Output 'Resumen final Comunidad y Sociedad:'
$verifObj = [PSCustomObject]@{ query = "SELECT enfoque, count(*) AS cant FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id WHERE c.area = 'Comunidad y Sociedad' AND c.nivel = 'Inicial' GROUP BY enfoque ORDER BY enfoque;" }
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($verifObj | ConvertTo-Json)
$r | ForEach-Object { Write-Output ('  ' + $_.enfoque + ': ' + $_.cant) }

$totObj = [PSCustomObject]@{ query = "SELECT count(*) AS sec FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id WHERE c.area = 'Comunidad y Sociedad' AND c.nivel = 'Inicial';" }
$r2 = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($totObj | ConvertTo-Json)
Write-Output ''
Write-Output ('Total secuencias Comunidad y Sociedad: ' + $r2[0].sec)
