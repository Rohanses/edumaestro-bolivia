import { supabase } from './supabase.js'
import { ponerOrientacionPreferida } from './formatoPreferido.js'

/**
 * Guarda en la cuenta el formato de hoja de todos los PDC (ver
 * formatoPreferido.js). Se aplica en el acto en este equipo, y en los demás
 * al leer el perfil.
 */
export async function guardarOrientacionPreferida(userId, valor) {
  ponerOrientacionPreferida(valor)
  if (!userId) return
  const { error } = await supabase.from('users').update({ formato_pdc: valor }).eq('id', userId)
  if (error) throw error
}
