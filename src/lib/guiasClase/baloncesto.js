import { MOLDES } from './moldes.js'

/**
 * Baloncesto · Ed. Física Primaria 4°, 5° y 6° (2.º trimestre).
 *
 * Planes y Programas de Primaria 2023:
 *   4° · Mini baloncesto: posiciones y desplazamientos, pase, recepción y
 *        dribling con reglas específicas.
 *   5° · Mini baloncesto: movimientos, parada de 1 y de 2 tiempos, cambio de
 *        dirección, con equidad e igualdad de género.
 *   6° · Baloncesto: sistemas de juego, táctica ofensiva y defensiva (bases para
 *        la organización de campeonatos).
 *
 * Reglas usadas: caminar con el balón es «pasos»; driblar, parar y volver a
 * driblar es «dobles»; el contacto con el rival es falta.
 */
export const FAMILIA_BALONCESTO = {
  id: 'baloncesto',
  nombre: 'Baloncesto',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas: /baloncesto|b[aá]squet/i,
  molde: MOLDES.deportes,
}

const CANCHA = { tipo: 'diagrama', nombre: 'canchaBasquet' }

const G4 = [
  {
    id: 'bk4-dribling',
    tema: /dribl/i,
    titulo: 'Mini baloncesto: dribling en movimiento',
    reto: '¿Puedes driblar entre los conos sin mirar el balón?',
    calentamiento: 'Botar el balón quieto con una mano y con la otra; luego caminando.',
    ejercicios: [
      'Bote con la yema de los dedos, no con la palma (6 min).',
      'Dribling caminando y trotando en línea recta (8 min).',
      'Slalom entre conos cambiando de mano (9 min).',
      'Dribling mirando al frente: el maestro muestra dedos y se dicen en voz alta (9 min).',
    ],
    juego:
      '«Roba-balón»: todos driblan en un cuadrado y tratan de tocar el balón de otro sin perder el suyo.',
    evaluacion: {
      hacer1: { que: 'Conos superados driblando', medicion: 'conteo', meta: 6 },
      hacer2: { que: 'Dribla con las dos manos y mirando al frente', medicion: 'niveles' },
      ser: { que: 'Juega sin empujar', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y bote de un balón de papel sobre el pupitre.',
    pagina: {
      titulo: 'Así se dribla',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibújate driblando.', 'Dibuja tu mano con los dedos abiertos.'],
          cuadros: ['Yo driblando', 'Mi mano'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué no hay que mirar el balón.'],
          lineas: 2,
        },
      ],
      bitacora: 'Conos que pasé driblando: ___ de 6',
    },
  },
  {
    id: 'bk4-pase',
    tema: /pase|recepci/i,
    titulo: 'Mini baloncesto: pase y recepción',
    reto: '¿Cuántos pases seguidos hace tu trío corriendo?',
    calentamiento: 'Pase de pecho en parejas quietos; recepción con las manos en «W».',
    ejercicios: [
      'Pase de pecho y pase picado (8 min).',
      'Pase por encima de la cabeza (6 min).',
      'Pases en carrera por parejas a lo largo de la cancha (9 min).',
      'Pasar al espacio donde va el compañero, no donde está (9 min).',
    ],
    juego: '«Los 10 pases»: gana el equipo que hace 10 pases sin que el rival toque el balón.',
    evaluacion: {
      hacer1: { que: 'Pases seguidos en carrera', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Elige el pase según el defensor', medicion: 'niveles' },
      ser: { que: 'Pasa a todos sus compañeros', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y pases con pelota de papel en círculo.',
    pagina: {
      titulo: 'Tres pases',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja los tres pases que aprendimos.'],
          cuadros: ['De pecho', 'Picado', 'Sobre la cabeza'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuándo conviene el pase picado.'],
          lineas: 2,
        },
      ],
      bitacora: 'Pases seguidos de mi trío: ___',
    },
  },
  {
    id: 'bk4-posiciones',
    tema: /posiciones|desplazamientos/i,
    titulo: 'Posiciones y desplazamientos en la cancha',
    reto: '¿Conoces las zonas de la cancha de básquet?',
    calentamiento: 'Desplazamientos defensivos laterales; carrera hacia atrás.',
    ejercicios: [
      'Las líneas y zonas de la cancha (6 min).',
      'Posición básica: piernas flexionadas, espalda recta (6 min).',
      'Desplazamiento defensivo sin cruzar los pies (10 min).',
      'Ataque: ocupar los lados y el centro (10 min).',
    ],
    juego: 'Mini partido 3 contra 3 a una canasta.',
    evaluacion: {
      hacer1: { que: 'Se desplaza sin cruzar los pies', medicion: 'cotejo' },
      hacer2: { que: 'Ocupa su espacio en el juego', medicion: 'niveles' },
      ser: { que: 'Respeta las reglas', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y desplazamientos laterales entre filas.',
    pagina: {
      titulo: 'La cancha de básquet',
      bloques: [
        {
          ...CANCHA,
          instrucciones: ['Colorea de azul la zona de tiro libre.', 'Encierra el aro.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuántos jugadores tiene cada equipo en la cancha.'],
          lineas: 1,
        },
      ],
      bitacora: 'Partidos jugados: ___',
    },
  },
  {
    id: 'bk4-minibasquet',
    tema: /mini baloncesto|baloncesto/i,
    titulo: 'Mini baloncesto con reglas',
    reto: 'Un partido sin pasos ni dobles.',
    calentamiento: 'Dribling libre y pases en parejas.',
    ejercicios: [
      'Repaso: dribling, pase y recepción por estaciones (12 min).',
      'Reglas: pasos, dobles y falta (8 min).',
      'Lanzamiento a la canasta desde cerca (12 min).',
    ],
    juego: 'Partidos cortos 4 contra 4 con árbitro del curso.',
    evaluacion: {
      hacer1: { que: 'Juega sin pasos ni dobles', medicion: 'niveles' },
      hacer2: { que: 'Usa dribling y pase en el partido', medicion: 'cotejo' },
      ser: { que: 'Acepta lo que cobra el árbitro', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y arbitrar jugadas dibujadas.',
    pagina: {
      titulo: 'Soy árbitro de básquet',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'Puedo caminar con el balón en las manos.',
            'Driblar, parar y volver a driblar es «dobles».',
            'Empujar al rival es falta.',
            'Puedo driblar con una mano y luego con la otra.',
            'El balón se juega con los pies.',
          ],
        },
      ],
      bitacora: 'Canastas: ___ · Pases: ___',
    },
  },
]

const G5 = [
  {
    id: 'bk5-paradas',
    tema: /parada|movimientos/i,
    titulo: 'Paradas de 1 y 2 tiempos',
    reto: '¿Paras sin hacer pasos?',
    calentamiento: 'Trote con cambios de ritmo al silbato.',
    ejercicios: [
      'Parada en 1 tiempo: los dos pies a la vez (8 min).',
      'Parada en 2 tiempos: un pie y luego el otro (8 min).',
      'Pie de pivote: girar sin despegarlo (8 min).',
      'Recibir en carrera, parar y pasar (8 min).',
    ],
    juego: 'Partido 3 contra 3: tras cada parada correcta el equipo suma un punto extra.',
    evaluacion: {
      hacer1: { que: 'Paradas correctas sin pasos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Pivotea sin despegar el pie', medicion: 'cotejo' },
      ser: { que: 'Juega en equipos mixtos con respeto', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y paradas en el pasillo.',
    pagina: {
      titulo: 'Paro y pivoteo',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tus pies en cada parada.'],
          cuadros: ['Parada en 1 tiempo', 'Parada en 2 tiempos'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué es el pie de pivote.'],
          lineas: 2,
        },
      ],
      bitacora: 'Paradas sin pasos: ___ de 10',
    },
  },
  {
    id: 'bk5-fintas',
    tema: /fintas?/i,
    titulo: 'Fintas de movimiento',
    reto: '¿Engañas al defensor antes de pasar?',
    calentamiento: '«El espejo»: uno se mueve y el otro lo imita.',
    ejercicios: [
      'Finta de pase: amagar el pase y driblar (8 min).',
      'Finta de tiro: amagar el tiro y pasar (8 min).',
      'Finta de cuerpo antes de salir driblando (8 min).',
      'Uno contra uno a una canasta (8 min).',
    ],
    juego: 'Partido: la canasta que nace de una finta vale doble.',
    evaluacion: {
      hacer1: { que: 'Supera al defensor con una finta', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Elige bien la finta', medicion: 'niveles' },
      ser: { que: 'Acepta cuando lo engañan', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y fintas sin balón.',
    pagina: {
      titulo: 'Mi finta',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu finta en 3 cuadros.'],
          cuadros: ['1. Amago', '2. El defensor se engaña', '3. Salgo'],
        },
      ],
      bitacora: 'Fintas que me salieron: ___ de 5',
    },
  },
  {
    id: 'bk5-cambios',
    tema: /cambios? de direcci/i,
    titulo: 'Cambios de dirección rápidos',
    reto: '¿Cambias de mano y de dirección sin perder el balón?',
    calentamiento: 'Carrera en zigzag entre conos, sin balón.',
    ejercicios: [
      'Cambio de mano por delante (crossover) quieto (8 min).',
      'Zigzag driblando con cambio de mano en cada cono (8 min).',
      'Apoyo fuerte del pie de afuera para girar (8 min).',
      'Cambio de dirección ante un defensor pasivo (8 min).',
    ],
    juego: '«El zorro y las gallinas»: el zorro dribla y persigue; los demás esquivan driblando.',
    evaluacion: {
      hacer1: { que: 'Cambios de mano sin perder el balón', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Cambia de dirección con el pie de afuera', medicion: 'niveles' },
      ser: { que: 'Juega con equidad en equipos mixtos', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y cambios de dirección sin balón.',
    pagina: {
      titulo: 'Mi zigzag',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Dibuja 5 conos en la cancha.',
            'Dibuja tu camino en zigzag hasta el aro.',
          ],
        },
      ],
      bitacora: 'Cambios de mano sin perder el balón: ___ de 10',
    },
  },
  {
    id: 'bk5-ataque',
    tema: /ofensiv|ataque/i,
    titulo: 'Táctica ofensiva básica',
    reto: '¿Tu equipo ocupa todos los espacios?',
    calentamiento: 'Pases en triángulo con desplazamiento.',
    ejercicios: [
      'Desmarque: alejarse del defensor y volver al balón (8 min).',
      'Pasar y cortar hacia el aro (8 min).',
      'Ocupar los espacios vacíos (8 min).',
      '3 contra 2 hacia la canasta (8 min).',
    ],
    juego: 'Partido 4 contra 4: la canasta vale si tocaron el balón 3 jugadores.',
    evaluacion: {
      hacer1: { que: 'Se desmarca para recibir', medicion: 'niveles' },
      hacer2: { que: 'Pasa y corta al aro', medicion: 'cotejo' },
      ser: { que: 'Se comunica con su equipo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y jugadas con fichas.',
    pagina: {
      titulo: 'Pasar y cortar',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Dibuja a 3 compañeros con círculos.',
            'Dibuja el pase con una línea.',
            'Dibuja el corte al aro con una flecha.',
          ],
        },
      ],
      bitacora: 'Canastas de mi equipo: ___',
    },
  },
]

const G6 = [
  {
    id: 'bk6-ofensivo',
    tema: /ofensivos?$|sistemas de juego ofens/i,
    titulo: 'Sistemas de juego ofensivos',
    reto: 'Abrir la cancha, pasar rápido y desmarcarse.',
    calentamiento: 'Pases en movimiento en «ocho».',
    ejercicios: [
      'Abrir la cancha: dos en los lados, uno arriba, dos abajo (8 min).',
      'Circulación rápida del balón (8 min).',
      'Pasar y cortar, reemplazar al que cortó (8 min).',
      '5 contra 0 y luego 5 contra 5 (8 min).',
    ],
    juego: 'Partido: la canasta vale doble si se ve el sistema.',
    evaluacion: {
      hacer1: { que: 'Ocupa su lugar en el sistema', medicion: 'cotejo' },
      hacer2: { que: 'Circula el balón rápido', medicion: 'niveles' },
      ser: { que: 'Coopera sin buscar el lucimiento', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y el sistema con fichas.',
    pagina: {
      titulo: 'Nuestro sistema de ataque',
      bloques: [
        {
          ...CANCHA,
          instrucciones: [
            'Dibuja a tus 5 compañeros en su lugar.',
            'Escribe el nombre de cada uno.',
          ],
        },
      ],
      bitacora: 'Veces que usamos el sistema: ___',
    },
  },
  {
    id: 'bk6-defensa',
    tema: /defensiv/i,
    titulo: 'Tácticas defensivas: individual y zona',
    reto: '¿Tu equipo cierra los espacios al rival?',
    calentamiento: 'Desplazamientos defensivos y reacción al silbato.',
    ejercicios: [
      'Defensa individual: cada uno marca a uno (8 min).',
      'Defensa en zona: cada uno cuida un espacio (8 min).',
      'Hablar en defensa: «tengo», «cambio», «ayuda» (8 min).',
      'Partido comparando las dos defensas (8 min).',
    ],
    juego: 'Partido con cambio de defensa cada 3 minutos.',
    evaluacion: {
      hacer1: { que: 'Mantiene su marca o su zona', medicion: 'niveles' },
      hacer2: { que: 'Habla con su equipo al defender', medicion: 'cotejo' },
      ser: { que: 'Defiende sin faltas', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y comparar defensas en la pizarra.',
    pagina: {
      titulo: 'Individual o zona',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el cuadro con tus palabras.'],
          columnas: ['', 'Individual', 'Zona'],
          filas: [
            ['¿A quién cuido?', '', ''],
            ['¿Cuándo conviene?', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué palabras usamos para hablar en defensa.'],
          lineas: 2,
        },
      ],
      bitacora: 'Balones recuperados: ___',
    },
  },
  {
    id: 'bk6-sistemas',
    tema: /sistemas y t[aá]ctica|sistemas de juego, t[aá]ctica/i,
    titulo: 'Sistemas y táctica ofensiva y defensiva',
    reto: 'Atacar con sistema, defender con orden.',
    calentamiento: 'Rondo de pases con defensor.',
    ejercicios: [
      'Transición: de atacar a defender en 3 segundos (8 min).',
      'Ataque con sistema contra defensa en zona (12 min).',
      'Ataque contra defensa individual (12 min).',
    ],
    juego: 'Partido 5 contra 5 con tiempo muerto obligatorio para ajustar.',
    evaluacion: {
      hacer1: { que: 'Aplica el sistema del equipo', medicion: 'niveles' },
      hacer2: { que: 'Vuelve a defender a tiempo', medicion: 'cotejo' },
      ser: { que: 'Acepta el rol que le toca', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y plan de juego en la pizarra.',
    pagina: {
      titulo: 'Plan de juego',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Completa el plan de tu equipo.'],
          rotulos: ['Cómo atacamos:', 'Cómo defendemos:', 'Qué hacemos al perder el balón:'],
          lineas: 3,
        },
      ],
      bitacora: 'Veces que cumplimos el plan: ___',
    },
  },
  {
    id: 'bk6-campeonato',
    tema: /campeonato|organizaci|baloncesto|b[aá]squet/i,
    titulo: 'Organizamos un campeonato',
    reto: 'El curso organiza su propio campeonato de básquet.',
    calentamiento: 'Lo dirigen los capitanes de cada equipo.',
    ejercicios: [
      'Armar equipos parejos y mixtos (6 min).',
      'Roles: árbitros, anotadores, cronometristas (6 min).',
      'Primera fecha del campeonato (20 min).',
    ],
    juego: 'Partidos del campeonato con árbitros del curso.',
    evaluacion: {
      hacer1: { que: 'Juega aplicando sistema y reglas', medicion: 'niveles' },
      hacer2: { que: 'Cumple su rol en la organización', medicion: 'cotejo' },
      ser: { que: 'Juego limpio', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y armar el fixture en el aula.',
    pagina: {
      titulo: 'El fixture del campeonato',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Escribe los partidos: todos juegan contra todos.',
            'Anota los resultados.',
          ],
          columnas: ['Fecha', 'Equipo', 'contra', 'Resultado'],
          filas: [
            ['1', '', '', ''],
            ['1', '', '', ''],
            ['2', '', '', ''],
            ['2', '', '', ''],
            ['3', '', '', ''],
            ['3', '', '', ''],
          ],
        },
      ],
      bitacora: 'Partidos de mi equipo: ___ · Ganados: ___',
    },
  },
]

export const GUIAS_BALONCESTO = { 4: G4, 5: G5, 6: G6 }
