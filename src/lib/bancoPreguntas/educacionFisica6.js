/**
 * Banco de preguntas de Educación Física 6.° de Primaria, por tema. Cómo se
 * arma y de dónde sale: ver educacionFisicaComun.js.
 */
import { DEPORTE } from './educacionFisicaComun.js'

export const EDUCACION_FISICA_6 = [
  {
    id: 'voley-sistemas',
    nombre: 'Voleibol: sistemas de ataque, defensa y táctica',
    deporte: DEPORTE.voley,
    fuertes: [/sistemas?/, /ataque/, /ofensiv/, /defens/, /tactica/, /torneo/],
    debiles: [DEPORTE.voley],
    preguntas: [
      {
        p: 'En el ataque de vóley, ¿quién hace cada toque?',
        o: [
          'Uno recibe, otro coloca desde la zona 3 y otro remata desde la zona 2 o 4',
          'El mismo jugador hace los tres toques',
          'Todos rematan a la vez',
          'Sólo el capitán toca el balón',
        ],
        r: 'Uno recibe, otro coloca desde la zona 3 y otro remata desde la zona 2 o 4',
      },
      {
        p: 'Para recibir el saque, en el sistema que aprendimos el equipo se pone en forma de…',
        o: ['W', 'fila', 'columna', 'círculo'],
        r: 'W',
      },
      {
        p: 'Un sistema de juego es…',
        o: [
          'el plan de mi equipo: cómo recibimos, quién coloca, quién ataca y cómo defendemos',
          'el uniforme del equipo',
          'el puntaje final',
          'la lista de faltas',
        ],
        r: 'el plan de mi equipo: cómo recibimos, quién coloca, quién ataca y cómo defendemos',
      },
      {
        p: 'Para defender un ataque fuerte, me pongo…',
        o: ['bajo, con las piernas bien dobladas', 'de pie y derecho', 'sentado', 'de espaldas'],
        r: 'bajo, con las piernas bien dobladas',
      },
      {
        p: 'Para adivinar a dónde irá el remate, miro…',
        o: ['el brazo del atacante', 'al público', 'la red', 'mis zapatos'],
        r: 'el brazo del atacante',
      },
      {
        p: 'Cuando un compañero ataca, los demás…',
        o: [
          'se acercan a cubrirlo por si el balón vuelve',
          'se sientan',
          'salen de la cancha',
          'miran sin moverse',
        ],
        r: 'se acercan a cubrirlo por si el balón vuelve',
      },
      {
        p: 'El tiempo muerto sirve para…',
        o: [
          'juntarnos, ver qué falla y cambiar la táctica',
          'descansar sin hablar',
          'cambiar de uniforme',
          'discutir con el árbitro',
        ],
        r: 'juntarnos, ver qué falla y cambiar la táctica',
      },
      {
        p: 'Mira el dibujo. Antes de saltar a rematar…',
        o: [
          'corro 3 pasos hacia la red y freno con los dos pies',
          'me quedo quieto en la zona 1',
          'me siento',
          'agarro el balón',
        ],
        r: 'corro 3 pasos hacia la red y freno con los dos pies',
        d: 'vo6-ataque/0',
      },
    ],
  },
  {
    id: 'voley-bloqueo-remate',
    nombre: 'Voleibol: bloqueo, remate y organización del campeonato',
    deporte: DEPORTE.voley,
    fuertes: [/bloqueo/, /remate/, /campeonato/, /organizacion/, /fixture/],
    debiles: [DEPORTE.voley],
    preguntas: [
      {
        p: 'Mira el dibujo. ¿Qué gesto está haciendo junto a la red?',
        o: ['El bloqueo', 'El saque bajo', 'La recepción', 'El voleo'],
        r: 'El bloqueo',
        d: 'vo6-bloqueo/1',
      },
      {
        p: 'El bloqueo sirve para…',
        o: [
          'frenar el remate del rival junto a la red',
          'sacar desde la zona 1',
          'recibir el saque',
          'colocar el balón',
        ],
        r: 'frenar el remate del rival junto a la red',
      },
      {
        p: 'Al bloquear, ¿se puede tocar la red?',
        o: ['Sí, siempre', 'No: tocar la red es falta', 'Sólo con la cabeza', 'Sólo el capitán'],
        r: 'No: tocar la red es falta',
      },
      {
        p: 'Mira el dibujo. ¿Qué gesto está haciendo?',
        o: ['El remate', 'El bloqueo', 'El saque bajo', 'La recepción'],
        r: 'El remate',
        d: 'vo6-remate/2',
      },
      {
        p: 'En el remate golpeo el balón…',
        o: [
          'con la mano abierta y firme, hacia una zona libre del rival',
          'con el puño, hacia arriba',
          'con los dos antebrazos',
          'con la cabeza',
        ],
        r: 'con la mano abierta y firme, hacia una zona libre del rival',
      },
      {
        p: 'Al organizar un campeonato, los equipos deben ser…',
        o: [
          'parejos: mezclando a los que juegan más y a los que juegan menos',
          'los mejores juntos en un equipo',
          'sólo de amigos',
          'elegidos por sorteo sin mirar nada',
        ],
        r: 'parejos: mezclando a los que juegan más y a los que juegan menos',
      },
      {
        p: 'El fixture es…',
        o: [
          'la tabla de quién juega contra quién',
          'una falta',
          'un tipo de saque',
          'el premio final',
        ],
        r: 'la tabla de quién juega contra quién',
      },
      {
        p: 'En un campeonato «todos contra todos»…',
        o: [
          'cada equipo juega contra todos los demás',
          'pierde uno y se va',
          'sólo juegan los dos mejores',
          'todos juegan en un solo partido',
        ],
        r: 'cada equipo juega contra todos los demás',
      },
      {
        p: 'Si hago un buen remate, celebro…',
        o: ['sin burlarme del rival', 'burlándome del rival', 'tirando el balón', 'insultando'],
        r: 'sin burlarme del rival',
      },
    ],
  },
  {
    id: 'basquet-sistemas-defensa',
    nombre: 'Baloncesto: sistemas de ataque, defensa individual y zona',
    deporte: DEPORTE.basquet,
    fuertes: [/sistemas?/, /ofensiv/, /defens/, /tactica/, /individual/, /zona/, /campeonato/],
    debiles: [DEPORTE.basquet],
    preguntas: [
      {
        p: 'En la defensa INDIVIDUAL…',
        o: [
          'cada uno marca a un rival',
          'cada uno cuida un espacio de la cancha',
          'nadie defiende',
          'todos marcan al que tiene el balón',
        ],
        r: 'cada uno marca a un rival',
      },
      {
        p: 'En la defensa en ZONA…',
        o: [
          'cada uno cuida un espacio y marca a quien entre en él',
          'cada uno sigue a un rival por toda la cancha',
          'se defiende sólo cerca del medio campo',
          'el arquero defiende la zona',
        ],
        r: 'cada uno cuida un espacio y marca a quien entre en él',
      },
      {
        p: 'Al marcar a mi rival, me pongo…',
        o: ['entre él y el aro', 'detrás de él', 'lejos de él', 'en la línea de fondo'],
        r: 'entre él y el aro',
      },
      {
        p: 'Para no dejar a nadie libre, en defensa digo…',
        o: ['«tengo», «cambio» o «ayuda»', 'nada, en silencio', '«gol»', '«fuera»'],
        r: '«tengo», «cambio» o «ayuda»',
      },
      {
        p: 'En un sistema de ataque, abrir la cancha es…',
        o: [
          'que cada uno ocupe su lugar, en los lados y arriba, sin amontonarnos',
          'que todos vayamos juntos al aro',
          'salir de la cancha',
          'abrir la puerta del coliseo',
        ],
        r: 'que cada uno ocupe su lugar, en los lados y arriba, sin amontonarnos',
      },
      {
        p: 'Para mover rápido el balón en el ataque…',
        o: [
          'paso sin quedarme botando',
          'boto mucho rato en el lugar',
          'lo guardo hasta que me quiten',
          'lanzo de lejos siempre',
        ],
        r: 'paso sin quedarme botando',
      },
      {
        p: 'Cuando perdemos el balón…',
        o: [
          'vuelvo corriendo a defender, sin quejarme',
          'me quedo reclamando',
          'me siento',
          'culpo a un compañero',
        ],
        r: 'vuelvo corriendo a defender, sin quejarme',
      },
      {
        p: 'En un campeonato, ¿qué roles hay además de los jugadores?',
        o: [
          'Árbitro, anotador y cronometrista',
          'Sólo el entrenador',
          'Ninguno',
          'Sólo el público',
        ],
        r: 'Árbitro, anotador y cronometrista',
      },
    ],
  },
  {
    id: 'basquet-contraataque-pantalla',
    nombre: 'Baloncesto: contraataque, pantalla y tiro de media distancia',
    deporte: DEPORTE.basquet,
    fuertes: [/contraataque/, /pantalla/, /cortina/, /media distancia/, /festival/, /3 contra 3/],
    debiles: [DEPORTE.basquet],
    preguntas: [
      {
        p: 'El contraataque es…',
        o: [
          'correr rápido hacia la canasta apenas recuperamos el balón',
          'defender en zona',
          'un tiro libre',
          'esperar a que el rival se acomode',
        ],
        r: 'correr rápido hacia la canasta apenas recuperamos el balón',
      },
      {
        p: 'En el contraataque, ¿cómo corremos?',
        o: [
          'Dos por los lados y uno por el centro con el balón',
          'Todos por el centro',
          'Todos caminando',
          'Uno solo, los demás esperan',
        ],
        r: 'Dos por los lados y uno por el centro con el balón',
      },
      {
        p: 'La pantalla (o cortina) es…',
        o: [
          'pararme quieto al costado del defensor de mi compañero para dejarlo libre',
          'empujar al defensor',
          'tapar la canasta con las manos',
          'correr detrás del balón',
        ],
        r: 'pararme quieto al costado del defensor de mi compañero para dejarlo libre',
      },
      {
        p: 'Mira el dibujo. Al hacer la pantalla, ¿puedo moverme para chocar al defensor?',
        o: [
          'No: me quedo quieto y sin empujar',
          'Sí, para que caiga',
          'Sí, con los codos',
          'Sólo si el árbitro no mira',
        ],
        r: 'No: me quedo quieto y sin empujar',
        d: 'bk6-pantalla/0',
      },
      {
        p: 'Para el tiro de media distancia, al recibir paro…',
        o: ['en 1 tiempo, con los dos pies a la vez', 'en un pie', 'corriendo', 'sentado'],
        r: 'en 1 tiempo, con los dos pies a la vez',
      },
      {
        p: 'El tiro de media distancia se lanza desde…',
        o: [
          'más lejos del aro: la zona de tiro libre o los costados',
          'debajo del aro',
          'el medio campo',
          'fuera de la cancha',
        ],
        r: 'más lejos del aro: la zona de tiro libre o los costados',
      },
      {
        p: 'Mira el dibujo. Para lanzar, ¿dónde va el codo?',
        o: [
          'Debajo del balón',
          'Abierto hacia afuera',
          'Pegado a la cadera',
          'Detrás de la espalda',
        ],
        r: 'Debajo del balón',
        d: 'bk6-mediadistancia/1',
      },
      {
        p: 'En el contraataque, el primer pase después del rebote debe ser…',
        o: ['rápido, enseguida', 'lento, después de botar mucho', 'hacia atrás', 'al árbitro'],
        r: 'rápido, enseguida',
      },
    ],
  },
  {
    id: 'futbol-tactica',
    nombre: 'Fútbol: cabeceo táctico, remate, golpeo con efecto y sistemas',
    deporte: DEPORTE.futbol,
    fuertes: [DEPORTE.futbol, /cabeceo/, /remate/, /golpeo/, /efecto/, /sistemas de juego/],
    preguntas: [
      {
        p: 'Para ATACAR con un cabezazo, mando el balón…',
        o: ['abajo, hacia el arco', 'alto y lejos', 'hacia atrás', 'fuera de la cancha'],
        r: 'abajo, hacia el arco',
      },
      {
        p: 'Para DEFENDER con un cabezazo, mando el balón…',
        o: ['alto y lejos', 'abajo, a mi propio arco', 'al portero rival', 'despacio, a mis pies'],
        r: 'alto y lejos',
      },
      {
        p: 'Para dirigir el cabezazo hacia un lado…',
        o: ['giro el cuello hacia ese lado', 'cierro los ojos', 'uso la nuca', 'salto de espaldas'],
        r: 'giro el cuello hacia ese lado',
      },
      {
        p: 'En un remate con potencia, el tobillo está…',
        o: ['firme', 'suelto', 'doblado hacia adentro', 'levantado del piso'],
        r: 'firme',
      },
      {
        p: 'Mira el dibujo. ¿Con qué parte del pie golpea el balón para un remate fuerte?',
        o: ['Con el empeine (los cordones)', 'Con la suela', 'Con el talón', 'Con la rodilla'],
        r: 'Con el empeine (los cordones)',
        d: 'fu6-remate/1',
      },
      {
        p: 'Para que el balón haga una curva…',
        o: [
          'lo «envuelvo» golpeándolo con el borde interno por un costado',
          'le pego con la punta en el centro',
          'lo piso',
          'le pego con el talón',
        ],
        r: 'lo «envuelvo» golpeándolo con el borde interno por un costado',
      },
      {
        p: 'En el sistema 2-1-1 de fútbol de salón, ¿cuántos van atrás?',
        o: ['1', '2', '3', 'Ninguno'],
        r: '2',
      },
      {
        p: 'Si perdemos el balón, en el sistema…',
        o: [
          'vuelvo rápido y cierro el centro',
          'me quedo adelante esperando',
          'pido cambio',
          'reclamo al árbitro',
        ],
        r: 'vuelvo rápido y cierro el centro',
      },
    ],
  },
  {
    id: 'atletismo',
    nombre: 'Atletismo: estrategia de carrera, saltos y obstáculos',
    deporte: DEPORTE.atletismo,
    fuertes: [
      DEPORTE.atletismo,
      /resistencia/,
      /estrategia de carrera/,
      /saltos/,
      /obstaculo/,
      /circuito/,
    ],
    no: [/capacidades/, /evaluacion fisica/],
    preguntas: [
      {
        p: 'En una carrera larga, ¿cómo salgo?',
        o: [
          'Tranquilo, a un ritmo que puedo mantener',
          'A toda velocidad',
          'Caminando de espaldas',
          'Saltando',
        ],
        r: 'Tranquilo, a un ritmo que puedo mantener',
      },
      {
        p: '¿Cuándo hago el sprint (acelero con todo)?',
        o: ['Al final, en el último tramo', 'Al principio', 'En la mitad y después paro', 'Nunca'],
        r: 'Al final, en el último tramo',
      },
      {
        p: 'Correr cada vuelta en el mismo tiempo es correr…',
        o: ['a ritmo parejo', 'a saltos', 'sin estrategia', 'en zigzag'],
        r: 'a ritmo parejo',
      },
      {
        p: '¿Cuáles son las cuatro fases de un salto?',
        o: [
          'Carrera, batida, vuelo y caída',
          'Saque, pase, remate y punto',
          'Calentamiento, juego, descanso y ducha',
          'Bote, paso, salto y canasta',
        ],
        r: 'Carrera, batida, vuelo y caída',
      },
      {
        p: 'Mira el dibujo. En el vuelo del salto…',
        o: [
          'subo las rodillas y llevo los brazos adelante',
          'me quedo derecho con los brazos pegados',
          'miro hacia atrás',
          'cierro los ojos',
        ],
        r: 'subo las rodillas y llevo los brazos adelante',
        d: 'at6-saltos/1',
      },
      {
        p: 'Al caer en el salto, el cuerpo…',
        o: [
          'va hacia adelante, no vuelve atrás',
          'cae hacia atrás',
          'cae de costado',
          'da una vuelta',
        ],
        r: 'va hacia adelante, no vuelve atrás',
      },
      {
        p: 'Al pasar un obstáculo, la pierna de ataque va…',
        o: [
          'estirada adelante',
          'doblada de lado',
          'atrás, sin moverse',
          'en el aire, hacia arriba y atrás',
        ],
        r: 'estirada adelante',
      },
      {
        p: 'La pierna de arrastre pasa el obstáculo…',
        o: ['doblada, de lado', 'estirada adelante', 'por debajo', 'tocando la valla'],
        r: 'doblada, de lado',
      },
      {
        p: '¿Cuáles son las tres pruebas del atletismo del circuito?',
        o: [
          'Carrera, salto y lanzamiento',
          'Saque, pase y remate',
          'Natación, ciclismo y carrera',
          'Giro, rodamiento y equilibrio',
        ],
        r: 'Carrera, salto y lanzamiento',
      },
    ],
  },
  {
    id: 'ajedrez',
    nombre: 'Ajedrez: mate con rey y torre, y notación algebraica',
    deporte: DEPORTE.ajedrez,
    fuertes: [DEPORTE.ajedrez, /notacion/, /jaque/, /mate/, /enroque/],
    preguntas: [
      {
        p: 'Mira el dibujo. ¿Cómo se llama la casilla marcada?',
        o: ['e4', '4e', 'd4', 'e5'],
        r: 'e4',
        d: { tablero: { n: 5, desde: 'a1', marcas: ['e4'] } },
      },
      {
        p: 'En la notación, las columnas se nombran con…',
        o: ['letras de la a a la h', 'números del 1 al 8', 'colores', 'nombres de piezas'],
        r: 'letras de la a a la h',
      },
      {
        p: '¿Qué letra lleva el caballo en la notación?',
        o: ['C', 'A', 'K', 'R'],
        r: 'C',
      },
      {
        p: '¿Qué letra lleva el alfil?',
        o: ['A', 'T', 'C', 'D'],
        r: 'A',
      },
      {
        p: 'En la notación, ¿qué significa la «x»?',
        o: ['Captura', 'Jaque', 'Mate', 'Enroque'],
        r: 'Captura',
      },
      {
        p: 'El signo «+» después de una jugada significa…',
        o: ['jaque', 'mate', 'captura', 'error'],
        r: 'jaque',
      },
      {
        p: 'El signo «#» significa…',
        o: ['jaque mate', 'enroque', 'captura', 'tablas'],
        r: 'jaque mate',
      },
      {
        p: 'El peón, en la notación…',
        o: ['no lleva letra: sólo la casilla', 'lleva la P', 'lleva la letra R', 'no se anota'],
        r: 'no lleva letra: sólo la casilla',
      },
      {
        p: 'Mira el dibujo. Mi torre cierra una fila. ¿Qué logra?',
        o: ['El rey negro no puede cruzar esa fila', 'Captura al rey', 'Hace enroque', 'Nada'],
        r: 'El rey negro no puede cruzar esa fila',
        d: 'aj6-mate/0',
      },
      {
        p: 'Para dar mate con rey y torre, llevamos al rey rival…',
        o: ['al borde del tablero', 'al centro', 'junto a mi rey, al lado', 'a una casilla blanca'],
        r: 'al borde del tablero',
      },
    ],
  },
  {
    id: 'tenis-mesa',
    nombre: 'Tenis de mesa: reglamento, efectos y desplazamiento',
    deporte: DEPORTE.tenis,
    fuertes: [DEPORTE.tenis, /reglamento/, /efecto/, /liftado/, /cortado/],
    preguntas: [
      {
        p: 'Si el juego va 10 a 10, ¿cuándo termina?',
        o: [
          'Cuando alguien saca 2 puntos de ventaja',
          'Con el siguiente punto',
          'Queda empate',
          'Al llegar a 15',
        ],
        r: 'Cuando alguien saca 2 puntos de ventaja',
      },
      {
        p: 'Un partido al mejor de 3 juegos lo gana quien…',
        o: ['gana 2 juegos', 'gana 3 juegos', 'gana 1 juego', 'hace más puntos en total'],
        r: 'gana 2 juegos',
      },
      {
        p: 'Si en el saque la pelota toca la red y entra en el campo del rival…',
        o: [
          'se repite: es un «let»',
          'es punto para el que saca',
          'es punto para el rival',
          'se acaba el juego',
        ],
        r: 'se repite: es un «let»',
      },
      {
        p: 'En el efecto liftado, la paleta…',
        o: [
          'sube rozando la pelota y gira hacia adelante',
          'baja rozando la pelota',
          'golpea plano sin rozar',
          'no toca la pelota',
        ],
        r: 'sube rozando la pelota y gira hacia adelante',
      },
      {
        p: 'Una pelota cortada, al botar…',
        o: ['se frena', 'corre hacia mí', 'sube muy alto', 'sale de la mesa'],
        r: 'se frena',
      },
      {
        p: 'Para llegar a la pelota me muevo con…',
        o: [
          'pasos laterales cortos, sin cruzar los pies',
          'saltos grandes',
          'pasos cruzados',
          'no me muevo',
        ],
        r: 'pasos laterales cortos, sin cruzar los pies',
      },
      {
        p: 'Después de cada golpe…',
        o: [
          'vuelvo al centro de mi lado',
          'me quedo en la esquina',
          'me siento',
          'me alejo de la mesa',
        ],
        r: 'vuelvo al centro de mi lado',
      },
      {
        p: 'Mira el dibujo. La paleta va de arriba hacia abajo rozando la pelota. ¿Qué efecto es?',
        o: ['Cortado', 'Liftado', 'Sin efecto', 'Servicio'],
        r: 'Cortado',
        d: 'tm6-efectos/1',
      },
    ],
  },
  {
    id: 'gimnasia',
    nombre: 'Gimnasia: rodamientos, colchoneta, rítmica y rutina',
    deporte: DEPORTE.gimnasia,
    fuertes: [
      DEPORTE.gimnasia,
      /rodamiento/,
      /colchoneta/,
      /ritmica/,
      /rutina/,
      /procesos formativos/,
    ],
    preguntas: [
      {
        p: 'Al hacer un rodamiento, el mentón va…',
        o: [
          'al pecho, para cuidar el cuello',
          'hacia arriba',
          'de lado',
          'apoyado en la colchoneta',
        ],
        r: 'al pecho, para cuidar el cuello',
      },
      {
        p: 'Mira el dibujo. Para rodar, ¿qué apoyo en la colchoneta?',
        o: ['La espalda redonda, nunca la cabeza', 'La cabeza primero', 'Los codos', 'La frente'],
        r: 'La espalda redonda, nunca la cabeza',
        d: 'gi6-rodamientos/1',
      },
      {
        p: 'Los rodamientos se hacen…',
        o: ['sólo en colchoneta', 'en el cemento', 'en las gradas', 'en cualquier lugar'],
        r: 'sólo en colchoneta',
      },
      {
        p: 'En el rodamiento en C…',
        o: [
          'me hago bolita: rodillas y mentón al pecho',
          'abro las piernas estiradas',
          'ruedo de lado como tronco',
          'salto antes de rodar',
        ],
        r: 'me hago bolita: rodillas y mentón al pecho',
      },
      {
        p: 'En el rodamiento en V…',
        o: [
          'las piernas van abiertas y estiradas',
          'las rodillas van al pecho',
          'no uso las manos',
          'ruedo hacia atrás sin mirar',
        ],
        r: 'las piernas van abiertas y estiradas',
      },
      {
        p: 'La gimnasia rítmica une…',
        o: [
          'los movimientos del cuerpo con la música',
          'el balón con el arco',
          'la carrera con el salto largo',
          'el ajedrez con la danza',
        ],
        r: 'los movimientos del cuerpo con la música',
      },
      {
        p: 'Una rutina es…',
        o: [
          'una serie de elementos unidos sin parar',
          'un solo salto',
          'el descanso entre clases',
          'una carrera de velocidad',
        ],
        r: 'una serie de elementos unidos sin parar',
      },
      {
        p: 'Mira el dibujo. Rueda hecho bolita, con las rodillas y el mentón al pecho. ¿Qué rodamiento es?',
        o: ['Rodamiento en V', 'Rodamiento en C', 'Giro de pie', 'Rueda como tronco'],
        r: 'Rodamiento en C',
        d: 'gi6-colchoneta/1',
      },
    ],
  },
  {
    id: 'capacidades',
    nombre: 'Capacidades: equilibrio, percepción del cuerpo y evaluación física',
    fuertes: [
      /equilibrio/,
      /propiocep/,
      /percepcion/,
      /evaluacion fisica/,
      /capacidades/,
      /pre-?deportivas/,
    ],
    no: [DEPORTE.voley, DEPORTE.basquet, DEPORTE.futbol],
    preguntas: [
      {
        p: 'El equilibrio ESTÁTICO es…',
        o: [
          'quedarme quieto sin caer',
          'no caerme mientras me muevo',
          'correr rápido',
          'saltar alto',
        ],
        r: 'quedarme quieto sin caer',
      },
      {
        p: 'Cruzar un banco bajo sin caerme es equilibrio…',
        o: ['dinámico', 'estático', 'de fuerza', 'de reacción'],
        r: 'dinámico',
      },
      {
        p: 'Mira el dibujo. ¿Qué tipo de equilibrio es?',
        o: [
          'Estático: quieto en un pie',
          'Dinámico: caminando',
          'No es equilibrio',
          'Equilibrio con balón',
        ],
        r: 'Estático: quieto en un pie',
        d: 'ca6-equilibrio/0',
      },
      {
        p: 'Con los ojos cerrados igual sé dónde están mis pies porque…',
        o: [
          'mis pies, mis tobillos y mi oído me avisan',
          'adivino',
          'me lo dice un compañero',
          'no se puede saber',
        ],
        r: 'mis pies, mis tobillos y mi oído me avisan',
      },
      {
        p: 'Mantener el equilibrio sobre algo blando, como una colchoneta, es…',
        o: ['más difícil', 'más fácil', 'igual', 'imposible'],
        r: 'más difícil',
      },
      {
        p: 'En la evaluación física, ¿con quién me comparo?',
        o: [
          'Conmigo mismo: trato de superar mi propia marca',
          'Con el más rápido del curso',
          'Con un deportista famoso',
          'Con mis hermanos',
        ],
        r: 'Conmigo mismo: trato de superar mi propia marca',
      },
      {
        p: 'Sentado, llevar las manos hacia los pies y medir con la regla evalúa la…',
        o: ['flexibilidad', 'velocidad', 'resistencia', 'puntería'],
        r: 'flexibilidad',
      },
      {
        p: 'Para mantener el equilibrio me ayuda tener el abdomen…',
        o: ['firme', 'suelto', 'lleno de comida', 'inclinado atrás'],
        r: 'firme',
      },
    ],
  },
  {
    id: 'alimentacion',
    nombre: 'Salud: alimentación, peso, talla e higiene',
    fuertes: [/alimentacion/, /peso/, /talla/, /higiene/, /antropom/],
    preguntas: [
      {
        p: 'Un buen desayuno para el deporte tiene…',
        o: [
          'algo que dé energía, algo para crecer, algo que proteja y un líquido',
          'sólo un refresco',
          'sólo dulces',
          'nada: es mejor jugar sin comer',
        ],
        r: 'algo que dé energía, algo para crecer, algo que proteja y un líquido',
      },
      {
        p: '¿Cuál de estos desayunos es más completo?',
        o: [
          'Api con pan, huevo y una fruta',
          'Una gaseosa y galletas',
          'Sólo café',
          'Un paquete de papas fritas',
        ],
        r: 'Api con pan, huevo y una fruta',
      },
      {
        p: 'La talla la medimos en parejas; el peso…',
        o: ['en privado con mi profe', 'frente a todo el curso', 'en la pizarra', 'no se mide'],
        r: 'en privado con mi profe',
      },
      {
        p: 'Al terminar el circuito, en la estación de higiene me lavo…',
        o: ['manos y cara, y me cambio la polera', 'sólo los zapatos', 'nada', 'el balón'],
        r: 'manos y cara, y me cambio la polera',
      },
      {
        p: 'Respetar todo cuerpo quiere decir…',
        o: [
          'no burlarme del peso o la talla de nadie',
          'que todos deben pesar lo mismo',
          'comparar a todos',
          'elegir sólo a los altos',
        ],
        r: 'no burlarme del peso o la talla de nadie',
      },
      {
        p: '¿Qué alimento de casa da energía?',
        o: ['El mote de maíz', 'El agua', 'La sal', 'El té sin nada'],
        r: 'El mote de maíz',
      },
    ],
  },
  {
    id: 'termorregulacion',
    nombre: 'Salud: hidratación y temperatura del cuerpo',
    fuertes: [/termorregul/, /hidratacion/, /temperatura/],
    preguntas: [
      {
        p: 'Cuando corro, mi cuerpo…',
        o: ['se calienta', 'se enfría', 'no cambia', 'se congela'],
        r: 'se calienta',
      },
      {
        p: '¿Qué enfría mi cuerpo cuando hago ejercicio?',
        o: ['El sudor, al secarse en la piel', 'La polera', 'Correr más', 'Cerrar los ojos'],
        r: 'El sudor, al secarse en la piel',
      },
      {
        p: 'Sin agua…',
        o: [
          'no hay sudor y el cuerpo se calienta más',
          'sudo más',
          'me enfrío mejor',
          'no pasa nada',
        ],
        r: 'no hay sudor y el cuerpo se calienta más',
      },
      {
        p: 'Con el sol fuerte de la altura, en la clase…',
        o: [
          'uso gorra y tomo agua',
          'me quito la gorra',
          'no tomo agua',
          'corro al mediodía sin parar',
        ],
        r: 'uso gorra y tomo agua',
      },
      {
        p: 'Mira el dibujo. Después de mucho esfuerzo, para recuperarme…',
        o: [
          'repongo el agua y descanso a la sombra',
          'sigo corriendo al sol',
          'me pongo una chompa gruesa',
          'tomo refresco y sigo',
        ],
        r: 'repongo el agua y descanso a la sombra',
        d: 'sa6-termo/2',
      },
      {
        p: 'Si veo a un compañero muy acalorado y mareado…',
        o: [
          'aviso al profe, lo llevo a la sombra y le doy agua',
          'me río',
          'lo hago correr más',
          'no hago nada',
        ],
        r: 'aviso al profe, lo llevo a la sombra y le doy agua',
      },
    ],
  },
  {
    id: 'respiracion',
    nombre: 'Salud: la respiración en el esfuerzo',
    fuertes: [/respiracion/, /fisiolog/],
    preguntas: [
      {
        p: '¿Cuál es el camino del oxígeno en mi cuerpo?',
        o: [
          'Nariz, pulmones, sangre y músculos',
          'Boca, estómago y piernas',
          'Músculos, sangre y nariz',
          'Pulmones, nariz y huesos',
        ],
        r: 'Nariz, pulmones, sangre y músculos',
      },
      {
        p: 'Al correr, respiro más rápido porque…',
        o: [
          'mis músculos piden más oxígeno',
          'tengo hambre',
          'me aburro',
          'mis pulmones se achican',
        ],
        r: 'mis músculos piden más oxígeno',
      },
      {
        p: 'Después de correr 3 minutos, el pulso y las respiraciones…',
        o: ['suben', 'bajan', 'no cambian', 'se detienen'],
        r: 'suben',
      },
      {
        p: 'Para recuperarme después del esfuerzo, respiro…',
        o: [
          'con la barriga, despacio',
          'muy rápido por la boca',
          'aguantando el aire',
          'sin moverme nada',
        ],
        r: 'con la barriga, despacio',
      },
      {
        p: 'Mira el dibujo. Para contar mis respiraciones en reposo me quedo…',
        o: ['quieto, contando un minuto', 'corriendo', 'saltando', 'hablando'],
        r: 'quieto, contando un minuto',
        d: 'sa6-respiracion/0',
      },
      {
        p: '¿Qué órgano lleva el oxígeno de los pulmones a los músculos, bombeando la sangre?',
        o: ['El corazón', 'El estómago', 'El hígado', 'Los riñones'],
        r: 'El corazón',
      },
    ],
  },
  {
    id: 'metabolismo',
    nombre: 'Salud: metabolismo y energía para el deporte',
    fuertes: [/metabolismo/, /energia/, /nutricion/],
    preguntas: [
      {
        p: 'El metabolismo es…',
        o: [
          'cómo mi cuerpo transforma los alimentos en energía',
          'un deporte',
          'una parte del pie',
          'el tiempo que duermo',
        ],
        r: 'cómo mi cuerpo transforma los alimentos en energía',
      },
      {
        p: 'Correr 20 metros a toda velocidad es un esfuerzo…',
        o: ['corto e intenso', 'largo y suave', 'sin gasto de energía', 'de descanso'],
        r: 'corto e intenso',
      },
      {
        p: 'Trotar 8 minutos tranquilo es un esfuerzo…',
        o: ['largo y suave', 'corto e intenso', 'imposible', 'de fuerza máxima'],
        r: 'largo y suave',
      },
      {
        p: 'En un esfuerzo corto e intenso…',
        o: ['me canso rápido', 'puedo seguir horas', 'no gasto energía', 'me da frío'],
        r: 'me canso rápido',
      },
      {
        p: 'En un esfuerzo largo y suave, la energía se gasta…',
        o: ['poco a poco', 'toda de golpe', 'nada', 'sólo al final'],
        r: 'poco a poco',
      },
      {
        p: 'Para rendir en el deporte…',
        o: [
          'como bien y a mis horas',
          'dejo de comer',
          'como sólo golosinas',
          'tomo sólo refresco',
        ],
        r: 'como bien y a mis horas',
      },
    ],
  },
]
