/**
 * Reto de vacaciones (dueño, 30-12-2026, paquete de mejoras de CHISPA):
 * 20 días de 10 minutos, de lunes a viernes del 4 al 29 de enero de 2027.
 * Las tres primeras semanas repasan el curso que el niño terminó; la última
 * adelanta el 1.er trimestre del curso siguiente. Con 15 días hechos gana su
 * diploma de vacaciones. Nada se bloquea: un día que faltó se juega después.
 *
 * Cada día es un tema de «Mi cartilla» con sus juegos de siempre: el avance,
 * las chispas y la escalera no cambian. Lo único nuevo es qué día ya se hizo,
 * y eso va en la misma lista de la cartilla (`familia-cartilla:<hijo>`, que ya
 * se sube a la cuenta en `familia_cartilla`), con claves `reto:vac27:<fecha>`.
 * Sin tabla nueva.
 *
 * Gratis o con el Pase: lo decide `RETO_VACACIONES.gratis` (dueño, 30-12-2026:
 * «Reto gratis»). En `false`, los juegos del reto llevan el mismo candado que
 * en la cartilla.
 */
import { alJugarDesdeCartilla, leerJugados, marcarJugado, materiasDe, temasDe } from './cartilla.js'

export const RETO_VACACIONES = {
  id: 'vac27',
  /** Primer y último día del reto (lunes 4 y viernes 29 de enero de 2027). */
  inicio: '2027-01-04',
  fin: '2027-01-29',
  /** Desde cuándo se ve la tarjeta («empieza el lunes 4») y hasta cuándo se puede ponerse al día. */
  aparece: '2026-12-28',
  cierra: '2027-02-07',
  /** El dueño eligió «Reto gratis» (30-12-2026). Cambiar a false para que vaya con el Pase. */
  gratis: true,
  /** Días hechos para el diploma. */
  diploma: 15,
}

const DIA_MS = 86400000
const aFecha = (ms) => new Date(ms).toISOString().slice(0, 10)
const aMs = (f) => Date.parse(`${f}T00:00:00Z`)
const NOMBRE_DIA = ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb']
const NOMBRE_DIA_LARGO = ['domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado']

/** Los días del reto: sólo de lunes a viernes, numerados del 1 al 20. */
export function diasDelReto(cfg = RETO_VACACIONES) {
  const dias = []
  for (let ms = aMs(cfg.inicio); ms <= aMs(cfg.fin); ms += DIA_MS) {
    const dow = new Date(ms).getUTCDay()
    if (dow === 0 || dow === 6) continue
    dias.push({
      fecha: aFecha(ms),
      n: dias.length + 1,
      semana: Math.floor(dias.length / 5),
      dow,
      corto: NOMBRE_DIA[dow],
      largo: NOMBRE_DIA_LARGO[dow],
      dia: new Date(ms).getUTCDate(),
    })
  }
  return dias
}

/** ¿Se muestra la tarjeta del reto en esta fecha (AAAA-MM-DD)? */
export const retoVisible = (hoy, cfg = RETO_VACACIONES) => hoy >= cfg.aparece && hoy <= cfg.cierra
/** ¿Ya empezó? Antes del 4 se ve el calendario, pero los días no se abren. */
export const retoEmpezo = (hoy, cfg = RETO_VACACIONES) => hoy >= cfg.inicio

/**
 * Qué materia toca cada día de la semana. Lunes Matemática y martes Lenguaje
 * (lo que más pesa), miércoles y jueves Ciencias y Sociales, y el viernes va
 * rotando entre las materias chicas. Si el grado no tiene juegos de una
 * materia, el día pasa a la siguiente que sí tenga.
 */
const ROTA = {
  Primaria: [['mat'], ['cyl'], ['cn'], ['cs'], ['ing', 'val', 'mus', 'art', 'tec', 'ef']],
  Secundaria: [
    ['mat'],
    ['lyc'],
    ['bio', 'fis', 'qui'],
    ['cs', 'cos'],
    ['ing', 'val', 'mus', 'art', 'tec', 'ef'],
  ],
}
const BASICAS = { Primaria: ['mat', 'cyl'], Secundaria: ['mat', 'lyc'] }

// Un tema sirve si tiene al menos un juego hecho. En el adelanto, sólo juegos
// que se abren igual desde otro grado (el patio y el explorador son del curso).
const jugables = (tema, adelanto) =>
  tema.juegos.filter((j) => !j.pronto && !(adelanto && (j.patio || j.explorador)))

function temasJugables(grado, area, nivel, { soloTri1 = false, adelanto = false } = {}) {
  const tris = temasDe(grado, area, nivel)
  const lista = soloTri1 ? (tris[0] ?? []) : tris.flat()
  return lista.map((t) => ({ ...t, juegos: jugables(t, adelanto) })).filter((t) => t.juegos.length)
}

function elegirArea(opciones, semana, conTemas, nivel, n) {
  const rot = opciones.map((_, i) => opciones[(semana + i) % opciones.length])
  const a = rot.find((x) => conTemas(x))
  if (a) return a
  const b = BASICAS[nivel]
  return [b[n % 2], b[(n + 1) % 2]].find((x) => conTemas(x)) ?? null
}

/**
 * El plan de los 20 días para un niño: `grado` es el curso que TERMINÓ.
 * Cada día: { fecha, n, area, materia, grado, adelanto, tema }.
 * Un día sin tema (grado sin juegos) queda con tema null y no se cuenta.
 */
export function planDelReto(grado, nivel = 'Primaria', cfg = RETO_VACACIONES) {
  const niv = nivel === 'Secundaria' ? 'Secundaria' : 'Primaria'
  const g = Number(grado)
  const dias = diasDelReto(cfg)
  const sig = g + 1
  const hayAdelanto = sig <= 6 && Object.keys(materiasDe(sig, niv)).length > 0
  const materias = { ...materiasDe(g, niv), ...(hayAdelanto ? materiasDe(sig, niv) : {}) }

  const cacheRep = {}
  const repaso = (a) => (cacheRep[a] ??= temasJugables(g, a, niv))
  const cacheAde = {}
  const adelanto = (a) =>
    (cacheAde[a] ??= temasJugables(sig, a, niv, { soloTri1: true, adelanto: true }))

  // Primero se decide la materia de cada día; después, en cada materia, se
  // reparten sus temas a lo largo del año (uno del principio, otro del medio…).
  const conAdelanto = (d) => hayAdelanto && d.semana === 3
  const conDia = dias.map((d) => {
    const ade = conAdelanto(d)
    const fuente = ade ? adelanto : repaso
    let area = elegirArea(ROTA[niv][d.dow - 1], d.semana, (x) => fuente(x).length > 0, niv, d.n)
    let esAdelanto = ade
    if (!area && ade) {
      area = elegirArea(ROTA[niv][d.dow - 1], d.semana, (x) => repaso(x).length > 0, niv, d.n)
      esAdelanto = false
    }
    return { ...d, area, adelanto: esAdelanto }
  })

  const veces = {}
  for (const d of conDia)
    if (d.area) veces[`${d.adelanto}:${d.area}`] = (veces[`${d.adelanto}:${d.area}`] ?? 0) + 1
  const vista = {}
  return conDia.map((d) => {
    if (!d.area) return { ...d, materia: null, grado: g, tema: null }
    const k = `${d.adelanto}:${d.area}`
    const i = (vista[k] = (vista[k] ?? -1) + 1)
    const lista = d.adelanto ? adelanto(d.area) : repaso(d.area)
    const total = veces[k]
    // En el adelanto van en orden (es lo primero del año que viene); en el
    // repaso se reparten por todo el año que terminó.
    const idx = d.adelanto
      ? i % lista.length
      : Math.min(lista.length - 1, Math.floor(((i + 0.5) * lista.length) / total))
    return {
      ...d,
      materia: materias[d.area] ?? null,
      grado: d.adelanto ? sig : g,
      tema: lista[idx] ?? null,
    }
  })
}

// ── lo hecho (en la lista de la cartilla, que ya se sube a la cuenta) ───────
export const claveDia = (fecha, cfg = RETO_VACACIONES) => `reto:${cfg.id}:${fecha}`

export function diasHechos(hijoId, cfg = RETO_VACACIONES, jugados = leerJugados(hijoId)) {
  const pre = `reto:${cfg.id}:`
  return new Set([...jugados].filter((c) => c.startsWith(pre)).map((c) => c.slice(pre.length)))
}

/** El día que toca hoy, o el primero sin hacer si hoy ya está o es fin de semana. */
export function diaDeHoy(plan, hoy, hechos) {
  const conTema = plan.filter((d) => d.tema)
  const deHoy = conTema.find((d) => d.fecha === hoy)
  if (deHoy && !hechos.has(deHoy.fecha)) return deHoy
  const pendiente = conTema.find((d) => d.fecha <= hoy && !hechos.has(d.fecha))
  return pendiente ?? deHoy ?? conTema.find((d) => d.fecha > hoy) ?? null
}

// ── el día en juego ─────────────────────────────────────────────────────────
// Mientras el niño juega un día del reto, el juego que termina (cualquiera de
// los del tema) marca el día como hecho. Se guarda aquí y no en la pantalla
// porque el juego vuelve por los mismos caminos que la cartilla.
let enCurso = null

export function empezarDiaReto(hijoId, dia) {
  enCurso = {
    hijoId,
    fecha: dia.fecha,
    claves: new Set(dia.tema.juegos.map((j) => j.clave)),
    aprendizajes: new Set(dia.tema.juegos.map((j) => j.aprendizaje ?? j.capacidad).filter(Boolean)),
  }
}
export function salirDelReto() {
  enCurso = null
}
/** El día del reto que se está jugando (o null). */
export const diaEnCurso = (hijoId) => (enCurso?.hijoId === hijoId ? enCurso.fecha : null)

/**
 * ¿Este juego va sin candado porque es del reto gratis? Sólo los aprendizajes
 * del tema del día, y sólo mientras se juega ese día.
 */
export function libreEnReto(hijoId, aprendizajeOCapacidad, cfg = RETO_VACACIONES) {
  if (!cfg.gratis || enCurso?.hijoId !== hijoId) return false
  return !aprendizajeOCapacidad || enCurso.aprendizajes.has(aprendizajeOCapacidad)
}

/**
 * Para lo que termina sin pasar por la cartilla (la prueba de inicio, que sale
 * la primera vez en vez del juego): si es del tema del día, el día cuenta.
 */
export function marcarDiaDelReto(hijoId, aprendizajeOCapacidad) {
  if (enCurso?.hijoId !== hijoId || !enCurso.aprendizajes.has(aprendizajeOCapacidad)) return
  marcarJugado(hijoId, claveDia(enCurso.fecha))
}

alJugarDesdeCartilla((hijoId, clave) =>
  enCurso?.hijoId === hijoId && enCurso.claves.has(clave) ? [claveDia(enCurso.fecha)] : [],
)

// ── el curso que terminó ────────────────────────────────────────────────────
// Si la familia ya tocó «Pasar de curso», el niño figura en el curso nuevo:
// el reto pregunta una vez y lo recuerda en este celular.
const claveCurso = (hijoId, cfg) => `familia-reto:${cfg.id}:curso:${hijoId}`
export function cursoTerminado(hijo, cfg = RETO_VACACIONES) {
  const g = Number(hijo.grado)
  try {
    const v = localStorage.getItem(claveCurso(hijo.id, cfg))
    if (v === 'anterior' && g > 1) return g - 1
  } catch {
    /* sin almacenamiento: el curso de la ficha */
  }
  return g
}
export function guardarCursoTerminado(hijo, anterior, cfg = RETO_VACACIONES) {
  try {
    if (anterior) localStorage.setItem(claveCurso(hijo.id, cfg), 'anterior')
    else localStorage.removeItem(claveCurso(hijo.id, cfg))
  } catch {
    /* sin almacenamiento: no pasa nada */
  }
}
