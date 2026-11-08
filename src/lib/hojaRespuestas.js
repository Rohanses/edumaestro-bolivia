/**
 * La hoja de respuestas de burbujas: su diseño y su corrección.
 *
 * POR QUÉ. El usuario pidió (10-10-2026) que sus evaluaciones funcionen «como
 * ZipGrade»: el estudiante rellena una burbuja por pregunta, el maestro pasa la
 * cámara y la nota sale sola. Lo que vuelve posible leerla con la cámara del
 * teléfono es que la hoja tenga una geometría FIJA y conocida: cuatro cuadrados
 * negros en las esquinas dicen dónde está la hoja en la foto y, desde ahí, cada
 * burbuja está en un lugar que se calcula. Por eso el diseño vive aquí, en un
 * solo lugar, y lo usan las dos puntas: el PDF que se imprime
 * (hojaRespuestasPdf.js) y el lector (leerHojaRespuestas.js). Si divergen, se
 * leen burbujas donde no las hay.
 *
 * Todo va en milímetros, con el origen en la esquina superior izquierda de la
 * hoja. Hasta 40 preguntas de cuatro alternativas entra media carta (dos hojas por página: ahorra
 * papel, que en la escuela lo paga el maestro); más, carta entera.
 */

export const LETRAS = ['A', 'B', 'C', 'D', 'E']
export const MAX_PREGUNTAS = 60
export const MIN_OPCIONES = 2
export const MAX_OPCIONES = 5

const CARTA = { ancho: 215.9, alto: 279.4 }
/** Cuadrados de las esquinas: lado y distancia de su centro al borde. */
export const MARCA = { lado: 8, borde: 13 }
const QR_LADO = 24
const Y_RESPUESTAS = 40
const PASO_FILA = 7.5
const PASO_OPCION = 7
const RADIO = 2.4
const ANCHO_NUMERO = 9
const ENTRE_COLUMNAS = 6
const MARGEN_X = 20
const PIE = 20

const filasQueEntran = (alto) => Math.floor((alto - PIE - Y_RESPUESTAS) / PASO_FILA)
const columnasQueEntran = (opciones) =>
  Math.min(
    4,
    Math.floor(
      (CARTA.ancho - 2 * MARGEN_X) / (ANCHO_NUMERO + opciones * PASO_OPCION + ENTRE_COLUMNAS),
    ),
  )

/**
 * La geometría de la hoja para `n` preguntas de hasta `opciones` alternativas.
 * `opcionesPorPregunta` permite que una pregunta de verdadero/falso tenga dos
 * burbujas y no cinco: las que no se imprimen tampoco se leen.
 */
export function disenoHoja(n, opciones = 4, opcionesPorPregunta = [], etiquetasPorPregunta = []) {
  const total = Math.max(1, Math.min(MAX_PREGUNTAS, Math.round(Number(n) || 0)))
  const anchoOpc = Math.max(MIN_OPCIONES, Math.min(MAX_OPCIONES, Math.round(Number(opciones) || 4)))
  const columnas = columnasQueEntran(anchoOpc)
  const media = CARTA.alto / 2
  const cabeEnMedia = columnas * filasQueEntran(media) >= total
  const alto = cabeEnMedia ? media : CARTA.alto
  // Se llena columna por columna, como una hoja escrita a mano, y las columnas
  // quedan parejas: 30 preguntas son 3 de 10, no 10 + 10 + 10 + 0.
  const maxFilas = filasQueEntran(alto)
  const filas = Math.ceil(total / Math.ceil(total / maxFilas))
  const ancho = CARTA.ancho
  const { borde } = MARCA

  const anchoColumna = ANCHO_NUMERO + anchoOpc * PASO_OPCION + ENTRE_COLUMNAS
  const usadas = Math.ceil(total / filas)
  // Las columnas se centran: una hoja de 10 preguntas no queda pegada a la izquierda.
  const x0 = (ancho - usadas * anchoColumna + ENTRE_COLUMNAS) / 2
  const preguntas = []
  for (let i = 0; i < total; i++) {
    const col = Math.floor(i / filas)
    const fila = i % filas
    const xNumero = x0 + col * anchoColumna
    const y = Y_RESPUESTAS + fila * PASO_FILA + RADIO
    const propias = Math.max(
      MIN_OPCIONES,
      Math.min(anchoOpc, Math.round(Number(opcionesPorPregunta[i]) || anchoOpc)),
    )
    preguntas.push({
      numero: i + 1,
      xNumero,
      y,
      burbujas: Array.from({ length: propias }, (_, k) => ({
        letra: etiquetasPorPregunta[i]?.[k] ?? LETRAS[k],
        x: xNumero + ANCHO_NUMERO + RADIO + k * PASO_OPCION,
        y,
        r: RADIO,
      })),
    })
  }

  return {
    ancho,
    alto,
    media: cabeEnMedia,
    opciones: anchoOpc,
    // En el orden del lector: arriba-izq, arriba-der, abajo-izq, abajo-der.
    marcas: [
      { x: borde, y: borde },
      { x: ancho - borde, y: borde },
      { x: borde, y: alto - borde },
      { x: ancho - borde, y: alto - borde },
    ],
    qr: { x: ancho - borde - MARCA.lado / 2 - 5 - QR_LADO, y: 8, lado: QR_LADO },
    preguntas,
  }
}

// ── El QR de la hoja ─────────────────────────────────────────────────────────

/**
 * El QR dice DE QUÉ prueba es la hoja y DE QUIÉN. El estudiante va con el mismo
 * código de su credencial (un resumen, no su nombre ni su RUDE): una hoja que
 * se pierde no expone a nadie.
 */
export const PREFIJO_HOJA = 'pdcfaster:hoja:'
export const textoQRHoja = (pruebaId, codigoEstudiante, version = 'A') =>
  `${PREFIJO_HOJA}${pruebaId}:${codigoEstudiante}${version === 'B' ? ':B' : ''}`

/** `{ pruebaId, codigo, version }` o `null` si el QR no es de una hoja de PDCFast. */
export function leerQRHoja(texto) {
  const crudo = String(texto ?? '').trim()
  if (!crudo.startsWith(PREFIJO_HOJA)) return null
  const [pruebaId, codigo, version] = crudo.slice(PREFIJO_HOJA.length).split(':')
  return pruebaId && codigo ? { pruebaId, codigo, version: version === 'B' ? 'B' : 'A' } : null
}

// ── Tipos de pregunta y versiones (parte 3, 08-11-2026) ──────────────────────

/**
 * Además de la opción múltiple, la hoja admite (ideas de ZipGrade):
 *  · 'vf': verdadero o falso. Dos burbujas rotuladas V y F.
 *  · 'abierta': la responde el estudiante en el cuestionario; el maestro la
 *    corrige a mano y rellena en la hoja cuántos puntos sacó (0, 1, 2…). La
 *    cámara suma esos puntos con los demás. Sus burbujas son `opciones`
 *    (valor + 1), así la geometría de la hoja no cambia de reglas.
 */
export const TIPOS = { OPCION: 'opcion', VF: 'vf', ABIERTA: 'abierta' }
export const MAX_VALOR = 4

export const tipoDe = (p) =>
  p?.tipo === TIPOS.VF || p?.tipo === TIPOS.ABIERTA ? p.tipo : TIPOS.OPCION

/** Lo que se imprime en cada burbuja de la pregunta. */
export function etiquetasDe(p) {
  const t = tipoDe(p)
  if (t === TIPOS.VF) return ['V', 'F']
  if (t === TIPOS.ABIERTA) return (p.opciones ?? []).map((_, k) => String(k))
  return LETRAS
}

/**
 * El orden de las preguntas en una versión. La A es el orden del maestro; la B
 * baraja las preguntas, pero sólo entre las que tienen la MISMA forma (mismo
 * tipo y mismo número de burbujas): así las dos hojas tienen la misma
 * geometría y el lector no necesita saber la versión antes de leer el QR.
 * Es fija para la prueba (sale de `prueba.semilla`), igual en todos los paralelos.
 * @returns orden[posición en la hoja] = índice de la pregunta original
 */
export function ordenDeVersion(prueba, version = 'A') {
  const n = prueba?.preguntas?.length ?? 0
  const identidad = Array.from({ length: n }, (_, i) => i)
  if (version !== 'B' || !prueba?.versiones) return identidad
  let x = [...String(prueba.semilla ?? 'pdcfaster')].reduce(
    (h, c) => (h * 31 + c.charCodeAt(0)) >>> 0,
    7,
  )
  const azar = () => (x = (x * 1103515245 + 12345) >>> 0) / 4294967296
  const forma = (p) => `${tipoDe(p)}:${p.opciones.length}`
  const grupos = new Map()
  identidad.forEach((i) => {
    const f = forma(prueba.preguntas[i])
    if (!grupos.has(f)) grupos.set(f, [])
    grupos.get(f).push(i)
  })
  const orden = [...identidad]
  for (const posiciones of grupos.values()) {
    const barajadas = [...posiciones]
    for (let k = barajadas.length - 1; k > 0; k--) {
      const j = Math.floor(azar() * (k + 1))
      ;[barajadas[k], barajadas[j]] = [barajadas[j], barajadas[k]]
    }
    // Si quedó igual (grupo de 1 o mala suerte), se corre en uno.
    if (barajadas.length > 1 && barajadas.every((v, k) => v === posiciones[k]))
      barajadas.push(barajadas.shift())
    posiciones.forEach((pos, k) => (orden[pos] = barajadas[k]))
  }
  return orden
}

/** Lo leído en la hoja de una versión, puesto en el orden original de la prueba. */
export function aOrdenOriginal(leido = [], orden = []) {
  const salida = Array(orden.length).fill(null)
  orden.forEach((original, pos) => (salida[original] = leido[pos] ?? null))
  return salida
}

/** El diseño de ESTA prueba (y versión): burbujas y rótulos de cada pregunta. */
export function disenoDePrueba(prueba, version = 'A') {
  const orden = ordenDeVersion(prueba, version)
  const enHoja = orden.map((i) => prueba.preguntas[i])
  const ancho = Math.max(prueba.opciones ?? 4, ...enHoja.map((p) => p.opciones.length))
  const d = disenoHoja(
    enHoja.length,
    ancho,
    enHoja.map((p) => p.opciones.length),
    enHoja.map(etiquetasDe),
  )
  return {
    ...d,
    orden,
    preguntas: d.preguntas.map((q, k) => ({ ...q, tipo: tipoDe(enHoja[k]) })),
  }
}

// ── Corregir ─────────────────────────────────────────────────────────────────

/** Lo que el lector deja por pregunta: el índice de la burbuja o uno de estos. */
export const EN_BLANCO = null
export const DOBLE = -1

/**
 * Corrige contra la clave. Una pregunta en blanco o con dos burbujas no suma:
 * es lo que haría el maestro con la hoja en la mano, y así la nota no depende
 * de cómo se adivinó la intención del estudiante.
 *
 * @param preguntas [{ correcta }]
 * @param respuestas lo leído: índice, `EN_BLANCO` o `DOBLE`
 */
export function corregir(preguntas = [], respuestas = []) {
  const detalle = preguntas.map((p, i) => {
    // Una pregunta anulada no se mira: «quitar» no cuenta, «todos» es buena para todos.
    if (p.anulada === ANULADA.QUITAR) return null
    if (p.anulada === ANULADA.TODOS) return true
    const r = respuestas[i]
    if (r === undefined || r === EN_BLANCO || r === DOBLE) return null
    if (tipoDe(p) === TIPOS.ABIERTA) return r >= valorDe(p) ? true : r > 0 ? 'parcial' : false
    return r === p.correcta
  })
  const aciertos = preguntas.reduce((s, p, i) => s + puntosDe(p, detalle[i], respuestas[i]), 0)
  return { aciertos, total: puntajeDePrueba(preguntas), detalle }
}

/** Los puntos que da una pregunta según lo que salió al corregirla. */
function puntosDe(p, detalle, r) {
  if (detalle === true) return valorDe(p)
  if (detalle === 'parcial') return Math.min(valorDe(p), r)
  return 0
}

/** Qué fracción de la pregunta sacó una hoja (0 a 1): sirve para el análisis. */
export function fraccionDe(p, r) {
  if (r === undefined || r === EN_BLANCO || r === DOBLE) return 0
  if (tipoDe(p) === TIPOS.ABIERTA) return Math.min(1, Math.max(0, r) / valorDe(p))
  return r === p.correcta ? 1 : 0
}

/**
 * Anular una pregunta mal hecha (como en ZipGrade y Moodle): el maestro
 * descubre después de tomar la prueba que la pregunta tenía dos respuestas o
 * ninguna. «quitar» la saca de la cuenta (la prueba vale un punto menos);
 * «todos» la da por buena a todos. Las notas se recalculan solas porque se
 * guarda lo que marcó cada estudiante.
 */
export const ANULADA = { QUITAR: 'quitar', TODOS: 'todos' }

/** Lo que vale una pregunta (1 punto; desde la parte 3 puede valer más). */
export const valorDe = (p) => {
  if (tipoDe(p) === TIPOS.ABIERTA) return Math.max(1, (p.opciones?.length ?? 3) - 1)
  return Number.isInteger(p?.valor) && p.valor > 0 ? p.valor : 1
}

/** Sobre cuánto se califica la prueba: las preguntas que cuentan, con su valor. */
export const puntajeDePrueba = (preguntas = []) =>
  preguntas.reduce((s, p) => s + (p.anulada === ANULADA.QUITAR ? 0 : valorDe(p)), 0)

/** Desde cuántas hojas el índice de discriminación dice algo. */
export const MIN_HOJAS_DISCRIMINACION = 8

/**
 * El análisis por pregunta (lo que ZipGrade llama «item analysis»): qué
 * porcentaje la acertó y qué alternativa equivocada eligieron más. Una pregunta
 * que casi nadie acierta suele ser un tema que hay que reforzar… o una clave mal
 * puesta: por eso se muestra la alternativa que más eligieron.
 *
 * DISCRIMINACIÓN (Moodle, ZipGrade): de las hojas con mejor nota (el 27 %
 * de arriba) y las de peor nota (el 27 % de abajo), cuánto más la acertaron
 * los de arriba. Cerca de 0 o negativa: la aciertan igual los que estudiaron y
 * los que no, así que la pregunta no mide lo que se quería (o está mal la
 * clave). Con menos de MIN_HOJAS_DISCRIMINACION hojas no se calcula.
 */
export function analisisPorPregunta(preguntas = [], lecturas = {}) {
  const hojas = Object.values(lecturas ?? {}).filter((l) => Array.isArray(l?.r))
  const conNota = hojas
    .map((h) => ({ r: h.r, nota: corregir(preguntas, h.r).aciertos }))
    .sort((a, b) => b.nota - a.nota)
  const n = Math.round(conNota.length * 0.27)
  const arriba = conNota.length >= MIN_HOJAS_DISCRIMINACION ? conNota.slice(0, n) : []
  const abajo = conNota.length >= MIN_HOJAS_DISCRIMINACION ? conNota.slice(-n) : []
  const suma = (lista, i, p) => lista.reduce((s, h) => s + fraccionDe(p, h.r[i]), 0)
  return preguntas.map((p, i) => {
    const elegidas = {}
    let aciertos = 0
    const abierta = tipoDe(p) === TIPOS.ABIERTA
    for (const { r } of hojas) {
      aciertos += fraccionDe(p, r[i])
      if (!abierta && r[i] !== p.correcta && Number.isInteger(r[i]) && r[i] >= 0)
        elegidas[r[i]] = (elegidas[r[i]] ?? 0) + 1
    }
    const [masElegida] = Object.entries(elegidas).sort((a, b) => b[1] - a[1])
    // Con pocas hojas no hay «arriba» ni «abajo»: no se calcula (antes salía 0
    // y la tarjeta decía «no distingue» con sólo 2 hojas leídas).
    const discriminacion =
      arriba.length > 0
        ? Math.round(((suma(arriba, i, p) - suma(abajo, i, p)) / n) * 100) / 100
        : null
    return {
      numero: i + 1,
      porcentaje: hojas.length ? Math.round((aciertos / hojas.length) * 100) : null,
      masElegidaMal: masElegida
        ? { letra: etiquetasDe(p)[Number(masElegida[0])], veces: masElegida[1] }
        : null,
      discriminacion,
      anulada: p.anulada ?? null,
    }
  })
}

/** Cómo leer la discriminación, en palabras del maestro. */
export function lecturaDiscriminacion(d) {
  if (d === null || d === undefined) return null
  if (d < 0.1) return { nivel: 'mala', texto: 'no distingue: revísala' }
  if (d < 0.3) return { nivel: 'regular', texto: 'distingue poco' }
  return { nivel: 'buena', texto: 'distingue bien' }
}

// ── La perspectiva: de la hoja (mm) a la foto (px) ───────────────────────────

/**
 * La homografía que lleva los 4 puntos `desde` a los 4 puntos `hacia`. Con ella
 * se sabe dónde cae cada burbuja aunque la foto esté inclinada o tomada de
 * costado. Se resuelve el sistema de 8 ecuaciones por eliminación gaussiana.
 * @returns (x, y) => { x, y }
 */
export function homografia(desde, hacia) {
  const A = []
  for (let i = 0; i < 4; i++) {
    const { x, y } = desde[i]
    const { x: u, y: v } = hacia[i]
    A.push([x, y, 1, 0, 0, 0, -u * x, -u * y, u])
    A.push([0, 0, 0, x, y, 1, -v * x, -v * y, v])
  }
  for (let c = 0; c < 8; c++) {
    let pivote = c
    for (let f = c + 1; f < 8; f++) if (Math.abs(A[f][c]) > Math.abs(A[pivote][c])) pivote = f
    if (Math.abs(A[pivote][c]) < 1e-12) throw new Error('Las cuatro marcas no forman una hoja.')
    ;[A[c], A[pivote]] = [A[pivote], A[c]]
    for (let f = 0; f < 8; f++) {
      if (f === c) continue
      const k = A[f][c] / A[c][c]
      for (let j = c; j < 9; j++) A[f][j] -= k * A[c][j]
    }
  }
  const h = A.map((fila, i) => fila[8] / fila[i])
  return (x, y) => {
    const w = h[6] * x + h[7] * y + 1
    return { x: (h[0] * x + h[1] * y + h[2]) / w, y: (h[3] * x + h[4] * y + h[5]) / w }
  }
}
