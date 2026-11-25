/**
 * «Modo chiquito» para 1.° y 2.° de Primaria (dueño, 24-11-2026: «avanza
 * mejorando los juegos como sugeriste»). En esos cursos el niño recién aprende
 * a leer: la voz sólo leía la pregunta si el papá apretaba «Escuchar» y las
 * respuestas no se oían nunca. Aquí van las reglas puras; la pantalla está en
 * JuegosFamilia.jsx.
 *
 * - La pregunta se lee sola al aparecer (si el sonido está prendido).
 * - «Escuchar las respuestas» lee cada opción y la marca mientras suena.
 * - 3 opciones en vez de 4: menos para leer y la misma correcta.
 * - En Lenguaje, el texto se puede escuchar: gratis en 🌱 (todavía no lee
 *   solo); en 🌿 y ⭐ cuenta como ayuda, porque ahí el aprendizaje es leer.
 */
import { mezclar } from './generadores.js'

export const GRADOS_CHIQUITOS = [1, 2]

export const esChiquito = (grado) => GRADOS_CHIQUITOS.includes(Number(grado))

/** Máximo de opciones en modo chiquito. */
export const MAX_OPCIONES = 3

/**
 * Opciones que nombran marcas del dibujo (A, B, C, D en la recta; 1, 2, 3, 4
 * debajo de las figuras): si se saca una, el dibujo sigue mostrando la «D» y
 * no hay botón para elegirla (25-11-2026). Ésas van completas.
 */
export function sonRotulos(ops) {
  const t = ops.map(String)
  const letras = 'ABCDEFGH'.slice(0, t.length).split('')
  const numeros = t.map((_, k) => String(k + 1))
  const igual = (a) => [...t].sort().join() === [...a].sort().join()
  return igual(letras) || igual(numeros)
}

/**
 * Deja la correcta y 2 distractores, en el orden en que ya venían. Los
 * ejercicios de ordenar, la carrera y los de imágenes no se tocan.
 */
export function recortarOpciones(e, max = MAX_OPCIONES) {
  if (!e || e.tipo === 'ordena' || e.tipo === 'carrera' || e.imagenes) return e
  const ops = e.ops ?? []
  if (ops.length <= max) return e
  if (sonRotulos(ops)) return e
  const correcta = String(e.correcta)
  if (!ops.some((o) => String(o) === correcta)) return e
  const quedan = new Set([
    correcta,
    ...mezclar(ops.map(String).filter((o) => o !== correcta)).slice(0, max - 1),
  ])
  return { ...e, ops: ops.filter((o) => quedan.has(String(o))) }
}

/**
 * En 🌱 el niño de 1.° todavía no lee solo: «Lee las oraciones…» pasa a
 * «Escucha o lee las oraciones…», porque ahí puede oírlas gratis.
 */
export function adaptarPregunta(e, nivel) {
  if (!e || nivel !== 'N' || typeof e.pregunta !== 'string') return e
  const cambia = (t) => (typeof t === 'string' ? t.replace(/^Lee /, 'Escucha o lee ') : t)
  if (!/^Lee /.test(e.pregunta)) return e
  return { ...e, pregunta: cambia(e.pregunta), hablar: cambia(e.hablar) }
}

/** El HTML de los generadores como texto que se puede leer en voz alta. */
export function paraOir(html) {
  return String(html ?? '')
    .replace(/<span class="frac"><b>(\d+)<\/b><span>(\d+)<\/span><\/span>/g, ' $1 sobre $2 ')
    .replace(/<[^>]+>/g, ' ')
    .replace(/_{2,}/g, ' ... ')
    .replace(/\s+/g, ' ')
    .trim()
}

/** Una opción como se dice: «3/4» → «3 sobre 4». */
export const opcionParaOir = (o) => paraOir(String(o).replace(/^(\d+)\/(\d+)$/, '$1 sobre $2'))

/** Lo que Kusi lee solo al aparecer la pregunta. */
export function textoAlAparecer(e) {
  if (!e) return ''
  return paraOir(e.hablar ?? e.pregunta)
}

/**
 * ¿Oír el texto de una lectura cuenta como ayuda? En 🌱 no: el niño de 1.°
 * empieza comprendiendo lo que escucha. En 🌿 y ⭐ sí, porque ahí se mide
 * que lo lea él.
 */
export const oirTextoEsAyuda = (nivel) => nivel !== 'N'

/** Festejo corto con el nombre, para decir en voz alta. */
export function festejo(apodo, racha = 1, azar = Math.random()) {
  const nombre = apodo ? `, ${apodo}` : ''
  if (racha >= 3) return `¡Ya van ${racha} seguidas${nombre}!`
  const frases = [`¡Muy bien${nombre}!`, `¡Eso es${nombre}!`, '¡Lo lograste!', '¡Genial!']
  return frases[Math.floor(azar * frases.length) % frases.length]
}
