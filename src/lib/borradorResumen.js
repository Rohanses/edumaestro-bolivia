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
export const MAX_AREAS = 12
export const COLUMNAS_LISTA = [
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
