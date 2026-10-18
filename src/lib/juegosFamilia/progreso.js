/**
 * Dónde queda el avance de cada hijo en los juegos: la tabla
 * `familia_juego_progreso` (migración 2026-10-18-familia-juego-progreso.sql),
 * una fila por hijo y aprendizaje.
 *
 * El frontend sale ANTES que la migración (orden de despliegue de la guía).
 * Mientras la tabla no exista, el avance se guarda en este celular y se sube
 * a la base en cuanto la tabla aparezca: el niño no pierde lo que jugó.
 */
import { supabase, authReady } from '../supabase.js'
import { fechaLocal } from './escalera.js'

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
  // Lo que se jugó en este celular antes de que existiera la tabla se sube una vez.
  const pendientes = Object.entries(local).filter(
    ([id, pr]) => !prog[id] || (pr.actualizado ?? '') > (prog[id].actualizado ?? ''),
  )
  for (const [id, pr] of pendientes) {
    prog[id] = pr
    await guardarProgreso(hijoId, id, pr).catch(() => {})
  }
  if (pendientes.length) escribirLocal(hijoId, {})
  return prog
}

/** Guarda un aprendizaje. Si la tabla todavía no existe, queda en el celular. */
export async function guardarProgreso(hijoId, aprendizaje, pr) {
  const actualizado = new Date().toISOString()
  if (enBase) {
    const { error } = await supabase.from('familia_juego_progreso').upsert(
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
    )
    if (!error) return
    if (!SIN_TABLA.test(`${error.code ?? ''} ${error.message ?? ''}`))
      throw new Error(error.message)
    enBase = false
  }
  escribirLocal(hijoId, { ...leerLocal(hijoId), [aprendizaje]: { ...pr, actualizado } })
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
