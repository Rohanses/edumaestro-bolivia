import { supabase, authReady } from './supabase.js'

/**
 * Perfil del maestro: foto (avatar) y «Mis documentos» (casillero PRIVADO).
 *
 * Privacidad: el bucket 'mis-documentos' NO es público. Cada archivo vive en
 * `<user_id>/…` y las políticas de Storage sólo dejan al dueño leer/escribir;
 * la descarga usa URL firmada temporal (ver migración
 * supabase/migrations/2026-08-10-perfil-avatar-documentos.sql).
 */

const BUCKET_AVATAR = 'avatares'
const BUCKET_DOCS = 'mis-documentos'

// ── Reglas de archivos ────────────────────────────────────────────────
export const AVATAR_EXTENSIONES = ['jpg', 'jpeg', 'png', 'webp']
export const AVATAR_MAXIMO_BYTES = 2 * 1024 * 1024 // 2 MB: es una foto de perfil

export const DOC_EXTENSIONES = ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'jpg', 'jpeg', 'png']
export const DOC_MAXIMO_BYTES = 20 * 1024 * 1024 // 20 MB

const extensionDe = (file) => (file.name.split('.').pop() || '').toLowerCase()

const slug = (texto) =>
  String(texto ?? '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 60)

async function usuarioActual() {
  await authReady
  const {
    data: { user },
  } = await supabase.auth.getUser()
  if (!user) throw new Error('Necesitas iniciar sesión.')
  return user
}

// ── Foto de perfil ────────────────────────────────────────────────────

/**
 * Sube (o reemplaza) la foto de perfil y guarda su URL en users.avatar_url.
 * Devuelve la URL pública ya con antichaché para que la UI la refresque.
 */
export async function subirAvatar(file) {
  const ext = extensionDe(file)
  if (!AVATAR_EXTENSIONES.includes(ext))
    throw new Error(`Formato no permitido (.${ext}). Usa: ${AVATAR_EXTENSIONES.join(', ')}.`)
  if (file.size > AVATAR_MAXIMO_BYTES) throw new Error('La imagen supera el máximo de 2 MB.')

  const user = await usuarioActual()
  // Ruta fija por usuario: al reemplazar (upsert) no se acumulan archivos.
  const path = `${user.id}/avatar.${ext}`

  const { error: upErr } = await supabase.storage
    .from(BUCKET_AVATAR)
    .upload(path, file, { upsert: true, contentType: file.type || undefined })
  if (upErr) throw upErr

  const publicUrl = supabase.storage.from(BUCKET_AVATAR).getPublicUrl(path).data.publicUrl
  const url = `${publicUrl}?v=${Date.now()}` // evita la caché del navegador

  const { error } = await supabase.from('users').update({ avatar_url: url }).eq('id', user.id)
  if (error) throw error
  return url
}

/** Quita la foto de perfil (borra el archivo y limpia la columna). */
export async function quitarAvatar() {
  const user = await usuarioActual()
  const rutas = AVATAR_EXTENSIONES.map((e) => `${user.id}/avatar.${e}`)
  await supabase.storage.from(BUCKET_AVATAR).remove(rutas)
  const { error } = await supabase.from('users').update({ avatar_url: null }).eq('id', user.id)
  if (error) throw error
}

// ── Mis documentos (privados) ─────────────────────────────────────────

/** Documentos del docente autenticado (los de otros son invisibles por RLS). */
export async function fetchMisDocumentos() {
  await authReady
  const { data, error } = await supabase
    .from('mis_documentos')
    .select('id, titulo, descripcion, archivo_path, archivo_nombre, tipo, tamano_bytes, created_at')
    .order('created_at', { ascending: false })
    .limit(200)
  if (error) throw error
  return data ?? []
}

/** Valida el archivo contra las reglas del casillero. Devuelve la extensión. */
export function validarDocumento(file) {
  const ext = extensionDe(file)
  if (!DOC_EXTENSIONES.includes(ext))
    throw new Error(`Tipo no permitido (.${ext}). Usa: ${DOC_EXTENSIONES.join(', ')}.`)
  if (file.size > DOC_MAXIMO_BYTES) throw new Error('El archivo supera el máximo de 20 MB.')
  return ext
}

/** Sube un documento personal al casillero privado del docente. */
export async function subirMiDocumento({ file, titulo, descripcion }) {
  const ext = validarDocumento(file)
  const user = await usuarioActual()
  const path = `${user.id}/${Date.now()}-${slug(titulo) || 'documento'}.${ext}`

  const { error: upErr } = await supabase.storage
    .from(BUCKET_DOCS)
    .upload(path, file, { upsert: false, contentType: file.type || undefined })
  if (upErr) throw upErr

  const { error: insErr } = await supabase.from('mis_documentos').insert({
    user_id: user.id,
    titulo: titulo?.trim() || file.name,
    descripcion: descripcion || '',
    archivo_path: path,
    archivo_nombre: file.name,
    tipo: ext,
    tamano_bytes: file.size,
  })
  if (insErr) {
    await supabase.storage.from(BUCKET_DOCS).remove([path]) // no dejar huérfanos
    throw insErr
  }
}

/**
 * URL firmada temporal para abrir/descargar un documento propio. El bucket es
 * privado: sin firma el archivo no es accesible ni conociendo la ruta.
 */
export async function urlFirmadaDocumento(path, segundos = 60) {
  const { data, error } = await supabase.storage.from(BUCKET_DOCS).createSignedUrl(path, segundos)
  if (error) throw error
  return data.signedUrl
}

/** Borra un documento propio (fila + archivo). */
export async function eliminarMiDocumento(doc) {
  const { error } = await supabase.from('mis_documentos').delete().eq('id', doc.id)
  if (error) throw error
  await supabase.storage.from(BUCKET_DOCS).remove([doc.archivo_path])
}
