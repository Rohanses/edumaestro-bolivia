import { MOLDES } from './moldes.js'

/**
 * Gimnasia educativa · Ed. Física Primaria 4°, 5° y 6° (1.er trimestre).
 *
 * Planes y Programas de Primaria 2023:
 *   4° · Gimnasia educativa: posiciones fundamentales, derivadas y movimientos;
 *        voces de mando: etapas y voz de mando directa.
 *   5° · El ejercicio físico y su tratamiento metodológico: orden, posiciones,
 *        alineaciones, giros, traslados, formaciones; el calentamiento y sus etapas.
 *   6° · Gimnasia rítmica, artística, expresión corporal y escénica; procesos
 *        formativos en colchoneta: rodamientos adelante y atrás, en C y en V.
 *
 * SEGURIDAD. Los rodamientos van SIEMPRE sobre colchoneta y con el mentón al
 * pecho; las formaciones en equipo, sólo con apoyos bajos (rodillas y manos),
 * nunca de pie sobre los hombros. Una guía que manda hacer una pirámide alta
 * a 35 niños con un solo adulto es una guía que lastima a alguien.
 */
export const FAMILIA_GIMNASIA = {
  id: 'gimnasia',
  nombre: 'Gimnasia',
  area: /educaci[oó]n f[ií]sica/i,
  grados: [4, 5, 6],
  temas:
    /gimnasi|voces de mando|posiciones (gimn|fund)|rodamiento|colchoneta|formaciones|orden|procesos formativos|giros/i,
  molde: MOLDES.deportes,
}

const G4 = [
  {
    id: 'gi4-posiciones',
    tema: /posiciones gimn|posiciones fund|posiciones b[aá]sicas/i,
    titulo: 'Posiciones gimnásticas fundamentales',
    reto: '¿Quién mantiene la posición de firmes sin moverse 30 segundos?',
    calentamiento: 'Movilidad articular de pies a cabeza; trote con cambios de dirección.',
    ejercicios: [
      'Firmes, descanso, piernas abiertas, cuclillas y sentado (8 min).',
      'Pasar de una posición a otra al silbato (8 min).',
      'Corrección postural en parejas: espalda recta, mirada al frente (8 min).',
      'Secuencia de 4 posiciones en el orden que dice el maestro (8 min).',
    ],
    juego: '«Estatuas gimnásticas»: al parar la música, todos quedan en la posición que se nombró.',
    evaluacion: {
      hacer1: { que: 'Toma bien las posiciones fundamentales', medicion: 'niveles' },
      hacer2: { que: 'Cambia de posición al silbato', medicion: 'cotejo' },
      ser: { que: 'Corrige a su pareja con respeto', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y posiciones al lado del pupitre.',
    pagina: {
      titulo: 'Las posiciones',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja cada posición.', 'Usa monigotes: no hace falta dibujar bonito.'],
          cuadros: ['Firmes', 'Descanso', 'Piernas abiertas', 'Cuclillas'],
        },
      ],
      bitacora: 'Segundos en firmes sin moverme: ___',
    },
  },
  {
    id: 'gi4-derivadas',
    tema: /derivadas|movimientos|gimnasia educativa$/i,
    titulo: 'Posiciones derivadas y movimientos',
    reto: 'De una posición básica salen muchas: ¿cuántas inventas?',
    calentamiento: 'Juego del espejo en parejas con movimientos lentos.',
    ejercicios: [
      'Desde firmes: brazos arriba, al frente, a los lados (8 min).',
      'Desde piernas abiertas: flexiones de tronco y giros de cintura (8 min).',
      'Desde sentado: piernas juntas, abiertas, cruzadas (8 min).',
      'Cada pareja inventa una posición derivada y la enseña (8 min).',
    ],
    juego: '«Simón dice» con posiciones derivadas.',
    evaluacion: {
      hacer1: { que: 'Ejecuta las posiciones derivadas', medicion: 'niveles' },
      hacer2: { que: 'Crea una posición derivada', medicion: 'cotejo' },
      ser: { que: 'Participa con alegría', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y posiciones derivadas sentados.',
    pagina: {
      titulo: 'De una posición salen otras',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja la posición básica.', 'Dibuja dos que salen de ella.'],
          cuadros: ['Básica: firmes', 'Derivada 1', 'Derivada 2'],
        },
      ],
      bitacora: 'Posiciones derivadas que aprendí: ___',
    },
  },
  {
    id: 'gi4-voces',
    tema: /voces de mando|voz de mando/i,
    titulo: 'Voces de mando: preventiva y ejecutiva',
    reto: '¿El curso entero se mueve a la vez con una sola voz?',
    calentamiento: 'Trote en fila; al silbato, alto y firmes.',
    ejercicios: [
      'Las dos partes de la voz de mando: «¡Atención!» (preventiva) y «¡Firmes!» (ejecutiva) (6 min).',
      'Firmes, descanso, a la derecha, a la izquierda, media vuelta (10 min).',
      'Cada estudiante da una voz de mando a su columna (8 min).',
      'Marcha y alto con voces de mando (8 min).',
    ],
    juego:
      '«El comandante»: un estudiante da voces y el que se equivoca pasa a ser el siguiente comandante.',
    evaluacion: {
      hacer1: { que: 'Responde bien a las voces de mando', medicion: 'niveles' },
      hacer2: { que: 'Da una voz de mando clara', medicion: 'cotejo' },
      ser: { que: 'Atención y disciplina', medicion: 'cotejo' },
    },
    lluvia: 'Voces de mando en el aula, de pie junto al pupitre.',
    pagina: {
      titulo: 'Las voces de mando',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe qué haces con cada voz de mando.'],
          columnas: ['Voz de mando', '¿Qué hago?'],
          filas: [
            ['¡Firmes!', ''],
            ['¡Descanso!', ''],
            ['¡A la derecha!', ''],
            ['¡Media vuelta!', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe las dos partes de una voz de mando.'],
          rotulos: ['Preventiva:', 'Ejecutiva:'],
          lineas: 2,
        },
      ],
      bitacora: 'Voces de mando que di: ___',
    },
  },
  {
    id: 'gi4-orden',
    tema: /orden|formaci|filas/i,
    titulo: 'Orden y formaciones: filas, columnas y círculos',
    reto: '¿En cuántos segundos forma el curso un círculo perfecto?',
    calentamiento: 'Trote libre; al silbato, formarse en la figura que nombra el maestro.',
    ejercicios: [
      'Fila y columna: la diferencia (6 min).',
      'Pasar de columna a círculo y a semicírculo (10 min).',
      'Formaciones cronometradas por equipos (8 min).',
      'Formaciones con voces de mando (8 min).',
    ],
    juego:
      '«La figura secreta»: el maestro muestra un dibujo y el equipo lo forma con sus cuerpos.',
    evaluacion: {
      hacer1: { que: 'Ocupa su lugar en cada formación', medicion: 'cotejo' },
      hacer2: { que: 'Forma rápido y en orden', medicion: 'niveles' },
      ser: { que: 'Trabaja en equipo sin empujar', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y formaciones con los pupitres.',
    pagina: {
      titulo: 'Las formaciones',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja cada formación con puntos.', 'Cada punto es un compañero.'],
          cuadros: ['Fila', 'Columna', 'Círculo', 'Semicírculo'],
        },
      ],
      bitacora: 'Segundos para formar el círculo: ___',
    },
  },
]

const G5 = [
  {
    id: 'gi5-giros',
    tema: /giros/i,
    titulo: 'Secuencias de giros',
    reto: '¿Encadenas tres giros sin perder el equilibrio?',
    calentamiento: 'Movilidad de cuello y tobillos; giros lentos en el sitio.',
    ejercicios: [
      'Giros sobre el eje vertical: cuarto, media y vuelta completa (8 min).',
      'Giros en el suelo sobre el eje horizontal: rodar como tronco (8 min).',
      'Encadenar: giro de pie, bajar y rodar como tronco (8 min).',
      'Secuencia de 3 giros con final en firmes (8 min).',
    ],
    juego: '«La brújula»: el maestro dice norte, sur, este u oeste y todos giran hacia allí.',
    evaluacion: {
      hacer1: { que: 'Encadena 3 giros sin perder el equilibrio', medicion: 'cotejo' },
      hacer2: { que: 'Fluidez y precisión en la secuencia', medicion: 'niveles' },
      ser: { que: 'Persevera cuando se marea o se equivoca', medicion: 'cotejo' },
    },
    lluvia: 'Giros de pie junto al pupitre y la página del cuadernillo.',
    pagina: {
      titulo: 'Mis giros',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe en orden los giros de tu secuencia.'],
          columnas: ['Orden', 'Giro', '¿Me salió?'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe qué haces para no marearte.'],
          lineas: 2,
        },
      ],
      bitacora: 'Secuencias completas: ___',
    },
  },
  {
    id: 'gi5-formaciones',
    tema: /formaciones/i,
    titulo: 'Formaciones gimnásticas en equipo',
    reto: 'Tu equipo forma un triángulo, una estrella y una pirámide baja.',
    calentamiento:
      'Juegos de confianza: caer hacia atrás a los brazos de dos compañeros, desde muy poca altura.',
    ejercicios: [
      'Formaciones en el suelo: triángulo, estrella, círculo (8 min).',
      'Apoyos bajos: una persona en rodillas y manos, otra apoya las manos en su espalda (8 min).',
      'Pirámide baja de 3: dos abajo en rodillas y manos, uno arriba en rodillas (8 min).',
      'Cada equipo inventa y presenta su formación (8 min).',
    ],
    juego: 'Concurso de formaciones: gana la más creativa y segura.',
    evaluacion: {
      hacer1: { que: 'Cumple su lugar en la formación', medicion: 'cotejo' },
      hacer2: { que: 'Mantiene la formación 5 segundos', medicion: 'niveles' },
      ser: { que: 'Confía y cuida a sus compañeros', medicion: 'cotejo' },
    },
    lluvia: 'La página del cuadernillo y formaciones con los pupitres.',
    pagina: {
      titulo: 'La formación de mi equipo',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja la formación de tu equipo.', 'Escribe el nombre de cada uno.'],
          cuadros: ['Nuestra formación'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe 2 reglas para que nadie se lastime.'],
          rotulos: ['1.', '2.'],
          lineas: 2,
        },
      ],
      bitacora: 'Segundos que mantuvimos la formación: ___',
    },
  },
  {
    id: 'gi5-orden',
    tema: /orden|disciplina|alineaci|marcha/i,
    titulo: 'Orden, alineaciones y marchas',
    reto: '¿Marcha el curso entero al mismo paso?',
    calentamiento: 'Trote en columna con cambio de guía.',
    ejercicios: [
      'Alineación por estatura y cubrir distancia (8 min).',
      'Marcha a paso con palmas de ritmo (8 min).',
      'Giros en marcha: a la derecha, a la izquierda (8 min).',
      'Pasar de columna a filas y a círculo marchando (8 min).',
    ],
    juego: '«El desfile»: cada equipo presenta un recorrido de marcha con voces de mando.',
    evaluacion: {
      hacer1: { que: 'Marcha al paso del grupo', medicion: 'niveles' },
      hacer2: { que: 'Gira en marcha sin perder el paso', medicion: 'cotejo' },
      ser: { que: 'Atención y orden', medicion: 'cotejo' },
    },
    lluvia: 'Marcha en el sitio con palmas y la página del cuadernillo.',
    pagina: {
      titulo: 'El recorrido del desfile',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el recorrido de tu equipo con flechas.', 'Marca dónde giran.'],
          cuadros: ['Nuestro recorrido'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe para qué sirve marchar al mismo paso.'],
          lineas: 2,
        },
      ],
      bitacora: 'Marchas sin perder el paso: ___',
    },
  },
  {
    id: 'gi5-calentamiento',
    tema: /tratamiento|ejercicio f[ií]sico|calentamiento|gimnasia educativa/i,
    titulo: 'El ejercicio físico y el calentamiento',
    reto: 'Tu equipo dirige el calentamiento de la clase.',
    calentamiento: 'Calentamiento dirigido por el maestro, nombrando cada etapa.',
    ejercicios: [
      'Las etapas del calentamiento: movilidad, activación y ejercicios específicos (6 min).',
      'Cada equipo prepara un calentamiento de 5 minutos (10 min).',
      'Dos equipos dirigen su calentamiento al curso (16 min).',
    ],
    juego: 'Juego libre elegido por el equipo que mejor calentó.',
    evaluacion: {
      hacer1: { que: 'Dirige una etapa del calentamiento', medicion: 'niveles' },
      hacer2: { que: 'Ordena bien las etapas', medicion: 'cotejo' },
      ser: { que: 'Escucha al equipo que dirige', medicion: 'cotejo' },
    },
    lluvia: 'Calentamiento de pie junto al pupitre.',
    pagina: {
      titulo: 'Mi calentamiento',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe 2 ejercicios para cada etapa.'],
          columnas: ['Etapa', 'Ejercicio 1', 'Ejercicio 2'],
          filas: [
            ['Movilidad', '', ''],
            ['Activación', '', ''],
            ['Específico', '', ''],
          ],
        },
      ],
      bitacora: 'Calentamientos que dirigí: ___',
    },
  },
]

const G6 = [
  {
    id: 'gi6-rodamientos',
    tema: /rodamientos?:|t[eé]cnica y seguridad/i,
    titulo: 'Rodamientos: técnica y seguridad',
    reto: 'Un rodamiento adelante recto, sin torcer hacia un lado.',
    calentamiento: 'Movilidad de cuello, espalda y muñecas; la «mecedora» en la colchoneta.',
    ejercicios: [
      'La posición en C: mentón al pecho, rodillas al pecho (6 min).',
      'Rodamiento adelante desde cuclillas, con ayuda (10 min).',
      'Rodamiento atrás desde sentado, con ayuda en la cadera (8 min).',
      'Rodamiento lateral como tronco (8 min).',
    ],
    juego: 'Circuito de colchonetas con obstáculos blandos.',
    evaluacion: {
      hacer1: { que: 'Rodamiento adelante en línea recta', medicion: 'cotejo' },
      hacer2: { que: 'Mentón al pecho en todos los rodamientos', medicion: 'niveles' },
      ser: { que: 'Ayuda y cuida a su compañero', medicion: 'cotejo' },
    },
    lluvia: 'Sin colchoneta no hay rodamientos: posiciones en C y V sentados, y la página.',
    pagina: {
      titulo: 'El rodamiento seguro',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja el rodamiento adelante en 3 cuadros.'],
          cuadros: ['1. Cuclillas', '2. Mentón al pecho', '3. Ruedo y me levanto'],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe por qué el mentón va al pecho.'],
          lineas: 2,
        },
      ],
      bitacora: 'Rodamientos rectos: ___ de 5',
    },
  },
  {
    id: 'gi6-colchoneta',
    tema: /colchoneta|procesos formativos|manos libres/i,
    titulo: 'Procesos formativos en colchoneta',
    reto: 'Rodamiento en C y en V, uno detrás del otro.',
    calentamiento: 'Ejercicios a manos libres: saltos, giros y equilibrios cortos.',
    ejercicios: [
      'Posiciones de equilibrio: avión, vela con apoyo de manos (8 min).',
      'Rodamiento en C (agrupado) adelante y atrás (8 min).',
      'Rodamiento en V (piernas abiertas) adelante, con ayuda (8 min).',
      'Enlazar equilibrio y rodamiento (8 min).',
    ],
    juego: 'Estaciones de colchoneta por grupos, rotando cada 3 minutos.',
    evaluacion: {
      hacer1: { que: 'Rodamiento en C y en V', medicion: 'niveles' },
      hacer2: { que: 'Mantiene el equilibrio 5 segundos', medicion: 'cotejo' },
      ser: { que: 'Supera el miedo con ayuda', medicion: 'cotejo' },
    },
    lluvia: 'Sin colchoneta: equilibrios en el aula y la página del cuadernillo.',
    pagina: {
      titulo: 'C y V',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: ['Dibuja tu cuerpo en cada posición.'],
          cuadros: ['Posición en C', 'Posición en V', 'Equilibrio de avión'],
        },
      ],
      bitacora: 'Segundos en equilibrio: ___',
    },
  },
  {
    id: 'gi6-ritmica',
    tema: /r[ií]tmica|art[ií]stica|expresi[oó]n|folclore|esc[eé]nica/i,
    titulo: 'Gimnasia rítmica y folclore',
    reto: 'Una secuencia con pasos de una danza de tu región.',
    calentamiento: 'Movimientos libres al ritmo de música folclórica boliviana.',
    ejercicios: [
      'Pasos básicos de una danza conocida por el curso (8 min).',
      'Elementos gimnásticos: saltos, giros y equilibrios al ritmo (8 min).',
      'Por grupos: unir 4 pasos de danza y 2 elementos gimnásticos (10 min).',
      'Presentación de los grupos (6 min).',
    ],
    juego: 'Presentación final con aplauso a cada grupo.',
    evaluacion: {
      hacer1: { que: 'Sigue el ritmo de la música', medicion: 'niveles' },
      hacer2: { que: 'Une pasos de danza y elementos gimnásticos', medicion: 'cotejo' },
      ser: { que: 'Valora las danzas de su cultura', medicion: 'cotejo' },
    },
    lluvia: 'La secuencia se ensaya en el aula, con los pupitres a un lado.',
    pagina: {
      titulo: 'Nuestra secuencia',
      bloques: [
        {
          tipo: 'tabla',
          instrucciones: ['Escribe los pasos de tu secuencia en orden.'],
          columnas: ['Orden', 'Paso o elemento', 'Tiempos'],
          filas: [
            ['1', '', ''],
            ['2', '', ''],
            ['3', '', ''],
            ['4', '', ''],
          ],
        },
        {
          tipo: 'lineas',
          instrucciones: ['Escribe de qué región es la danza que usamos.'],
          lineas: 1,
        },
      ],
      bitacora: 'Veces que ensayamos: ___',
    },
  },
  {
    id: 'gi6-rutina',
    tema: /libre|secuencias|rutina/i,
    titulo: 'Mi rutina: giros, rodamientos y equilibrios',
    reto: 'Cada uno crea y presenta su propia rutina.',
    calentamiento: 'Calentamiento dirigido por estudiantes.',
    ejercicios: [
      'Elegir 5 elementos: 1 giro, 2 rodamientos, 2 equilibrios (8 min).',
      'Ensayar la rutina con ayuda de una pareja (12 min).',
      'Presentar la rutina al grupo (12 min).',
    ],
    juego: 'Muestra final: el curso comenta lo mejor de cada rutina.',
    evaluacion: {
      hacer1: { que: 'Presenta su rutina completa', medicion: 'niveles' },
      hacer2: { que: 'Enlaza los elementos sin detenerse', medicion: 'cotejo' },
      ser: { que: 'Creatividad y respeto al presentar', medicion: 'cotejo' },
    },
    lluvia: 'Sin colchoneta: rutina con giros y equilibrios en el aula.',
    pagina: {
      titulo: 'Mi rutina',
      bloques: [
        {
          tipo: 'cuadros',
          instrucciones: [
            'Dibuja tu rutina en 5 cuadros.',
            'Escribe debajo el nombre de cada elemento.',
          ],
          cuadros: ['1.', '2.', '3.', '4.', '5.'],
        },
      ],
      bitacora: 'Veces que hice la rutina completa: ___',
    },
  },
]

export const GUIAS_GIMNASIA = { 4: G4, 5: G5, 6: G6 }
