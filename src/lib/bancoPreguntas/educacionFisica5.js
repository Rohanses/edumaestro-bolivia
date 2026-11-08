/**
 * Banco de preguntas de Educación Física 5.° de Primaria, por tema. Cómo se
 * arma y de dónde sale: ver educacionFisicaComun.js.
 */
import { DEPORTE } from './educacionFisicaComun.js'

export const EDUCACION_FISICA_5 = [
  {
    id: 'voley-rotacion-colocacion',
    nombre: 'Voleibol: zonas, rotación, colocación y saques',
    deporte: DEPORTE.voley,
    fuertes: [/rotacion/, /posiciones/, /colocacion/, /precision/, /saque/, /torneo/],
    debiles: [DEPORTE.voley],
    no: [DEPORTE.tenis],
    preguntas: [
      {
        p: '¿En cuántas zonas se divide el campo de un equipo de vóley?',
        o: ['4', '5', '6', '8'],
        r: '6',
      },
      {
        p: 'Cuando mi equipo gana el saque, rotamos…',
        o: [
          'como las agujas del reloj',
          'al revés de las agujas del reloj',
          'en cualquier orden',
          'sólo los de adelante',
        ],
        r: 'como las agujas del reloj',
      },
      {
        p: '¿Desde qué zona se saca?',
        o: ['Zona 3', 'Zona 1', 'Zona 4', 'Zona 6'],
        r: 'Zona 1',
      },
      {
        p: 'La zona 1 está…',
        o: [
          'adelante, a la izquierda',
          'atrás, a la derecha',
          'adelante, al centro',
          'atrás, al centro',
        ],
        r: 'atrás, a la derecha',
      },
      {
        p: 'Colocar es…',
        o: [
          'levantar el balón con los dedos para que un compañero lo pase',
          'sacar desde la zona 1',
          'agarrar el balón',
          'tocar la red',
        ],
        r: 'levantar el balón con los dedos para que un compañero lo pase',
      },
      {
        p: '¿En qué zona está el colocador?',
        o: ['Zona 1', 'Zona 3', 'Zona 5', 'Zona 6'],
        r: 'Zona 3',
      },
      {
        p: 'Mira el dibujo. Antes de tocar el balón para colocar…',
        o: [
          'miro a dónde quiero mandarlo',
          'cierro los ojos',
          'me doy la vuelta',
          'lo agarro con las manos',
        ],
        r: 'miro a dónde quiero mandarlo',
        d: 'vo5-colocacion/0',
      },
      {
        p: 'Un buen saque…',
        o: [
          'sólo tiene que pasar la red',
          'va a la zona que elijo, para que al rival le cueste recibir',
          'siempre va al centro',
          'se hace con el puño cerrado',
        ],
        r: 'va a la zona que elijo, para que al rival le cueste recibir',
      },
      {
        p: 'En el torneo, mi equipo elige una mejora. ¿Para qué?',
        o: [
          'Para cuidarla en cada partido y jugar mejor',
          'Para culpar a alguien',
          'Para no rotar',
          'Para que juegue sólo el mejor',
        ],
        r: 'Para cuidarla en cada partido y jugar mejor',
      },
    ],
  },
  {
    id: 'voley-recepcion-arbitro',
    nombre: 'Voleibol: recepción en semicírculo, árbitro y tres toques',
    deporte: DEPORTE.voley,
    fuertes: [
      /semicirculo/,
      /recepcion/,
      /arbitro/,
      /senales/,
      /tres toques/,
      /4 contra 4/,
      /festival/,
      /liga/,
    ],
    debiles: [DEPORTE.voley],
    no: [DEPORTE.tenis],
    preguntas: [
      {
        p: 'Para recibir el saque, mi equipo se pone en forma de…',
        o: ['fila', 'semicírculo (media luna)', 'círculo cerrado', 'columna'],
        r: 'semicírculo (media luna)',
      },
      {
        p: 'Al recibir el saque, mando el balón a la zona 3 porque ahí está…',
        o: ['el árbitro', 'el colocador', 'el que saca', 'la red'],
        r: 'el colocador',
      },
      {
        p: '¿Cuál es el orden de los tres toques de una buena jugada?',
        o: [
          'Coloco, recibo y paso',
          'Recibo, coloco y paso al otro lado',
          'Saco, remato y recibo',
          'Paso, paso y paso',
        ],
        r: 'Recibo, coloco y paso al otro lado',
      },
      {
        p: '¿Cuántos toques como máximo puede dar un equipo antes de pasar el balón?',
        o: ['2', '3', '4', '6'],
        r: '3',
      },
      {
        p: 'Si un equipo toca el balón 4 veces, es…',
        o: ['punto para ese equipo', 'falta', 'una jugada correcta', 'cambio de zona'],
        r: 'falta',
      },
      {
        p: 'Tocar la red durante la jugada es…',
        o: ['permitido', 'falta', 'punto para quien la toca', 'una buena técnica'],
        r: 'falta',
      },
      {
        p: 'Mira el dibujo. ¿Qué indica el árbitro al estirar el brazo hacia un lado?',
        o: [
          'El equipo que ganó el punto',
          'Que se acabó el partido',
          'Que hay que rotar',
          'Que alguien se lastimó',
        ],
        r: 'El equipo que ganó el punto',
        d: 'vo5-arbitro/1',
      },
      {
        p: 'En el segundo toque, ¿con qué levanto el balón?',
        o: ['Con el antebrazo', 'Con los dedos', 'Con el puño', 'Con la cabeza'],
        r: 'Con los dedos',
      },
      {
        p: 'En la liga del curso, cuando mi equipo espera su partido…',
        o: [
          'me voy a casa',
          'arbitro o anoto los puntos',
          'me burlo de los que juegan',
          'me siento sin mirar',
        ],
        r: 'arbitro o anoto los puntos',
      },
    ],
  },
  {
    id: 'basquet-paradas-fintas',
    nombre: 'Baloncesto: paradas, fintas, cambios de dirección y ataque',
    deporte: DEPORTE.basquet,
    fuertes: [/parada/, /finta/, /cambios? de direccion/, /ofensiv/, /ataque/, /movimientos/],
    debiles: [DEPORTE.basquet],
    preguntas: [
      {
        p: 'En la parada en 1 tiempo, caigo…',
        o: [
          'con los dos pies a la vez',
          'primero un pie y luego el otro',
          'en un solo pie',
          'sentado',
        ],
        r: 'con los dos pies a la vez',
      },
      {
        p: 'En la parada en 2 tiempos…',
        o: [
          'salto dos veces',
          'apoyo un pie y después el otro',
          'boto dos veces',
          'caigo con los dos pies a la vez',
        ],
        r: 'apoyo un pie y después el otro',
      },
      {
        p: 'Al pivotear, el pie de pivote…',
        o: ['se levanta', 'queda clavado: no se despega', 'patea el balón', 'cambia cada vez'],
        r: 'queda clavado: no se despega',
      },
      {
        p: 'Una finta en el básquet es…',
        o: [
          'un empujón',
          'un engaño: hago como que lanzo o paso y salgo por otro lado',
          'un tiro libre',
          'una falta técnica',
        ],
        r: 'un engaño: hago como que lanzo o paso y salgo por otro lado',
      },
      {
        p: 'Para cambiar de dirección driblando, paso el balón de una mano a la otra…',
        o: [
          'por delante de mí, con bote bajo',
          'por encima de la cabeza',
          'sin botar',
          'con el pie',
        ],
        r: 'por delante de mí, con bote bajo',
      },
      {
        p: 'Desmarcarme en el ataque es…',
        o: [
          'quedarme junto a mi defensor',
          'alejarme de mi defensor para quedar libre y recibir',
          'salir de la cancha',
          'pedir cambio',
        ],
        r: 'alejarme de mi defensor para quedar libre y recibir',
      },
      {
        p: 'Después de pasar el balón, ¿qué hago para atacar mejor?',
        o: [
          'Me quedo quieto',
          'Corro hacia el aro y pido el balón de vuelta',
          'Me siento',
          'Reclamo',
        ],
        r: 'Corro hacia el aro y pido el balón de vuelta',
      },
      {
        p: 'Mira el dibujo. ¿Qué tipo de parada es?',
        o: ['Parada en 1 tiempo', 'Un salto de longitud', 'Un rebote', 'Una bandeja'],
        r: 'Parada en 1 tiempo',
        d: 'bk5-paradas/0',
      },
    ],
  },
  {
    id: 'basquet-tirolibre-rebote',
    nombre: 'Baloncesto: tiro libre, bandeja por los dos lados y rebote',
    deporte: DEPORTE.basquet,
    fuertes: [/tiro libre/, /bandeja/, /rebote/, /festival/, /mixto/],
    debiles: [DEPORTE.basquet],
    preguntas: [
      {
        p: '¿Cuánto vale un tiro libre?',
        o: ['1 punto', '2 puntos', '3 puntos', 'Nada'],
        r: '1 punto',
      },
      {
        p: 'En el tiro libre, mis pies van…',
        o: [
          'pisando la línea',
          'detrás de la línea, sin pisarla',
          'dentro de la zona',
          'en la línea de fondo',
        ],
        r: 'detrás de la línea, sin pisarla',
      },
      {
        p: '¿Para qué hago la misma rutina antes de cada tiro libre (botar 2 veces y respirar)?',
        o: [
          'Para perder tiempo',
          'Para estar tranquilo y concentrado',
          'Para engañar al árbitro',
          'Para cansarme',
        ],
        r: 'Para estar tranquilo y concentrado',
      },
      {
        p: 'Si entro en bandeja por la IZQUIERDA, ¿con qué mano lanzo?',
        o: ['Con la derecha', 'Con la izquierda', 'Con las dos', 'Con cualquiera'],
        r: 'Con la izquierda',
      },
      {
        p: 'El rebote es…',
        o: [
          'atrapar el balón cuando un tiro no entra',
          'el bote del dribling',
          'un pase picado',
          'una falta',
        ],
        r: 'atrapar el balón cuando un tiro no entra',
      },
      {
        p: 'Para ganar el rebote me pongo…',
        o: [
          'detrás del rival',
          'entre el rival y el aro, sin empujar',
          'fuera de la cancha',
          'en el medio campo',
        ],
        r: 'entre el rival y el aro, sin empujar',
      },
      {
        p: 'Mira el dibujo. ¿Qué está haciendo?',
        o: [
          'Saltando para el rebote',
          'Un pase de pecho',
          'Una parada en 2 tiempos',
          'Un dribling',
        ],
        r: 'Saltando para el rebote',
        d: 'bk5-rebote/1',
      },
      {
        p: 'En el festival con equipos mixtos…',
        o: [
          'juegan sólo los niños',
          'niñas y niños juegan el mismo tiempo y todos lanzan',
          'las niñas sólo miran',
          'juega sólo el más alto',
        ],
        r: 'niñas y niños juegan el mismo tiempo y todos lanzan',
      },
    ],
  },
  {
    id: 'futbol-golpeo-cabeceo',
    nombre: 'Fútbol: golpeo, cabeceo y remate',
    deporte: DEPORTE.futbol,
    fuertes: [DEPORTE.futbol, /golpeo/, /cabeceo/, /remate/, /finalizacion/],
    preguntas: [
      {
        p: 'Para un pase corto y seguro golpeo con…',
        o: ['la punta', 'el borde interno (costado del pie)', 'el talón', 'la rodilla'],
        r: 'el borde interno (costado del pie)',
      },
      {
        p: 'Para mandar el balón lejos golpeo con…',
        o: [
          'el empeine (los cordones)',
          'la planta',
          'el borde externo, suave',
          'la punta del pie, siempre',
        ],
        r: 'el empeine (los cordones)',
      },
      {
        p: 'La punta del pie se usa…',
        o: ['para todos los pases', 'sólo para despejar', 'para cabecear', 'nunca se puede usar'],
        r: 'sólo para despejar',
      },
      {
        p: 'Al patear, el pie de apoyo va…',
        o: [
          'muy atrás del balón',
          'junto al balón, apuntando adonde quiero mandarlo',
          'encima del balón',
          'en el aire',
        ],
        r: 'junto al balón, apuntando adonde quiero mandarlo',
      },
      {
        p: 'Mira el dibujo. ¿Con qué parte de la cabeza se cabecea?',
        o: ['Con la frente', 'Con la coronilla', 'Con la nuca', 'Con la oreja'],
        r: 'Con la frente',
        d: 'fu5-cabeceo/1',
      },
      {
        p: 'Al cabecear, ¿cómo tengo los ojos?',
        o: ['Cerrados', 'Abiertos, mirando el balón', 'Mirando al piso', 'Tapados con la mano'],
        r: 'Abiertos, mirando el balón',
      },
      {
        p: 'Antes de rematar al arco…',
        o: [
          'miro dónde está el portero y elijo una zona libre',
          'cierro los ojos',
          'pateo sin mirar',
          'espero que el portero se mueva primero',
        ],
        r: 'miro dónde está el portero y elijo una zona libre',
      },
      {
        p: 'Mira el dibujo. ¿Qué parte del pie usa para un pase corto?',
        o: ['El borde interno', 'La punta', 'El talón', 'La suela'],
        r: 'El borde interno',
        d: 'fu5-golpeo/1',
      },
    ],
  },
  {
    id: 'atletismo',
    nombre: 'Atletismo: relevos, obstáculos, resistencia y salto triple',
    deporte: DEPORTE.atletismo,
    fuertes: [
      DEPORTE.atletismo,
      /relevo/,
      /obstaculo/,
      /resistencia/,
      /larga distancia/,
      /salto triple/,
      /vortex/,
    ],
    no: [/capacidades/],
    preguntas: [
      {
        p: 'En el relevo, ¿dónde se entrega el testimonio?',
        o: [
          'En cualquier lugar',
          'Dentro de la zona de entrega',
          'Fuera de la pista',
          'En la meta',
        ],
        r: 'Dentro de la zona de entrega',
      },
      {
        p: 'Para recibir el testimonio sin perder tiempo…',
        o: [
          'me quedo parado mirando atrás',
          'estiro la mano atrás y empiezo a trotar sin mirar',
          'corro hacia mi compañero',
          'lo recibo sentado',
        ],
        r: 'estiro la mano atrás y empiezo a trotar sin mirar',
      },
      {
        p: 'En la carrera con obstáculos, ¿qué sube primero?',
        o: ['La rodilla de la pierna de ataque', 'Los dos pies juntos', 'Los brazos', 'La cabeza'],
        r: 'La rodilla de la pierna de ataque',
      },
      {
        p: 'Mira el dibujo. ¿Qué prueba del atletismo es?',
        o: ['Carrera con obstáculos', 'Salto de longitud', 'Lanzamiento del vortex', 'Relevos'],
        r: 'Carrera con obstáculos',
        d: 'at5-obstaculos/1',
      },
      {
        p: '¿Cuántos pasos damos entre un obstáculo y otro?',
        o: ['1', '3', '7', '10'],
        r: '3',
      },
      {
        p: 'En la resistencia, la «prueba del habla» dice que voy bien si…',
        o: [
          'no puedo decir nada',
          'puedo decir una frase mientras troto',
          'grito fuerte',
          'canto toda una canción',
        ],
        r: 'puedo decir una frase mientras troto',
      },
      {
        p: 'Para tomarme el pulso cuento los latidos 15 segundos y…',
        o: ['divido entre 2', 'multiplico por 4', 'sumo 10', 'resto 15'],
        r: 'multiplico por 4',
      },
      {
        p: 'Si en la carrera larga me ahogo…',
        o: [
          'me rindo para siempre',
          'camino un rato y después vuelvo a trotar',
          'corro más rápido',
          'me siento en la pista',
        ],
        r: 'camino un rato y después vuelvo a trotar',
      },
      {
        p: 'En el primer salto del salto triple, bato con un pie y caigo…',
        o: ['sobre ese mismo pie', 'sobre el otro pie', 'con los dos pies', 'sentado'],
        r: 'sobre ese mismo pie',
      },
    ],
  },
  {
    id: 'ajedrez',
    nombre: 'Ajedrez: jaque, enroque y mate del pasillo',
    deporte: DEPORTE.ajedrez,
    fuertes: [DEPORTE.ajedrez, /jaque/, /enroque/, /mate/],
    preguntas: [
      {
        p: 'El jaque es cuando…',
        o: [
          'una pieza ataca al rey',
          'capturo un peón',
          'el peón llega al final',
          'muevo dos piezas',
        ],
        r: 'una pieza ataca al rey',
      },
      {
        p: '¿Cuáles son las tres formas de salir del jaque?',
        o: [
          'Mover el rey, tapar con una pieza o capturar al atacante',
          'Enrocar, coronar o rendirse',
          'Esperar, gritar o ignorarlo',
          'Mover un peón cualquiera',
        ],
        r: 'Mover el rey, tapar con una pieza o capturar al atacante',
      },
      {
        p: 'Mira el dibujo. ¿Está mi rey (blanco) en jaque?',
        o: [
          'Sí: la torre negra lo ataca por la columna',
          'No, está a salvo',
          'Sí, por el alfil blanco',
          'No se puede saber',
        ],
        r: 'Sí: la torre negra lo ataca por la columna',
        d: {
          tablero: {
            n: 5,
            desde: 'b2',
            piezas: [
              { t: 'rey', c: 'd2' },
              { t: 'torre', c: 'b6' },
              { t: 'alfil', c: 'f5' },
              { t: 'torre', c: 'd6', negra: true },
            ],
          },
        },
      },
      {
        p: 'El enroque es la única jugada en que muevo…',
        o: ['dos piezas: el rey y la torre', 'dos peones', 'la dama y el rey', 'tres piezas'],
        r: 'dos piezas: el rey y la torre',
      },
      {
        p: 'En el enroque corto con blancas, el rey va de e1 a…',
        o: ['f1', 'g1', 'h1', 'c1'],
        r: 'g1',
      },
      {
        p: '¿Cuándo NO puedo enrocar?',
        o: [
          'Cuando ya moví un peón',
          'Si mi rey está en jaque, o si el rey o esa torre ya se movieron',
          'Cuando tengo la dama',
          'Después de la jugada 5',
        ],
        r: 'Si mi rey está en jaque, o si el rey o esa torre ya se movieron',
      },
      {
        p: 'La diferencia entre jaque y jaque mate es que en el mate…',
        o: [
          'el rey todavía puede escapar',
          'el rey no tiene ninguna salida y la partida termina',
          'se captura al rey',
          'se repite la jugada',
        ],
        r: 'el rey no tiene ninguna salida y la partida termina',
      },
      {
        p: 'Mira el dibujo. La torre blanca llega a la última fila. ¿Qué es?',
        o: [
          'Mate del pasillo: sus propios peones le tapan la salida',
          'Sólo jaque: el rey escapa',
          'Tablas',
          'Una jugada prohibida',
        ],
        r: 'Mate del pasillo: sus propios peones le tapan la salida',
        d: 'aj5-mates/2',
      },
      {
        p: 'Te8 se lee…',
        o: ['la torre va a e8', 'el peón va a e8', 'la dama va a e8', 'el rey va a e8'],
        r: 'la torre va a e8',
      },
    ],
  },
  {
    id: 'tenis-mesa',
    nombre: 'Tenis de mesa: empuñadura, servicio, revés y partido',
    deporte: DEPORTE.tenis,
    fuertes: [DEPORTE.tenis, /empunadura/, /servicio/, /reves/],
    preguntas: [
      {
        p: 'La paleta se toma como…',
        o: ['un apretón de manos', 'un lápiz para escribir', 'una cuchara', 'un puño cerrado'],
        r: 'un apretón de manos',
      },
      {
        p: 'Mira el dibujo. En el servicio, la pelota se lanza desde…',
        o: ['la palma abierta, hacia arriba', 'el puño cerrado', 'la paleta', 'el piso'],
        r: 'la palma abierta, hacia arriba',
        d: 'tm5-servicio/0',
      },
      {
        p: 'En un servicio correcto, la pelota…',
        o: [
          'bota una vez en mi lado y otra en el del rival',
          'va directo al lado del rival sin botar en el mío',
          'bota dos veces en mi lado',
          'toca la red y vuelve',
        ],
        r: 'bota una vez en mi lado y otra en el del rival',
      },
      {
        p: 'Para el golpe de revés, la paleta empieza…',
        o: [
          'frente a mi ombligo, con el codo adelante',
          'detrás de mi espalda',
          'encima de la cabeza',
          'en el piso',
        ],
        r: 'frente a mi ombligo, con el codo adelante',
      },
      {
        p: 'La pelota que llega por el otro lado de mi mano de la paleta se golpea de…',
        o: ['derecha', 'revés', 'cabeza', 'saque'],
        r: 'revés',
      },
      {
        p: 'Un juego de tenis de mesa se gana con…',
        o: ['11 puntos y 2 de diferencia', '21 puntos', '5 puntos', '15 puntos y 1 de diferencia'],
        r: '11 puntos y 2 de diferencia',
      },
      {
        p: '¿Cada cuántos puntos cambia el saque?',
        o: ['Cada punto', 'Cada 2 puntos', 'Cada 5 puntos', 'Nunca'],
        r: 'Cada 2 puntos',
      },
      {
        p: 'Para esperar la pelota, me pongo…',
        o: [
          'con las piernas flexionadas y la paleta adelante',
          'sentado',
          'de espaldas a la mesa',
          'con la paleta en el bolsillo',
        ],
        r: 'con las piernas flexionadas y la paleta adelante',
      },
    ],
  },
  {
    id: 'gimnasia',
    nombre: 'Gimnasia: giros, formaciones, marcha y calentamiento',
    deporte: DEPORTE.gimnasia,
    fuertes: [
      DEPORTE.gimnasia,
      /giros/,
      /formacion/,
      /marcha/,
      /alineacion/,
      /calentamiento/,
      /ejercicio fisico/,
    ],
    preguntas: [
      {
        p: 'Un giro es…',
        o: [
          'dar una vuelta sobre mi propio eje',
          'correr en círculo por la cancha',
          'saltar hacia adelante',
          'sentarme',
        ],
        r: 'dar una vuelta sobre mi propio eje',
      },
      {
        p: 'Al terminar un giro de pie, para no tambalear…',
        o: ['cierro los ojos', 'miro un punto fijo', 'sigo girando', 'me agacho'],
        r: 'miro un punto fijo',
      },
      {
        p: 'En una formación gimnástica de equipo usamos sólo apoyos bajos para…',
        o: ['ir más rápido', 'que nadie se lastime', 'ganar puntos', 'no cansarnos'],
        r: 'que nadie se lastime',
      },
      {
        p: 'Mira el dibujo. El que hace de base está en rodillas y manos con la espalda…',
        o: [
          'recta, como una mesa',
          'curvada hacia arriba',
          'girada de lado',
          'apoyada en la pared',
        ],
        r: 'recta, como una mesa',
        d: 'gi5-formaciones/0',
      },
      {
        p: 'Para marchar…',
        o: [
          'cada uno va a su ritmo',
          'caminamos todos al mismo paso, con rodilla arriba y brazo contrario',
          'corremos lo más rápido posible',
          'caminamos de espaldas',
        ],
        r: 'caminamos todos al mismo paso, con rodilla arriba y brazo contrario',
      },
      {
        p: '¿Para qué sirve el calentamiento?',
        o: [
          'Para cansarme antes de la clase',
          'Para preparar el cuerpo y ayudar a evitar lesiones',
          'Para pasar el tiempo',
          'No sirve',
        ],
        r: 'Para preparar el cuerpo y ayudar a evitar lesiones',
      },
      {
        p: '¿Cuál es el orden de las etapas del calentamiento?',
        o: [
          'Específico, activación y movilidad',
          'Movilidad, activación y ejercicios específicos',
          'Activación, descanso y movilidad',
          'Sólo estirar',
        ],
        r: 'Movilidad, activación y ejercicios específicos',
      },
      {
        p: 'Mover cuello, hombros, cadera, rodillas y tobillos es la etapa de…',
        o: ['movilidad', 'activación', 'vuelta a la calma', 'competencia'],
        r: 'movilidad',
      },
    ],
  },
  {
    id: 'capacidades',
    nombre: 'Capacidades condicionales, flexibilidad y coordinación',
    fuertes: [/capacidades/, /condicionales/, /flexibilidad/, /coordinac/],
    no: [DEPORTE.voley, DEPORTE.basquet, DEPORTE.futbol],
    preguntas: [
      {
        p: '¿Cuáles son las capacidades condicionales?',
        o: [
          'Resistencia, velocidad, fuerza y flexibilidad',
          'Equilibrio, ritmo y orientación',
          'Leer, escribir y contar',
          'Saque, pase y remate',
        ],
        r: 'Resistencia, velocidad, fuerza y flexibilidad',
      },
      {
        p: 'Trotar 3 minutos sin parar trabaja la…',
        o: ['resistencia', 'flexibilidad', 'puntería', 'reacción'],
        r: 'resistencia',
      },
      {
        p: 'Las sentadillas trabajan la…',
        o: ['fuerza', 'flexibilidad', 'velocidad de reacción', 'coordinación con la música'],
        r: 'fuerza',
      },
      {
        p: '¿Cómo se estira bien para ganar flexibilidad?',
        o: [
          'Con rebotes fuertes',
          'Despacio, sin rebotes, quieto unos 15 segundos',
          'Hasta que duela mucho',
          'Muy rápido',
        ],
        r: 'Despacio, sin rebotes, quieto unos 15 segundos',
      },
      {
        p: 'Al estirar, ¿qué debo sentir?',
        o: ['Un dolor fuerte', 'Que tira suave, sin dolor', 'Nada nunca', 'Calambres'],
        r: 'Que tira suave, sin dolor',
      },
      {
        p: 'Mira el dibujo. Saltar la soga con distintos pasos trabaja la…',
        o: ['coordinación', 'flexibilidad', 'nutrición', 'respiración'],
        r: 'coordinación',
        d: 'ca5-flexibilidad/2',
      },
      {
        p: 'En un juego cooperativo…',
        o: [
          'gana uno solo',
          'nadie gana solo: el equipo llega junto',
          'se elimina al más lento',
          'no hay reglas',
        ],
        r: 'nadie gana solo: el equipo llega junto',
      },
    ],
  },
  {
    id: 'juegos-cooperativos',
    nombre: 'Juegos tradicionales y cooperativos: la pisada y el rescate',
    fuertes: [/pisada/, /rescate/, /juegos? cooperativ/, /juegos? tradicional/, /territorio/],
    preguntas: [
      {
        p: 'En la pisada, ¿cómo se gana?',
        o: ['Con la táctica, sin empujar', 'Empujando más fuerte', 'Gritando', 'Haciendo trampa'],
        r: 'Con la táctica, sin empujar',
      },
      {
        p: 'En el rescate de territorio, si atrapan a mi compañero…',
        o: [
          'lo dejo solo',
          'corro y le toco la mano para rescatarlo',
          'me rindo',
          'me voy a otro equipo',
        ],
        r: 'corro y le toco la mano para rescatarlo',
      },
      {
        p: 'El ayni en el juego quiere decir…',
        o: [
          'hoy te ayudo, mañana me ayudas',
          'cada uno juega solo',
          'el más fuerte manda',
          'ganar a cualquier precio',
        ],
        r: 'hoy te ayudo, mañana me ayudas',
      },
      {
        p: 'Antes de jugar, con mi equipo…',
        o: [
          'acordamos la táctica: quién ataca y quién defiende',
          'discutimos quién es el mejor',
          'no hablamos',
          'elegimos a quién dejar afuera',
        ],
        r: 'acordamos la táctica: quién ataca y quién defiende',
      },
      {
        p: 'Mira el dibujo. ¿Qué está haciendo?',
        o: ['Rescata a su compañero', 'Lo empuja', 'Le quita el balón', 'Lo saluda al final'],
        r: 'Rescata a su compañero',
        d: 'ju5-rescate/1',
      },
      {
        p: 'En un juego cooperativo, lo más importante es que…',
        o: ['nadie se quede atrás', 'gane el más rápido', 'termine pronto', 'haya un solo ganador'],
        r: 'nadie se quede atrás',
      },
    ],
  },
  {
    id: 'hidratacion',
    nombre: 'Salud: hidratación en actividades largas',
    fuertes: [/hidratacion/],
    preguntas: [
      {
        p: 'En una actividad larga, ¿cuándo tomo agua?',
        o: ['Sólo al final', 'Antes, durante y después', 'Sólo antes', 'Nunca'],
        r: 'Antes, durante y después',
      },
      {
        p: 'Mientras hago ejercicio, tomo el agua…',
        o: ['de un solo trago grande', 'en tragos pequeños', 'con azúcar', 'sólo si me desmayo'],
        r: 'en tragos pequeños',
      },
      {
        p: '¿Por qué es mejor el agua que el refresco?',
        o: [
          'Porque el refresco tiene mucha azúcar',
          'Porque el agua engorda',
          'Porque el refresco quita la sed mejor',
          'Da igual',
        ],
        r: 'Porque el refresco tiene mucha azúcar',
      },
      {
        p: 'En una actividad larga paro a tomar agua cada…',
        o: ['5 minutos', '2 horas', 'día', 'semana'],
        r: '5 minutos',
      },
      {
        p: 'En la altura perdemos agua…',
        o: ['menos que en el llano', 'más, porque el aire es seco', 'nada', 'sólo de noche'],
        r: 'más, porque el aire es seco',
      },
      {
        p: '¿Qué traigo a cada clase de Educación Física?',
        o: ['Mi botella de agua', 'Una gaseosa', 'Golosinas', 'Nada'],
        r: 'Mi botella de agua',
      },
    ],
  },
  {
    id: 'medidas-higiene',
    nombre: 'Salud: peso, talla e higiene en el deporte',
    fuertes: [/peso/, /talla/, /higiene/, /antropom/],
    preguntas: [
      {
        p: 'Mi talla de hoy la comparo con…',
        o: [
          'la de mi compañero',
          'la mía del año pasado',
          'la del profesor',
          'la de un jugador famoso',
        ],
        r: 'la mía del año pasado',
      },
      {
        p: 'Para medir la talla de mi pareja, marco…',
        o: [
          'justo encima de su cabeza, sin zapatos y contra la pared',
          'a la altura de sus hombros',
          'con zapatos puestos',
          'mientras salta',
        ],
        r: 'justo encima de su cabeza, sin zapatos y contra la pared',
      },
      {
        p: 'Para que no salgan hongos en los pies…',
        o: [
          'pies limpios y secos, y medias limpias',
          'uso las mismas medias toda la semana',
          'no me lavo los pies',
          'camino descalzo en el baño',
        ],
        r: 'pies limpios y secos, y medias limpias',
      },
      {
        p: 'Mis datos de peso…',
        o: [
          'los anoto sólo yo, en privado',
          'se publican en el curso',
          'los comparo con todos',
          'se dicen en voz alta',
        ],
        r: 'los anoto sólo yo, en privado',
      },
      {
        p: 'El peso se mide en…',
        o: ['kilogramos', 'metros', 'litros', 'grados'],
        r: 'kilogramos',
      },
      {
        p: 'La higiene en el deporte sirve para…',
        o: ['cuidar mi cuerpo y mi salud', 'correr más rápido', 'ganar puntos', 'nada'],
        r: 'cuidar mi cuerpo y mi salud',
      },
    ],
  },
  {
    id: 'respiracion-pulso',
    nombre: 'Salud: respiración para calmarse y pulso',
    fuertes: [/respiracion/, /pulso/, /calma/],
    preguntas: [
      {
        p: 'Cuando juego fuerte o estoy nervioso, el corazón…',
        o: ['late más lento', 'late más rápido', 'se detiene', 'no cambia'],
        r: 'late más rápido',
      },
      {
        p: 'En la respiración 4-4…',
        o: [
          'tomo aire contando hasta 4 y lo suelto contando hasta 4',
          'respiro 4 veces muy rápido',
          'aguanto el aire 4 minutos',
          'respiro por la boca 4 veces',
        ],
        r: 'tomo aire contando hasta 4 y lo suelto contando hasta 4',
      },
      {
        p: 'Si respiro despacio, mi pulso…',
        o: ['baja', 'sube', 'desaparece', 'se duplica'],
        r: 'baja',
      },
      {
        p: 'Mira el dibujo. ¿Qué está haciendo?',
        o: ['Se toma el pulso', 'Se rasca el cuello', 'Toma agua', 'Saluda'],
        r: 'Se toma el pulso',
        d: 'sa5-respiracion/0',
      },
      {
        p: 'Conté 20 latidos en 15 segundos. ¿Cuántas pulsaciones tengo por minuto?',
        o: ['35', '60', '80', '120'],
        r: '80',
      },
      {
        p: 'Antes de un tiro libre, respirar despacio me ayuda a…',
        o: ['tirar tranquilo', 'correr más', 'saltar más alto', 'gritar fuerte'],
        r: 'tirar tranquilo',
      },
    ],
  },
  {
    id: 'balance-energetico',
    nombre: 'Salud: la energía que como y la que gasto',
    fuertes: [/balance/, /energia/, /nutricion/, /alimenta/],
    preguntas: [
      {
        p: '¿Qué actividad gasta MÁS energía?',
        o: ['Caminar', 'Trotar', 'Correr rápido', 'Estar sentado'],
        r: 'Correr rápido',
      },
      {
        p: 'Cuanto más me muevo…',
        o: [
          'menos energía gasto',
          'más energía gasto y más rápido late mi corazón',
          'más lento late mi corazón',
          'no pasa nada',
        ],
        r: 'más energía gasto y más rápido late mi corazón',
      },
      {
        p: 'La energía de mi cuerpo viene de…',
        o: ['los alimentos', 'la ropa', 'el sol directamente', 'el agua fría'],
        r: 'los alimentos',
      },
      {
        p: '¿Cuál de estos alimentos de nuestra región «rinde» para el deporte?',
        o: ['La quinua', 'Las golosinas', 'La gaseosa', 'Las frituras de bolsa'],
        r: 'La quinua',
      },
      {
        p: 'Caminar gasta…',
        o: ['poca energía', 'más energía que correr', 'toda mi energía', 'ninguna energía'],
        r: 'poca energía',
      },
      {
        p: 'Mi pulso me avisa cuánto me esfuerzo: si sube mucho es porque…',
        o: ['estoy haciendo un esfuerzo grande', 'estoy dormido', 'estoy quieto', 'tengo frío'],
        r: 'estoy haciendo un esfuerzo grande',
      },
    ],
  },
]
