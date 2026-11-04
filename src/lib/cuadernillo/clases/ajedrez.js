/**
 * La página ilustrada de cada clase de ajedrez (ver ../paginaClase.js). Una
 * entrada por guía, con el mismo id de guiasClase/ajedrez.js.
 *
 * Cada posición dibujada se comprobó con un motor de reglas (chess.js,
 * 13-10-2026), poniendo los reyes que quedan fuera del recorte: el jaque es
 * jaque, el mate es mate, el enroque es legal y el ataque doble ataca a dos.
 * Las posiciones NO repiten las de la página de ejercicios de la guía, para
 * no darle al estudiante la respuesta de su tarea.
 */

/** Darse la mano: el saludo del ajedrez, antes y después de cada partida. */
export const poses = {
  ajDarMano: { t: 4, bA: [-8, 6], bD: [62, 22], pA: [-4, 0], pD: [6, 0] },
}

// Saludar al empezar y darse la mano al terminar: las dos personas se miran.
const saludo = {
  personas: [
    { pose: 'saludar', x: 0.3 },
    { pose: 'saludar', x: 0.7, espejo: true, pelo: 'largo' },
  ],
}
const manos = {
  personas: [
    { pose: 'ajDarMano', x: 0.33 },
    { pose: 'ajDarMano', x: 0.67, espejo: true, pelo: 'largo' },
  ],
}

const blanca = (t, c) => ({ t, c })
const negra = (t, c) => ({ t, c, negra: true })

export default {
  'aj4-piezas': {
    concepto:
      'El tablero tiene 64 casillas, en filas, columnas y diagonales. Cada pieza se mueve a su modo y vale puntos: así sé si me conviene un cambio.',
    claves: ['blanca a mi derecha', 'torre recto', 'alfil en diagonal', 'peón 1, dama 9'],
    pasos: [
      {
        titulo: 'La torre va recto',
        texto: 'Por filas y columnas, las casillas que quiera, sin saltar a nadie.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'a1',
            piezas: [blanca('torre', 'c3')],
            flechas: [['c3', 'c5'], ['c3', 'c1'], ['c3', 'a3'], ['c3', 'e3']],
          },
        },
      },
      {
        titulo: 'El alfil va en diagonal',
        texto: 'Siempre en diagonal y siempre en casillas del mismo color.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'a1',
            piezas: [blanca('alfil', 'c3')],
            flechas: [['c3', 'e5'], ['c3', 'a5'], ['c3', 'a1'], ['c3', 'e1']],
          },
        },
      },
      {
        titulo: 'Cuento antes de cambiar',
        texto: 'Mi caballo vale 3 y la torre 5. Si la capturo, gano en el cambio.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'b2',
            piezas: [blanca('caballo', 'c3'), negra('torre', 'd5')],
            flechas: [['c3', 'd5']],
          },
        },
      },
    ],
    cancha: [
      'Me muevo como la pieza que nombra mi profe.',
      'Busco filas, columnas y diagonales en el tablero mural.',
      'Aprendo cuánto vale cada pieza.',
      'Decido si un cambio es bueno o malo.',
      'Juego en pareja sólo con peones y una torre.',
    ],
    juego: '«Ajedrez viviente»: somos peones en la cancha; gana el equipo que llega primero al final del tablero.',
    casa: {
      texto:
        'Dibuja un tablero de 8 × 8 en una hoja. Con tapitas como piezas, enseña a alguien de tu familia cómo se mueven la torre y el alfil.',
      pregunta: '¿Cuánto vale la torre? ¿Y la dama?',
    },
    registro: {
      ser: 'Respeté el turno de mi rival.',
      saber: 'Sé cuánto vale cada pieza.',
      hacer: 'Muevo bien cada pieza.',
    },
  },

  'aj4-extraordinarias': {
    concepto:
      'Hay tres jugadas especiales: el enroque, que protege al rey; la coronación, cuando el peón llega al final; y la captura al paso.',
    claves: ['rey dos casillas', 'la torre salta al lado', 'el peón se corona', 'al paso: enseguida'],
    pasos: [
      {
        titulo: 'Hago el enroque',
        texto: 'El rey va dos casillas hacia la torre. La torre salta a su lado, al círculo.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e1',
            piezas: [
              blanca('rey', 'e1'),
              blanca('torre', 'h1'),
              blanca('peon', 'f2'),
              blanca('peon', 'g2'),
              blanca('peon', 'h2'),
            ],
            marcas: ['f1'],
            flechas: [['e1', 'g1']],
          },
        },
      },
      {
        titulo: 'Corono mi peón',
        texto: 'Si llega a la última fila, lo cambio por dama, torre, alfil o caballo.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'c5',
            piezas: [blanca('peon', 'e7')],
            flechas: [['e7', 'e8']],
          },
        },
      },
      {
        titulo: 'Capturo al paso',
        texto: 'El peón negro acaba de avanzar dos. El mío lo captura pasando a d6.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'c4',
            piezas: [blanca('peon', 'e5'), negra('peon', 'd5')],
            flechas: [['e5', 'd6']],
          },
        },
      },
    ],
    cancha: [
      'Me muevo como la pieza; el caballo salta a un compañero agachado.',
      'Aprendo el enroque y cuándo NO se puede enrocar.',
      'Corono un peón y capturo al paso en el tablero mural.',
      'Juego en pareja y hago al menos un enroque.',
    ],
    juego: '«Ajedrez viviente»: un peón llega al final y el curso elige su nueva pieza; dos compañeros hacen el enroque.',
    casa: {
      texto:
        'En tu tablero de papel, con tapitas, enseña a tu familia el enroque y la coronación del peón.',
      pregunta: '¿Cuántas casillas se mueve el rey en el enroque?',
    },
    registro: {
      ser: 'Jugué con niñas y niños por igual.',
      saber: 'Sé cuándo puedo coronar o capturar al paso.',
      hacer: 'Hago el enroque sin error.',
    },
  },

  'aj4-ataque': {
    concepto:
      'Atacar es amenazar una pieza del rival. Defender es moverla, protegerla o tapar el ataque. El ataque doble amenaza dos piezas a la vez.',
    claves: ['miro qué me atacan', 'muevo, protejo o tapo', 'uno ataca a dos', 'pienso antes de mover'],
    pasos: [
      {
        titulo: 'Ataco una pieza',
        texto: 'Mi torre amenaza al alfil negro. Si no lo cuida, lo capturo.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'a2',
            piezas: [blanca('torre', 'c2'), negra('alfil', 'c5')],
            flechas: [['c2', 'c5']],
          },
        },
      },
      {
        titulo: 'Defiendo mi pieza',
        texto: 'La torre negra ataca mi caballo, pero mi peón lo protege.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'c3',
            piezas: [blanca('caballo', 'd4'), blanca('peon', 'e3'), negra('torre', 'd6')],
            flechas: [['d6', 'd4'], ['e3', 'd4']],
          },
        },
      },
      {
        titulo: 'Ataque doble',
        texto: 'Mi caballo ataca al rey y a la torre. El rey escapa y yo me llevo la torre.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'a4',
            piezas: [blanca('caballo', 'c7'), negra('rey', 'e8'), negra('torre', 'a8')],
            flechas: [['c7', 'e8'], ['c7', 'a8']],
          },
        },
      },
    ],
    cancha: [
      'Soy el caballo cazador: salto en L y toco a quien alcanzo.',
      'Aprendo a atacar y a defender: mover, proteger o tapar.',
      'Busco ataques dobles en el tablero mural.',
      'Antes de mover, me pregunto: ¿qué me ataca el rival?',
    ],
    juego: '«Ajedrez viviente»: los defensores protegen a su rey poniéndose delante de él.',
    casa: {
      texto:
        'En tu tablero de papel pon un caballo y dos piezas de tu familia. Busca la casilla donde tu caballo ataca a las dos.',
      pregunta: '¿Qué es un ataque doble?',
    },
    registro: {
      ser: 'Pensé antes de mover.',
      saber: 'Puedo explicar qué es un ataque doble.',
      hacer: 'Encuentro el ataque doble.',
    },
  },

  'aj4-torneo': {
    concepto:
      'En el torneo juego con todo lo que aprendí. Gana quien juega mejor, pero también cuenta cómo trato a mi rival: saludo, silencio y respeto.',
    claves: ['saludo al empezar', 'juego en silencio', 'pieza tocada, se mueve', 'felicito al terminar'],
    pasos: [
      {
        titulo: 'Saludo a mi rival',
        texto: 'Antes de empezar, nos saludamos. Las blancas mueven primero.',
        dibujo: saludo,
      },
      {
        titulo: 'Pieza tocada, se mueve',
        texto: 'Si toco una pieza, tengo que moverla. Pienso antes y juego en silencio.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e1',
            piezas: [blanca('caballo', 'g1'), blanca('peon', 'e2'), blanca('peon', 'f2'), blanca('peon', 'g2')],
            flechas: [['g1', 'f3']],
          },
        },
      },
      {
        titulo: 'Felicito al final',
        texto: 'Gane o pierda, doy la mano a mi rival y le digo «buena partida».',
        dibujo: manos,
      },
    ],
    cancha: [
      'Me muevo como la pieza, por equipos.',
      'Aprendo las reglas: saludo, silencio, pieza tocada es pieza movida.',
      'Sorteamos las parejas.',
      'Juego las rondas del torneo con parejas de niñas y niños.',
    ],
    juego: '«Ajedrez viviente»: la gran final del curso, con dos equipos de niñas y niños.',
    casa: {
      texto:
        'Juega una partida con alguien de tu familia en tu tablero de papel. Salúdense al empezar y denle la mano al terminar.',
      registro: 'Partidas en casa: ____',
      pregunta: '¿Qué quiere decir «pieza tocada, pieza movida»?',
    },
    registro: {
      ser: 'Saludé y respeté a mi rival.',
      saber: 'Puedo explicar las reglas del torneo.',
      hacer: 'Uso en el torneo las jugadas del mes.',
    },
  },

  'aj5-jaque': {
    concepto:
      'Jaque es cuando una pieza ataca al rey. El jaque no se puede ignorar: hay que salir enseguida, moviendo el rey, tapando o capturando.',
    claves: ['el jaque no se ignora', 'muevo el rey', 'tapo con una pieza', 'capturo al atacante'],
    pasos: [
      {
        titulo: 'Veo el jaque',
        texto: 'La torre negra ataca a mi rey por la columna: es jaque.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'b2',
            piezas: [
              blanca('rey', 'd2'),
              blanca('torre', 'b6'),
              blanca('alfil', 'f5'),
              negra('torre', 'd6'),
            ],
            flechas: [['d6', 'd2']],
          },
        },
      },
      {
        titulo: 'Muevo el rey',
        texto: 'Lo saco de la línea de la torre. Si se queda en la columna d, sigue en jaque.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'b2',
            piezas: [
              blanca('rey', 'd2'),
              blanca('torre', 'b6'),
              blanca('alfil', 'f5'),
              negra('torre', 'd6'),
            ],
            cruces: ['d3'],
            flechas: [['d2', 'e2']],
          },
        },
      },
      {
        titulo: 'Tapo o capturo',
        texto: 'Mi alfil se pone en medio o mi torre captura a la torre que da jaque.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'b2',
            piezas: [
              blanca('rey', 'd2'),
              blanca('torre', 'b6'),
              blanca('alfil', 'f5'),
              negra('torre', 'd6'),
            ],
            flechas: [['f5', 'd3'], ['b6', 'd6']],
          },
        },
      },
    ],
    cancha: [
      'Soy el rey en peligro: huyo de las torres que corren recto.',
      'Aprendo qué es el jaque y por qué no se puede ignorar.',
      'Salgo del jaque: muevo el rey, tapo o capturo.',
      'Juego en pareja y digo «jaque» en voz alta.',
    ],
    juego: '«Ajedrez viviente»: el rey en jaque se salva moviéndose, tapándose o capturando.',
    casa: {
      texto:
        'En un tablero dibujado en una hoja, pide a tu familia que dé jaque a tu rey con una torre. Muéstrales cómo sales del jaque.',
      pregunta: '¿Cuáles son las 3 formas de salir del jaque?',
    },
    registro: {
      ser: 'Anuncié el jaque con respeto.',
      saber: 'Sé las 3 formas de salir del jaque.',
      hacer: 'Salgo bien del jaque.',
    },
  },

  'aj5-enroque': {
    concepto:
      'El enroque es la única jugada en que muevo dos piezas: el rey y la torre. Pone a mi rey a salvo en una esquina, detrás de sus peones.',
    claves: ['rey dos casillas', 'torre al otro lado', 'nunca en jaque', 'enroco temprano'],
    pasos: [
      {
        titulo: 'El rey va dos casillas',
        texto: 'Primero muevo el rey dos casillas hacia la torre: de e1 a g1.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e1',
            piezas: [
              blanca('rey', 'e1'),
              blanca('torre', 'h1'),
              blanca('peon', 'f2'),
              blanca('peon', 'g2'),
              blanca('peon', 'h2'),
            ],
            flechas: [['e1', 'g1']],
          },
        },
      },
      {
        titulo: 'La torre salta al lado',
        texto: 'La torre pasa por encima del rey a f1. En el largo: rey a c1 y torre a d1.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e1',
            piezas: [
              blanca('rey', 'g1'),
              blanca('torre', 'h1'),
              blanca('peon', 'f2'),
              blanca('peon', 'g2'),
              blanca('peon', 'h2'),
            ],
            flechas: [['h1', 'f1']],
          },
        },
      },
      {
        titulo: '¿Cuándo no puedo?',
        texto: 'Si mi rey está en jaque, o si el rey o esa torre ya se movieron.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e1',
            piezas: [
              blanca('rey', 'e1'),
              blanca('torre', 'h1'),
              blanca('peon', 'g2'),
              blanca('peon', 'h2'),
              negra('torre', 'e4'),
            ],
            cruces: ['g1'],
            flechas: [['e4', 'e1']],
          },
        },
      },
    ],
    cancha: [
      'Corro en relevos y pongo cada pieza en su casilla.',
      'Aprendo el enroque corto y el largo.',
      'Repaso cuándo se puede enrocar y cuándo no.',
      'Juego en pareja y enroco antes de la jugada 10.',
    ],
    juego: '«Ajedrez viviente»: los equipos hacen el enroque corto y el largo con compañeros.',
    casa: {
      texto:
        'Con tapitas en tu tablero de papel, enseña a tu familia el enroque corto y el largo. Que ellos lo hagan también.',
      pregunta: '¿Por qué el enroque protege al rey?',
    },
    registro: {
      ser: 'Acepté cuando mi rival me señaló un error.',
      saber: 'Sé cuándo se puede enrocar y cuándo no.',
      hacer: 'Enroco corto y largo sin error.',
    },
  },

  'aj5-mates': {
    concepto:
      'En el jaque el rey todavía puede salvarse. En el jaque mate no tiene ninguna salida y la partida termina. El mate del pasillo es de los más comunes.',
    claves: ['mate: no hay salida', 'miro las casillas del rey', 'la torre cierra la fila', 'T de torre + casilla'],
    pasos: [
      {
        titulo: 'Jaque: puede escapar',
        texto: 'La torre da jaque, pero el rey se salva por el hueco que dejó su peón.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e5',
            piezas: [
              blanca('torre', 'e5'),
              negra('rey', 'g8'),
              negra('peon', 'f7'),
              negra('peon', 'g7'),
              negra('peon', 'h6'),
            ],
            marcas: ['h7'],
            flechas: [['e5', 'e8']],
          },
        },
      },
      {
        titulo: 'Mate del pasillo',
        texto: 'Sus propios peones le tapan la salida. La torre cierra la fila: ¡mate!',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e5',
            piezas: [
              blanca('torre', 'e5'),
              negra('rey', 'g8'),
              negra('peon', 'f7'),
              negra('peon', 'g7'),
              negra('peon', 'h7'),
            ],
            cruces: ['f8', 'h8'],
            flechas: [['e5', 'e8']],
          },
        },
      },
      {
        titulo: 'Anoto la jugada',
        texto: 'La letra de la pieza y la casilla: Te8 (T de torre, e8 la casilla).',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e5',
            piezas: [
              blanca('torre', 'e8'),
              negra('rey', 'g8'),
              negra('peon', 'f7'),
              negra('peon', 'g7'),
              negra('peon', 'h7'),
            ],
          },
        },
      },
    ],
    cancha: [
      'Encerramos al rey con compañeros en un cuadrado de tiza.',
      'Aprendo la diferencia entre jaque y jaque mate.',
      'Aprendo el mate del pasillo.',
      'Anoto una jugada, como Ta8.',
      'Juego en pareja buscando el mate.',
    ],
    juego: '«Ajedrez viviente»: el rey negro queda detrás de sus peones y el equipo blanco le da el mate del pasillo.',
    casa: {
      texto:
        'Arma el mate del pasillo con tapitas en tu tablero de papel y explícaselo a tu familia: ¿por qué el rey no puede escapar?',
      pregunta: '¿En qué se diferencia el jaque del jaque mate?',
    },
    registro: {
      ser: 'Gané y perdí con respeto.',
      saber: 'Sé la diferencia entre jaque y jaque mate.',
      hacer: 'Encuentro el mate en una jugada.',
    },
  },

  'aj5-torneo': {
    concepto:
      'En el torneo final uso todo lo del mes: anuncio el jaque, enroco a tiempo y defiendo mis piezas. Y compito con respeto y alegría.',
    claves: ['saludo al empezar', 'enroco temprano', 'digo «jaque»', 'felicito al terminar'],
    pasos: [
      {
        titulo: 'Saludo a mi rival',
        texto: 'Nos saludamos y sorteamos quién juega con blancas.',
        dibujo: saludo,
      },
      {
        titulo: 'Enroco y defiendo',
        texto: 'Pongo a salvo a mi rey con el enroque y cuido mis piezas atacadas.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e1',
            piezas: [
              blanca('rey', 'e1'),
              blanca('torre', 'h1'),
              blanca('peon', 'f2'),
              blanca('peon', 'g2'),
              blanca('peon', 'h2'),
            ],
            marcas: ['f1'],
            flechas: [['e1', 'g1']],
          },
        },
      },
      {
        titulo: 'Felicito al final',
        texto: 'Gane, empate o pierda, doy la mano a mi rival.',
        dibujo: manos,
      },
    ],
    cancha: [
      'Me muevo como la pieza, por equipos.',
      'Repaso las reglas: saludo, silencio, pieza tocada es pieza movida.',
      'Sorteamos las parejas.',
      'Juego las rondas del torneo.',
    ],
    juego: '«Ajedrez viviente»: la final del curso, con dos equipos.',
    casa: {
      texto:
        'Juega una partida con tu familia en tu tablero de papel. Intenta enrocar temprano y di «jaque» en voz alta.',
      registro: 'Partidas en casa: ____',
      pregunta: '¿Qué haces si tu rey está en jaque?',
    },
    registro: {
      ser: 'Competí con respeto y alegría.',
      saber: 'Puedo explicar para qué sirve el enroque.',
      hacer: 'Uso jaque, enroque y defensa en el torneo.',
    },
  },

  'aj6-mate': {
    concepto:
      'Con un rey y una torre puedo dar mate al rey solo. La torre le corta el paso, mi rey se acerca, y juntos lo llevan al borde del tablero.',
    claves: ['la torre corta filas', 'el rey rival al borde', 'mi rey frente al suyo', 'no regalo la torre'],
    pasos: [
      {
        titulo: 'La torre corta el paso',
        texto: 'Mi torre cierra una fila: el rey negro no puede cruzarla.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'd5',
            piezas: [blanca('torre', 'g5'), negra('rey', 'e6')],
            cruces: ['d5', 'e5', 'f5'],
          },
        },
      },
      {
        titulo: 'Mi rey ayuda',
        texto: 'Pongo mi rey frente al suyo, con una casilla en medio. Le quita salidas.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'd5',
            piezas: [blanca('rey', 'd6'), blanca('torre', 'g5'), negra('rey', 'd8')],
            cruces: ['d7', 'e7'],
          },
        },
      },
      {
        titulo: 'Doy el mate',
        texto: 'La torre llega al borde y cierra la última fila: ¡jaque mate!',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'd5',
            piezas: [blanca('rey', 'd6'), blanca('torre', 'g5'), negra('rey', 'd8')],
            flechas: [['g5', 'g8']],
          },
        },
      },
    ],
    cancha: [
      'Con rey y torre, arrinconamos al rey en un cuadrado de tiza.',
      'Llevo al rey solo hasta el borde.',
      'Mi torre corta filas y mi rey ayuda.',
      'Doy el mate final.',
      'En pareja: uno con rey y torre, el otro sólo rey; luego cambiamos.',
    ],
    juego: '«Ajedrez viviente»: el curso da el mate de rey y torre contra el rey solo, paso a paso.',
    casa: {
      texto:
        'En un tablero dibujado en una hoja, juega con tu familia: tú con rey y torre, ellos sólo con el rey. Luego cambien.',
      registro: 'Mates que di: ____',
      pregunta: '¿Por qué hay que llevar al rey rival al borde?',
    },
    registro: {
      ser: 'No me rendí hasta terminar.',
      saber: 'Puedo explicar los pasos del mate de rey y torre.',
      hacer: 'Doy mate con rey y torre.',
    },
  },

  'aj6-notacion': {
    concepto:
      'La notación es escribir cada jugada con letras y números. Así anoto mi partida y después la puedo revisar, o leer las partidas de otros.',
    claves: ['letra y número', 'R D T A C', 'el peón no lleva letra', 'x captura, + jaque'],
    pasos: [
      {
        titulo: 'Letra y número',
        texto: 'Cada casilla tiene su columna (a-h) y su fila (1-8). Esta es e4.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'a1',
            marcas: ['e4'],
            flechas: [['e1', 'e4'], ['a4', 'e4']],
          },
        },
      },
      {
        titulo: 'La letra de la pieza',
        texto: 'R rey, D dama, T torre, A alfil, C caballo. Cf3: el caballo va a f3.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'e1',
            piezas: [blanca('caballo', 'g1'), blanca('peon', 'e2'), blanca('peon', 'f2'), blanca('peon', 'g2')],
            flechas: [['g1', 'f3']],
          },
        },
      },
      {
        titulo: 'Captura, jaque y mate',
        texto: 'x es captura, + es jaque y # es mate. Axf7+: el alfil captura en f7 y da jaque.',
        dibujo: {
          tablero: {
            n: 5,
            desde: 'c4',
            piezas: [blanca('alfil', 'c4'), negra('rey', 'e8'), negra('peon', 'f7'), negra('peon', 'g7')],
            flechas: [['c4', 'f7']],
          },
        },
      },
    ],
    cancha: [
      'Corro a la casilla que dice mi profe: ¡e4!',
      'Aprendo las columnas (a-h) y las filas (1-8).',
      'Aprendo las letras de las piezas: R, D, T, A, C.',
      'Anoto capturas (x), jaques (+) y mates (#).',
      'En pareja, anoto las 10 primeras jugadas.',
    ],
    marca: 'pinto un círculo por cada jugada que anoto bien.',
    juego: '«Ajedrez viviente»: cada jugada se dice en voz alta con su notación, como «Cf3».',
    casa: {
      texto: 'Juega con alguien de tu familia y anota en tu cuaderno las 10 primeras jugadas de la partida.',
      registro: 'Anoté bien: ____ de 10',
      pregunta: '¿Qué quiere decir Dxe5+?',
    },
    registro: {
      ser: 'Trabajé con orden.',
      saber: 'Puedo leer una partida anotada.',
      hacer: 'Jugadas anotadas sin error',
    },
  },

  'aj6-integrado': {
    concepto:
      'Junto todo lo del mes: el valor de las piezas, el jaque, el enroque, el mate y la notación. Para saber si hay jaque, sigo la línea de cada pieza.',
    claves: ['cuento antes de cambiar', 'sigo la línea', 'nada en medio: jaque', 'anoto cada jugada'],
    pasos: [
      {
        titulo: 'Cuento el valor',
        texto: 'Mi peón vale 1 y el caballo negro 3. Si lo capturo, gano en el cambio.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'c3',
            piezas: [blanca('peon', 'd4'), negra('caballo', 'e5')],
            flechas: [['d4', 'e5']],
          },
        },
      },
      {
        titulo: '¿Hay jaque?',
        texto: 'Sigo la diagonal del alfil: llega al rey sin nada en medio. Sí, es jaque.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'b5',
            piezas: [blanca('alfil', 'b5'), negra('rey', 'e8'), negra('peon', 'c7')],
            flechas: [['b5', 'e8']],
          },
        },
      },
      {
        titulo: 'Anoto la jugada',
        texto: 'El negro tapa con el peón y anoto c6: el peón no lleva letra.',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'b5',
            piezas: [blanca('alfil', 'b5'), negra('rey', 'e8'), negra('peon', 'c7')],
            flechas: [['c7', 'c6']],
          },
        },
      },
    ],
    cancha: [
      'Me muevo como la pieza, con cambios rápidos.',
      'Repaso el valor de las piezas.',
      'Busco jaques en las posiciones del tablero mural.',
      'Anoto y leo jugadas.',
      'Juego en pareja y anoto la partida.',
    ],
    juego: '«Ajedrez viviente»: jugamos una partida de todo el curso y la anotamos en la pizarra.',
    casa: {
      texto:
        'Arma una posición con jaque en tu tablero de papel. Pide a tu familia que encuentre la pieza que da jaque.',
      pregunta: '¿Cómo sabes si un rey está en jaque?',
    },
    registro: {
      ser: 'Ayudé a un compañero que no entendía.',
      saber: 'Puedo explicar cuánto vale cada pieza.',
      hacer: 'Reconozco el jaque en una posición.',
    },
  },

  'aj6-torneo': {
    concepto:
      'En el torneo final anoto cada partida en mi planilla, jugada por jugada. Así la reviso después y aprendo de mis errores.',
    claves: ['saludo al empezar', 'anoto cada jugada', 'blancas y luego negras', 'felicito al terminar'],
    pasos: [
      {
        titulo: 'Saludo a mi rival',
        texto: 'Nos saludamos y cada uno prepara su planilla.',
        dibujo: saludo,
      },
      {
        titulo: 'Anoto cada jugada',
        texto: 'En cada fila, primero la jugada de blancas y luego la de negras: 1. e4 e5',
        dibujo: {
          tablero: {
            n: 4,
            desde: 'c2',
            piezas: [blanca('peon', 'e4'), negra('peon', 'e5')],
            flechas: [['e2', 'e4']],
          },
        },
      },
      {
        titulo: 'Felicito al final',
        texto: 'Doy la mano a mi rival y firmamos las dos planillas.',
        dibujo: manos,
      },
    ],
    cancha: [
      'Corro a la casilla que llama mi profe, por equipos.',
      'Aprendo las reglas del torneo y a llenar la planilla.',
      'Sorteamos las parejas.',
      'Juego las rondas del torneo y anoto mi partida.',
    ],
    juego: '«Ajedrez viviente»: la final del curso, anotada jugada por jugada.',
    casa: {
      texto:
        'Juega una partida con tu familia y anótala en tu cuaderno como en la planilla: número, blancas y negras.',
      registro: 'Jugadas que anoté: ____',
      pregunta: '¿Cómo anotas que tu caballo va a la casilla f3?',
    },
    registro: {
      ser: 'Competí con respeto y alegría.',
      saber: 'Puedo explicar cómo se llena la planilla.',
      hacer: 'Uso el mate y la notación en el torneo.',
    },
  },
}
