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
export function disenoHoja(n, opciones = 4, opcionesPorPregunta = []) {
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
        letra: LETRAS[k],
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
export const textoQRHoja = (pruebaId, codigoEstudiante) =>
  `${PREFIJO_HOJA}${pruebaId}:${codigoEstudiante}`

/** `{ pruebaId, codigo }` o `null` si el QR no es de una hoja de PDCFast. */
export function leerQRHoja(texto) {
  const crudo = String(texto ?? '').trim()
  if (!crudo.startsWith(PREFIJO_HOJA)) return null
  const [pruebaId, codigo] = crudo.slice(PREFIJO_HOJA.length).split(':')
  return pruebaId && codigo ? { pruebaId, codigo } : null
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
    return r === p.correcta
  })
  const aciertos = preguntas.reduce((s, p, i) => s + (detalle[i] === true ? valorDe(p) : 0), 0)
  return { aciertos, total: puntajeDePrueba(preguntas), detalle }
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
export const valorDe = (p) => (Number.isInteger(p?.valor) && p.valor > 0 ? p.valor : 1)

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
  const acierta = (r, i, p) => r[i] === p.correcta
  return preguntas.map((p, i) => {
    const elegidas = {}
    let aciertos = 0
    for (const { r } of hojas) {
      if (acierta(r, i, p)) aciertos++
      else if (Number.isInteger(r[i]) && r[i] >= 0) elegidas[r[i]] = (elegidas[r[i]] ?? 0) + 1
    }
    const [masElegida] = Object.entries(elegidas).sort((a, b) => b[1] - a[1])
    // Con pocas hojas no hay «arriba» ni «abajo»: no se calcula (antes salía 0
    // y la tarjeta decía «no distingue» con sólo 2 hojas leídas).
    const discriminacion =
      arriba.length > 0
        ? Math.round(
            ((arriba.filter((h) => acierta(h.r, i, p)).length -
              abajo.filter((h) => acierta(h.r, i, p)).length) /
              n) *
              100,
          ) / 100
        : null
    return {
      numero: i + 1,
      porcentaje: hojas.length ? Math.round((aciertos / hojas.length) * 100) : null,
      masElegidaMal: masElegida
        ? { letra: LETRAS[Number(masElegida[0])], veces: masElegida[1] }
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
