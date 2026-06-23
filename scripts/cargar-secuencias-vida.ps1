$token = $env:SUPABASE_ACCESS_TOKEN
$ref = "rxoytgfxibpdzdxgynkb"
$headers = @{ Authorization = "Bearer $token"; "Content-Type" = "application/json; charset=utf-8" }
$uri = "https://api.supabase.com/v1/projects/$ref/database/query"
$ids = Get-Content "C:\Users\king-\OneDrive\Documents\edubol\edumaestro-bolivia\scripts\.ids-vida.json" | ConvertFrom-Json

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
           VALUES ('Inicial', 'Vida Tierra Territorio', 'Práctica', '$tpE', '30 min', '$contId') RETURNING id),
     t AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Vida Tierra Territorio', 'Teoría', '$ttE', '40 min', '$contId') RETURNING id),
     pr AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
            VALUES ('Inicial', 'Vida Tierra Territorio', 'Producción', '$tprE', '60 min', '$contId') RETURNING id),
     v AS (INSERT INTO public.cat_momentos_formativos (nivel, area, momento, texto, duracion_aprox, contenido_id)
           VALUES ('Inicial', 'Vida Tierra Territorio', 'Valoración', '$tvE', '20 min', '$contId') RETURNING id)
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
  try {
    Invoke-RestMethod -Method Post -Uri $uri -Headers $headers -Body ($obj | ConvertTo-Json) | Out-Null
    Write-Output "OK: $titulo"
  } catch {
    Write-Output "ERR: $titulo"
    if ($_.ErrorDetails) { Write-Output ('   ' + $_.ErrorDetails.Message.Substring(0, [Math]::Min(250, $_.ErrorDetails.Message.Length))) }
  }
}

$recArr = "'$($ids.recLav)','$($ids.recDent)','$($ids.recAlim)','$($ids.recSem)','$($ids.recAgua)'"
$criArr = "'$($ids.criSer)','$($ids.criSab)','$($ids.criHac)'"

# ════ CONTENIDO 1: Cuerpo humano e higiene personal ════
Crear $ids.cont1 'Mi cuerpo se mueve y se cuida' `
  'Canciones, juegos del espejo y práctica del lavado de manos en grupo. Aprendizaje alegre del autocuidado.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 2 `
  'Cantamos la canción "Mi cuerpo se mueve así" tocando y nombrando las partes del cuerpo: cabeza, hombros, brazos, manos, piernas, pies. Frente a un espejo grande, identificamos nuestros sentidos: los ojos para ver, los oídos para escuchar, la nariz para oler, la lengua para saborear, la piel para tocar. Jugamos a "Simón dice" con partes del cuerpo: "Simón dice: tócate la nariz". (Práctica)' `
  'Conocemos las partes del cuerpo con una lámina grande y aprendemos por qué cuidamos cada una: lavamos las manos para que no entren microbios, nos cortamos las uñas para evitar suciedad, cepillamos los dientes para tener una sonrisa sana. Aprendemos también los pasos del lavado de manos en una secuencia ilustrada: mojar, jabonar, frotar 20 segundos, enjuagar, secar. (Teoría)' `
  'Practicamos el lavado de manos en grupos rotativos en el lavamanos del aula o con balde y jarra. Cantamos la canción del lavado de manos mientras frotamos 20 segundos. Cada niño elabora también un dibujo de sí mismo señalando las partes del cuerpo que cuida cada día, con flechas y palabras dictadas a la maestra. (Producción)' `
  'Reflexionamos con preguntas sencillas: ¿Qué partes del cuerpo aprendí a cuidar hoy? ¿Cuándo es importante lavarme las manos? ¿Por qué cuido mis dientes? ¿Qué se me hizo difícil? Cada uno se compromete con un hábito nuevo dibujándolo. (Valoración)' `
  $recArr $criArr

Crear $ids.cont1 'Detectives de la salud' `
  'Los niños observan situaciones del día como detectives y descubren qué nos hace bien y qué nos hace mal para la salud. Enfoque exploratorio.' `
  'investigativa' 4 'basicos' 'bs_0_10' 'true' 'Recorrido breve por el patio, baños y cocina/comedor de la unidad educativa.' 2 `
  'Nos convertimos en "Detectives de la salud" con lupas de papel y una libreta de hojas. Recorremos el aula, los baños, el patio y la cocina (si hay) observando: ¿están limpios los espacios? ¿hay jabón en los lavamanos? ¿qué hay en el basurero? ¿cómo nos vemos cuando llegamos en la mañana? Dibujamos en nuestra libreta lo que descubrimos. (Práctica)' `
  'De vuelta al aula, conversamos sobre lo que vimos como detectives. Aprendemos qué cosas nos hacen bien: comer fruta, dormir bien, lavarnos las manos, jugar al aire libre, hacer ejercicio. Y qué cosas nos hacen mal: tocarnos los ojos con manos sucias, comer mucho dulce, no descansar, mojarnos sin secarnos. Hacemos un cuadro grande con dos columnas: "Bien" y "Cuidado". (Teoría)' `
  'Elaboramos en grupos un "Mapa de los lugares saludables" del aula y la unidad educativa: pegamos en una cartulina grande iconos (caritas felices y tristes) en los lugares que vimos. Donde está bien, ponemos cara feliz; donde se puede mejorar, ponemos cara con signo de pregunta. Presentamos el mapa al grupo y proponemos mejoras. (Producción)' `
  'Reflexionamos como detectives sobre nuestro propio cuidado: ¿Qué cosas hago bien para mi salud? ¿Qué necesito mejorar? ¿Qué descubrí en mi recorrido? ¿Qué quiero cambiar mañana? Cada uno elige un hábito a mejorar y lo dibuja en su cuaderno. (Valoración)' `
  $recArr $criArr

Crear $ids.cont1 'El gran libro de mi cuerpo' `
  'Cada niño elabora su libro personal sobre el cuerpo, integrando movimiento, dibujo, escritura y conversación. Enfoque integrado.' `
  'integrada' 4 'mixto' 'bs_10_30' 'false' '' 2 `
  'Sentados en círculo, jugamos a "Mi cuerpo cuenta": cada niño señala una parte del cuerpo y cuenta algo que esa parte puede hacer (ej: "Mis manos pintan", "Mis pies corren", "Mi boca habla"). Conversamos sobre los sentidos haciendo pequeños experimentos: cerramos los ojos y tratamos de adivinar sonidos del aula; olemos especias o frutas; tocamos texturas con los ojos cerrados. (Práctica)' `
  'Aprendemos sobre el cuerpo humano con una "gran lámina del cuerpo" donde la maestra pega tarjetas con nombres de las partes (cabeza, brazo, mano, dedo, pierna, pie, ojo, oreja, nariz, boca). Conocemos las funciones básicas: los huesos nos sostienen, los músculos nos mueven, el corazón bombea sangre, los pulmones nos hacen respirar. Hacemos respiraciones profundas sintiendo nuestro pecho moverse. (Teoría)' `
  'Elaboramos cada niño "El gran libro de mi cuerpo": un cuadernillo de 5 hojas dobladas y cosidas con lana. Página 1 = mi nombre y mi rostro dibujado; Página 2 = mi cuerpo completo con todas las partes señaladas; Página 3 = lo que hago con mis manos; Página 4 = lo que veo, escucho, huelo, toco, saboreo; Página 5 = cómo me cuido cada día. Decoramos con pinturas y crayolas. (Producción)' `
  'Reflexionamos compartiendo nuestros libros en parejas: ¿Qué descubrí sobre mi cuerpo hoy? ¿Qué parte de mi cuerpo me gusta más y por qué? ¿Cómo lo voy a cuidar mejor? ¿Qué quiero contar a mi familia sobre lo que aprendí? Guardamos el libro como un tesoro personal. (Valoración)' `
  $recArr $criArr

# ════ CONTENIDO 2: Alimentación saludable ════
Crear $ids.cont2 'El semáforo de los alimentos' `
  'Clasificamos los alimentos en verde (saludable), amarillo (con moderación) y rojo (poco saludable) con juegos y dramatización. Diversión y aprendizaje.' `
  'ludica' 4 'mixto' 'bs_0_10' 'false' '' 3 `
  'Sentados en círculo, jugamos al "Semáforo de los alimentos": la maestra muestra una imagen o foto de un alimento (manzana, gaseosa, plátano, golosina, agua, papa frita, leche, helado). Los niños responden con gestos: brazos arriba = verde (saludable), brazos abiertos = amarillo (a veces), brazos abajo = rojo (mejor evitar). Conversamos por qué clasificamos así cada uno. (Práctica)' `
  'Aprendemos qué hace que un alimento sea saludable: nos da energía, nos hace crecer, nos protege de enfermedades. Conocemos los grupos de alimentos: frutas y verduras (vitaminas), cereales como la quinua y la papa (energía), carnes y huevos (proteínas), lácteos (calcio para los huesos), agua (lo más importante). Identificamos los alimentos producidos en nuestra región. (Teoría)' `
  'Elaboramos en grupos un "Plato saludable boliviano" en plato de cartón pegando recortes o dibujos: la mitad del plato con frutas y verduras de la región, un cuarto con cereales como quinua o papa, un cuarto con proteínas (huevo, pollo, queso). Hacemos también un "semáforo" grande de cartulina pegando los alimentos en su color correspondiente. (Producción)' `
  'Reflexionamos: ¿Qué alimentos voy a comer más desde hoy? ¿Cuál me gusta más de los saludables? ¿Qué le voy a contar a mi mamá o papá sobre los alimentos? ¿Por qué cuidamos lo que comemos? Cada uno elige un alimento saludable nuevo que quiere probar esta semana. (Valoración)' `
  $recArr $criArr

Crear $ids.cont2 'Mini huerto del aula' `
  'Plantamos semillas en vasitos y cuidamos un mini huerto durante el trimestre. Aprendizaje productivo y a largo plazo.' `
  'productiva' 6 'naturales' 'bs_10_30' 'true' 'Patio o jardín de la unidad educativa para conseguir tierra y observar el sol.' 3 `
  'Conversamos sobre de dónde vienen los alimentos que comemos: ¿el plátano nace en el árbol o en la tierra? ¿el huevo viene de las gallinas o de las vacas? ¿la papa crece bajo la tierra? Salimos al patio o jardín con baldes pequeños y recolectamos tierra fértil. Recolectamos también semillas: habas, frejoles, lentejas, lechuga, rabanitos. Lavamos nuestros vasitos descartables o reciclados (botellas cortadas). (Práctica)' `
  'Aprendemos qué necesita una planta para crecer: agua (no mucha), tierra, sol y aire. Conocemos las partes de la semilla y cómo se transforma en planta: primero germina (sale una raíz pequeña), luego brota (aparecen las hojas), después crece (más hojas y tallo), finalmente da fruto. Vemos un video corto o láminas del ciclo de una planta. (Teoría)' `
  'Cada niño siembra su propia semilla: pone tierra hasta la mitad del vasito, coloca 2 semillas, las cubre con poca tierra, las riega con tapita de agua y las pone cerca de la ventana. Pegamos en cada vasito un papelito con el nombre del niño y la fecha. Diseñamos en el aula la "Esquina del mini huerto" donde guardamos todos los vasitos. Hacemos un calendario para que cada día un niño riegue las plantas. (Producción)' `
  'Reflexionamos sobre nuestro huerto: ¿Qué semilla puse en mi vasito? ¿Qué necesita mi planta para crecer? ¿Qué responsabilidad tengo yo con ella? ¿Cómo me siento siendo el guardián de una planta? ¿Cuándo creemos que aparecerá la primera hojita? Observaremos durante las próximas semanas el crecimiento. (Valoración)' `
  $recArr $criArr

Crear $ids.cont2 'Los alimentos de mi tierra' `
  'Conversamos con familias sobre comidas tradicionales de la comunidad. Investigamos la diversidad alimentaria boliviana. Enfoque cultural.' `
  'cultural' 4 'mixto' 'bs_10_30' 'false' '' 4 `
  'Conversamos en círculo sobre las comidas que hace nuestra familia: ¿Qué comida le hace mi mamá o abuela? ¿Cuál es mi comida favorita? ¿Qué frutas y verduras crecen en nuestra región? Cada niño comparte un dato. Pedimos previamente (con un mensaje a las familias) que envíen una pequeña muestra o foto de un alimento típico para mostrar a los compañeros. (Práctica)' `
  'Aprendemos sobre la diversidad de alimentos de Bolivia mostrando imágenes o muestras reales: del altiplano (papa, quinua, chuño, cebada), de los valles (maíz, durazno, manzana, tomate), del oriente (yuca, plátano, arroz, naranja), del Chaco (sandía, miel, pescado de río). Cada región tiene sus comidas tradicionales: api con pastel, sopa de quinua, sonso de yuca, locro. Conocemos cómo los pueblos originarios cuidan y siembran sus alimentos. (Teoría)' `
  'Elaboramos en grupos un "Recetario ilustrado de mi familia": cada niño dibuja un plato que prepara su familia y describe (con dictado a la maestra) qué ingredientes lleva. Juntamos los dibujos en un álbum del curso titulado "Las comidas que nos unen". Si es posible, invitamos a una mamá, papá o abuelo a contar una receta tradicional. (Producción)' `
  'Reflexionamos sobre nuestras comidas: ¿Qué aprendí de los alimentos de Bolivia? ¿Qué comida nueva conozco gracias a mis compañeros? ¿Qué le voy a contar a mi familia? ¿Por qué es importante cuidar nuestras semillas y alimentos? Cantamos una canción sobre la comida y los alimentos. (Valoración)' `
  $recArr $criArr

# ════ CONTENIDO 3: Cuidado del agua y la Madre Tierra ════
Crear $ids.cont3 'Las gotas viajeras' `
  'Aprendemos el ciclo del agua a través de juegos de roles donde los niños son gotas que viajan por la naturaleza.' `
  'ludica' 4 'basicos' 'bs_0_10' 'false' '' 4 `
  'Jugamos al juego de "Las gotas viajeras": cada niño es una gotita de agua y la maestra dirige el viaje. "Estamos en el río, fluyendo" (caminamos juntos en una línea). "Sale el sol y nos evaporamos" (subimos los brazos despacio). "Subimos a una nube" (nos juntamos en grupo). "Cae lluvia" (saltamos en el lugar). "Volvemos al río" (caminamos de nuevo en línea). Repetimos varias veces el ciclo. (Práctica)' `
  'Aprendemos qué es el ciclo del agua con una lámina o video corto: el agua del río o lago se evapora con el sol y sube al cielo, forma nubes, cuando hay muchas nubes cae como lluvia o nieve, vuelve al río y se repite. Conocemos que el agua es la misma desde hace miles de años, no se crea ni se destruye, solo viaja. Identificamos las formas del agua: líquida (río), sólida (hielo), gaseosa (vapor). (Teoría)' `
  'Elaboramos en grupos un "Mural del ciclo del agua" en cartulina grande: dibujamos un río o lago abajo, un sol arriba con flechas que suben (evaporación), nubes en lo alto, lluvia que cae (gotas) y el río que recibe el agua. Cada niño pega su gotita de papel con su nombre en alguna parte del ciclo. Hacemos también un pequeño experimento: ponemos agua en un platito al sol y observamos que se va secando. (Producción)' `
  'Reflexionamos como gotas viajeras: ¿Por dónde viaja el agua en su ciclo? ¿Qué pasa si no hay lluvia? ¿Por qué tengo que cuidar el agua si nunca se acaba? ¿Cómo cuida mi familia el agua en casa? Cada uno se compromete con una acción para cuidar el agua. (Valoración)' `
  $recArr $criArr

Crear $ids.cont3 'Cuidamos nuestra agua' `
  'Acciones concretas en el aula y la escuela para ahorrar y cuidar el agua. Elaboración de carteles y acciones reales. Enfoque productivo.' `
  'productiva' 4 'basicos' 'bs_0_10' 'true' 'Recorrido por los lavamanos, baños y cocina de la unidad educativa para detectar dónde se gasta agua.' 4 `
  'Conversamos en el aula: ¿Para qué usamos el agua todos los días? Los niños responden: para tomar, para lavarme la cara, para bañarme, para lavar la ropa, para regar las plantas. Después salimos en grupo a recorrer la unidad educativa y observamos los lugares donde se usa el agua: lavamanos, baños, cocina, jardín. Detectamos: ¿hay alguna llave que gotee? ¿se cierra bien? ¿se gasta mucha agua? (Práctica)' `
  'Aprendemos por qué el agua es valiosa: no todas las personas en el mundo tienen agua limpia para tomar, hay lugares donde escasea, los ríos se secan si no los cuidamos. Conocemos acciones simples para cuidar el agua: cerrar la llave cuando me enjabono, no jugar con el agua del lavamanos, reportar las llaves que gotean, recoger agua de lluvia para regar las plantas, no botar basura al río o al desagüe. (Teoría)' `
  'Elaboramos en grupos carteles con dibujos y palabras simples para pegar en los lugares del agua de la escuela: "Cierra la llave después de usar" para los lavamanos, "Bota la basura aquí, no en el inodoro" para los baños, "Riega con poca agua" para el jardín. Cada grupo presenta su cartel y lo pegamos en el lugar correspondiente. Elegimos cada semana "Guardianes del agua" del aula. (Producción)' `
  'Reflexionamos sobre nuestro trabajo: ¿Qué acciones puedo hacer en mi casa para cuidar el agua? ¿Por qué mis carteles son importantes para la escuela? ¿Cómo voy a recordar cerrar la llave? ¿Qué pasa con el agua si nadie la cuida? Hacemos juntos la promesa del agua: yo voy a cuidar el agua porque... y cada uno completa la frase. (Valoración)' `
  $recArr $criArr

Crear $ids.cont3 'Murales de la Madre Tierra' `
  'Sesión creativa de arte donde elaboramos murales colectivos sobre la naturaleza y nuestro compromiso con ella. Enfoque artístico.' `
  'creativa' 4 'mixto' 'bs_10_30' 'false' '' 5 `
  'Conversamos sobre la "Madre Tierra" en círculo: ¿Qué nos da la tierra? Los niños responden: alimentos, agua, árboles, flores, animales, aire, casa. Salimos al patio si es posible o miramos por la ventana y observamos los árboles, el cielo, los pájaros. Recolectamos elementos pequeños que podamos usar en el arte: hojas caídas, ramitas, piedritas, pétalos. (Práctica)' `
  'Conocemos qué es la "Madre Tierra" o "Pachamama" (palabra que muchos pueblos de Bolivia usan): la tierra que nos sostiene, nos da vida y todos somos parte de ella. Aprendemos que cuidar la Madre Tierra es cuidarnos a nosotros mismos. Identificamos lo que la cuida (sembrar árboles, no botar basura, ahorrar agua) y lo que la daña (basura, humo, quemas, contaminación). Observamos arte hecho con elementos naturales. (Teoría)' `
  'Elaboramos en grupos pequeños murales colectivos sobre la Madre Tierra. Cada grupo recibe un papel grande y elige un tema: el bosque, el río, el cielo, el huerto. Pintamos con témperas, pegamos los elementos naturales recolectados y dibujamos también nuestras manos como "guardianas" de la Tierra. Al final, unimos todos los murales en una gran pared del aula formando un mural enorme con el título "Cuidamos la Madre Tierra". (Producción)' `
  'Reflexionamos frente al mural grande: ¿Qué representa mi parte del mural? ¿Cómo me siento siendo guardián de la Tierra? ¿Qué quiero hacer mañana para cuidarla? ¿Por qué es importante que los niños cuidemos la naturaleza? Cantamos juntos una canción sobre el respeto a la tierra. (Valoración)' `
  $recArr $criArr

Write-Output ''
Write-Output 'Vida Tierra Territorio: 9 secuencias creadas'
