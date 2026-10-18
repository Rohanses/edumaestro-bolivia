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
import { fechaLocal } from './escalera.js'
import { traducirError } from '../traducirError.js'

const SIN_TABLA = /PGRST205|42P01|does not exist|Could not find/i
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

const deFila = (f) => ({
  nivel: f.nivel,
  dias: f.dias ?? [],
  historial: f.historial ?? [],
  repasoEn: f.repaso_en ?? null,
  actualizado: f.actualizado,
})

let enBase = true

/** El avance de todos sus aprendizajes: { [aprendizaje]: progreso }. */
export async function cargarProgreso(hijoId) {
  const local = leerLocal(hijoId)
  await authReady
  const { data, error } = await supabase
    .from('familia_juego_progreso')
    .select('aprendizaje, nivel, dias, historial, repaso_en, actualizado')
    .eq('hijo_id', hijoId)
  if (error) {
    if (!SIN_TABLA.test(`${error.code ?? ''} ${error.message ?? ''}`))
      throw new Error(error.message)
    enBase = false
    return local
  }
  enBase = true
  const prog = Object.fromEntries((data ?? []).map((f) => [f.aprendizaje, deFila(f)]))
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
  if (!enBase) return
  await subir(hijoId, aprendizaje, pr, actualizado)
}

async function subir(hijoId, aprendizaje, pr, actualizado) {
  let error
  try {
    ;({ error } = await supabase.from('familia_juego_progreso').upsert(
      {
        hijo_id: hijoId,
        aprendizaje,
        nivel: pr.nivel,
        dias: pr.dias ?? [],
        historial: pr.historial ?? [],
        repaso_en: pr.repasoEn ?? null,
        actualizado,
      },
      { onConflict: 'hijo_id,aprendizaje' },
    ))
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
