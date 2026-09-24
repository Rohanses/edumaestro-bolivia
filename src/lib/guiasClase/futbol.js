import { MOLDES } from './moldes.js'

/**
 * Fútbol · Ed. Física Primaria 4°, 5° y 6° (3.er trimestre).
 *
 * Planes y Programas de Primaria 2023:
 *   4° · Fútbol de salón: finta, regate y técnica del portero.
 *   5° · Mini fútbol con reglas específicas: golpeo, pases, recepciones,
 *        cabeceo, conducción y remate a portería, con igualdad de género.
 *   6° · Fútbol: sistemas de juego, táctica ofensiva y defensiva.
 *
 * El cabeceo va SIEMPRE con balón liviano (de goma o de plástico) o un globo:
 * a esta edad se aprende el gesto, no se aguanta el golpe.
 */
export const FAMILIA_FUTBOL = {
  id: 'futbol',
  nombre: 'Fútbol',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas: /f[uú]tbol|finta|regate|portero|cabeceo|remate/i,
  molde: MOLDES.deportes,
}

const G4 = [
  {
    id: 'fu4-finta',
    tema: /finta/i,
    titulo: 'La finta: engañar al rival',
    reto: '¿Quién logra pasar al compañero sin que le toque el balón?',
    calentamiento:
      'Conducción libre por la cancha; al silbato, cambio de dirección con la parte interna y externa del pie.',
    ejercicios: [
      'Finta sin balón: amagar a un lado y salir por el otro frente a un cono (6 min).',
      'Finta con balón ante un cono, con los dos perfiles (8 min).',
      'Finta ante un compañero que sólo bloquea el paso, sin quitar el balón (9 min).',
      'Uno contra uno en un pasillo de 3 m: pasar la línea de fondo con el balón (9 min).',
    ],
    juego:
      '«Pasa la línea»: 3 contra 2 en media cancha; vale doble el punto que llega después de una finta.',
    evaluacion: {
      hacer1: { que: 'Supera al compañero con una finta', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Usa la finta en el juego', medicion: 'niveles' },
      ser: { que: 'Juega sin empujar ni golpear', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y fintas sin balón entre las filas del aula.',
    pagina: {
      titulo: 'Mi finta',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja tu finta en 3 cuadros.',
            'Cuadro 1: amagas hacia un lado.',
            'Cuadro 2: el rival se va hacia ese lado.',
            'Cuadro 3: sales por el otro lado con el balón.',
          ],
          cuadros: ['1. Amago', '2. El rival se engaña', '3. Salgo por el otro lado'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe para qué sirve una finta.'],
          lineas: 2,
        },
      ],
      bitacora: 'Fintas que me salieron bien: ___ de 5',
    },
  },
  {
    id: 'fu4-regate',
    tema: /regate/i,
    titulo: 'El regate en espacio reducido',
    reto: '¿Cuántos conos pasas sin que el balón se te escape?',
    calentamiento:
      'Toques suaves con la planta, el borde interno y el externo, sin mover los pies del sitio.',
    ejercicios: [
      'Slalom entre 6 conos con el pie derecho (8 min).',
      'El mismo slalom con el pie izquierdo (8 min).',
      'Regate con cambio de ritmo: lento entre conos, rápido al salir (8 min).',
      '«El cuadrado»: 4 conduciendo dentro de un cuadrado de 5 m sin chocar (8 min).',
    ],
    juego: 'Mini partido 3 contra 3 sin arquero: el gol vale si antes se regateó a un rival.',
    evaluacion: {
      hacer1: { que: 'Conos superados en el slalom', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Usa los dos pies al regatear', medicion: 'niveles' },
      ser: { que: 'Espera su turno en la fila', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y control del balón de papel con la planta, sentados.',
    pagina: {
      titulo: 'El camino del regate',
      bloques: [
        {
          tipo: 'campo',
          instrucciones: [
            'Dibuja 5 conos en tu mitad de la cancha.',
            'Dibuja con una línea el camino de tu regate.',
            'Termina el camino en el arco.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con qué partes del pie tocas el balón.'],
          lineas: 2,
        },
      ],
      bitacora: 'Conos que pasé sin perder el balón: ___ de 6',
    },
  },
  {
    id: 'fu4-portero',
    tema: /portero|atajada|reflejos/i,
    titulo: 'El portero: posición y reflejos',
    reto: '¿Cuántos balones atajas de 10?',
    calentamiento:
      'Desplazamientos laterales cortos; lanzar y atrapar el balón con las dos manos en forma de «W».',
    ejercicios: [
      'Posición de espera: pies separados, rodillas flexionadas, manos adelante (5 min).',
      'Atrapar balones rodados, a media altura y altos, lanzados con la mano (9 min).',
      'Reflejos: el compañero lanza a un lado sin avisar (9 min).',
      'Todos pasan por el arco: 5 tiros suaves desde el borde del área (9 min).',
    ],
    juego: '«Rey del arco»: el que ataja 3 seguidos se queda; el que recibe gol pasa a tirar.',
    evaluacion: {
      hacer1: { que: 'Balones atajados', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Mantiene la posición de espera', medicion: 'cotejo' },
      ser: { que: 'Anima a su compañero portero', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y atajar un balón de papel lanzado desde el pupitre.',
    pagina: {
      titulo: '¿Dónde ataja el portero?',
      bloques: [
        {
          tipo: 'arco',
          instrucciones: [
            'Escribe en cada círculo el número de balones que atajaste en esa zona.',
            'Colorea la zona donde más te costó atajar.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cómo pones las manos para atajar.'],
          lineas: 2,
        },
      ],
      bitacora: 'Balones atajados: ___ de 10',
    },
  },
  {
    id: 'fu4-partido',
    tema: /f[uú]tbol de sal[oó]n/i,
    titulo: 'Fútbol de salón: finta, regate y portero en el juego',
    reto: 'Cada equipo muestra una finta, un regate y una atajada en el partido.',
    calentamiento: 'Rondo: 4 pasan el balón y 1 en el medio intenta tocarlo.',
    ejercicios: [
      'Repaso de finta y regate en slalom (8 min).',
      'Reglas básicas: saque de banda con el pie, la mano, el área del portero (8 min).',
      'Partidos cortos de 5 contra 5 con cambio de portero cada gol (16 min).',
    ],
    juego: 'Mini torneo relámpago: todos juegan y todos pasan por el arco.',
    evaluacion: {
      hacer1: { que: 'Aplica finta o regate en el partido', medicion: 'cotejo' },
      hacer2: { que: 'Respeta las reglas del fútbol de salón', medicion: 'niveles' },
      ser: { que: 'Juego limpio con el rival', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y un partido de fútbol de mesa con tapas.',
    pagina: {
      titulo: 'Las reglas del fútbol de salón',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'El portero puede tomar el balón con la mano dentro de su área.',
            'Un jugador de campo puede tocar el balón con la mano.',
            'Empujar al rival es falta.',
            'Después de un gol, el partido se reinicia en el medio.',
            'Una finta sirve para engañar al rival.',
          ],
        },
      ],
      bitacora: 'Goles: ___ · Atajadas: ___',
    },
  },
]

const G5 = [
  {
    id: 'fu5-golpeo',
    tema: /golpeo|precisi[oó]n|pases?/i,
    titulo: 'Golpeo de precisión: borde interno, empeine y punta',
    reto: '¿Quién mete 5 balones por la puerta de conos?',
    calentamiento: 'Pases en parejas a 5 m con el borde interno, recibiendo con la planta.',
    ejercicios: [
      'Borde interno a una puerta de conos de 1 m, a 6 m (8 min).',
      'Empeine: pase largo a un compañero a 12 m (8 min).',
      'Punta: sólo para despejar; comparar la dirección con el borde interno (6 min).',
      'Tiro a las zonas del arco marcadas con conos o conchas (10 min).',
    ],
    juego: '«Bolos»: tres equipos derriban botellas con pases de borde interno.',
    evaluacion: {
      hacer1: { que: 'Pases que pasan por la puerta', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Elige la parte del pie según la distancia', medicion: 'niveles' },
      ser: { que: 'Recoge y devuelve los balones', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y puntería con una pelota de papel a un vaso.',
    pagina: {
      titulo: 'Partes del pie',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Escribe con qué parte del pie haces cada golpe.',
            'Elige: borde interno, empeine o punta.',
          ],
          columnas: ['Qué quiero hacer', 'Parte del pie'],
          filas: [
            ['Un pase corto y seguro', ''],
            ['Un pase largo o un tiro fuerte', ''],
            ['Sacar el balón lejos del peligro', ''],
          ],
        },
        {
          tipo: 'arco',
          instrucciones: ['Marca con una X las zonas del arco donde metiste gol.'],
        },
      ],
      bitacora: 'Pases por la puerta de conos: ___ de 10',
    },
  },
  {
    id: 'fu5-cabeceo',
    tema: /cabeceo/i,
    titulo: 'El cabeceo técnico',
    reto: '¿Cuántas veces devuelves el balón con la frente a las manos de tu pareja?',
    calentamiento: 'Movilidad del cuello suave; saltos con impulso de brazos.',
    ejercicios: [
      'Con globo o balón de goma: golpear con la frente, ojos abiertos (8 min).',
      'Sentados: el compañero lanza suave y se devuelve con la frente (8 min).',
      'De pie, con paso adelante para dar fuerza (8 min).',
      'Cabecear hacia un lado: dirección con el giro del cuello (8 min).',
    ],
    juego: '«Cabeza-mano»: el balón sólo se pasa lanzando con la mano y se anota cabeceando.',
    evaluacion: {
      hacer1: {
        que: 'Cabeceos con la frente que llegan a la pareja',
        medicion: 'conteo',
        meta: 10,
      },
      hacer2: { que: 'Cabecea con los ojos abiertos y el cuello firme', medicion: 'cotejo' },
      ser: { que: 'Lanza suave y cuida a su pareja', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y cabeceo de un globo entre parejas.',
    pagina: {
      titulo: 'Así se cabecea',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja el cabeceo en 3 cuadros.',
            'Cuadro 1: miras el balón que viene.',
            'Cuadro 2: el balón toca tu frente.',
            'Cuadro 3: el balón sale hacia adelante.',
          ],
          cuadros: ['1. Miro el balón', '2. Toco con la frente', '3. Sale adelante'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué se cabecea con la frente y no con la coronilla.'],
          lineas: 2,
        },
      ],
      bitacora: 'Cabeceos que llegaron a mi pareja: ___ de 10',
    },
  },
  {
    id: 'fu5-remate',
    tema: /remate|finalizaci/i,
    titulo: 'Remate y finalización',
    reto: 'Tres zonas del arco: ¿puedes elegir a cuál tiras y acertar?',
    calentamiento: 'Conducción y pase al compañero que devuelve de primera.',
    ejercicios: [
      'Remate con balón quieto a las esquinas marcadas (8 min).',
      'Conducción de 10 m y remate sin detener el balón (8 min).',
      'Pared con un compañero y remate (8 min).',
      'Remate con portero: elegir zona antes de patear (8 min).',
    ],
    juego: 'Partido 4 contra 4: el gol vale doble si el que remata dijo antes la zona.',
    evaluacion: {
      hacer1: { que: 'Remates al arco, de 10', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Remata a la zona que eligió', medicion: 'niveles' },
      ser: { que: 'Acepta el gol en contra sin enojarse', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y puntería con tapas a un arco dibujado.',
    pagina: {
      titulo: 'Mis remates',
      bloques: [
        {
          tipo: 'arco',
          instrucciones: [
            'Escribe en cada círculo cuántos goles hiciste en esa zona.',
            'Encierra la zona más difícil para el portero.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué miras antes de rematar.'],
          lineas: 2,
        },
      ],
      bitacora: 'Remates al arco: ___ de 10 · Goles: ___',
    },
  },
  {
    id: 'fu5-minifutbol',
    tema: /mini f[uú]tbol/i,
    titulo: 'Mini fútbol con reglas: pase, conducción y remate',
    reto: 'Equipos mixtos: el gol vale si antes tocaron el balón niñas y niños.',
    calentamiento: 'Rondo 5 contra 2 con dos toques como máximo.',
    ejercicios: [
      'Circuito: conducción, pase, recepción y remate (12 min).',
      'Reglas del mini fútbol: saque de banda, tiro libre, córner (6 min).',
      'Partidos cortos con equipos mixtos (14 min).',
    ],
    juego: 'Mini torneo mixto: cada equipo tiene un árbitro del curso por turno.',
    evaluacion: {
      hacer1: { que: 'Completa el circuito sin perder el balón', medicion: 'cotejo' },
      hacer2: { que: 'Aplica pase, conducción y remate en el partido', medicion: 'niveles' },
      ser: { que: 'Pasa el balón a todas y todos', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y arbitrar un partido dibujado en la pizarra.',
    pagina: {
      titulo: 'Soy árbitro',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué se cobra en cada caso.'],
          columnas: ['Qué pasó', '¿Qué se cobra?'],
          filas: [
            ['El balón salió por el costado', ''],
            ['Un defensor lo sacó por su línea de fondo', ''],
            ['Un jugador empujó a otro', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué jugamos en equipos mixtos.'],
          lineas: 2,
        },
      ],
      bitacora: 'Pases a compañeras y compañeros: ___',
    },
  },
]

const G6 = [
  {
    id: 'fu6-cabeceo',
    tema: /cabeceo/i,
    titulo: 'Cabeceo táctico: pasar y tirar con la cabeza',
    reto: '¿Puedes cabecear hacia la zona que te pide tu compañero?',
    calentamiento: 'Saltos con impulso; cabeceo de globo o balón de goma en parejas.',
    ejercicios: [
      'Cabeceo con giro del cuello hacia la derecha y la izquierda (8 min).',
      'Tríos: A lanza, B cabecea hacia C (8 min).',
      'Cabeceo al arco desde un centro lanzado con la mano (8 min).',
      'Cabeceo defensivo: alto y lejos (8 min).',
    ],
    juego: '«Centro y cabeza»: el gol sólo vale de cabeza tras un centro.',
    evaluacion: {
      hacer1: { que: 'Cabeceos a la zona pedida', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Elige cabeceo de ataque o de defensa', medicion: 'niveles' },
      ser: { que: 'Lanza con cuidado', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y cabeceo de globos a un blanco.',
    pagina: {
      titulo: 'Cabeceo de ataque y de defensa',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el cuadro con tus palabras.'],
          columnas: ['', 'Para atacar', 'Para defender'],
          filas: [
            ['¿Hacia dónde va el balón?', '', ''],
            ['¿Alto o bajo?', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cómo cambias la dirección del balón con la cabeza.'],
          lineas: 2,
        },
      ],
      bitacora: 'Cabeceos a la zona pedida: ___ de 10',
    },
  },
  {
    id: 'fu6-remate',
    tema: /remate|potencia/i,
    titulo: 'Remate con potencia y dirección',
    reto: '¿Cuántos remates fuertes van al arco y no afuera?',
    calentamiento: 'Conducción a ritmo cambiante y pases largos con empeine.',
    ejercicios: [
      'Técnica del empeine: pie de apoyo al lado del balón, tobillo firme (8 min).',
      'Remate tras conducción, con defensor que presiona desde atrás (8 min).',
      'Remate de primera tras pase lateral (8 min).',
      'Remate con portero, eligiendo potencia o colocación (8 min).',
    ],
    juego: 'Partido 5 contra 5 con zona de remate marcada: sólo vale el gol desde ahí.',
    evaluacion: {
      hacer1: { que: 'Remates fuertes que van al arco', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Remata bajo presión del defensor', medicion: 'niveles' },
      ser: { que: 'Se esfuerza en cada intento', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y analizar un remate dibujado.',
    pagina: {
      titulo: '¿Fuerza o colocación?',
      bloques: [
        {
          tipo: 'arco',
          instrucciones: ['Marca con F los goles con fuerza.', 'Marca con C los goles colocados.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuándo conviene tirar fuerte y cuándo colocado.'],
          lineas: 3,
        },
      ],
      bitacora: 'Remates al arco: ___ de 10',
    },
  },
  {
    id: 'fu6-golpeo',
    tema: /golpeo/i,
    titulo: 'Golpeo avanzado: en movimiento y con efecto',
    reto: '¿Puedes hacer que el balón curve alrededor de un cono?',
    calentamiento: 'Pases en movimiento por parejas a lo largo de la cancha.',
    ejercicios: [
      'Golpeo con el borde interno «envolviendo» el balón: curva (8 min).',
      'Pase largo en movimiento a un compañero que corre (8 min).',
      'Golpeo con presión: decidir entre pase corto o largo (8 min).',
      'Tiro con curva a la esquina del arco (8 min).',
    ],
    juego: 'Partido con «zona de pase largo»: el gol vale doble si nace de un pase largo.',
    evaluacion: {
      hacer1: { que: 'Pases largos que llegan al compañero', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Decide bien el tipo de golpeo', medicion: 'niveles' },
      ser: { que: 'Reconoce el buen pase del compañero', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y pases con pelota de papel entre filas.',
    pagina: {
      titulo: 'El camino del balón',
      bloques: [
        {
          tipo: 'campo',
          instrucciones: [
            'Dibuja un pase corto con una línea recta.',
            'Dibuja un pase largo con una línea curva.',
            'Termina la jugada con un gol.',
          ],
        },
      ],
      bitacora: 'Pases largos que llegaron: ___ de 10',
    },
  },
  {
    id: 'fu6-sistemas',
    tema: /sistemas|t[aá]ctica/i,
    titulo: 'Sistemas de juego: táctica ofensiva y defensiva',
    reto: 'Tu equipo elige un sistema y lo mantiene todo el partido.',
    calentamiento: 'Rondo 5 contra 2; los que pierden el balón pasan al medio.',
    ejercicios: [
      'Sistema 2-1-1 (o 2-2 en futsal): cada uno ocupa su lugar sin balón (8 min).',
      'Ataque: ocupar los costados y abrir espacios (8 min).',
      'Defensa: volver rápido y cerrar el centro (8 min).',
      'Partido corto parando el juego para corregir posiciones (8 min).',
    ],
    juego: 'Partido 5 contra 5: cada equipo escribe su sistema y el maestro mira si lo cumple.',
    evaluacion: {
      hacer1: { que: 'Ocupa su posición del sistema', medicion: 'cotejo' },
      hacer2: { que: 'Pasa de atacar a defender a tiempo', medicion: 'niveles' },
      ser: { que: 'Acepta el puesto que le toca', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y exponer el sistema con tapas en una mesa.',
    pagina: {
      titulo: 'El sistema de mi equipo',
      bloques: [
        {
          tipo: 'campo',
          instrucciones: [
            'Dibuja a tus 5 compañeros con círculos en su lugar.',
            'Escribe el nombre de cada uno.',
            'Dibuja con flechas hacia dónde van al atacar.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué hace tu equipo cuando pierde el balón.'],
          lineas: 2,
        },
      ],
      bitacora: 'Veces que cumplimos el sistema: ___',
    },
  },
]

export const GUIAS_FUTBOL = { 4: G4, 5: G5, 6: G6 }
