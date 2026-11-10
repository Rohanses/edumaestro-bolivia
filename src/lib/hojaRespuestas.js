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
const QR_LADO = 30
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
 * La respuesta numérica (Matemática, idea de ZipGrade): el estudiante escribe
 * el número en casillas y rellena, debajo de cada cifra, la burbuja 0…9. Van
 * en recuadros al pie de la hoja (la hoja pasa a carta entera) y en su fila de
 * la grilla queda escrito «ver recuadro». La coma, si la hay, va impresa en su
 * lugar: el estudiante no la marca.
 */
export const MAX_DIGITOS = 5
export const MAX_DECIMALES = 2
export const MAX_NUMERICAS = 8
const PASO_DIGITO = 6
const CAJA = { titulo: 6, escribir: 8, pie: 4 }
const ALTO_CAJA = CAJA.titulo + CAJA.escribir + 10 * PASO_DIGITO + CAJA.pie
const ENTRE_CAJAS = 5
const anchoCaja = (digitos) => digitos * PASO_OPCION + 8

/** Los recuadros numéricos en filas, de izquierda a derecha, según quepan. */
function filasDeCajas(numericas, ancho) {
  const util = ancho - 2 * MARGEN_X
  const filas = []
  let usado = Infinity
  for (const n of numericas) {
    const w = anchoCaja(n.digitos)
    if (usado + ENTRE_CAJAS + w > util) {
      filas.push([])
      usado = -ENTRE_CAJAS
    }
    filas[filas.length - 1].push(n)
    usado += ENTRE_CAJAS + w
  }
  return filas
}

const numericaDe = (n) => {
  const digitos = Math.round(Number(n?.digitos) || 0)
  if (digitos < 1) return null
  const d = Math.min(MAX_DIGITOS, digitos)
  return {
    digitos: d,
    decimales: Math.max(0, Math.min(MAX_DECIMALES, d - 1, Math.round(Number(n.decimales) || 0))),
  }
}

/**
 * La geometría de la hoja para `n` preguntas de hasta `opciones` alternativas.
 * `opcionesPorPregunta` permite que una pregunta de verdadero/falso tenga dos
 * burbujas y no cinco: las que no se imprimen tampoco se leen.
 * `numericasPorPregunta[i] = { digitos, decimales }` hace numérica la pregunta i:
 * su fila queda sin burbujas y sus cifras van en `columnas` (una «pregunta» de
 * 10 burbujas por cifra, que el lector lee igual que las demás).
 */
export function disenoHoja(
  n,
  opciones = 4,
  opcionesPorPregunta = [],
  etiquetasPorPregunta = [],
  numericasPorPregunta = [],
) {
  const total = Math.max(1, Math.min(MAX_PREGUNTAS, Math.round(Number(n) || 0)))
  const anchoOpc = Math.max(MIN_OPCIONES, Math.min(MAX_OPCIONES, Math.round(Number(opciones) || 4)))
  const columnas = columnasQueEntran(anchoOpc)
  const ancho = CARTA.ancho
  const numericas = []
  for (let i = 0; i < total; i++) {
    const num = numericaDe(numericasPorPregunta[i])
    if (num) numericas.push({ i, ...num })
  }
  const cajas = filasDeCajas(numericas, ancho)
  const altoCajas = cajas.length ? cajas.length * ALTO_CAJA + 4 : 0
  const media = CARTA.alto / 2
  const cabeEnMedia = !numericas.length && columnas * filasQueEntran(media) >= total
  const alto = cabeEnMedia ? media : CARTA.alto
  // Se llena columna por columna, como una hoja escrita a mano, y las columnas
  // quedan parejas: 30 preguntas son 3 de 10, no 10 + 10 + 10 + 0.
  const maxFilas = Math.max(1, filasQueEntran(alto - altoCajas))
  const filas = Math.ceil(total / Math.ceil(total / maxFilas))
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
    const num = numericaDe(numericasPorPregunta[i])
    const propias = num
      ? 0
      : Math.max(
          MIN_OPCIONES,
          Math.min(anchoOpc, Math.round(Number(opcionesPorPregunta[i]) || anchoOpc)),
        )
    preguntas.push({
      numero: i + 1,
      xNumero,
      y,
      ...(num ? { numerica: num } : {}),
      burbujas: Array.from({ length: propias }, (_, k) => ({
        letra: etiquetasPorPregunta[i]?.[k] ?? LETRAS[k],
        x: xNumero + ANCHO_NUMERO + RADIO + k * PASO_OPCION,
        y,
        r: RADIO,
      })),
    })
  }

  // Los recuadros numéricos, debajo de la grilla y centrados por fila.
  const yCajas = Y_RESPUESTAS + filas * PASO_FILA + 4
  const recuadros = []
  const cifras = []
  cajas.forEach((fila, f) => {
    const anchoFila =
      fila.reduce((s, c) => s + anchoCaja(c.digitos), 0) + ENTRE_CAJAS * (fila.length - 1)
    let x = (ancho - anchoFila) / 2
    const y = yCajas + f * ALTO_CAJA
    for (const c of fila) {
      const w = anchoCaja(c.digitos)
      const yBurbujas = y + CAJA.titulo + CAJA.escribir + PASO_DIGITO / 2
      const xCifra = (k) => x + 4 + PASO_OPCION / 2 + k * PASO_OPCION
      recuadros.push({
        de: c.i,
        numero: c.i + 1,
        x,
        y,
        ancho: w,
        alto: ALTO_CAJA - CAJA.pie,
        digitos: c.digitos,
        decimales: c.decimales,
        casillas: Array.from({ length: c.digitos }, (_, k) => ({
          x: xCifra(k),
          y: y + CAJA.titulo,
        })),
        // La coma va entre la última cifra entera y la primera decimal.
        coma: c.decimales
          ? { x: xCifra(c.digitos - c.decimales) - PASO_OPCION / 2, y: y + CAJA.titulo }
          : null,
      })
      for (let k = 0; k < c.digitos; k++) {
        cifras.push({
          de: c.i,
          cifra: k,
          burbujas: Array.from({ length: 10 }, (_, v) => ({
            letra: String(v),
            x: xCifra(k),
            y: yBurbujas + v * PASO_DIGITO,
            r: RADIO,
          })),
        })
      }
      x += w + ENTRE_CAJAS
    }
  })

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
    recuadros,
    cifras,
    // Demasiadas preguntas y recuadros para una carta: el editor lo avisa.
    noEntra:
      numericas.length > MAX_NUMERICAS ||
      usadas * anchoColumna - ENTRE_COLUMNAS > ancho - 2 * MARGEN_X + 1 ||
      yCajas + cajas.length * ALTO_CAJA > alto - PIE + CAJA.pie,
  }
}

/**
 * Lo que leyó la cámara, por pregunta. El lector devuelve una respuesta por
 * fila (`preguntas`) y una por cifra (`cifras`); aquí cada numérica junta las
 * suyas en un texto: «1_5» es 1, en blanco, 5. Una cifra con dos burbujas hace
 * DOBLE toda la respuesta; todas en blanco, EN_BLANCO.
 */
export function juntarCifras(diseno, respuestas = [], dudosas = []) {
  const n = diseno.preguntas.length
  const salida = respuestas.slice(0, n)
  for (const r of diseno.recuadros ?? []) {
    const leidas = []
    ;(diseno.cifras ?? []).forEach((c, k) => {
      if (c.de === r.de) leidas[c.cifra] = respuestas[n + k] ?? EN_BLANCO
    })
    salida[r.de] = leidas.includes(DOBLE)
      ? DOBLE
      : leidas.every((v) => v === EN_BLANCO)
        ? EN_BLANCO
        : leidas.map((v) => (v === EN_BLANCO ? '_' : String(v))).join('')
  }
  const enPreguntas = dudosas.map((k) => (k < n ? k : (diseno.cifras?.[k - n]?.de ?? null)))
  return { respuestas: salida, dudosas: [...new Set(enPreguntas.filter((k) => k !== null))] }
}

// ── El QR de la hoja ─────────────────────────────────────────────────────────

/**
 * El QR dice DE QUÉ prueba es la hoja y DE QUIÉN. El estudiante va con el mismo
 * código de su credencial (un resumen, no su nombre ni su RUDE): una hoja que
 * se pierde no expone a nadie.
 *
 * Desde el 10-11-2026 se imprime en mayúsculas (`PDCF:H:…`): el QR usa el modo
 * alfanumérico y sale con menos cuadritos, más grandes, que la cámara en vivo lee
 * de más lejos. Las hojas ya impresas (`pdcfaster:hoja:…`) se siguen leyendo. El
 * id de la prueba se compara sin mayúsculas (`mismaPrueba`): los ids del cuaderno
 * son minúsculas y cifras.
 */
export const PREFIJO_HOJA = 'pdcfaster:hoja:'
export const PREFIJO_HOJA_CORTO = 'PDCF:H:'
export const textoQRHoja = (pruebaId, codigoEstudiante, version = 'A') =>
  `${PREFIJO_HOJA_CORTO}${pruebaId}:${codigoEstudiante}${version === 'B' ? ':B' : ''}`.toUpperCase()

/** `{ pruebaId, codigo, version }` o `null` si el QR no es de una hoja de PDCFast. */
export function leerQRHoja(texto) {
  const crudo = String(texto ?? '').trim()
  let resto
  if (crudo.startsWith(PREFIJO_HOJA)) resto = crudo.slice(PREFIJO_HOJA.length)
  else if (crudo.toUpperCase().startsWith(PREFIJO_HOJA_CORTO)) resto = crudo.slice(PREFIJO_HOJA_CORTO.length)
  else return null
  const [pruebaId, codigo, version] = resto.split(':')
  return pruebaId && codigo
    ? {
        pruebaId: pruebaId.toLowerCase(),
        codigo: codigo.toLowerCase(),
        version: String(version).toUpperCase() === 'B' ? 'B' : 'A',
      }
    : null
}

/** ¿El id leído en la hoja es el de esta prueba? (sin distinguir mayúsculas) */
export const mismaPrueba = (leido, id) =>
  String(leido ?? '').toLowerCase() === String(id ?? '').toLowerCase()

// ── Tipos de pregunta y versiones (parte 3, 08-11-2026) ──────────────────────

/**
 * Además de la opción múltiple, la hoja admite (ideas de ZipGrade):
 *  · 'vf': verdadero o falso. Dos burbujas rotuladas V y F.
 *  · 'abierta': la responde el estudiante en el cuestionario; el maestro la
 *    corrige a mano y rellena en la hoja cuántos puntos sacó (0, 1, 2…). La
 *    cámara suma esos puntos con los demás. Sus burbujas son `opciones`
 *    (valor + 1), así la geometría de la hoja no cambia de reglas.
 */
export const TIPOS = { OPCION: 'opcion', VF: 'vf', ABIERTA: 'abierta', NUMERICA: 'numerica' }
export const MAX_VALOR = 4

export const tipoDe = (p) =>
  p?.tipo === TIPOS.VF || p?.tipo === TIPOS.ABIERTA || p?.tipo === TIPOS.NUMERICA
    ? p.tipo
    : TIPOS.OPCION

/**
 * Un número escrito por el maestro («12,5», «12.5», «7») o `null`. Se acepta
 * coma o punto porque en Bolivia se escribe con coma y el teclado del teléfono
 * a veces sólo ofrece el punto.
 */
export function numeroDe(texto) {
  const t = String(texto ?? '')
    .trim()
    .replace(',', '.')
  return /^\d+(\.\d+)?$/.test(t) ? Number(t) : null
}

/** El número que marcó el estudiante en sus cifras («1_5», ver juntarCifras) o `null`. */
export function valorMarcado(p, r) {
  if (typeof r !== 'string') return null
  const dec = Math.min(r.length, p?.decimales ?? 0)
  // Las cifras en blanco no cuentan: «_5» y «5_» son 5 (cada quien escribe
  // desde un lado); en los decimales, un blanco al final tampoco.
  const entera = r.slice(0, r.length - dec).replace(/_/g, '')
  const decimal = r
    .slice(r.length - dec)
    .replace(/_+$/, '')
    .replace(/_/g, '0')
  if (!entera && !decimal) return null
  return Number(`${entera || '0'}.${decimal || '0'}`)
}

/** Un número como se escribe en Bolivia: 12,5. */
export const textoNumero = (v, decimales = 0) =>
  v === null || v === undefined ? '—' : Number(v).toFixed(decimales).replace('.', ',')

/** ¿El número entra en las cifras de la pregunta? (enteras + decimales) */
export function cabeEnCifras(v, { digitos = 3, decimales = 0 } = {}) {
  if (v === null || v < 0) return false
  const escalado = Math.round(v * 10 ** decimales)
  return Math.abs(escalado - v * 10 ** decimales) < 1e-6 && String(escalado).length <= digitos
}

/** Lo inverso de valorMarcado: el número que el maestro corrige a mano, como cifras de la hoja. */
export function cifrasDe(p, v) {
  if (!cabeEnCifras(v, { digitos: p?.digitos ?? 3, decimales: p?.decimales ?? 0 })) return null
  const texto = String(Math.round(v * 10 ** (p.decimales ?? 0)))
  return texto.padStart(p.digitos ?? 3, '_')
}

const esIgual = (a, b) => a !== null && b !== null && Math.abs(a - b) < 1e-9

/** Lo que se imprime en cada burbuja de la pregunta. */
export function etiquetasDe(p) {
  const t = tipoDe(p)
  if (t === TIPOS.VF) return ['V', 'F']
  if (t === TIPOS.ABIERTA) return (p.opciones ?? []).map((_, k) => String(k))
  if (t === TIPOS.NUMERICA) return []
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
  const forma = (p) =>
    tipoDe(p) === TIPOS.NUMERICA
      ? `${TIPOS.NUMERICA}:${p.digitos}:${p.decimales ?? 0}`
      : `${tipoDe(p)}:${p.opciones.length}`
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
  const ancho = Math.max(prueba.opciones ?? 4, ...enHoja.map((p) => p.opciones?.length ?? 0))
  const d = disenoHoja(
    enHoja.length,
    ancho,
    enHoja.map((p) => p.opciones?.length ?? 0),
    enHoja.map(etiquetasDe),
    enHoja.map((p) =>
      tipoDe(p) === TIPOS.NUMERICA
        ? { digitos: p.digitos ?? 3, decimales: p.decimales ?? 0 }
        : null,
    ),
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
    if (tipoDe(p) === TIPOS.NUMERICA) return esIgual(valorMarcado(p, r), numeroDe(p.correcta))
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
  if (tipoDe(p) === TIPOS.NUMERICA) return esIgual(valorMarcado(p, r), numeroDe(p.correcta)) ? 1 : 0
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
    const numerica = tipoDe(p) === TIPOS.NUMERICA
    // En la numérica, «la más elegida» es el número equivocado que más se repite
    // (12 en vez de 21 suele ser un error de procedimiento que vale la pena ver).
    const etiqueta = (v) =>
      numerica ? textoNumero(valorMarcado(p, v), p.decimales ?? 0) : etiquetasDe(p)[v]
    for (const { r } of hojas) {
      const f = fraccionDe(p, r[i])
      aciertos += f
      const marcada = numerica
        ? valorMarcado(p, r[i]) !== null
        : Number.isInteger(r[i]) && r[i] >= 0
      if (!abierta && f < 1 && marcada) {
        const clave = etiqueta(r[i])
        elegidas[clave] = (elegidas[clave] ?? 0) + 1
      }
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
      masElegidaMal: masElegida ? { letra: masElegida[0], veces: masElegida[1] } : null,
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
