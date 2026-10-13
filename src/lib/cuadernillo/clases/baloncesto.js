/**
 * La página ilustrada de cada clase de baloncesto (ver ../paginaClase.js).
 * Una entrada por guía, con el mismo id de guiasClase/baloncesto.js.
 */

/**
 * Poses que el básquet necesita y figuras.js no trae: sostener el balón en el
 * pecho al parar o al dar los dos pasos de la bandeja, la pantalla (quieto,
 * brazos cruzados) y el saludo al rival dando la mano.
 */
export const poses = {
  bkParada: { t: 15, bA: [55, 75], bD: [60, 75], pA: [0, 55], pD: [14, 55] },
  bkParada2: { t: 8, bA: [55, 75], bD: [60, 75], pA: [-25, 10], pD: [35, 45] },
  bkPasosBalon: { t: 10, bA: [55, 75], bD: [60, 75], pA: [-35, 60], pD: [45, 40], aire: 0.02 },
  bkPantalla: { t: 0, bA: [35, 115], bD: [40, 110], pA: [-12, 10], pD: [12, 10] },
  bkDarMano: { t: 2, bA: [-8, 6], bD: [55, 25], pA: [-6, 0], pD: [6, 0] },
}

const B = 'basquet'
const canasta = (x = 0.72) => ({ tipo: 'canasta', x })
const saludoRival = {
  personas: [
    { pose: 'bkDarMano', x: 0.3 },
    { pose: 'bkDarMano', x: 0.7, espejo: true, pelo: 'largo' },
  ],
}
const paseEntreDos = (largo = false) => ({
  personas: [
    { pose: 'pasePecho', x: 0.22 },
    { pose: 'recibir', x: 0.8, espejo: true, pelo: largo ? 'largo' : 'corto' },
  ],
  balon: { tipo: B, en: 'manos', dx: 0.1 },
  flecha: { desde: [0.36, 0.2], hasta: [0.68, 0.2], comba: -0.15 },
})
const tiroAlAro = {
  pose: 'tiroSoltar',
  x: 0.3,
  objetos: [canasta()],
  balon: { tipo: B, x: 0.58, y: 0.1 },
  flecha: { desde: [0.46, 0.14], hasta: [0.75, 0.2], comba: -0.25 },
}

export default {
  // ── 4.º ───────────────────────────────────────────────────────────────────
  'bk4-dribling': {
    concepto:
      'Driblar es avanzar botando el balón con una mano. Así me muevo por la cancha sin hacer pasos y sin que me lo quiten.',
    claves: ['yema de los dedos', 'miro al frente', 'balón a mi costado', 'rodillas flexionadas'],
    pasos: [
      {
        titulo: 'Boto con la yema',
        texto: 'Los dedos abiertos empujan el balón hacia el piso. La palma no golpea.',
        dibujo: {
          pose: 'botar',
          x: 0.42,
          balon: { tipo: B, en: 'manoD', dy: 0.2 },
          flecha: { desde: [0.72, 0.42], hasta: [0.72, 0.85], comba: 0 },
        },
      },
      {
        titulo: 'Miro al frente',
        texto: 'Levanto la cabeza para ver la cancha, no el balón.',
        dibujo: {
          personas: [
            { pose: 'botar', x: 0.3 },
            { pose: 'saludar', x: 0.8, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: B, en: 'manoD', dy: 0.2 },
        },
      },
      {
        titulo: 'Paso los conos',
        texto: 'Driblo entre los conos y cambio de mano en cada uno.',
        dibujo: {
          pose: 'botarCorriendo',
          x: 0.28,
          balon: { tipo: B, en: 'manoD', dy: 0.18 },
          objetos: [
            { tipo: 'cono', x: 0.66 },
            { tipo: 'cono', x: 0.9 },
          ],
          flecha: { desde: [0.5, 0.55], hasta: [0.95, 0.55], comba: 0.12 },
        },
      },
    ],
    cancha: [
      'Boto con la yema de los dedos, no con la palma.',
      'Driblo caminando y luego trotando en línea recta.',
      'Hago slalom entre conos cambiando de mano.',
      'Driblo mirando al frente y digo en voz alta los dedos que me muestran.',
    ],
    marca: 'pinto un círculo por cada cono que paso driblando.',
    juego: '«Roba-balón»: todos driblan en un cuadrado y tocan el balón de otro. Gana quien no pierde el suyo.',
    casa: {
      texto:
        'Con una pelota que bote, bota 10 veces con la derecha y 10 con la izquierda, mirando a alguien de tu familia y no a la pelota.',
      registro: 'Sin mirar la pelota: ____ de 20',
      pregunta: '¿Por qué no miras el balón cuando driblas?',
    },
    registro: {
      ser: 'Jugué sin empujar a mis compañeros.',
      saber: 'Puedo explicar por qué boto con la yema y miro al frente.',
      hacer: 'Conos que pasé driblando',
    },
  },

  'bk4-pase': {
    concepto:
      'El pase lleva el balón a un compañero más rápido que el dribling. Paso de pecho, picado o sobre la cabeza, y recibo con las manos en «W».',
    claves: ['manos en «W»', 'empujo y estiro', 'paso donde va', 'miro a mi compañero'],
    pasos: [
      {
        titulo: 'Paso de pecho',
        texto: 'Balón en el pecho. Empujo con las dos manos y estiro los brazos.',
        dibujo: paseEntreDos(true),
      },
      {
        titulo: 'Paso picado',
        texto: 'El balón pica una vez en el piso, un poco antes de mi compañero.',
        dibujo: {
          personas: [
            { pose: 'pasePique', x: 0.22 },
            { pose: 'recibir', x: 0.8, espejo: true },
          ],
          balon: { tipo: B, x: 0.54, y: 0.94 },
          flechas: [
            { desde: [0.38, 0.5], hasta: [0.5, 0.9], comba: 0 },
            { desde: [0.58, 0.9], hasta: [0.68, 0.5], comba: 0 },
          ],
        },
      },
      {
        titulo: 'Recibo en «W»',
        texto: 'Pulgares juntos y dedos abiertos. Atrapo y llevo el balón al pecho.',
        dibujo: {
          pose: 'recibir',
          x: 0.42,
          pelo: 'largo',
          balon: { tipo: B, en: 'manos', dx: 0.09 },
          flecha: { desde: [0.96, 0.15], hasta: [0.8, 0.36], comba: 0 },
        },
      },
    ],
    cancha: [
      'Hago pases de pecho y picados con mi pareja.',
      'Paso por encima de la cabeza.',
      'Hago pases en carrera, de un lado a otro de la cancha.',
      'Paso al espacio donde va mi compañero, no donde está.',
    ],
    marca: 'pinto un círculo por cada pase seguido en carrera.',
    juego: '«Los 10 pases»: gana el equipo que hace 10 pases seguidos sin que el rival toque el balón.',
    casa: {
      texto:
        'Con una pelota de papel o un globo, haz pases de pecho con alguien de tu familia. Cuenten cuántos pases seguidos hacen sin que caiga.',
      registro: 'Pases seguidos: ____',
      pregunta: '¿Cuándo conviene hacer un pase picado?',
    },
    registro: {
      ser: 'Pasé el balón a todos mis compañeros.',
      saber: 'Puedo nombrar y mostrar los 3 pases.',
      hacer: 'Pases seguidos en carrera',
    },
  },

  'bk4-posiciones': {
    concepto:
      'En la posición básica estoy listo para moverme: piernas flexionadas y espalda recta. En defensa me deslizo de lado, sin cruzar los pies.',
    claves: ['piernas flexionadas', 'espalda recta', 'no cruzo los pies', 'ocupo mi espacio'],
    pasos: [
      {
        titulo: 'Me pongo en guardia',
        texto: 'Pies separados, rodillas flexionadas y espalda recta. Brazos listos.',
        dibujo: { pose: 'defensa', x: 0.48 },
      },
      {
        titulo: 'Me deslizo de lado',
        texto: 'Doy un paso al costado y junto el otro pie, sin cruzarlos.',
        dibujo: {
          pose: 'defensa',
          x: 0.38,
          pelo: 'largo',
          flecha: { desde: [0.64, 0.9], hasta: [0.96, 0.9], comba: 0 },
        },
      },
      {
        titulo: 'Ocupo mi lugar',
        texto: 'En el ataque, unos van a los lados y otro al centro. No nos amontonamos.',
        dibujo: {
          personas: [
            { pose: 'recibir', x: 0.14, escala: 0.8 },
            { pose: 'botar', x: 0.5, escala: 0.8, pelo: 'largo' },
            { pose: 'recibir', x: 0.86, espejo: true, escala: 0.8 },
          ],
          balon: { tipo: B, en: 'manoD', de: 1, dy: 0.16, t: 0.8 },
        },
      },
    ],
    cancha: [
      'Conozco las líneas y las zonas de la cancha.',
      'Practico la posición básica: piernas flexionadas, espalda recta.',
      'Me deslizo de lado en defensa, sin cruzar los pies.',
      'En el ataque ocupo los lados y el centro.',
    ],
    juego: '«Mini partido 3 contra 3» a una canasta: gana el equipo que encesta más respetando las reglas.',
    casa: {
      texto:
        'En un lugar libre, ponte en posición básica y deslízate de lado, sin cruzar los pies, siguiendo la mano de alguien de tu familia. 10 veces por lado.',
      pregunta: '¿Cuántos jugadores de cada equipo juegan en un partido de básquet?',
    },
    registro: {
      ser: 'Respeté las reglas del juego.',
      saber: 'Puedo explicar cómo es la posición básica.',
      hacer: 'Me deslizo de lado sin cruzar los pies',
    },
  },

  'bk4-minibasquet': {
    concepto:
      'El mini básquet tiene reglas para jugar justo: no camino con el balón en las manos (pasos), no vuelvo a driblar después de parar (dobles) y no empujo (falta).',
    claves: ['boto para avanzar', 'paro y paso o lanzo', 'sin empujar', 'acepto al árbitro'],
    pasos: [
      {
        titulo: 'Avanzo driblando',
        texto: 'Para moverme con el balón, lo boto. Caminar sin botar es «pasos».',
        dibujo: {
          pose: 'botarCorriendo',
          x: 0.36,
          balon: { tipo: B, en: 'manoD', dy: 0.18 },
          flecha: { desde: [0.62, 0.3], hasta: [0.95, 0.3], comba: 0 },
        },
      },
      {
        titulo: 'Paro y decido',
        texto: 'Si dejo de botar, ya no vuelvo a driblar: paso o lanzo. Si no, es «dobles».',
        dibujo: paseEntreDos(true),
      },
      {
        titulo: 'Lanzo a la canasta',
        texto: 'Desde cerca, miro el aro y lanzo con las dos piernas listas.',
        dibujo: tiroAlAro,
      },
    ],
    cancha: [
      'Repaso por estaciones: dribling, pase y recepción.',
      'Aprendo las reglas: pasos, dobles y falta.',
      'Lanzo a la canasta desde cerca.',
    ],
    juego: '«Partidos cortos 4 contra 4» con árbitro del curso: gana quien encesta más, sin pasos ni dobles.',
    casa: {
      texto:
        'Explica a tu familia qué son «pasos», «dobles» y «falta». Luego muéstrales cada una con una pelota de papel.',
      pregunta: '¿Qué es «dobles» en el básquet?',
    },
    registro: {
      ser: 'Acepté lo que cobró el árbitro.',
      saber: 'Puedo explicar qué son pasos, dobles y falta.',
      hacer: 'Juego sin pasos ni dobles',
    },
  },

  'bk4-lanzamiento': {
    concepto:
      'Lanzar a la canasta es la forma de hacer puntos. El codo va debajo del balón, estiro el brazo y termino con la muñeca hacia abajo.',
    claves: ['codo debajo', 'otra mano al costado', 'miro el aro', 'muñeca hacia abajo'],
    pasos: [
      {
        titulo: 'Me preparo',
        texto: 'Pies separados, codo debajo del balón y la otra mano al costado.',
        dibujo: {
          pose: 'tiroArmar',
          x: 0.36,
          balon: { tipo: B, en: 'manoD', dx: 0.06, dy: -0.14 },
          objetos: [canasta(0.74)],
        },
      },
      {
        titulo: 'Estiro el brazo',
        texto: 'Empujo hacia arriba, hacia el aro, y estiro las piernas.',
        dibujo: {
          pose: 'tiroSoltar',
          x: 0.36,
          balon: { tipo: B, en: 'manoD', dy: -0.05 },
          objetos: [canasta(0.74)],
          flecha: { desde: [0.46, 0.06], hasta: [0.72, 0.1], comba: -0.3 },
        },
      },
      {
        titulo: 'Muñeca hacia abajo',
        texto: 'Al soltar, la muñeca cae. El balón sube en curva y entra al aro.',
        dibujo: tiroAlAro,
      },
    ],
    cancha: [
      'Practico la posición de tiro: codo debajo del balón.',
      'Lanzo hacia arriba y atrapo, con la muñeca hacia abajo.',
      'Lanzo de frente, muy cerca del aro.',
      'Lanzo desde distintos lugares cerca del aro.',
    ],
    marca: 'pinto un círculo por cada canasta desde cerca.',
    juego: '«La vuelta al aro»: lanzo desde 5 lugares; si encesto, avanzo. Gana quien completa la vuelta.',
    casa: {
      texto:
        'Pon una caja o un balde en el piso. Desde 3 pasos, lanza 10 pelotas de papel con la técnica del tiro. Alguien de tu familia cuenta.',
      registro: 'Encesté: ____ de 10',
      pregunta: '¿Dónde va el codo cuando lanzas?',
    },
    registro: {
      ser: 'Esperé mi turno para lanzar.',
      saber: 'Puedo explicar los 3 pasos del lanzamiento.',
      hacer: 'Canastas desde cerca',
    },
  },

  'bk4-bandeja': {
    concepto:
      'La bandeja es lanzar corriendo, muy cerca del aro. Doy dos pasos con el balón en las manos, salto y lo dejo suave en el tablero.',
    claves: ['uno, dos y salto', 'rodilla arriba', 'miro el aro', 'suave al tablero'],
    pasos: [
      {
        titulo: 'Boto y atrapo',
        texto: 'Llego driblando, hago un bote y atrapo el balón con las dos manos.',
        dibujo: {
          pose: 'botarCorriendo',
          x: 0.4,
          balon: { tipo: B, en: 'manoD', dy: 0.18 },
          flecha: { desde: [0.66, 0.3], hasta: [0.96, 0.3], comba: 0 },
        },
      },
      {
        titulo: 'Uno, dos',
        texto: 'Doy dos pasos con el balón en las manos, sin un paso de más.',
        dibujo: {
          pose: 'bkPasosBalon',
          x: 0.4,
          balon: { tipo: B, en: 'manos', dx: 0.04 },
          flecha: { desde: [0.66, 0.3], hasta: [0.96, 0.3], comba: 0 },
        },
      },
      {
        titulo: 'Salto y dejo el balón',
        texto: 'Rodilla arriba y brazo estirado. Dejo el balón suave en el tablero.',
        dibujo: {
          pose: 'bandeja',
          x: 0.36,
          escala: 0.82,
          balon: { tipo: B, en: 'manoD', dy: -0.05 },
          objetos: [canasta(0.56)],
        },
      },
    ],
    cancha: [
      'Sin balón: «uno, dos y salto» con la rodilla arriba.',
      'Con el balón en las manos: dos pasos y lo dejo en el tablero.',
      'Un bote, dos pasos y bandeja.',
      'Hago la bandeja después de recibir un pase.',
    ],
    marca: 'pinto un círculo por cada bandeja que entra.',
    juego: '«Relevo de bandejas»: cada canasta suma un punto. Gana el equipo con más puntos.',
    casa: {
      texto:
        'En un lugar libre, practica sin balón «uno, dos y salto» con la rodilla arriba, 10 veces. Tu familia mira si das sólo dos pasos.',
      registro: 'Con sólo dos pasos: ____ de 10',
      pregunta: '¿Cuántos pasos das con el balón antes de saltar?',
    },
    registro: {
      ser: 'Animé a mis compañeros del relevo.',
      saber: 'Puedo explicar el «uno, dos y salto».',
      hacer: 'Bandejas que entraron',
    },
  },

  'bk4-tres': {
    concepto:
      'En el 3 contra 3 jugamos a una sola canasta. Cada canasta vale 2 puntos y el tiro libre 1. Jugamos sin pasos, sin dobles y sin falta.',
    claves: ['canasta: 2 puntos', 'tiro libre: 1 punto', 'sin pasos ni dobles', 'acepto al árbitro'],
    pasos: [
      {
        titulo: 'Juego con mi equipo',
        texto: 'Somos tres: paso el balón, me muevo y busco quedar libre.',
        dibujo: paseEntreDos(false),
      },
      {
        titulo: 'Cuento los puntos',
        texto: 'Canasta en el partido: 2 puntos. Tiro libre: 1 punto.',
        dibujo: tiroAlAro,
      },
      {
        titulo: 'Soy árbitro',
        texto: 'Cuando espero, cobro pasos y dobles con el silbato.',
        dibujo: {
          pose: 'saludar',
          x: 0.42,
          pelo: 'largo',
          objetos: [{ tipo: 'silbato', x: 0.56, y: 0.27 }],
        },
      },
    ],
    cancha: [
      'Aprendo las reglas: pasos, dobles, falta y saque de fondo.',
      'Cuento los puntos: canasta 2, tiro libre 1.',
      'Juego partidos cortos a una canasta y cambio de rival.',
      'Cuando espero, soy árbitro: cobro pasos y dobles.',
    ],
    marca: 'pinto un círculo por cada canasta en el partido.',
    juego: '«Liga relámpago 3 contra 3» a una canasta: gana el equipo que llega primero a 7 puntos.',
    casa: {
      texto:
        'Con tu familia, lancen pelotas de papel a una caja. Cuenten como en el básquet: desde cerca vale 2; desde una raya más lejos, 1.',
      registro: 'Mis puntos: ____',
      pregunta: '¿Cuántos puntos vale una canasta y cuántos un tiro libre?',
    },
    registro: {
      ser: 'Acepté lo que cobró el árbitro.',
      saber: 'Puedo explicar cómo se cuentan los puntos.',
      hacer: 'Canastas en el partido',
    },
  },

  'bk4-festival': {
    concepto:
      'En el festival jugamos con todo lo aprendido: dribling, pase y lanzamiento. Lo más importante es el juego limpio: todos juegan y saludamos al rival.',
    claves: ['todos juegan', 'todos lanzan', 'saludo al rival', 'acepto el resultado'],
    pasos: [
      {
        titulo: 'Saludo al rival',
        texto: 'Antes de empezar, doy la mano a cada jugador del otro equipo.',
        dibujo: saludoRival,
      },
      {
        titulo: 'Juego limpio',
        texto: 'Paso a todos, lanzo y no empujo. Sin pasos ni dobles.',
        dibujo: paseEntreDos(true),
      },
      {
        titulo: 'Acepto el resultado',
        texto: 'Gane o pierda, felicito al otro equipo.',
        dibujo: {
          personas: [
            { pose: 'festejar', x: 0.28 },
            { pose: 'saludar', x: 0.72, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Juego el festival 3 contra 3 a una canasta, en partidos cortos.',
      'Mi equipo rota y juega contra otros equipos.',
      'Cuando espero, soy árbitro o anotador.',
    ],
    juego: '«Reconocimiento al juego limpio»: cada equipo elige a otro que jugó con respeto y el curso lo aplaude.',
    casa: {
      texto:
        'Cuenta a tu familia cómo fue tu festival: con quién jugaste, qué hiciste bien y qué vas a mejorar.',
      pregunta: '¿Qué es jugar limpio en un partido?',
    },
    registro: {
      ser: 'Saludé al rival y acepté el resultado.',
      saber: 'Puedo decir qué es el juego limpio.',
      hacer: 'Juego sin pasos ni dobles',
    },
  },

  // ── 5.º ───────────────────────────────────────────────────────────────────
  'bk5-paradas': {
    concepto:
      'Parar bien evita los pasos. En 1 tiempo caigo con los dos pies a la vez; en 2 tiempos, un pie y luego el otro. El pie de pivote no se despega.',
    claves: ['caigo bajito', 'rodillas flexionadas', 'un pie fijo', 'giro sin despegarlo'],
    pasos: [
      {
        titulo: 'Paro en 1 tiempo',
        texto: 'Caigo con los dos pies a la vez y el balón en el pecho.',
        dibujo: {
          pose: 'bkParada',
          x: 0.48,
          balon: { tipo: B, en: 'manos', dx: 0.04 },
        },
      },
      {
        titulo: 'Paro en 2 tiempos',
        texto: 'Primero apoyo un pie y después el otro: uno, dos.',
        dibujo: {
          pose: 'bkParada2',
          x: 0.45,
          pelo: 'largo',
          balon: { tipo: B, en: 'manos', dx: 0.04 },
        },
      },
      {
        titulo: 'Pivoteo',
        texto: 'Un pie queda clavado y con el otro giro, para buscar el pase.',
        dibujo: {
          pose: 'bkParada',
          x: 0.45,
          balon: { tipo: B, en: 'manos', dx: 0.04 },
          flecha: { desde: [0.62, 0.97], hasta: [0.2, 0.97], comba: -0.25 },
        },
      },
    ],
    cancha: [
      'Paro en 1 tiempo: los dos pies a la vez.',
      'Paro en 2 tiempos: un pie y luego el otro.',
      'Pivoteo: giro sin despegar el pie de pivote.',
      'Recibo corriendo, paro y paso.',
    ],
    marca: 'pinto un círculo por cada parada sin pasos.',
    juego: 'Partido 3 contra 3: cada parada correcta suma un punto extra. Gana el equipo con más puntos.',
    casa: {
      texto:
        'En un lugar libre, trota 4 pasos y para en 1 tiempo; luego en 2 tiempos. Haz 10 paradas. Tu familia mira si te quedas quieto.',
      registro: 'Paradas sin moverme: ____ de 10',
      pregunta: '¿Qué es el pie de pivote?',
    },
    registro: {
      ser: 'Jugué en equipo mixto con respeto.',
      saber: 'Puedo explicar la parada en 1 y en 2 tiempos.',
      hacer: 'Paradas correctas sin pasos',
    },
  },

  'bk5-fintas': {
    concepto:
      'Una finta es un engaño: hago como que voy a pasar o a lanzar, el defensor se mueve y yo salgo por otro lado.',
    claves: ['amago rápido', 'miro al defensor', 'salgo con fuerza', 'engaño, no empujo'],
    pasos: [
      {
        titulo: 'Amago',
        texto: 'Hago como que lanzo: subo el balón, pero no lo suelto.',
        dibujo: {
          personas: [
            { pose: 'tiroArmar', x: 0.3 },
            { pose: 'defensa', x: 0.74, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: B, en: 'manoD', dx: 0.06, dy: -0.14 },
        },
      },
      {
        titulo: 'El defensor se engaña',
        texto: 'El defensor salta o se mueve hacia donde hice el amago.',
        dibujo: {
          personas: [
            { pose: 'tiroArmar', x: 0.3 },
            { pose: 'bloqueo', x: 0.74, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: B, en: 'manoD', dx: 0.06, dy: -0.14 },
        },
      },
      {
        titulo: 'Salgo driblando',
        texto: 'Mientras él está en el aire, salgo driblando por su lado.',
        dibujo: {
          personas: [
            { pose: 'botarCorriendo', x: 0.66 },
            { pose: 'bloqueo', x: 0.26, espejo: true, pelo: 'largo' },
          ],
          balon: { tipo: B, en: 'manoD', dy: 0.18 },
          flecha: { desde: [0.45, 0.25], hasta: [0.97, 0.25], comba: 0 },
        },
      },
    ],
    cancha: [
      'Finta de pase: amago el pase y salgo driblando.',
      'Finta de tiro: amago el tiro y paso.',
      'Finta de cuerpo antes de salir driblando.',
      'Juego uno contra uno a una canasta.',
    ],
    marca: 'pinto un círculo por cada defensor que supero.',
    juego: 'Partido donde la canasta que nace de una finta vale doble. Gana el equipo con más puntos.',
    casa: {
      texto:
        'Juega al «espejo» con alguien de tu familia: haz un amago a un lado y sal por el otro. Hazlo 10 veces.',
      registro: 'Lo engañé: ____ de 10',
      pregunta: '¿Para qué sirve una finta?',
    },
    registro: {
      ser: 'Acepté con buen ánimo cuando me engañaron.',
      saber: 'Puedo explicar los 3 momentos de una finta.',
      hacer: 'Defensores que superé con una finta',
    },
  },

  'bk5-cambios': {
    concepto:
      'Cambiar de dirección me ayuda a escapar del defensor. Paso el balón de una mano a la otra por delante y empujo fuerte con el pie de afuera.',
    claves: ['bote bajo', 'de mano a mano', 'pie de afuera fuerte', 'miro al frente'],
    pasos: [
      {
        titulo: 'Boto bajo',
        texto: 'Bajo el cuerpo y boto el balón a la altura de la rodilla.',
        dibujo: {
          pose: 'botar',
          x: 0.45,
          balon: { tipo: B, en: 'manoD', dy: 0.17 },
        },
      },
      {
        titulo: 'Cambio de mano',
        texto: 'Boto por delante de mí, de una mano a la otra.',
        dibujo: {
          pose: 'botar',
          x: 0.4,
          pelo: 'largo',
          balon: { tipo: B, x: 0.6, y: 0.9 },
          flecha: { desde: [0.84, 0.62], hasta: [0.36, 0.62], comba: -0.3 },
        },
      },
      {
        titulo: 'Empujo y salgo',
        texto: 'Apoyo fuerte el pie de afuera y salgo hacia el otro lado.',
        dibujo: {
          pose: 'botarCorriendo',
          x: 0.6,
          espejo: true,
          balon: { tipo: B, en: 'manoD', dy: 0.18 },
          objetos: [{ tipo: 'cono', x: 0.9 }],
          flecha: { desde: [0.42, 0.3], hasta: [0.06, 0.3], comba: 0 },
        },
      },
    ],
    cancha: [
      'Cambio de mano por delante, quieto.',
      'Zigzag driblando: cambio de mano en cada cono.',
      'Apoyo fuerte el pie de afuera para girar.',
      'Cambio de dirección frente a un defensor que no roba.',
    ],
    marca: 'pinto un círculo por cada cambio de mano bien hecho.',
    juego: '«El zorro y las gallinas»: el zorro dribla y persigue; las gallinas escapan driblando. Gana quien no es atrapado.',
    casa: {
      texto:
        'Pon dos zapatos en el piso como conos. Con una pelota que bote, pasa en zigzag cambiando de mano. 10 veces de ida y vuelta.',
      registro: 'Sin perder la pelota: ____ de 10',
      pregunta: '¿Con qué pie empujas para cambiar de dirección?',
    },
    registro: {
      ser: 'Jugué con equidad en mi equipo mixto.',
      saber: 'Puedo explicar cómo hago el cambio de mano.',
      hacer: 'Cambios de mano sin perder el balón',
    },
  },

  'bk5-ataque': {
    concepto:
      'Atacar en equipo es moverse sin el balón: me alejo del defensor para recibir, paso y corro hacia el aro. Así ocupamos toda la cancha.',
    claves: ['me desmarco', 'paso y corto', 'busco el espacio vacío', 'hablo con mi equipo'],
    pasos: [
      {
        titulo: 'Me desmarco',
        texto: 'Me alejo de mi defensor y vuelvo rápido para pedir el balón.',
        dibujo: {
          personas: [
            { pose: 'defensa', x: 0.28, pelo: 'largo' },
            { pose: 'saludar', x: 0.74 },
          ],
          flecha: { desde: [0.46, 0.92], hasta: [0.66, 0.92], comba: 0 },
        },
      },
      {
        titulo: 'Paso al compañero',
        texto: 'Paso el balón al compañero que quedó libre.',
        dibujo: paseEntreDos(false),
      },
      {
        titulo: 'Corto al aro',
        texto: 'Después de pasar, corro hacia el aro y pido el balón de vuelta.',
        dibujo: {
          pose: 'correr',
          x: 0.3,
          pelo: 'largo',
          objetos: [canasta(0.74)],
          flecha: { desde: [0.5, 0.55], hasta: [0.78, 0.55], comba: 0.1 },
        },
      },
    ],
    cancha: [
      'Me desmarco: me alejo del defensor y vuelvo al balón.',
      'Paso y corto hacia el aro.',
      'Busco los espacios vacíos de la cancha.',
      'Jugamos 3 contra 2 hacia la canasta.',
    ],
    juego: 'Partido 4 contra 4: la canasta vale si tres jugadores tocaron el balón. Gana el equipo con más canastas.',
    casa: {
      texto:
        'Dibuja una cancha en tu cuaderno. Con 3 tapas o monedas, muestra a tu familia cómo pasas y cortas hacia el aro.',
      pregunta: '¿Qué es desmarcarse?',
    },
    registro: {
      ser: 'Hablé con mi equipo durante el juego.',
      saber: 'Puedo explicar qué es pasar y cortar.',
      hacer: 'Me desmarco para recibir',
    },
  },

  'bk5-tirolibre': {
    concepto:
      'El tiro libre es un lanzamiento sin defensa, desde la línea, y vale 1 punto. Antes de lanzar hago siempre la misma rutina para estar tranquilo.',
    claves: ['pies tras la línea', 'boto 2 veces', 'respiro hondo', 'muñeca hacia abajo'],
    pasos: [
      {
        titulo: 'Me pongo en la línea',
        texto: 'Pies detrás de la línea, sin pisarla, mirando el aro.',
        dibujo: {
          pose: 'recibir',
          x: 0.3,
          balon: { tipo: B, en: 'manos', dx: 0.07 },
          objetos: [{ tipo: 'linea', x: 0.36 }, canasta(0.74)],
        },
      },
      {
        titulo: 'Boto y respiro',
        texto: 'Boto el balón 2 veces y respiro hondo.',
        dibujo: {
          pose: 'botar',
          x: 0.4,
          pelo: 'largo',
          balon: { tipo: B, en: 'manoD', dy: 0.2 },
          flecha: { desde: [0.7, 0.45], hasta: [0.7, 0.85], comba: 0 },
        },
      },
      {
        titulo: 'Lanzo',
        texto: 'Codo debajo del balón, estiro el brazo y la muñeca cae.',
        dibujo: tiroAlAro,
      },
    ],
    cancha: [
      'Aprendo mi rutina: pies detrás de la línea, 2 botes y respiro.',
      'Lanzo desde la mitad de la distancia.',
      'Lanzo tiros libres desde la línea.',
      'Compito en parejas: ¿quién encesta más?',
    ],
    marca: 'pinto un círculo por cada tiro libre que encesto.',
    juego: '«La vuelta al mundo»: lanzo desde 5 lugares alrededor del aro; si encesto, avanzo. Gana quien da la vuelta.',
    casa: {
      texto:
        'Marca una línea con un cordón y pon una caja a 3 pasos. Haz tu rutina y lanza 10 pelotas de papel. Tu familia cuenta las que entran.',
      registro: 'Entraron: ____ de 10',
      pregunta: '¿Cuál es tu rutina antes del tiro libre?',
    },
    registro: {
      ser: 'Respeté a quien estaba lanzando.',
      saber: 'Puedo decir mi rutina del tiro libre.',
      hacer: 'Tiros libres encestados',
    },
  },

  'bk5-bandeja': {
    concepto:
      'La bandeja se hace por los dos lados. Si entro por la derecha, lanzo con la mano derecha; si entro por la izquierda, con la izquierda.',
    claves: ['mi lado, mi mano', 'uno, dos y salto', 'rodilla arriba', 'suave al tablero'],
    pasos: [
      {
        titulo: 'Por la derecha',
        texto: 'Un bote, dos pasos y lanzo con la mano derecha.',
        dibujo: {
          pose: 'bandeja',
          x: 0.36,
          escala: 0.82,
          balon: { tipo: B, en: 'manoD', dy: -0.05 },
          objetos: [canasta(0.56)],
        },
      },
      {
        titulo: 'Por la izquierda',
        texto: 'Un bote, dos pasos y lanzo con la mano izquierda.',
        dibujo: {
          pose: 'bandeja',
          x: 0.64,
          espejo: true,
          pelo: 'largo',
          escala: 0.82,
          balon: { tipo: B, en: 'manoD', dy: -0.05 },
          objetos: [canasta(0.2)],
        },
      },
      {
        titulo: 'Después de un pase',
        texto: 'Recibo corriendo y hago la bandeja sin un paso de más.',
        dibujo: {
          pose: 'bkPasosBalon',
          x: 0.4,
          balon: { tipo: B, en: 'manos', dx: 0.04 },
          flechas: [
            { desde: [0.04, 0.2], hasta: [0.34, 0.4], comba: 0 },
            { desde: [0.66, 0.3], hasta: [0.96, 0.3], comba: 0 },
          ],
        },
      },
    ],
    cancha: [
      'Bandeja por la derecha: un bote, dos pasos y lanzo con la derecha.',
      'Bandeja por la izquierda, con la mano izquierda.',
      'Hago la bandeja después de un cambio de dirección.',
      'Hago la bandeja después de recibir un pase corriendo.',
    ],
    marca: 'pinto un círculo por cada bandeja que entra.',
    juego: '«Relevo de bandejas»: una por cada lado. Gana el equipo que suma más canastas.',
    casa: {
      texto:
        'En un lugar libre y sin balón, haz «uno, dos y salto» 5 veces por la derecha y 5 por la izquierda. Sube la mano del lado por el que entras.',
      registro: 'Por la izquierda: ____ de 5',
      pregunta: '¿Con qué mano lanzas si entras por la izquierda?',
    },
    registro: {
      ser: 'Animé a mi equipo en el relevo.',
      saber: 'Puedo explicar qué mano uso en cada lado.',
      hacer: 'Bandejas que entraron por los dos lados',
    },
  },

  'bk5-rebote': {
    concepto:
      'El rebote es atrapar el balón cuando un tiro no entra. Me pongo entre el rival y el aro, salto y lo atrapo arriba con las dos manos.',
    claves: ['me pongo delante', 'salto con fuerza', 'dos manos arriba', 'paso rápido'],
    pasos: [
      {
        titulo: 'Cierro el rebote',
        texto: 'Me pongo entre el rival y el aro, sin empujar.',
        dibujo: {
          personas: [
            { pose: 'parado', x: 0.14, pelo: 'largo', escala: 0.95 },
            { pose: 'defensa', x: 0.46 },
          ],
          objetos: [canasta(0.74)],
        },
      },
      {
        titulo: 'Salto arriba',
        texto: 'Salto con los brazos arriba y atrapo el balón en lo más alto.',
        dibujo: {
          pose: 'bloqueo',
          x: 0.4,
          escala: 0.82,
          balon: { tipo: B, en: 'manos', dy: -0.11 },
          objetos: [canasta(0.72)],
        },
      },
      {
        titulo: 'Paso rápido',
        texto: 'Al caer, protejo el balón y paso a un compañero de afuera.',
        dibujo: {
          personas: [
            { pose: 'pasePecho', x: 0.78, espejo: true },
            { pose: 'recibir', x: 0.2, pelo: 'largo' },
          ],
          balon: { tipo: B, en: 'manos', dx: -0.1 },
          flecha: { desde: [0.58, 0.42], hasta: [0.34, 0.42], comba: 0 },
        },
      },
    ],
    cancha: [
      'Atrapo el balón en lo más alto del salto, con las dos manos.',
      'Me pongo entre el rival y el aro: cierro el rebote.',
      'Atrapo el rebote y paso rápido a un compañero.',
      'Juego 2 contra 2 al rebote: gana quien atrapa.',
    ],
    marca: 'pinto un círculo por cada rebote que atrapo.',
    juego: 'Partido donde cada rebote atrapado vale un punto extra. Gana el equipo con más puntos.',
    casa: {
      texto:
        'Lanza un globo o una pelota de papel hacia arriba, salta un poquito y atrápala con las dos manos en lo más alto. 10 veces.',
      registro: 'La atrapé arriba: ____ de 10',
      pregunta: '¿Dónde te pones para ganar el rebote?',
    },
    registro: {
      ser: 'Disputé el balón sin empujar.',
      saber: 'Puedo explicar cómo se cierra el rebote.',
      hacer: 'Rebotes atrapados',
    },
  },

  'bk5-festival': {
    concepto:
      'En el festival los equipos son mixtos: niñas y niños juegan el mismo tiempo y todos lanzan. Usamos la bandeja, el tiro y el rebote.',
    claves: ['todos juegan igual', 'comparto el balón', 'sin pasos ni dobles', 'saludo al rival'],
    pasos: [
      {
        titulo: 'Armamos equipos mixtos',
        texto: 'Niñas y niños en el mismo equipo, jugando el mismo tiempo.',
        dibujo: {
          personas: [
            { pose: 'brazosArriba', x: 0.3, pelo: 'largo' },
            { pose: 'brazosArriba', x: 0.7, espejo: true },
          ],
        },
      },
      {
        titulo: 'Comparto el balón',
        texto: 'Paso a quien está libre, sea niña o niño. Todos lanzan.',
        dibujo: paseEntreDos(true),
      },
      {
        titulo: 'Juego limpio',
        texto: 'Sin pasos ni dobles. Al final, saludo al rival.',
        dibujo: saludoRival,
      },
    ],
    cancha: [
      'Juego el festival 3 contra 3 con mi equipo mixto.',
      'Cada partido dura 6 minutos y todos juegan.',
      'Cuando espero, soy árbitro, anotador o cronometrista.',
    ],
    juego: '«Reconocimiento»: el curso aplaude al equipo que mejor compartió el balón.',
    casa: {
      texto:
        'Cuenta a tu familia cómo jugó tu equipo mixto. Juntos, piensen por qué es bueno que todos jueguen el mismo tiempo.',
      pregunta: '¿Por qué en un equipo todos deben poder lanzar?',
    },
    registro: {
      ser: 'Jugué con equidad en mi equipo mixto.',
      saber: 'Puedo decir por qué todos juegan el mismo tiempo.',
      hacer: 'Juego sin pasos ni dobles',
    },
  },

  // ── 6.º ───────────────────────────────────────────────────────────────────
  'bk6-ofensivo': {
    concepto:
      'Un sistema de ataque es un plan: cada uno tiene su lugar. Abrimos la cancha, movemos rápido el balón y nos desmarcamos para dejar a alguien libre.',
    claves: ['abro la cancha', 'paso rápido', 'corto y reemplazo', 'busco al libre'],
    pasos: [
      {
        titulo: 'Abro la cancha',
        texto: 'Dos en los lados, uno arriba y dos abajo: cada uno en su lugar.',
        dibujo: {
          personas: [
            { pose: 'recibir', x: 0.14, escala: 0.8 },
            { pose: 'botar', x: 0.5, escala: 0.8, pelo: 'largo' },
            { pose: 'recibir', x: 0.86, espejo: true, escala: 0.8 },
          ],
          balon: { tipo: B, en: 'manoD', de: 1, dy: 0.16, t: 0.8 },
        },
      },
      {
        titulo: 'Muevo rápido el balón',
        texto: 'Paso sin quedarme botando. El balón corre más rápido que yo.',
        dibujo: paseEntreDos(true),
      },
      {
        titulo: 'Corto y me reemplazan',
        texto: 'Paso, corro al aro y un compañero ocupa el lugar que dejé.',
        dibujo: {
          personas: [
            { pose: 'correr', x: 0.42 },
            { pose: 'trotar', x: 0.1, pelo: 'largo', escala: 0.8 },
          ],
          objetos: [canasta(0.76)],
          flecha: { desde: [0.6, 0.55], hasta: [0.82, 0.55], comba: 0.1 },
        },
      },
    ],
    cancha: [
      'Abro la cancha: dos a los lados, uno arriba y dos abajo.',
      'Muevo rápido el balón entre todos.',
      'Paso, corto al aro y un compañero ocupa mi lugar.',
      'Practicamos 5 contra 0 y luego 5 contra 5.',
    ],
    juego: 'Partido: la canasta vale doble si se ve el sistema. Gana el equipo con más puntos.',
    casa: {
      texto:
        'Con 5 tapas o botones, arma en la mesa tu sistema de ataque. Explica a tu familia dónde va cada uno y quién corta al aro.',
      pregunta: '¿Por qué es mejor pasar rápido que botar mucho?',
    },
    registro: {
      ser: 'Cooperé con mi equipo sin buscar lucirme.',
      saber: 'Puedo explicar dónde va cada uno en el sistema.',
      hacer: 'Ocupo mi lugar en el sistema',
    },
  },

  'bk6-defensa': {
    concepto:
      'Hay dos formas de defender: en la individual cada uno marca a un rival; en la zona cada uno cuida un espacio. En las dos hablamos entre todos.',
    claves: ['entre rival y aro', 'cuido mi marca o zona', 'hablo: «tengo»', 'defiendo sin falta'],
    pasos: [
      {
        titulo: 'Marco a mi rival',
        texto: 'Individual: sigo a un jugador y me pongo entre él y el aro.',
        dibujo: {
          personas: [
            { pose: 'botar', x: 0.24, pelo: 'largo' },
            { pose: 'defensa', x: 0.76, espejo: true },
          ],
          balon: { tipo: B, en: 'manoD', dy: 0.2 },
        },
      },
      {
        titulo: 'Cuido mi zona',
        texto: 'Zona: me quedo en mi espacio y marco a quien entre en él.',
        dibujo: {
          pose: 'defensa',
          x: 0.5,
          objetos: [
            { tipo: 'cono', x: 0.1 },
            { tipo: 'cono', x: 0.9 },
          ],
        },
      },
      {
        titulo: 'Hablo con mi equipo',
        texto: 'Aviso «tengo», «cambio» o «ayuda» para no dejar a nadie libre.',
        dibujo: {
          personas: [
            { pose: 'defensa', x: 0.28 },
            { pose: 'saludar', x: 0.72, espejo: true, pelo: 'largo' },
          ],
        },
      },
    ],
    cancha: [
      'Defensa individual: cada uno marca a un rival.',
      'Defensa en zona: cada uno cuida un espacio.',
      'Hablo en defensa: «tengo», «cambio», «ayuda».',
      'Jugamos un partido para comparar las dos defensas.',
    ],
    juego: 'Partido con cambio de defensa cada 3 minutos. Gana el equipo que recibe menos canastas.',
    casa: {
      texto:
        'Explica a tu familia la diferencia entre defensa individual y en zona. Dibuja las dos en tu cuaderno con círculos y cruces.',
      pregunta: '¿Cuándo conviene defender en zona?',
    },
    registro: {
      ser: 'Defendí sin hacer faltas.',
      saber: 'Puedo explicar la diferencia entre individual y zona.',
      hacer: 'Mantengo mi marca o mi zona',
    },
  },

  'bk6-sistemas': {
    concepto:
      'Un buen equipo ataca con su sistema y defiende con orden. Lo más difícil es el cambio: cuando perdemos el balón, volvemos a defender en 3 segundos.',
    claves: ['ataco con sistema', 'defiendo con orden', 'vuelvo en 3 segundos', 'acepto mi rol'],
    pasos: [
      {
        titulo: 'Ataco con el sistema',
        texto: 'Cada uno en su lugar, con pases rápidos y cortes al aro.',
        dibujo: paseEntreDos(false),
      },
      {
        titulo: 'Perdemos el balón',
        texto: 'Si el rival lo roba, no me quejo: corro de vuelta.',
        dibujo: {
          pose: 'correr',
          x: 0.6,
          espejo: true,
          pelo: 'largo',
          flecha: { desde: [0.38, 0.55], hasta: [0.06, 0.55], comba: 0 },
        },
      },
      {
        titulo: 'Defiendo con orden',
        texto: 'En 3 segundos estoy en mi marca o en mi zona.',
        dibujo: { pose: 'defensa', x: 0.48 },
      },
    ],
    cancha: [
      'Transición: de atacar a defender en 3 segundos.',
      'Atacamos con sistema contra una defensa en zona.',
      'Atacamos contra una defensa individual.',
    ],
    juego: 'Partido 5 contra 5 con un tiempo muerto obligatorio para ajustar el plan. Gana el equipo con más canastas.',
    casa: {
      texto:
        'Con tu familia, escribe el plan de tu equipo: cómo atacamos, cómo defendemos y qué hacemos al perder el balón.',
      pregunta: '¿Qué hace tu equipo cuando pierde el balón?',
    },
    registro: {
      ser: 'Acepté el rol que me tocó en el equipo.',
      saber: 'Puedo explicar el plan de juego de mi equipo.',
      hacer: 'Aplico el sistema del equipo',
    },
  },

  'bk6-campeonato': {
    concepto:
      'Organizar un campeonato es trabajo de todos: armamos equipos parejos y mixtos, repartimos los roles y jugamos todos contra todos, con juego limpio.',
    claves: ['equipos parejos', 'cada uno con su rol', 'todos contra todos', 'juego limpio'],
    pasos: [
      {
        titulo: 'Armamos equipos',
        texto: 'Equipos parejos y mixtos, para que todos puedan ganar.',
        dibujo: {
          personas: [
            { pose: 'brazosArriba', x: 0.3 },
            { pose: 'brazosArriba', x: 0.7, espejo: true, pelo: 'largo' },
          ],
        },
      },
      {
        titulo: 'Repartimos los roles',
        texto: 'Árbitro, anotador y cronometrista: cada rol es importante.',
        dibujo: {
          pose: 'saludar',
          x: 0.36,
          pelo: 'largo',
          objetos: [
            { tipo: 'silbato', x: 0.5, y: 0.27 },
            { tipo: 'cronometro', x: 0.8, y: 0.45, t: 1.3 },
          ],
        },
      },
      {
        titulo: 'Jugamos la fecha',
        texto: 'Jugamos con las reglas y el sistema. Al final, saludamos.',
        dibujo: saludoRival,
      },
    ],
    cancha: [
      'Armamos equipos parejos y mixtos.',
      'Repartimos roles: árbitros, anotadores y cronometristas.',
      'Jugamos la primera fecha del campeonato.',
    ],
    juego: 'Partidos del campeonato con árbitros del curso. Gana el equipo que suma más partidos ganados.',
    casa: {
      texto:
        'Con tu familia, arma en tu cuaderno un fixture para 4 equipos: todos contra todos. ¿Cuántos partidos salen?',
      pregunta: '¿Qué hace el anotador en un partido?',
    },
    registro: {
      ser: 'Jugué limpio y respeté a todos.',
      saber: 'Puedo explicar cómo se arma un fixture.',
      hacer: 'Juego aplicando el sistema y las reglas',
    },
  },

  'bk6-contraataque': {
    concepto:
      'El contraataque es correr rápido hacia la canasta apenas recuperamos el balón, antes de que el rival vuelva a defender.',
    claves: ['primer pase rápido', 'corro por mi carril', 'dos lados y un centro', 'paso al mejor ubicado'],
    pasos: [
      {
        titulo: 'Atrapo y paso rápido',
        texto: 'Atrapo el rebote y hago el primer pase enseguida.',
        dibujo: {
          pose: 'pasePecho',
          x: 0.28,
          balon: { tipo: B, en: 'manos', dx: 0.1 },
          flecha: { desde: [0.52, 0.42], hasta: [0.96, 0.2], comba: 0 },
        },
      },
      {
        titulo: 'Corro por mi carril',
        texto: 'Dos corren por los lados y uno por el centro, con el balón.',
        dibujo: {
          personas: [
            { pose: 'correr', x: 0.16, escala: 0.75, pelo: 'largo' },
            { pose: 'botarCorriendo', x: 0.5, escala: 0.75 },
            { pose: 'correr', x: 0.84, escala: 0.75 },
          ],
          balon: { tipo: B, en: 'manoD', de: 1, dy: 0.14, t: 0.75 },
        },
      },
      {
        titulo: 'Termino en tiro',
        texto: 'El mejor ubicado recibe y lanza antes de que llegue la defensa.',
        dibujo: {
          pose: 'bandeja',
          x: 0.36,
          escala: 0.82,
          balon: { tipo: B, en: 'manoD', dy: -0.05 },
          objetos: [canasta(0.56)],
        },
      },
    ],
    cancha: [
      'Hago el primer pase rápido después del rebote.',
      'Corro por mi carril: dos por los lados y uno por el centro.',
      'Juego 2 contra 1 y 3 contra 2 en contraataque.',
      'Si perdemos el balón, vuelvo rápido a defender.',
    ],
    marca: 'pinto un círculo por cada contraataque que acaba en tiro.',
    juego: 'Partido donde la canasta de contraataque vale doble. Gana el equipo con más puntos.',
    casa: {
      texto:
        'Dibuja una cancha en tu cuaderno y, con flechas, los 3 carriles del contraataque. Explícalo a tu familia con 3 tapas.',
      pregunta: '¿Por qué conviene correr rápido después del rebote?',
    },
    registro: {
      ser: 'Pasé al compañero mejor ubicado.',
      saber: 'Puedo explicar los 3 carriles del contraataque.',
      hacer: 'Contraataques que terminaron en tiro',
    },
  },

  'bk6-pantalla': {
    concepto:
      'La pantalla es pararme quieto al costado del defensor de mi compañero. Él pasa rozándome y queda libre. Nunca empujo ni me muevo para chocar.',
    claves: ['me paro firme', 'quieto y sin empujar', 'al costado del defensor', 'mi compañero pasa cerca'],
    pasos: [
      {
        titulo: 'Me paro firme',
        texto: 'Pies separados y brazos cruzados en el pecho. No me muevo.',
        dibujo: { pose: 'bkPantalla', x: 0.48 },
      },
      {
        titulo: 'Al costado del defensor',
        texto: 'Me pongo pegado al costado del defensor, sin empujarlo.',
        dibujo: {
          personas: [
            { pose: 'defensa', x: 0.32, pelo: 'largo' },
            { pose: 'bkPantalla', x: 0.66, espejo: true },
          ],
        },
      },
      {
        titulo: 'Mi compañero queda libre',
        texto: 'Pasa rozando mi hombro y su defensor se queda atrás.',
        dibujo: {
          personas: [
            { pose: 'defensa', x: 0.16, pelo: 'largo', escala: 0.85 },
            { pose: 'bkPantalla', x: 0.44, escala: 0.85 },
            { pose: 'botarCorriendo', x: 0.8, escala: 0.85 },
          ],
          balon: { tipo: B, en: 'manoD', de: 2, dy: 0.16, t: 0.85 },
          flecha: { desde: [0.28, 0.12], hasta: [0.72, 0.12], comba: 0.15 },
        },
      },
    ],
    cancha: [
      'Pongo la pantalla: firme, quieto y sin empujar.',
      'Mi compañero pasa rozando la pantalla y queda libre.',
      'Pantalla y pase al compañero libre.',
      'Juego 2 contra 2 usando la pantalla.',
    ],
    marca: 'pinto un círculo por cada pantalla bien puesta.',
    juego: 'Partido donde la canasta después de una pantalla vale doble. Gana el equipo con más puntos.',
    casa: {
      texto:
        'Con alguien de tu familia y una silla como «defensor», muestra cómo pones la pantalla quieto y cómo pasa tu compañero. 5 veces.',
      pregunta: '¿Por qué en la pantalla no puedes empujar?',
    },
    registro: {
      ser: 'Puse la pantalla sin empujar.',
      saber: 'Puedo explicar para qué sirve la pantalla.',
      hacer: 'Pantallas bien puestas, quieto y sin empujar',
    },
  },

  'bk6-mediadistancia': {
    concepto:
      'El tiro de media distancia se lanza más lejos del aro: desde la zona de tiro libre o los costados. Paro en 1 tiempo, me equilibro y lanzo con un salto pequeño.',
    claves: ['paro en 1 tiempo', 'equilibrado', 'codo debajo', 'salto pequeño'],
    pasos: [
      {
        titulo: 'Recibo y paro',
        texto: 'Recibo el pase y paro en 1 tiempo, con los dos pies a la vez.',
        dibujo: {
          pose: 'bkParada',
          x: 0.5,
          balon: { tipo: B, en: 'manos', dx: 0.04 },
          flecha: { desde: [0.04, 0.2], hasta: [0.36, 0.38], comba: 0 },
        },
      },
      {
        titulo: 'Me equilibro',
        texto: 'Pies separados, mirando el aro, y el codo debajo del balón.',
        dibujo: {
          pose: 'tiroArmar',
          x: 0.3,
          pelo: 'largo',
          balon: { tipo: B, en: 'manoD', dx: 0.06, dy: -0.14 },
          objetos: [canasta(0.76)],
        },
      },
      {
        titulo: 'Salto y lanzo',
        texto: 'Con un salto pequeño, estiro el brazo y la muñeca cae.',
        dibujo: tiroAlAro,
      },
    ],
    cancha: [
      'Lanzo con un salto pequeño, desde cerca.',
      'Lanzo desde 5 puntos de media distancia.',
      'Recibo, paro en 1 tiempo y lanzo.',
      'Lanzo después de una pantalla.',
    ],
    marca: 'pinto un círculo por cada tiro que encesto.',
    juego: '«Concurso de tiro» por equipos desde 5 puntos: gana el equipo que encesta más.',
    casa: {
      texto:
        'Pon una caja a 4 pasos. Lanza 10 pelotas de papel desde 5 lugares distintos. Tu familia anota cuántas entran.',
      registro: 'Entraron: ____ de 10',
      pregunta: '¿Qué parada haces antes de lanzar?',
    },
    registro: {
      ser: 'Celebré los aciertos de mi equipo.',
      saber: 'Puedo explicar cómo paro y lanzo equilibrado.',
      hacer: 'Tiros encestados de media distancia',
    },
  },

  'bk6-festival': {
    concepto:
      'En el festival 3 contra 3 usamos lo aprendido: el contraataque y la pantalla. Gana quien mejor juega en equipo, siempre con juego limpio.',
    claves: ['contraataque rápido', 'pantalla sin empujar', 'cumplo mi rol', 'juego limpio'],
    pasos: [
      {
        titulo: 'Contraataco',
        texto: 'Recupero el balón y corro rápido hacia la canasta.',
        dibujo: {
          pose: 'botarCorriendo',
          x: 0.36,
          balon: { tipo: B, en: 'manoD', dy: 0.18 },
          flecha: { desde: [0.62, 0.3], hasta: [0.95, 0.3], comba: 0 },
        },
      },
      {
        titulo: 'Pongo la pantalla',
        texto: 'Quieto y sin empujar, dejo libre a mi compañero.',
        dibujo: {
          personas: [
            { pose: 'defensa', x: 0.32, pelo: 'largo' },
            { pose: 'bkPantalla', x: 0.66, espejo: true },
          ],
        },
      },
      {
        titulo: 'Cumplo mi rol',
        texto: 'Cuando espero, arbitro, anoto o tomo el tiempo.',
        dibujo: {
          pose: 'saludar',
          x: 0.36,
          objetos: [
            { tipo: 'silbato', x: 0.5, y: 0.27 },
            { tipo: 'cronometro', x: 0.8, y: 0.45, t: 1.3 },
          ],
        },
      },
    ],
    cancha: [
      'Juego el festival 3 contra 3 a una canasta.',
      'Cada partido dura 6 minutos.',
      'Cuando espero, arbitro, anoto o tomo el tiempo.',
    ],
    juego: '«Final del festival»: gana el equipo que más encesta, y el curso aplaude al que jugó más limpio.',
    casa: {
      texto:
        'Cuenta a tu familia cómo jugaste: con quién, qué hiciste bien y qué vas a mejorar. Muéstrales cómo se pone una pantalla.',
      pregunta: '¿Qué rol cumpliste cuando tu equipo esperaba?',
    },
    registro: {
      ser: 'Jugué limpio y saludé al rival.',
      saber: 'Puedo explicar el contraataque y la pantalla.',
      hacer: 'Uso contraataque o pantalla en el partido',
    },
  },
}
