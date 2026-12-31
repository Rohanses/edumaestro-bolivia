/**
 * Lo que dice el búho al terminar una ronda (dueño, 31-12-2026, «chispas por
 * aprender»): no «¡terminaste!», sino LO QUE el niño ya sabe hacer, con sus
 * palabras: «¡Ya sabes resolver sumas y restas con números naturales!».
 *
 * Los aprendizajes del Anexo 1 están escritos como sustantivos («Resolución
 * de adiciones…»); aquí se pasan a verbo para hablarle al niño. Si una frase
 * no se puede pasar, se dice el aprendizaje tal cual.
 */
const VERBO = {
  lectura: 'leer',
  escritura: 'escribir',
  resolución: 'resolver',
  reconocimiento: 'reconocer',
  comparación: 'comparar',
  ordenación: 'ordenar',
  seriación: 'hacer series',
  comprensión: 'comprender',
  descripción: 'describir',
  medición: 'medir',
  multiplicación: 'multiplicar',
  división: 'dividir',
  adición: 'sumar',
  sustracción: 'restar',
  representación: 'representar',
  estimación: 'estimar',
  interpretación: 'interpretar',
  clasificación: 'clasificar',
  conversión: 'convertir',
  identificación: 'identificar',
  aplicación: 'aplicar',
  expresión: 'expresar',
  uso: 'usar',
  empleo: 'usar',
  narración: 'narrar',
  discriminación: 'distinguir',
  exposición: 'exponer',
  producción: 'producir',
  argumentación: 'argumentar',
  análisis: 'analizar',
  resolucion: 'resolver',
}
// Las que no siguen el molde «Sustantivo de…» (o que salen torpes), escritas a mano.
const FIJAS = [
  [/^Seriación y secuencias/, 'hacer series y secuencias con objetos, figuras y números'],
  [/^Comprensión básica de la multiplicación/, 'entender la multiplicación y la división'],
  [/^Multiplicación y división exacta/, 'multiplicar y dividir números naturales'],
  [/^Secuencias numéricas mediante reglas/, 'armar secuencias numéricas con reglas sencillas'],
  [/^Lectura e interpretación de gráficos/, 'leer e interpretar gráficos de barras y circulares'],
  [/^Expresión oral/, 'expresarte con claridad'],
  [/^Descripción y narración/, 'describir y narrar con buenas palabras'],
  [/^Lectura con fluidez de cualquier/, 'leer con fluidez cualquier texto de tu nivel'],
  [/^Lectura con fluidez/, 'leer con fluidez'],
  [/^Lectura fluida/, 'leer con fluidez distintos tipos de texto'],
  [
    /^Comprensión literal, inferencial y crítica/,
    'comprender lo que dice un texto, lo que da a entender y opinar sobre él',
  ],
  [/^Comprensión, diferenciando hechos/, 'distinguir hechos de opiniones'],
  [/^Exposiciones y diálogos/, 'exponer y dialogar dando razones'],
  [/^Exposición de temas y expresión de opiniones/, 'exponer temas y dar opiniones con fundamento'],
  [/^Comprensión y relación de información/, 'comprender textos y relacionarlos con la vida real'],
  [/^Interpretación y valoración de distintos mensajes orales/, 'interpretar mensajes orales'],
  [/^Empleo correcto de la lengua escrita/, 'escribir correctamente'],
]
const ARTICULO = { del: 'el', 'de la': 'la', 'de los': 'los', 'de las': 'las', de: '' }

/** «Resolución de adiciones y sustracciones…» → «resolver adiciones y sustracciones…». */
export function enVerbo(texto) {
  const fija = FIJAS.find(([re]) => re.test(String(texto ?? '').trim()))
  if (fija) return fija[1]
  const t = String(texto ?? '')
    .trim()
    .replace(/\s+/g, ' ')
    // Lo largo del final («mediante el sistema…», «en diferentes contextos») no le dice nada al niño.
    .split(/ mediante | a partir de |[.;:(]/)[0]
    .replace(/,\s*$/, '')
    .trim()
  const m = /^([\p{L}]+),?(?: y ([\p{L}]+))? (del|de la|de los|de las|de) (.+)$/iu.exec(t)
  if (!m) return null
  const v1 = VERBO[m[1].toLowerCase()]
  const v2 = m[2] ? VERBO[m[2].toLowerCase()] : null
  if (!v1 || (m[2] && !v2)) return null
  const art = ARTICULO[m[3].toLowerCase()]
  return `${v1}${v2 ? ` y ${v2}` : ''} ${art ? `${art} ` : ''}${m[4]}`
    .trim()
    .replace(/\badiciones\b/g, 'sumas')
    .replace(/\bsustracciones\b/g, 'restas')
    .replace(/\badición\b/g, 'suma')
    .replace(/\bsustracción\b/g, 'resta')
}

/**
 * La frase del búho para una ronda. `ya` = lo logró (subió, superó o casi todo
 * solo); si no, se dice lo que está aprendiendo, sin retarlo.
 */
export function loAprendido(texto, ya) {
  const v = enVerbo(texto)
  if (ya) return v ? `¡Ya sabes ${v}!` : `¡Ya lo sabes: ${String(texto).replace(/\.$/, '')}!`
  return v
    ? `Estás aprendiendo a ${v}. ¡Cada acierto te acerca!`
    : `Estás aprendiendo: ${String(texto).replace(/\.$/, '')}.`
}
