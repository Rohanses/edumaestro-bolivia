import { supabase } from './supabase.js'

// Categorías del buzón de sugerencias. La clave se guarda en la columna `tipo`.
export const TIPOS_SUGERENCIA = {
  sugerencia: 'Sugerencia o idea nueva',
  problema: 'Reportar un problema',
  contenido: 'Error en un contenido del catálogo',
  otro: 'Otro comentario',
}

/**
 * Envía una sugerencia/opinión al buzón. Funciona con o sin sesión iniciada:
 * si hay usuario, se guarda su id (la política RLS lo permite); el correo es
 * opcional para poder responder a quien no tiene cuenta.
 */
export async function enviarSugerencia({ tipo, mensaje, email }) {
  const texto = (mensaje ?? '').trim()
  if (texto.length < 10) {
    throw new Error('Cuéntanos un poco más (al menos 10 caracteres).')
  }
  const {
    data: { user },
  } = await supabase.auth.getUser()

  const { error } = await supabase.from('sugerencias').insert({
    user_id: user?.id ?? null,
    tipo: tipo in TIPOS_SUGERENCIA ? tipo : 'otro',
    mensaje: texto,
    email: (email ?? '').trim() || null,
  })
  if (error) throw new Error(error.message)
}

/**
 * Lista las sugerencias para el panel de administración (RLS: solo admin).
 * Devuelve las más recientes primero.
 */
export async function fetchSugerencias() {
  const { data, error } = await supabase
    .from('sugerencias')
    .select('id, tipo, mensaje, email, atendida, created_at, user_id')
    .order('created_at', { ascending: false })
    .limit(500)
  if (error) throw new Error(error.message)
  return data ?? []
}

/** Marca una sugerencia como atendida o pendiente (RLS: solo admin). */
export async function marcarSugerenciaAtendida(id, atendida) {
  const { error } = await supabase.from('sugerencias').update({ atendida }).eq('id', id)
  if (error) throw new Error(error.message)
}
