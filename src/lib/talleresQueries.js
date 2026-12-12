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

// Columnas que llegan con las migraciones del 12-12-2026 (clase virtual e
// inscripciones). Mientras no estén, se lee y guarda sin ellas para que la lista
// de talleres no desaparezca (orden de despliegue: frontend primero).
const NUEVAS = ['clase_url', 'minimo_inscritos']

const CAMPOS = `id, titulo, descripcion, emoji, edad_min, edad_max, precio_bs, dia_practica, lugar, mapa_url, ${NUEVAS.join(', ')}, llevar, fecha_inicio, fecha_fin, cupos, whatsapp, publicado, orden, taller_lecciones(id, orden, titulo, texto, video_url, actividad)`

const SIN_COLUMNA = new Set(['42703', 'PGRST204'])
const sinColumna = (error) => Boolean(error && SIN_COLUMNA.has(error.code))
const CAMPOS_SIN_CLASE = CAMPOS.replace(` ${NUEVAS.join(', ')},`, '')
// Una función de la base que todavía no existe.
const sinFuncion = (error) =>
  Boolean(error && (error.code === 'PGRST202' || error.code === '42883'))

async function leerTalleres() {
  const q = (campos) => supabase.from('talleres').select(campos).order('orden', { ascending: true })
  const r = await q(CAMPOS)
  return sinColumna(r.error) ? q(CAMPOS_SIN_CLASE) : r
}

const conLecciones = (t) => ({
  ...t,
  lecciones: [...(t.taller_lecciones ?? [])].sort((a, b) => (a.orden ?? 0) - (b.orden ?? 0)),
})

/** Los talleres que ve la familia (RLS: sólo publicados), con sus lecciones. */
export async function fetchTalleres() {
  await authReady
  const { data, error } = await leerTalleres()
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
  const { data, error } = await leerTalleres()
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
  'clase_url',
  'minimo_inscritos',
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
    if (k === 'minimo_inscritos') v = Math.max(0, Math.round(Number(v) || 0))
    else if (['edad_min', 'edad_max', 'cupos', 'orden'].includes(k))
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
  const enviar = (f) =>
    id
      ? supabase.from('talleres').update(f).eq('id', id).select('id').single()
      : supabase.from('talleres').insert(f).select('id').single()
  let { data, error } = await enviar(fila)
  if (sinColumna(error)) {
    // Sin la columna todavía: se guarda lo demás, pero un link escrito no se pierde en silencio.
    if (fila.clase_url || fila.minimo_inscritos)
      throw new Error(
        'Falta activar en la base de datos el link de la clase virtual y el mínimo de inscritos.',
      )
    const { clase_url: _sinLink, minimo_inscritos: _sinMinimo, ...resto } = fila
    ;({ data, error } = await enviar(resto))
  }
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

// ── Inscripciones (migración 2026-12-12-talleres-inscripciones) ───────────────
// `null` = la tabla todavía no existe: la app no ofrece inscribirse y deja el
// link de la clase a la vista, como antes.

/** Las inscripciones de esta cuenta: [{ taller_id, hijo_id }]. */
export async function fetchMisInscripciones() {
  await authReady
  const { data, error } = await supabase.from('taller_inscripciones').select('taller_id, hijo_id')
  if (sinTabla(error)) return null
  if (error) throw error
  return data ?? []
}

/** { [taller_id]: cuántos niños inscritos }. */
export async function fetchConteoInscritos() {
  await authReady
  const { data, error } = await supabase.rpc('taller_inscritos_conteo')
  if (sinFuncion(error) || sinTabla(error)) return {}
  if (error) throw error
  return Object.fromEntries((data ?? []).map((r) => [r.taller_id, r.inscritos]))
}

export async function inscribir(tallerId, hijoId, si = true) {
  await authReady
  const q = si
    ? supabase
        .from('taller_inscripciones')
        .upsert({ taller_id: tallerId, hijo_id: hijoId }, { onConflict: 'taller_id,hijo_id' })
    : supabase.from('taller_inscripciones').delete().match({ taller_id: tallerId, hijo_id: hijoId })
  const { error } = await q
  if (error) throw error
}

/** Admin: todos los inscritos con su curso y el WhatsApp del papá. */
export async function fetchInscritosAdmin() {
  await authReady
  const { data, error } = await supabase.rpc('taller_inscritos_admin')
  if (sinFuncion(error) || sinTabla(error)) return null
  if (error) throw error
  return data ?? []
}

// ── Votar el próximo taller ───────────────────────────────────────────────────

export async function fetchVotos() {
  await authReady
  const [mios, conteo] = await Promise.all([
    supabase.from('taller_votos').select('idea'),
    supabase.rpc('taller_votos_conteo'),
  ])
  if (sinTabla(mios.error) || sinFuncion(conteo.error)) return null
  if (mios.error) throw mios.error
  if (conteo.error) throw conteo.error
  return {
    mios: new Set((mios.data ?? []).map((r) => r.idea)),
    conteo: Object.fromEntries((conteo.data ?? []).map((r) => [r.idea, r.votos])),
  }
}

export async function votar(idea, si = true) {
  await authReady
  const q = si
    ? supabase.from('taller_votos').upsert({ idea }, { onConflict: 'user_id,idea' })
    : supabase.from('taller_votos').delete().eq('idea', idea)
  const { error } = await q
  if (error) throw error
}

// ── Muro de logros ────────────────────────────────────────────────────────────
const BUCKET_LOGROS = 'talleres-logros'

/** Los logros del taller (sólo los ven las familias inscritas), con su foto firmada. */
export async function fetchLogros(tallerId) {
  await authReady
  const { data, error } = await supabase
    .from('taller_logros')
    .select('id, hijo_id, user_id, texto, foto, creado')
    .eq('taller_id', tallerId)
    .order('creado', { ascending: false })
    .limit(60)
  if (sinTabla(error)) return null
  if (error) throw error
  const fotos = (data ?? []).map((l) => l.foto).filter(Boolean)
  const firmadas = fotos.length
    ? ((await supabase.storage.from(BUCKET_LOGROS).createSignedUrls(fotos, 60 * 30)).data ?? [])
    : []
  const url = Object.fromEntries(firmadas.map((f) => [f.path, f.signedUrl]))
  return (data ?? []).map((l) => ({ ...l, url: url[l.foto] ?? '' }))
}

/** Sube la foto (ya achicada) y deja el logro. */
export async function subirLogro(tallerId, hijoId, texto, archivo) {
  await authReady
  const { data: s } = await supabase.auth.getUser()
  const uid = s?.user?.id
  let foto = ''
  if (archivo) {
    foto = `${tallerId}/${uid}/${Date.now()}.jpg`
    const { error } = await supabase.storage
      .from(BUCKET_LOGROS)
      .upload(foto, archivo, { contentType: archivo.type || 'image/jpeg', upsert: false })
    if (error) throw error
  }
  const { error } = await supabase
    .from('taller_logros')
    .insert({ taller_id: tallerId, hijo_id: hijoId, texto: String(texto ?? '').trim(), foto })
  if (error) throw error
}

export async function borrarLogro(l) {
  await authReady
  if (l.foto) await supabase.storage.from(BUCKET_LOGROS).remove([l.foto])
  const { error } = await supabase.from('taller_logros').delete().eq('id', l.id)
  if (error) throw error
}

// ── Maestros que quieren dar talleres ─────────────────────────────────────────

export async function fetchMiPostulacion() {
  await authReady
  const { data, error } = await supabase.from('taller_talleristas').select('*').maybeSingle()
  if (sinTabla(error)) return null
  if (error) throw error
  return data ?? false
}

export async function guardarPostulacion(f) {
  await authReady
  const fila = {
    talleres: String(f.talleres ?? '').trim(),
    experiencia: String(f.experiencia ?? '').trim(),
    modalidad: f.modalidad || 'virtual',
    lugar: String(f.lugar ?? '').trim(),
    telefono: String(f.telefono ?? '').replace(/[^\d+]/g, ''),
  }
  // Se manda una sola vez: después sólo el admin cambia su estado.
  const { error } = await supabase.from('taller_talleristas').insert(fila)
  if (error) throw error
}

/** Admin: los maestros que se ofrecieron, con su nombre. */
export async function fetchPostulaciones() {
  await authReady
  const { data, error } = await supabase
    .from('taller_talleristas')
    .select('*, users(nombre_completo, email)')
    .order('creado', { ascending: false })
  if (sinTabla(error)) return null
  if (error) throw error
  return data ?? []
}

export async function estadoPostulacion(id, estado) {
  await authReady
  const { error } = await supabase.from('taller_talleristas').update({ estado }).eq('id', id)
  if (error) throw error
}
