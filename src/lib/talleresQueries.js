import { supabase, authReady } from './supabase.js'

/**
 * Talleres para niños (supabase/migrations/2026-11-24-talleres-familia.sql).
 *
 * El orden de despliegue es frontend primero y migración después: mientras las
 * tablas no existen, las lecturas devuelven lista vacía y la sección de
 * talleres no aparece, en vez de romper la pantalla de los papás.
 */

const SIN_TABLA = new Set(['PGRST205', 'PGRST200', '42P01'])
const sinTabla = (error) => Boolean(error && SIN_TABLA.has(error.code))

const CAMPOS =
  'id, titulo, descripcion, emoji, edad_min, edad_max, precio_bs, dia_practica, lugar, mapa_url, llevar, fecha_inicio, fecha_fin, cupos, whatsapp, publicado, orden, taller_lecciones(id, orden, titulo, texto, video_url, actividad)'

const conLecciones = (t) => ({
  ...t,
  lecciones: [...(t.taller_lecciones ?? [])].sort((a, b) => (a.orden ?? 0) - (b.orden ?? 0)),
})

/** Los talleres que ve la familia (RLS: sólo publicados), con sus lecciones. */
export async function fetchTalleres() {
  await authReady
  const { data, error } = await supabase
    .from('talleres')
    .select(CAMPOS)
    .order('orden', { ascending: true })
  if (sinTabla(error)) return []
  if (error) throw error
  return (data ?? []).map(conLecciones)
}

/** Las lecciones que esta cuenta ya marcó como hechas (ids). */
export async function fetchMiAvanceTalleres() {
  await authReady
  const { data, error } = await supabase.from('taller_avance').select('leccion_id')
  if (sinTabla(error)) return []
  if (error) throw error
  return (data ?? []).map((r) => r.leccion_id)
}

export async function marcarLeccion(leccionId, hecha) {
  await authReady
  const q = hecha
    ? supabase
        .from('taller_avance')
        .upsert({ leccion_id: leccionId }, { onConflict: 'user_id,leccion_id' })
    : supabase.from('taller_avance').delete().eq('leccion_id', leccionId)
  const { error } = await q
  if (error) throw error
}

// ── Admin (RLS: is_admin) ─────────────────────────────────────────────────────

/** Todos los talleres, publicados u ocultos, con cuántas veces se hizo cada lección. */
export async function fetchTalleresAdmin() {
  await authReady
  const { data, error } = await supabase
    .from('talleres')
    .select(CAMPOS)
    .order('orden', { ascending: true })
  if (sinTabla(error)) return { sinTabla: true, talleres: [] }
  if (error) throw error
  const { data: avance } = await supabase.from('taller_avance').select('leccion_id, user_id')
  const porLeccion = {}
  for (const r of avance ?? []) porLeccion[r.leccion_id] = (porLeccion[r.leccion_id] ?? 0) + 1
  return { sinTabla: false, talleres: (data ?? []).map(conLecciones), porLeccion }
}

const CAMPOS_TALLER = [
  'titulo',
  'descripcion',
  'emoji',
  'edad_min',
  'edad_max',
  'precio_bs',
  'dia_practica',
  'lugar',
  'mapa_url',
  'llevar',
  'fecha_inicio',
  'fecha_fin',
  'cupos',
  'whatsapp',
  'publicado',
  'orden',
]

/** Lo del formulario a la fila: vacío → null en números y fechas. */
export function filaTaller(f) {
  const fila = {}
  for (const k of CAMPOS_TALLER) {
    let v = f[k]
    if (['edad_min', 'edad_max', 'cupos', 'orden'].includes(k))
      v = v === '' || v == null ? null : Number(v)
    else if (k === 'precio_bs') v = Number(v) || 0
    else if (k === 'fecha_inicio' || k === 'fecha_fin') v = v || null
    else if (k === 'publicado') v = Boolean(v)
    else v = String(v ?? '').trim()
    fila[k] = v
  }
  if (fila.orden == null) fila.orden = 0
  if (!fila.emoji) fila.emoji = '🎨'
  return fila
}

export async function guardarTaller(id, form) {
  await authReady
  const fila = filaTaller(form)
  const q = id
    ? supabase.from('talleres').update(fila).eq('id', id).select('id').single()
    : supabase.from('talleres').insert(fila).select('id').single()
  const { data, error } = await q
  if (error) throw error
  return data.id
}

export async function borrarTaller(id) {
  await authReady
  const { error } = await supabase.from('talleres').delete().eq('id', id)
  if (error) throw error
}

export async function guardarLeccion(tallerId, id, l) {
  await authReady
  const fila = {
    taller_id: tallerId,
    orden: Number(l.orden) || 0,
    titulo: String(l.titulo ?? '').trim(),
    texto: String(l.texto ?? '').trim(),
    video_url: String(l.video_url ?? '').trim(),
    actividad: String(l.actividad ?? '').trim(),
  }
  const q = id
    ? supabase.from('taller_lecciones').update(fila).eq('id', id)
    : supabase.from('taller_lecciones').insert(fila)
  const { error } = await q
  if (error) throw error
}

export async function borrarLeccion(id) {
  await authReady
  const { error } = await supabase.from('taller_lecciones').delete().eq('id', id)
  if (error) throw error
}
