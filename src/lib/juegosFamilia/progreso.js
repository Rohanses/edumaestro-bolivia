/**
 * Dónde queda el avance de cada hijo en los juegos: la tabla
 * `familia_juego_progreso` (migración 2026-10-18-familia-juego-progreso.sql),
 * una fila por hijo y aprendizaje.
 *
 * Cada ronda se guarda primero en este celular y después en la base. Si la
 * tabla no existe o no hay señal, queda en el celular y se sube la próxima vez
 * que se abran los juegos: el niño no pierde lo que jugó.
 */
import { supabase, authReady } from '../supabase.js'
import { enTemporadaNavidad, fechaLocal } from './escalera.js'
import { traducirError } from '../traducirError.js'
import { alMarcarJugado, guardarJugados, leerJugados } from './cartilla.js'

const SIN_TABLA = /PGRST205|42P01|does not exist|Could not find/i
// La columna `monedas` llega con la migración 2026-10-19-familia-monedas.sql,
// que va DESPUÉS del frontend: mientras no exista, se lee y guarda sin ella y
// las monedas quedan en el celular hasta que la base las acepte.
const SIN_COLUMNA = /42703|PGRST204|column .*monedas|monedas.*column/i
let conColumnaMonedas = true
const COLUMNAS = 'aprendizaje, nivel, dias, historial, repaso_en, actualizado'
const llave = (hijoId) => `familia-juegos:${hijoId}`

function leerLocal(hijoId) {
  try {
    return JSON.parse(localStorage.getItem(llave(hijoId)) || '{}')
  } catch {
    return {}
  }
}
function escribirLocal(hijoId, prog) {
  try {
    localStorage.setItem(llave(hijoId), JSON.stringify(prog))
  } catch {
    // Sin almacenamiento (modo privado): queda en memoria mientras juegan.
  }
}

const llaveMonedas = (hijoId) => `familia-monedas:${hijoId}`
function leerMonedas(hijoId) {
  try {
    return JSON.parse(localStorage.getItem(llaveMonedas(hijoId)) || '{}')
  } catch {
    return {}
  }
}
function escribirMonedas(hijoId, m) {
  try {
    localStorage.setItem(llaveMonedas(hijoId), JSON.stringify(m))
  } catch {
    // Sin almacenamiento: se ven mientras juegan.
  }
}

const deFila = (f) => ({
  nivel: f.nivel,
  dias: f.dias ?? [],
  historial: f.historial ?? [],
  repasoEn: f.repaso_en ?? null,
  monedas: f.monedas ?? 0,
  actualizado: f.actualizado,
})

let enBase = true

/** El avance de todos sus aprendizajes: { [aprendizaje]: progreso }. */
export async function cargarProgreso(hijoId) {
  const local = leerLocal(hijoId)
  await authReady
  const leer = (cols) => supabase.from('familia_juego_progreso').select(cols).eq('hijo_id', hijoId)
  let { data, error } = await leer(conColumnaMonedas ? `${COLUMNAS}, monedas` : COLUMNAS)
  if (
    error &&
    conColumnaMonedas &&
    SIN_COLUMNA.test(`${error.code ?? ''} ${error.message ?? ''}`)
  ) {
    conColumnaMonedas = false
    ;({ data, error } = await leer(COLUMNAS))
  }
  if (error) {
    if (!SIN_TABLA.test(`${error.code ?? ''} ${error.message ?? ''}`))
      throw new Error(error.message)
    enBase = false
    return local
  }
  enBase = true
  const prog = Object.fromEntries((data ?? []).map((f) => [f.aprendizaje, deFila(f)]))
  // Sin la columna, las monedas viven sólo en el celular: no se pisan con el 0 de la base.
  if (!conColumnaMonedas)
    for (const [id, pr] of Object.entries(leerMonedas(hijoId))) if (prog[id]) prog[id].monedas = pr
  // Lo que quedó en este celular (antes de la tabla, o sin señal) se sube ahora.
  // Cada uno sale de la copia local sólo cuando la base lo confirma: si la
  // subida falla, sigue esperando aquí en vez de perderse.
  const pendientes = Object.entries(local).filter(
    ([id, pr]) => !prog[id] || (pr.actualizado ?? '') > (prog[id].actualizado ?? ''),
  )
  // Las copias que la base ya tiene iguales o más nuevas sobran.
  if (pendientes.length < Object.keys(local).length)
    escribirLocal(hijoId, Object.fromEntries(pendientes))
  for (const [id, pr] of pendientes) {
    prog[id] = pr
    await subir(hijoId, id, pr, pr.actualizado).catch(() => {})
  }
  return prog
}

/**
 * Guarda un aprendizaje. Primero en el celular y después en la base: si no hay
 * señal o la tabla aún no existe, la ronda no se pierde y se sube al volver.
 */
export async function guardarProgreso(hijoId, aprendizaje, pr) {
  const actualizado = new Date().toISOString()
  escribirLocal(hijoId, { ...leerLocal(hijoId), [aprendizaje]: { ...pr, actualizado } })
  if (!conColumnaMonedas)
    escribirMonedas(hijoId, { ...leerMonedas(hijoId), [aprendizaje]: pr.monedas ?? 0 })
  if (!enBase) return
  await subir(hijoId, aprendizaje, pr, actualizado)
}

async function subir(hijoId, aprendizaje, pr, actualizado) {
  const fila = {
    hijo_id: hijoId,
    aprendizaje,
    nivel: pr.nivel,
    dias: pr.dias ?? [],
    historial: pr.historial ?? [],
    repaso_en: pr.repasoEn ?? null,
    actualizado,
  }
  const enviar = (f) =>
    supabase.from('familia_juego_progreso').upsert(f, { onConflict: 'hijo_id,aprendizaje' })
  let error
  try {
    ;({ error } = await enviar(conColumnaMonedas ? { ...fila, monedas: pr.monedas ?? 0 } : fila))
    if (
      error &&
      conColumnaMonedas &&
      SIN_COLUMNA.test(`${error.code ?? ''} ${error.message ?? ''}`)
    ) {
      conColumnaMonedas = false
      escribirMonedas(hijoId, { ...leerMonedas(hijoId), [aprendizaje]: pr.monedas ?? 0 })
      ;({ error } = await enviar(fila))
    }
  } catch (err) {
    error = err
  }
  if (!error) {
    // Ya está en la base: fuera de la copia local, salvo que entretanto se haya
    // jugado otra vez (esa versión más nueva todavía tiene que subir).
    const local = leerLocal(hijoId)
    if (local[aprendizaje] && (local[aprendizaje].actualizado ?? '') <= actualizado) {
      delete local[aprendizaje]
      escribirLocal(hijoId, local)
    }
    return
  }
  if (SIN_TABLA.test(`${error.code ?? ''} ${error.message ?? ''}`)) {
    enBase = false
    return
  }
  throw new Error(
    `${traducirError(error)} El avance quedó guardado en este celular y se subirá la próxima vez.`,
  )
}

// ── Minutos del día: sólo en el celular, para la barra de «10 minutos» ──────
const llaveMin = (hijoId) => `familia-juegos-min:${hijoId}:${fechaLocal()}`
export function minutosHoy(hijoId) {
  try {
    return Number(localStorage.getItem(llaveMin(hijoId)) || 0) / 60
  } catch {
    return 0
  }
}
export function sumarSegundos(hijoId, s) {
  try {
    localStorage.setItem(llaveMin(hijoId), String(minutosHoy(hijoId) * 60 + s))
  } catch {
    // Sin almacenamiento: la barra no avanza, nada más.
  }
}

// ── Mini retos fuera del juego (en el camino): hasta 3 con monedas al día ───
const llaveRetos = (hijoId) => `familia-retos:${hijoId}:${fechaLocal()}`
export const RETOS_CON_MONEDAS_AL_DIA = 3
/** En la temporada navideña (hasta el 31-12) son 6 al día (dueño, 18-11-2026). */
export const retosConMonedasHoy = (fecha = fechaLocal()) =>
  enTemporadaNavidad(fecha) ? 6 : RETOS_CON_MONEDAS_AL_DIA
export function retosHoy(hijoId) {
  try {
    return Number(localStorage.getItem(llaveRetos(hijoId)) || 0)
  } catch {
    return 0
  }
}
export function sumarReto(hijoId) {
  try {
    localStorage.setItem(llaveRetos(hijoId), String(retosHoy(hijoId) + 1))
  } catch {
    // Sin almacenamiento: no se cuenta el límite, nada más.
  }
}

/**
 * La meta del curso (2026-11-14-familia-meta-curso.sql): monedas de TODO el
 * curso y cuántos niños jugaron esta semana, sin nombres. El dueño eligió esto
 * en vez de un ranking. Sin la función en la base, o sin señal, null: la
 * tarjeta no se muestra.
 */
export async function metaDelCurso(hijoId) {
  try {
    await authReady
    const { data, error } = await supabase.rpc('familia_meta_curso', { p_hijo: hijoId })
    if (error) return null
    return data ?? null
  } catch {
    return null
  }
}

// ── Las medallas de «Mi cartilla» en la cuenta (22-12-2026) ────────────────
// Antes quedaban sólo en el celular: al cambiar de equipo se perdían. Ahora van
// también a `familia_cartilla` (una fila por hijo con la lista de juegos que ya
// jugó desde la cartilla; migración 2026-12-22-familia-cartilla.sql). Nunca se
// borra nada: lo del celular y lo de la cuenta se SUMAN. Si la tabla todavía no
// existe o no hay señal, todo sigue en el celular como antes y sube después.
let cartillaEnBase = true
const SIN_TABLA_CARTILLA = SIN_TABLA

async function subirJugados(hijoId, lista) {
  if (!cartillaEnBase) return
  const { error } = await supabase
    .from('familia_cartilla')
    .upsert(
      { hijo_id: hijoId, jugados: lista, actualizado: new Date().toISOString() },
      { onConflict: 'hijo_id' },
    )
  if (error) {
    if (SIN_TABLA_CARTILLA.test(`${error.code ?? ''} ${error.message ?? ''}`))
      cartillaEnBase = false
    else throw new Error(error.message)
  }
}

/** Junta lo jugado en este celular con lo de la cuenta. Devuelve el Set junto, o null si no pudo leer. */
export async function sincronizarJugados(hijoId) {
  const local = leerJugados(hijoId)
  await authReady
  const { data, error } = await supabase
    .from('familia_cartilla')
    .select('jugados')
    .eq('hijo_id', hijoId)
    .maybeSingle()
  if (error) {
    if (SIN_TABLA_CARTILLA.test(`${error.code ?? ''} ${error.message ?? ''}`))
      cartillaEnBase = false
    return null
  }
  cartillaEnBase = true
  const enCuenta = new Set(Array.isArray(data?.jugados) ? data.jugados : [])
  const juntos = new Set([...enCuenta, ...local])
  if (juntos.size > local.size) guardarJugados(hijoId, juntos)
  if (juntos.size > enCuenta.size) await subirJugados(hijoId, [...juntos]).catch(() => {})
  return juntos
}

alMarcarJugado((hijoId, lista) => {
  subirJugados(hijoId, lista).catch(() => {})
})
