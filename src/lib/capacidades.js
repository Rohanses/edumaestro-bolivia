/**
 * Las siete capacidades que el PDC trabaja semana a semana (pedido del usuario,
 * 15-10-2026).
 *
 * POR QUÉ. La RM 0001/2026, Art. 51 II, manda que los maestros, «en todas sus
 * actividades», desarrollen pensamiento lógico matemático, capacidades
 * comunicativas (lectura y escritura), pensamiento científico e investigación y
 * desarrollo de la creatividad; el inciso III pide que esas actividades estén
 * DENTRO del PDC, en todas las áreas. El Art. 52 prioriza la lectura en papel y
 * la escritura a mano. La comprensión y la expresión oral vienen de la
 * Estrategia de Fortalecimiento 2026 del Ministerio. Hasta ahora el recuadro de
 * Fortalecimiento sólo existía para Primaria Matemática y Lenguaje (Anexo 2).
 *
 * El maestro elige una o dos por semana; la actividad se adapta al tema de esa
 * semana y se suma a la Práctica. Una de ellas puede volverse criterio de
 * evaluación del área, pero REEMPLAZANDO uno de Saber o Hacer, nunca sumando: el
 * cupo lo fija la carga horaria (`cupoCriterios`). Nunca en Decidir: en Regular
 * 2026 no lleva criterio (Art. 29 II).
 *
 * Sin IA: los textos están escritos aquí, con un hueco `{tema}`.
 */

export const MAX_CAPACIDADES_SEMANA = 2

export const CAPACIDADES = [
  {
    id: 'lectura',
    nombre: 'Lectura',
    emoji: '📖',
    respaldo: 'RM 0001/2026, Art. 52',
    dimension: 'SABER',
    criterio: 'Comprende textos leídos en papel sobre {tema}, identificando sus ideas principales.',
  },
  {
    id: 'escritura',
    nombre: 'Escritura',
    emoji: '✍️',
    respaldo: 'RM 0001/2026, Art. 52',
    dimension: 'HACER',
    criterio: 'Escribe a mano textos claros y ordenados sobre {tema}, cuidando la ortografía.',
  },
  {
    id: 'comprension_oral',
    nombre: 'Comprensión oral',
    emoji: '👂',
    respaldo: 'Estrategia de Fortalecimiento 2026',
    dimension: 'SABER',
    criterio: 'Comprende lo que escucha sobre {tema} y recupera sus ideas principales.',
  },
  {
    id: 'expresion_oral',
    nombre: 'Expresión oral',
    emoji: '🗣️',
    respaldo: 'Estrategia de Fortalecimiento 2026',
    dimension: 'HACER',
    criterio: 'Expresa oralmente sus ideas sobre {tema} con claridad y orden.',
  },
  {
    id: 'logico',
    nombre: 'Pensamiento lógico matemático',
    emoji: '🔢',
    respaldo: 'RM 0001/2026, Art. 51',
    dimension: 'SABER',
    criterio: 'Razona y resuelve situaciones de {tema} estableciendo relaciones lógicas.',
  },
  {
    id: 'indagacion',
    nombre: 'Indagación científica',
    emoji: '🔬',
    respaldo: 'RM 0001/2026, Art. 51',
    dimension: 'HACER',
    criterio: 'Indaga sobre {tema} formulando preguntas, registrando datos y sacando conclusiones.',
  },
  {
    id: 'creatividad',
    nombre: 'Desarrollo de la creatividad',
    emoji: '🎨',
    respaldo: 'RM 0001/2026, Art. 51',
    dimension: 'HACER',
    criterio: 'Crea producciones originales a partir de {tema} y explica su sentido.',
  },
]

const POR_ID = Object.fromEntries(CAPACIDADES.map((c) => [c.id, c]))
export const capacidadPorId = (id) => POR_ID[id] ?? null

/**
 * Dos variantes por capacidad: la semana impar toma la primera y la par la
 * segunda, para que el PDC no repita la misma frase cuatro veces.
 */
const ACTIVIDADES = {
  lenguaje: {
    lectura: [
      'Leemos en voz alta, por turnos, un texto breve impreso sobre {tema}; subrayamos las palabras nuevas y respondemos qué dice, por qué lo dice y qué opinamos.',
      'Leemos en silencio un texto impreso relacionado con {tema}, marcamos la idea principal de cada párrafo y la contamos a un compañero con nuestras palabras.',
    ],
    escritura: [
      'Escribimos a mano {escrito} sobre {tema}, revisamos en pareja la ortografía y la puntuación y pasamos en limpio la versión corregida.',
      'Dictado breve con palabras de {tema}; luego cada uno escribe a mano {escrito} usando al menos tres de esas palabras.',
    ],
    comprension_oral: [
      'Escuchamos, sin ver el texto, un relato o una noticia sobre {tema} leído por el maestro; anotamos tres datos que recordamos y los comparamos con el curso.',
      'Escuchamos la explicación de un compañero sobre {tema} y respondemos oralmente: ¿qué dijo?, ¿qué ejemplo dio?, ¿qué le preguntaríamos?',
    ],
    expresion_oral: [
      'Cada estudiante explica en un minuto, frente al curso, una idea sobre {tema}, con voz clara y mirando al público.',
      'Conversatorio en ronda sobre {tema}: cada uno da su opinión con un argumento, respetando el turno de la palabra.',
    ],
    logico: [
      'Ordenamos en secuencia lógica las partes desordenadas de un texto sobre {tema} y explicamos qué pistas nos ayudaron a ordenarlo.',
      'Clasificamos en un cuadro de doble entrada palabras o ideas de {tema} según dos criterios y justificamos cada ubicación.',
    ],
    indagacion: [
      'Formulamos una pregunta sobre {tema}, buscamos la respuesta en libros de la biblioteca o preguntando a un familiar y anotamos de dónde sacamos el dato.',
      'Pequeña encuesta en el curso o en casa sobre {tema}: anotamos las respuestas, las contamos y escribimos una conclusión.',
    ],
    creatividad: [
      'Creamos un final distinto, un afiche o un pequeño diálogo a partir de {tema} y lo presentamos al curso.',
      'Inventamos una adivinanza, un acróstico o una rima con palabras de {tema} y los compartimos en el mural del aula.',
    ],
  },
  matematica: {
    lectura: [
      'Leemos en papel un problema sobre {tema}; subrayamos los datos, encerramos la pregunta y decimos con nuestras palabras qué nos piden antes de resolverlo.',
      'Leemos en voz alta el enunciado de tres problemas de {tema} y, sin resolverlos, decimos qué operación usaríamos y por qué.',
    ],
    escritura: [
      'Escribimos a mano, en {escrito}, cómo resolvimos un problema de {tema}: qué hicimos primero, qué después y cómo comprobamos el resultado.',
      'Cada estudiante redacta a mano un problema propio sobre {tema} con datos de su casa o su comunidad y lo intercambia con un compañero para resolverlo.',
    ],
    comprension_oral: [
      'El maestro dicta oralmente un problema de {tema}, sin escribirlo en la pizarra; lo resolvemos y comparamos los datos que cada uno escuchó.',
      'Cálculo mental: escuchamos operaciones de {tema} dichas en voz alta y anotamos sólo el resultado.',
    ],
    expresion_oral: [
      'Explicamos en voz alta, paso a paso, cómo resolvimos un ejercicio de {tema}, usando las palabras propias de la matemática.',
      'En parejas, uno resuelve un ejercicio de {tema} contando en voz alta lo que piensa y el otro verifica cada paso.',
    ],
    logico: [
      'Resolvemos problemas de {tema} de dificultad creciente, buscamos un patrón o una regla y comprobamos el resultado por otro camino.',
      'Estimamos antes de calcular en ejercicios de {tema} y luego comparamos la estimación con el resultado exacto.',
    ],
    indagacion: [
      'Medimos, contamos o registramos datos reales del aula o la casa relacionados con {tema}, los ordenamos en una tabla y sacamos una conclusión.',
      'Planteamos una pregunta sobre {tema} («¿cuántos…?», «¿cuál es más…?»), hacemos una predicción y la comprobamos con material concreto.',
    ],
    creatividad: [
      'Inventamos un juego, una adivinanza o una historia con problemas de {tema} y lo jugamos con otro grupo.',
      'Construimos con material reciclado un modelo o una figura que represente {tema} y explicamos qué representa cada parte.',
    ],
  },
  ciencias: {
    lectura: [
      'Leemos en papel un texto informativo sobre {tema}, subrayamos los conceptos clave y los organizamos en un esquema.',
      'Lectura compartida de una noticia o ficha científica impresa sobre {tema}; anotamos un dato que nos sorprendió y una pregunta que nos queda.',
    ],
    escritura: [
      'Registramos a mano en el cuaderno, en {escrito}, lo observado sobre {tema}, con fecha y un dibujo rotulado.',
      'Escribimos a mano {escrito} explicando con nuestras palabras un fenómeno de {tema} y por qué ocurre.',
    ],
    comprension_oral: [
      'Escuchamos la explicación del maestro o un audio sobre {tema}, anotamos tres ideas clave y las contrastamos con un compañero.',
      'Escuchamos a un sabio o un familiar de la comunidad hablar sobre {tema} y registramos en qué coincide y en qué se diferencia de lo aprendido.',
    ],
    expresion_oral: [
      'Exponemos en grupo los resultados de una observación sobre {tema}, usando el vocabulario científico de la clase.',
      'Explicamos oralmente un proceso de {tema} con apoyo de un dibujo o una maqueta, en dos minutos.',
    ],
    logico: [
      'Clasificamos y comparamos elementos de {tema} en un cuadro según sus características y establecemos relaciones de causa y efecto.',
      'Interpretamos una tabla o un gráfico con datos de {tema} y respondemos preguntas a partir de los números.',
    ],
    indagacion: [
      'Pequeña indagación sobre {tema}: planteamos una pregunta, formulamos una hipótesis, observamos o experimentamos con materiales sencillos y registramos los resultados.',
      'Observamos en el entorno (patio, casa, comunidad) algo relacionado con {tema}, registramos datos durante varios días y sacamos una conclusión.',
    ],
    creatividad: [
      'Diseñamos una maqueta, un modelo o una infografía sobre {tema} con materiales del entorno.',
      'Proponemos una solución creativa a un problema del entorno relacionado con {tema} y la presentamos con un dibujo o un prototipo.',
    ],
  },
  sociales: {
    lectura: [
      'Leemos en papel una fuente o un texto sobre {tema} e identificamos quién lo escribió, cuándo y con qué intención.',
      'Lectura comentada de un texto impreso sobre {tema}: subrayamos con colores distintos los hechos y las opiniones.',
    ],
    escritura: [
      'Escribimos a mano {escrito} explicando las causas y las consecuencias de {tema}.',
      'Redactamos a mano, en {escrito}, una carta o una crónica como si viviéramos en la época o el lugar de {tema}.',
    ],
    comprension_oral: [
      'Escuchamos el testimonio de un familiar o una persona mayor de la comunidad sobre {tema} y registramos sus ideas principales.',
      'Escuchamos una entrevista o un relato sobre {tema} y respondemos qué se dijo y qué se quiso decir.',
    ],
    expresion_oral: [
      'Debate en el curso sobre {tema}: dos posturas, cada una con sus argumentos, respetando el turno de la palabra.',
      'Exposición breve sobre {tema} con apoyo de un mapa o una línea de tiempo dibujada a mano.',
    ],
    logico: [
      'Elaboramos una línea de tiempo o un mapa conceptual de {tema}, relacionando causas, hechos y consecuencias.',
      'Comparamos en un cuadro dos épocas, lugares o actores de {tema} según criterios definidos en clase.',
    ],
    indagacion: [
      'Investigamos {tema} en la comunidad: entrevistamos a una persona, consultamos un documento y contrastamos las dos fuentes.',
      'Analizamos datos (población, mapas, estadísticas) relacionados con {tema} y escribimos una conclusión fundamentada.',
    ],
    creatividad: [
      'Representamos {tema} en una dramatización, una historieta o un afiche y explicamos el mensaje al curso.',
      'Diseñamos una propuesta para nuestra comunidad inspirada en {tema} y la presentamos en un mural.',
    ],
  },
}

const sinTildes = (s) =>
  String(s ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')

/**
 * El grupo de actividades de un área, o null si el área todavía no tiene banco.
 * Primera tanda (pedido del 15-10-2026): Primaria Comunicación y Lenguajes,
 * Matemática y Ciencias Naturales; Secundaria Comunicación y Lenguajes,
 * Ciencias Sociales y Biología-Geografía.
 */
export function familiaDelArea({ nivel, area }) {
  const n = sinTildes(nivel)
  const a = sinTildes(area)
  const primaria = n.includes('primaria')
  const secundaria = n.includes('secundaria')
  if (!primaria && !secundaria) return null
  if (/comunicacion|lenguaje/.test(a) && !/originaria|extranjera/.test(a)) return 'lenguaje'
  if (primaria && /matematica/.test(a)) return 'matematica'
  if (primaria && /ciencias naturales/.test(a)) return 'ciencias'
  if (secundaria && /biologia/.test(a)) return 'ciencias'
  if (secundaria && /ciencias sociales/.test(a)) return 'sociales'
  return null
}

const rellenar = (plantilla, { tema, escrito }) =>
  plantilla.replaceAll('{tema}', `«${tema}»`).replaceAll('{escrito}', escrito)

/**
 * Las siete capacidades listas para una semana: su actividad adaptada al tema y
 * el criterio que la evaluaría. `null` si el área no tiene banco o no hay tema.
 */
export function capacidadesDeLaSemana({ nivel, area, titulo, semana = 1 }) {
  const familia = familiaDelArea({ nivel, area })
  const tema = String(titulo ?? '').trim()
  if (!familia || !tema) return null
  // En Primaria, tres oraciones son un escrito real; en Secundaria, un párrafo.
  const escrito = sinTildes(nivel).includes('primaria')
    ? 'tres oraciones'
    : 'un párrafo de cinco a ocho líneas'
  const variante = (Number(semana) - 1) % 2 === 1 ? 1 : 0
  return CAPACIDADES.map((c) => ({
    id: c.id,
    nombre: c.nombre,
    emoji: c.emoji,
    respaldo: c.respaldo,
    actividad: rellenar(ACTIVIDADES[familia][c.id][variante], { tema, escrito }),
    criterio: { dimension: c.dimension, texto: rellenar(c.criterio, { tema, escrito }) },
  }))
}

/** La línea que se suma a la Práctica del PDC. */
export const lineaDeCapacidad = (item) =>
  `Fortalecimiento · ${item.nombre} (${item.respaldo}): ${item.actividad}`

/**
 * El criterio de capacidad del área, sólo si sigue vigente: la semana conserva
 * el mismo tema y la capacidad sigue elegida. Si el maestro cambió el tema o
 * quitó la capacidad, el criterio se cae solo en vez de quedar huérfano.
 */
export function criterioCapacidadVigente(areaObj) {
  const cc = areaObj?.criterioCapacidad
  if (!cc?.texto || !['SABER', 'HACER'].includes(cc.dimension)) return null
  const s = areaObj?.semanas?.[Number(cc.semana) - 1]
  const caps = s?.capacidades
  if (!s?.contenido || s.contenido.id !== cc.contenidoId) return null
  if (caps?.contenidoId !== cc.contenidoId) return null
  if (!caps.items?.some((i) => i.id === cc.capacidad)) return null
  return cc
}
