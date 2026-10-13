/**
 * La página ilustrada de cada clase de tenis de mesa (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/tenisMesa.js.
 *
 * La tarea de casa no pide pelota de tenis de mesa: la de papel no bota, así
 * que en casa se practica lo que no necesita bote (toques, lanzar con la palma,
 * pasos laterales) o se juega «soplando» una pelota de papel sobre la mesa
 * con las mismas reglas de puntos y de saque.
 */

/**
 * Poses propias. La paleta va en la mano de adelante (manoD), como en
 * golpeDerecha y golpeReves.
 */
export const poses = {
  // Espera: rodillas flexionadas, peso adelante, paleta frente al cuerpo.
  tmEspera: { t: 18, bA: [35, 60], bD: [40, 55], pA: [-12, 40], pD: [25, 45] },
  // Toques hacia arriba: el antebrazo de la paleta queda horizontal.
  tmToque: { t: 4, bA: [-10, 15], bD: [30, 62], pA: [-6, 10], pD: [8, 10] },
  // Saque: la mano libre lanza desde la palma abierta; la paleta, atrás y abajo.
  tmLanzar: { t: 6, bA: [-35, 25], bD: [70, 25], pA: [-15, 15], pD: [22, 15] },
  // Cortado: la paleta arriba, lista para bajar rozando la pelota.
  tmCortadoArriba: { t: 10, bA: [30, 50], bD: [95, 25], pA: [-15, 25], pD: [25, 25] },
  // Árbitro: brazo arriba para señalar el punto.
  tmArbitro: { t: 0, bA: [-8, 6], bD: [165, 0], pA: [-4, 0], pD: [4, 0] },
}

const paleta = [{ tipo: 'paleta' }]
// En el saque la paleta queda en la mano de atrás: la de adelante lanza.
const paletaAtras = [{ tipo: 'paleta', en: 'manoA' }]

export default {
  'tm5-inicio': {
    concepto:
      'El tenis de mesa empieza por tomar bien la paleta y esperar bien la pelota. Con eso ya puedo pelotear de derecha con mi pareja.',
    claves: ['apretón de manos', 'índice atrás', 'rodillas flexionadas', 'paleta adelante'],
    pasos: [
      {
        titulo: 'Tomo la paleta',
        texto: 'Como un apretón de manos. El índice va sobre la goma de atrás.',
        dibujo: {
          pose: 'tmToque',
          x: 0.4,
          extras: paleta,
          balon: { tipo: 'pelota', en: 'manoD', dx: 0.07, dy: -0.32 },
          flecha: { desde: [0.62, 0.32], hasta: [0.62, 0.06] },
        },
      },
      {
        titulo: 'Espero lista',
        texto: 'Piernas flexionadas, paleta adelante y la mirada en la pelota.',
        dibujo: { pose: 'tmEspera', x: 0.25, pelo: 'largo', extras: paleta, objetos: [{ tipo: 'mesa', x: 0.48 }] },
      },
      {
        titulo: 'Golpeo de derecha',
        texto: 'La paleta va de atrás hacia adelante y la pelota pasa la red.',
        dibujo: {
          pose: 'golpeDerecha',
          x: 0.25,
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', x: 0.6, y: 0.4 },
          flecha: { desde: [0.62, 0.38], hasta: [0.9, 0.5], comba: -0.3 },
        },
      },
    ],
    cancha: [
      'Tomo la paleta como un apretón de manos.',
      'Doy toques hacia arriba sin que caiga la pelota.',
      'Me pongo en espera: piernas flexionadas, paleta adelante.',
      'Golpeo de derecha con mi pareja sobre la mesa.',
    ],
    marca: 'pinto un círculo por cada toque seguido.',
    juego: '«Peloteo récord»: en pareja de niña y niño contamos los pases seguidos; gana la pareja que hace más.',
    casa: {
      texto:
        'Con un cuaderno de tapa dura como paleta y una pelota de papel, da toques hacia arriba sin que caiga. Alguien de tu familia cuenta.',
      registro: 'Mi récord: ____ toques',
      pregunta: '¿Dónde va tu dedo índice al tomar la paleta?',
    },
    registro: {
      ser: 'Jugué con compañeras y compañeros por igual.',
      saber: 'Puedo explicar cómo se toma la paleta.',
      hacer: 'Toques seguidos con la paleta',
    },
  },

  'tm5-servicio': {
    concepto:
      'El servicio o saque empieza cada punto. Lanzo la pelota desde la palma abierta y la golpeo para que bote una vez en mi lado y otra en el del rival.',
    claves: ['palma abierta', 'lanzo hacia arriba', 'un bote en mi lado', 'un bote en su lado'],
    pasos: [
      {
        titulo: 'Lanzo con la palma',
        texto: 'La pelota sobre la palma abierta, sin esconderla. La lanzo hacia arriba.',
        dibujo: {
          pose: 'tmLanzar',
          x: 0.4,
          extras: paletaAtras,
          balon: { tipo: 'pelota', en: 'manoD', dy: -0.04 },
          flecha: { desde: 'manoD', hasta: [0.62, 0.05] },
        },
      },
      {
        titulo: 'Golpeo al bajar',
        texto: 'Cuando la pelota baja, la golpeo con la paleta hacia la mesa.',
        dibujo: {
          pose: 'golpeDerecha',
          x: 0.25,
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', x: 0.6, y: 0.3 },
        },
      },
      {
        titulo: 'Un bote en cada lado',
        texto: 'Bota una vez en mi lado y otra en el lado del rival.',
        dibujo: {
          pose: 'golpeDerecha',
          x: 0.25,
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', x: 0.58, y: 0.36 },
          flechas: [
            { desde: [0.59, 0.42], hasta: [0.63, 0.7] },
            { desde: [0.64, 0.7], hasta: [0.88, 0.7], comba: -0.8 },
          ],
        },
      },
    ],
    cancha: [
      'Lanzo la pelota hacia arriba con la palma abierta.',
      'Saco: bota una vez en mi lado y otra en el del rival.',
      'Saco a la derecha y a la izquierda del rival.',
      'Saco y devuelvo con mi pareja.',
    ],
    marca: 'pinto un círculo por cada saque que entra.',
    juego: '«Mini partido»: gana quien llega a 5 puntos; el saque cambia cada 2 puntos.',
    casa: {
      texto:
        'Pon una pelota de papel en tu palma abierta y lánzala hacia arriba, recta, sin esconderla. Atrápala. Hazlo 10 veces; tu familia mira.',
      registro: 'Lanzamientos rectos: ____ de 10',
      pregunta: '¿Cuántas veces bota la pelota en un saque, y dónde?',
    },
    registro: {
      ser: 'Conté los puntos con honestidad.',
      saber: 'Sé cómo es un saque válido.',
      hacer: 'Saques válidos',
    },
  },

  'tm5-reves': {
    concepto:
      'El revés es el golpe para la pelota que llega por el otro lado de mi mano de la paleta. La paleta empieza frente a mi ombligo y sale hacia adelante.',
    claves: ['paleta en el ombligo', 'codo adelante', 'golpeo hacia adelante', '¿derecha o revés?'],
    pasos: [
      {
        titulo: 'Paleta en el ombligo',
        texto: 'Llevo la paleta frente a mi ombligo, con el codo adelante.',
        dibujo: { pose: 'golpeReves', x: 0.35, extras: paleta },
      },
      {
        titulo: 'Golpeo hacia adelante',
        texto: 'Estiro el brazo hacia la red y la pelota sale al otro lado.',
        dibujo: {
          pose: 'golpeReves',
          x: 0.25,
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', x: 0.6, y: 0.4 },
          flecha: { desde: [0.62, 0.38], hasta: [0.9, 0.5], comba: -0.3 },
        },
      },
      {
        titulo: '¿Derecha o revés?',
        texto: 'Por el lado de mi paleta, derecha. Por el otro lado, revés.',
        dibujo: {
          personas: [
            { pose: 'golpeDerecha', x: 0.22 },
            { pose: 'golpeReves', x: 0.7, pelo: 'largo' },
          ],
          extras: [{ tipo: 'paleta' }, { tipo: 'paleta', de: 1 }],
        },
      },
    ],
    cancha: [
      'Hago el revés sin pelota: paleta frente al ombligo.',
      'Golpeo de revés contra la pared.',
      'Peloteo de revés con mi pareja en la mesa.',
      'Alterno derecha y revés según por dónde llega la pelota.',
    ],
    marca: 'pinto un círculo por cada revés seguido.',
    juego: '«Mini partido a 7»: el punto hecho de revés vale doble; gana quien llega a 7.',
    casa: {
      texto:
        'Con un cuaderno de tapa dura como paleta, golpea de revés una pelota de papel contra la pared. Alguien de tu familia cuenta.',
      registro: 'Mi récord: ____ reveses',
      pregunta: '¿Dónde pones la paleta para empezar el revés?',
    },
    registro: {
      ser: 'Esperé mi turno en la mesa.',
      saber: 'Sé cuándo uso derecha y cuándo revés.',
      hacer: 'Reveses seguidos',
    },
  },

  'tm5-partido': {
    concepto:
      'Un partido de tenis de mesa se gana con 11 puntos y 2 de diferencia. El saque cambia cada 2 puntos y un compañero arbitra.',
    claves: ['11 puntos', '2 de diferencia', 'saque cada 2', 'el árbitro decide'],
    pasos: [
      {
        titulo: 'Saco dos veces',
        texto: 'Saco 2 puntos y después saca mi rival otros 2.',
        dibujo: {
          pose: 'tmLanzar',
          x: 0.25,
          extras: paletaAtras,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', en: 'manoD', dy: -0.04 },
        },
      },
      {
        titulo: 'Juego a 11 puntos',
        texto: 'Gana quien llega a 11, con 2 puntos de diferencia.',
        dibujo: {
          personas: [
            { pose: 'golpeDerecha', x: 0.15 },
            { pose: 'tmEspera', x: 0.85, espejo: true, pelo: 'largo' },
          ],
          extras: [{ tipo: 'paleta' }, { tipo: 'paleta', de: 1 }],
          objetos: [{ tipo: 'mesa', x: 0.25, t: 1.5 }],
          balon: { tipo: 'pelota', x: 0.55, y: 0.25 },
        },
      },
      {
        titulo: 'Arbitro con justicia',
        texto: 'Cuento los puntos en voz alta y levanto la mano hacia quien ganó el punto.',
        dibujo: { pose: 'tmArbitro', x: 0.3, pelo: 'largo', objetos: [{ tipo: 'mesa', x: 0.5 }] },
      },
    ],
    cancha: [
      'Repaso saque, derecha y revés por estaciones.',
      'Aprendo las reglas: 11 puntos, con 2 de diferencia.',
      'El saque cambia cada 2 puntos.',
      'Juego partidos con un árbitro del curso.',
    ],
    juego: '«Rotación de mesas»: quien gana sube una mesa y quien pierde baja.',
    casa: {
      texto:
        'Con tu familia, jueguen a soplar una pelota de papel sobre la mesa, con libros de red. A 11 puntos y el saque cambia cada 2.',
      pregunta: '¿Cada cuántos puntos cambia el saque?',
    },
    registro: {
      ser: 'Arbitré con justicia.',
      saber: 'Puedo explicar cómo se gana un partido.',
      hacer: 'Juego un partido completo con las reglas.',
    },
  },

  'tm6-reglamento': {
    concepto:
      'El reglamento hace que el partido sea justo: un juego se gana a 11 con 2 de diferencia, el partido al mejor de 3, y el árbitro decide.',
    claves: ['11 con 2 de diferencia', 'al mejor de 3', 'red y entra: se repite', 'el árbitro manda'],
    pasos: [
      {
        titulo: 'Gano a 11 con 2',
        texto: 'Si vamos 10 a 10, sigue hasta que alguien saque 2 de ventaja.',
        dibujo: { pose: 'festejar', x: 0.25, extras: paleta, objetos: [{ tipo: 'mesa', x: 0.48 }] },
      },
      {
        titulo: 'Saque que toca la red',
        texto: 'Si en el saque la pelota toca la red y entra, se repite: es un «let».',
        dibujo: {
          pose: 'golpeDerecha',
          x: 0.25,
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', x: 0.715, y: 0.53 },
          flechas: [
            { desde: [0.59, 0.42], hasta: [0.63, 0.7] },
            { desde: [0.64, 0.7], hasta: [0.7, 0.56], comba: -0.3 },
            { desde: [0.73, 0.56], hasta: [0.88, 0.7], comba: -0.3 },
          ],
        },
      },
      {
        titulo: 'El árbitro manda',
        texto: 'Cuenta en voz alta y señala el saque. Acepto lo que decide.',
        dibujo: { pose: 'tmArbitro', x: 0.3, objetos: [{ tipo: 'mesa', x: 0.5 }] },
      },
    ],
    cancha: [
      'Aprendo: 11 puntos, 2 de diferencia, al mejor de 3 juegos.',
      'Aprendo el saque legal y cuándo se repite (let).',
      'Arbitro: cuento en voz alta y señalo el saque.',
      'Juego encuentros y también arbitro.',
    ],
    juego: '«Encuentro por equipos»: cada partido ganado suma un punto; gana el equipo que suma más.',
    casa: {
      texto:
        'Con tu familia, jueguen a soplar una pelota de papel sobre la mesa, con libros de red. Tú arbitras y cuentas en voz alta.',
      pregunta: 'Si van 10 a 10, ¿cuándo termina el juego?',
    },
    registro: {
      ser: 'Acepté lo que decidió el árbitro.',
      saber: 'Puedo explicar cuándo se repite un saque.',
      hacer: 'Juego aplicando el reglamento.',
    },
  },

  'tm6-efectos': {
    concepto:
      'Con efecto, la pelota gira. En el liftado la paleta sube rozándola y gira hacia adelante; en el cortado baja rozándola y gira hacia atrás.',
    claves: ['rozo, no empujo', 'liftado: subo', 'cortado: bajo', 'miro cómo bota'],
    pasos: [
      {
        titulo: 'Liftado: subo rozando',
        texto: 'La paleta va de abajo hacia arriba y roza la pelota por detrás.',
        dibujo: {
          pose: 'golpeDerecha',
          x: 0.25,
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', x: 0.6, y: 0.4 },
          flecha: { desde: [0.47, 0.6], hasta: [0.62, 0.12], comba: 0.2 },
        },
      },
      {
        titulo: 'Cortado: bajo rozando',
        texto: 'La paleta va de arriba hacia abajo y roza la pelota por debajo.',
        dibujo: {
          pose: 'tmCortadoArriba',
          x: 0.25,
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.45 }],
          balon: { tipo: 'pelota', x: 0.6, y: 0.45 },
          flecha: { desde: [0.48, 0.15], hasta: [0.6, 0.55], comba: -0.2 },
        },
      },
      {
        titulo: 'Miro cómo bota',
        texto: 'La liftada bota y corre hacia mí. La cortada bota y se frena.',
        dibujo: {
          pose: 'tmEspera',
          x: 0.2,
          pelo: 'largo',
          extras: paleta,
          objetos: [{ tipo: 'mesa', x: 0.42 }],
          balon: { tipo: 'pelota', x: 0.75, y: 0.3 },
          flecha: { desde: [0.75, 0.33], hasta: [0.45, 0.4], comba: 0.3 },
        },
      },
    ],
    cancha: [
      'Hago girar la pelota con los dedos sobre la mesa.',
      'Liftado: la paleta sube rozando la pelota.',
      'Cortado: la paleta baja rozando la pelota por debajo.',
      'Reconozco el efecto por cómo bota la pelota.',
      'Peloteo alternando liftado y cortado.',
    ],
    marca: 'pinto un círculo por cada golpe con efecto que entra.',
    juego: '«Mini partido a 7»: el punto con efecto vale doble; gana quien llega a 7.',
    casa: {
      texto:
        'Sobre una mesa, haz girar con los dedos una tapita o una pelota de papel: hacia adelante y hacia atrás. Muéstrale a tu familia.',
      pregunta: '¿Hacia dónde mueves la paleta para hacer un cortado?',
    },
    registro: {
      ser: 'Tuve paciencia al aprender algo difícil.',
      saber: 'Reconozco el liftado y el cortado.',
      hacer: 'Golpes con efecto que entran',
    },
  },

  'tm6-desplazamiento': {
    concepto:
      'Para llegar a la pelota me muevo con pasos laterales cortos, sin cruzar los pies. Después de cada golpe vuelvo al centro de la mesa.',
    claves: ['espero en el centro', 'pasos laterales', 'no cruzo los pies', 'vuelvo al centro'],
    pasos: [
      {
        titulo: 'Espero en el centro',
        texto: 'Frente a la mitad de mi lado, con las rodillas flexionadas.',
        dibujo: { pose: 'tmEspera', x: 0.5, extras: paleta, objetos: [{ tipo: 'cono', x: 0.1 }, { tipo: 'cono', x: 0.9 }] },
      },
      {
        titulo: 'Voy a la esquina',
        texto: 'Pasos laterales cortos, sin cruzar los pies, y golpeo.',
        dibujo: {
          pose: 'tmEspera',
          x: 0.5,
          extras: paleta,
          objetos: [{ tipo: 'cono', x: 0.1 }, { tipo: 'cono', x: 0.9 }],
          flecha: { desde: [0.62, 0.92], hasta: [0.86, 0.92] },
        },
      },
      {
        titulo: 'Vuelvo al centro',
        texto: 'Después de golpear, regreso al medio para esperar la siguiente.',
        dibujo: {
          pose: 'golpeDerecha',
          x: 0.72,
          extras: paleta,
          objetos: [{ tipo: 'cono', x: 0.1 }, { tipo: 'cono', x: 0.9 }],
          flecha: { desde: [0.6, 0.92], hasta: [0.38, 0.92] },
        },
      },
    ],
    cancha: [
      'Doy pasos laterales sin cruzar los pies, de cono a cono.',
      'Mi pareja lanza a las esquinas: llego y devuelvo.',
      'Derecha en una esquina, revés en la otra.',
      'Vuelvo al centro después de cada golpe.',
    ],
    marca: 'pinto un círculo por cada pelota de esquina que devuelvo.',
    juego: '«Las esquinas»: el punto que llega a una esquina vale doble; gana quien hace más puntos.',
    casa: {
      texto:
        'Pon dos cuadernos en el piso, a 3 pasos. Ve de uno al otro con pasos laterales, sin cruzar los pies. Tu familia cuenta las idas y vueltas.',
      registro: 'Idas y vueltas: ____ de 10',
      pregunta: '¿Por qué vuelves al centro después de golpear?',
    },
    registro: {
      ser: 'Me esforcé en cada pelota.',
      saber: 'Puedo explicar cómo me muevo sin cruzar los pies.',
      hacer: 'Pelotas de esquina que devolví',
    },
  },

  'tm6-encuentro': {
    concepto:
      'En el encuentro deportivo todos juegan y todos arbitran. Uso lo que aprendí: saque, efecto y desplazamiento, y me divierto con respeto.',
    claves: ['todos juegan', 'todos arbitran', 'saque, efecto y pasos', 'felicito al rival'],
    pasos: [
      {
        titulo: 'Nos organizamos',
        texto: 'Armamos los grupos, los horarios y los turnos de árbitro.',
        dibujo: {
          personas: [
            { pose: 'parado', x: 0.3 },
            { pose: 'saludar', x: 0.7, espejo: true, pelo: 'largo' },
          ],
        },
      },
      {
        titulo: 'Juego mis partidos',
        texto: 'Saco bien, uso el efecto y vuelvo al centro.',
        dibujo: {
          personas: [
            { pose: 'golpeDerecha', x: 0.15, pelo: 'largo' },
            { pose: 'tmEspera', x: 0.85, espejo: true },
          ],
          extras: [{ tipo: 'paleta' }, { tipo: 'paleta', de: 1 }],
          objetos: [{ tipo: 'mesa', x: 0.25, t: 1.5 }],
          balon: { tipo: 'pelota', x: 0.55, y: 0.25 },
        },
      },
      {
        titulo: 'Felicito a mi rival',
        texto: 'Al terminar, le doy la mano. Después me toca arbitrar.',
        dibujo: {
          personas: [
            { pose: 'ajDarMano', x: 0.33 },
            { pose: 'ajDarMano', x: 0.67, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Peloteo libre para calentar.',
      'Organizamos los grupos, los horarios y los árbitros.',
      'Juego los partidos de mi grupo.',
      'Cumplo mi turno de árbitro.',
    ],
    juego: '«La gran final»: la juegan los mejores del encuentro y la arbitra todo el curso.',
    casa: {
      texto:
        'Con tu familia, jueguen a soplar una pelota de papel sobre la mesa, con libros de red. Cuenten a 11 y cambien el saque cada 2.',
      pregunta: '¿Qué pasa si en el saque la pelota toca la red y entra?',
    },
    registro: {
      ser: 'Me divertí y respeté a todos.',
      saber: 'Puedo explicar cómo se organiza un encuentro.',
      hacer: 'Uso saque, efecto y desplazamiento.',
    },
  },
}
