import { supabase, authReady } from './supabase.js'

/**
 * Queries del panel super-admin. Todas dependen de RLS por rol: si el usuario
 * no es admin, Supabase devuelve vacío (lecturas) o error (escrituras/RPC).
 * Ver supabase/admin-schema.sql.
 */

/** Métricas del negocio en una sola llamada (RPC gateada por is_admin). */
export async function fetchMetricas() {
  await authReady
  const { data, error } = await supabase.rpc('admin_metricas')
  if (error) throw error
  return data
}

// ── Moderación de secuencias de la comunidad ──────────────────────────
export const ESTADOS_COMUNIDAD = [
  'en_evaluacion',
  'recomendada',
  'archivada',
  'oculta_por_reportes',
]

/** Secuencias reportadas por docentes, las más reportadas primero. */
export async function fetchSecuenciasReportadas() {
  await authReady
  const { data, error } = await supabase
    .from('cat_secuencias_didacticas')
    .select(
      'id, titulo, descripcion_corta, origen, estado_comunidad, total_reportes, total_votos, estrellas_promedio',
    )
    .gt('total_reportes', 0)
    .order('total_reportes', { ascending: false })
  if (error) throw error
  return data ?? []
}

export async function moderarSecuencia(id, estado_comunidad) {
  const { error } = await supabase
    .from('cat_secuencias_didacticas')
    .update({ estado_comunidad })
    .eq('id', id)
  if (error) throw error
}

// ── CRUD del banco de adaptaciones ────────────────────────────────────
export async function fetchAdaptacionesAdmin() {
  await authReady
  const { data, error } = await supabase
    .from('cat_adaptaciones')
    .select(
      'id, tipo_nee, subtipo, ambito, categoria, nivel, area, etiqueta, adaptacion, criterio, orden',
    )
    .order('tipo_nee', { ascending: true })
    .order('orden', { ascending: true })
  if (error) throw error
  return data ?? []
}

export async function crearAdaptacion(fila) {
  const { data, error } = await supabase.from('cat_adaptaciones').insert(fila).select().single()
  if (error) throw error
  return data
}

export async function actualizarAdaptacion(id, parcial) {
  const { error } = await supabase.from('cat_adaptaciones').update(parcial).eq('id', id)
  if (error) throw error
}

export async function eliminarAdaptacion(id) {
  const { error } = await supabase.from('cat_adaptaciones').delete().eq('id', id)
  if (error) throw error
}
