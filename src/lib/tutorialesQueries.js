import { supabase, authReady } from './supabase.js'
import { extraerYoutubeId } from './youtube.js'

/**
 * Tutoriales en video. Se guarda sólo el ID de YouTube y se reproduce embebido
 * (no se suben archivos: es gratis y no consume Storage). Lectura para todo
 * autenticado; el CRUD exige is_admin() vía RLS
 * (ver supabase/migrations/2026-08-10-tutoriales.sql).
 *
 * Los helpers PUROS (secciones, extraer el id, URLs) viven en `./youtube.js` para
 * poder testearlos sin cargar el cliente de Supabase; se re-exportan aquí para no
 * cambiar los imports existentes.
 */
export {
  SECCIONES_TUTORIAL,
  etiquetaSeccion,
  extraerYoutubeId,
  urlEmbed,
  urlMiniatura,
} from './youtube.js'

/** Tutoriales publicados, ordenados por sección y orden. */
export async function fetchTutoriales() {
  await authReady
  const { data, error } = await supabase
    .from('tutoriales')
    .select('id, titulo, descripcion, youtube_id, seccion, orden, publicado, created_at')
    .eq('publicado', true)
    .order('seccion', { ascending: true })
    .order('orden', { ascending: true })
    .limit(200)
  if (error) throw error
  return data ?? []
}

/** Todos los tutoriales, incluidos los no publicados (admin). */
export async function fetchTutorialesAdmin() {
  await authReady
  const { data, error } = await supabase
    .from('tutoriales')
    .select('id, titulo, descripcion, youtube_id, seccion, orden, publicado, created_at')
    .order('seccion', { ascending: true })
    .order('orden', { ascending: true })
    .limit(300)
  if (error) throw error
  return data ?? []
}

const normalizar = ({ titulo, descripcion, video, seccion, orden, publicado }) => {
  const nombre = String(titulo ?? '').trim()
  if (!nombre) throw new Error('Escribe el título del tutorial.')
  const youtube_id = extraerYoutubeId(video)
  if (!youtube_id)
    throw new Error('El enlace de YouTube no es válido. Pega la URL del video o su ID.')
  return {
    titulo: nombre,
    descripcion: String(descripcion ?? '').trim(),
    youtube_id,
    seccion: String(seccion ?? 'general').trim() || 'general',
    orden: Number.isFinite(Number(orden)) ? Number(orden) : 100,
    publicado: publicado === undefined ? true : !!publicado,
  }
}

/** Crea un tutorial (sólo admin). */
export async function crearTutorial(datos) {
  const { error } = await supabase.from('tutoriales').insert(normalizar(datos))
  if (error) throw error
}

/** Edita un tutorial (sólo admin). */
export async function actualizarTutorial(id, datos) {
  const { error } = await supabase.from('tutoriales').update(normalizar(datos)).eq('id', id)
  if (error) throw error
}

/** Publica o despublica sin abrir el formulario completo. */
export async function alternarPublicado(id, publicado) {
  const { error } = await supabase.from('tutoriales').update({ publicado }).eq('id', id)
  if (error) throw error
}

/** Elimina un tutorial (sólo admin). */
export async function eliminarTutorial(id) {
  const { error } = await supabase.from('tutoriales').delete().eq('id', id)
  if (error) throw error
}
