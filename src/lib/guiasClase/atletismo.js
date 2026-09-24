import { MOLDES } from './moldes.js'

/**
 * Atletismo · Ed. Física Primaria 4°, 5° y 6° (2.º trimestre).
 *
 * Planes y Programas de Primaria 2023:
 *   4° · Mini atletismo: relevos, resistencia, salto triple, salto largo y
 *        lanzamiento del vortex.
 *   5° · Lo mismo, con obstáculos y mayor distancia (anaeróbico y aeróbico).
 *   6° · Perfeccionamiento de la técnica en cada prueba (carreras, saltos,
 *        lanzamientos) con reglas específicas.
 *
 * LA ALTURA. En resistencia no se compara con baremos ni entre cursos: en
 * buena parte de Bolivia se corre a más de 2.500 m, y las tablas de
 * rendimiento están hechas a nivel del mar (docs/INVESTIGACION-BATERIAS-
 * FISICAS-PRIMARIA.md). Cada estudiante se compara consigo mismo, y la
 * intensidad se regula con la prueba del habla: si no puede decir una frase
 * corriendo, baja el ritmo.
 *
 * Sin vortex: una botella de plástico de 500 ml con una cola de papel.
 */
export const FAMILIA_ATLETISMO = {
  id: 'atletismo',
  nombre: 'Atletismo',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  // «Resistencia» sólo al inicio del título: dentro de «capacidades
  // condicionales (resistencia, velocidad…)» es de otra familia.
  temas: /atletismo|^salto|vortex|carrera|relevos|obst[aá]culo|^resistencia/i,
  molde: MOLDES.deportes,
}

const SIN_VORTEX = 'Si no hay vortex: botella plástica de 500 ml con cola de papel.'

const MARCAS = (prueba, unidad) => ({
  tipo: 'tabla',
  instrucciones: [`Anota tus 3 intentos de ${prueba}.`, 'Encierra tu mejor marca.'],
  columnas: ['Intento 1', 'Intento 2', 'Intento 3', 'Mi mejor marca'],
  filas: [[unidad, unidad, unidad, unidad]],
})

const G4 = [
  {
    id: 'at4-velocidad',
    tema: /velocidad/i,
    titulo: 'Técnica de carrera de velocidad',
    reto: '¿Puedes correr 30 m mirando al frente y moviendo bien los brazos?',
    calentamiento: 'Trote suave; skipping bajo y alto; talones a los glúteos.',
    ejercicios: [
      'Braceo sentado y de pie: codos a 90°, manos de la cadera al mentón (6 min).',
      'Salidas desde parado a la voz de «listos, ya» (8 min).',
      'Carreras de 20 m mirando un punto al frente (9 min).',
      'Carrera de 30 m cronometrada por parejas (9 min).',
    ],
    juego:
      '«Pilla-pilla de velocidad»: persecuciones cortas en parejas desde distintas posiciones.',
    evaluacion: {
      hacer1: { que: 'Tiempo en 30 m (se compara con él mismo)', medicion: 'niveles' },
      hacer2: { que: 'Braceo y mirada al frente', medicion: 'cotejo' },
      ser: { que: 'Cronometra con honestidad a su pareja', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y braceo sentado en el aula.',
    pagina: {
      titulo: 'Así se corre rápido',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibújate corriendo.', 'Dibuja bien los brazos doblados.'],
          cuadros: ['Yo corriendo rápido'],
        },
        MARCAS('30 m', '___ s'),
      ],
      bitacora: 'Mi tiempo en 30 m: ___ segundos',
    },
  },
  {
    id: 'at4-longitud',
    tema: /longitud|salto largo|saltos/i,
    titulo: 'Salto de longitud: carrera, batida y caída',
    reto: '¿Cuánto saltas con una buena batida?',
    calentamiento: 'Saltos a pies juntos, saltos en un pie, carrera con saltitos cada 3 pasos.',
    ejercicios: [
      'Saltos a pies juntos desde parado, midiendo con pasos (6 min).',
      'Batida con un pie desde una zona marcada, sin carrera (8 min).',
      'Carrera corta de 5 pasos, batida y caída con los dos pies (9 min).',
      '3 saltos medidos en el arenero o sobre una colchoneta (9 min).',
    ],
    juego: '«La rana más lejana»: saltos a pies juntos por equipos; suma la distancia del equipo.',
    evaluacion: {
      hacer1: { que: 'Mejor salto (comparado con su primer intento)', medicion: 'niveles' },
      hacer2: { que: 'Bate con un pie y cae con los dos', medicion: 'cotejo' },
      ser: { que: 'Espera su turno y cuida la zona de caída', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y saltos a pies juntos medidos en el pasillo.',
    pagina: {
      titulo: 'Las partes del salto',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el salto en 3 cuadros.'],
          cuadros: ['1. Corro', '2. Bato con un pie', '3. Caigo con dos pies'],
        },
        MARCAS('salto', '___ m'),
      ],
      bitacora: 'Mi mejor salto: ___ m',
    },
  },
  {
    id: 'at4-vortex',
    tema: /vortex|lanzamiento/i,
    titulo: 'Lanzamiento del vortex',
    reto: '¿Tu vortex silba en el aire?',
    calentamiento: `Movilidad de hombros; lanzamientos suaves de pelota en parejas. ${SIN_VORTEX}`,
    ejercicios: [
      'Agarre: la mano en la parte de atrás, como un cohete (5 min).',
      'Lanzamiento de pie, brazo estirado desde atrás (9 min).',
      'Lanzamiento con 3 pasos de impulso (9 min).',
      '3 lanzamientos medidos (9 min).',
    ],
    juego: '«Tiro al aro»: lanzar el vortex a través de un aro colgado o sostenido.',
    evaluacion: {
      hacer1: { que: 'Mejor lanzamiento (comparado con su primer intento)', medicion: 'niveles' },
      hacer2: { que: 'Lanza con el brazo estirado desde atrás', medicion: 'cotejo' },
      ser: { que: 'Lanza sólo cuando la zona está libre', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y armar un vortex de papel en el aula.',
    pagina: {
      titulo: 'Mi lanzamiento',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja cómo tomas el vortex.', 'Dibuja tu brazo al lanzar.'],
          cuadros: ['Así lo tomo', 'Así lo lanzo'],
        },
        MARCAS('lanzamiento', '___ m'),
      ],
      bitacora: 'Mi mejor lanzamiento: ___ m',
    },
  },
  {
    id: 'at4-relevos',
    tema: /relevos|resistencia|mini atletismo/i,
    titulo: 'Mini atletismo: relevos, resistencia y salto triple',
    reto: '¿Tu equipo entrega el testimonio sin que caiga?',
    calentamiento: 'Trote suave conversando: si no puedes hablar, vas muy rápido.',
    ejercicios: [
      'Entrega del testimonio caminando, luego trotando (8 min).',
      'Relevos de 4 × 30 m (8 min).',
      'Salto triple: pie, mismo pie, el otro pie y caída (8 min).',
      'Resistencia: 5 min de trote y caminata alternados (8 min).',
    ],
    juego: 'Carrera de relevos por equipos mixtos.',
    evaluacion: {
      hacer1: { que: 'Entrega el testimonio sin detenerse', medicion: 'cotejo' },
      hacer2: { que: 'Completa los 5 min de resistencia', medicion: 'niveles' },
      ser: { que: 'Anima a su equipo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y entrega del testimonio en el pasillo.',
    pagina: {
      titulo: 'Relevos y salto triple',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja la entrega del testimonio.'],
          cuadros: ['Entrego', 'Recibo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe los 3 apoyos del salto triple.'],
          rotulos: ['1.', '2.', '3.'],
          lineas: 3,
        },
      ],
      bitacora: 'Minutos que troté sin parar: ___',
    },
  },
]

const G5 = [
  {
    id: 'at5-relevos',
    tema: /relevos/i,
    titulo: 'Resistencia: relevos de larga distancia',
    reto: '¿Tu equipo mantiene el ritmo hasta el final?',
    calentamiento: 'Trote suave conversando: la prueba del habla marca el ritmo.',
    ejercicios: [
      'Entrega del testimonio en zona marcada, sin mirar atrás (8 min).',
      'Relevos de 4 × 100 m (10 min).',
      'Relevos largos de 4 × 200 m, ritmo parejo (14 min).',
    ],
    juego: 'Relevo americano: cada equipo decide el orden de sus corredores.',
    evaluacion: {
      hacer1: { que: 'Entrega el testimonio en la zona', medicion: 'cotejo' },
      hacer2: { que: 'Mantiene el ritmo en su posta', medicion: 'niveles' },
      ser: { que: 'Se comunica con su equipo', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y planificar el orden del equipo.',
    pagina: {
      titulo: 'El orden de mi equipo',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe quién corre cada posta.', 'Escribe por qué lo elegiste.'],
          columnas: ['Posta', 'Corredor', '¿Por qué ahí?'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
            ['4', '', ''],
          ],
        },
      ],
      bitacora: 'Tiempo de mi equipo: ___',
    },
  },
  {
    id: 'at5-obstaculos',
    tema: /obst[aá]culo/i,
    titulo: 'Carrera con obstáculos',
    reto: '¿Pasas los obstáculos sin frenar?',
    calentamiento: 'Skipping; pasar la pierna por encima de una cuerda baja caminando.',
    ejercicios: [
      'Pasar la pierna de ataque sobre obstáculos bajos caminando (8 min).',
      'Trote sobre 4 obstáculos bajos (cajas, cuerdas, troncos) (8 min).',
      'Ritmo: 3 pasos entre obstáculo y obstáculo (8 min).',
      'Carrera de 30 m con 4 obstáculos (8 min).',
    ],
    juego: 'Relevos con obstáculos por equipos.',
    evaluacion: {
      hacer1: { que: 'Obstáculos pasados sin tocarlos', medicion: 'conteo', meta: 4 },
      hacer2: { que: 'Mantiene el ritmo entre obstáculos', medicion: 'niveles' },
      ser: { que: 'Ayuda a armar y recoger los obstáculos', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y pasar obstáculos de papel en el pasillo.',
    pagina: {
      titulo: 'Mi carrera con obstáculos',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibújate pasando un obstáculo.', 'Dibuja bien la pierna de adelante.'],
          cuadros: ['Paso el obstáculo'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe cuántos pasos das entre un obstáculo y otro.'],
          lineas: 1,
        },
      ],
      bitacora: 'Obstáculos sin tocar: ___ de 4',
    },
  },
  {
    id: 'at5-resistencia',
    tema: /^resistencia|mayor distancia|larga distancia/i,
    titulo: 'Resistencia: carrera de larga distancia',
    reto: '¿Cuántos minutos trotas sin parar?',
    calentamiento: 'Caminata rápida y trote suave; movilidad de tobillos y rodillas.',
    ejercicios: [
      'La prueba del habla: trotar diciendo una frase (5 min).',
      'Trote continuo de 6 min, caminando si hace falta (10 min).',
      'Tomar el pulso antes y después (5 min).',
      'Trote en parejas manteniendo el mismo ritmo (12 min).',
    ],
    juego: '«El reloj humano»: trotar una vuelta en el tiempo que cada uno anunció antes.',
    evaluacion: {
      hacer1: { que: 'Minutos de trote sin parar (contra él mismo)', medicion: 'niveles' },
      hacer2: { que: 'Regula el ritmo con la prueba del habla', medicion: 'cotejo' },
      ser: { que: 'Persevera sin compararse', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y tomar el pulso antes y después de saltar.',
    pagina: {
      titulo: 'Mi pulso',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Tómate el pulso 15 segundos.', 'Multiplícalo por 4.'],
          columnas: ['', 'Antes de correr', 'Al terminar', 'Tres minutos después'],
          filas: [['Mi pulso', '', '', '']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué pasó con tu pulso y por qué.'],
          lineas: 2,
        },
      ],
      bitacora: 'Minutos que troté sin parar: ___',
    },
  },
  {
    id: 'at5-triple',
    tema: /triple|saltos|mini atletismo|vortex/i,
    titulo: 'Mini atletismo: salto triple y vortex a mayor distancia',
    reto: '¿Mejoras tu salto triple del mes pasado?',
    calentamiento: 'Saltos alternados; saltos en un pie; movilidad de hombros.',
    ejercicios: [
      'Salto triple sin carrera: pie, mismo pie, el otro (8 min).',
      'Salto triple con 5 pasos de carrera (8 min).',
      `Vortex con impulso de 3 pasos. ${SIN_VORTEX} (8 min)`,
      '3 intentos medidos de cada prueba (8 min).',
    ],
    juego: 'Mini competencia por equipos: suma de la mejor marca de cada integrante.',
    evaluacion: {
      hacer1: { que: 'Salto triple con los apoyos en orden', medicion: 'cotejo' },
      hacer2: { que: 'Mejora su marca (contra él mismo)', medicion: 'niveles' },
      ser: { que: 'Mide con honestidad', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y practicar la secuencia de apoyos en el aula.',
    pagina: {
      titulo: 'Mis marcas',
      bloques: [MARCAS('salto triple', '___ m'), MARCAS('vortex', '___ m')],
      bitacora: 'Triple: ___ m · Vortex: ___ m',
    },
  },
]

const G6 = [
  {
    id: 'at6-resistencia',
    tema: /resistencia|estrategia/i,
    titulo: 'Resistencia y estrategia de carrera',
    reto: '¿Guardas energía para el sprint final?',
    calentamiento: 'Trote suave con la prueba del habla; aceleraciones progresivas.',
    ejercicios: [
      'Ritmo parejo: vueltas marcando el mismo tiempo (10 min).',
      'Cuándo empezar el sprint final (6 min).',
      'Carrera de 8 min con sprint en el último minuto (16 min).',
    ],
    juego: 'Carrera por equipos: gana el equipo con las vueltas más parejas.',
    evaluacion: {
      hacer1: { que: 'Mantiene un ritmo parejo', medicion: 'niveles' },
      hacer2: { que: 'Sprint final sin detenerse', medicion: 'cotejo' },
      ser: { que: 'Se compara consigo mismo, no con otros', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y planificar la carrera en el aula.',
    pagina: {
      titulo: 'Mi plan de carrera',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Anota el tiempo de cada vuelta.', 'Marca la vuelta del sprint.'],
          columnas: ['Vuelta 1', 'Vuelta 2', 'Vuelta 3', 'Vuelta 4'],
          filas: [['', '', '', '']],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué conviene correr parejo.'],
          lineas: 2,
        },
      ],
      bitacora: 'Vueltas parejas: ___ de 4',
    },
  },
  {
    id: 'at6-saltos',
    tema: /saltos?/i,
    titulo: 'Perfeccionamiento de saltos',
    reto: '¿Tu batida cae justo en la tabla?',
    calentamiento: 'Saltos alternados, en un pie y a pies juntos.',
    ejercicios: [
      'Ajustar la carrera para batir en la zona (10 min).',
      'Vuelo: rodillas arriba, brazos adelante (8 min).',
      'Caída: pies adelante y el cuerpo que no vuelve atrás (6 min).',
      '3 saltos medidos (8 min).',
    ],
    juego: 'Mini competencia con juez de batida del curso.',
    evaluacion: {
      hacer1: { que: 'Batidas válidas en la zona', medicion: 'conteo', meta: 3 },
      hacer2: { que: 'Mejora su marca (contra él mismo)', medicion: 'niveles' },
      ser: { que: 'Juzga con honestidad', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y análisis del salto con dibujos.',
    pagina: {
      titulo: 'Las 4 fases del salto',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja cada fase del salto.'],
          cuadros: ['Carrera', 'Batida', 'Vuelo', 'Caída'],
        },
        MARCAS('salto', '___ m'),
      ],
      bitacora: 'Mi mejor salto: ___ m',
    },
  },
  {
    id: 'at6-obstaculos',
    tema: /obst[aá]culo/i,
    titulo: 'Técnica de carrera con obstáculos',
    reto: '¿Pasas los obstáculos sin perder velocidad?',
    calentamiento: 'Skipping; ejercicios de pierna de ataque y de arrastre caminando.',
    ejercicios: [
      'Pierna de ataque y pierna de arrastre (8 min).',
      'Ritmo de 3 pasos entre obstáculos (8 min).',
      'Carrera de 40 m con 5 obstáculos, cronometrada (16 min).',
    ],
    juego: 'Relevos con obstáculos.',
    evaluacion: {
      hacer1: { que: 'Tiempo en 40 m con obstáculos (contra él mismo)', medicion: 'niveles' },
      hacer2: { que: 'Ritmo de 3 pasos', medicion: 'cotejo' },
      ser: { que: 'Cuida el material', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y la técnica de la pierna de ataque sin obstáculos.',
    pagina: {
      titulo: 'Pierna de ataque y de arrastre',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja las dos piernas al pasar el obstáculo.'],
          cuadros: ['Pierna de ataque', 'Pierna de arrastre'],
        },
        MARCAS('40 m con obstáculos', '___ s'),
      ],
      bitacora: 'Mi tiempo con obstáculos: ___ s',
    },
  },
  {
    id: 'at6-circuito',
    tema: /perfeccionamiento|mini atletismo|atletismo/i,
    titulo: 'Circuito de atletismo: carrera, salto y lanzamiento',
    reto: '¿En cuál de las tres pruebas mejoraste más este mes?',
    calentamiento: 'Calentamiento dirigido por estudiantes.',
    ejercicios: [
      'Estación 1: carrera de 30 m (8 min).',
      'Estación 2: salto de longitud (8 min).',
      `Estación 3: lanzamiento del vortex. ${SIN_VORTEX} (8 min)`,
      'Estación 4: jueces y anotadores del curso (8 min).',
    ],
    juego: 'Premiación a la mayor mejora personal de cada prueba.',
    evaluacion: {
      hacer1: { que: 'Técnica en las tres pruebas', medicion: 'niveles' },
      hacer2: { que: 'Mejora sus marcas del mes', medicion: 'cotejo' },
      ser: { que: 'Cumple su rol de juez', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y comparar las marcas del mes.',
    pagina: {
      titulo: 'Mis marcas del mes',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe tu marca al inicio y al final del mes.'],
          columnas: ['Prueba', 'Al inicio', 'Hoy', '¿Mejoré?'],
          filas: [
            ['30 m', '', '', ''],
            ['Salto', '', '', ''],
            ['Vortex', '', '', ''],
          ],
        },
      ],
      bitacora: 'Pruebas en las que mejoré: ___ de 3',
    },
  },
]

export const GUIAS_ATLETISMO = { 4: G4, 5: G5, 6: G6 }
