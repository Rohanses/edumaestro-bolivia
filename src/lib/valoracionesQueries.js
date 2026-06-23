import { supabase } from './supabase.js'

/**
 * Trae el voto del usuario actual para una secuencia. Si nunca votó, retorna null.
 */
export async function fetchMiVoto(secuenciaId) {
  const {
    data: { user },
  } = await supabase.auth.getUser()
  if (!user) return null
  const { data, error } = await supabase
    .from('valoraciones_secuencias')
    .select('estrellas, comentario, updated_at')
    .eq('secuencia_id', secuenciaId)
    .eq('user_id', user.id)
    .maybeSingle()
  if (error) {
    console.error(error)
    return null
  }
  return data
}

/**
 * Vota o actualiza el voto del usuario actual.
 * El trigger recalcula automáticamente estrellas_promedio y total_votos.
 */
export async function votarSecuencia(secuenciaId, estrellas, comentario = '') {
  const {
    data: { user },
  } = await supabase.auth.getUser()
  if (!user) throw new Error('Necesitas iniciar sesión para valorar.')
  const { error } = await supabase.from('valoraciones_secuencias').upsert({
    user_id: user.id,
    secuencia_id: secuenciaId,
    estrellas,
    comentario,
    updated_at: new Date().toISOString(),
  })
  if (error) throw new Error(error.message)
}

/**
 * Quita el voto del usuario actual.
 */
export async function quitarVoto(secuenciaId) {
  const {
    data: { user },
  } = await supabase.auth.getUser()
  if (!user) return
  await supabase
    .from('valoraciones_secuencias')
    .delete()
    .eq('secuencia_id', secuenciaId)
    .eq('user_id', user.id)
}

/**
 * Reporta una secuencia con un motivo. El trigger oculta automáticamente
 * la secuencia si recibe 3+ reportes.
 */
export async function reportarSecuencia(secuenciaId, motivo, detalle = '') {
  const {
    data: { user },
  } = await supabase.auth.getUser()
  if (!user) throw new Error('Necesitas iniciar sesión para reportar.')
  const { error } = await supabase.from('reportes_secuencias').insert({
    user_id: user.id,
    secuencia_id: secuenciaId,
    motivo,
    detalle,
  })
  if (error) {
    if (/duplicate/i.test(error.message)) {
      throw new Error('Ya reportaste esta secuencia.')
    }
    throw new Error(error.message)
  }
}

export const MOTIVOS_REPORTE = {
  inapropiado: 'Contenido inapropiado para menores',
  copia: 'Copia de otro material sin atribución',
  error_grave: 'Error pedagógico o factual grave',
  spam: 'Spam o publicidad',
  otro: 'Otro motivo',
}
