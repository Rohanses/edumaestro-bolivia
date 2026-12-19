/**
 * Juegos de Ciencias Naturales y Ciencias Sociales de la cartilla (dueño,
 * 19-12-2026). Plan: https://claude.ai/artifact/WXXCqt92wKfYekHQ3QraXr.
 *
 * Estas materias no tienen aprendizajes fundamentales en el Anexo 1 de la
 * Estrategia Nacional (sólo Matemática y Lenguaje), así que sus juegos NO mueven
 * ninguna escalera ni dan chispas (las chispas viven en la fila de progreso de
 * un aprendizaje): suman a la medalla del tema de la cartilla, en el celular.
 *
 * Todos salen de seis moldes, y cada juego es sólo su banco de tarjetas:
 *   canastas  { grupos: { 'Grupo': 'tarjeta|tarjeta' }, pregunta? }  ¿a qué grupo va?
 *   mapa      igual que canastas, pero los grupos son lugares o regiones
 *   parejas   { pares: 'a=b|a=b', pregunta: '…{a}…' }               ¿con qué va?
 *   linea     { lineas: [{ titulo, pasos: 'a>b>c' }] }                ordena
 *   quehacer  { casos: [[situación, buena, mala, mala]], pregunta? }  ¿qué harías?
 *   dibujo    { titulo, partes: 'emoji pista=nombre|…', pregunta? }    pon cada nombre
 *   escucha   { lang: 'en-US', pares: 'lo que se toca=lo que se oye|…' } escucha y toca
 *   reto      { pasos: 'paso|paso', papa: 'qué mira el adulto' }          fuera de la pantalla
 *   ritmo     { patrones: [[título, 'x.xx']] }   x = palmada, . = silencio: repítelo
 *   camino    { mapas: ['K..|.#.|..M'], max? }   flechas para llevar a Kusi (K) a casa (M)
 *   pinta     { lienzos: [[título, guía]] }      pinta con el dedo sobre una guía
 *             (guía: 'linea' | 'zigzag' | 'onda' | 'espiral' | un emoji o una letra)
 *
 * Los moldes sirven también para Inglés, Valores, Música, Artes, Técnica y
 * Educación Física (plan SZrj9jA92GR7nicALkkXLL): mismas reglas, sin chispas.
 *
 * Las tarjetas se escriben en el archivo de cada grado (cienciasDatos.js).
 */
import { JUEGOS_CIENCIA as CN_CS } from './cienciasDatos.js'
import { JUEGOS_ING_VAL } from './datosIngVal.js'
import { JUEGOS_MUS_TEC } from './datosMusTec.js'
import { JUEGOS_ART_EF } from './datosArtEf.js'

export const JUEGOS_CIENCIA = [...CN_CS, ...JUEGOS_ING_VAL, ...JUEGOS_MUS_TEC, ...JUEGOS_ART_EF]

export const MOLDES = [
  'canastas',
  'mapa',
  'parejas',
  'linea',
  'quehacer',
  'dibujo',
  'escucha',
  'reto',
]
export const NOMBRE_MOLDE = {
  canastas: 'Canastas',
  mapa: 'Mapa',
  parejas: 'Parejas',
  linea: 'Línea del tiempo',
  quehacer: '¿Qué harías?',
  dibujo: 'Arma el dibujo',
  escucha: 'Escucha y toca',
  reto: 'Reto en casa',
  ritmo: 'Ritmo',
  camino: 'Programa el camino',
  pinta: 'Pinta',
}
export const RONDA = 6

const porId = new Map(JUEGOS_CIENCIA.map((j) => [j.id, j]))
export const juegoCiencia = (id) => porId.get(id) ?? null
export const juegosCienciaDe = (grado, area) =>
  JUEGOS_CIENCIA.filter((j) => j.grado === Number(grado) && (!area || j.area === area))

function mezclar(xs, rnd) {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const k = Math.floor(rnd() * (i + 1))
    ;[a[i], a[k]] = [a[k], a[i]]
  }
  return a
}
const lista = (s) =>
  String(s)
    .split('|')
    .map((x) => x.trim())
    .filter(Boolean)

/** «🦴 Protege el cerebro» → ['🦴', 'Protege el cerebro'] (el emoji es opcional). */
function conEmoji(s) {
  const m =
    /^(\p{Extended_Pictographic}[\uFE0F\u200D\p{Extended_Pictographic}\p{EMod}]*)\s+(.*)$/u.exec(s)
  return m ? [m[1], m[2]] : [null, s]
}

/** Opciones: la buena y hasta tres malas, distintas, mezcladas. */
function opciones(buena, otras, rnd) {
  const malas = mezclar(
    [...new Set(otras)].filter((x) => x !== buena),
    rnd,
  ).slice(0, 3)
  return mezclar([buena, ...malas], rnd)
}

const llenar = (plantilla, a) => plantilla.replace('{a}', a)

/** Las tarjetas de un juego de canastas o mapa: [[texto, grupo]]. */
export function tarjetasDe(j) {
  return Object.entries(j.data.grupos).flatMap(([g, ts]) => lista(ts).map((t) => [t, g]))
}

/**
 * Una ronda del juego: hasta seis pasos. Cada paso es
 *   { tipo: 'mc', pregunta, tarjeta, emoji, ops, correcta }   elegir una
 *   { tipo: 'orden', titulo, pasos }                         ordenar (línea del tiempo)
 * En «Arma el dibujo» la ronda trae además `hoja`: todas las partes, para ir
 * poniendo cada nombre en su lugar.
 */
export function armarCiencia(j, rnd = Math.random) {
  const d = j.data
  if (j.molde === 'canastas' || j.molde === 'mapa') {
    const grupos = Object.keys(d.grupos)
    const pregunta = d.pregunta ?? (j.molde === 'mapa' ? '¿Dónde va?' : '¿A qué grupo va?')
    const pasos = mezclar(tarjetasDe(j), rnd)
      .slice(0, RONDA)
      .map(([t, g]) => {
        const [emoji, texto] = conEmoji(t)
        return {
          tipo: 'mc',
          pregunta: llenar(pregunta, texto),
          tarjeta: d.pregunta?.includes('{a}') ? null : texto,
          emoji,
          correcta: g,
          ops: opciones(g, grupos, rnd),
        }
      })
    return { pasos }
  }
  if (j.molde === 'parejas') {
    const pares = lista(d.pares).map((p) => p.split('=').map((x) => x.trim()))
    const bs = pares.map(([, b]) => b)
    const pasos = mezclar(pares, rnd)
      .slice(0, RONDA)
      .map(([a, b]) => {
        const [emoji, texto] = conEmoji(a)
        return {
          tipo: 'mc',
          pregunta: llenar(d.pregunta, texto),
          tarjeta: d.pregunta.includes('{a}') ? null : texto,
          emoji,
          correcta: b,
          ops: opciones(b, bs, rnd),
        }
      })
    return { pasos }
  }
  if (j.molde === 'quehacer') {
    const pasos = mezclar(d.casos, rnd)
      .slice(0, RONDA)
      .map(([sit, buena, ...malas]) => ({
        tipo: 'mc',
        pregunta: d.pregunta ?? '¿Qué harías?',
        tarjeta: sit,
        emoji: null,
        correcta: buena,
        ops: opciones(buena, malas, rnd),
      }))
    return { pasos }
  }
  if (j.molde === 'linea') {
    const pasos = mezclar(d.lineas, rnd)
      .slice(0, 3)
      .map((l) => ({
        tipo: 'orden',
        titulo: l.titulo,
        pasos: l.pasos.split('>').map((x) => x.trim()),
      }))
    return { pasos }
  }
  if (j.molde === 'dibujo') {
    const hoja = lista(d.partes).map((p) => {
      const [pista, nombre] = p.split('=').map((x) => x.trim())
      const [emoji, texto] = conEmoji(pista)
      return { emoji, pista: texto, nombre }
    })
    const nombres = hoja.map((h) => h.nombre)
    const pasos = mezclar(
      hoja.map((h, k) => ({ ...h, k })),
      rnd,
    )
      .slice(0, RONDA)
      .map((h) => ({
        tipo: 'mc',
        pregunta: d.pregunta ?? '¿Cómo se llama?',
        tarjeta: h.pista,
        emoji: h.emoji,
        correcta: h.nombre,
        ops: opciones(h.nombre, nombres, rnd),
        parte: h.k,
      }))
    return { pasos, hoja, titulo: d.titulo }
  }
  if (j.molde === 'escucha') {
    const pares = lista(d.pares).map((p) => p.split('=').map((x) => x.trim()))
    const vistos = pares.map(([a]) => a)
    const pasos = mezclar(pares, rnd)
      .slice(0, RONDA)
      .map(([a, oir]) => ({
        tipo: 'mc',
        pregunta: d.pregunta ?? '¿Qué escuchaste? Toca el dibujo.',
        tarjeta: oir,
        oculta: true,
        oir,
        lang: d.lang ?? 'en-US',
        emoji: null,
        correcta: a,
        ops: opciones(a, vistos, rnd),
      }))
    return { pasos }
  }
  if (j.molde === 'reto') {
    return { pasos: [{ tipo: 'reto', pasos: lista(d.pasos), papa: d.papa }] }
  }
  if (j.molde === 'ritmo') {
    const pasos = d.patrones.slice(0, 4).map(([titulo, patron]) => ({
      tipo: 'ritmo',
      titulo,
      patron: [...patron],
    }))
    return { pasos }
  }
  if (j.molde === 'camino') {
    const pasos = d.mapas
      .slice(0, 4)
      .map((m) => ({ tipo: 'camino', ...leerMapa(m), max: d.max ?? null }))
    return { pasos }
  }
  if (j.molde === 'pinta') {
    return {
      pasos: d.lienzos.slice(0, 4).map(([titulo, guia]) => ({ tipo: 'pinta', titulo, guia })),
    }
  }
  throw new Error(`Molde desconocido: ${j.molde}`)
}

// ── Programa el camino ───────────────────────────────────────────────────────
export const FLECHAS = { '⬆️': [-1, 0], '⬇️': [1, 0], '⬅️': [0, -1], '➡️': [0, 1] }

/** 'K..|.#.|..M' → filas, inicio, meta y muros. */
export function leerMapa(m) {
  const filas = m.split('|').map((f) => [...f])
  const buscar = (ch) => {
    for (let r = 0; r < filas.length; r++) {
      const c = filas[r].indexOf(ch)
      if (c >= 0) return [r, c]
    }
    return null
  }
  return { filas, inicio: buscar('K'), meta: buscar('M') }
}

/**
 * Corre el programa de flechas: { ok, choco (n.° de paso o null), camino }.
 * Choca si sale del tablero o pisa una piedra (#).
 */
export function correrCamino(mapa, programa) {
  let [r, c] = mapa.inicio
  const camino = [[r, c]]
  for (let k = 0; k < programa.length; k++) {
    const [dr, dc] = FLECHAS[programa[k]]
    const nr = r + dr
    const nc = c + dc
    if (!mapa.filas[nr]?.[nc] || mapa.filas[nr][nc] === '#')
      return { ok: false, choco: k + 1, camino }
    r = nr
    c = nc
    camino.push([r, c])
  }
  const ok = r === mapa.meta[0] && c === mapa.meta[1]
  return { ok, choco: null, camino }
}

/** El camino más corto (para la prueba y para la pista): número de flechas o null. */
export function caminoMasCorto(mapa) {
  const key = ([r, c]) => `${r},${c}`
  const vistos = new Set([key(mapa.inicio)])
  let frente = [mapa.inicio]
  for (let d = 0; frente.length; d++) {
    const sig = []
    for (const [r, c] of frente) {
      if (r === mapa.meta[0] && c === mapa.meta[1]) return d
      for (const [dr, dc] of Object.values(FLECHAS)) {
        const p = [r + dr, c + dc]
        const ch = mapa.filas[p[0]]?.[p[1]]
        if (!ch || ch === '#' || vistos.has(key(p))) continue
        vistos.add(key(p))
        sig.push(p)
      }
    }
    frente = sig
  }
  return null
}
