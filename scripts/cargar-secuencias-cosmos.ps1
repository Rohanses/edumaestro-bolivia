$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"
$ids = Get-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-cosmos.json" | ConvertFrom-Json

function Sql($desc, $sql) {
  $obj = [PSCustomObject]@{ query = $sql }
  try {
    $r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($obj | ConvertTo-Json)
    Write-Output "OK: $desc"
    return $r
  } catch {
    Write-Output "ERR: $desc"
    if ($_.ErrorDetails) { Write-Output ('     ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(300, $_.ErrorDetails.Message.Length))) }
    return $null
  }
}

# Helper para insertar 4 momentos y una secuencia
function Crear-Secuencia($contenidoId, $titulo, $descCorta, $enfoque, $duracion, $matNivel, $costo, $salirAula, $fueraDesc, $mesSug,
                         $textoPractica, $textoTeoria, $textoProduccion, $textoValoracion,
                         $recursoIds, $criterioIds) {
  $textoPracticaEsc = $textoPractica.Replace("'", "''")
  $textoTeoriaEsc = $textoTeoria.Replace("'", "''")
  $textoProduccionEsc = $textoProduccion.Replace("'", "''")
  $textoValoracionEsc = $textoValoracion.Replace("'", "''")

  $sql = @"
WITH p AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Cosmos y Pensamiento', 'Práctica', '$textoPracticaEsc', '30 min', '$contenidoId') RETURNING id),
     t AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Cosmos y Pensamiento', 'Teoría', '$textoTeoriaEsc', '40 min', '$contenidoId') RETURNING id),
     pr AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
            VALUES ('Inicial', 'Cosmos y Pensamiento', 'Producción', '$textoProduccionEsc', '60 min', '$contenidoId') RETURNING id),
     v AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Cosmos y Pensamiento', 'Valoración', '$textoValoracionEsc', '20 min', '$contenidoId') RETURNING id)
INSERT INTO public.cat_secuencias_didacticas
  (contenido_id, titulo, descripcion_corta, enfoque, duracion_periodos, materiales_nivel, costo_aprox,
   requiere_salir_aula, fuera_aula_descripcion, estacion_mes_sugerido,
   practica_id, teoria_id, produccion_id, valoracion_id, recursos_sugeridos, criterios_sugeridos)
SELECT '$contenidoId', '$($titulo.Replace("'","''"))', '$($descCorta.Replace("'","''"))', '$enfoque', $duracion, '$matNivel', '$costo',
       $salirAula, '$($fueraDesc.Replace("'","''"))', $(if ($mesSug -eq 'NULL') {'NULL'} else {$mesSug}),
       (SELECT id FROM p), (SELECT id FROM t), (SELECT id FROM pr), (SELECT id FROM v),
       ARRAY[$recursoIds]::uuid[],
       ARRAY[$criterioIds]::uuid[]
RETURNING id, titulo;
"@
  Sql "Secuencia: $titulo" $sql | Out-Null
}

# ════════════════════════════════════════════════════════════════════
# CONTENIDO 1: "Mi derecho a la identidad: mi nombre, mi familia y mi autoestima"
# ════════════════════════════════════════════════════════════════════

$recArrCosmos = "'$($ids.recTarj)','$($ids.recCar)','$($ids.recTit)','$($ids.recAgu)'"
$criArrCosmos = "'$($ids.criSer)','$($ids.criSab)','$($ids.criHac)'"

# ── Secuencia 1.1: LÚDICA - "Mi nombre, mi historia" ──
Crear-Secuencia $ids.cont1 `
  'Mi nombre, mi historia' `
  'Rondas, juego de Simón pide y dramatización con títeres para que cada niño se reconozca y reconozca al otro. Material básico de aula.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 2 `
  'Nos organizamos en ronda y jugamos a "Hola, hola, hola, ¿cómo estás?" invitando a cada niño y niña a saludarse por su nombre con gestos y movimientos del cuerpo. Jugamos a "Simón pide" (juego simbólico): "pido ayuda", "pido agua", "pido ir al baño". Caminamos por el aula y al escuchar nuestro nombre levantamos las manos y decimos "¡Aquí estoy!" reforzando nuestra identidad personal y el reconocimiento del otro. (Práctica)' `
  'Conocemos, mediante un cuento y dramatización con títeres, las normas de convivencia armónica en el aula: saludar y despedirse, usar palabras amables, expresar lo que sentimos. Aprendemos con imágenes a identificar acciones que favorecen la convivencia y acciones que la dificultan (gritar, no respetar). Observamos un video corto que muestre respeto y orden en el aula. (Teoría)' `
  'Elaboramos en grupos un "Cuadro del comportamiento" del aula con dibujos y caritas de emociones. Cada niño y niña pega su foto o dibujo en una cartulina y agrega una característica especial que lo hace único. Construimos colectivamente el "Acuerdo de convivencia" del curso, eligiendo 3 normas con dibujos para colocar en la pared del aula. (Producción)' `
  'Reflexionamos en círculo y respondemos: ¿Qué aprendí sobre mi nombre y mi familia? ¿Cómo me sentí al saludar a mis compañeros? ¿Qué hice hoy para cuidar a mis amigos del aula? ¿Qué dificultades tuve al compartir con los demás? Expresamos cómo nos sentimos usando las caritas de emociones. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ── Secuencia 1.2: MATERIAL CONCRETO - "Álbum familiar" ──
Crear-Secuencia $ids.cont1 `
  'Álbum familiar' `
  'Cada niño trae una foto o dibujo de su familia y un objeto significativo. Elaboramos un álbum personal con técnicas plásticas y compartimos historias.' `
  'material_concreto' 4 'mixto' 'bs_0_10' 'false' '' 2 `
  'Recibimos a los niños y niñas pidiéndoles que muestren la foto o dibujo de su familia que trajeron de casa (acordado con anticipación con padres). Cada uno presenta su foto al grupo diciendo: "Yo soy ___, esta es mi familia, mi mamá se llama ___, mi papá ___, mis hermanos ___". Tocamos un objeto significativo (juguete, prenda tradicional, fotografía de un viaje) y compartimos su historia. (Práctica)' `
  'Conocemos qué es la identidad personal con láminas sencillas: nombre, apellido, edad, familia, lengua, lugar donde vivo. Aprendemos a diferenciar a los miembros de la familia (mamá, papá, hermanos, abuelos, tíos, primos) y los roles que cada uno cumple sin estereotipos. Identificamos las diversas formas de familia (con uno o dos padres, con abuelos, con tíos) reconociendo que todas son valiosas. (Teoría)' `
  'Elaboramos en hojas blancas tamaño A4 un "Álbum de mi vida" de 4 páginas: Página 1 = mi nombre y mi rostro dibujado, Página 2 = mi familia, Página 3 = mi casa y mi comunidad, Página 4 = lo que más me gusta hacer. Decoramos con témperas, lápices de colores, recortes y pegatinas. Cosemos las páginas con lana o las grapamos formando un cuadernillo. (Producción)' `
  'Mostramos nuestro álbum al grupo en círculo y respondemos: ¿Qué fue lo que más me gustó dibujar? ¿Qué aprendí sobre mi familia? ¿Qué me hace especial y diferente a los demás? ¿Qué pude hacer hoy que antes no podía? Guardamos el álbum como un tesoro personal para volver a verlo en otros trimestres. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ── Secuencia 1.3: INVESTIGATIVA - "Caja del yo soy único" ──
Crear-Secuencia $ids.cont1 `
  'Caja del yo soy único' `
  'Cada niño explora una caja sorpresa con espejo y preguntas. Investigan qué los hace únicos y construyen su propia caja personal. Enfoque exploratorio.' `
  'investigativa' 4 'basicos' 'bs_0_10' 'false' '' 2 `
  'Exploramos en pequeños grupos una "Caja sorpresa" preparada por la maestra que contiene: un espejo pequeño, fotos diversas de niños de distintas culturas bolivianas, tarjetas con preguntas ilustradas (¿de qué color son tus ojos? ¿qué te hace reír? ¿quién vive contigo en casa?). Cada niño se mira en el espejo y describe lo que ve. Conversamos en círculo sobre las semejanzas y diferencias entre nosotros. (Práctica)' `
  'Aprendemos con imágenes y palabras qué significa ser "único": tener un nombre, una historia, gustos propios, una familia, una forma especial de pensar y sentir. Conocemos que aunque todos somos diferentes (estatura, color de cabello, lengua materna, lugar de nacimiento), todos tenemos los mismos derechos en el aula y en la comunidad. Identificamos características visibles e invisibles que nos definen. (Teoría)' `
  'Construimos cada niño su "Caja del yo soy único" usando una caja de zapatos, una cajita de cartón o un sobre grande. Dentro colocamos: un dibujo de nosotros mismos, una tarjeta con nuestro nombre, una foto o recuerdo familiar, un objeto que represente algo que nos gusta hacer (un balón, un libro, una crayola, etc.). Decoramos la caja con nuestros colores favoritos. (Producción)' `
  'Compartimos las cajas en grupos pequeños y respondemos: ¿Qué descubrí sobre mí mismo hoy? ¿Qué cosa nueva aprendí de un compañero? ¿Qué hace especial a mi caja y a la de mis amigos? ¿En qué nos parecemos y en qué somos diferentes? Guardamos la caja en un rincón del aula para volver a explorarla. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ════════════════════════════════════════════════════════════════════
# CONTENIDO 2: "Relaciones interpersonales y valores sociocomunitarios"
# ════════════════════════════════════════════════════════════════════

# ── Secuencia 2.1: LÚDICA - "El tren de la amistad" ──
Crear-Secuencia $ids.cont2 `
  'El tren de la amistad' `
  'Juegos cooperativos, rondas y dinámicas grupales para vivenciar el respeto, la solidaridad y la inclusión. Sin material costoso.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 3 `
  'Formamos un "tren" agarrándonos por los hombros y recorremos el aula y el patio cantando: "Un, dos, tres, el tren va a pasar, quien se quede solo se va a quedar". Cuando el tren se detiene, abrazamos a un compañero diciendo algo bueno de él: "Eres divertido", "Me gusta jugar contigo", "Eres mi amigo". Jugamos también a "la silla amiga": cuando se acaban las sillas, en vez de eliminar, nos sentamos en las faldas de un compañero. (Práctica)' `
  'Conocemos los valores sociocomunitarios con un cuento ilustrado y representamos cada valor con un gesto: respeto (manos en el corazón), solidaridad (manos extendidas para ayudar), honestidad (mano en la boca diciendo la verdad), empatía (manos en los ojos de otro), amistad (abrazo), inclusión (círculo con todos dentro). Aprendemos palabras mágicas: "por favor", "gracias", "disculpa", "te ayudo". (Teoría)' `
  'Construimos en grupos un "Mural de los valores" con cartulina grande. Cada grupo dibuja una situación cotidiana que muestre un valor: un niño compartiendo su merienda (solidaridad), una niña ayudando a una compañera caída (empatía), un grupo jugando con un compañero nuevo (inclusión). Pegamos el mural en la pared del aula y le damos un título inventado por los niños. (Producción)' `
  'Reflexionamos en círculo de la amistad: ¿Qué valor practiqué hoy con mis compañeros? ¿Cómo me sentí cuando me abrazaron en el tren? ¿Qué hice por un amigo hoy? ¿Qué pude hacer mejor? Cada uno elige un valor y se compromete a practicarlo durante toda la semana. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ── Secuencia 2.2: CULTURAL - "Ayni en el aula" ──
Crear-Secuencia $ids.cont2 `
  'Ayni en el aula' `
  'Aprendemos el principio del Ayni (reciprocidad) a través de tareas comunitarias rotativas y trabajos colectivos. Incorpora saberes andinos.' `
  'cultural' 4 'naturales' 'bs_0_10' 'false' '' 3 `
  'Sentados en círculo en el aguayo, conversamos con los niños: "¿Quién nos ayuda en casa cuando estamos enfermos?", "¿Qué hacemos por nuestros papás y abuelos?", "¿Qué hacemos los amigos cuando alguien necesita?". Conocemos la palabra "Ayni" (ayuda recíproca) que viene de nuestros abuelos y abuelas. Practicamos: cada uno ayuda al compañero de al lado a ordenar sus cosas, atarse el zapato o colorear su dibujo. (Práctica)' `
  'Aprendemos qué es el Ayni con un relato breve sobre cómo en las comunidades andinas todos se ayudan en la siembra, la cosecha, la construcción de casas, las fiestas y los velorios. Identificamos los valores que se practican en la comunidad: ayuda mutua, respeto a los mayores, cuidado de los más pequeños, complementariedad entre hombres y mujeres. Conversamos sobre cómo podemos vivir el Ayni en el aula. (Teoría)' `
  'Organizamos el "Aula del Ayni": elaboramos un calendario semanal con dibujos donde se rotan las "comisiones de ayuda": comisión del aseo (barrer y ordenar), comisión del cariño (saludar y dar abrazos a los compañeros), comisión de la naturaleza (regar las plantas), comisión de la alegría (proponer canciones y juegos). Cada niño tiene su tarjeta con foto que se mueve cada semana. (Producción)' `
  'Reflexionamos al final de la semana sentados en el aguayo: ¿Qué tarea de ayuda hice esta semana? ¿Cómo me sentí ayudando a los demás? ¿Cómo me sentí cuando me ayudaron? ¿Qué aprendí del Ayni? ¿Cómo puedo practicar el Ayni en mi casa? Cantamos juntos una canción de reciprocidad. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ── Secuencia 2.3: INVESTIGATIVA - "Detectives de valores" ──
Crear-Secuencia $ids.cont2 `
  'Detectives de valores' `
  'Los niños observan situaciones en el aula y en el recreo como detectives, identificando valores que se practican o no. Enfoque exploratorio.' `
  'investigativa' 4 'basicos' 'bs_0_10' 'true' 'Recorrido por el patio, biblioteca y dirección de la unidad educativa.' 4 `
  'Nos transformamos en "Detectives de los valores" con una lupa de papel y una libreta de hojas con dibujos. Recorremos el aula, el patio y otros espacios de la unidad educativa observando situaciones: ¿quién está compartiendo? ¿quién ayuda a otro? ¿alguien necesita ayuda y nadie se da cuenta? ¿cómo se sienten los niños en el recreo? Anotamos con dibujos lo que descubrimos. (Práctica)' `
  'De regreso al aula, conversamos sobre lo que vimos como detectives. Aprendemos los valores opuestos: respeto vs. burla, solidaridad vs. egoísmo, honestidad vs. mentira, amistad vs. rechazo. Comprendemos qué situaciones producen alegría y cuáles producen tristeza en los demás. Hacemos un cuadro grande de "valores que vimos" y "actitudes que cambiar". (Teoría)' `
  'Elaboramos en grupos pequeños un "Plan de mejora del aula": cada grupo dibuja en una cartulina dos acciones concretas que vamos a hacer para que nuestro curso sea más amable y solidario. Por ejemplo: "Saludar a todos cuando llegamos", "Invitar a jugar al que está solo", "No reírnos cuando alguien se equivoca". Presentamos el plan al grupo. (Producción)' `
  'Reflexionamos como detectives sobre nuestro propio comportamiento: ¿Practiqué algún valor hoy en el aula? ¿Vi a algún compañero practicar valores? ¿Qué me hizo sentir bien con los demás? ¿En qué necesito mejorar mañana? Pegamos en la pared el plan de mejora y nos comprometemos a revisarlo cada semana. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ════════════════════════════════════════════════════════════════════
# CONTENIDO 3: "Convivencia armónica y autonomía"
# ════════════════════════════════════════════════════════════════════

# ── Secuencia 3.1: LÚDICA - "Yo decido, yo me cuido" ──
Crear-Secuencia $ids.cont3 `
  'Yo decido, yo me cuido' `
  'Juegos de roles y canciones para practicar la toma de decisiones cotidianas y el autocuidado en el aula. Enfoque alegre y participativo.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 4 `
  'Jugamos al "Semáforo de las decisiones": cuando la maestra muestra una cartulina verde, los niños hacen algo que está bien (compartir, ayudar, ordenar); cuando muestra la roja, hacen algo que no está bien (empujar, gritar, romper) y luego cambian la acción. Cantamos la canción "Yo decido, yo me cuido" con gestos para acciones simples: lavarme las manos, ordenar mis juguetes, decir lo que siento. (Práctica)' `
  'Aprendemos con marionetas que cada uno puede tomar decisiones pequeñas pero importantes cada día: qué juguete elegir, con quién jugar, cuándo pedir ayuda, cuándo decir "no me gusta". Conocemos las normas de convivencia del aula con dibujos: hablar con voz suave, esperar mi turno, cuidar los materiales, ir solo al baño. Repetimos las normas en coro como una canción. (Teoría)' `
  'Elaboramos en parejas un "Mapa del aula" en cartulina señalando los rincones: rincón de los libros, rincón de los juguetes, rincón del aseo, rincón de la naturaleza. Cada pareja dibuja con flechas el camino correcto para llegar y un acuerdo escrito con dibujos de cómo usar cada rincón. Pegamos los mapas en la pared. (Producción)' `
  'Reflexionamos sentados en círculo con caritas de emoción: ¿Qué decisión buena tomé hoy? ¿En qué rincón del aula me gusta más estar? ¿A qué compañero ayudé hoy? ¿Qué quiero hacer mejor mañana? Cada uno se compromete con una pequeña meta dibujándola en su cuaderno. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ── Secuencia 3.2: PRODUCTIVA - "Mi escuelita ordenada" ──
Crear-Secuencia $ids.cont3 `
  'Mi escuelita ordenada' `
  'Los niños participan activamente en organizar el aula y elaborar las herramientas de convivencia: pizarra de turnos, mural de acuerdos, contenedores.' `
  'productiva' 6 'mixto' 'bs_10_30' 'false' '' 4 `
  'Conversamos sobre cómo está nuestra aula ahora mismo: ¿está ordenada? ¿hay materiales bien guardados? ¿cómo nos sentimos en este espacio? Observamos juntos qué necesitamos mejorar. Hacemos una lista con dibujos: "queremos un lugar para los cuadernos", "queremos un cartel con las normas", "queremos un calendario". (Práctica)' `
  'Aprendemos los conceptos de orden, responsabilidad compartida y autonomía. Conocemos cómo se organizan las comunidades indígenas: cada persona tiene una responsabilidad (autoridad, cocinero, sembrador) pero todos cuidan el bien común. Aprendemos sobre la "minga" o trabajo colectivo. Identificamos qué responsabilidades pueden asumir los niños en el aula. (Teoría)' `
  'Elaboramos por grupos las herramientas de convivencia del aula: Grupo 1 = pizarra de turnos (con tarjetas para cada niño rotando responsabilidades), Grupo 2 = mural de acuerdos (3 normas dibujadas en cartulina grande), Grupo 3 = contenedores de materiales (cajas decoradas para guardar pinturas, libros, juguetes), Grupo 4 = calendario semanal con dibujos. Instalamos todo en el aula. (Producción)' `
  'Reflexionamos como pequeños constructores de nuestra aula: ¿Qué construimos hoy juntos? ¿Qué rol cumplí en mi grupo? ¿Cómo me sentí ayudando a organizar el aula? ¿Qué responsabilidad quiero asumir esta semana? ¿Por qué es importante que cada uno aporte? Cada niño elige una responsabilidad de la pizarra de turnos para esta semana. (Valoración)' `
  $recArrCosmos $criArrCosmos

# ── Secuencia 3.3: INTEGRADA - "El cuento de Wari el quirquincho" ──
Crear-Secuencia $ids.cont3 `
  'El cuento de Wari el quirquincho' `
  'Cuento andino sobre la convivencia y la autonomía, con actividades de comprensión, dramatización y reflexión personal. Equilibra todos los enfoques.' `
  'integrada' 4 'basicos' 'bs_0_10' 'false' '' 4 `
  'Nos sentamos en el aguayo y escuchamos el cuento de Wari, un quirquinchito que vive en el altiplano y que aprende a tomar decisiones para cuidarse, ayudar a su familia y convivir con los otros animales (vicuñas, llamas, pájaros). Mientras escuchamos, hacemos los sonidos de cada animal y los movimientos del cuento. (Práctica)' `
  'Conversamos sobre el cuento: ¿qué decisión buena tomó Wari? ¿qué pasó cuando no respetó a los otros animales? ¿cómo aprendió a convivir? Aprendemos los conceptos de autonomía (yo puedo decidir y hacer cosas por mí mismo), responsabilidad (cuidar lo que es de todos) y convivencia (vivir en armonía). Conectamos el cuento con nuestra vida en el aula. (Teoría)' `
  'Dramatizamos el cuento por grupos: cada grupo elige un fragmento y lo representa con disfraces sencillos hechos de papel y cinta (orejas de quirquincho, lana de llama, plumas de pájaro). Después, en otro grupo, elaboramos un dibujo grande del altiplano con todos los animales del cuento y agregamos a nuestro propio personaje "yo, niño/a del aula" practicando la armonía. (Producción)' `
  'Reflexionamos con el cuento: ¿Qué aprendí del quirquincho Wari? ¿Cuándo tomo yo decisiones como Wari en mi casa o en la escuela? ¿En qué me parezco a Wari? ¿Qué quiero aprender de él? Cada niño elige una "promesa de Wari" dibujándola: "Yo voy a..." y la pegamos en el aula al lado del aguayo. (Valoración)' `
  $recArrCosmos $criArrCosmos

# Verificación final
Write-Output ''
Write-Output 'Resumen final Cosmos y Pensamiento:'
$verifObj = [PSCustomObject]@{ query = "SELECT contenido_id, count(*) AS secuencias FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id WHERE c.area = 'Cosmos y Pensamiento' AND c.nivel = 'Inicial' GROUP BY contenido_id;" }
$r = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($verifObj | ConvertTo-Json)
$r | ForEach-Object { Write-Output ('  contenido ' + $_.contenido_id.Substring(0,8) + ': ' + $_.secuencias + ' secuencias') }

$totalObj = [PSCustomObject]@{ query = "SELECT count(*) AS secuencias_total, (SELECT count(*) FROM public.cat_momentos_formativos WHERE area = 'Cosmos y Pensamiento' AND nivel = 'Inicial') AS momentos_total FROM public.cat_secuencias_didacticas s JOIN public.cat_contenidos c ON c.id = s.contenido_id WHERE c.area = 'Cosmos y Pensamiento' AND c.nivel = 'Inicial';" }
$r2 = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($totalObj | ConvertTo-Json)
Write-Output ''
Write-Output ('Total secuencias: ' + $r2[0].secuencias_total)
Write-Output ('Total momentos: ' + $r2[0].momentos_total)
