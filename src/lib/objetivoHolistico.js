/**
 * Validación de redacción del OBJETIVO HOLÍSTICO según el marco SEP/MESCP.
 *
 * Reglas oficiales (documentos y talleres del Sistema Educativo Plurinacional):
 *  - Primera persona del plural ("nosotros"): Fortalecemos, Formamos, Desarrollamos…
 *  - Tiempo presente y modo indicativo.
 *  - Claro, específico, concreto y EVALUABLE (suele cerrar con una finalidad: "…para …").
 *  - Integra las dimensiones que se evalúan: Ser · Saber · Hacer. En la gestión
 *    2026 Educación Regular no trabaja el Decidir (RM 0001/2026, Art. 29 II); sí
 *    lo hace EPJA (CEA), que tiene su propia norma: ahí se pide con `conDecidir`.
 *
 * Es una GUÍA, no un bloqueo: devuelve estados (ok/aviso/falta) y pistas para que
 * el docente mejore la redacción. Heurística en español, tolerante a acentos.
 */

const sinAcentos = (s) =>
  (s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .toLowerCase()

// Pistas léxicas por dimensión (marco SEP). No son exhaustivas: orientan al docente.
const PISTAS_DIMENSIONES = {
  ser: [
    'valor',
    'valores',
    'principio',
    'etico',
    'moral',
    'espiritualidad',
    'respeto',
    'identidad',
    'convivencia',
    'reciprocidad',
    'comunitario',
  ],
  saber: [
    'comprend',
    'conoc',
    'analiz',
    'saber',
    'saberes',
    'teoria',
    'teorias',
    'conocimiento',
    'pensamiento',
    'reflexion',
    'cognitiv',
  ],
  hacer: [
    'practic',
    'aplica',
    'produc',
    'elabora',
    'destreza',
    'habilidad',
    'tecnica',
    'experiment',
    'construy',
    'desarroll',
  ],
  decidir: [
    'decision',
    'decid',
    'autodeterminacion',
    'autonomia',
    'critic',
    'transform',
    'voluntad',
    'compromiso',
    'comunidad',
    'social',
  ],
}

export const ETIQUETAS_DIMENSION = {
  ser: 'Ser',
  saber: 'Saber',
  hacer: 'Hacer',
  decidir: 'Decidir',
}

// Palabras vacías: no aportan al "tema" del plan, se descartan al extraer claves.
const STOPWORDS = new Set([
  'de', 'del', 'la', 'las', 'el', 'los', 'un', 'una', 'unos', 'unas', 'en', 'y', 'o', 'a',
  'al', 'con', 'para', 'por', 'su', 'sus', 'se', 'que', 'lo', 'le', 'les', 'como', 'desde',
  'entre', 'sobre', 'sin', 'mas', 'muy', 'sus', 'este', 'esta', 'estos', 'estas',
])

// Términos pedagógicos genéricos que aparecen en CASI TODO holístico (las pistas de
// dimensión y similares). No sirven para decidir si el TEMA concreto está nombrado:
// si el tema sólo coincide en estas, no cuenta como mencionado.
const GENERICO_TEMA = new Set([
  'comprension', 'comprensiva', 'comprensivo', 'comprende', 'practica', 'produccion',
  'desarrollo', 'desarrollar', 'conocimiento', 'conocimientos', 'saber', 'saberes',
  'teoria', 'teorias', 'valor', 'valores', 'principio', 'principios', 'comunidad',
  'comunitario', 'comunitarios', 'comunitaria', 'pensamiento', 'critico', 'critica',
  'decision', 'decisiones', 'habilidad', 'habilidades', 'destreza', 'destrezas',
  'aplicacion', 'integral', 'espiritualidad', 'respeto', 'identidad', 'convivencia',
  'reciprocidad', 'etico', 'moral', 'cognitivo', 'reflexion', 'voluntad', 'compromiso',
  'social', 'transformar', 'autodeterminacion', 'autonomia', 'cualidades', 'capacidades',
])

/** Palabras significativas (≥4 letras, sin stopwords) de un título de contenido. */
function clavesDeTema(titulo) {
  return sinAcentos(titulo)
    .split(/[^a-zñ]+/i)
    .filter((w) => w.length >= 4 && !STOPWORDS.has(w))
}

/** Palabras DISTINTIVAS del tema (descarta términos pedagógicos genéricos). */
function clavesDistintivas(titulo) {
  return clavesDeTema(titulo).filter((w) => !GENERICO_TEMA.has(w))
}

/**
 * ¿El texto del holístico menciona el tema? Coincide por una palabra distintiva
 * (completa, o raíz de 6 letras para palabras ≥7 → tolera plural/género). Si el
 * título no tiene palabras distintivas, busca la frase completa del título.
 */
function temaMencionado(textoNorm, titulo) {
  const distintivas = clavesDistintivas(titulo)
  if (distintivas.length === 0) {
    const frase = sinAcentos(titulo).trim()
    return frase ? textoNorm.includes(frase) : false
  }
  return distintivas.some(
    (c) => textoNorm.includes(c) || (c.length >= 7 && textoNorm.includes(c.slice(0, 6))),
  )
}

/**
 * Detecta si el texto arranca con un verbo en 1ª persona del plural del presente
 * de indicativo (terminación -amos/-emos/-imos), evitando falsos del futuro
 * (-remos: "formaremos") y del pasado (-bamos/-iamos: "formábamos").
 */
function analizarPersona(texto) {
  const limpio = sinAcentos(texto).trim()
  if (!limpio) return { estado: 'falta', ayuda: 'Empieza con un verbo: "Fortalecemos…", "Formamos…".' }
  const primera = limpio.split(/\s+/)[0] ?? ''
  const esFuturo = /remos$/.test(primera) // formaremos, fortaleceremos
  const esPasado = /(bamos|iamos)$/.test(primera) // formábamos, fortalecíamos
  const esPlural = /(amos|emos|imos)$/.test(primera)
  if (esFuturo)
    return {
      estado: 'aviso',
      ayuda: 'Parece futuro ("…remos"). Usa presente: "Formamos", no "Formaremos".',
    }
  if (esPasado)
    return { estado: 'aviso', ayuda: 'Parece pasado. Usa presente de indicativo.' }
  if (esPlural) return { estado: 'ok', ayuda: '' }
  return {
    estado: 'falta',
    ayuda: 'Redacta en 1ª persona del plural y presente: "Fortalecemos…", "Desarrollamos…".',
  }
}

function analizarEvaluable(texto) {
  const t = (texto ?? '').trim()
  const tieneFinalidad = /\bpara\b/i.test(t) // los holísticos cierran con "…para [finalidad]"
  const suficiente = t.length >= 60
  if (suficiente && tieneFinalidad) return { estado: 'ok', ayuda: '' }
  if (!suficiente)
    return {
      estado: 'falta',
      ayuda: 'Demasiado breve para ser evaluable. Detalla qué se desarrolla y para qué.',
    }
  return {
    estado: 'aviso',
    ayuda: 'Cierra con la finalidad transformadora ("…para …") para hacerlo evaluable.',
  }
}

/** Las dimensiones que se piden: Regular 2026 sin Decidir; CEA (EPJA) con él. */
export function dimensionesDe({ conDecidir = false } = {}) {
  return Object.keys(ETIQUETAS_DIMENSION).filter((d) => conDecidir || d !== 'decidir')
}

/** Marca qué dimensiones aparecen según pistas léxicas. */
export function dimensionesPresentes(texto, { conDecidir = false } = {}) {
  const limpio = sinAcentos(texto)
  return Object.fromEntries(
    dimensionesDe({ conDecidir }).map((dim) => [
      dim,
      PISTAS_DIMENSIONES[dim].some((p) => limpio.includes(p)),
    ]),
  )
}

/**
 * Analiza si el/los tema(s) del plan (títulos de los contenidos elegidos) están
 * inmersos en el objetivo holístico. En el SEP, el holístico nombra el contenido
 * que se desarrolla y de él se desprende el objetivo de aprendizaje.
 */
function analizarTema(texto, temas) {
  const lista = (temas ?? []).filter((t) => (t ?? '').trim())
  if (lista.length === 0)
    return {
      estado: 'falta',
      ayuda: 'Elige los contenidos del plan: el tema debe nombrarse en el objetivo holístico.',
      temasMencionados: [],
      temasFaltantes: [],
    }
  const textoNorm = sinAcentos(texto)
  const temasMencionados = lista.filter((t) => temaMencionado(textoNorm, t))
  const temasFaltantes = lista.filter((t) => !temaMencionado(textoNorm, t))
  if (temasMencionados.length === lista.length)
    return { estado: 'ok', ayuda: '', temasMencionados, temasFaltantes }
  if (temasMencionados.length > 0)
    return {
      estado: 'aviso',
      ayuda: `Falta nombrar: ${temasFaltantes.map((t) => `"${t}"`).join(', ')}.`,
      temasMencionados,
      temasFaltantes,
    }
  return {
    estado: 'falta',
    ayuda: `Menciona el tema del plan en el objetivo: ${lista.map((t) => `"${t}"`).join(', ')}.`,
    temasMencionados,
    temasFaltantes,
  }
}

/**
 * Inserta el/los tema(s) del plan dentro de un objetivo holístico base, si aún no
 * aparecen. Se usa al "Generar borrador automático": el holístico del catálogo (o
 * el de nivel) se especializa nombrando el contenido que se desarrolla.
 *  - Si no hay base o no hay temas faltantes, devuelve la base tal cual.
 *  - Inserta la cláusula antes de la finalidad ("…para …"); si no hay, la añade al final.
 */
export function componerHolisticoConTema(base, temas) {
  const texto = (base ?? '').trim()
  if (!texto) return texto
  const lista = (temas ?? []).map((t) => (t ?? '').trim()).filter(Boolean)
  const norm = sinAcentos(texto)
  const faltantes = lista.filter((t) => !temaMencionado(norm, t))
  if (faltantes.length === 0) return texto

  const fragmento = `a partir del contenido ${faltantes.map((t) => `«${t}»`).join(' y ')}`
  const idx = norm.lastIndexOf(' para ')
  if (idx > 0) {
    const izq = texto.slice(0, idx).replace(/[,\s]+$/, '')
    const resto = texto.slice(idx) // " para …"
    return `${izq}, ${fragmento},${resto}`
  }
  return `${texto.replace(/[.\s]+$/, '')}, ${fragmento}.`
}

// Gerundios con los que los holísticos del catálogo abren la enumeración de
// temas ("…, comprendiendo X, Y y Z, mediante …"). Sirven de ancla para
// recortar esa enumeración a los temas realmente elegidos en el plan.
const GERUNDIO_ENUMERACION =
  /,\s*(comprendiendo|conociendo|analizando|practicando|valorando|reconociendo|estudiando|leyendo|cantando|disfrutando|explorando|resolviendo|dibujando|trazando|entonando|creando|elaborando)\s+/i

// Dónde termina la enumeración: el conector de la dimensión Hacer o la finalidad.
const FIN_ENUMERACION = /,\s*(mediante\s|aplicándol\w*\s|aplicandol\w*\s|para\s)/i

/** Baja la inicial del título salvo siglas o nombres propios (GeoGebra, APA…). */
function tituloEnFrase(titulo) {
  const t = (titulo ?? '').trim().replace(/\.\s*$/, '')
  if (!t) return t
  const [primera, ...resto] = t.split(' ')
  const esPropia = primera.length > 1 && primera.slice(1) !== primera.slice(1).toLowerCase()
  return esPropia ? t : primera.toLowerCase() + (resto.length ? ' ' + resto.join(' ') : '')
}

function listarTemas(temas) {
  const partes = temas.map(tituloEnFrase)
  if (partes.length === 1) return partes[0]
  return `${partes.slice(0, -1).join(', ')} y ${partes[partes.length - 1]}`
}

/**
 * Genera el BORRADOR del holístico para el plan: toma el holístico del contexto
 * (trimestral, que enumera todos los temas del trimestre) y RECORTA esa
 * enumeración a los temas elegidos por el docente, para que el objetivo hable
 * solo de lo que este plan desarrolla. Si el texto no tiene la estructura
 * esperada (p. ej. fue editado por el admin o es el de nivel), cae al
 * comportamiento clásico: anexar los temas faltantes con componerHolisticoConTema.
 * Es solo un borrador: el docente siempre puede editarlo.
 */
export function holisticoParaTemas(base, temas) {
  const texto = (base ?? '').trim()
  const lista = (temas ?? []).map((t) => (t ?? '').trim()).filter(Boolean)
  if (!texto || lista.length === 0) return componerHolisticoConTema(texto, lista)

  const inicio = texto.match(GERUNDIO_ENUMERACION)
  if (!inicio) return componerHolisticoConTema(texto, lista)
  const desde = inicio.index + inicio[0].length
  const finRel = texto.slice(desde).match(FIN_ENUMERACION)
  if (!finRel) return componerHolisticoConTema(texto, lista)
  const hasta = desde + finRel.index

  const recortado = `${texto.slice(0, desde)}${listarTemas(lista)}${texto.slice(hasta)}`
  // Red de seguridad: el recorte debe seguir nombrando todos los temas.
  const norm = sinAcentos(recortado)
  if (lista.some((t) => !temaMencionado(norm, t))) return componerHolisticoConTema(texto, lista)
  return recortado
}

/**
 * Evalúa un objetivo holístico. `opciones.temas` = títulos de los contenidos del
 * plan (para verificar que el tema quede inmerso). Devuelve:
 *  - reglas: [{ id, etiqueta, estado, ayuda }]
 *  - dimensiones: { ser, saber, hacer[, decidir] } (boolean presente)
 *  - dimensionesCount: cuántas de las pedidas aparecen
 *  - tema: { temasMencionados, temasFaltantes }
 */
export function evaluarObjetivoHolistico(texto, opciones = {}) {
  const { temas = [], conDecidir = false } = opciones
  const persona = analizarPersona(texto)
  const evaluable = analizarEvaluable(texto)
  const tema = analizarTema(texto, temas)
  const dimensiones = dimensionesPresentes(texto, { conDecidir })
  const dimensionesCount = Object.values(dimensiones).filter(Boolean).length
  const total = Object.keys(dimensiones).length
  const nombres = dimensionesDe({ conDecidir }).map((d) => ETIQUETAS_DIMENSION[d])

  const reglas = [
    { id: 'persona', etiqueta: '1ª persona plural · presente', ...persona },
    { id: 'evaluable', etiqueta: 'Concreto y evaluable', ...evaluable },
    { id: 'tema', etiqueta: 'Incluye el tema del plan', estado: tema.estado, ayuda: tema.ayuda },
    {
      id: 'dimensiones',
      etiqueta: `Integra las ${total} dimensiones (${dimensionesCount}/${total})`,
      estado: dimensionesCount === total ? 'ok' : dimensionesCount >= 2 ? 'aviso' : 'falta',
      ayuda:
        dimensionesCount === total
          ? ''
          : `Integra ${nombres.slice(0, -1).join(', ')} y ${nombres.at(-1)} en un solo enunciado articulado.`,
    },
  ]

  return {
    reglas,
    dimensiones,
    dimensionesCount,
    tema: { temasMencionados: tema.temasMencionados, temasFaltantes: tema.temasFaltantes },
  }
}
