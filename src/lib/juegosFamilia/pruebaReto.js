/**
 * Medir si aprenden en el reto de vacaciones (dueño, 31-12-2026, «Sí, los
 * cinco»): una prueba corta de 10 preguntas al empezar el reto (lunes 4 de
 * enero) y LA MISMA al terminarlo (viernes 29). Así la familia y el maestro ven
 * con números si el niño aprendió, no sólo si jugó.
 *
 * Las preguntas salen de los temas del plan del reto (una por tema, repartidas
 * por todo el mes) con los mismos armadores de la prueba del tema. Para que la
 * de cierre sea igual a la de inicio:
 *   1. se arman con un azar fijo que sale del hijo y del curso (el mismo en
 *      cualquier celular, mientras los juegos no cambien), y
 *   2. la primera que se armó se guarda en el celular y se reusa.
 *
 * El resultado va en la misma lista de la cartilla (`familia-cartilla:<hijo>`,
 * que ya se sube a la cuenta en `familia_cartilla`) con claves
 * `prueba:vac27:<inicio|cierre>:<aciertos>:<total>:<1 y 0 por pregunta>`.
 * Sin tabla nueva. Cada prueba se da una sola vez: la de inicio es la línea
 * de base y no se repite para «mejorarla».
 */
import { leerJugados, marcarJugado } from './cartilla.js'
import { preguntasDe } from './pruebaTema.js'
import { RETO_VACACIONES } from './retoVacaciones.js'

export const PREGUNTAS_RETO = 10
export const MINIMO_RETO = 6
export const MOMENTOS = ['inicio', 'cierre']

// ── azar fijo (cyrb53 + mulberry32: cortos, sin dependencias) ───────────────
function hash(txt) {
  let h1 = 0xdeadbeef
  let h2 = 0x41c6ce57
  for (let i = 0; i < txt.length; i++) {
    const c = txt.charCodeAt(i)
    h1 = Math.imul(h1 ^ c, 2654435761)
    h2 = Math.imul(h2 ^ c, 1597334677)
  }
  h1 = Math.imul(h1 ^ (h1 >>> 16), 2246822507) ^ Math.imul(h2 ^ (h2 >>> 13), 3266489909)
  return h1 >>> 0
}
export function azarFijo(txt) {
  let a = hash(String(txt))
  return () => {
    a = (a + 0x6d2b79f5) | 0
    let t = Math.imul(a ^ (a >>> 15), 1 | a)
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296
  }
}
/**
 * Corre `fn` con un azar fijo. Los generadores de ejercicios usan
 * Math.random por dentro: mientras se arma la prueba se cambia y se repone.
 */
export function conAzarFijo(txt, fn) {
  const azar = azarFijo(txt)
  const original = Math.random
  Math.random = azar
  try {
    return fn(azar)
  } finally {
    Math.random = original
  }
}

function mezclar(xs, azar) {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(azar() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

export const semillaReto = (hijoId, grado, nivel, cfg = RETO_VACACIONES) =>
  `${cfg.id}:${hijoId}:${nivel}:${Number(grado)}`

/**
 * Las 10 preguntas del reto para este plan (planDelReto). Una por tema, con
 * los temas repartidos por todo el mes (si hay más de 10); si faltan, una
 * segunda vuelta. Null si no junta 6.
 */
export function armarPruebaReto(plan, nivel, semilla) {
  return conAzarFijo(semilla, (azar) => {
    const porTema = plan
      .filter((d) => d.tema)
      .map((d) =>
        mezclar(
          d.tema.juegos
            .filter((j) => !j.pronto)
            .flatMap((j) =>
              preguntasDe(j, d.grado, nivel, azar).map((p) => ({
                ...p,
                de: `${d.materia?.nombre ?? ''}: ${d.tema.titulo}`,
                materia: d.materia?.nombre ?? '',
                tema: d.tema.titulo,
                dia: d.n,
              })),
            ),
          azar,
        ),
      )
      .filter((l) => l.length)
    if (!porTema.length) return null
    // El orden de los temas: repartidos, para que no salgan sólo los de la semana 1.
    const n = porTema.length
    const orden =
      n > PREGUNTAS_RETO
        ? Array.from({ length: PREGUNTAS_RETO }, (_, k) =>
            Math.floor(((k + 0.5) * n) / PREGUNTAS_RETO),
          )
        : porTema.map((_, k) => k)
    const vistas = new Set()
    const salen = []
    for (let vuelta = 0; salen.length < PREGUNTAS_RETO && vuelta < 6; vuelta++) {
      for (const k of vuelta === 0 ? orden : porTema.map((_, i) => i)) {
        if (salen.length >= PREGUNTAS_RETO) break
        const p = porTema[k][vuelta]
        if (!p) continue
        const clave = `${p.contexto ?? ''}|${p.texto}`
        if (vistas.has(clave)) continue
        vistas.add(clave)
        salen.push(p)
      }
    }
    // Se ordenan por día del reto: se lee como un repaso del mes.
    return salen.length >= MINIMO_RETO ? salen.sort((a, b) => a.dia - b.dia) : null
  })
}

// ── la prueba guardada en el celular (para que la de cierre sea igual) ──────
const claveLS = (semilla) => `familia-reto:prueba:${semilla}`

export function pruebaDelReto(plan, nivel, semilla) {
  try {
    const guardada = JSON.parse(localStorage.getItem(claveLS(semilla)) || 'null')
    if (Array.isArray(guardada) && guardada.length >= MINIMO_RETO) return guardada
  } catch {
    /* sin almacenamiento o dañada: se arma otra vez, con el mismo azar */
  }
  const nueva = armarPruebaReto(plan, nivel, semilla)
  if (nueva) {
    try {
      localStorage.setItem(claveLS(semilla), JSON.stringify(nueva))
    } catch {
      /* sin almacenamiento: el azar fijo la vuelve a armar igual */
    }
  }
  return nueva
}

// ── el resultado (en la lista de la cartilla) ───────────────────────────────
const PRE = (cfg) => `prueba:${cfg.id}:`

export function claveResultado(momento, bien, cfg = RETO_VACACIONES) {
  const aciertos = bien.filter(Boolean).length
  return `${PRE(cfg)}${momento}:${aciertos}:${bien.length}:${bien.map((b) => (b ? 1 : 0)).join('')}`
}

/** { inicio, cierre }: cada uno { aciertos, total, bien: [true…] } o null. */
export function resultadosReto(jugados, cfg = RETO_VACACIONES) {
  const r = { inicio: null, cierre: null }
  for (const c of jugados) {
    if (!c.startsWith(PRE(cfg))) continue
    const [momento, a, t, bits] = c.slice(PRE(cfg).length).split(':')
    if (!MOMENTOS.includes(momento) || r[momento]) continue
    r[momento] = {
      aciertos: Number(a),
      total: Number(t),
      bien: String(bits ?? '')
        .split('')
        .map((b) => b === '1'),
    }
  }
  return r
}

/** Guarda una sola vez cada momento: si ya hay uno, no lo cambia. */
export function guardarResultado(hijoId, momento, bien, cfg = RETO_VACACIONES) {
  if (resultadosReto(leerJugados(hijoId), cfg)[momento]) return false
  marcarJugado(hijoId, claveResultado(momento, bien, cfg))
  return true
}

/**
 * Qué prueba toca hoy. La de inicio, desde que empieza el reto y mientras no
 * se haya dado la de cierre. La de cierre, desde el último día (o antes, si ya
 * hizo los 20 días) hasta que se cierra el reto.
 */
export function pruebaQueToca({ hoy, resultados, diasHechos, totalDias }, cfg = RETO_VACACIONES) {
  if (hoy < cfg.inicio || hoy > cfg.cierra) return null
  if (!resultados.inicio && !resultados.cierre) return 'inicio'
  if (!resultados.cierre && (hoy >= cfg.fin || (totalDias && diasHechos >= totalDias)))
    return 'cierre'
  return null
}

/** Lo que cambió entre las dos: cuántas más y qué temas aprendió. */
export function comparar(inicio, cierre, preguntas = []) {
  if (!inicio || !cierre) return null
  const aprendio = []
  const sigue = []
  cierre.bien.forEach((b, k) => {
    const tema = preguntas[k]?.de
    if (b && !inicio.bien[k] && tema) aprendio.push(tema)
    if (!b && tema) sigue.push(tema)
  })
  return {
    dif: cierre.aciertos - inicio.aciertos,
    aprendio: [...new Set(aprendio)],
    sigue: [...new Set(sigue)],
  }
}

/** El mensaje para el profe o la profe (por WhatsApp, sin tocar la base). */
export function mensajeParaElProfe({ apodo, curso, resultados, comparacion }) {
  const { inicio, cierre } = resultados
  const lineas = [`Reto de vacaciones de CHISPA · ${apodo} (${curso})`]
  if (inicio) lineas.push(`Prueba al empezar (4 de enero): ${inicio.aciertos} de ${inicio.total}`)
  if (cierre) lineas.push(`Prueba al terminar (29 de enero): ${cierre.aciertos} de ${cierre.total}`)
  if (comparacion) {
    lineas.push(
      comparacion.dif > 0
        ? `Mejoró ${comparacion.dif} ${comparacion.dif === 1 ? 'respuesta' : 'respuestas'}.`
        : comparacion.dif === 0
          ? 'Quedó igual.'
          : `Bajó ${-comparacion.dif}.`,
    )
    if (comparacion.aprendio.length) lineas.push(`Aprendió: ${comparacion.aprendio.join('; ')}.`)
    if (comparacion.sigue.length) lineas.push(`Todavía le cuesta: ${comparacion.sigue.join('; ')}.`)
  }
  lineas.push('Son las mismas 10 preguntas al empezar y al terminar, sin pistas.')
  return lineas.join('\n')
}
