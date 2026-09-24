import { MOLDES } from './moldes.js'

/**
 * Ajedrez · Ed. Física Primaria 4°, 5° y 6° (3.er trimestre).
 *
 * Planes y Programas de Primaria 2023:
 *   4° · Deportes de mesa: ajedrez, jugadas extraordinarias, entre niñas y niños.
 *        Perfil: analiza y ejecuta jugadas extraordinarias en el ajedrez.
 *   5° · Ajedrez: tablero, valor de las piezas, movimientos especiales, jaque,
 *        enroques, mates básicos y notación. Perfil: analiza estrategias de juego.
 *   6° · Lo mismo, con notación.
 *
 * Reparto 27 cancha · 53 aula (molde «ajedrez»): la cancha es para el ajedrez
 * viviente, un tablero de 8 × 8 marcado con tiza o conos donde los estudiantes
 * son las piezas.
 *
 * Cada posición de las páginas se comprobó a mano y con un motor de reglas
 * (chess.js, 24-09-2026): el jaque es jaque, el mate
 * es mate y el ataque doble ataca a dos. Un error ahí enseña mal y el maestro
 * queda en evidencia delante del curso.
 */
export const FAMILIA_AJEDREZ = {
  id: 'ajedrez',
  nombre: 'Ajedrez',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas: /ajedrez/i,
  molde: MOLDES.ajedrez,
}

const LLUVIA = 'Todo en el aula: el ajedrez viviente se cambia por un tablero mural en la pizarra.'

const G4 = [
  {
    id: 'aj4-piezas',
    tema: /tablero|piezas|valor/i,
    titulo: 'El tablero y el valor de las piezas',
    reto: '¿Quién sabe cuánto vale cada pieza?',
    calentamiento:
      '«Muévete como la pieza»: el maestro nombra una pieza y todos se desplazan como ella (torre recto, alfil en diagonal, caballo en L saltando).',
    juego:
      'Ajedrez viviente: dos equipos de 8 peones avanzan por el tablero de la cancha; gana quien llegue al final.',
    ejercicios: [
      'Filas, columnas y diagonales en el tablero mural.',
      'El valor de las piezas: peón 1, caballo y alfil 3, torre 5, dama 9.',
      '¿Conviene cambiar? Ejemplos de canjes buenos y malos.',
    ],
    partidas: 'Partidas en parejas sólo con peones y una torre por lado.',
    evaluacion: {
      hacer1: { que: 'Mueve bien cada pieza', medicion: 'cotejo' },
      hacer2: { que: 'Decide los cambios según el valor', medicion: 'niveles' },
      ser: { que: 'Respeta el turno del rival', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: '¿A dónde va la torre?',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: [
            'Mira la torre blanca.',
            'Marca con una X las casillas a donde puede ir.',
          ],
          piezas: [['d4', 'T', 'b']],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Escribe cuánto vale cada pieza.'],
          columnas: ['Peón', 'Caballo', 'Alfil', 'Torre', 'Dama'],
          filas: [['', '', '', '', '']],
        },
      ],
      bitacora: 'Partidas jugadas: ___',
    },
  },
  {
    id: 'aj4-extraordinarias',
    tema: /extraordinari|enroque|al paso|corona/i,
    titulo: 'Jugadas extraordinarias: enroque, coronación y captura al paso',
    reto: '¿Qué pasa cuando un peón llega al final del tablero?',
    calentamiento:
      '«Muévete como la pieza» con un reto: el caballo salta sobre un compañero agachado.',
    juego:
      'Ajedrez viviente: un peón llega a la última fila y el curso decide en qué pieza se convierte; se enroca con dos estudiantes.',
    ejercicios: [
      'El enroque: rey dos casillas hacia la torre y la torre salta al otro lado.',
      'Cuándo NO se puede enrocar: rey o torre ya movidos, rey en jaque.',
      'La coronación del peón.',
      'La captura al paso, con el ejemplo en el tablero mural.',
    ],
    partidas: 'Partidas en parejas: cada una debe tener al menos un enroque.',
    evaluacion: {
      hacer1: { que: 'Hace el enroque correctamente', medicion: 'cotejo' },
      hacer2: { que: 'Reconoce cuándo se puede coronar o capturar al paso', medicion: 'niveles' },
      ser: { que: 'Juega con niñas y niños por igual', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'Jugadas especiales',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: [
            'El rey blanco va a hacer el enroque corto.',
            'Dibuja una flecha del rey a su nueva casilla.',
            'Dibuja otra flecha para la torre.',
          ],
          piezas: [
            ['e1', 'R', 'b'],
            ['h1', 'T', 'b'],
            ['e7', 'P', 'b'],
            ['a6', 'R', 'n'],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: [
            'El rey queda en la casilla:',
            'La torre queda en la casilla:',
            'Si el peón de e7 llega a e8, puede ser:',
          ],
          lineas: 3,
        },
      ],
      bitacora: 'Enroques que hice: ___',
    },
  },
  {
    id: 'aj4-ataque',
    tema: /defensa y ataque|ataque|defens/i,
    titulo: 'Defensa y ataque',
    reto: '¿Puedes atacar dos piezas con una sola?',
    calentamiento:
      '«El caballo cazador»: en la cancha, el caballo salta en L y toca a los que están a su alcance.',
    juego: 'Ajedrez viviente: los defensores protegen a su rey poniéndose delante de él.',
    ejercicios: [
      'Atacar: amenazar una pieza del rival.',
      'Defender: proteger, mover o tapar.',
      'El ataque doble: una pieza ataca a dos a la vez.',
    ],
    partidas: 'Partidas en parejas: antes de mover, preguntarse «¿qué me ataca el rival?».',
    evaluacion: {
      hacer1: { que: 'Encuentra el ataque doble', medicion: 'cotejo' },
      hacer2: { que: 'Defiende sus piezas atacadas', medicion: 'niveles' },
      ser: { que: 'Piensa antes de mover', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'El caballo ataca a dos',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: [
            'Mira el caballo blanco.',
            'Encierra las piezas negras que ataca.',
            'Marca con una X las otras casillas a donde puede saltar.',
          ],
          piezas: [
            ['e5', 'C', 'b'],
            ['d7', 'T', 'n'],
            ['f7', 'R', 'n'],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué debe hacer el negro ahora.'],
          lineas: 2,
        },
      ],
      bitacora: 'Ataques dobles que encontré: ___',
    },
  },
  {
    id: 'aj4-torneo',
    tema: /torneo/i,
    titulo: 'Torneo de convivencia',
    reto: 'Gana quien juega mejor… y quien mejor saluda al rival.',
    calentamiento: '«Muévete como la pieza» por equipos.',
    juego: 'Ajedrez viviente: final del curso con dos equipos mixtos.',
    ejercicios: [
      'Reglas del torneo: saludo, silencio, pieza tocada es pieza movida.',
      'Sorteo de parejas.',
    ],
    partidas: 'Rondas del torneo en parejas mixtas.',
    evaluacion: {
      hacer1: { que: 'Aplica las jugadas del mes en el torneo', medicion: 'niveles' },
      hacer2: { que: 'Termina sus partidas', medicion: 'cotejo' },
      ser: { que: 'Saluda y respeta al rival', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'Mi torneo de ajedrez',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota cada partida.', 'Escribe: gané, empaté o perdí.'],
          columnas: ['Partida', 'Mi rival', 'Resultado'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué aprendí en el torneo.'],
          lineas: 2,
        },
      ],
      bitacora: 'Partidas: ___ · Ganadas: ___',
    },
  },
]

const G5 = [
  {
    id: 'aj5-jaque',
    tema: /jaque y c[oó]mo|evitar|^ajedrez: jaque/i,
    titulo: 'El jaque y cómo salir de él',
    reto: 'Hay tres formas de salir de un jaque: ¿cuáles?',
    calentamiento: '«Rey en peligro»: el rey huye de las torres que sólo corren en línea recta.',
    juego: 'Ajedrez viviente: el rey en jaque sale moviéndose, tapándose o capturando.',
    ejercicios: [
      'Qué es el jaque y por qué no se puede ignorar.',
      'Salir del jaque: mover el rey, tapar o capturar.',
      'Ejercicios en el tablero mural.',
    ],
    partidas: 'Partidas en parejas: cada jaque se anuncia en voz alta.',
    evaluacion: {
      hacer1: { que: 'Sale correctamente del jaque', medicion: 'cotejo' },
      hacer2: { que: 'Elige la mejor forma de salir', medicion: 'niveles' },
      ser: { que: 'Anuncia el jaque con respeto', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'Salir del jaque',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: [
            'La torre negra da jaque al rey blanco.',
            'Encuentra las 3 formas de salir.',
          ],
          piezas: [
            ['e1', 'R', 'b'],
            ['c1', 'A', 'b'],
            ['a8', 'T', 'b'],
            ['e8', 'T', 'n'],
            ['h8', 'R', 'n'],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa.'],
          rotulos: ['Mover el rey a:', 'Tapar con el alfil en:', 'Capturar la torre con:'],
          lineas: 3,
        },
      ],
      bitacora: 'Jaques de los que salí: ___',
    },
  },
  {
    id: 'aj5-enroque',
    tema: /enroque/i,
    titulo: 'El enroque y la táctica',
    reto: '¿Enroque corto o largo? ¿Cuándo conviene cada uno?',
    calentamiento:
      'Carrera de relevos: cada relevo lleva una pieza a su casilla inicial en un tablero de tiza.',
    juego: 'Ajedrez viviente: los equipos enrocan corto y largo.',
    ejercicios: [
      'Enroque corto y largo.',
      'Las condiciones del enroque.',
      'Por qué el enroque protege al rey.',
    ],
    partidas: 'Partidas en parejas: enrocar antes de la jugada 10.',
    evaluacion: {
      hacer1: { que: 'Enroca corto y largo sin error', medicion: 'cotejo' },
      hacer2: { que: 'Enroca a tiempo en sus partidas', medicion: 'niveles' },
      ser: { que: 'Acepta cuando el rival le señala un error', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: '¿Se puede enrocar?',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'Puedo enrocar si mi rey ya se movió antes.',
            'En el enroque, el rey se mueve dos casillas.',
            'Puedo enrocar si mi rey está en jaque.',
            'El enroque sirve para proteger al rey.',
            'En el enroque largo, la torre de a1 se mueve.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué conviene enrocar temprano.'],
          lineas: 2,
        },
      ],
      bitacora: 'Partidas en las que enroqué: ___',
    },
  },
  {
    id: 'aj5-mates',
    tema: /mates?|movimientos especiales|notaci/i,
    titulo: 'Mates básicos: el mate del pasillo',
    reto: '¿Quién encuentra el mate en una jugada?',
    calentamiento:
      '«Encierra al rey»: tres compañeros tapan las salidas de un rey en un cuadrado de tiza.',
    juego: 'Ajedrez viviente: mate del pasillo con el rey negro detrás de sus peones.',
    ejercicios: [
      'Jaque y jaque mate: la diferencia.',
      'El mate del pasillo.',
      'Cómo se anota una jugada: Ta8.',
    ],
    partidas: 'Partidas en parejas buscando el mate.',
    evaluacion: {
      hacer1: { que: 'Encuentra el mate en una', medicion: 'cotejo' },
      hacer2: { que: 'Distingue jaque de jaque mate', medicion: 'niveles' },
      ser: { que: 'Gana y pierde con respeto', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'Mate en una jugada',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: ['Juegan las blancas.', 'Dibuja la flecha de la torre que da mate.'],
          piezas: [
            ['a1', 'T', 'b'],
            ['g1', 'R', 'b'],
            ['g8', 'R', 'n'],
            ['f7', 'P', 'n'],
            ['g7', 'P', 'n'],
            ['h7', 'P', 'n'],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la jugada y por qué es mate.'],
          rotulos: ['La jugada:', '¿Por qué el rey no puede escapar?'],
          lineas: 2,
        },
      ],
      bitacora: 'Mates que encontré: ___',
    },
  },
  {
    id: 'aj5-torneo',
    tema: /torneo/i,
    titulo: 'Torneo final de ajedrez',
    reto: 'Aplica jaque, enroque y defensa en cada partida.',
    calentamiento: '«Muévete como la pieza» por equipos.',
    juego: 'Ajedrez viviente: final del curso.',
    ejercicios: [
      'Reglas del torneo: saludo, silencio, pieza tocada es pieza movida.',
      'Sorteo de parejas.',
    ],
    partidas: 'Rondas del torneo.',
    evaluacion: {
      hacer1: { que: 'Aplica jaque, enroque y defensa', medicion: 'niveles' },
      hacer2: { que: 'Termina sus partidas', medicion: 'cotejo' },
      ser: { que: 'Respeto y alegría en la competencia', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'Mi torneo de ajedrez',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota cada partida.', 'Escribe: gané, empaté o perdí.'],
          columnas: ['Partida', 'Mi rival', '¿Enroqué?', 'Resultado'],
          filas: [
            ['1', '', '', ''],
            ['2', '', '', ''],
            ['3', '', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la mejor jugada que hice.'],
          lineas: 2,
        },
      ],
      bitacora: 'Partidas: ___ · Ganadas: ___',
    },
  },
]

const G6 = [
  {
    id: 'aj6-mate',
    tema: /jaque mate|mate b[aá]sico/i,
    titulo: 'Jaque mate básico: rey y torre',
    reto: '¿Puedes dar mate con sólo un rey y una torre?',
    calentamiento:
      '«Encierra al rey»: la torre y el rey blancos arrinconan al rey negro en un cuadrado de tiza.',
    juego: 'Ajedrez viviente: el mate de rey y torre contra rey, paso a paso.',
    ejercicios: [
      'El rey solo va al borde.',
      'La torre corta filas; el rey ayuda.',
      'El mate final.',
    ],
    partidas: 'En parejas: uno tiene rey y torre, el otro sólo rey; luego cambian.',
    evaluacion: {
      hacer1: { que: 'Da mate con rey y torre', medicion: 'cotejo' },
      hacer2: { que: 'Lleva al rey rival al borde', medicion: 'niveles' },
      ser: { que: 'Persevera hasta terminar', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'Mate de rey y torre',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: ['Juegan las blancas.', 'Encuentra el mate en una jugada.'],
          piezas: [
            ['g6', 'R', 'b'],
            ['a1', 'T', 'b'],
            ['h8', 'R', 'n'],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['La jugada de mate:', '¿Qué casillas cubre el rey blanco?'],
          lineas: 2,
        },
      ],
      bitacora: 'Mates de rey y torre que di: ___',
    },
  },
  {
    id: 'aj6-notacion',
    tema: /notaci/i,
    titulo: 'Notación algebraica',
    reto: '¿Puedes anotar tu partida para revisarla después?',
    calentamiento:
      '«La casilla llama»: el maestro dice una casilla (e4) y el estudiante corre a ella en el tablero de tiza.',
    juego: 'Ajedrez viviente: cada jugada se dice en voz alta con su notación.',
    ejercicios: [
      'Columnas (a-h) y filas (1-8).',
      'Letras de las piezas: R, D, T, A, C; el peón no lleva letra.',
      'Captura (x), jaque (+) y mate (#).',
    ],
    partidas: 'Partidas en parejas anotando las 10 primeras jugadas.',
    evaluacion: {
      hacer1: { que: 'Anota sus jugadas sin error', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Lee una partida anotada', medicion: 'niveles' },
      ser: { que: 'Trabaja con orden', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: '¿Dónde está cada pieza?',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: ['Escribe la casilla de cada pieza.'],
          piezas: [
            ['f3', 'C', 'b'],
            ['c4', 'A', 'b'],
            ['e4', 'P', 'b'],
            ['d8', 'D', 'n'],
            ['e5', 'P', 'n'],
          ],
        },
        {
          tipo: 'tabla',
          instrucciones: ['Completa el cuadro.'],
          columnas: ['Pieza', 'Casilla'],
          filas: [
            ['Caballo blanco', ''],
            ['Alfil blanco', ''],
            ['Dama negra', ''],
          ],
        },
      ],
      bitacora: 'Jugadas que anoté bien: ___ de 10',
    },
  },
  {
    id: 'aj6-integrado',
    tema: /jaque, enroques|valor de las piezas|mates y notaci/i,
    titulo: 'Jaque, enroque, mate y notación',
    reto: '¿Está en jaque el rey negro? ¿Cómo lo sabes?',
    calentamiento: '«Muévete como la pieza» con cambios rápidos.',
    juego: 'Ajedrez viviente: partida del curso anotada en la pizarra.',
    ejercicios: [
      'Repaso del valor de las piezas.',
      'Reconocer jaques en posiciones.',
      'Anotar y leer jugadas.',
    ],
    partidas: 'Partidas en parejas, anotadas.',
    evaluacion: {
      hacer1: { que: 'Reconoce el jaque en una posición', medicion: 'cotejo' },
      hacer2: { que: 'Aplica todo lo del mes en la partida', medicion: 'niveles' },
      ser: { que: 'Ayuda al compañero que no entiende', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: '¿Hay jaque?',
      bloques: [
        {
          tipo: 'tablero',
          instrucciones: ['Mira la dama blanca y el rey negro.', 'Dibuja la línea del jaque.'],
          piezas: [
            ['h5', 'D', 'b'],
            ['e1', 'R', 'b'],
            ['e8', 'R', 'n'],
            ['g8', 'C', 'n'],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Responde.'],
          rotulos: ['¿Está en jaque? ¿Por qué?', 'Una casilla a donde puede huir el rey:'],
          lineas: 2,
        },
      ],
      bitacora: 'Partidas anotadas: ___',
    },
  },
  {
    id: 'aj6-torneo',
    tema: /torneo/i,
    titulo: 'Torneo final de ajedrez, con notación',
    reto: 'Cada partida del torneo se anota.',
    calentamiento: '«La casilla llama» por equipos.',
    juego: 'Ajedrez viviente: final del curso.',
    ejercicios: ['Reglas del torneo y cómo anotar en la planilla.', 'Sorteo de parejas.'],
    partidas: 'Rondas del torneo con planilla.',
    evaluacion: {
      hacer1: { que: 'Aplica mate y notación en el torneo', medicion: 'niveles' },
      hacer2: { que: 'Anota completa su partida', medicion: 'cotejo' },
      ser: { que: 'Respeto y alegría en la competencia', medicion: 'cotejo' },
    },
    lluvia: LLUVIA,
    pagina: {
      titulo: 'Mi planilla',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota las primeras 6 jugadas de tu mejor partida.'],
          columnas: ['Nº', 'Blancas', 'Negras'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
            ['4', '', ''],
            ['5', '', ''],
            ['6', '', ''],
          ],
        },
      ],
      bitacora: 'Partidas: ___ · Ganadas: ___',
    },
  },
]

export const GUIAS_AJEDREZ = { 4: G4, 5: G5, 6: G6 }
