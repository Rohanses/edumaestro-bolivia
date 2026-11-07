/**
 * La página ilustrada de cada clase de voleibol (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/voleibol.js.
 */

/**
 * Poses que el voleibol necesita y figuras.js no trae (misma forma que POSES).
 * El remate va en dos tiempos porque `remate` deja los dos brazos detrás de la
 * cabeza y no se lee qué mano golpea: al armar, el brazo que golpea va atrás y
 * afuera de la cabeza (si no, la cabeza lo tapa) y el otro apunta al balón.
 */
export const poses = {
  // Piernas separadas y dobladas, brazos adelante y abajo: lista para ir al balón.
  voEspera: { t: 18, bA: [45, 40], bD: [50, 40], pA: [20, 55], pD: [35, 55] },
  // El árbitro señala con el brazo estirado el lado del equipo que gana el punto.
  voSenalar: { t: 0, bA: [-8, 6], bD: [90, 0], pA: [-4, 0], pD: [4, 0] },
  voDarMano: { t: 3, bA: [-8, 6], bD: [55, 25], pA: [-6, 0], pD: [6, 0] },
  voRemateArmar: { t: -12, bA: [230, 30], bD: [150, 0], pA: [-20, 50], pD: [10, 60], aire: 0.15 },
  voRemateGolpe: { t: 10, bA: [30, 40], bD: [150, 0], pA: [-15, 45], pD: [15, 55], aire: 0.12 },
  // Junto a la red, antes de saltar: manos a la altura de los hombros.
  voBloqueoListo: { t: 0, bA: [150, 70], bD: [150, 70], pA: [-6, 25], pD: [6, 25] },
}

export default {
  'vo4-saque': {
    concepto:
      'El saque bajo es la forma de empezar cada punto. Golpeo el balón desde abajo, con la palma firme, para que pase por encima de la red.',
    claves: ['palma firme', 'pie contrario adelante', 'brazo como péndulo', 'miro el balón'],
    pasos: [
      {
        titulo: 'Me preparo',
        texto: 'Pie contrario adelante. El balón en la mano, a la altura de la cintura.',
        dibujo: { pose: 'saquePrepara', x: 0.42, balon: { tipo: 'voley', en: 'manoA', dy: -0.02 } },
      },
      {
        titulo: 'Llevo el brazo atrás',
        texto: 'El brazo que golpea va hacia atrás, como un péndulo.',
        dibujo: {
          pose: 'saqueAtras',
          x: 0.45,
          balon: { tipo: 'voley', en: 'manoA' },
          flecha: { desde: 'manoD', hasta: [0.18, 0.78], comba: 0.3 },
        },
      },
      {
        titulo: 'Golpeo con la palma',
        texto: 'Palma firme, desde abajo. El balón sale hacia la red.',
        dibujo: {
          pose: 'saqueGolpe',
          x: 0.35,
          balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 },
          flecha: { desde: [0.62, 0.42], hasta: [0.94, 0.1], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'Practico el movimiento sin balón.',
      'Saco contra la pared, a 3 pasos.',
      'Saco a mi pareja, a 4 o 5 pasos.',
      'Saco por encima de la cuerda: 10 intentos.',
    ],
    marca: 'pinto un círculo por cada saque que pasa la cuerda.',
    juego: '«Bombardeo»: gana el equipo que deja más balones en el otro campo.',
    casa: {
      texto:
        'Con un globo o una pelota de papel, haz 10 saques bajos contra la pared. Alguien de tu familia cuenta cuántos salieron bien.',
      registro: 'Me salieron bien: ____ de 10',
      pregunta: '¿Con qué parte de la mano golpeas el balón?',
    },
    registro: {
      ser: 'Esperé mi turno y animé a mi equipo.',
      saber: 'Puedo explicar los 3 pasos del saque.',
      hacer: 'Saques que pasaron la cuerda',
    },
  },
  'vo4-voleo': {
    concepto:
      'Con el voleo de dedos toco los balones altos; con el antebrazo, los bajos. Así el balón sigue en el aire y mi equipo puede jugarlo.',
    claves: ['dedos en triángulo', 'brazos juntos: tabla', 'piernas dobladas', 'miro el balón'],
    pasos: [
      {
        titulo: 'Hago el triángulo',
        texto: 'Las manos sobre la frente, con los dedos abiertos en triángulo.',
        dibujo: { pose: 'voleo', x: 0.45, balon: { tipo: 'voley', en: 'cabeza', dx: 0.08, dy: -0.22 } },
      },
      {
        titulo: 'Empujo con los dedos',
        texto: 'Estiro brazos y piernas a la vez. El balón sale hacia arriba.',
        dibujo: {
          pose: 'voleo',
          x: 0.4,
          balon: { tipo: 'voley', x: 0.62, y: 0.1 },
          flecha: { desde: [0.5, 0.2], hasta: [0.6, 0.02], comba: -0.2 },
        },
      },
      {
        titulo: 'Recibo con la tabla',
        texto: 'Si el balón viene bajo, junto los brazos y lo toco con el antebrazo.',
        dibujo: {
          pose: 'antebrazos',
          x: 0.38,
          pelo: 'largo',
          balon: { tipo: 'voley', en: 'manos', dx: 0.04, dy: -0.08 },
          flecha: { desde: [0.95, 0.15], hasta: [0.74, 0.5], comba: 0.2 },
        },
      },
    ],
    cancha: [
      'Me lanzo el balón y lo voleo con los dedos.',
      'Recibo con la tabla de brazos un balón suave.',
      'Mi pareja lanza: elijo dedos o antebrazo.',
      'Recibo de antebrazo y me levanto el balón de dedos.',
    ],
    marca: 'pinto un círculo por cada voleo de dedos seguido.',
    juego: '«El balón no cae»: en tríos contamos pases seguidos; gana el trío con el mejor récord.',
    casa: {
      texto:
        'Con un globo, haz voleos de dedos sin que caiga al suelo. Alguien de tu familia cuenta cuántos seguidos lograste.',
      registro: 'Mi récord de voleos: ____',
      pregunta: '¿Con qué tocas un balón que viene bajo, a tu cintura?',
    },
    registro: {
      ser: 'Cooperé con mi pareja.',
      saber: 'Sé cuándo uso los dedos y cuándo el antebrazo.',
      hacer: 'Voleos de dedos seguidos',
    },
  },
  'vo4-fundamentos': {
    concepto:
      'Una jugada de mini vóley tiene tres partes: saque, recepción y pase. En mi campo el balón se toca 2 veces antes de pasarlo.',
    claves: ['saco desde abajo', 'recibo con la tabla', 'paso con los dedos', '2 toques y paso'],
    pasos: [
      {
        titulo: 'Saco',
        texto: 'Golpeo con la palma firme, desde abajo, hacia el otro campo.',
        dibujo: {
          pose: 'saqueGolpe',
          x: 0.35,
          balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 },
          flecha: { desde: [0.62, 0.42], hasta: [0.94, 0.1], comba: -0.2 },
        },
      },
      {
        titulo: 'Recibo',
        texto: 'Junto los brazos y recibo el balón con el antebrazo.',
        dibujo: {
          pose: 'antebrazos',
          x: 0.38,
          pelo: 'largo',
          balon: { tipo: 'voley', en: 'manos', dx: 0.04, dy: -0.08 },
          flecha: { desde: [0.95, 0.15], hasta: [0.74, 0.5], comba: 0.2 },
        },
      },
      {
        titulo: 'Paso con los dedos',
        texto: 'Voleo alto para pasar el balón por encima de la red.',
        dibujo: {
          pose: 'voleo',
          x: 0.3,
          objetos: [{ tipo: 'red', x: 0.62 }],
          balon: { tipo: 'voley', x: 0.52, y: 0.08 },
          flecha: { desde: [0.56, 0.1], hasta: [0.92, 0.3], comba: -0.25 },
        },
      },
    ],
    cancha: [
      'Estación 1: saco bajo.',
      'Estación 2: voleo alto contra la pared.',
      'Estación 3: antebrazo con mi pareja.',
      'Estación 4: saque, recepción y pase en tríos.',
    ],
    juego: '«Mini vóley 3 contra 3»: tocamos 2 veces en nuestro campo y pasamos; gana quien hace más puntos.',
    casa: {
      texto:
        'Juega con un globo y tu familia: uno saca suave, otro lo recibe con la tabla y otro lo pasa con los dedos.',
      pregunta: '¿Cuáles son las 3 partes de una jugada, en orden?',
    },
    registro: {
      ser: 'Respeté las reglas del juego.',
      saber: 'Puedo nombrar en orden: saque, recepción y pase.',
      hacer: 'Hice la secuencia saque, recepción y pase.',
    },
  },
  'vo4-torneo': {
    concepto:
      'En el mini torneo jugamos todos: rotamos, todos sacamos y respetamos al rival. Gana el que juega limpio, no sólo el que hace más puntos.',
    claves: ['todos sacamos', 'roto en cada punto', 'saludo al rival', 'ayni: me ayudan, ayudo'],
    pasos: [
      {
        titulo: 'Saludo al rival',
        texto: 'Antes de jugar, doy la mano a cada jugador del otro equipo.',
        dibujo: {
          personas: [
            { pose: 'voDarMano', x: 0.33 },
            { pose: 'voDarMano', x: 0.67, espejo: true, pelo: 'largo' },
          ],
        },
      },
      {
        titulo: 'Rotamos y sacamos',
        texto: 'Cada punto ganado, mi equipo rota. Todos sacamos al menos una vez.',
        dibujo: {
          pose: 'saqueGolpe',
          x: 0.3,
          pelo: 'largo',
          objetos: [{ tipo: 'cuerda', x: 0.66 }],
          balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 },
          flecha: { desde: [0.56, 0.42], hasta: [0.94, 0.04], comba: -0.2 },
        },
      },
      {
        titulo: 'Felicito al final',
        texto: 'Gane o pierda, felicito al otro equipo y a mi equipo.',
        dibujo: {
          personas: [
            { pose: 'festejar', x: 0.3 },
            { pose: 'saludar', x: 0.7, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Juego partidos cortos de 3 contra 3.',
      'Cada punto ganado, mi equipo rota.',
      'Todos sacamos al menos una vez.',
      'Sumamos puntos de juego limpio.',
    ],
    juego: '«La gran final»: la juegan los dos equipos con más puntos de juego limpio.',
    casa: {
      texto:
        'Cuéntale a tu familia cómo fue el torneo. Juntos escriban una regla de juego limpio para los juegos de la casa.',
      pregunta: '¿Qué es el ayni cuando juego en equipo?',
    },
    registro: {
      ser: 'Jugué limpio y ayudé a mi equipo (ayni).',
      saber: 'Puedo decir 3 reglas de juego limpio.',
      hacer: 'Hice un saque válido en el partido.',
    },
  },
  'vo4-recepcion': {
    concepto:
      'La recepción es el primer toque: recibo el balón con los brazos juntos y lo paso a un compañero. Antes de recibir, aviso «¡mía!».',
    claves: ['digo «¡mía!»', 'brazos juntos: tabla', 'piernas dobladas', 'miro a mi compañero'],
    pasos: [
      {
        titulo: 'Aviso «¡mía!»',
        texto: 'Veo venir el balón y aviso fuerte para que nadie choque.',
        dibujo: {
          pose: 'saludar',
          x: 0.35,
          balon: { tipo: 'voley', x: 0.85, y: 0.15 },
          flecha: { desde: [0.82, 0.25], hasta: [0.62, 0.45], comba: 0.2 },
        },
      },
      {
        titulo: 'Formo la tabla',
        texto: 'Junto los brazos estirados y doblo las piernas.',
        dibujo: {
          pose: 'antebrazos',
          x: 0.4,
          balon: { tipo: 'voley', en: 'manos', dx: 0.04, dy: -0.08 },
        },
      },
      {
        titulo: 'Paso al compañero',
        texto: 'Empujo con las piernas y el balón va a mi compañero.',
        dibujo: {
          personas: [
            { pose: 'antebrazos', x: 0.25 },
            { pose: 'recibir', x: 0.8, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: 'voley', x: 0.52, y: 0.12 },
          flecha: { desde: [0.38, 0.4], hasta: [0.68, 0.3], comba: -0.35 },
        },
      },
    ],
    cancha: [
      'Recibo con la tabla un balón lanzado a 3 pasos.',
      'Recibo y paso al compañero de al lado.',
      'En triángulo: uno lanza, yo recibo y paso al tercero.',
      'Recibo un saque suave y lo paso al colocador.',
    ],
    marca: 'pinto un círculo por cada pase que llega a mi compañero.',
    juego: '«Pases en cadena»: el equipo cuenta pases seguidos sin que el balón caiga; gana el récord.',
    casa: {
      texto:
        'Con un globo y alguien de tu familia: él lo lanza suave, tú lo recibes con la tabla y se lo devuelves. Hazlo 10 veces.',
      registro: 'Llegaron a sus manos: ____ de 10',
      pregunta: '¿Por qué dices «¡mía!» antes de recibir el balón?',
    },
    registro: {
      ser: 'Avisé «¡mía!» antes de recibir.',
      saber: 'Sé cómo pongo los brazos y las piernas para recibir.',
      hacer: 'Recepciones que llegaron a mi compañero',
    },
  },
  'vo4-espera': {
    concepto:
      'En la posición de espera estoy listo para ir al balón: piernas separadas y dobladas, brazos adelante. Me muevo de costado sin cruzar los pies.',
    claves: ['piernas dobladas', 'brazos adelante', 'no cruzo los pies', 'llego antes que el balón'],
    pasos: [
      {
        titulo: 'Me pongo en espera',
        texto: 'Piernas separadas y dobladas, brazos adelante y la mirada en el balón.',
        dibujo: { pose: 'voEspera', x: 0.45 },
      },
      {
        titulo: 'Me muevo de costado',
        texto: 'Paso corto al lado y junto el otro pie. No cruzo los pies.',
        dibujo: {
          pose: 'voEspera',
          x: 0.4,
          pelo: 'largo',
          objetos: [
            { tipo: 'cono', x: 0.1 },
            { tipo: 'cono', x: 0.9 },
          ],
          flechas: [
            { desde: [0.55, 0.08], hasta: [0.88, 0.08] },
            { desde: [0.3, 0.08], hasta: [0.12, 0.08] },
          ],
        },
      },
      {
        titulo: 'Llego al balón',
        texto: 'Llego a tiempo, me paro firme y recibo el balón.',
        dibujo: {
          pose: 'antebrazos',
          x: 0.5,
          balon: { tipo: 'voley', en: 'manos', dx: 0.04, dy: -0.08 },
          objetos: [{ tipo: 'cono', x: 0.12 }],
          flecha: { desde: [0.18, 0.5], hasta: [0.36, 0.5] },
        },
      },
    ],
    cancha: [
      'Practico la posición de espera.',
      'Me muevo de costado entre los conos, ida y vuelta.',
      'Me muevo y atrapo un balón lanzado a un lado.',
      'Me muevo y voleo o recibo el balón lanzado.',
    ],
    marca: 'pinto un círculo por cada balón al que llego a tiempo.',
    juego: '«Defiende tu casa»: cuido mi cuadrado; gano un punto si llego al balón antes de que pique.',
    casa: {
      texto:
        'Juega al espejo con alguien de tu familia: uno se mueve de costado y el otro lo sigue en posición de espera.',
      pregunta: '¿Por qué no cruzo los pies cuando me muevo de costado?',
    },
    registro: {
      ser: 'Respeté el turno de mi compañero.',
      saber: 'Puedo explicar la posición de espera.',
      hacer: 'Balones a los que llegué a tiempo',
    },
  },
  'vo4-dos': {
    concepto:
      'En el mini vóley 2 contra 2 cada equipo toca el balón hasta 2 veces y lo pasa. El balón no se agarra. Cada jugada vale un punto.',
    claves: ['2 toques y paso', 'no agarro el balón', 'cada jugada: 1 punto', 'respeto al juez'],
    pasos: [
      {
        titulo: 'Saco para empezar',
        texto: 'Saco desde atrás, por encima de la cuerda.',
        dibujo: {
          pose: 'saqueGolpe',
          x: 0.3,
          objetos: [{ tipo: 'cuerda', x: 0.66 }],
          balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 },
          flecha: { desde: [0.56, 0.42], hasta: [0.94, 0.04], comba: -0.2 },
        },
      },
      {
        titulo: 'Dos toques y paso',
        texto: 'Mi pareja recibe y yo paso al otro lado. No agarro el balón.',
        dibujo: {
          personas: [
            { pose: 'antebrazos', x: 0.2, escala: 0.9 },
            { pose: 'voleo', x: 0.62, pelo: 'largo', escala: 0.9 },
          ],
          balon: { tipo: 'voley', x: 0.62, y: 0.06 },
          flecha: { desde: [0.3, 0.4], hasta: [0.54, 0.1], comba: -0.3 },
        },
      },
      {
        titulo: 'Cuento el punto',
        texto: 'Si el balón cae en el otro campo, es punto para mi equipo.',
        dibujo: {
          pose: 'festejar',
          x: 0.28,
          objetos: [{ tipo: 'cuerda', x: 0.52 }],
          balon: { tipo: 'voley', x: 0.86, y: 0.92 },
        },
      },
    ],
    cancha: [
      'Aprendo las reglas: saque, 2 toques, no agarro.',
      'Aprendo a contar: cada jugada vale un punto.',
      'Juego partidos a 5 puntos con otros rivales.',
      'Cuando espero, soy juez: cuento puntos y faltas.',
    ],
    marca: 'pinto un círculo por cada saque válido.',
    juego: '«Liga relámpago» 2 contra 2 en mini canchas con cuerda: gana la pareja que gana más partidos.',
    casa: {
      texto:
        'Con un globo y una fila de sillas como red, juega 2 contra 2 con tu familia. Cuenten los puntos como en clase.',
      pregunta: '¿Es punto o falta si agarro el balón con las manos?',
    },
    registro: {
      ser: 'Acepté lo que decidió el juez.',
      saber: 'Sé cuándo es punto y cuándo es falta.',
      hacer: 'Saques válidos en el partido',
    },
  },
  'vo4-festival': {
    concepto:
      'En el festival todos jugamos, todos sacamos y todos saludamos al rival. Lo más importante es el juego limpio.',
    claves: ['saludo al rival', 'todos sacamos', 'acepto el resultado', 'soy un buen juez'],
    pasos: [
      {
        titulo: 'Saludo al rival',
        texto: 'Antes de jugar, doy la mano a la pareja del otro lado.',
        dibujo: {
          personas: [
            { pose: 'voDarMano', x: 0.33, pelo: 'largo' },
            { pose: 'voDarMano', x: 0.67, espejo: true },
          ],
        },
      },
      {
        titulo: 'Juego limpio',
        texto: 'Recibo, paso y saco con respeto. Si espero, soy juez.',
        dibujo: {
          pose: 'antebrazos',
          x: 0.4,
          pelo: 'largo',
          balon: { tipo: 'voley', en: 'manos', dx: 0.04, dy: -0.08 },
        },
      },
      {
        titulo: 'Acepto el resultado',
        texto: 'Gane o pierda, felicito al otro equipo.',
        dibujo: {
          personas: [
            { pose: 'saludar', x: 0.3 },
            { pose: 'festejar', x: 0.7, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Juego partidos 2 contra 2 de 5 minutos.',
      'Mi pareja juega con todas las parejas.',
      'Cuando espero, soy juez.',
    ],
    juego: '«Premio al juego limpio»: cada equipo elige a otro que jugó con respeto.',
    casa: {
      texto:
        'Cuéntale a tu familia qué equipo jugó con más respeto y por qué. Juntos piensen cómo saludar al rival.',
      pregunta: '¿Qué hago cuando mi equipo pierde un partido?',
    },
    registro: {
      ser: 'Saludé al rival y acepté el resultado.',
      saber: 'Puedo explicar qué es el juego limpio.',
      hacer: 'Hice un saque válido en el partido.',
    },
  },
  'vo5-rotacion': {
    concepto:
      'La cancha tiene 6 zonas. Cuando mi equipo gana el saque, rotamos: cada uno pasa a la zona siguiente, como las agujas del reloj.',
    claves: ['6 zonas', 'giro como el reloj', 'saco desde la zona 1', 'cuido mi zona'],
    pasos: [
      {
        titulo: 'Conozco mi zona',
        texto: 'Me paro en mi zona. La zona 1 es la de atrás, a la derecha.',
        dibujo: {
          pose: 'voEspera',
          x: 0.45,
          objetos: [
            { tipo: 'cono', x: 0.12 },
            { tipo: 'cono', x: 0.88 },
          ],
        },
      },
      {
        titulo: 'Roto como el reloj',
        texto: 'Al ganar el saque, paso a la zona siguiente.',
        dibujo: {
          pose: 'caminar',
          x: 0.4,
          pelo: 'largo',
          objetos: [
            { tipo: 'cono', x: 0.12 },
            { tipo: 'cono', x: 0.88 },
          ],
          flecha: { desde: [0.6, 0.15], hasta: [0.86, 0.6], comba: -0.3 },
        },
      },
      {
        titulo: 'Saco desde la zona 1',
        texto: 'El que llega a la zona 1 es el que saca.',
        dibujo: {
          pose: 'saqueGolpe',
          x: 0.35,
          balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 },
          flecha: { desde: [0.62, 0.42], hasta: [0.94, 0.1], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'Marcamos las 6 zonas con conos y números.',
      'Roto sin balón, como las agujas del reloj.',
      'Voleo en tríos y voy a la zona que me dicen.',
      'Roto después de cada saque ganado.',
    ],
    juego: '«Mini partido 4 contra 4»: si un equipo rota mal, pierde el punto.',
    casa: {
      texto:
        'Pon 6 cuadernos en el suelo como las zonas de la cancha. Con tu familia, roten como las agujas del reloj.',
      pregunta: '¿Desde qué zona se saca?',
    },
    registro: {
      ser: 'Ayudé al compañero que se confundió.',
      saber: 'Puedo decir dónde está cada zona.',
      hacer: 'Roté bien, como las agujas del reloj.',
    },
  },
  'vo5-colocacion': {
    concepto:
      'Colocar es levantar el balón con los dedos para que un compañero lo pase. El colocador está en la zona 3 y lo manda a la zona 2 o 4.',
    claves: ['dedos en triángulo', 'miro el blanco', 'estiro brazos y piernas', 'si fallo, pruebo'],
    pasos: [
      {
        titulo: 'Me pongo debajo',
        texto: 'Me muevo bajo el balón y hago el triángulo con los dedos.',
        dibujo: { pose: 'voleo', x: 0.45, balon: { tipo: 'voley', en: 'cabeza', dx: 0.08, dy: -0.22 } },
      },
      {
        titulo: 'Miro el blanco',
        texto: 'Antes de tocar, miro a dónde quiero mandar el balón.',
        dibujo: {
          pose: 'voleo',
          x: 0.3,
          pelo: 'largo',
          balon: { tipo: 'voley', en: 'cabeza', dx: 0.08, dy: -0.22 },
          objetos: [{ tipo: 'aro', x: 0.8 }],
        },
      },
      {
        titulo: 'Empujo hacia el blanco',
        texto: 'Estiro brazos y piernas. El balón cae dentro del aro.',
        dibujo: {
          pose: 'voleo',
          x: 0.25,
          objetos: [{ tipo: 'aro', x: 0.8 }],
          balon: { tipo: 'voley', x: 0.55, y: 0.08 },
          flecha: { desde: [0.62, 0.1], hasta: [0.8, 0.78], comba: -0.3 },
        },
      },
    ],
    cancha: [
      'Voleo a un blanco dibujado en la pared.',
      'Voleo por encima de mi cabeza a un aro a 3 pasos.',
      'En la zona 3, recibo y coloco a la zona 4.',
      'Coloco a la zona 2 o 4, la que me dicen.',
    ],
    marca: 'pinto un círculo por cada balón que llega al blanco.',
    juego: '«Tiro al blanco»: gano un punto por cada balón que cae dentro del aro.',
    casa: {
      texto:
        'Pon una olla o un balde vacío a 3 pasos. Con un globo o una pelota de papel, haz voleos para meterla adentro.',
      registro: 'Entraron: ____ de 10',
      pregunta: '¿Por qué miro el blanco antes de tocar el balón?',
    },
    registro: {
      ser: 'Seguí intentando cuando fallé.',
      saber: 'Sé qué hace el colocador y en qué zona está.',
      hacer: 'Colocaciones que llegaron al blanco',
    },
  },
  'vo5-saques': {
    concepto:
      'Un buen saque no sólo pasa la red: va a la zona que elijo. Así al rival le cuesta más recibirlo.',
    claves: ['elijo la zona', 'miro antes de sacar', 'palma firme', 'acepto si fallo'],
    pasos: [
      {
        titulo: 'Elijo la zona',
        texto: 'Miro el otro campo y digo a qué zona va mi saque.',
        dibujo: {
          pose: 'saquePrepara',
          x: 0.25,
          balon: { tipo: 'voley', en: 'manoA', dy: -0.02 },
          objetos: [
            { tipo: 'cuerda', x: 0.5 },
            { tipo: 'cono', x: 0.88 },
          ],
        },
      },
      {
        titulo: 'Llevo el brazo atrás',
        texto: 'El brazo que golpea va hacia atrás, como un péndulo.',
        dibujo: {
          pose: 'saqueAtras',
          x: 0.45,
          pelo: 'largo',
          balon: { tipo: 'voley', en: 'manoA' },
          flecha: { desde: 'manoD', hasta: [0.18, 0.78], comba: 0.3 },
        },
      },
      {
        titulo: 'Golpeo hacia la zona',
        texto: 'Palma firme, desde abajo. El balón va a la zona elegida.',
        dibujo: {
          pose: 'saqueGolpe',
          x: 0.22,
          balon: { tipo: 'voley', en: 'manoD', dx: 0.08, dy: -0.12 },
          objetos: [
            { tipo: 'cuerda', x: 0.5 },
            { tipo: 'cono', x: 0.88 },
          ],
          flecha: { desde: [0.42, 0.42], hasta: [0.86, 0.72], comba: -0.45 },
        },
      },
    ],
    cancha: [
      'Estación 1: saco a las zonas 1, 5 y 6.',
      'Estación 2: pruebo el saque alto.',
      'Estación 3: recibo el saque con la tabla.',
      'Estación 4: me muevo y voleo.',
    ],
    marca: 'pinto un círculo por cada saque que llega a la zona.',
    juego: '«4 contra 4 con rotación»: antes de sacar, digo a qué zona va mi saque.',
    casa: {
      texto:
        'Pon 3 cuadernos en el suelo como zonas. Con una pelota de papel, saca a la que te diga alguien de tu familia.',
      registro: 'Llegaron a la zona: ____ de 10',
      pregunta: '¿Para qué sirve sacar a una zona elegida?',
    },
    registro: {
      ser: 'Acepté mis fallos y los de los demás.',
      saber: 'Sé desde dónde se saca y cuándo rotamos.',
      hacer: 'Saques que llegaron a la zona pedida',
    },
  },
  'vo5-torneo': {
    concepto:
      'En el torneo mi equipo muestra lo que aprendió en el mes: rotar, volear y sacar. Elegimos una mejora y la cuidamos en cada partido.',
    claves: ['rotamos siempre', 'cuido mi posición', 'respeto al árbitro', 'cuidamos la mejora'],
    pasos: [
      {
        titulo: 'Elegimos una mejora',
        texto: 'Con mi equipo, decidimos qué vamos a hacer mejor.',
        dibujo: {
          personas: [
            { pose: 'saludar', x: 0.3 },
            { pose: 'parado', x: 0.7, espejo: true, pelo: 'largo' },
          ],
        },
      },
      {
        titulo: 'Rotamos y jugamos',
        texto: 'Rotamos en cada saque ganado y cuido mi posición.',
        dibujo: {
          pose: 'voleo',
          x: 0.3,
          pelo: 'largo',
          objetos: [{ tipo: 'red', x: 0.62 }],
          balon: { tipo: 'voley', en: 'cabeza', dx: 0.08, dy: -0.22 },
        },
      },
      {
        titulo: 'Respeto al árbitro',
        texto: 'Acepto lo que marca el árbitro y saludo al rival.',
        dibujo: {
          personas: [
            { pose: 'voDarMano', x: 0.33 },
            { pose: 'voDarMano', x: 0.67, espejo: true },
          ],
        },
      },
    ],
    cancha: [
      'Juego partidos 4 contra 4 a 10 puntos.',
      'Rotamos siempre: es obligatorio.',
      'Mostramos la mejora que elegimos.',
    ],
    juego: '«La final»: al terminar, se reconoce al equipo que mejor rotó.',
    casa: {
      texto:
        'Cuéntale a tu familia qué mejora eligió tu equipo y si la lograron. Pídeles una idea para el próximo torneo.',
      pregunta: '¿Qué mejora eligió tu equipo y cómo la mostraron?',
    },
    registro: {
      ser: 'Respeté al rival y al árbitro.',
      saber: 'Puedo explicar la mejora que eligió mi equipo.',
      hacer: 'Saqué y voleé bien en el partido.',
    },
  },
  'vo5-recepcion': {
    concepto:
      'Para recibir el saque, mi equipo se pone en semicírculo. El que está más cerca dice «¡mía!» y manda el balón a la zona 3, al colocador.',
    claves: ['semicírculo', 'el más cerca: «¡mía!»', 'tabla de brazos', 'apunto a la zona 3'],
    pasos: [
      {
        titulo: 'Formamos el semicírculo',
        texto: 'Nos ponemos como media luna, en posición de espera.',
        dibujo: {
          personas: [
            { pose: 'voEspera', x: 0.18, escala: 0.82 },
            { pose: 'voEspera', x: 0.5, pelo: 'largo', escala: 0.82 },
            { pose: 'voEspera', x: 0.82, escala: 0.82 },
          ],
        },
      },
      {
        titulo: 'Digo «¡mía!»',
        texto: 'Si el balón viene a mí, aviso fuerte.',
        dibujo: {
          pose: 'saludar',
          x: 0.35,
          pelo: 'largo',
          balon: { tipo: 'voley', x: 0.85, y: 0.15 },
          flecha: { desde: [0.82, 0.25], hasta: [0.62, 0.45], comba: 0.2 },
        },
      },
      {
        titulo: 'Mando a la zona 3',
        texto: 'Recibo con la tabla y el balón va al colocador.',
        dibujo: {
          personas: [
            { pose: 'antebrazos', x: 0.25, pelo: 'largo' },
            { pose: 'voleo', x: 0.8, espejo: true },
          ],
          balon: { tipo: 'voley', x: 0.52, y: 0.12 },
          flecha: { desde: [0.38, 0.4], hasta: [0.68, 0.18], comba: -0.35 },
        },
      },
    ],
    cancha: [
      'Formo el semicírculo sin balón.',
      'Recibo saques suaves y los mando a la zona 3.',
      'Si estoy más cerca, digo «¡mía!».',
      'Recibimos, colocamos y pasamos al otro lado.',
    ],
    marca: 'pinto un círculo por cada balón que llega a la zona 3.',
    juego: '«Punto doble»: 4 contra 4; si la recepción llega al colocador, el punto vale doble.',
    casa: {
      texto:
        'Juega con un globo y tu familia en semicírculo: uno lo lanza y el que está más cerca dice «¡mía!» y lo recibe.',
      pregunta: '¿Quién recibe si el balón cae entre dos compañeros?',
    },
    registro: {
      ser: 'Me comuniqué: dije «¡mía!».',
      saber: 'Sé a qué zona va la recepción y por qué.',
      hacer: 'Recepciones que llegaron a la zona 3',
    },
  },
  'vo5-arbitro': {
    concepto:
      'El árbitro cuida las reglas y las muestra con señales: punto, falta, balón fuera. Si conozco las señales, juego mejor y respeto al que arbitra.',
    claves: ['pito y señalo', '4 toques: falta', 'tocar la red: falta', 'respeto al árbitro'],
    pasos: [
      {
        titulo: 'Pito con el silbato',
        texto: 'Cuando termina la jugada, pito fuerte para que todos paren.',
        dibujo: {
          pose: 'beber',
          x: 0.45,
          objetos: [{ tipo: 'silbato', x: 0.6, y: 0.36 }],
        },
      },
      {
        titulo: 'Señalo el punto',
        texto: 'Estiro el brazo hacia el lado del equipo que ganó el punto.',
        dibujo: {
          pose: 'voSenalar',
          x: 0.35,
          pelo: 'largo',
          flecha: { desde: [0.72, 0.3], hasta: [0.95, 0.3] },
        },
      },
      {
        titulo: 'Marco la falta',
        texto: '¿Cuatro toques? Levanto la mano y muestro 4 dedos.',
        dibujo: { pose: 'saludar', x: 0.45 },
      },
    ],
    cancha: [
      'Aprendo las señales: punto, falta, fuera y cambio de saque.',
      'Aprendo las faltas: agarrar, 4 toques y tocar la red.',
      'Cuando espero, arbitro con silbato o con palmas.',
    ],
    marca: 'pinto un círculo por cada señal correcta que hago.',
    juego: '«Partido con árbitro»: 4 contra 4 con árbitro, anotador y jueces de línea del curso.',
    casa: {
      texto:
        'Enseña a tu familia 3 señales del árbitro. Luego hazlas tú y que ellos adivinen qué significa cada una.',
      pregunta: '¿Es falta si mi equipo toca el balón 4 veces? ¿Por qué?',
    },
    registro: {
      ser: 'Respeté al árbitro aunque no estuve de acuerdo.',
      saber: 'Conozco las señales de punto, falta y fuera.',
      hacer: 'Señales correctas como árbitro',
    },
  },
  'vo5-cuatro': {
    concepto:
      'Una buena jugada tiene tres toques: recibo, coloco y paso al otro lado. Así mi equipo prepara el balón y no se lo regala al rival.',
    claves: ['1: recibo', '2: coloco', '3: paso', 'el balón es para todos'],
    pasos: [
      {
        titulo: 'Recibo',
        texto: 'Primer toque: recibo con la tabla de brazos.',
        dibujo: {
          pose: 'antebrazos',
          x: 0.4,
          balon: { tipo: 'voley', en: 'manos', dx: 0.04, dy: -0.08 },
          flecha: { desde: [0.95, 0.15], hasta: [0.74, 0.5], comba: 0.2 },
        },
      },
      {
        titulo: 'Coloco',
        texto: 'Segundo toque: levanto el balón con los dedos.',
        dibujo: {
          pose: 'voleo',
          x: 0.45,
          pelo: 'largo',
          balon: { tipo: 'voley', en: 'cabeza', dx: 0.08, dy: -0.22 },
        },
      },
      {
        titulo: 'Paso al otro lado',
        texto: 'Tercer toque: mando el balón por encima de la red.',
        dibujo: {
          pose: 'voleo',
          x: 0.3,
          objetos: [{ tipo: 'red', x: 0.62 }],
          balon: { tipo: 'voley', x: 0.52, y: 0.08 },
          flecha: { desde: [0.56, 0.1], hasta: [0.92, 0.3], comba: -0.25 },
        },
      },
    ],
    cancha: [
      'Hago los tres toques sin red: recibo, coloco y paso.',
      'En cuartetos, tres toques por encima de la cuerda.',
      'Juego partidos a 7 puntos y rotamos.',
    ],
    marca: 'pinto un círculo por cada jugada de tres toques.',
    juego: '«Liga 4 contra 4»: el punto que se gana con tres toques vale doble.',
    casa: {
      texto:
        'Con un globo y dos personas de tu familia, hagan los tres toques: recibir, colocar y pasar.',
      registro: 'Tres toques seguidos: ____ veces',
      pregunta: '¿Cómo se llama el segundo toque y para qué sirve?',
    },
    registro: {
      ser: 'Pasé el balón a todos mis compañeros.',
      saber: 'Puedo nombrar los tres toques en orden.',
      hacer: 'Jugadas de tres toques',
    },
  },
  'vo5-festival': {
    concepto:
      'En la liga del curso jugamos con tres toques, rotamos y nos turnamos para arbitrar. Gana el equipo que juega en equipo y respeta al árbitro.',
    claves: ['tres toques', 'rotamos', 'arbitro con respeto', 'saludo al rival'],
    pasos: [
      {
        titulo: 'Jugamos con tres toques',
        texto: 'Recibo, coloco y paso: el balón toca a todo mi equipo.',
        dibujo: {
          personas: [
            { pose: 'antebrazos', x: 0.22, escala: 0.9 },
            { pose: 'voleo', x: 0.65, pelo: 'largo', escala: 0.9 },
          ],
          balon: { tipo: 'voley', x: 0.65, y: 0.06 },
          flecha: { desde: [0.32, 0.4], hasta: [0.56, 0.1], comba: -0.3 },
        },
      },
      {
        titulo: 'Arbitro un partido',
        texto: 'Cuando espero, arbitro o anoto los puntos.',
        dibujo: {
          pose: 'voSenalar',
          x: 0.35,
          flecha: { desde: [0.72, 0.3], hasta: [0.95, 0.3] },
        },
      },
      {
        titulo: 'Saludo al final',
        texto: 'Gane o pierda, doy la mano al rival y al árbitro.',
        dibujo: {
          personas: [
            { pose: 'voDarMano', x: 0.33, pelo: 'largo' },
            { pose: 'voDarMano', x: 0.67, espejo: true },
          ],
        },
      },
    ],
    cancha: [
      'Juego la liga 4 contra 4 con rotación.',
      'Los partidos son a 7 puntos.',
      'Cuando espero, arbitro y anoto.',
    ],
    juego: '«La final»: al terminar, se reconoce al equipo que mejor rotó y arbitró.',
    casa: {
      texto:
        'Cuéntale a tu familia qué rol cumpliste en la liga: jugador, árbitro o anotador. Explícales qué hace cada uno.',
      pregunta: '¿Qué hace el anotador en un partido?',
    },
    registro: {
      ser: 'Respeté al rival y al árbitro.',
      saber: 'Puedo explicar qué hacen el árbitro y el anotador.',
      hacer: 'Jugué con tres toques en el partido.',
    },
  },
  'vo6-ataque': {
    concepto:
      'El ataque tiene tres toques: uno recibe, otro coloca desde la zona 3 y otro remata desde la zona 2 o 4. Cada uno cumple su rol.',
    claves: ['recibo, coloco, remato', '3 pasos y salto', 'golpeo arriba', 'hablo con mi equipo'],
    pasos: [
      {
        titulo: 'Corro 3 pasos',
        texto: 'Me acerco a la red con 3 pasos y freno con los dos pies.',
        dibujo: {
          pose: 'correr',
          x: 0.3,
          objetos: [{ tipo: 'red', x: 0.72 }],
          flecha: { desde: [0.05, 0.95], hasta: [0.6, 0.95] },
        },
      },
      {
        titulo: 'Salto y armo el brazo',
        texto: 'Salto con impulso de brazos y llevo la mano atrás.',
        dibujo: {
          pose: 'voRemateArmar',
          x: 0.38,
          pelo: 'largo',
          objetos: [{ tipo: 'red', x: 0.68 }],
          balon: { tipo: 'voley', x: 0.58, y: 0.06 },
        },
      },
      {
        titulo: 'Remato el balón',
        texto: 'Golpeo el balón arriba, con la mano abierta, hacia el otro campo.',
        dibujo: {
          pose: 'voRemateGolpe',
          x: 0.35,
          objetos: [{ tipo: 'red', x: 0.62 }],
          balon: { tipo: 'voley', en: 'manoD', dx: 0.05, dy: -0.04 },
          flecha: { desde: [0.66, 0.08], hasta: [0.95, 0.8], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Corro 3 pasos, salto y muevo el brazo, sin balón.',
      'Remato un balón que me lanza un compañero.',
      'En tríos: uno recibe, otro coloca y otro remata.',
      'Colocador en la zona 3; atacantes en las zonas 2 y 4.',
    ],
    marca: 'pinto un círculo por cada jugada de 3 toques.',
    juego: '«Punto doble»: si mi equipo usa los 3 toques, el punto vale doble.',
    casa: {
      texto:
        'Con tapas o botones, arma una cancha en la mesa y muestra a tu familia el camino del balón en un ataque.',
      pregunta: '¿En qué zona está el colocador y qué hace?',
    },
    registro: {
      ser: 'Me comuniqué con mi equipo.',
      saber: 'Sé qué hacen el que recibe, el que coloca y el que ataca.',
      hacer: 'Jugadas de 3 toques completas',
    },
  },
  'vo6-defensa': {
    concepto:
      'Defender es no dejar caer el balón en mi campo. Me pongo bajo, miro al atacante para adivinar a dónde irá y cubro a mis compañeros.',
    claves: ['posición baja', 'miro al atacante', 'cuido mi zona', 'cubro al compañero'],
    pasos: [
      {
        titulo: 'Me pongo bajo',
        texto: 'Piernas bien dobladas y brazos listos para un balón fuerte.',
        dibujo: { pose: 'voEspera', x: 0.45, pelo: 'largo' },
      },
      {
        titulo: 'Leo el ataque',
        texto: 'Miro el brazo del atacante para saber a dónde va el balón.',
        dibujo: {
          personas: [
            { pose: 'voEspera', x: 0.22, escala: 0.9 },
            { pose: 'voRemateArmar', x: 0.78, espejo: true, escala: 0.9 },
          ],
          balon: { tipo: 'voley', x: 0.6, y: 0.06 },
          flecha: { desde: [0.54, 0.12], hasta: [0.36, 0.45], comba: 0.15 },
        },
      },
      {
        titulo: 'Salvo el balón',
        texto: 'Recibo con la tabla y el balón sube para mi equipo.',
        dibujo: {
          pose: 'antebrazos',
          x: 0.4,
          balon: { tipo: 'voley', en: 'manos', dx: 0.04, dy: -0.08 },
          flecha: { desde: [0.62, 0.45], hasta: [0.68, 0.05], comba: -0.2 },
        },
      },
    ],
    cancha: [
      'En posición baja, recibo con la tabla balones fuertes.',
      'Cuando un compañero ataca, me acerco a cubrirlo.',
      'Miro al atacante y adivino a dónde va el balón.',
      'Defensa por zonas: cuido la mía.',
    ],
    marca: 'pinto un círculo por cada balón que defiendo.',
    juego: '«Salva el balón»: 3 atacan y 4 defienden; la defensa suma un punto por cada balón salvado.',
    casa: {
      texto:
        'Con un globo y tu familia: ellos lo empujan hacia el suelo y tú lo salvas con la tabla de brazos antes de que caiga.',
      registro: 'Globos salvados: ____ de 10',
      pregunta: '¿Qué miras del atacante para saber a dónde irá el balón?',
    },
    registro: {
      ser: 'Me esforcé por mi equipo.',
      saber: 'Sé qué es la cobertura y para qué sirve.',
      hacer: 'Balones defendidos',
    },
  },
  'vo6-sistemas': {
    concepto:
      'Un sistema es el plan de mi equipo: cómo recibimos el saque, quién coloca, quién ataca y cómo defendemos. Lo cumplimos todo el partido.',
    claves: ['recibimos en «W»', 'coloca la zona 3', 'ataco o cubro', 'cumplo mi rol'],
    pasos: [
      {
        titulo: 'Recibimos en «W»',
        texto: 'Nos ponemos en forma de W para recibir el saque.',
        dibujo: {
          personas: [
            { pose: 'voEspera', x: 0.18, escala: 0.82 },
            { pose: 'voEspera', x: 0.5, pelo: 'largo', escala: 0.82 },
            { pose: 'voEspera', x: 0.82, escala: 0.82 },
          ],
        },
      },
      {
        titulo: 'Colocamos y atacamos',
        texto: 'El de la zona 3 coloca y un compañero remata.',
        dibujo: {
          personas: [
            { pose: 'voleo', x: 0.22, pelo: 'largo', escala: 0.9 },
            { pose: 'voRemateArmar', x: 0.66, escala: 0.9 },
          ],
          balon: { tipo: 'voley', x: 0.84, y: 0.05 },
          flecha: { desde: [0.3, 0.1], hasta: [0.76, 0.04], comba: -0.25 },
        },
      },
      {
        titulo: 'Cubrimos y defendemos',
        texto: 'Si atacamos, me acerco a cubrir. Luego vuelvo a defender.',
        dibujo: {
          pose: 'voEspera',
          x: 0.4,
          flecha: { desde: [0.1, 0.95], hasta: [0.3, 0.95] },
          objetos: [{ tipo: 'red', x: 0.72 }],
        },
      },
    ],
    cancha: [
      'Estación 1: recibimos el saque en «W».',
      'Estación 2: coloco desde la zona 3.',
      'Estación 3: remato sencillo.',
      'Estación 4: cubro al compañero que ataca.',
    ],
    juego: '«Nuestro plan»: cada equipo escribe su plan antes del partido y lo cumple en la cancha.',
    casa: {
      texto:
        'Dibuja la cancha en una hoja y explica a tu familia el plan de tu equipo: quién coloca, quién ataca y cómo defienden.',
      pregunta: '¿Qué hace tu equipo cuando pasa de atacar a defender?',
    },
    registro: {
      ser: 'Acepté el rol que me tocó.',
      saber: 'Puedo explicar el plan de juego de mi equipo.',
      hacer: 'Cumplí las acciones del plan.',
    },
  },
  'vo6-torneo': {
    concepto:
      'En el torneo usamos el plan que escribimos. En el tiempo muerto, el equipo se junta para ver qué falla y cambiar la táctica.',
    claves: ['sigo el plan', 'en el tiempo muerto hablo', 'cambiamos y probamos', 'me controlo'],
    pasos: [
      {
        titulo: 'Jugamos con el plan',
        texto: 'Cada uno ocupa su zona y cumple su rol.',
        dibujo: {
          pose: 'voleo',
          x: 0.3,
          objetos: [{ tipo: 'red', x: 0.62 }],
          balon: { tipo: 'voley', en: 'cabeza', dx: 0.08, dy: -0.22 },
        },
      },
      {
        titulo: 'Tiempo muerto',
        texto: 'Nos juntamos, vemos qué falla y decidimos qué cambiar.',
        dibujo: {
          personas: [
            { pose: 'saludar', x: 0.3 },
            { pose: 'parado', x: 0.7, espejo: true, pelo: 'largo' },
          ],
        },
      },
      {
        titulo: 'Me controlo',
        texto: 'Gane o pierda, respiro hondo y respeto al rival.',
        dibujo: { pose: 'respirar', x: 0.45, pelo: 'largo' },
      },
    ],
    cancha: [
      'Jugamos el torneo con el plan de la clase anterior.',
      'En cada partido pedimos un tiempo muerto.',
      'Cambiamos la táctica y la probamos.',
    ],
    juego: '«La final»: al terminar, vemos qué cambió después del tiempo muerto.',
    casa: {
      texto: 'Cuéntale a tu familia qué cambió tu equipo en el tiempo muerto y si funcionó.',
      pregunta: '¿Para qué sirve un tiempo muerto?',
    },
    registro: {
      ser: 'Me controlé durante la competencia.',
      saber: 'Puedo explicar qué cambiamos en el tiempo muerto.',
      hacer: 'Apliqué el sistema de mi equipo en el partido.',
    },
  },
  'vo6-bloqueo': {
    concepto:
      'El bloqueo es un salto junto a la red, con los brazos arriba, para frenar el remate del rival. Mis manos son una pared firme.',
    claves: ['manos firmes', 'dedos abiertos', 'no toco la red', 'salto con mi pareja'],
    pasos: [
      {
        titulo: 'Me pongo frente a él',
        texto: 'Me muevo de costado junto a la red hasta quedar frente al atacante.',
        dibujo: {
          pose: 'voBloqueoListo',
          x: 0.4,
          objetos: [{ tipo: 'red', x: 0.66 }],
          flecha: { desde: [0.08, 0.95], hasta: [0.28, 0.95] },
        },
      },
      {
        titulo: 'Salto con brazos arriba',
        texto: 'Salto derecho, con los brazos estirados y los dedos abiertos.',
        dibujo: {
          pose: 'bloqueo',
          x: 0.42,
          pelo: 'largo',
          objetos: [{ tipo: 'red', x: 0.66 }],
          flecha: { desde: [0.2, 0.9], hasta: [0.2, 0.45] },
        },
      },
      {
        titulo: 'Freno el balón',
        texto: 'El balón choca en mis manos y vuelve al otro campo.',
        dibujo: {
          personas: [
            { pose: 'bloqueo', x: 0.2, escala: 0.85 },
            { pose: 'voRemateGolpe', x: 0.86, espejo: true, escala: 0.85 },
          ],
          objetos: [{ tipo: 'red', x: 0.38, t: 0.8 }],
          balon: { tipo: 'voley', x: 0.44, y: 0.06 },
          flecha: { desde: [0.5, 0.14], hasta: [0.68, 0.9], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Salto de bloqueo sin balón: manos firmes, dedos abiertos.',
      'Me muevo junto a la red y salto frente al atacante.',
      'Bloqueo un balón lanzado por encima de la cuerda.',
      'Bloqueo de dos: saltamos juntos frente al atacante.',
    ],
    marca: 'pinto un círculo por cada bloqueo con manos firmes.',
    juego: '«Bloqueo doble»: en el partido, el punto que se gana con un bloqueo vale doble.',
    casa: {
      texto:
        'Frente a una pared, salta 10 veces con los brazos arriba y las manos abiertas, sin tocarla. Alguien de tu familia mira.',
      registro: 'Saltos sin tocar la pared: ____ de 10',
      pregunta: '¿Por qué no puedo tocar la red cuando bloqueo?',
    },
    registro: {
      ser: 'Me coordiné con mi compañero de bloqueo.',
      saber: 'Sé para qué sirve el bloqueo.',
      hacer: 'Bloqueos con las manos firmes',
    },
  },
  'vo6-remate': {
    concepto:
      'El remate es el golpe que termina la jugada. Corro 3 pasos, salto y golpeo con la mano abierta hacia una zona libre del rival.',
    claves: ['3 pasos y salto', 'mano abierta y firme', 'busco la zona libre', 'celebro sin burlarme'],
    pasos: [
      {
        titulo: 'Corro 3 pasos',
        texto: 'Corro hacia la red y freno con los dos pies para saltar.',
        dibujo: {
          pose: 'correr',
          x: 0.3,
          pelo: 'largo',
          objetos: [{ tipo: 'red', x: 0.72 }],
          flecha: { desde: [0.05, 0.95], hasta: [0.6, 0.95] },
        },
      },
      {
        titulo: 'Salto y armo el brazo',
        texto: 'En el aire, llevo la mano abierta atrás de la cabeza.',
        dibujo: {
          pose: 'voRemateArmar',
          x: 0.38,
          objetos: [{ tipo: 'red', x: 0.68 }],
          balon: { tipo: 'voley', x: 0.58, y: 0.06 },
        },
      },
      {
        titulo: 'Remato a la zona libre',
        texto: 'Golpeo fuerte hacia abajo, a donde no hay rival.',
        dibujo: {
          pose: 'voRemateGolpe',
          x: 0.3,
          pelo: 'largo',
          objetos: [
            { tipo: 'red', x: 0.55 },
            { tipo: 'cono', x: 0.92 },
          ],
          balon: { tipo: 'voley', en: 'manoD', dx: 0.05, dy: -0.04 },
          flecha: { desde: [0.6, 0.08], hasta: [0.9, 0.78], comba: -0.15 },
        },
      },
    ],
    cancha: [
      'Golpeo contra la pared con la mano abierta y firme.',
      'Remato un balón que me lanza un compañero.',
      'Remato a las zonas marcadas con conos.',
      'Hacemos tres toques y termino con un remate dirigido.',
    ],
    marca: 'pinto un círculo por cada remate que cae en la zona.',
    juego: '«Zona elegida»: en el partido, el remate que cae en la zona elegida vale doble.',
    casa: {
      texto:
        'Lánzate una bolita de papel y golpéala con la mano abierta para que caiga sobre un cuaderno puesto a 3 pasos.',
      registro: 'Cayeron en el cuaderno: ____ de 10',
      pregunta: '¿Por qué conviene rematar a una zona libre?',
    },
    registro: {
      ser: 'Celebré el punto sin burlarme del rival.',
      saber: 'Puedo explicar los 3 pasos del remate.',
      hacer: 'Remates que cayeron en la zona pedida',
    },
  },
  'vo6-organizacion': {
    concepto:
      'Organizar un campeonato es formar equipos parejos, armar el fixture y repartir los roles. Así todos juegan y todos ayudan.',
    claves: ['equipos parejos', 'todos contra todos', 'cada uno con su rol', 'acepto mi equipo'],
    pasos: [
      {
        titulo: 'Formamos equipos',
        texto: 'Equipos parejos: mezclamos a los que juegan más y a los que juegan menos.',
        dibujo: {
          personas: [
            { pose: 'parado', x: 0.18, escala: 0.82 },
            { pose: 'saludar', x: 0.5, pelo: 'largo', escala: 0.82 },
            { pose: 'parado', x: 0.82, espejo: true, escala: 0.82 },
          ],
        },
      },
      {
        titulo: 'Armamos el fixture',
        texto: 'Anotamos en la pizarra quién juega contra quién: todos contra todos.',
        dibujo: {
          pose: 'voSenalar',
          x: 0.35,
          pelo: 'largo',
          objetos: [{ tipo: 'pizarra', x: 0.58 }],
        },
      },
      {
        titulo: 'Cumplo mi rol',
        texto: 'Capitán, árbitro, anotador o juez de línea: hago mi parte.',
        dibujo: {
          pose: 'beber',
          x: 0.4,
          objetos: [
            { tipo: 'silbato', x: 0.55, y: 0.36 },
            { tipo: 'bandera', x: 0.82 },
          ],
        },
      },
    ],
    cancha: [
      'Formamos equipos parejos de 4.',
      'Armamos el fixture: todos contra todos.',
      'Repartimos roles: capitán, árbitro, anotador y juez.',
      'Jugamos la primera fecha con los roles.',
    ],
    juego: '«Primera fecha»: cada equipo juega su primer partido del campeonato del curso.',
    casa: {
      texto: 'Con tu familia, inventen un nombre para tu equipo y dibujen su bandera en una hoja.',
      pregunta: '¿Qué quiere decir «todos contra todos» en un fixture?',
    },
    registro: {
      ser: 'Acepté el equipo y el rol que me tocó.',
      saber: 'Puedo explicar cómo se arma un fixture.',
      hacer: 'Cumplí mi rol en la fecha.',
    },
  },
  'vo6-campeonato': {
    concepto:
      'En el campeonato del curso jugamos las últimas fechas y la final. Gana el equipo que mejor juega en equipo y respeta al árbitro.',
    claves: ['juego en equipo', 'cumplo mi rol', 'respeto al árbitro', 'juego limpio'],
    pasos: [
      {
        titulo: 'Cumplo mi rol',
        texto: 'Juego, arbitro o anoto: cada uno hace su parte.',
        dibujo: {
          pose: 'voSenalar',
          x: 0.35,
          flecha: { desde: [0.72, 0.3], hasta: [0.95, 0.3] },
        },
      },
      {
        titulo: 'Jugamos en equipo',
        texto: 'Recibimos, colocamos y rematamos como en nuestro plan.',
        dibujo: {
          pose: 'voRemateGolpe',
          x: 0.35,
          pelo: 'largo',
          objetos: [{ tipo: 'red', x: 0.62 }],
          balon: { tipo: 'voley', en: 'manoD', dx: 0.05, dy: -0.04 },
          flecha: { desde: [0.66, 0.08], hasta: [0.95, 0.8], comba: -0.15 },
        },
      },
      {
        titulo: 'Premio al juego limpio',
        texto: 'Al final saludamos al rival y premiamos al que jugó limpio.',
        dibujo: {
          personas: [
            { pose: 'voDarMano', x: 0.33 },
            { pose: 'voDarMano', x: 0.67, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Jugamos las últimas fechas, cada uno con su rol.',
      'Jugamos la final del campeonato.',
      'Premiamos al equipo que jugó más limpio.',
    ],
    juego: '«La gran final»: gana el equipo que mejor juega en equipo y respeta al árbitro.',
    casa: {
      texto: 'Cuéntale a tu familia cómo terminó el campeonato y qué aprendiste al organizarlo.',
      pregunta: '¿Por qué es importante que cada uno cumpla su rol?',
    },
    registro: {
      ser: 'Jugué limpio en la final.',
      saber: 'Puedo contar cómo organizamos el campeonato.',
      hacer: 'Apliqué el sistema de mi equipo en el partido.',
    },
  },
}
