/**
 * Lo que el maestro necesita EN LA CANCHA, por familia de guías (pedido del
 * usuario, 02-10-2026: «mejora la guía del maestro lo más posible, empezando por
 * Educación Física»).
 *
 * POR QUÉ. La guía decía qué hacer y cuánto tiempo, pero no qué llevar, cómo
 * corregir ni qué hacer con quien no puede o con quien ya lo logró. Eso es lo
 * que se decide de pie, con 35 niños delante:
 *
 *   · material: qué llevar y cuánto, según cuántos son (se prepara antes);
 *   · claves: lo que se dice al enseñar el gesto, en palabras de niño;
 *   · errores: el error que más se ve y cómo se corrige en el momento;
 *   · más fácil / más difícil: la misma tarea para el que no llega y para el
 *     que ya la domina, sin sacar a nadie de la actividad;
 *   · seguridad: lo que se revisa antes de empezar.
 *
 * Es por familia y no por clase: las 12 familias cubren las 138 guías y los
 * gestos se repiten dentro de cada una. Lo propio de una clase sigue en su guía.
 */

/** Cuántos de algo, según cuántos estudiantes y de a cuántos lo comparten. */
const cada = (n, porCada, minimo = 1) => Math.max(minimo, Math.ceil((n || 30) / porCada))

const SEGURIDAD_COMUN = [
  'Revisa la cancha antes de empezar: sin piedras, vidrios ni charcos.',
  'Agua a mano y una pausa para tomarla a mitad de la clase.',
  'Una señal de alto que todos conocen (silbato largo o brazos en cruz): al oírla, todos quietos.',
]

export const EN_CANCHA = {
  // Matemática 4° (10-10-2026): es de aula, pero lo que se decide de pie es lo
  // mismo: qué llevar, qué decir, qué error corregir y con quién.
  matematica: {
    aula: true,
    material: (n) => [
      `${cada(n, 2)} juegos de tarjetas de cifras del 0 al 9 (uno cada 2)`,
      'Billetes y monedas de juguete, o fichas de tres colores (unidad, decena, centena)',
      `${cada(n, 1)} reglas y una lana por grupo para las clases de figuras`,
      'Cajas, latas y pelotas de casa para las clases de cuerpos',
      'Papel cuadriculado; en 5.° y 6.°, escuadras, transportador y compás',
    ],
    claves: [
      'Cada cifra vale según su lugar: el 4 de 45.308 son 40.000, no 4.',
      'Al sumar y restar en columna, unidades bajo unidades y decenas bajo decenas.',
      'Un problema se lee dos veces: la primera para entender, la segunda para subrayar los datos.',
    ],
    errores: [
      'Olvida la llevada: que la escriba chiquita arriba de la columna siguiente antes de seguir.',
      'Resta la cifra menor de la mayor sin importar cuál está arriba: que diga en voz alta «arriba menos abajo».',
      'Escribe 4000308 cuando le dictan «cuatro mil trescientos ocho»: que lo arme primero en la tabla de valor posicional.',
    ],
    facil:
      'Con material concreto en la mesa (fichas o billetes) y números de 4 cifras antes que de 5.',
    dificil: 'Inventar su propio problema con datos reales y resolver el de un compañero.',
    seguridad: [
      'Tijeras de punta roma y reglas sin filo para recortar y medir.',
      'Pasillos libres para los juegos de pie: mochilas bajo la silla.',
      'En los juegos en movimiento, caminar dentro del aula, nunca correr.',
    ],
  },
  // Comunicación y Lenguajes (27-12-2026): de aula, como Matemática.
  comunicacion: {
    aula: true,
    material: (n) => [
      `${cada(n, 1)} copias del texto modelo de la clase (o escrito en la pizarra)`,
      'Papelógrafos y marcadores para los trabajos en grupo',
      'Diccionario del aula y periódicos, revistas o folletos viejos',
      'Una bolsa con objetos para los juegos de contar y describir',
    ],
    claves: [
      'Primero leemos para entender; después buscamos cómo está armado el texto.',
      'Antes de escribir, un plan: para qué, para quién y qué va primero.',
      'Leer en voz alta lo que uno escribió ayuda a encontrar lo que falta.',
    ],
    errores: [
      'Copia el texto modelo en vez de escribir el suyo: que cambie el tema y conserve sólo la estructura.',
      'Escribe todo en un solo párrafo sin puntos: que lea en voz alta y marque dónde respira.',
      'En la exposición lee todo de la hoja: que use una ficha con tres palabras clave.',
    ],
    facil: 'Con el plan ya armado en la pizarra y un comienzo de oración para completar.',
    dificil: 'Escribir el mismo texto para otro destinatario o cambiarle el final.',
    seguridad: [
      'Pasillos libres para las representaciones: mochilas bajo la silla.',
      'En los temas personales (autobiografía, testimonio), nadie está obligado a contar lo que no quiere.',
      'Tijeras de punta roma para recortar periódicos y revistas.',
    ],
  },
  // Ciencias Naturales (27-12-2026): de aula; los experimentos usan material
  // de casa y del aula.
  'ciencias-naturales': {
    aula: true,
    material: (n) => [
      `${cada(n, 4)} juegos de material para el experimento del día (uno por grupo de 4)`,
      'Vasos y botellas plásticas, agua, tierra, semillas, imanes y una linterna',
      'Lupas, o una lupa por grupo si no alcanza',
      'Láminas o fotos del tema (cuerpo humano, mapa de Bolivia, sistema solar)',
    ],
    claves: [
      'Primero predecimos qué va a pasar; después miramos y comparamos.',
      'Lo que se observa se anota en el momento, en la tabla de la página.',
      'Una explicación científica dice qué pasó y por qué, no sólo qué me gustó.',
    ],
    errores: [
      'Copia lo que dice la pareja en vez de mirar: que cada uno anote antes de comparar.',
      'Confunde observar con opinar («es lindo»): que diga color, tamaño, cantidad o cambio.',
      'Se queda con el nombre y no con la función: que explique para qué sirve con un ejemplo.',
    ],
    facil: 'Con la tabla de observación ya armada y dos opciones para elegir en cada fila.',
    dificil: 'Cambiar una sola condición del experimento y predecir el nuevo resultado.',
    seguridad: [
      'Nada del experimento se prueba ni se huele de cerca sin que lo diga el maestro.',
      'Agua caliente, velas o pilas sólo en manos del maestro o con su supervisión.',
      'Los temas del cuerpo se tratan con respeto: preguntas anónimas y sin burlas.',
    ],
  },
  // Ciencias Sociales (27-12-2026): de aula; mapa y línea de tiempo cada clase.
  'ciencias-sociales': {
    aula: true,
    material: (n) => [
      `${cada(n, 4)} mapas de Bolivia o de América para pintar (uno por grupo de 4)`,
      'Lápices de color y una tira de papel larga para la línea de tiempo',
      'La Constitución Política del Estado o los artículos del día impresos',
      'Láminas o fotos del tema (lugares, personajes, documentos)',
    ],
    claves: [
      'Todo hecho tiene fecha, lugar y personas: los tres se anotan.',
      'Un mapa se lee con título, leyenda y puntos cardinales.',
      'Se distingue lo que pasó (hecho) de lo que alguien piensa (opinión).',
    ],
    errores: [
      'Mezcla siglos y años en la línea de tiempo: que primero marque los siglos.',
      'Cuenta la historia como opinión («los malos»): que diga qué pasó y por qué.',
      'Copia definiciones sin entenderlas: que dé un ejemplo de su comunidad.',
    ],
    facil: 'Con el mapa o la línea de tiempo ya armados y tarjetas para pegar.',
    dificil: 'Comparar dos fuentes del mismo hecho y explicar en qué se diferencian.',
    seguridad: [
      'En los debates se respeta el turno y se discuten ideas, nunca a las personas.',
      'Las historias de la familia se comparten sólo si el estudiante quiere.',
      'Si un tema (violencia, trata) toca a alguien, se habla aparte y se pide ayuda.',
    ],
  },
  voleibol: {
    material: (n) => [
      `${cada(n, 2)} balones de vóley o livianos (uno cada 2)`,
      'Red, o una cuerda tendida a 2 m de altura',
      '8 conos o tiza para marcar zonas',
    ],
    claves: [
      'Voleo: manos en forma de ventana sobre la frente, empuja con piernas y brazos a la vez.',
      'Antebrazo: brazos estirados y juntos, golpea con los antebrazos, no con las manos.',
      'Siempre rodillas flexionadas y mirada en el balón.',
    ],
    errores: [
      'Golpea con las palmas abiertas — pide que forme la «ventana» con pulgares e índices.',
      'Dobla los codos en el antebrazo — que junte las manos y «planche» los brazos.',
    ],
    facil: 'Con globo o balón de playa; se lo lanza un compañero en lugar de venir de otro golpe.',
    dificil:
      'Sin dejar caer el balón entre dos, contando toques seguidos; o apuntando a un aro en el suelo.',
    seguridad: ['Que nadie se cuelgue de la red ni de la cuerda.'],
  },
  baloncesto: {
    material: (n) => [
      `${cada(n, 2)} balones de básquet (uno cada 2; el 5 o el 6 para Primaria)`,
      '10 conos para el zigzag del bote',
      'Aros o tableros; si no hay, un balde o una caja como blanco',
    ],
    claves: [
      'Bote: con las yemas de los dedos, no con la palma; balón a la altura de la cintura.',
      'Mira al frente, no al balón.',
      'Lanzamiento: codo debajo del balón, la otra mano sólo acompaña, «mano en el aro» al terminar.',
    ],
    errores: [
      'Palmotea el balón — «acarícialo con los dedos, como si fuera un perrito».',
      'Bota mirando el suelo — que diga en voz alta cuántos dedos le muestras.',
    ],
    facil: 'Bote parado y con dos manos; lanzar a un blanco bajo y cercano.',
    dificil: 'Bote con la mano no dominante y cambios de mano en el zigzag; lanzar en movimiento.',
    seguridad: ['Los que no botan esperan fuera de la trayectoria de los lanzamientos.'],
  },
  futbol: {
    material: (n) => [
      `${cada(n, 2)} balones (uno cada 2; si faltan, de trapo o papel con cinta)`,
      '12 conos o botellas para marcar arcos y zigzag',
      'Petos o cintas de dos colores para los equipos',
    ],
    claves: [
      'Pase: con el borde de adentro del pie, el pie de apoyo al lado del balón.',
      'Conducción: toques cortos, el balón cerca del pie.',
      'Recepción: el pie «amortigua» como si atrapara un huevo.',
    ],
    errores: [
      'Patea con la punta — que muestre la «planta de la mano» con el borde del pie.',
      'El balón se le escapa lejos — toques más suaves, «el balón es tu mascota».',
    ],
    facil: 'Balón quieto y blanco grande; conducción caminando.',
    dificil: 'Pase al primer toque; conducción con la pierna no dominante.',
    seguridad: ['Sin tirar a la cabeza; arcos sin travesaño de fierro suelto.'],
  },
  balonmano: {
    material: (n) => [
      `${cada(n, 2)} balones pequeños (de balonmano, de goma o de trapo)`,
      '8 conos para arcos y zonas',
      'Petos de dos colores',
    ],
    claves: [
      'Pase: el codo arriba, a la altura del hombro, y paso con la pierna contraria.',
      'Recepción: manos en forma de «W», el balón llega a las manos, no al pecho.',
      'Tres pasos con el balón: recibo, paso, paso, paso y paso o lanzo.',
    ],
    errores: [
      'Lanza con el codo bajo — «la mano pasa por encima de la oreja».',
      'Camina más de tres pasos — que los cuente en voz alta.',
    ],
    facil: 'Pases a corta distancia y sin defensa; lanzar a un arco grande.',
    dificil: 'Lanzar en suspensión o tras un pase en carrera; con un defensor pasivo.',
    seguridad: ['El arquero, sólo con balón blando; nunca lanzar a la cara.'],
  },
  atletismo: {
    material: (n) => [
      '12 conos o tiza para carriles y salidas',
      `${cada(n, 3)} vallas bajas (o palos sobre dos botellas)`,
      `${cada(n, 3)} vortex, pelotas de trapo o bolsitas de arena para lanzar`,
    ],
    claves: [
      'Carrera: brazos en ángulo, de adelante hacia atrás, nunca cruzados.',
      'Salto: impulso con un pie, caída con los dos y rodillas dobladas.',
      'Lanzamiento: de lado, el brazo pasa por encima del hombro.',
    ],
    errores: [
      'Cruza los brazos al correr — que «saque punta a un lápiz» con cada mano.',
      'Cae con las piernas rígidas — «aterriza como un gato».',
    ],
    facil: 'Distancias más cortas, vallas más bajas, lanzar sin carrera.',
    dificil: 'Más vallas o más altas; salto con carrera; lanzar a una zona marcada.',
    seguridad: [
      'Todos lanzan hacia el mismo lado y recogen sólo cuando el maestro lo dice.',
      'Zona de caída del salto blanda (arena o colchoneta).',
    ],
  },
  gimnasia: {
    material: (n) => [
      `${cada(n, 4)} colchonetas (o frazadas dobladas sobre pasto)`,
      'Música y un parlante, para lo rítmico',
      `${cada(n, 2)} aros, cintas o cuerdas, si la clase los usa`,
    ],
    claves: [
      'Rodamiento: mentón al pecho, espalda redonda como una pelota.',
      'Posición: cuerpo firme, mirada al frente, brazos estirados hasta los dedos.',
      'Lo rítmico: contar en voz alta de 1 a 8 y empezar cada movimiento en el 1.',
    ],
    errores: [
      'Rueda apoyando la cabeza — mentón al pecho y manos a los costados de la cabeza.',
      'Se pierde en el ritmo — contar juntos en voz alta y marcar el 1 con una palmada.',
    ],
    facil:
      'Rodar de lado como un tronco; movimientos a la mitad de la velocidad, contando más lento.',
    dificil: 'Enlazar dos elementos; la secuencia sin contar en voz alta.',
    seguridad: [
      'Rodamientos sólo sobre colchoneta y uno a la vez.',
      'Formaciones en equipo con apoyos bajos (rodillas y manos), nunca de pie sobre los hombros.',
    ],
  },
  capacidades: {
    material: (n) => [
      '12 conos para estaciones y circuitos',
      `${cada(n, 2)} cuerdas para saltar`,
      'Un reloj o cronómetro para medir tiempos',
    ],
    claves: [
      'Cada uno a su ritmo: se compite contra la propia marca, no contra el compañero.',
      'Respirar por la nariz y soltar por la boca.',
      'Postura: espalda recta en las sentadillas, rodillas hacia afuera.',
    ],
    errores: [
      'Sale demasiado rápido y se agota — «ritmo de conversación»: puede hablar mientras trota.',
      'Sentadilla con la espalda curva — manos al frente y «sentarse en una silla».',
    ],
    facil: 'Menos repeticiones o menos tiempo por estación; caminar en vez de trotar.',
    dificil: 'Más vueltas al circuito; superar su marca de la clase anterior.',
    seguridad: ['Quien se marea o le duele el pecho para y se sienta a la sombra.'],
  },
  juegos: {
    material: (n) => [
      'Tiza o conos para marcar el campo',
      `${cada(n, 2)} pañuelos o cintas`,
      'Lo propio de cada juego tradicional (trompos, tejos, liga, cuerda)',
    ],
    claves: [
      'Explica la regla jugando una vez, despacio, antes de jugar en serio.',
      'Una regla nueva por partida.',
      'Al terminar, ¿qué juego jugaban sus abuelos?',
    ],
    errores: [
      'Siempre atrapan a los mismos — cambiar de rol cada partida.',
      'Discusión por las reglas — el grupo decide la regla y se respeta toda la partida.',
    ],
    facil: 'Campo más chico, menos reglas, más «casas» para descansar.',
    dificil: 'Campo más grande, más atrapadores, una regla extra.',
    seguridad: ['Sin empujones: se toca con la mano abierta, en la espalda o el hombro.'],
  },
  salud: {
    material: () => [
      'Cinta métrica pegada en la pared y una regla o escuadra',
      'Balanza, si la escuela tiene',
      'Hojas para registrar',
    ],
    claves: [
      'Se mide para cuidarse, no para comparar: nadie dice en voz alta la medida de otro.',
      'Medición: descalzo, talones juntos y espalda en la pared.',
      'Agua, frutas y sueño también son entrenamiento.',
    ],
    errores: [
      'Burlas por el peso o la talla — se corta en el acto y se recuerda la regla de respeto.',
    ],
    facil: 'Medir en parejas con ayuda del maestro.',
    dificil: 'Calcular la diferencia con la medición anterior y explicarla.',
    seguridad: ['Medición en privado o en un rincón: es un dato del niño, no del curso.'],
  },
  ajedrez: {
    material: (n) => [
      `${cada(n, 2)} tableros (o dibujados en cartón) con sus piezas`,
      'Un tablero grande en la pizarra o en el piso para explicar',
      'Tiza para el ajedrez viviente en la cancha',
    ],
    claves: [
      'Antes de mover: ¿qué amenaza la pieza del otro?',
      'Pieza tocada, pieza movida.',
      'Al ganar o perder se da la mano.',
    ],
    errores: [
      'Mueve sin mirar lo que ataca el rival — antes de mover, decir en voz alta qué amenaza.',
      'Se enoja al perder — se analiza juntos «la jugada que lo cambió todo».',
    ],
    facil: 'Jugar sólo con peones y una pieza nueva; partidas cortas.',
    dificil: 'Resolver un problema de mate en 2; anotar la partida.',
    seguridad: [],
  },
  'tenis-mesa': {
    material: (n) => [
      `${cada(n, 2)} paletas (o tapas de cartón duro)`,
      `${cada(n, 2)} pelotas de tenis de mesa`,
      'Mesas, o mesas de aula juntas con una fila de libros como red',
    ],
    claves: [
      'Agarre de «apretón de manos»: la paleta como si saludaras.',
      'Golpe corto, desde el codo, y la paleta termina mirando adonde va la pelota.',
      'Rodillas un poco dobladas y la mano libre adelante.',
    ],
    errores: [
      'Golpea muy fuerte y se va lejos — «empuja, no golpees».',
      'Agarra la paleta como un martillo — volver al apretón de manos.',
    ],
    facil: 'Hacer botar la pelota en la paleta sin mesa; servicio sin rival.',
    dificil: 'Peloteo seguido contando toques; apuntar a una mitad de la mesa.',
    seguridad: ['Mesas firmes y sin bordes sueltos.'],
  },
  feria: {
    material: () => [
      'Lo de cada estación de la feria (ver las clases del deporte)',
      'Cartel por estación con su nombre y su regla',
      'Música y parlante para el ambiente y las demostraciones',
    ],
    claves: [
      'Cada grupo prepara y explica su estación: el que enseña aprende dos veces.',
      'Se muestra lo aprendido en el año, no algo nuevo.',
      'Tiempos cortos por estación y rotación con señal.',
    ],
    errores: ['Grupos que no saben qué hacer al llegar — un cartel con la regla en cada estación.'],
    facil: 'Estación con el gesto más simple del deporte.',
    dificil: 'Estación de reto con puntaje y récord del día.',
    seguridad: ['Un adulto o estudiante responsable por estación.'],
  },
}

// Las familias se reconocen por su nombre (es lo que lleva la guía).
const POR_NOMBRE = {
  voleibol: 'voleibol',
  baloncesto: 'baloncesto',
  futbol: 'futbol',
  balonmano: 'balonmano',
  atletismo: 'atletismo',
  gimnasia: 'gimnasia',
  'capacidades fisicas': 'capacidades',
  'juegos tradicionales y cooperativos': 'juegos',
  'salud y cuerpo': 'salud',
  ajedrez: 'ajedrez',
  'tenis de mesa': 'tenis-mesa',
  'feria deportiva': 'feria',
  matematica: 'matematica',
  'comunicacion y lenguajes': 'comunicacion',
  'ciencias naturales': 'ciencias-naturales',
  'ciencias sociales': 'ciencias-sociales',
}
const clave = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()
    .trim()

/**
 * Lo de cancha de una guía, para un curso de `n` estudiantes. null si su
 * familia no tiene (la guía sale como antes).
 */
export function enCanchaDe(guia, n) {
  const id = guia?.familiaId ?? POR_NOMBRE[clave(guia?.familia)]
  const f = EN_CANCHA[id]
  if (!f) return null
  return {
    material: f.material(n),
    claves: f.claves,
    errores: f.errores,
    facil: f.facil,
    dificil: f.dificil,
    // Lo común es de la cancha: en el aula no hay charcos ni silbato.
    seguridad: f.aula ? f.seguridad : [...f.seguridad, ...SEGURIDAD_COMUN],
  }
}

/**
 * Los momentos metodológicos del PDC (práctica, teoría, valoración y
 * producción) en los tramos de la clase: la guía dice en cuál está cada parte,
 * así coincide con lo que el maestro entregó en su PDC.
 */
export function momentoDelTramo(tramo) {
  const t = clave(tramo?.parte)
  if (/calentamiento|activacion|ejercicios|practica|medicion/.test(t)) return 'Práctica'
  if (/cuadernillo|tablero|aula|explicacion/.test(t)) return 'Teoría'
  if (/juego|partidas|ajedrez viviente/.test(t)) return 'Producción'
  if (/cierre|calma/.test(t)) return 'Valoración'
  return ''
}

/** Tres preguntas para el cierre: lo aprendido, lo difícil y la convivencia. */
export function preguntasDeCierre(guia) {
  const titulo = String(guia?.titulo ?? 'la clase de hoy')
  const ser = String(guia?.evaluacion?.ser?.que ?? '').trim()
  return [
    `¿Qué es lo más importante para hacer bien «${titulo}»? Muéstralo.`,
    `${guia?.reto ? `Del reto «${guia.reto}»: ` : ''}¿qué te costó más y qué hiciste para lograrlo?`,
    ser
      ? `¿Quién vio a un compañero que «${ser.toLowerCase()}»? Cuéntanos.`
      : '¿Cómo ayudaste hoy a un compañero?',
  ]
}
