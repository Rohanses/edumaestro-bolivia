import { supabase, authReady } from './supabase.js'
import { ocultarCisDelPaquete } from './ciRespaldo.js'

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

/**
 * Sólo CUÁNDO se guardó por última vez lo de la cuenta (sin bajar el cuaderno):
 * antes de subir, para saber si otro equipo subió algo que aquí no está.
 * `null` si no hay respaldo.
 */
export async function leerFechaRespaldoCuaderno() {
  await authReady
  const { data, error } = await supabase
    .from('cuaderno_respaldos')
    .select('actualizado_en')
    .maybeSingle()
  if (error) throw new Error('No se pudo leer tu cuaderno guardado.')
  return data?.actualizado_en ?? null
}

/**
 * Guarda (o reemplaza) el respaldo del maestro que tiene la sesión abierta.
 * Devuelve la hora del SERVIDOR en que quedó guardado: con la hora del equipo
 * no se podía comparar con lo de la cuenta (relojes distintos).
 */
export async function guardarRespaldoCuaderno(userId, payload) {
  await authReady
  // El C.I. sube recortado a los últimos 4, venga de donde venga (ciRespaldo.js).
  const { data, error } = await supabase
    .from('cuaderno_respaldos')
    .upsert({ user_id: userId, payload: ocultarCisDelPaquete(payload) }, { onConflict: 'user_id' })
    .select('actualizado_en')
    .maybeSingle()
  if (error) {
    throw new Error(
      /demasiado_grande/.test(error.message)
        ? 'Tu cuaderno es demasiado grande para guardarlo en la cuenta.'
        : 'No se pudo guardar tu cuaderno en la cuenta.',
    )
  }
  return data?.actualizado_en ?? new Date().toISOString()
}

/** Borra el respaldo (al apagar el interruptor o al borrar los datos). */
export async function borrarRespaldoCuaderno(userId) {
  await authReady
  const { error } = await supabase.from('cuaderno_respaldos').delete().eq('user_id', userId)
  if (error) throw new Error('No se pudo borrar tu cuaderno de la cuenta.')
}
