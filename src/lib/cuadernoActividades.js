import { CUADERNOS_ACTIVIDADES_2025 } from './cuadernosActividades2025Datos.js'

/**
 * El tema del Cuaderno de Actividades 2025 que corresponde a un contenido del
 * catálogo, para que el maestro mande a sus estudiantes a las páginas oficiales.
 *
 * Sólo hay cuadernos de Primaria, y sólo de Comunicación y Lenguajes, Ciencias
 * Naturales y Matemática: para cualquier otra combinación no hay tema.
 *
 * Los títulos del catálogo casi nunca son idénticos a los del cuaderno: unos son
 * paráfrasis («Números hasta 100» ↔ «Ampliando los números naturales hasta el
 * 100») y otros arrastran ligaduras rotas del PDF («Multi plicación»,
 * «caracterís� cas»). Por eso se compara por palabras con significado, con
 * su raíz, y no por texto exacto.
 */

// Palabras que aparecen en casi todos los títulos de un área y no dicen de qué
// tema se trata. Sin sacarlas, «El reportaje: expresión oral» se emparejaba con
// «La entrevista: expresión oral» sólo por compartir «expresión oral».
const VACIAS = new Set(
  (
    'de del la las el los y e en a al con su sus para por un una unos unas o u que se lo ' +
    'como segun nuestro nuestra nuestros nuestras mi mis entre sobre desde hasta otros otras ' +
    'comprension lectora lectura produccion escrita escritura expresion oral texto textos ' +
    'nocion caracteristicas contexto'
  ).split(' '),
)

// Ligaduras del PDF que llegaron rotas al catálogo. La ligadura deja la palabra
// partida («Multi plicación», «testi monio») o se pierde y deja un «�»
// («caracterís� cas», «ac� vidad»), que casi siempre era una «ti».
const LIGADURA_PARTIDA = /(\p{L})(ti|fi|fl) (?=\p{L})/gu
const LIGADURA_PERDIDA = /(\p{L})�\s*/gu

function raices(texto) {
  const limpio = String(texto ?? '')
    .replace(LIGADURA_PARTIDA, '$1$2')
    .replace(LIGADURA_PERDIDA, '$1ti')
    .replace(/�\s*/g, '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
  const palabras = limpio.match(/[a-z0-9ñ]+/g) ?? []
  return new Set(palabras.filter((p) => p.length > 1 && !VACIAS.has(p)).map((p) => p.slice(0, 6)))
}

// Cuánto pesa cada raíz dentro de un área y grado: la que sale en muchos temas
// del cuaderno («números», «naturales», «dígitos» en Matemática) dice poco, y
// sin este peso «División de números naturales con 3 dígitos» se iba a
// «Multiplicación de Números Naturales con 3 y 4 dígitos».
const pesosPorCuaderno = new Map()
function pesos(grado, area) {
  const clave = `${grado}|${area}`
  if (!pesosPorCuaderno.has(clave)) {
    const temas = (CUADERNOS_ACTIVIDADES_2025[grado] ?? []).filter((t) => t.area === area)
    const frecuencia = new Map()
    for (const t of temas)
      for (const r of raices(t.titulo)) frecuencia.set(r, (frecuencia.get(r) ?? 0) + 1)
    pesosPorCuaderno.set(clave, { frecuencia, total: temas.length })
  }
  const { frecuencia, total } = pesosPorCuaderno.get(clave)
  return (r) => Math.log((total + 1) / ((frecuencia.get(r) ?? 0) + 1)) + 1
}

/** Parecido entre dos títulos, de 0 a 1; `peso` da la importancia de cada raíz. */
export function parecido(a, b, peso = () => 1) {
  const A = raices(a)
  const B = raices(b)
  if (A.size === 0 || B.size === 0) return 0
  const suma = (raicesDe) => [...raicesDe].reduce((s, r) => s + peso(r), 0)
  const comunes = suma([...A].filter((r) => B.has(r)))
  const [menor, mayor] = [suma(A), suma(B)].sort((x, y) => x - y)
  // Lo que comparten respecto del más corto, castigado un poco si el otro trae
  // mucho más: «Fracciones» cabe entero en «Fracciones equivalentes y
  // operaciones», pero no es lo mismo que ser idénticos.
  return (comunes / menor) * (comunes / mayor) ** 0.25
}

/** Desde cuánto parecido se da por bueno el emparejamiento (medido sobre el catálogo). */
export const UMBRAL_PARECIDO = 0.6

/**
 * @param {{ nivel: string, area: string, grado: string, trimestre: number|string, titulo: string }} tema
 * @returns {{ titulo: string, paginas: [number, number], parecido: number } | null}
 */
export function temaDelCuaderno({ nivel, area, grado, trimestre, titulo }) {
  if (nivel !== 'Primaria') return null
  const temas = (CUADERNOS_ACTIVIDADES_2025[grado] ?? []).filter(
    (t) => t.area === area && t.trimestre === Number(trimestre),
  )
  if (temas.length === 0) return null
  const peso = pesos(grado, area)
  let mejor = null
  let puntaje = 0
  for (const t of temas) {
    const p = parecido(titulo, t.titulo, peso)
    if (p > puntaje) {
      mejor = t
      puntaje = p
    }
  }
  return puntaje >= UMBRAL_PARECIDO
    ? { titulo: mejor.titulo, paginas: mejor.paginas, parecido: puntaje }
    : null
}

/** «págs. 51–53», o «pág. 67» si el tema cabe en una sola. */
export function paginasDelCuaderno([desde, hasta]) {
  return desde === hasta ? `pág. ${desde}` : `págs. ${desde}–${hasta}`
}

/**
 * La línea que se suma a la Práctica cuando el maestro decide incluirla. Va en
 * primera persona plural, como el resto de los momentos.
 */
export function lineaDelCuaderno(tema) {
  return `Desarrollamos las actividades del Cuaderno de Actividades 2025 del Ministerio de Educación: «${tema.titulo}» (${paginasDelCuaderno(tema.paginas)}).`
}
