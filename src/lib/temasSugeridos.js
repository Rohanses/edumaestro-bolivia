/**
 * Qué temas vienen marcados al abrir la pantalla de temas del plan.
 *
 * La regla, en una línea: si el maestro ya eligió, se respeta lo suyo; si no,
 * se le propone la secuencia del catálogo.
 *
 * La propuesta no es arbitraria: `fetchContenidos` devuelve los contenidos
 * ordenados por `semana_sugerida`, así que los primeros son los que el catálogo
 * define para las primeras semanas del trimestre. Tomar los primeros N equivale
 * a "el plan tal como está pensado", y el maestro cambia lo que no sea su caso.
 */
export const MAX_TEMAS = 4

/**
 * @param areas             pdc.areas — cada una { area, temas? }
 * @param contenidosPorArea { [nombreArea]: contenidos del catálogo }
 * @param max               tope de temas por área
 * @returns                 { [nombreArea]: [ids elegidos] }
 */
export function seleccionInicialTemas(areas = [], contenidosPorArea = {}, max = MAX_TEMAS) {
  const seleccion = {}
  for (const a of areas) {
    if (!a?.area) continue
    const contenidos = contenidosPorArea[a.area] ?? []
    const yaElegidos = (a.temas ?? []).map((t) => t?.id).filter(Boolean)
    seleccion[a.area] =
      yaElegidos.length > 0
        ? yaElegidos.slice(0, max)
        : contenidos.slice(0, max).map((c) => c.id)
  }
  return seleccion
}

/**
 * Áreas que quedarían SIN plan por decisión del maestro: tienen temas en el
 * catálogo pero él los desmarcó todos. Se avisan antes de armar el PDC; las
 * que no tienen catálogo no se avisan, porque ahí no hay nada que elegir.
 */
export function areasEnBlanco(areas = [], contenidosPorArea = {}, seleccion = {}) {
  return areas
    .map((a) => a?.area)
    .filter(
      (nombre) =>
        nombre &&
        (seleccion[nombre] ?? []).length === 0 &&
        (contenidosPorArea[nombre] ?? []).length > 0,
    )
}
