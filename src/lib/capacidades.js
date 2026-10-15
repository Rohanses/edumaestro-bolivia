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

// ── En la Ruta de refuerzo del Cuaderno ──────────────────────────────────────
// En Secundaria no hay Anexo 2: el Ministerio no trae indicadores por año. Las
// capacidades hacen ese papel —un indicador observable por capacidad, el mismo
// en todos los años— con el semáforo de la estrategia (NL / EP / L). Redacción
// del equipo, no del Ministerio, y así lo dice la pantalla.

export const RUTA_CAPACIDADES = {
  lectura: {
    hoja: {
      N: 'Lee el texto que te dio tu maestra o maestro señalando cada palabra con el dedo. Copia aquí las tres palabras que más te costaron y dibuja lo que entendiste.',
      P: 'Lee el texto y escribe con tus palabras de qué trata, en dos o tres oraciones. Subraya en el texto la idea más importante.',
      L: 'Lee el texto y responde: ¿qué dice?, ¿por qué crees que lo escribieron?, ¿qué opinas tú? Recomiéndalo a un compañero en una oración.',
    },
    indicador:
      'Lee en papel textos de su año de escolaridad y explica con sus palabras lo que dicen.',
    estaciones: [
      'Lectura en voz alta en pareja, con un texto corto impreso: uno lee, el otro sigue con el dedo.',
      'Antes de leer, anticipar por el título y las imágenes; después, contar con sus palabras qué pasó.',
      'Subrayar la idea principal de cada párrafo y armar con ellas un resumen de tres líneas.',
    ],
    casa: {
      N: 'Lean juntos 10 minutos un texto corto en papel (una etiqueta, una noticia, un cuento), señalando con el dedo.',
      P: 'Que lea en voz alta un texto corto y les cuente con sus palabras qué entendió.',
      L: 'Que elija algo para leer, lo lea solo y les recomiende por qué vale la pena.',
    },
  },
  escritura: {
    hoja: {
      N: 'Copia con tu mejor letra las oraciones de la pizarra. Encierra con un color las mayúsculas y los puntos.',
      P: 'Escribe a mano tres oraciones sobre el tema. Revisa: ¿empiezan con mayúscula?, ¿terminan con punto?, ¿se entiende tu letra?',
      L: 'Escribe a mano un párrafo de cinco a ocho líneas sobre el tema. Después revísalo y corrige por lo menos dos cosas.',
    },
    indicador: 'Escribe a mano textos ordenados y legibles, cuidando la ortografía.',
    estaciones: [
      'Copia y dictado breve de palabras y oraciones del tema, corrigiendo juntos al final.',
      'Escribir a mano, con un modelo a la vista, un texto corto de pocas oraciones.',
      'Revisar el propio texto con una lista corta (mayúsculas, puntos, tildes) y pasarlo en limpio.',
    ],
    casa: {
      N: 'Que copie a mano, con letra clara, una receta o una lista de compras de la casa.',
      P: 'Que escriba a mano tres oraciones sobre lo que hizo hoy, y las lean juntos buscando errores.',
      L: 'Que escriba a mano una carta corta a un familiar y la revise antes de entregarla.',
    },
  },
  comprension_oral: {
    hoja: {
      N: 'Escucha lo que lee tu maestra o maestro. Dibuja lo que pasó y escribe una palabra debajo de cada dibujo.',
      P: 'Escucha con atención y responde: ¿qué pasó?, ¿quiénes participan?, ¿dónde y cuándo ocurre?',
      L: 'Escucha y anota las tres ideas más importantes. Escribe una pregunta que le harías a quien habló.',
    },
    indicador: 'Escucha con atención y recupera las ideas principales de lo que oye.',
    estaciones: [
      'Escuchar instrucciones cortas y seguirlas paso a paso (dibujar, ordenar, ubicar).',
      'Escuchar un relato breve sin verlo escrito y responder qué, quién, dónde y cuándo.',
      'Escuchar una explicación o un audio y anotar tres ideas clave para compararlas con un compañero.',
    ],
    casa: {
      N: 'Denle dos o tres instrucciones seguidas («trae…, pon…, cierra…») y celebren cuando las cumpla en orden.',
      P: 'Cuéntenle una historia de la familia y pídanle que se la cuente de vuelta.',
      L: 'Escuchen juntos una noticia de la radio y conversen qué pasó y qué opinan.',
    },
  },
  expresion_oral: {
    hoja: {
      N: 'Prepara lo que vas a contar: dibuja tres cuadros (inicio, medio y final) y cuéntalo a tu grupo.',
      P: 'Escribe tres ideas que vas a decir sobre el tema y un ejemplo. Practica diciéndolas en voz alta.',
      L: 'Prepara tu exposición: tu opinión, dos argumentos y un ejemplo. Anota una pregunta que podrían hacerte y cómo la responderías.',
    },
    indicador: 'Expresa oralmente sus ideas con claridad, orden y volumen adecuado.',
    estaciones: [
      'Contar algo conocido en pocas oraciones, con preguntas de apoyo del maestro.',
      'Explicar en un minuto una idea del tema frente a un grupo pequeño.',
      'Exponer o debatir ante el curso, con un argumento y un ejemplo.',
    ],
    casa: {
      N: 'En la comida, pregúntenle cómo le fue y escuchen hasta el final sin completarle las frases.',
      P: 'Pídanle que les explique algo que aprendió en clase, como si ustedes fueran sus estudiantes.',
      L: 'Que les cuente su opinión sobre algo de la comunidad y la defienda con una razón.',
    },
  },
  logico: {
    hoja: {
      N: 'Resuelve con material (granos, tapas) los problemas que te dé tu maestra o maestro y dibuja cómo lo hiciste.',
      P: 'Resuelve el problema: anota los datos, haz un dibujo o esquema, calcula y comprueba tu resultado.',
      L: 'Resuelve el problema por dos caminos distintos. Después inventa uno parecido y resuélvelo.',
    },
    indicador:
      'Razona para resolver problemas, estableciendo relaciones y comprobando sus resultados.',
    estaciones: [
      'Resolver con material concreto (granos, tapas, regla) problemas cortos, de uno en uno.',
      'Representar el problema con un dibujo o esquema antes de calcular, y comprobar el resultado.',
      'Inventar problemas parecidos y resolverlos por otro camino.',
    ],
    casa: {
      N: 'Cuenten, junten y repartan cosas de la casa (granos, tapitas, monedas) 10 minutos.',
      P: 'Resuelvan juntos tres problemas de la vida diaria (compras, recetas), dibujando cómo lo pensaron.',
      L: 'Que invente un problema con precios del mercado y les explique cómo lo resolvió.',
    },
  },
  indagacion: {
    hoja: {
      N: 'Observa lo que te muestra tu maestra o maestro y dibújalo. Escribe una cosa que te llamó la atención.',
      P: 'Escribe tu pregunta, lo que crees que va a pasar, lo que observaste y tu conclusión.',
      L: 'Diseña tu pequeña investigación: tu pregunta, qué vas a hacer, una tabla para los datos y tu conclusión.',
    },
    indicador: 'Formula preguntas, registra datos y saca conclusiones sobre lo que observa.',
    estaciones: [
      'Observar algo concreto y dibujar lo que se ve, con ayuda de preguntas guía.',
      'Hacer una predicción, comprobarla con un experimento sencillo y anotar el resultado en una tabla.',
      'Plantear su propia pregunta, diseñar cómo responderla y presentar la conclusión.',
    ],
    casa: {
      N: 'Observen juntos algo de la casa (una planta, el agua al hervir) y que dibuje lo que ve.',
      P: 'Que haga una pregunta sobre algo de la casa, adivine la respuesta y la comprueben juntos.',
      L: 'Que anote durante una semana un dato de la casa (el clima, una planta) y les diga qué descubrió.',
    },
  },
  creatividad: {
    hoja: {
      N: 'Cambia una parte del modelo que te dio tu maestra o maestro (el final, el color o el material) y dibuja cómo quedó.',
      P: 'Crea algo nuevo sobre el tema (un afiche, un dibujo o un cuento corto) y explica en una oración qué quisiste decir.',
      L: 'Propón dos ideas distintas para resolver un problema del tema. Elige una y explica por qué es la mejor.',
    },
    indicador: 'Propone ideas y producciones propias, distintas del modelo dado.',
    estaciones: [
      'Completar o cambiar una parte de un modelo (un final, un color, un material).',
      'Crear algo nuevo con una consigna abierta y materiales a elección.',
      'Proponer varias soluciones a un mismo problema y elegir la mejor, explicando por qué.',
    ],
    casa: {
      N: 'Con papel y cosas que ya no usan, que arme algo libre y les cuente qué es.',
      P: 'Denle un reto («haz un juguete con tres cosas») y celebren las ideas, no sólo el resultado.',
      L: 'Que invente un juego, una canción o un cuento y lo comparta con la familia.',
    },
  },
}

/**
 * La consigna de la hoja del estudiante para su estación (N, P o L): en papel y
 * a mano, como pide el Art. 52. Sin estudiantes con cuenta: la hoja la imprime
 * el maestro con el nombre de cada uno.
 */
export const hojaDeCapacidad = (indId, nivel) =>
  RUTA_CAPACIDADES[capacidadDeInd(indId)]?.hoja?.[nivel] ?? ''

/** Id del indicador de una capacidad en la Ruta de refuerzo. */
export const indDeCapacidad = (id) => `cap-${id}`
export const capacidadDeInd = (indId) => String(indId ?? '').replace(/^cap-/, '')

/** Lo que la familia puede hacer en casa para el indicador y grupo, o ''. */
export const casaDeCapacidad = (indId, nivel) =>
  RUTA_CAPACIDADES[capacidadDeInd(indId)]?.casa?.[nivel] ?? ''

/**
 * Qué capacidades se trabajaron en un conjunto de textos de PDC (sus momentos),
 * contando semanas. Se lee del texto guardado porque es lo único que tienen
 * los PDC ya descargados: la línea «Fortalecimiento · Lectura (…)» la puso
 * `lineaDeCapacidad`.
 * @returns { [capId]: semanas }
 */
export function capacidadesTrabajadas(textos = []) {
  const cuenta = {}
  for (const t of textos) {
    for (const c of CAPACIDADES) {
      if (String(t ?? '').includes(`Fortalecimiento · ${c.nombre} (`))
        cuenta[c.id] = (cuenta[c.id] ?? 0) + 1
    }
  }
  return cuenta
}
