/**
 * «Arma la palabra» (Rincón de lectura, 1.° y 2.°). Dueño, 18-11-2026: «mejora
 * el camino de Lenguaje». En 1.° el camino pedía «Lee y responde» a un niño que
 * recién aprende a leer y no había nada de sílabas.
 *
 * Dos modos:
 *  - armar: ve el dibujo, oye la palabra (🔊) y junta las sílabas en orden.
 *    Cuenta para la fluidez (Anexo 1, 1.°: «Lectura de palabras y oraciones
 *    cortas»): leer de corrido empieza por juntar sílabas sin trabarse.
 *  - leer: lee la palabra y toca su dibujo. Las otras se parecen a propósito
 *    (pato, plato, gato): obliga a leer todas las letras, no a adivinar por la
 *    primera. Cuenta para la comprensión lectora.
 *
 * Las palabras son de la vida del niño en Bolivia y cada una tiene su dibujo
 * (emoji) para que no dependa de saber leer la consigna.
 */
import { elegir, mezclar } from './comun.js'

export const APRENDIZAJE_SILABAS = {
  1: { armar: 'cyl-1-fl-f0', leer: 'cyl-1-cl-f0' },
  2: { armar: 'cyl-2-fl-f0', leer: 'cyl-2-cl-f0' },
}

export const modosSilabas = (g) =>
  APRENDIZAJE_SILABAS[Number(g)]
    ? [
        {
          k: 'armar',
          nombre: 'Arma la palabra',
          d: 'Mira el dibujo, escucha y junta las sílabas.',
          ic: '🧩',
        },
        {
          k: 'leer',
          nombre: 'Lee y encuentra',
          d: 'Lee la palabra y toca su dibujo.',
          ic: '🔎',
        },
      ]
    : []

/**
 * [dibujo, sílabas separadas por guion]. `d`: dificultad. 1 = dos sílabas
 * directas (ma, pe), 2 = tres sílabas o con sílaba cerrada (man, sol),
 * 3 = trabadas (pla, bra, cro) o cuatro sílabas.
 */
const P = (e, s, d) => ({ e, s: s.split('-'), d, p: s.replace(/-/g, '') })
export const PALABRAS = [
  P('🦙', 'lla-ma', 1),
  P('🐸', 'ra-na', 1),
  P('🌙', 'lu-na', 1),
  P('🐱', 'ga-to', 1),
  P('🦆', 'pa-to', 1),
  P('🐄', 'va-ca', 1),
  P('🌹', 'ro-sa', 1),
  P('🏠', 'ca-sa', 1),
  P('🪑', 'si-lla', 1),
  P('🥔', 'pa-pa', 1),
  P('🐻', 'o-so', 1),
  P('🔑', 'lla-ve', 1),
  P('☁️', 'nu-be', 1),
  P('🐶', 'pe-rro', 1),
  P('🦜', 'lo-ro', 1),
  P('🐓', 'ga-llo', 1),
  P('🍐', 'pe-ra', 1),
  P('🧀', 'que-so', 1),
  P('🥛', 'le-che', 1),
  P('🦊', 'zo-rro', 1),
  P('🍅', 'to-ma-te', 2),
  P('🐭', 'ra-tón', 2),
  P('🐢', 'tor-tu-ga', 2),
  P('🐝', 'a-be-ja', 2),
  P('🍋', 'li-món', 2),
  P('🐑', 'o-ve-ja', 2),
  P('🐴', 'ca-ba-llo', 2),
  P('🦒', 'ji-ra-fa', 2),
  P('🪁', 'co-me-ta', 2),
  P('🌳', 'ár-bol', 2),
  P('🥄', 'cu-cha-ra', 2),
  P('🐌', 'ca-ra-col', 2),
  P('🐙', 'pul-po', 2),
  P('🎁', 're-ga-lo', 2),
  P('🌻', 'gi-ra-sol', 2),
  P('🍎', 'man-za-na', 2),
  P('🦷', 'dien-te', 2),
  P('🐦', 'pá-ja-ro', 2),
  P('🍰', 'tor-ta', 2),
  P('🦋', 'ma-ri-po-sa', 3),
  P('🍌', 'plá-ta-no', 3),
  P('🌽', 'cho-clo', 3),
  P('🎈', 'glo-bo', 3),
  P('🐐', 'ca-bra', 3),
  P('📚', 'li-bro', 3),
  P('🍓', 'fru-ti-lla', 3),
  P('⭐', 'es-tre-lla', 3),
  P('🦀', 'can-gre-jo', 3),
  P('🚌', 'mi-cro', 3),
  P('🥟', 'sal-te-ña', 3),
  P('🐊', 'co-co-dri-lo', 3),
  P('🍽️', 'pla-to', 3),
  P('🐞', 'ma-ri-qui-ta', 3),
  P('🧱', 'la-dri-llo', 3),
  P('🌵', 'cac-tus', 3),
]

/**
 * Parejas que se leen casi igual: en «Lee y encuentra» van juntas para que el
 * niño mire todas las letras. Cada grupo son palabras de PALABRAS.
 */
export const PARECIDAS = [
  ['pato', 'plato', 'gato', 'pavo'],
  ['globo', 'lobo', 'loro', 'gallo'],
  ['cabra', 'casa', 'vaca', 'caballo'],
  ['llama', 'llave', 'rana', 'luna'],
  ['libro', 'limón', 'loro', 'liebre'],
  ['perro', 'pera', 'papa', 'pato'],
  ['torta', 'tortuga', 'tomate', 'oso'],
  ['rana', 'ratón', 'rosa', 'luna'],
  ['silla', 'llave', 'gallo', 'llama'],
  ['choclo', 'queso', 'leche', 'pulpo'],
  ['micro', 'libro', 'cabra', 'globo'],
  ['frutilla', 'estrella', 'ladrillo', 'silla'],
]

// Palabras que sólo aparecen como trampa en PARECIDAS: necesitan su dibujo.
const TRAMPAS = { pavo: '🦃', liebre: '🐇', lobo: '🐺' }

/** El dibujo de una palabra (para las opciones de «Lee y encuentra»). */
export const dibujoDe = (p) => PALABRAS.find((x) => x.p === p)?.e ?? TRAMPAS[p] ?? '❓'

// Sílabas para confundir: la misma consonante con otra vocal (ma → me, mo).
const VOCALES = ['a', 'e', 'i', 'o', 'u']
function parecida(s) {
  const sin = s.normalize('NFD').replace(/[́]/g, '')
  const v = [...sin].findLastIndex((c) => VOCALES.includes(c))
  if (v < 0) return null
  const otras = VOCALES.filter((x) => x !== sin[v])
  return sin.slice(0, v) + elegir(otras) + sin.slice(v + 1)
}

// Por nivel y grado, qué palabras salen. En 2.° el 🌱 ya es lo de 1.° más largo.
function dificultades(g, nivel) {
  const n = nivel === 'OK' ? 'L' : nivel
  if (Number(g) === 1) return { N: [1], P: [1, 2], L: [2, 3] }[n]
  return { N: [2], P: [2, 3], L: [3] }[n]
}

const extrasPorNivel = { N: 1, P: 2, L: 3, OK: 3 }

function retoArmar(g, nivel, palabra) {
  const extras = new Set()
  for (let k = 0; k < 40 && extras.size < extrasPorNivel[nivel]; k++) {
    // «qui» y «gui» con otra vocal no son sílabas del castellano («quo»): para
    // esas se usa una sílaba de otra palabra.
    const base = elegir(palabra.s)
    const s = /^(qu|gu)/.test(base) || k > 20 ? elegir(elegir(PALABRAS).s) : parecida(base)
    if (s && !palabra.s.includes(s)) extras.add(s)
  }
  return {
    tipo: 'armar',
    palabra,
    fichas: mezclar([...palabra.s, ...extras]),
  }
}

function retoLeer(g, nivel, grupo) {
  const [ok] = grupo
  // En 🌱 de 1.° las otras no se parecen tanto: se ve el dibujo de otra cosa.
  const otras =
    Number(g) === 1 && nivel === 'N'
      ? mezclar(PALABRAS.filter((x) => x.d === 1 && x.p !== ok))
          .slice(0, 2)
          .map((x) => x.p)
      : grupo.slice(1, nivel === 'L' || Number(g) === 2 ? 4 : 3)
  return { tipo: 'leer', palabra: ok, opciones: mezclar([ok, ...otras]) }
}

export function armarSilabas(g, nivel = 'N', modo = 'armar') {
  const n = nivel === 'OK' ? 'L' : nivel
  if (modo === 'leer') {
    // La palabra buena es la primera del grupo; se rota para que no sea siempre la misma.
    return mezclar(PARECIDAS)
      .slice(0, 6)
      .map((grupo) => {
        const i = Math.floor(Math.random() * grupo.length)
        const rot = [grupo[i], ...grupo.filter((_, k) => k !== i)]
        return retoLeer(g, n, rot)
      })
  }
  const ds = dificultades(g, n)
  return mezclar(PALABRAS.filter((x) => ds.includes(x.d)))
    .slice(0, 6)
    .map((p) => retoArmar(g, n, p))
}

/** armar: las fichas tocadas (posiciones); leer: la palabra elegida. */
export const inicialSilabas = (r) => (r.tipo === 'armar' ? [] : null)

export const formada = (r, v) => (v ?? []).map((i) => r.fichas[i]).join('')

export function revisarSilabas(r, v) {
  if (r.tipo === 'leer') {
    if (v == null) return { ok: false, msg: 'Toca un dibujo.' }
    return v === r.palabra
      ? { ok: true, msg: `¡Sí! Dice «${r.palabra}».` }
      : { ok: false, msg: `Ese es ${v}. Lee otra vez, letra por letra.` }
  }
  const p = r.palabra
  if (!v?.length) return { ok: false, msg: 'Toca las sílabas en orden.' }
  const hecho = formada(r, v)
  if (hecho === p.p) return { ok: true, msg: `¡Muy bien! ${p.s.join(' - ')}: ${p.p}.` }
  if (v.length < p.s.length && p.p.startsWith(hecho))
    return { ok: false, msg: 'Vas bien. Falta otra sílaba.' }
  return {
    ok: false,
    msg: `Dice «${hecho}». Escucha otra vez: ${p.s.join('... ')}.`,
  }
}

export function pistaSilabas(r, v) {
  if (r.tipo === 'leer') {
    const s = PALABRAS.find((x) => x.p === r.palabra)?.s
    return s ? `Lee despacio: ${s.join(' - ')}. ¿Cuál dibujo es?` : 'Lee despacio, letra por letra.'
  }
  const ya = (v ?? []).length
  const sig = r.palabra.s[Math.min(ya, r.palabra.s.length - 1)]
  return ya && formada(r, v) !== r.palabra.s.slice(0, ya).join('')
    ? `Empieza con «${r.palabra.s[0]}». Toca «Limpiar» y prueba otra vez.`
    : `La que sigue es «${sig}».`
}

export const respuestaSilabas = (r) => {
  if (r.tipo === 'leer') return r.palabra
  // Las posiciones de cada sílaba en orden (una sílaba repetida, como pa-pa, usa dos fichas).
  const usadas = new Set()
  return r.palabra.s.map((s) => {
    const i = r.fichas.findIndex((f, k) => f === s && !usadas.has(k))
    usadas.add(i)
    return i
  })
}

export const enunciadoSilabas = (r) =>
  r.tipo === 'leer'
    ? { titulo: '¿Cuál es el dibujo?', sub: 'Lee la palabra y toca su dibujo.' }
    : {
        titulo: '¿Cómo se llama?',
        sub: `Junta ${r.palabra.s.length} sílabas en orden. Toca 🔊 para escuchar.`,
      }
