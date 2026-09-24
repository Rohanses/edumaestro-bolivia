/**
 * Voleibol · Ed. Física Primaria 4°, 5° y 6°: la guía del maestro y la página
 * del cuadernillo de cada clase.
 *
 * DE DÓNDE SALE. El contenido y el perfil de salida de cada grado son los de
 * los Planes y Programas de Primaria 2023 (2.º trimestre); el tema de cada clase
 * es el que el maestro elige en su PDC; el reparto de 80 minutos (56 cancha ·
 * 24 aula) es el de la familia «deportes», decidido con el usuario el
 * 24-09-2026. El borrador revisado está en docs/guias-clase/VOLEIBOL-4-6.md.
 *
 * La progresión es la de la norma: 4° aprende el gesto, 5° lo ubica en la
 * cancha, 6° lo organiza en equipo.
 *
 * LAS CONSIGNAS DEL ESTUDIANTE van en frases cortas, un paso por línea y de
 * tú: lo pidió el usuario, y quien las lee tiene 9 años.
 *
 * Cada página del cuadernillo se arma con bloques (ver cuadernilloPdf.js):
 *   cuadros · cancha · tabla · sopa · vf · lineas
 */

import { MOLDES } from './moldes.js'

export const FAMILIA_VOLEIBOL = {
  id: 'voleibol',
  nombre: 'Voleibol',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  // Un tema es de esta familia si habla de vóley. «Saques: fuerza y dirección»
  // (5°) es de vóley aunque no lo diga, pero «saque» suelto no basta: el tenis
  // de mesa también saca, y ése dice «Tenis de mesa: servicio (saque)».
  temas: /v[oó]le[iy]|voleo|mini v[oó]ley|^saques?:/i,
  molde: MOLDES.deportes,
}

const G4 = [
  {
    id: 'vo4-saque',
    tema: /saque/i,
    titulo: 'El saque bajo',
    reto: '¿Quién logra pasar el balón por encima de la cuerda 3 veces seguidas?',
    calentamiento:
      'Movilidad de hombro y muñeca. En parejas, lanzar y atrapar el balón con una mano balanceando el brazo como péndulo.',
    ejercicios: [
      'Sin balón: agarre, pie contrario adelante y péndulo del brazo (5 min).',
      'Saque contra la pared a 3 m, golpeando con la palma firme (8 min).',
      'Saque en parejas a 4-5 m, sin cuerda (9 min).',
      'Saque por encima de la cuerda desde media cancha: 10 intentos cada uno (10 min).',
    ],
    juego:
      '«Bombardeo»: dos equipos sacan a la vez; gana el que deja más balones en el campo contrario.',
    evaluacion: {
      hacer1: { que: 'Saques que pasan la cuerda', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Saca en el juego desde detrás de la línea', medicion: 'cotejo' },
      ser: { que: 'Espera su turno y alienta a su equipo', medicion: 'cotejo' },
    },
    lluvia: 'El dibujo del cuadernillo y un «saque en seco» con un globo o un balón de papel.',
    pagina: {
      titulo: 'Así se saca',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja en cada cuadro un paso del saque.',
            'Cuadro 1: cómo tomas el balón.',
            'Cuadro 2: el brazo que va hacia atrás.',
            'Cuadro 3: la mano que golpea el balón.',
          ],
          cuadros: ['1. Tomo el balón', '2. Llevo el brazo atrás', '3. Golpeo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe con qué parte de la mano golpeas el balón.'],
          lineas: 2,
        },
      ],
      bitacora: 'Saques que pasaron la cuerda: ___ de 10',
    },
  },
  {
    id: 'vo4-voleo',
    tema: /dedos|antebrazo/i,
    titulo: 'Voleo de dedos y antebrazo',
    reto: '¿Cuántos toques seguidos logra tu pareja sin que el balón toque el suelo?',
    calentamiento:
      'Desplazamientos laterales. Posición de espera: piernas flexionadas y brazos adelante. «El triángulo» con los dedos.',
    ejercicios: [
      'Autopase de dedos, lanzando el balón hacia arriba (8 min).',
      'Antebrazo: la «tabla» de brazos juntos para recibir un balón lanzado suave (8 min).',
      'Parejas: uno lanza, el otro devuelve de dedos o de antebrazo según la altura (8 min).',
      'Recibo de antebrazo y me levanto el balón de dedos (8 min).',
    ],
    juego: '«El balón no cae»: tríos que cuentan pases seguidos; gana el mejor récord.',
    evaluacion: {
      hacer1: { que: 'Voleos de dedos seguidos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Elige bien dedos o antebrazo según el balón', medicion: 'niveles' },
      ser: { que: 'Coopera con su pareja', medicion: 'cotejo' },
    },
    lluvia: 'El cuadro del cuadernillo y voleo con globos en el aula.',
    pagina: {
      titulo: '¿Dedos o antebrazo?',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: [
            'Mira cómo viene el balón.',
            'Escribe «dedos» o «antebrazo» en cada fila.',
          ],
          columnas: ['Cómo viene el balón', '¿Con qué lo toco?'],
          filas: [
            ['Alto, por encima de mi cabeza', ''],
            ['Bajo, a la altura de mi cintura', ''],
            ['Rápido y fuerte', ''],
            ['Suave y alto', ''],
          ],
        },
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tus manos formando el triángulo del voleo de dedos.'],
          cuadros: ['Mis manos en triángulo'],
        },
      ],
      bitacora: 'Voleos de dedos seguidos: ___',
    },
  },
  {
    id: 'vo4-fundamentos',
    tema: /fundamentos|fases|voleo alto|alto,? bajo/i,
    titulo: 'Fundamentos del mini vóley: voleo alto, bajo y saque',
    reto: 'Saque, recepción y pase: ¿puede tu equipo hacer los tres sin fallar?',
    calentamiento:
      'Juego de reacción: el maestro dice «alto» o «bajo» y todos toman la posición de voleo que corresponde.',
    ejercicios: [
      'Estación 1: saque bajo (8 min).',
      'Estación 2: voleo alto contra la pared (8 min).',
      'Estación 3: antebrazo en parejas (8 min).',
      'Estación 4: saque, recepción y pase en tríos (8 min).',
    ],
    juego:
      'Mini vóley 3 contra 3 en media cancha: el balón se toca 2 veces en tu campo antes de pasarlo.',
    evaluacion: {
      hacer1: { que: 'Hace la secuencia saque, recepción y pase', medicion: 'cotejo' },
      hacer2: { que: 'Aplica los 2 toques en el juego', medicion: 'niveles' },
      ser: { que: 'Respeta las reglas del juego', medicion: 'cotejo' },
    },
    lluvia: 'La sopa de letras y representar las fases con fichas en una cancha dibujada.',
    pagina: {
      titulo: 'Las palabras del vóley',
      bloques: [
        {
          tipo: 'sopa',
          instrucciones: ['Busca las 8 palabras.', 'Enciérralas con tu lápiz.'],
          palabras: ['SAQUE', 'VOLEO', 'ANTEBRAZO', 'RED', 'PUNTO', 'EQUIPO', 'DEDOS', 'PASE'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe en orden lo que pasa en una jugada.'],
          rotulos: ['1. Primero', '2. Después', '3. Al final'],
          lineas: 3,
        },
      ],
      bitacora: 'Secuencia saque, recepción y pase: la logré ___ veces',
    },
  },
  {
    id: 'vo4-torneo',
    tema: /torneo/i,
    titulo: 'Mini torneo de vóley: cooperación y normas',
    reto: 'Gana el equipo que más rote y mejor respete, no sólo el que más puntos haga.',
    calentamiento: 'Repaso rápido de saque y voleo en parejas.',
    ejercicios: [
      'Torneo relámpago 3 contra 3, partidos de 6 min.',
      'Cada punto ganado, el equipo rota; todos sacan al menos una vez.',
    ],
    juego: 'Final entre los dos equipos con más «puntos de juego limpio».',
    evaluacion: {
      hacer1: { que: 'Saque válido en partido', medicion: 'cotejo' },
      hacer2: { que: 'Juega usando las técnicas del mes', medicion: 'niveles' },
      ser: { que: 'Juego limpio y ayni', medicion: 'cotejo' },
    },
    lluvia: 'La ficha del torneo y escribir y votar el reglamento del curso.',
    pagina: {
      titulo: 'Mi torneo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: ['¿Con quién jugué?', '¿Qué hice bien?', '¿Qué quiero mejorar?'],
          lineas: 3,
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe 3 reglas de juego limpio para nuestro torneo.'],
          rotulos: ['Regla 1', 'Regla 2', 'Regla 3'],
          lineas: 3,
        },
      ],
      bitacora: 'Partidos jugados: ___ · Saques válidos: ___',
    },
  },
]

const G5 = [
  {
    id: 'vo5-rotacion',
    tema: /rotaci[oó]n|posiciones y rot/i,
    titulo: 'Posiciones y rotación',
    reto: '¿Puede tu equipo rotar las 6 posiciones sin equivocarse?',
    calentamiento:
      'Carrera por zonas: el maestro dice un número del 1 al 6 y todos corren a esa zona marcada en la cancha.',
    ejercicios: [
      'Las 6 zonas en la cancha con conos y números (6 min).',
      'Rotación sin balón, en el sentido de las agujas del reloj (8 min).',
      'Voleo en tríos, yendo a la zona que dice el maestro (9 min).',
      'Rotar después de cada saque ganado, primero sin balón y luego con balón (9 min).',
    ],
    juego: 'Mini partido 4 contra 4: el equipo que rota mal pierde el punto.',
    evaluacion: {
      hacer1: { que: 'Rota correctamente', medicion: 'cotejo' },
      hacer2: { que: 'Ocupa su zona durante el juego', medicion: 'niveles' },
      ser: { que: 'Ayuda al compañero que se confunde', medicion: 'cotejo' },
    },
    lluvia: 'La cancha del cuadernillo y rotación con 6 sillas en el aula.',
    pagina: {
      titulo: 'Las zonas de la cancha',
      bloques: [
        {
          tipo: 'cancha',
          instrucciones: [
            'Escribe el número de cada zona: del 1 al 6.',
            'La zona 1 es la de atrás, a la derecha.',
            'Dibuja flechas para mostrar hacia dónde rotamos.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe desde qué zona se saca.'],
          lineas: 1,
        },
      ],
      bitacora: 'Rotaciones sin equivocarme: ___',
    },
  },
  {
    id: 'vo5-colocacion',
    tema: /colocaci[oó]n|precisi[oó]n/i,
    titulo: 'Voleo: colocación y precisión',
    reto: '¿Quién coloca 5 balones dentro del aro?',
    calentamiento: 'Autopases de dedos caminando; cambiar la altura del balón cada 10 pasos.',
    ejercicios: [
      'Voleo de dedos a un blanco en la pared (8 min).',
      'Voleo por encima de la cabeza hacia un aro o balde a 3 m (8 min).',
      'El colocador en zona 3 recibe y coloca hacia zona 4 (8 min).',
      'Colocación dirigida: el maestro nombra zona 2 o zona 4 (8 min).',
    ],
    juego: '«Tiro al blanco»: puntos por cada balón que cae dentro del aro puesto en el campo.',
    evaluacion: {
      hacer1: { que: 'Colocaciones que llegan al blanco', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Coloca hacia la zona indicada', medicion: 'niveles' },
      ser: { que: 'Persevera cuando falla', medicion: 'cotejo' },
    },
    lluvia: 'La historieta del cuadernillo y voleo a un blanco con globos.',
    pagina: {
      titulo: 'Historieta de la jugada',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Cuenta una jugada en 3 cuadros.',
            'Cuadro 1: un compañero recibe el balón con los brazos juntos.',
            'Cuadro 2: otro lo levanta con los dedos.',
            'Cuadro 3: otro lo pasa al otro lado de la cuerda.',
            'Escribe debajo de cada cuadro el número de su zona.',
          ],
          cuadros: ['1. Recibe · zona ___', '2. Coloca · zona ___', '3. Ataca · zona ___'],
        },
      ],
      bitacora: 'Balones que llegaron al blanco: ___ de 10',
    },
  },
  {
    id: 'vo5-saques',
    tema: /saques?|fuerza y direcci/i,
    titulo: 'Mini voleibol: posiciones, voleo y saques',
    reto: 'Saca a la zona que te toque.',
    calentamiento: 'Desplazamientos cortos adelante, atrás y a los lados, al sonar el silbato.',
    ejercicios: [
      'Estación 1: saque bajo a las zonas marcadas 1, 5 y 6 (8 min).',
      'Estación 2: iniciación al saque alto (8 min).',
      'Estación 3: recepción de antebrazo del saque (8 min).',
      'Estación 4: voleo con desplazamiento (8 min).',
    ],
    juego: '4 contra 4 con rotación: antes de sacar, cada uno dice a qué zona va su saque.',
    evaluacion: {
      hacer1: { que: 'Saques que llegan a la zona pedida', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Juega ocupando su posición y sacando bien', medicion: 'niveles' },
      ser: { que: 'Acepta sus fallos y los de los demás', medicion: 'cotejo' },
    },
    lluvia: 'El verdadero o falso y un juego de zonas con la cancha dibujada en la pizarra.',
    pagina: {
      titulo: '¿Verdadero o falso?',
      bloques: [
        {
          tipo: 'vf',
          instrucciones: ['Lee cada frase.', 'Marca V si es verdad o F si es falso.'],
          frases: [
            'Se saca desde detrás de la línea de fondo.',
            'Un equipo puede tocar el balón 5 veces antes de pasarlo.',
            'Después de ganar el saque, el equipo rota.',
            'Se puede tocar la red con la mano.',
            'El voleo de dedos sirve para balones altos.',
            'Un jugador puede tocar el balón 2 veces seguidas.',
          ],
        },
      ],
      bitacora: 'Saques a la zona que elegí: ___ de 10',
    },
  },
  {
    id: 'vo5-torneo',
    tema: /torneo|integral/i,
    titulo: 'Mini torneo: vóley integral',
    reto: 'Cada equipo elige una mejora del mes y la muestra en el torneo.',
    calentamiento: 'Los capitanes dirigen el calentamiento de su equipo.',
    ejercicios: ['Torneo 4 contra 4 con rotación obligatoria, partidos a 10 puntos.'],
    juego: 'Final y reconocimiento al equipo que mejor rotó.',
    evaluacion: {
      hacer1: { que: 'Saque y voleo en partido', medicion: 'cotejo' },
      hacer2: { que: 'Rota y ocupa su posición en el torneo', medicion: 'niveles' },
      ser: { que: 'Respeto al rival y al árbitro', medicion: 'cotejo' },
    },
    lluvia: 'El informe del torneo y revisar la bitácora del mes.',
    pagina: {
      titulo: 'Informe del torneo',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: ['¿Cómo salió mi equipo?', '¿Qué mejora elegimos?', '¿La logramos?'],
          lineas: 3,
        },
        {
          tipo: 'lineas',
          instrucciones: ['Cuenta en 3 pasos una jugada que salió bien.'],
          rotulos: ['1.', '2.', '3.'],
          lineas: 3,
        },
      ],
      bitacora: 'Partidos jugados: ___ · Puntos de mi equipo: ___',
    },
  },
]

const G6 = [
  {
    id: 'vo6-ataque',
    tema: /ataque|ofensiv/i,
    titulo: 'Sistemas de ataque',
    reto: 'Tres toques y ataque: recepción, colocación y remate.',
    calentamiento: 'Saltos con impulso de brazos; carrera de aproximación en 3 pasos.',
    ejercicios: [
      'Carrera de ataque sin balón: 3 pasos, salto y brazo (8 min).',
      'Remate sencillo de un balón lanzado por un compañero (8 min).',
      'Tres toques en tríos: receptor, colocador y atacante (8 min).',
      'Formación de ataque: colocador en zona 3, atacantes en zonas 2 y 4 (8 min).',
    ],
    juego: 'Partido en que el punto vale doble si el equipo usa los 3 toques.',
    evaluacion: {
      hacer1: { que: 'Jugadas de 3 toques completas', medicion: 'conteo', meta: 5 },
      hacer2: { que: 'Cumple su rol en la formación', medicion: 'niveles' },
      ser: { que: 'Se comunica con su equipo', medicion: 'cotejo' },
    },
    lluvia: 'El esquema del cuadernillo y representar la jugada con fichas o tapas.',
    pagina: {
      titulo: 'Nuestro ataque',
      bloques: [
        {
          tipo: 'cancha',
          instrucciones: [
            'Dibuja una X en la zona del que recibe.',
            'Dibuja un círculo en la zona del que coloca.',
            'Dibuja un triángulo en la zona del que ataca.',
            'Une con flechas el camino del balón.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué hace el colocador.'],
          lineas: 2,
        },
      ],
      bitacora: 'Jugadas de 3 toques de mi equipo: ___',
    },
  },
  {
    id: 'vo6-defensa',
    tema: /defens/i,
    titulo: 'Táctica defensiva',
    reto: '¿Puede tu equipo defender 5 ataques seguidos sin dejar caer el balón?',
    calentamiento: 'Reacción: caídas seguras y desplazamientos hacia el balón.',
    ejercicios: [
      'Posición baja y recepción de antebrazo de balones fuertes (8 min).',
      'Cobertura: cuando uno ataca, los demás se acercan por si el balón rebota (8 min).',
      'Leer el ataque: adivinar hacia dónde irá el balón mirando al atacante (8 min).',
      'Defensa por zonas: cada uno cuida la suya (8 min).',
    ],
    juego: '3 atacantes contra 4 defensores: la defensa suma un punto por cada balón salvado.',
    evaluacion: {
      hacer1: { que: 'Balones defendidos', medicion: 'conteo', meta: 10 },
      hacer2: { que: 'Cubre su zona y hace cobertura', medicion: 'niveles' },
      ser: { que: 'Se esfuerza por el equipo', medicion: 'cotejo' },
    },
    lluvia: 'El cuadro del cuadernillo y analizar una jugada dibujada en la pizarra.',
    pagina: {
      titulo: 'Atacar y defender',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Completa el cuadro con tus palabras.'],
          columnas: ['', 'Atacar', 'Defender'],
          filas: [
            ['¿Qué buscamos?', '', ''],
            ['¿Quién lo hace?', '', ''],
            ['¿Cómo lo hacemos?', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué miras del atacante para saber adónde irá el balón.'],
          lineas: 2,
        },
      ],
      bitacora: 'Balones que defendí: ___ de 10',
    },
  },
  {
    id: 'vo6-sistemas',
    tema: /sistemas? (de juego|y t[aá]ctica)|t[aá]ctica ofensiva y defensiva/i,
    titulo: 'Sistemas y táctica ofensiva y defensiva',
    reto: 'Tu equipo diseña su sistema y lo sostiene todo el partido.',
    calentamiento: 'Los equipos repasan sus rotaciones sin balón.',
    ejercicios: [
      'Estación 1: recepción del saque en «W» (8 min).',
      'Estación 2: colocación desde la zona 3 (8 min).',
      'Estación 3: remate sencillo (8 min).',
      'Estación 4: cobertura del ataque (8 min).',
    ],
    juego:
      '6 contra 6 (o 4 contra 4): cada equipo escribe su plan antes del partido y el maestro mira si lo cumple.',
    evaluacion: {
      hacer1: { que: 'Cumple las acciones del plan', medicion: 'cotejo' },
      hacer2: { que: 'Pasa de atacar a defender a tiempo', medicion: 'niveles' },
      ser: { que: 'Acepta el rol que le toca', medicion: 'cotejo' },
    },
    lluvia: 'El plan de juego del cuadernillo y exponerlo al curso.',
    pagina: {
      titulo: 'Plan de juego de mi equipo',
      bloques: [
        {
          tipo: 'cancha',
          instrucciones: [
            'Escribe en cada zona el nombre de un compañero.',
            'Marca con una estrella a quien coloca.',
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Completa el plan.'],
          rotulos: ['Quién ataca:', 'Cómo recibimos el saque:', 'Cómo defendemos:'],
          lineas: 3,
        },
      ],
      bitacora: 'Veces que cumplimos el plan: ___',
    },
  },
  {
    id: 'vo6-torneo',
    tema: /torneo/i,
    titulo: 'Mini torneo de vóley: sistema táctico',
    reto: 'Gana quien mejor cumple el plan que escribió.',
    calentamiento: 'Lo dirige un estudiante de cada equipo.',
    ejercicios: [
      'Torneo con los planes de la clase anterior.',
      'Tiempo muerto obligatorio en cada partido para ajustar la táctica.',
    ],
    juego: 'Final y análisis rápido: ¿qué cambió después del tiempo muerto?',
    evaluacion: {
      hacer1: { que: 'Aplica el sistema en el partido', medicion: 'niveles' },
      hacer2: { que: 'Ajusta la táctica después del tiempo muerto', medicion: 'cotejo' },
      ser: { que: 'Autocontrol en la competencia', medicion: 'cotejo' },
    },
    lluvia: 'El análisis del cuadernillo y revisar la bitácora del mes.',
    pagina: {
      titulo: 'Después del partido',
      bloques: [
        {
          tipo: 'lineas',
          instrucciones: ['Responde con tus palabras.'],
          rotulos: [
            'La mejor jugada de mi equipo:',
            '¿Qué falló del plan?',
            '¿Qué cambiamos en el tiempo muerto?',
          ],
          lineas: 3,
        },
      ],
      bitacora: 'Partidos jugados: ___ · Ganados: ___',
    },
  },
]

export const GUIAS_VOLEIBOL = { 4: G4, 5: G5, 6: G6 }
