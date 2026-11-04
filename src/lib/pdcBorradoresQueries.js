import { supabase, authReady } from './supabase.js'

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

/**
 * Para listar no hace falta el PDC entero, sólo qué es: sus datos y el nombre
 * de sus áreas (04-11-2026). Antes se bajaba el `payload` completo de cada
 * borrador, también de las copias viejas que no se muestran, y eso hacía lenta
 * la entrada a «Mis PDC» y al Inicio. El PDC completo se pide al tocar «Seguir»
 * (`leerBorrador`).
 *
 * PostgREST no deja sacar un campo de cada elemento de un arreglo, así que se
 * piden las primeras MAX_AREAS áreas por posición.
 */
const MAX_AREAS = 12
const COLUMNAS_LISTA = [
  'id',
  'actualizado_en',
  'tipo:payload->>tipo',
  'datos:payload->datos',
  ...Array.from({ length: MAX_AREAS }, (_, i) => `a${i}:payload->pdc->areas->${i}->>area`),
].join(', ')

/** Rearma el `payload` mínimo que usan la lista y lib/borradoresVigentes.js. */
export function borradorDeLista(fila) {
  const areas = Array.from({ length: MAX_AREAS }, (_, i) => fila?.[`a${i}`])
    .filter(Boolean)
    .map((area) => ({ area }))
  const payload = { datos: fila?.datos ?? {}, pdc: { areas } }
  if (fila?.tipo) payload.tipo = fila.tipo
  return { id: fila?.id, actualizado_en: fila?.actualizado_en, payload, _resumen: true }
}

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
