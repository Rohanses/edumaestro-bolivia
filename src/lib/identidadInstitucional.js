/**
 * La identidad institucional del maestro: los datos de su unidad educativa y
 * sus escudos, para el membrete del PDC y la carátula del Cuaderno.
 *
 * POR QUÉ. El usuario pidió (14-10-2026) que cada maestro configure una vez la
 * identidad de su colegio y que salga sola en sus documentos. Los documentos
 * reales que circulan en las unidades educativas llevan el escudo del colegio y
 * el de Bolivia arriba, con el nombre y el distrito al medio.
 *
 * Este módulo no habla con Supabase a propósito: lo importan los generadores de
 * Word y PDF, y sus tests corren en Node 20, donde importar `supabase.js` revienta
 * (ver CLAUDE.md). Quien sabe cargar la identidad se registra con
 * `registrarCargadorIdentidad` al arrancar la app.
 */

export const POSICIONES_MEMBRETE = [
  { id: 'ambos', nombre: 'Bolivia a la izquierda, colegio a la derecha' },
  { id: 'izq', nombre: 'Escudo a la izquierda' },
  { id: 'der', nombre: 'Escudo a la derecha' },
  { id: 'centro', nombre: 'Escudos al centro' },
]

export const IDENTIDAD_VACIA = {
  version: 1,
  lugar: '',
  lema: '',
  fundacion: '',
  color1: '#1e3a8a',
  color2: '#c89b1e',
  // 'bn' (grises, para fotocopiar) o 'color' (con los colores del colegio).
  documentos: 'bn',
  // Qué escudos hay guardados; las imágenes viajan aparte, en `imagenes`.
  escudos: { ue: false, bolivia: false },
  membrete: { activo: true, posicion: 'ambos', conDatos: true, marcaAgua: true },
}

/**
 * El escudo de Bolivia viene incluido en la app (pedido del usuario, 08-11-2026):
 * ningún maestro tiene que subirlo. Si sube otro, se usa el suyo. La imagen sale
 * del dibujo de Wikimedia Commons (dominio público), ver scripts/escudos/.
 */
export const ESCUDO_BOLIVIA_URL = '/escudos/bolivia.png'

const COLOR_HEX = /^#[0-9a-f]{6}$/i
const texto = (v, max = 120) =>
  String(v ?? '')
    .trim()
    .slice(0, max)

/** Lo guardado puede venir de una versión vieja o a medias: siempre se completa. */
export function normalizarIdentidad(guardada) {
  const g = guardada && typeof guardada === 'object' ? guardada : {}
  const m = g.membrete && typeof g.membrete === 'object' ? g.membrete : {}
  return {
    version: 1,
    lugar: texto(g.lugar),
    lema: texto(g.lema),
    fundacion: texto(g.fundacion).replace(/\D/g, '').slice(0, 4),
    color1: COLOR_HEX.test(g.color1) ? g.color1 : IDENTIDAD_VACIA.color1,
    color2: COLOR_HEX.test(g.color2) ? g.color2 : IDENTIDAD_VACIA.color2,
    documentos: g.documentos === 'color' ? 'color' : 'bn',
    escudos: { ue: Boolean(g.escudos?.ue), bolivia: Boolean(g.escudos?.bolivia) },
    membrete: {
      activo: m.activo !== false,
      posicion: POSICIONES_MEMBRETE.some((p) => p.id === m.posicion) ? m.posicion : 'ambos',
      conDatos: m.conDatos !== false,
      marcaAgua: m.marcaAgua !== false,
    },
  }
}

/**
 * ¿Lleva membrete este documento? Hace falta al menos un escudo: un membrete
 * sólo con texto repetiría lo que ya dice la tabla de datos referenciales.
 * `sinMembrete` es el «quitarlo sólo en este PDC»: no toca lo guardado.
 */
export function llevaMembrete(identidad, { sinMembrete = false } = {}) {
  if (!identidad || sinMembrete) return false
  if (identidad.membrete?.activo === false) return false
  return Boolean(identidad.imagenes?.ue || identidad.imagenes?.bolivia)
}

/**
 * La marca de agua del centro de la hoja (pedido del usuario, 08-11-2026): el
 * escudo del colegio si el maestro lo subió y, si no, el de Bolivia. Va en todas
 * las hojas, en gris muy suave, para que no estorbe al leer ni al fotocopiar.
 * `imagenes.marca` es ese escudo ya aclarado (lo prepara `marcaDeAgua.js` en el
 * navegador); sin él no hay marca.
 */
export function llevaMarcaDeAgua(identidad, { sinMembrete = false } = {}) {
  if (!identidad || sinMembrete) return false
  if (identidad.membrete?.marcaAgua === false) return false
  return Boolean(identidad.imagenes?.marca)
}

/** Qué escudo va de marca de agua: el del colegio antes que el de Bolivia. */
export const escudoDeLaMarca = (identidad) =>
  identidad?.imagenes?.ue || identidad?.imagenes?.bolivia || null

/**
 * La identidad lista para los documentos: con el escudo de Bolivia incluido
 * cuando el maestro no subió uno, y con la marca de agua. Sin identidad guardada
 * (el maestro nunca abrió «Mi unidad educativa») se arma con lo de su perfil.
 */
export function identidadParaDocumentos(guardada, { perfil = null, bolivia = null, marca = null } = {}) {
  const base = guardada ?? {
    ...normalizarIdentidad(IDENTIDAD_VACIA),
    unidad_educativa: perfil?.unidad_educativa || '',
    distrito: perfil?.distrito || '',
    imagenes: { ue: null, bolivia: null },
  }
  const imagenes = { ...(base.imagenes ?? {}) }
  if (!imagenes.bolivia && bolivia) imagenes.bolivia = bolivia
  if (marca) imagenes.marca = marca
  return { ...base, imagenes }
}

/** Las líneas de texto del membrete, en orden. Nunca inventa un dato que falta. */
export function lineasMembrete(identidad, d = {}) {
  const ue = texto(identidad?.unidad_educativa || d.unidad_educativa)
  const distrito = texto(identidad?.distrito || d.distrito)
  const datos = [
    distrito && (/distrito/i.test(distrito) ? distrito : `Distrito Educativo ${distrito}`),
    identidad?.lugar,
    identidad?.fundacion && `Fundada en ${identidad.fundacion}`,
  ].filter(Boolean)
  return {
    nombre: ue ? ue.toUpperCase() : '',
    datos: datos.join(' · '),
    lema: identidad?.lema ? `«${identidad.lema.replace(/^[«"]+|[»"]+$/g, '')}»` : '',
  }
}

/**
 * Qué escudo va a cada lado según la posición elegida. Si falta uno, el otro
 * no se duplica: el lado queda vacío y el texto se corre.
 */
export function ladosMembrete(identidad) {
  const ue = identidad?.imagenes?.ue || null
  const bolivia = identidad?.imagenes?.bolivia || null
  switch (identidad?.membrete?.posicion) {
    case 'izq':
      return { izquierda: ue || bolivia, derecha: ue ? bolivia : null, centro: [] }
    case 'der':
      return { izquierda: ue ? bolivia : null, derecha: ue || bolivia, centro: [] }
    case 'centro':
      return { izquierda: null, derecha: null, centro: [bolivia, ue].filter(Boolean) }
    default:
      return { izquierda: bolivia, derecha: ue, centro: [] }
  }
}

/** «data:image/png;base64,…» → bytes, para el Word (docx pide los bytes). */
export function bytesDeDataUrl(dataUrl) {
  const coma = String(dataUrl ?? '').indexOf(',')
  if (coma < 0) return null
  // `atob` existe en el navegador y en Node 20, donde corren los tests.
  const bin = atob(dataUrl.slice(coma + 1))
  const out = new Uint8Array(bin.length)
  for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i)
  return out
}

// ── La identidad del maestro que tiene la sesión abierta ───────────────────
// Se carga una vez, al primer documento que la necesita, y se olvida al cambiar
// de cuenta. Si no carga (sin señal, sin configurar), el documento sale como
// siempre: el membrete nunca puede impedir una descarga.

let cargador = null
let pendiente = null
// La última identidad ya cargada, para los generadores de PDF que son
// síncronos (la marca de agua de las evaluaciones, rúbricas, NEE…): el Cuaderno
// la pide al abrirse, así que al descargar ya está.
let ultima = null

/** La identidad ya cargada, sin esperar; null si todavía no se pidió. */
export const identidadCargada = () => ultima

// Quien necesite enterarse cuando cambia (la paleta de los PDF).
const oyentes = []
export function alCambiarIdentidad(fn) {
  oyentes.push(fn)
  fn(ultima)
}
function ponerUltima(identidad) {
  ultima = identidad ?? null
  for (const fn of oyentes) fn(ultima)
}

export function registrarCargadorIdentidad(fn) {
  cargador = fn
  pendiente = null
  ponerUltima(null)
}

export function olvidarIdentidad() {
  pendiente = null
  ponerUltima(null)
}

/** El Perfil la acaba de guardar: los próximos documentos ya la usan. */
export function fijarIdentidad(identidad) {
  pendiente = Promise.resolve(identidad)
  ponerUltima(identidad)
}

export async function obtenerIdentidad() {
  if (!cargador) return null
  if (!pendiente)
    pendiente = Promise.resolve()
      .then(cargador)
      .catch(() => null)
  const identidad = await pendiente
  // Un fallo (sin señal) no se recuerda: el próximo documento lo vuelve a intentar.
  if (!identidad) pendiente = null
  else if (identidad !== ultima) ponerUltima(identidad)
  return identidad
}
