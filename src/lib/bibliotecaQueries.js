import { supabase, authReady } from './supabase.js'
import { EXTENSIONES_PERMITIDAS, TAMANO_MAXIMO_BYTES } from '../constants/biblioteca.js'

/**
 * Biblioteca del maestro: lectura para docentes y CRUD para el admin.
 * RLS manda: el docente sólo ve documentos aprobados; las escrituras
 * requieren is_admin() (ver supabase/migrations/2026-07-03-biblioteca-documentos.sql).
 */

const BUCKET = 'biblioteca'

/** Documentos aprobados, filtrables por categoría y texto. */
export async function fetchDocumentos({ categoria = '', buscar = '' } = {}) {
  await authReady
  let q = supabase
    .from('biblioteca_documentos')
    .select('id, titulo, descripcion, categoria, archivo_path, archivo_nombre, tipo, tamano_bytes, descargas, created_at')
    .eq('estado', 'aprobado')
    .order('created_at', { ascending: false })
    .limit(300)
  if (categoria) q = q.eq('categoria', categoria)
  const f = buscar.trim()
  if (f) q = q.or(`titulo.ilike.%${f}%,descripcion.ilike.%${f}%`)
  const { data, error } = await q
  if (error) throw error
  return data ?? []
}

/** URL pública del archivo (el bucket es público; el gate es la app). */
export function urlDocumento(path) {
  return supabase.storage.from(BUCKET).getPublicUrl(path).data.publicUrl
}

/** Suma 1 al contador de descargas (RPC SECURITY DEFINER; mejor esfuerzo). */
export function registrarDescarga(id) {
  supabase.rpc('biblioteca_registrar_descarga', { p_doc_id: id }).then(() => {}, () => {})
}

// ── Admin ──────────────────────────────────────────────────────────────

/** Todos los documentos (el admin también ve pendientes/rechazados). */
export async function fetchDocumentosAdmin() {
  await authReady
  const { data, error } = await supabase
    .from('biblioteca_documentos')
    .select('id, titulo, descripcion, categoria, archivo_path, archivo_nombre, tipo, tamano_bytes, estado, descargas, created_at')
    .order('created_at', { ascending: false })
    .limit(500)
  if (error) throw error
  return data ?? []
}

/** Valida el archivo contra las reglas de la Biblioteca. Devuelve la extensión. */
export function validarArchivo(file) {
  const ext = (file.name.split('.').pop() || '').toLowerCase()
  if (!EXTENSIONES_PERMITIDAS.includes(ext))
    throw new Error(`Tipo no permitido (.${ext}). Usa: ${EXTENSIONES_PERMITIDAS.join(', ')}.`)
  if (file.size > TAMANO_MAXIMO_BYTES)
    throw new Error('El archivo supera el máximo de 10 MB.')
  return ext
}

/** Sube el archivo al bucket y crea el documento aprobado (sólo admin). */
export async function subirDocumento({ file, titulo, descripcion, categoria }) {
  const ext = validarArchivo(file)
  const slug = titulo
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 60)
  const path = `${categoria}/${Date.now()}-${slug || 'documento'}.${ext}`

  const { error: upErr } = await supabase.storage
    .from(BUCKET)
    .upload(path, file, { upsert: false, contentType: file.type || undefined })
  if (upErr) throw upErr

  const {
    data: { user },
  } = await supabase.auth.getUser()

  const { error: insErr } = await supabase.from('biblioteca_documentos').insert({
    titulo,
    descripcion: descripcion || '',
    categoria,
    archivo_path: path,
    archivo_nombre: file.name,
    tipo: ext,
    tamano_bytes: file.size,
    estado: 'aprobado',
    subido_por: user?.id ?? null,
  })
  if (insErr) {
    // No dejar el archivo huérfano si falló el insert.
    await supabase.storage.from(BUCKET).remove([path])
    throw insErr
  }
}

/** Edita metadatos (título, descripción, categoría). El archivo no cambia. */
export async function actualizarDocumento(id, { titulo, descripcion, categoria }) {
  const { error } = await supabase
    .from('biblioteca_documentos')
    .update({ titulo, descripcion, categoria })
    .eq('id', id)
  if (error) throw error
}

/** Borra el documento y su archivo del bucket. */
export async function eliminarDocumento(doc) {
  const { error } = await supabase.from('biblioteca_documentos').delete().eq('id', doc.id)
  if (error) throw error
  await supabase.storage.from(BUCKET).remove([doc.archivo_path])
}
