/**
 * «La semana de Ana» para papá y mamá (paquete CHISPA, parte 5, 30-12-2026;
 * maqueta https://claude.ai/artifact/29Q5Bj9mwkHuShNws4oHC8, pantalla Semana).
 *
 * Qué días jugó, cuántos juegos, qué medallas ganó, cuántas chispas juntó y el
 * tema que más le cuesta, de lunes a domingo, más el texto para mandarlo por
 * WhatsApp. Sin tabla nueva: lo que la cuenta no guarda con fecha (los juegos
 * de la cartilla y el puntaje de cada prueba) se anota en un diario de ESTE
 * celular, como dice la maqueta. Los días y rondas del camino sí vienen de la
 * cuenta (historial de cada aprendizaje), así que esos no se pierden.
 *
 * Este archivo no importa nada de la cartilla: cartilla.js lo llama al marcar
 * un juego, y un import de vuelta haría un ciclo.
 */

const DIAS_GUARDADOS = 35
const claveLS = (hijoId) => `familia-semana:${hijoId}`

const dos = (n) => String(n).padStart(2, '0')
const fechaDe = (d) => `${d.getFullYear()}-${dos(d.getMonth() + 1)}-${dos(d.getDate())}`
const aFecha = (f) => {
  const [a, m, d] = f.split('-').map(Number)
  return new Date(a, m - 1, d)
}
export const hoyLocal = () => fechaDe(new Date())

/** El lunes de la semana de esa fecha («AAAA-MM-DD»). */
export function lunesDe(fecha) {
  const d = aFecha(fecha)
  d.setDate(d.getDate() - ((d.getDay() + 6) % 7))
  return fechaDe(d)
}

/** Los 7 días (lunes a domingo) de la semana de esa fecha. */
export function diasDeLaSemana(fecha) {
  const d = aFecha(lunesDe(fecha))
  return Array.from({ length: 7 }, (_, i) =>
    fechaDe(new Date(d.getFullYear(), d.getMonth(), d.getDate() + i)),
  )
}

function leer(hijoId) {
  try {
    const x = JSON.parse(localStorage.getItem(claveLS(hijoId)) || 'null')
    return x && Array.isArray(x.eventos) ? x : { eventos: [], base: null }
  } catch {
    return { eventos: [], base: null }
  }
}

function guardar(hijoId, datos) {
  try {
    localStorage.setItem(claveLS(hijoId), JSON.stringify(datos))
  } catch {
    /* sin almacenamiento: el resumen sale con lo de la cuenta */
  }
}

function recortar(eventos, hoy) {
  const d = aFecha(hoy)
  d.setDate(d.getDate() - DIAS_GUARDADOS)
  const desde = fechaDe(d)
  return eventos.filter((e) => e.f >= desde)
}

function anotar(hijoId, evento, hoy = hoyLocal()) {
  if (!hijoId) return
  const datos = leer(hijoId)
  datos.eventos = recortar([...datos.eventos, { f: hoy, ...evento }], hoy)
  guardar(hijoId, datos)
}

// Las marcas que pasan por marcarJugado y NO son un juego jugado.
const NO_ES_JUEGO = /^(saber:|reto:|prueba:)/

/** Cada juego terminado desde la cartilla (aunque ya lo hubiera jugado antes). */
export function anotarJuego(hijoId, clave, hoy) {
  if (!clave || NO_ES_JUEGO.test(clave)) return
  anotar(hijoId, { t: 'juego', c: clave }, hoy)
}

/** Cada prueba del tema, con su puntaje: de aquí sale «lo que más le cuesta». */
export function anotarPrueba(hijoId, { clave, tema, aciertos, total, medalla, vista }, hoy) {
  if (!clave || !total) return
  anotar(
    hijoId,
    {
      t: 'prueba',
      c: clave,
      tema: String(tema ?? ''),
      a: aciertos,
      n: total,
      m: medalla ?? null,
      v: vista ?? null,
    },
    hoy,
  )
}

// Un juego del camino se guarda en la clave del aprendizaje («mat-3-n-f0:…»)
// y además deja su ronda en el historial de la cuenta: no se cuenta dos veces.
const esDelCamino = (clave) => /^[a-z]+-\d/.test(clave)

/**
 * Las chispas de la semana: el total de hoy menos el que tenía la primera vez
 * que se miró la semana. Si recién lo abren el jueves, cuenta desde el jueves.
 */
export function chispasDeLaSemana(hijoId, total, hoy = hoyLocal()) {
  const datos = leer(hijoId)
  const lunes = lunesDe(hoy)
  if (!datos.base || datos.base.lunes !== lunes || datos.base.chispas > total) {
    datos.base = { lunes, chispas: total }
    guardar(hijoId, datos)
  }
  return Math.max(0, total - datos.base.chispas)
}

/**
 * Lo de la semana de un hijo. `prog` es el avance de la cuenta (o null).
 * Devuelve { dias: [bool×7], diasJugados, juegos, medallas, cuesta }.
 */
export function resumenSemana(hijoId, prog, hoy = hoyLocal()) {
  const dias = diasDeLaSemana(hoy)
  const enSemana = (f) => f >= dias[0] && f <= dias[6]
  const eventos = leer(hijoId).eventos.filter((e) => enSemana(e.f))

  const rondas = Object.values(prog ?? {}).flatMap((pr) =>
    (pr?.historial ?? []).filter((h) => h?.fecha && enSemana(h.fecha) && !h.casa),
  )
  const juegosDiario = eventos.filter((e) => e.t === 'juego')
  const delCamino = juegosDiario.filter((e) => esDelCamino(e.c)).length
  const juegos = juegosDiario.length - delCamino + Math.max(delCamino, rondas.length)

  const jugo = new Set([...rondas.map((h) => h.fecha), ...eventos.map((e) => e.f)])

  // La mejor prueba de cada tema en la semana.
  const mejor = new Map()
  for (const e of eventos.filter((x) => x.t === 'prueba')) {
    const antes = mejor.get(e.c)
    if (!antes || e.a / e.n > antes.a / antes.n) mejor.set(e.c, e)
  }
  const pruebas = [...mejor.values()]
  const ORDEN = { oro: 0, plata: 1, bronce: 2 }
  const medallas = pruebas
    .filter((p) => p.m)
    .sort((a, b) => ORDEN[a.m] - ORDEN[b.m])
    .map((p) => ({ medalla: p.m, tema: p.tema, clave: p.c }))
  // Lo que más le cuesta: la prueba de la semana con menos aciertos, si no
  // llegó al oro. Con todas en oro no se inventa una dificultad.
  const cuesta =
    pruebas
      .filter((p) => p.m !== 'oro')
      .sort((a, b) => a.a / a.n - b.a / b.n)
      .map((p) => ({
        tema: p.tema,
        aciertos: p.a,
        total: p.n,
        clave: p.c,
        vista: p.v ?? null,
      }))[0] ?? null

  return {
    desde: dias[0],
    hasta: dias[6],
    dias: dias.map((f) => jugo.has(f)),
    diasJugados: dias.filter((f) => jugo.has(f)).length,
    juegos,
    medallas,
    cuesta,
  }
}

const NOMBRE_MEDALLA = { oro: 'Oro', plata: 'Plata', bronce: 'Bronce' }
const EMOJI_MEDALLA = { oro: '🥇', plata: '🥈', bronce: '🥉' }

/** El mensaje para el grupo de la familia (o para el maestro). */
export function textoWhatsApp(nombre, r, chispas, sitio = 'chispa.pdcfaster.com') {
  const lineas = [`✨ La semana de ${nombre} en CHISPAS`]
  if (!r.diasJugados) {
    lineas.push(`Esta semana ${nombre} todavía no jugó. Con 10 minutos al día alcanza.`)
  } else {
    lineas.push(
      `🎮 Jugó ${r.diasJugados} de 7 días · ${r.juegos} ${r.juegos === 1 ? 'juego' : 'juegos'}`,
    )
    if (chispas) lineas.push(`✨ ${chispas} chispas`)
    for (const m of r.medallas.slice(0, 3))
      lineas.push(`${EMOJI_MEDALLA[m.medalla]} ${NOMBRE_MEDALLA[m.medalla]} en «${m.tema}»`)
    if (r.cuesta)
      lineas.push(`💪 Le cuesta: ${r.cuesta.tema} (${r.cuesta.aciertos} de ${r.cuesta.total})`)
  }
  lineas.push(sitio)
  return lineas.join('\n')
}

export const _paraPruebas = { claveLS, NOMBRE_MEDALLA }
