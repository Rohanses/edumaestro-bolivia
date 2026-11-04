import { supabase, authReady } from './supabase.js'
import { COLUMNAS_LISTA, borradorDeLista } from './borradorResumen.js'

/**
 * Los PDC a medias, guardados en la cuenta del maestro y sin cobrar.
 *
 * POR QUÉ. Guardar dejó de cobrar: de 425 maestros que guardaban, sólo 187 se
 * llevaban el Word, así que el crédito se cobraba antes de que tuvieran nada en
 * la mano. Ahora el borrador vive aquí (gratis, en su cuenta, visible desde
 * cualquier equipo) y el cobro ocurre al descargar, cuando el PDC entra en
 * `pdcs` y el trigger `limitar_pdc_free` hace su trabajo de siempre.
 *
 * Mejor esfuerzo: si falla la red, el editor sigue con su borrador local.
 */

/** Los borradores del maestro, del más reciente al más viejo (sólo lo que se lista). */
export async function listarBorradores() {
  await authReady
  const { data, error } = await supabase
    .from('pdc_borradores')
    .select(COLUMNAS_LISTA)
    .order('actualizado_en', { ascending: false })
  if (error) throw new Error('No se pudieron leer tus PDC sin terminar.')
  return (data ?? []).map(borradorDeLista)
}

/** Un borrador completo, para seguir editándolo. */
export async function leerBorrador(id) {
  await authReady
  const { data, error } = await supabase
    .from('pdc_borradores')
    .select('id, payload, actualizado_en')
    .eq('id', id)
    .single()
  if (error || !data) throw new Error('No se pudo abrir tu PDC sin terminar.')
  return data
}

/** Crea o actualiza un borrador. Devuelve su id (el mismo en las siguientes). */
export async function guardarBorrador({ id, userId, payload }) {
  await authReady
  const fila = { user_id: userId, payload, ...(id ? { id } : {}) }
  const { data, error } = await supabase
    .from('pdc_borradores')
    .upsert(fila, { onConflict: 'id' })
    .select('id')
    .single()
  if (error) throw new Error('No se pudo guardar tu PDC en la cuenta.')
  return data.id
}

/** Borra un borrador: al descargarlo (ya está en el historial) o al descartarlo. */
export async function borrarBorrador(id) {
  if (!id) return
  await authReady
  const { error } = await supabase.from('pdc_borradores').delete().eq('id', id)
  if (error) throw new Error('No se pudo borrar el PDC sin terminar.')
}
