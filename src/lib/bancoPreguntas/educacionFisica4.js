/**
 * Banco de preguntas de Educación Física 4.° de Primaria, por tema. Cómo se
 * arma y de dónde sale: ver educacionFisicaComun.js y matematica4.js.
 * Cada pregunta: `p` enunciado, `o` alternativas, `r` la correcta (tal cual
 * está en `o`) y, si lleva, `d` el dibujo.
 */
import { DEPORTE } from './educacionFisicaComun.js'

const OTROS_DEPORTES = [DEPORTE.tenis]

export const EDUCACION_FISICA_4 = [
  {
    id: 'voley-saque-voleo',
    nombre: 'Voleibol: saque bajo, voleo y antebrazo',
    deporte: DEPORTE.voley,
    fuertes: [/saque/, /voleo/, /dedos/, /antebrazo/, /fundamentos/, /torneo/],
    debiles: [DEPORTE.voley],
    no: OTROS_DEPORTES,
    preguntas: [
      {
        p: 'En el saque bajo, ¿con qué parte de la mano golpeo el balón?',
        o: [
          'Con la punta de los dedos',
          'Con la palma firme',
          'Con el puño cerrado',
          'Con el codo',
        ],
        r: 'Con la palma firme',
      },
      {
        p: 'Mira el dibujo. ¿Qué gesto del vóley está haciendo?',
        o: ['Voleo de dedos', 'Saque bajo', 'Bloqueo', 'Recepción con antebrazo'],
        r: 'Saque bajo',
        d: 'vo4-saque/2',
      },
      {
        p: 'Para sacar, ¿qué pie va adelante?',
        o: [
          'El del mismo lado de la mano que golpea',
          'Los dos pies juntos',
          'El pie contrario a la mano que golpea',
          'Da igual, cualquiera',
        ],
        r: 'El pie contrario a la mano que golpea',
      },
      {
        p: 'Mira el dibujo. Las manos en triángulo sobre la frente sirven para…',
        o: ['el voleo de dedos', 'el saque bajo', 'atrapar el balón', 'el remate'],
        r: 'el voleo de dedos',
        d: 'vo4-voleo/0',
      },
      {
        p: 'Si el balón viene BAJO, ¿cómo lo toco?',
        o: [
          'Con los dedos sobre la frente',
          'Lo atrapo con las dos manos',
          'Con el pie',
          'Con los brazos juntos: con el antebrazo',
        ],
        r: 'Con los brazos juntos: con el antebrazo',
      },
      {
        p: 'Mira el dibujo. Los brazos juntos y estirados forman…',
        o: [
          'la tabla del antebrazo',
          'el triángulo del voleo',
          'el bloqueo',
          'el péndulo del saque',
        ],
        r: 'la tabla del antebrazo',
        d: 'vo4-voleo/2',
      },
      {
        p: '¿Cuáles son las tres partes de una jugada de mini vóley?',
        o: [
          'Saque, recepción y pase',
          'Bote, pase y lanzamiento',
          'Carrera, batida y caída',
          'Saque, gol y festejo',
        ],
        r: 'Saque, recepción y pase',
      },
      {
        p: 'En el saque bajo, el brazo que golpea va de atrás hacia adelante como…',
        o: ['un remo', 'un péndulo', 'una hélice', 'un resorte'],
        r: 'un péndulo',
      },
      {
        p: 'En el mini torneo de vóley, ¿quiénes sacan?',
        o: [
          'Sólo el capitán',
          'Sólo el que juega mejor',
          'Todos, al menos una vez',
          'Sólo el profesor',
        ],
        r: 'Todos, al menos una vez',
      },
      {
        p: 'En el voleo de dedos, ¿qué hago con brazos y piernas al tocar el balón?',
        o: [
          'Los dejo quietos',
          'Doblo los brazos y estiro las piernas',
          'Me siento',
          'Estiro brazos y piernas a la vez',
        ],
        r: 'Estiro brazos y piernas a la vez',
      },
    ],
  },
  {
    id: 'voley-recepcion-reglas',
    nombre: 'Voleibol: recepción, espera y reglas del 2 contra 2',
    deporte: DEPORTE.voley,
    fuertes: [/recepcion/, /espera/, /2 contra 2/, /festival/, /juego limpio/, /conteo de puntos/],
    debiles: [DEPORTE.voley],
    no: OTROS_DEPORTES,
    preguntas: [
      {
        p: 'Antes de recibir el balón, ¿qué digo fuerte para que nadie choque?',
        o: ['«¡Tuya!»', '«¡Mía!»', '«¡Gol!»', '«¡Fuera!»'],
        r: '«¡Mía!»',
      },
      {
        p: 'Mira el dibujo. ¿En qué posición está, lista para ir al balón?',
        o: [
          'Posición de espera',
          'Posición de firmes',
          'Posición de saque',
          'Posición de descanso',
        ],
        r: 'Posición de espera',
        d: 'vo4-espera/0',
      },
      {
        p: 'En la posición de espera, ¿cómo están las piernas?',
        o: ['Juntas y estiradas', 'Cruzadas', 'Separadas y dobladas', 'Una arriba y otra abajo'],
        r: 'Separadas y dobladas',
      },
      {
        p: 'Para moverme de costado hacia el balón…',
        o: [
          'cruzo los pies',
          'doy un paso corto al lado y junto el otro pie, sin cruzarlos',
          'salto con los dos pies',
          'me quedo quieto y espero',
        ],
        r: 'doy un paso corto al lado y junto el otro pie, sin cruzarlos',
      },
      {
        p: 'En el mini vóley 2 contra 2, ¿cuántas veces puede tocar el balón mi equipo antes de pasarlo?',
        o: ['1 vez', 'Hasta 2 veces', 'Hasta 5 veces', 'Las que quiera'],
        r: 'Hasta 2 veces',
      },
      {
        p: 'En el mini vóley, ¿se puede agarrar el balón con las manos?',
        o: [
          'Sí, para apuntar mejor',
          'Sólo el que saca',
          'No: el balón se golpea, no se agarra',
          'Sí, hasta 3 segundos',
        ],
        r: 'No: el balón se golpea, no se agarra',
      },
      {
        p: 'Si el balón cae en el campo del otro equipo, ¿qué pasa?',
        o: [
          'Es punto para mi equipo',
          'Es punto para el otro equipo',
          'Se repite la jugada',
          'Termina el partido',
        ],
        r: 'Es punto para mi equipo',
      },
      {
        p: 'En el festival de mini vóley, ¿qué es lo más importante?',
        o: ['Ganar a cualquier precio', 'El juego limpio', 'Hacer muchos remates', 'Jugar solo'],
        r: 'El juego limpio',
      },
      {
        p: 'La recepción es…',
        o: [
          'el último toque, para pasar la red',
          'el saque desde atrás',
          'cuando atrapo el balón',
          'el primer toque: recibo el balón y lo paso a un compañero',
        ],
        r: 'el primer toque: recibo el balón y lo paso a un compañero',
      },
    ],
  },
  {
    id: 'basquet-dribling-pase',
    nombre: 'Baloncesto: dribling, pase, posiciones y reglas',
    deporte: DEPORTE.basquet,
    fuertes: [/dribl/, /pase/, /recepcion/, /posiciones/, /desplazamiento/, /reglas/],
    debiles: [DEPORTE.basquet],
    preguntas: [
      {
        p: '¿Con qué parte de la mano boto el balón al driblar?',
        o: ['Con la palma plana', 'Con el puño', 'Con la yema de los dedos', 'Con la muñeca'],
        r: 'Con la yema de los dedos',
      },
      {
        p: 'Mientras driblo, ¿adónde miro?',
        o: ['Al balón todo el tiempo', 'Al frente, para ver la cancha', 'Al piso', 'Al profesor'],
        r: 'Al frente, para ver la cancha',
      },
      {
        p: 'Mira el dibujo. ¿Qué está haciendo?',
        o: ['Un pase de pecho', 'Driblando (botando el balón)', 'Un lanzamiento', 'Un rebote'],
        r: 'Driblando (botando el balón)',
        d: 'bk4-dribling/0',
      },
      {
        p: 'En el pase picado, el balón…',
        o: [
          'va por encima de la cabeza',
          'se lanza a la canasta',
          'pica una vez en el piso antes de llegar a mi compañero',
          'rueda por el piso',
        ],
        r: 'pica una vez en el piso antes de llegar a mi compañero',
      },
      {
        p: 'Para recibir el pase, pongo las manos en forma de…',
        o: [
          '«W», con los pulgares juntos',
          'puño cerrado',
          'manos atrás',
          '«V», con los codos juntos',
        ],
        r: '«W», con los pulgares juntos',
      },
      {
        p: 'Caminar con el balón en las manos sin botarlo se llama…',
        o: ['dobles', 'falta', 'pasos', 'rebote'],
        r: 'pasos',
      },
      {
        p: 'Si dejo de botar y después vuelvo a driblar, cometo…',
        o: ['dobles', 'pasos', 'un punto', 'una bandeja'],
        r: 'dobles',
      },
      {
        p: 'Al defender me deslizo de lado…',
        o: ['cruzando los pies', 'sin cruzar los pies', 'saltando', 'de espaldas al rival'],
        r: 'sin cruzar los pies',
      },
      {
        p: '¿Qué es más rápido para llevar el balón a un compañero lejano?',
        o: ['Driblar', 'El pase', 'Caminar con el balón', 'Esperar'],
        r: 'El pase',
      },
    ],
  },
  {
    id: 'basquet-lanzamiento-bandeja',
    nombre: 'Baloncesto: lanzamiento, bandeja y 3 contra 3',
    deporte: DEPORTE.basquet,
    fuertes: [/lanzamiento/, /canasta/, /bandeja/, /3 contra 3/, /festival/],
    debiles: [DEPORTE.basquet],
    preguntas: [
      {
        p: 'Al lanzar a la canasta, ¿dónde va el codo?',
        o: ['Afuera, abierto', 'Pegado a la cadera', 'Debajo del balón', 'Encima de la cabeza'],
        r: 'Debajo del balón',
      },
      {
        p: 'Al soltar el balón en el lanzamiento, la muñeca…',
        o: ['cae hacia abajo', 'se queda rígida', 'gira hacia afuera', 'empuja de lado'],
        r: 'cae hacia abajo',
      },
      {
        p: 'Mira el dibujo. ¿Qué gesto está haciendo?',
        o: ['La entrada en bandeja', 'El pase de pecho', 'El dribling', 'La posición de defensa'],
        r: 'La entrada en bandeja',
        d: 'bk4-bandeja/2',
      },
      {
        p: 'En la bandeja, ¿cuántos pasos doy con el balón en las manos antes de saltar?',
        o: ['Uno', 'Dos', 'Tres', 'Los que necesite'],
        r: 'Dos',
      },
      {
        p: 'En el 3 contra 3, ¿cuánto vale una canasta en el juego?',
        o: ['1 punto', '2 puntos', '3 puntos', '5 puntos'],
        r: '2 puntos',
      },
      {
        p: '¿Cuánto vale un tiro libre?',
        o: ['2 puntos', '3 puntos', '1 punto', 'Nada'],
        r: '1 punto',
      },
      {
        p: 'En la bandeja dejo el balón suave en…',
        o: ['el piso', 'la red de abajo', 'la línea de fondo', 'el tablero'],
        r: 'el tablero',
      },
      {
        p: 'En el festival de mini básquet, ¿qué hago al final del partido?',
        o: [
          'Me voy sin saludar',
          'Reclamo al árbitro',
          'Felicito al otro equipo, gane o pierda',
          'Me quejo si perdí',
        ],
        r: 'Felicito al otro equipo, gane o pierda',
      },
      {
        p: 'Mira el dibujo. ¿Qué está haciendo?',
        o: ['Un pase picado', 'Un lanzamiento a la canasta', 'Un dribling', 'Una defensa'],
        r: 'Un lanzamiento a la canasta',
        d: 'bk4-lanzamiento/2',
      },
    ],
  },
  {
    id: 'futbol-finta-portero',
    nombre: 'Fútbol: finta, regate y portero',
    deporte: DEPORTE.futbol,
    fuertes: [DEPORTE.futbol, /finta/, /regate/, /portero/, /arquero/],
    preguntas: [
      {
        p: '¿Qué es una finta?',
        o: [
          'Un pase largo',
          'Un engaño: hago como que salgo por un lado y salgo por el otro',
          'Una falta al rival',
          'Un tiro al arco',
        ],
        r: 'Un engaño: hago como que salgo por un lado y salgo por el otro',
      },
      {
        p: 'Al regatear entre conos, toco el balón con…',
        o: [
          'toques largos y fuertes',
          'la mano',
          'toques cortos, con el balón pegado al pie',
          'la rodilla',
        ],
        r: 'toques cortos, con el balón pegado al pie',
      },
      {
        p: 'Para regatear bien, ¿qué pies uso?',
        o: ['Sólo el derecho', 'Sólo el izquierdo', 'Los dos pies', 'Ninguno: uso la cabeza'],
        r: 'Los dos pies',
      },
      {
        p: 'Mira el dibujo. ¿Quién se pone así, con las rodillas dobladas y las manos adelante?',
        o: ['El portero', 'El delantero', 'El árbitro', 'El que saca de banda'],
        r: 'El portero',
        d: 'fu4-portero/0',
      },
      {
        p: 'Al atajar, el portero pone las manos en forma de…',
        o: ['puño', 'W, con los pulgares casi juntos detrás del balón', 'X', 'brazos cruzados'],
        r: 'W, con los pulgares casi juntos detrás del balón',
      },
      {
        p: 'En el fútbol de salón, ¿quién puede tocar el balón con la mano?',
        o: ['Todos', 'Nadie', 'Sólo el capitán', 'Sólo el portero'],
        r: 'Sólo el portero',
      },
      {
        p: 'Si el balón viene rodando, el portero…',
        o: [
          'lo patea sin mirar',
          'se agacha, junta las manos y lo lleva al pecho',
          'salta lo más alto posible',
          'se aparta',
        ],
        r: 'se agacha, junta las manos y lo lleva al pecho',
      },
      {
        p: 'Al salir del regate hacia el arco, ¿cómo cambio el ritmo?',
        o: [
          'Lento entre los conos y rápido al salir',
          'Rápido entre los conos y me paro al salir',
          'Siempre igual de lento',
          'Me detengo y espero',
        ],
        r: 'Lento entre los conos y rápido al salir',
      },
    ],
  },
  {
    id: 'atletismo',
    nombre: 'Atletismo: velocidad, salto de longitud, vortex y relevos',
    deporte: DEPORTE.atletismo,
    fuertes: [
      DEPORTE.atletismo,
      /tecnica de carrera|carrera de velocidad/,
      /longitud/,
      /vortex/,
      /relevo/,
      /salto triple/,
    ],
    no: [/reaccion/],
    preguntas: [
      {
        p: 'Al correr rápido, ¿cómo muevo los brazos?',
        o: [
          'Estirados y quietos',
          'Doblados, con las manos de la cadera al mentón',
          'Cruzados en el pecho',
          'Por encima de la cabeza',
        ],
        r: 'Doblados, con las manos de la cadera al mentón',
      },
      {
        p: 'En la carrera de velocidad, ¿adónde miro?',
        o: ['Al frente, a un punto al final', 'A mis pies', 'Atrás, a los demás', 'Al cielo'],
        r: 'Al frente, a un punto al final',
      },
      {
        p: '¿Cuáles son las partes del salto de longitud que aprendimos?',
        o: [
          'Saque, recepción y pase',
          'Corro, bato con un pie y caigo con los dos',
          'Me agacho, giro y ruedo',
          'Salto con los dos pies y caigo con uno',
        ],
        r: 'Corro, bato con un pie y caigo con los dos',
      },
      {
        p: 'Mira el dibujo. ¿Qué parte del salto de longitud es?',
        o: ['La batida con un pie', 'La caída', 'La carrera', 'El festejo'],
        r: 'La batida con un pie',
        d: 'at4-longitud/1',
      },
      {
        p: 'Para lanzar el vortex, el brazo va…',
        o: [
          'doblado, desde el pecho',
          'bien estirado atrás y pasa por arriba',
          'por debajo, como en el saque bajo',
          'quieto: lanzo con la muñeca',
        ],
        r: 'bien estirado atrás y pasa por arriba',
      },
      {
        p: 'En los relevos, ¿qué se pasan los corredores?',
        o: ['Un balón', 'Una cuerda', 'El testimonio', 'Un cono'],
        r: 'El testimonio',
      },
      {
        p: 'Mira el dibujo. ¿Qué están haciendo?',
        o: [
          'Entregando el testimonio',
          'Lanzando el vortex',
          'Saltando la valla',
          'Pasando el balón',
        ],
        r: 'Entregando el testimonio',
        d: 'at4-relevos/0',
      },
      {
        p: 'En el salto triple, ¿cuál es el orden de los apoyos?',
        o: [
          'Pie, el otro pie, el mismo pie',
          'Dos pies, dos pies, dos pies',
          'Pie, el mismo pie, el otro pie y caigo con los dos',
          'Un solo salto largo',
        ],
        r: 'Pie, el mismo pie, el otro pie y caigo con los dos',
      },
      {
        p: '¿Cómo sé que troto a buen ritmo en una carrera larga?',
        o: [
          'Si me ahogo',
          'Si puedo hablar mientras troto',
          'Si llego primero',
          'Si me duele la cabeza',
        ],
        r: 'Si puedo hablar mientras troto',
      },
    ],
  },
  {
    id: 'balonmano',
    nombre: 'Balonmano: pase, lanzamiento, desmarque y reglas',
    deporte: DEPORTE.balonmano,
    fuertes: [DEPORTE.balonmano],
    preguntas: [
      {
        p: 'En el balonmano, ¿con qué se juega el balón?',
        o: ['Con los pies', 'Con las manos', 'Con la cabeza', 'Con una paleta'],
        r: 'Con las manos',
      },
      {
        p: 'Con el balón en la mano, ¿cuántos pasos puedo dar como máximo?',
        o: ['1', '3', '5', 'Los que quiera'],
        r: '3',
      },
      {
        p: '¿Quién puede entrar al área del arco?',
        o: ['Todos los jugadores', 'Sólo el capitán', 'Sólo el arquero', 'Nadie'],
        r: 'Sólo el arquero',
      },
      {
        p: 'Mira el dibujo. Para lanzar al arco, el balón va…',
        o: [
          'arriba, detrás de la cabeza, con el pie contrario adelante',
          'abajo, entre las piernas',
          'en el pecho, con las dos manos',
          'en el piso',
        ],
        r: 'arriba, detrás de la cabeza, con el pie contrario adelante',
        d: 'bm4-lanzamiento/0',
      },
      {
        p: 'Desmarcarme es…',
        o: [
          'empujar al rival',
          'escapar del rival que me cuida para quedar libre y recibir',
          'quedarme quieto en el área',
          'lanzar de lejos',
        ],
        r: 'escapar del rival que me cuida para quedar libre y recibir',
      },
      {
        p: '¿Cómo marco a un rival en balonmano?',
        o: [
          'Lo empujo',
          'Le quito la camiseta',
          'Me pongo delante con los brazos arriba, sin tocarlo',
          'Lo agarro del brazo',
        ],
        r: 'Me pongo delante con los brazos arriba, sin tocarlo',
      },
      {
        p: 'Al lanzar al arco, apunto a…',
        o: ['el arquero', 'la zona donde no está el arquero', 'el piso del área', 'el palo'],
        r: 'la zona donde no está el arquero',
      },
      {
        p: 'Para recibir el pase, pongo las manos…',
        o: [
          'abiertas delante del pecho, en W',
          'atrás de la espalda',
          'en puño',
          'en los bolsillos',
        ],
        r: 'abiertas delante del pecho, en W',
      },
    ],
  },
  {
    id: 'ajedrez',
    nombre: 'Ajedrez: tablero, piezas y jugadas especiales',
    deporte: DEPORTE.ajedrez,
    fuertes: [DEPORTE.ajedrez, /enroque/, /coronacion/, /captura al paso/, /valor de las piezas/],
    preguntas: [
      {
        p: '¿Cuántas casillas tiene el tablero de ajedrez?',
        o: ['36', '48', '64', '100'],
        r: '64',
      },
      {
        p: 'Al poner el tablero, la casilla de la esquina a mi derecha es…',
        o: ['blanca (clara)', 'negra (oscura)', 'roja', 'cualquiera'],
        r: 'blanca (clara)',
      },
      {
        p: 'Mira el dibujo. ¿Cómo se mueve esta pieza?',
        o: [
          'En diagonal',
          'En forma de L',
          'Recto, por filas y columnas',
          'Una casilla para adelante',
        ],
        r: 'Recto, por filas y columnas',
        d: { tablero: { n: 5, desde: 'a1', piezas: [{ t: 'torre', c: 'c3' }] } },
      },
      {
        p: 'El alfil se mueve…',
        o: [
          'en L',
          'en diagonal, siempre por casillas del mismo color',
          'recto',
          'de a una casilla',
        ],
        r: 'en diagonal, siempre por casillas del mismo color',
      },
      {
        p: '¿Cuánto vale la dama?',
        o: ['1 punto', '3 puntos', '5 puntos', '9 puntos'],
        r: '9 puntos',
      },
      {
        p: 'Mira el dibujo. Mi caballo (3) puede capturar la torre negra (5). ¿Me conviene?',
        o: [
          'No, pierdo puntos',
          'Sí: gano en el cambio',
          'Da igual, valen lo mismo',
          'No se puede capturar una torre',
        ],
        r: 'Sí: gano en el cambio',
        d: 'aj4-piezas/2',
      },
      {
        p: 'En el enroque, el rey se mueve…',
        o: [
          'una casilla hacia la torre',
          'dos casillas hacia la torre, y la torre salta a su lado',
          'hasta la esquina',
          'en diagonal',
        ],
        r: 'dos casillas hacia la torre, y la torre salta a su lado',
      },
      {
        p: 'Mira el dibujo. El peón llega a la última fila. ¿Qué pasa?',
        o: [
          'Sale del tablero',
          'Se queda ahí sin moverse',
          'Se corona: lo cambio por dama, torre, alfil o caballo',
          'Se convierte en rey',
        ],
        r: 'Se corona: lo cambio por dama, torre, alfil o caballo',
        d: { tablero: { n: 4, desde: 'c5', piezas: [{ t: 'peon', c: 'e7' }], marcas: ['e8'] } },
      },
      {
        p: '¿Quién mueve primero en una partida?',
        o: [
          'Las negras',
          'Las blancas',
          'El que gana el sorteo, con cualquier color',
          'El más joven',
        ],
        r: 'Las blancas',
      },
      {
        p: 'En un torneo, si toco una pieza…',
        o: ['puedo soltarla', 'tengo que moverla', 'pierdo la partida', 'la saco del tablero'],
        r: 'tengo que moverla',
      },
    ],
  },
  {
    id: 'gimnasia',
    nombre: 'Gimnasia: posiciones, voces de mando y formaciones',
    deporte: DEPORTE.gimnasia,
    fuertes: [
      DEPORTE.gimnasia,
      /posiciones (gimn|fund|basic|deriv)/,
      /derivadas/,
      /voz de mando|voces de mando/,
      /formaciones/,
      /filas|columnas/,
    ],
    preguntas: [
      {
        p: 'Mira el dibujo. ¿En qué posición está?',
        o: ['Firmes', 'Cuclillas', 'Sentado', 'Descanso'],
        r: 'Firmes',
        d: 'gi4-posiciones/0',
      },
      {
        p: 'En la posición de firmes…',
        o: [
          'los pies están separados y las manos atrás',
          'los talones están juntos, los brazos pegados al cuerpo y la mirada al frente',
          'estoy sentado con las piernas cruzadas',
          'tengo las rodillas dobladas',
        ],
        r: 'los talones están juntos, los brazos pegados al cuerpo y la mirada al frente',
      },
      {
        p: 'En la posición de descanso…',
        o: [
          'separo un poco los pies y llevo las manos atrás',
          'me acuesto en el piso',
          'levanto los brazos',
          'junto los talones',
        ],
        r: 'separo un poco los pies y llevo las manos atrás',
      },
      {
        p: 'Mira el dibujo. ¿En qué posición está?',
        o: ['Firmes', 'Cuclillas', 'Descanso', 'Piernas abiertas'],
        r: 'Cuclillas',
        d: 'gi4-posiciones/2',
      },
      {
        p: 'Una posición derivada es…',
        o: [
          'una posición que sale de una básica, moviendo una parte del cuerpo',
          'una posición prohibida',
          'la posición para dormir',
          'una posición sólo para el profesor',
        ],
        r: 'una posición que sale de una básica, moviendo una parte del cuerpo',
      },
      {
        p: 'En la voz de mando, «¡Atención!» es la voz…',
        o: ['ejecutiva', 'preventiva', 'de descanso', 'final'],
        r: 'preventiva',
      },
      {
        p: '¿Cuándo me muevo: en la voz preventiva o en la ejecutiva?',
        o: [
          'En la preventiva',
          'En la ejecutiva, todos a la vez',
          'Antes de las dos',
          'Cuando yo quiera',
        ],
        r: 'En la ejecutiva, todos a la vez',
      },
      {
        p: 'En una COLUMNA estamos…',
        o: ['hombro con hombro', 'uno detrás del otro', 'en círculo', 'sentados'],
        r: 'uno detrás del otro',
      },
      {
        p: 'En una FILA estamos…',
        o: ['uno detrás del otro', 'hombro con hombro', 'en círculo', 'en parejas'],
        r: 'hombro con hombro',
      },
    ],
  },
  {
    id: 'capacidades',
    nombre: 'Capacidades físicas: fuerza, equilibrio, ritmo y reacción',
    fuertes: [
      /capacidades/,
      /fuerza/,
      /equilibrio/,
      /coordinac/,
      /ritmo/,
      /reaccion/,
      /flexibilidad/,
    ],
    no: [DEPORTE.voley, DEPORTE.basquet, DEPORTE.futbol],
    preguntas: [
      {
        p: '¿Cuál de estas es una capacidad de mi cuerpo?',
        o: ['La fuerza', 'El uniforme', 'La cancha', 'El silbato'],
        r: 'La fuerza',
      },
      {
        p: 'Tocar la punta de los pies con las rodillas estiradas trabaja la…',
        o: ['velocidad', 'flexibilidad', 'fuerza', 'reacción'],
        r: 'flexibilidad',
      },
      {
        p: 'La fuerza explosiva es la que sale de golpe, como en…',
        o: ['un salto', 'una caminata lenta', 'una siesta', 'una lectura'],
        r: 'un salto',
      },
      {
        p: 'Para saltar más lejos con los pies juntos, los brazos…',
        o: [
          'se quedan quietos',
          'van atrás y después adelante, con fuerza',
          'van en los bolsillos',
          'se cruzan en el pecho',
        ],
        r: 'van atrás y después adelante, con fuerza',
      },
      {
        p: 'Mira el dibujo. ¿Qué capacidad está practicando?',
        o: ['El equilibrio', 'La velocidad', 'La resistencia', 'La fuerza de brazos'],
        r: 'El equilibrio',
        d: 'ca4-equilibrio/0',
      },
      {
        p: 'Para no caerme al pararme en un pie, me ayuda…',
        o: [
          'cerrar los ojos y moverme rápido',
          'mirar un punto fijo y abrir los brazos',
          'saltar',
          'hablar con un compañero',
        ],
        r: 'mirar un punto fijo y abrir los brazos',
      },
      {
        p: 'La velocidad de reacción es…',
        o: [
          'cuánto peso',
          'cuánto tardo en moverme después de una señal',
          'cuánto aguanto corriendo',
          'cuánto me estiro',
        ],
        r: 'cuánto tardo en moverme después de una señal',
      },
      {
        p: 'Con una cueca o un huayño trabajamos la coordinación siguiendo…',
        o: ['el compás de la música', 'el reloj', 'el silbato del árbitro', 'a un solo compañero'],
        r: 'el compás de la música',
      },
    ],
  },
  {
    id: 'juegos-tradicionales',
    nombre: 'Juegos tradicionales: salto de cuerda grupal',
    fuertes: [/juegos? tradicional/, /cuerda/, /cooperativ/],
    preguntas: [
      {
        p: 'En el salto de cuerda grupal, ¿cuándo entro a saltar?',
        o: ['Cuando la cuerda sube', 'Cuando la cuerda baja', 'Cuando se detiene', 'Nunca'],
        r: 'Cuando la cuerda baja',
      },
      {
        p: 'Mira el dibujo. ¿Cómo salto cada vez que pasa la cuerda?',
        o: ['Con los pies juntos', 'En cuclillas', 'Con una mano', 'Sentado'],
        r: 'Con los pies juntos',
        d: 'ju4-cuerda/1',
      },
      {
        p: 'El salto de cuerda grupal es un juego…',
        o: [
          'de nuestros abuelos, tradicional',
          'inventado en la computadora',
          'sólo para adultos',
          'de mesa',
        ],
        r: 'de nuestros abuelos, tradicional',
      },
      {
        p: 'Cuando me toca girar la cuerda, ¿cómo lo hago?',
        o: [
          'Muy rápido para que fallen',
          'Parejo, para que mis compañeros salten',
          'Me detengo cuando quiero',
          'La suelto',
        ],
        r: 'Parejo, para que mis compañeros salten',
      },
      {
        p: '¿Cuántos compañeros giran la cuerda en el juego grupal?',
        o: ['Uno', 'Dos', 'Ninguno', 'Todo el curso'],
        r: 'Dos',
      },
      {
        p: 'Para entrar sin tocar la cuerda, primero…',
        o: [
          'cierro los ojos',
          'miro la cuerda y espero que baje',
          'empujo al que está saltando',
          'grito fuerte',
        ],
        r: 'miro la cuerda y espero que baje',
      },
    ],
  },
  {
    id: 'hidratacion',
    nombre: 'Salud: hidratación',
    fuertes: [/hidratacion/, /agua es vida/],
    preguntas: [
      {
        p: 'Cuando corro y juego, mi cuerpo pierde agua porque…',
        o: ['como mucho', 'sudo y respiro rápido', 'duermo', 'me siento'],
        r: 'sudo y respiro rápido',
      },
      {
        p: '¿Cuándo tomo agua en la clase?',
        o: [
          'Sólo cuando tengo mucha sed',
          'Antes de tener sed, en las pausas',
          'Nunca durante la clase',
          'Sólo al llegar a casa',
        ],
        r: 'Antes de tener sed, en las pausas',
      },
      {
        p: '¿Qué es mejor tomar al hacer ejercicio?',
        o: ['Refresco', 'Agua', 'Café', 'Nada'],
        r: 'Agua',
      },
      {
        p: '¿Cuál es una señal de que mi cuerpo pide agua?',
        o: [
          'Boca seca y dolor de cabeza',
          'Ganas de reír',
          'Hambre de dulces',
          'Ganas de correr más',
        ],
        r: 'Boca seca y dolor de cabeza',
      },
      {
        p: 'Mira el dibujo. ¿Qué hace en la pausa entre estaciones?',
        o: ['Toma unos tragos de agua', 'Come una fruta', 'Se lava las manos', 'Se toma el pulso'],
        r: 'Toma unos tragos de agua',
        d: 'sa4-hidratacion/1',
      },
      {
        p: 'En la altura el aire es seco. Por eso…',
        o: [
          'no hace falta tomar agua',
          'tomo agua antes de tener sed',
          'sólo tomo refresco',
          'corro más rápido',
        ],
        r: 'tomo agua antes de tener sed',
      },
    ],
  },
  {
    id: 'medidas',
    nombre: 'Salud: mi peso, mi talla e higiene',
    fuertes: [/antropom/, /peso/, /talla/, /higiene/],
    preguntas: [
      {
        p: 'Mi talla es…',
        o: ['cuánto peso', 'cuánto mido', 'cuánto corro', 'mi edad'],
        r: 'cuánto mido',
      },
      {
        p: 'Para medir mi talla me paro…',
        o: [
          'con zapatos y de puntillas',
          'sin zapatos, con la espalda y los talones pegados a la pared',
          'sentado',
          'de espaldas al piso',
        ],
        r: 'sin zapatos, con la espalda y los talones pegados a la pared',
      },
      {
        p: 'Mis medidas de peso y talla…',
        o: [
          'las comparo con las de mis compañeros',
          'son mías: cada cuerpo crece a su ritmo',
          'se dicen en voz alta al curso',
          'deben ser iguales a las de todos',
        ],
        r: 'son mías: cada cuerpo crece a su ritmo',
      },
      {
        p: 'El peso lo veo…',
        o: ['delante de todo el curso', 'en privado con mi profe', 'en la pizarra', 'nunca'],
        r: 'en privado con mi profe',
      },
      {
        p: 'Mira el dibujo. Después de la clase de Educación Física…',
        o: [
          'me aseo: me lavo las manos y me cambio la polera',
          'me voy sin lavarme',
          'me quedo con la polera sudada',
          'me acuesto en el piso',
        ],
        r: 'me aseo: me lavo las manos y me cambio la polera',
        d: 'sa4-medidas/2',
      },
      {
        p: 'La talla se mide en…',
        o: ['kilogramos', 'centímetros', 'litros', 'minutos'],
        r: 'centímetros',
      },
    ],
  },
  {
    id: 'respiracion',
    nombre: 'Salud: respiración en reposo y en actividad',
    fuertes: [/respiracion/],
    preguntas: [
      {
        p: '¿Cuál es el músculo que me hace respirar?',
        o: ['El bíceps', 'El diafragma', 'El corazón', 'El tobillo'],
        r: 'El diafragma',
      },
      {
        p: 'Cuando respiro profundo, ¿qué se infla?',
        o: ['Los pies', 'La barriga', 'Las orejas', 'Las rodillas'],
        r: 'La barriga',
      },
      {
        p: '¿Por dónde tomo el aire al respirar profundo?',
        o: ['Por la nariz', 'Por las orejas', 'Por los ojos', 'No tomo aire'],
        r: 'Por la nariz',
      },
      {
        p: 'Después de correr, ¿cómo respiro?',
        o: [
          'Más lento que en reposo',
          'Más rápido que en reposo',
          'Igual que dormido',
          'No respiro',
        ],
        r: 'Más rápido que en reposo',
      },
      {
        p: 'Mira el dibujo. Con la mano en el ombligo siento que…',
        o: [
          'la barriga sube y baja al respirar',
          'el corazón se detiene',
          'tengo hambre',
          'me duele',
        ],
        r: 'la barriga sube y baja al respirar',
        d: 'sa4-respiracion/0',
      },
      {
        p: 'El oxígeno es para mis músculos como…',
        o: ['el combustible', 'el freno', 'la ropa', 'el agua de lavar'],
        r: 'el combustible',
      },
      {
        p: 'Para calmarme después de correr, hago…',
        o: ['5 respiraciones profundas', 'más carreras', 'saltos', 'gritos'],
        r: '5 respiraciones profundas',
      },
    ],
  },
  {
    id: 'nutricion',
    nombre: 'Salud: nutrición y energía para jugar',
    fuertes: [/nutricion/, /alimenta/, /energia/],
    preguntas: [
      {
        p: '¿Cuál de estos alimentos me da ENERGÍA para correr y saltar?',
        o: ['La papa', 'El agua', 'La sal', 'El té'],
        r: 'La papa',
      },
      {
        p: '¿Cuál de estos alimentos me ayuda a CRECER fuerte?',
        o: ['El refresco', 'El huevo', 'Los dulces', 'Las papas fritas de bolsa'],
        r: 'El huevo',
      },
      {
        p: 'Las frutas y las verduras…',
        o: [
          'me protegen para no enfermarme',
          'no sirven para nada',
          'sólo dan sed',
          'me quitan energía',
        ],
        r: 'me protegen para no enfermarme',
      },
      {
        p: 'La quinua, el maíz y la papa son alimentos…',
        o: ['que dan energía', 'que sólo sirven de adorno', 'que hacen daño', 'para los animales'],
        r: 'que dan energía',
      },
      {
        p: 'El tarwi, las habas y el queso…',
        o: ['me ayudan a crecer', 'me dan sueño', 'me quitan la sed', 'no son alimentos'],
        r: 'me ayudan a crecer',
      },
      {
        p: 'Antes de una clase de Educación Física, conviene…',
        o: [
          'no comer nada en todo el día',
          'haber comido algo nutritivo, como en el desayuno',
          'comer muchos dulces',
          'tomar sólo refresco',
        ],
        r: 'haber comido algo nutritivo, como en el desayuno',
      },
    ],
  },
]
