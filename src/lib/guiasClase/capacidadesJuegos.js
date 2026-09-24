import { MOLDES } from './moldes.js'

/**
 * Capacidades físicas y juegos · Ed. Física Primaria 4°, 5° y 6° (1.er trimestre).
 *
 * Planes y Programas de Primaria 2023:
 *   4° · Ejercicios físicos: capacidades condicionales, coordinativas y
 *        flexibilidad; juegos de control y conciencia corporal.
 *   5° · Capacidades condicionales (resistencia, velocidad, fuerza y
 *        flexibilidad) y coordinativas, en juegos cooperativos.
 *   6° · Equilibrio estático y dinámico en actividades físicas y pre-deportivas.
 *
 * LAS MEDICIONES SON DEL ESTUDIANTE CONTRA SÍ MISMO. En la evaluación física se
 * anota la marca de hoy para compararla con la del próximo trimestre, nunca
 * con la de los compañeros ni con tablas: las tablas son de otros países y de
 * otra altura (docs/INVESTIGACION-BATERIAS-FISICAS-PRIMARIA.md).
 *
 * Los juegos tradicionales y cooperativos (salto de cuerda, la pisada, rescate
 * de territorio) van aparte, en su propia familia.
 */
export const FAMILIA_CAPACIDADES = {
  id: 'capacidades',
  nombre: 'Capacidades físicas',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas:
    /capacidades|ejercicios f[ií]sicos|fuerza explosiva|^equilibrio|equilibrio din|velocidad de reacci|coordinativas|evaluaci[oó]n f[ií]sica/i,
  molde: MOLDES.deportes,
}

export const FAMILIA_JUEGOS = {
  id: 'juegos',
  nombre: 'Juegos tradicionales y cooperativos',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5],
  temas: /juego tradicional|salto de cuerda|pisada|rescate|juegos cooperativos/i,
  molde: MOLDES.deportes,
}

const CAP_4 = [
  {
    id: 'ca4-circuito',
    tema: /condicionales y coord|ejercicios f[ií]sicos|flexibilidad|control/i,
    titulo: 'Capacidades condicionales, coordinativas y flexibilidad',
    reto: '¿Completas las 4 estaciones del circuito?',
    calentamiento: 'Trote suave, movilidad articular y juego de persecución corto.',
    ejercicios: [
      'Estación fuerza: saltos a pies juntos sobre una línea (8 min).',
      'Estación velocidad: carreras de 10 m (8 min).',
      'Estación coordinación: saltar la soga baja con un pie (8 min).',
      'Estación flexibilidad: tocar la punta de los pies sin doblar rodillas (8 min).',
    ],
    juego:
      '«Conciencia corporal»: con los ojos cerrados, tocar la parte del cuerpo que nombra el maestro.',
    evaluacion: {
      hacer1: { que: 'Completa las 4 estaciones', medicion: 'cotejo' },
      hacer2: { que: 'Ejecuta bien cada ejercicio', medicion: 'niveles' },
      ser: { que: 'Espera su turno en cada estación', medicion: 'cotejo' },
    },
    lluvia: 'Circuito adaptado en el aula: sentadillas, equilibrio en un pie y estiramientos.',
    pagina: {
      titulo: 'Mi circuito',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué capacidad trabajaste en cada estación.'],
          columnas: ['Estación', 'Ejercicio', '¿Qué capacidad?'],
          filas: [
            ['1', 'Saltos a pies juntos', ''],
            ['2', 'Carrera de 10 m', ''],
            ['3', 'Saltar la soga con un pie', ''],
            ['4', 'Tocar la punta de los pies', ''],
          ],
        },
      ],
      bitacora: 'Estaciones completas: ___ de 4',
    },
  },
  {
    id: 'ca4-fuerza',
    tema: /fuerza/i,
    titulo: 'Fuerza explosiva en piernas y brazos',
    reto: '¿Cuánto saltas a pies juntos desde parado?',
    calentamiento: 'Saltitos, rodillas arriba y movilidad de hombros.',
    ejercicios: [
      'Salto horizontal a pies juntos, 3 intentos (8 min).',
      'Salto vertical tocando una marca en la pared (8 min).',
      'Lanzar un balón con las dos manos desde el pecho (8 min).',
      '«Tira y afloja» con soga, por equipos parejos (8 min).',
    ],
    juego: '«La cinchada»: juego tradicional de fuerza por equipos mixtos.',
    evaluacion: {
      hacer1: { que: 'Mejor salto horizontal (contra él mismo)', medicion: 'niveles' },
      hacer2: { que: 'Salta con impulso de brazos', medicion: 'cotejo' },
      ser: { que: 'Juega limpio en la cinchada', medicion: 'cotejo' },
    },
    lluvia: 'Saltos a pies juntos medidos en el pasillo.',
    pagina: {
      titulo: 'Mis saltos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tus 3 saltos.', 'Encierra el mejor.'],
          columnas: ['Salto 1', 'Salto 2', 'Salto 3'],
          filas: [['___ cm', '___ cm', '___ cm']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué haces con los brazos para saltar más.'],
          lineas: 2,
        },
      ],
      bitacora: 'Mi mejor salto a pies juntos: ___ cm',
    },
  },
  {
    id: 'ca4-equilibrio',
    tema: /equilibrio/i,
    titulo: 'Equilibrio dinámico',
    reto: '¿Cruzas la línea sin salirte con un libro en la cabeza?',
    calentamiento: 'Caminar sobre una línea hacia adelante, atrás y de lado.',
    ejercicios: [
      'Equilibrio en un pie, con los ojos abiertos y cerrados (6 min).',
      'Caminar sobre una línea o un banco bajo (8 min).',
      'Caminar sobre la línea con un objeto en la cabeza (9 min).',
      'Circuito de equilibrio con obstáculos bajos (9 min).',
    ],
    juego:
      '«Las garzas»: al silbato todos quedan en un pie; el que se cae ayuda a cuidar a los demás.',
    evaluacion: {
      hacer1: { que: 'Segundos en un pie', medicion: 'conteo', meta: 20 },
      hacer2: { que: 'Recorre el circuito sin salirse', medicion: 'niveles' },
      ser: { que: 'Paciencia y concentración', medicion: 'cotejo' },
    },
    lluvia: 'Equilibrio en un pie junto al pupitre.',
    pagina: {
      titulo: 'Mi equilibrio',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Cuenta los segundos en un pie.'],
          columnas: ['', 'Pie derecho', 'Pie izquierdo'],
          filas: [
            ['Ojos abiertos', '', ''],
            ['Ojos cerrados', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué es más difícil con los ojos cerrados.'],
          lineas: 2,
        },
      ],
      bitacora: 'Segundos en un pie: ___',
    },
  },
  {
    id: 'ca4-ritmo',
    tema: /ritmo/i,
    titulo: 'Coordinación y ritmo con música boliviana',
    reto: '¿Mueves brazos y piernas al compás de la música?',
    calentamiento: 'Caminar al ritmo de la música y aplaudir en el tiempo fuerte.',
    ejercicios: [
      'Palmas y pasos al compás de una cueca o un huayño (8 min).',
      'Secuencia de 4 movimientos repetida al ritmo (8 min).',
      'Por grupos: crear una secuencia de 8 tiempos (8 min).',
      'Presentar la secuencia al curso (8 min).',
    ],
    juego: '«Estatuas musicales» con música folclórica.',
    evaluacion: {
      hacer1: { que: 'Sigue el compás de la música', medicion: 'niveles' },
      hacer2: { que: 'Coordina brazos y piernas', medicion: 'cotejo' },
      ser: { que: 'Valora la música de su cultura', medicion: 'cotejo' },
    },
    lluvia: 'La secuencia se ensaya en el aula.',
    pagina: {
      titulo: 'Mi secuencia de 8 tiempos',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué haces en cada tiempo.'],
          columnas: ['1', '2', '3', '4', '5', '6', '7', '8'],
          filas: [['', '', '', '', '', '', '', '']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe el nombre de la música que usamos.'],
          lineas: 1,
        },
      ],
      bitacora: 'Veces que hice la secuencia sin error: ___',
    },
  },
  {
    id: 'ca4-reaccion',
    tema: /reacci|bandera/i,
    titulo: 'Velocidad de reacción: el juego de la bandera',
    reto: '¿Quién reacciona primero a la señal?',
    calentamiento: 'Trote; al silbato, cambiar de dirección.',
    ejercicios: [
      'Salidas a una señal que se oye (silbato) (8 min).',
      'Salidas a una señal que se ve (mano del maestro) (8 min).',
      'Salidas desde posiciones distintas: sentado, echado, de espaldas (8 min).',
      'Parejas: atrapar una regla que el compañero suelta (8 min).',
    ],
    juego:
      'El juego de la bandera: cada jugador tiene un número; al oírlo, corre a robar la bandera.',
    evaluacion: {
      hacer1: { que: 'Reacciona a señales que ve y que oye', medicion: 'niveles' },
      hacer2: { que: 'Decide rápido en el juego de la bandera', medicion: 'cotejo' },
      ser: { que: 'Respeta las reglas del juego', medicion: 'cotejo' },
    },
    lluvia: 'El juego de la regla en el aula y la página del cuadernillo.',
    pagina: {
      titulo: 'Mi reacción',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Anota en qué número atrapaste la regla.',
            'Número más bajo = más rápido.',
          ],
          columnas: ['Intento 1', 'Intento 2', 'Intento 3'],
          filas: [['', '', '']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe a qué señal reaccionas más rápido: la que ves o la que oyes.'],
          lineas: 2,
        },
      ],
      bitacora: 'Banderas que gané: ___',
    },
  },
]

const CAP_5 = [
  {
    id: 'ca5-circuito',
    tema: /condicionales|ejercicios f[ií]sicos/i,
    titulo: 'Capacidades condicionales: resistencia, velocidad, fuerza y flexibilidad',
    reto: 'Cuatro capacidades, cuatro estaciones: ¿en cuál eres más fuerte?',
    calentamiento: 'Trote suave con la prueba del habla; movilidad articular.',
    ejercicios: [
      'Resistencia: 3 minutos de trote sin parar (8 min).',
      'Velocidad: carreras de 20 m (8 min).',
      'Fuerza: sentadillas y flexiones de brazos apoyando rodillas (8 min).',
      'Flexibilidad: estiramientos sostenidos 15 segundos (8 min).',
    ],
    juego: 'Juego cooperativo: el equipo suma las repeticiones de todos.',
    evaluacion: {
      hacer1: { que: 'Completa las 4 estaciones', medicion: 'cotejo' },
      hacer2: { que: 'Ejecuta con buena técnica', medicion: 'niveles' },
      ser: { que: 'Coopera con su equipo', medicion: 'cotejo' },
    },
    lluvia: 'Circuito adaptado en el aula.',
    pagina: {
      titulo: 'Mis capacidades',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tu marca en cada estación.'],
          columnas: ['Capacidad', 'Ejercicio', 'Mi marca'],
          filas: [
            ['Resistencia', 'Trote', '___ min'],
            ['Velocidad', '20 m', '___ s'],
            ['Fuerza', 'Sentadillas', '___'],
            ['Flexibilidad', 'Tocar los pies', 'sí / casi / no'],
          ],
        },
      ],
      bitacora: 'La capacidad que más me cuesta: ___',
    },
  },
  {
    id: 'ca5-cooperativos',
    tema: /cooperativ/i,
    titulo: 'Capacidades en juegos cooperativos',
    reto: 'Nadie gana solo: el equipo llega junto.',
    calentamiento: 'Juego del nudo humano.',
    ejercicios: [
      'Carrera de ciempiés: el equipo tomado de los hombros (8 min).',
      'Transportar un balón entre dos sin usar las manos (8 min).',
      'Relevos donde cada uno lleva a un compañero de la mano (8 min).',
      'Reto de flexibilidad en parejas (8 min).',
    ],
    juego: '«Islas»: todo el equipo debe caber en aros que se van quitando.',
    evaluacion: {
      hacer1: { que: 'Participa en todos los retos', medicion: 'cotejo' },
      hacer2: { que: 'Aporta su capacidad al equipo', medicion: 'niveles' },
      ser: { que: 'Ayni: ayuda a quien lo necesita', medicion: 'cotejo' },
    },
    lluvia: 'Retos cooperativos en el aula.',
    pagina: {
      titulo: 'Mi equipo coopera',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: [
            '¿Qué reto fue el más difícil?',
            '¿Cómo ayudé a mi equipo?',
            '¿Qué es el ayni?',
          ],
          lineas: 3,
        },
      ],
      bitacora: 'Retos que logró mi equipo: ___',
    },
  },
  {
    id: 'ca5-flexibilidad',
    tema: /flexibilidad|coordinativas/i,
    titulo: 'Flexibilidad y coordinación',
    reto: '¿Llegas más lejos al final de la clase que al principio?',
    calentamiento: 'Movilidad articular y trote suave.',
    ejercicios: [
      'Medir la flexibilidad sentado con una regla (6 min).',
      'Estiramientos sostenidos, sin rebotes (10 min).',
      'Coordinación: saltar la soga con distintos pasos (8 min).',
      'Volver a medir la flexibilidad (8 min).',
    ],
    juego: '«El espejo»: movimientos lentos de flexibilidad en parejas.',
    evaluacion: {
      hacer1: { que: 'Mejora su flexibilidad en la clase', medicion: 'niveles' },
      hacer2: { que: 'Estira sin rebotes', medicion: 'cotejo' },
      ser: { que: 'Paciencia con su cuerpo', medicion: 'cotejo' },
    },
    lluvia: 'Estiramientos sentados en el aula.',
    pagina: {
      titulo: 'Mi flexibilidad',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota cuántos centímetros llegas.'],
          columnas: ['', 'Al inicio', 'Al final'],
          filas: [['Sentado, manos hacia los pies', '___ cm', '___ cm']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué no hay que estirar con rebotes.'],
          lineas: 2,
        },
      ],
      bitacora: 'Centímetros que mejoré: ___',
    },
  },
]

const CAP_6 = [
  {
    id: 'ca6-equilibrio',
    tema: /equilibrio est[aá]tico, din|equilibrio y gimnasia|pre-deportivas/i,
    titulo: 'Equilibrio estático y dinámico en actividades pre-deportivas',
    reto: 'Equilibrio quieto y en movimiento: ¿cuál te cuesta más?',
    calentamiento: 'Trote con cambios de dirección; pausa de agua.',
    ejercicios: [
      'Equilibrio estático: avión, flamenco, sobre una línea (8 min).',
      'Equilibrio dinámico: caminar sobre un banco bajo (8 min).',
      'Equilibrio con balón: botar en un pie (8 min).',
      'Hidratación antes, durante y después (8 min, con los ejercicios).',
    ],
    juego: '«Las garzas con balón»: en un pie, pasarse un balón en círculo.',
    evaluacion: {
      hacer1: { que: 'Segundos de equilibrio estático', medicion: 'conteo', meta: 30 },
      hacer2: { que: 'Equilibrio dinámico sin caerse', medicion: 'niveles' },
      ser: { que: 'Se hidrata sin que se lo recuerden', medicion: 'cotejo' },
    },
    lluvia: 'Equilibrios en el aula.',
    pagina: {
      titulo: 'Quieto o en movimiento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el cuadro.'],
          columnas: ['', 'Estático', 'Dinámico'],
          filas: [
            ['Un ejemplo', '', ''],
            ['Mi marca', '___ s', '¿me caí?'],
          ],
        },
      ],
      bitacora: 'Segundos en equilibrio estático: ___',
    },
  },
  {
    id: 'ca6-avanzado',
    tema: /avanzado|propiocep/i,
    titulo: 'Equilibrio avanzado y percepción del cuerpo',
    reto: '¿Mantienes el equilibrio con los ojos cerrados?',
    calentamiento: 'Juego de conciencia corporal: tocar partes del cuerpo sin mirar.',
    ejercicios: [
      'Equilibrio en un pie con los ojos cerrados (6 min).',
      'Equilibrio sobre superficie blanda: colchoneta o chompa doblada (8 min).',
      'Equilibrio con un compañero que empuja suave (9 min).',
      'Circuito de equilibrio a baja altura (9 min).',
    ],
    juego: '«La cuerda floja»: recorrer una soga en el suelo con los ojos cerrados y un guía.',
    evaluacion: {
      hacer1: { que: 'Segundos con los ojos cerrados', medicion: 'conteo', meta: 15 },
      hacer2: { que: 'Recupera el equilibrio sin caerse', medicion: 'niveles' },
      ser: { que: 'Guía con cuidado al compañero', medicion: 'cotejo' },
    },
    lluvia: 'Equilibrios en el aula.',
    pagina: {
      titulo: 'Sin mirar',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Cuenta los segundos en un pie.'],
          columnas: ['', 'Ojos abiertos', 'Ojos cerrados'],
          filas: [['Segundos', '', '']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué partes del cuerpo te ayudan a no caerte.'],
          lineas: 2,
        },
      ],
      bitacora: 'Segundos con los ojos cerrados: ___',
    },
  },
  {
    id: 'ca6-evaluacion',
    tema: /evaluaci[oó]n f[ií]sica/i,
    titulo: 'Evaluación física global: me comparo conmigo',
    reto: 'Tu marca de hoy será la que superes el próximo trimestre.',
    calentamiento: 'Calentamiento completo dirigido por estudiantes.',
    ejercicios: [
      'Flexibilidad: sentado, manos hacia los pies, con regla (8 min).',
      'Fuerza: salto horizontal a pies juntos (8 min).',
      'Fuerza de brazos: flexiones apoyando rodillas en 30 segundos (8 min).',
      'Resistencia: minutos de trote sin parar, con la prueba del habla (8 min).',
    ],
    juego: 'Juego libre elegido por el curso.',
    evaluacion: {
      hacer1: { que: 'Completa las 4 pruebas', medicion: 'cotejo' },
      hacer2: { que: 'Ejecuta cada prueba con buena técnica', medicion: 'niveles' },
      ser: { que: 'Se compara consigo mismo, no con otros', medicion: 'cotejo' },
    },
    lluvia: 'Flexibilidad y fuerza de brazos en el aula; la resistencia otro día.',
    pagina: {
      titulo: 'Mis marcas del trimestre',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota tu marca de hoy.', 'El próximo trimestre anotarás la nueva.'],
          columnas: ['Prueba', 'Hoy', 'Próximo trimestre'],
          filas: [
            ['Flexibilidad', '___ cm', '___ cm'],
            ['Salto a pies juntos', '___ cm', '___ cm'],
            ['Flexiones en 30 s', '', ''],
            ['Minutos de trote', '', ''],
          ],
        },
      ],
      bitacora: 'La prueba que quiero mejorar: ___',
    },
  },
]

const JUEGOS_4 = [
  {
    id: 'ju4-cuerda',
    tema: /cuerda|juego tradicional/i,
    titulo: 'Juego tradicional: el salto de cuerda grupal',
    reto: '¿Cuántos saltan juntos sin que la cuerda se detenga?',
    calentamiento: 'Saltitos en el sitio y con cuerda individual.',
    ejercicios: [
      'Entrar a la cuerda que gira sin tocarla (8 min).',
      'Saltar 5 veces y salir (8 min).',
      'Entrar de a dos, luego de a tres (8 min).',
      'Rimas tradicionales para saltar al ritmo (8 min).',
    ],
    juego: '«La cuerda más larga»: el equipo que más salta a la vez gana.',
    evaluacion: {
      hacer1: { que: 'Saltos seguidos en la cuerda grupal', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Entra y sale sin detener la cuerda', medicion: 'cotejo' },
      ser: { que: 'Gira la cuerda para los demás con paciencia', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y aprender rimas de salto en el aula.',
    pagina: {
      titulo: 'Juegos de mi familia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: [
            'Pregunta en tu casa a qué jugaban de niños.',
            'Escribe lo que te contaron.',
          ],
          rotulos: ['El juego:', '¿Cómo se juega?', '¿Quién me lo contó?'],
          lineas: 3,
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe una rima para saltar la cuerda.'],
          lineas: 2,
        },
      ],
      bitacora: 'Saltos seguidos en la cuerda: ___',
    },
  },
]

const JUEGOS_5 = [
  {
    id: 'ju5-pisada',
    tema: /pisada/i,
    titulo: 'Juego: la pisada en equipo',
    reto: 'Tu equipo protege a sus integrantes y conquista el campo.',
    calentamiento: 'Juegos de persecución cortos.',
    ejercicios: [
      'Reglas de la pisada: pisar la sombra o la línea del rival sin empujar (6 min).',
      'Pisada individual por parejas (8 min).',
      'Pisada por equipos: defensa y ataque (10 min).',
      'Cada equipo acuerda una táctica (8 min).',
    ],
    juego: 'La pisada en equipo, con cambio de táctica en el medio tiempo.',
    evaluacion: {
      hacer1: { que: 'Participa en ataque y defensa', medicion: 'cotejo' },
      hacer2: { que: 'Aplica la táctica del equipo', medicion: 'niveles' },
      ser: { que: 'Juega sin empujar', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y juegos tradicionales de mesa.',
    pagina: {
      titulo: 'La táctica de mi equipo',
      bloques: [
        {
          tipo: 'campo',
          instrucciones: ['Dibuja a tu equipo con círculos.', 'Dibuja con flechas cómo atacan.'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe la regla más importante de la pisada.'],
          lineas: 2,
        },
      ],
      bitacora: 'Pisadas que logré: ___',
    },
  },
  {
    id: 'ju5-rescate',
    tema: /rescate|territorio|cooperativ/i,
    titulo: 'Juegos cooperativos: rescate de territorio',
    reto: 'Nadie se queda atrás: el equipo rescata a todos.',
    calentamiento: 'Nudo humano y juegos de confianza.',
    ejercicios: [
      'Reglas: los atrapados se rescatan tocándoles la mano (6 min).',
      'Rescate por equipos (10 min).',
      'Pausa para acordar una estrategia (6 min).',
      'Segunda ronda con la estrategia (10 min).',
    ],
    juego: 'Rescate de territorio con todo el curso.',
    evaluacion: {
      hacer1: { que: 'Rescata a sus compañeros', medicion: 'cotejo' },
      hacer2: { que: 'Aporta a la estrategia del equipo', medicion: 'niveles' },
      ser: { que: 'Ayni: apoyo mutuo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y un juego cooperativo en el aula.',
    pagina: {
      titulo: 'Nuestra estrategia',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: ['¿Cuál fue nuestra estrategia?', '¿Funcionó? ¿Por qué?', '¿A quién rescaté?'],
          lineas: 3,
        },
      ],
      bitacora: 'Compañeros que rescaté: ___',
    },
  },
]

export const GUIAS_CAPACIDADES = { 4: CAP_4, 5: CAP_5, 6: CAP_6 }
export const GUIAS_JUEGOS = { 4: JUEGOS_4, 5: JUEGOS_5 }
