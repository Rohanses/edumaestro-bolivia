/**
 * Proponer criterios de evaluación y evidencia a partir del desempeño precisado
 * (pieza 4 del plan de Perú, 27-12-2026). Sin IA, como el resto de la app: el
 * desempeño del CNEB ya es una lista de acciones observables («Representa…;
 * usa…; dice…»), así que cada acción es un criterio. El docente lo revisa: es
 * una propuesta, no el texto final.
 *
 * POR QUÉ partir por verbos y no por comas: «papa, chuño y quinua» lleva comas
 * y no son tres criterios. Sólo se corta donde empieza una acción nueva.
 */

// Verbos con que el CNEB redacta desempeños de Primaria (3.ª persona).
const VERBOS = [
  'adecúa',
  'argumenta',
  'clasifica',
  'compara',
  'comprueba',
  'construye',
  'continúa',
  'cuenta',
  'deduce',
  'describe',
  'desarrolla',
  'dibuja',
  'dice',
  'distingue',
  'elabora',
  'emplea',
  'escribe',
  'establece',
  'estima',
  'explica',
  'expresa',
  'identifica',
  'incorpora',
  'infiere',
  'interpreta',
  'justifica',
  'lee',
  'mide',
  'modela',
  'obtiene',
  'opina',
  'ordena',
  'organiza',
  'participa',
  'plantea',
  'predice',
  'propone',
  'realiza',
  'reconoce',
  'recupera',
  'reflexiona',
  'registra',
  'relaciona',
  'representa',
  'resuelve',
  'revisa',
  'selecciona',
  'traduce',
  'ubica',
  'usa',
  'utiliza',
  'verifica',
]
const VERBO = new RegExp(`^(${VERBOS.join('|')})\\b`, 'i')

const MAX_CRITERIOS = 5

const mayuscula = (t) => t.charAt(0).toUpperCase() + t.slice(1)

/** Acciones del desempeño, una por criterio. */
export function criteriosDesdeDesempeno(desempeno) {
  const texto = String(desempeno ?? '')
    .replace(/\s+/g, ' ')
    .trim()
  if (!texto) return []
  const v = `(?=(?:${VERBOS.join('|')})\\b)`
  // Sólo se corta en ; . : o donde una coma o «y» abre una acción nueva.
  const corte = new RegExp(`[;.:]\\s*|,\\s*(?:y\\s+|e\\s+)?${v}|\\s+y\\s+${v}`, 'i')
  const acciones = texto
    .split(corte)
    .map((t) => t.trim().replace(/^y\s+/i, ''))
    .filter((t) => t.length > 3)
    .map(mayuscula)
  return [...new Set(acciones)].slice(0, MAX_CRITERIOS)
}

// Un criterio observable por capacidad, para completar cuando el desempeño trae
// una sola acción. Redactados como conducta del estudiante, no como la capacidad.
const POR_CAPACIDAD = {
  'Obtiene información del texto oral': 'Recupera información explícita de lo que escucha',
  'Infiere e interpreta información del texto oral':
    'Dice de qué trata lo que escuchó y explica el propósito',
  'Adecúa, organiza y desarrolla las ideas de forma coherente y cohesionada':
    'Ordena sus ideas en torno a un tema',
  'Utiliza recursos no verbales y paraverbales de forma estratégica':
    'Usa gestos, volumen y entonación adecuados al hablar',
  'Interactúa estratégicamente con distintos interlocutores':
    'Espera su turno y responde a lo que dicen sus compañeros',
  'Reflexiona y evalúa la forma, el contenido y contexto del texto oral':
    'Opina sobre lo que escuchó dando una razón',
  'Obtiene información del texto escrito': 'Ubica información explícita en el texto',
  'Infiere e interpreta información del texto': 'Deduce el tema y el propósito del texto',
  'Reflexiona y evalúa la forma, el contenido y contexto del texto':
    'Opina sobre el texto con razones',
  'Adecúa el texto a la situación comunicativa':
    'Escribe considerando el propósito y el destinatario',
  'Organiza y desarrolla las ideas de forma coherente y cohesionada':
    'Ordena sus ideas sin repetir ni salirse del tema',
  'Utiliza convenciones del lenguaje escrito de forma pertinente':
    'Usa mayúsculas y signos de puntuación donde corresponde',
  'Reflexiona y evalúa la forma, el contenido y contexto del texto escrito':
    'Revisa su texto y corrige lo que hace falta',
  'Traduce cantidades a expresiones numéricas': 'Plantea la operación que resuelve el problema',
  'Comunica su comprensión sobre los números y las operaciones':
    'Explica con material o dibujos lo que significan los números',
  'Usa estrategias y procedimientos de estimación y cálculo':
    'Resuelve con una estrategia de cálculo y la explica',
  'Argumenta afirmaciones sobre las relaciones numéricas y las operaciones':
    'Justifica su respuesta con un ejemplo',
  'Traduce datos y condiciones a expresiones algebraicas y gráficas':
    'Representa el patrón o la equivalencia con material, dibujos o números',
  'Comunica su comprensión sobre las relaciones algebraicas': 'Explica cómo cambia el patrón',
  'Usa estrategias y procedimientos para encontrar equivalencias y reglas generales':
    'Encuentra la regla y la usa para continuar',
  'Argumenta afirmaciones sobre relaciones de cambio y equivalencia':
    'Comprueba su regla con un caso nuevo',
  'Modela objetos con formas geométricas y sus transformaciones':
    'Relaciona objetos del entorno con formas geométricas',
  'Comunica su comprensión sobre las formas y relaciones geométricas':
    'Describe las formas con sus elementos',
  'Usa estrategias y procedimientos para orientarse en el espacio':
    'Ubica objetos y rutas con puntos de referencia',
  'Argumenta afirmaciones sobre relaciones geométricas':
    'Explica por qué una figura cumple una propiedad',
  'Representa datos con gráficos y medidas estadísticas o probabilísticas':
    'Organiza los datos en tablas y gráficos',
  'Comunica su comprensión de los conceptos estadísticos y probabilísticos':
    'Lee la información de la tabla o el gráfico',
  'Usa estrategias y procedimientos para recopilar y procesar datos':
    'Recoge datos con preguntas sencillas y los registra',
  'Sustenta conclusiones o decisiones con base en la información obtenida':
    'Saca una conclusión a partir de los datos',
}

export const criterioDeCapacidad = (c) => POR_CAPACIDAD[c] ?? null

const MIN_CRITERIOS = 3

// Lo que el estudiante entrega, por palabra clave del desempeño (lo primero que encaja gana).
const EVIDENCIAS = [
  [/pictograma|gráfico|barras/i, 'Tabla y gráfico elaborados en papelote o cuaderno'],
  [/patr[oó]n|secuencia|regla/i, 'Patrón continuado en cuadrícula con su regla escrita'],
  [
    /medi[dr]|longitud|masa|capacidad|tiempo/i,
    'Registro de las mediciones y explicación del procedimiento',
  ],
  [/plano|croquis|ubica|desplazamiento/i, 'Croquis o plano con la ruta y los puntos de referencia'],
  [
    /figura|cuerpo|geom[eé]tric|sim[eé]tr/i,
    'Figuras o cuerpos construidos y descritos con sus elementos',
  ],
  [
    /fracci|decimal|porcentaje|n[uú]mero|operaci|suma|resta|multiplic|divi/i,
    'Problemas resueltos en el cuaderno con la estrategia explicada',
  ],
  [
    /invitaci|carta|afiche|receta|noticia|cuento|texto|escrib/i,
    'Texto escrito en su versión final',
  ],
  [/lee|lectura|texto le[ií]do/i, 'Respuestas a preguntas sobre el texto leído'],
  [/expone|narra|oral|dialog|convers|opina/i, 'Participación oral registrada por el docente'],
]

const EVIDENCIA_POR_COMPETENCIA = {
  oral: 'Participación oral registrada por el docente',
  lee: 'Respuestas a preguntas sobre el texto leído',
  escribe: 'Texto escrito en su versión final',
  cantidad: 'Problemas resueltos en el cuaderno con la estrategia explicada',
  regularidad: 'Patrón continuado en cuadrícula con su regla escrita',
  forma: 'Figuras o croquis elaborados y explicados',
  datos: 'Tabla y gráfico elaborados en papelote o cuaderno',
}

export function evidenciaSugerida(desempeno, competenciaId) {
  const t = String(desempeno ?? '')
  for (const [re, ev] of EVIDENCIAS) if (re.test(t)) return ev
  return EVIDENCIA_POR_COMPETENCIA[competenciaId] ?? ''
}

/**
 * Aplica la propuesta a un propósito sin pisar lo que el docente ya escribió:
 * los criterios nuevos se suman a los suyos (sin repetir) y la evidencia sólo
 * se llena si estaba vacía.
 */
export function proponerParaProposito(p) {
  const propios = (p.criterios ?? []).map((c) => String(c).trim()).filter(Boolean)
  const vistos = new Set(propios.map((c) => c.toLowerCase()))
  const nuevos = []
  const sumar = (c) => {
    if (c && !vistos.has(c.toLowerCase())) {
      vistos.add(c.toLowerCase())
      nuevos.push(c)
    }
  }
  criteriosDesdeDesempeno(p.desempeno).forEach(sumar)
  // Una sola acción no alcanza para una lista de cotejo: se completa con las capacidades.
  for (const cap of p.capacidades ?? []) {
    if (propios.length + nuevos.length >= Math.max(MIN_CRITERIOS, (p.capacidades ?? []).length))
      break
    sumar(criterioDeCapacidad(cap))
  }
  return {
    ...p,
    criterios: [...propios, ...nuevos],
    evidencia: String(p.evidencia ?? '').trim() || evidenciaSugerida(p.desempeno, p.competencia),
    instrumento: p.instrumento || 'Lista de cotejo',
  }
}
