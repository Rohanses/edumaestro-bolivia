import { supabase, authReady } from './supabase.js'

/**
 * El cuaderno guardado en la cuenta del maestro (tabla `cuaderno_respaldos`,
 * una fila por maestro, protegida por RLS). Sólo se usa si él lo enciende.
 */

/** Lee el respaldo. `null` si no hay ninguno o si la consulta falla sin red. */
export async function leerRespaldoCuaderno() {
  await authReady
  const { data, error } = await supabase
    .from('cuaderno_respaldos')
    .select('payload, actualizado_en')
    .maybeSingle()
  if (error) throw new Error('No se pudo leer tu cuaderno guardado.')
  return data ?? null
}

/** Guarda (o reemplaza) el respaldo del maestro que tiene la sesión abierta. */
export async function guardarRespaldoCuaderno(userId, payload) {
  await authReady
  const { error } = await supabase
    .from('cuaderno_respaldos')
    .upsert({ user_id: userId, payload }, { onConflict: 'user_id' })
  if (error) {
    throw new Error(
      /demasiado_grande/.test(error.message)
        ? 'Tu cuaderno es demasiado grande para guardarlo en la cuenta.'
        : 'No se pudo guardar tu cuaderno en la cuenta.',
    )
  }
}

/** Borra el respaldo (al apagar el interruptor o al borrar los datos). */
export async function borrarRespaldoCuaderno(userId) {
  await authReady
  const { error } = await supabase.from('cuaderno_respaldos').delete().eq('user_id', userId)
  if (error) throw new Error('No se pudo borrar tu cuaderno de la cuenta.')
}
