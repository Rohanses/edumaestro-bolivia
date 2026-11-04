/**
 * Traer el historial sin volver a bajarlo entero cada vez (04-11-2026).
 *
 * POR QUÉ. «Mis PDC» pedía `select('*')` de TODOS los PDC del maestro en cada
 * visita, y el Cuaderno lo repetía cada vez que se volvía a su pestaña. Cada PDC
 * trae sus semanas, criterios y áreas completas, así que con 100 o más PDC la
 * pantalla esperaba varios megas antes de mostrar nada (lo notó el dueño en su
 * cuenta de administrador, en la computadora; 30 maestros tienen 5 PDC o más y
 * uno tiene 114).
 *
 * CÓMO. El equipo ya guarda el historial completo (lib/respaldoLocal.js). Así
 * que primero se pide un RESUMEN liviano (id y fechas) y sólo se baja completo
 * lo que es nuevo o cambió; lo demás sale del respaldo. Los que ya no están en
 * el resumen se borraron en otro equipo y salen de la lista.
 *
 * `updated_at` no se mueve al elegir el formato de descarga ni al guardar el
 * enlace del Word (ver la migración 2026-10-02-pdcs-updated-at.sql), por eso
 * esos dos campos también entran en la huella.
 */

export const COLUMNAS_RESUMEN = 'id, user_id, created_at, updated_at, formato_salida, docx_url'

/** Lo que identifica una versión de un PDC: si cambia, se vuelve a bajar. */
export const huella = (p) =>
  [
    p?.updated_at ?? '',
    p?.created_at ?? '',
    JSON.stringify(p?.formato_salida ?? null),
    p?.docx_url ?? '',
  ].join('|')

/** El PDC tal como vino del servidor, sin las marcas que le pone el respaldo. */
export const sinMarcas = (p) => {
  if (!p) return p
  const { _local: _l, _guardadoEn: _g, ...fila } = p
  return fila
}

/**
 * Compara el resumen del servidor con el respaldo del equipo.
 *
 * Devuelve `traer` (ids que hay que bajar completos), `lista` (el historial en
 * el orden del resumen, con `null` donde falta bajar) y `cambio` (si el
 * respaldo quedó desactualizado y hay que reescribirlo).
 */
export function planDeSincronizacion(resumen = [], respaldo = []) {
  const guardados = new Map(respaldo.filter((p) => p?.id).map((p) => [p.id, p]))
  const traer = []
  const lista = resumen.map((r) => {
    const g = guardados.get(r.id)
    if (g && huella(g) === huella(r)) return sinMarcas(g)
    traer.push(r.id)
    return null
  })
  const enResumen = new Set(resumen.map((r) => r.id))
  const borrados = [...guardados.keys()].some((id) => !enResumen.has(id))
  return { traer, lista, cambio: traer.length > 0 || borrados }
}

/** Parte una lista en tramos (la URL de `.in()` tiene un largo máximo). */
export const enTramos = (lista, tam = 40) => {
  const tramos = []
  for (let i = 0; i < lista.length; i += tam) tramos.push(lista.slice(i, i + tam))
  return tramos
}

/** Pone los PDC recién bajados en su lugar de la lista. */
export function completarLista(plan, frescos = []) {
  const porId = new Map(frescos.map((p) => [p.id, p]))
  let i = 0
  return plan.lista
    .map((p) => (p === null ? (porId.get(plan.traer[i++]) ?? null) : p))
    .filter(Boolean)
}
