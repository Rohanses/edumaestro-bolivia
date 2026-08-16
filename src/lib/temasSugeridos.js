/**
 * Qué temas trae marcados cada materia en el panel del paso 2.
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
 * Los temas que se muestran para un área.
 *
 * Devuelve además si son propuesta nuestra o elección del maestro: la etiqueta
 * cambia ("4 temas" vs "4 temas sugeridos") y así el maestro sabe si lo que ve
 * ya es suyo o todavía es una sugerencia que puede cambiar.
 *
 * @param area       pdc.areas[i] — { area, temas? }
 * @param contenidos contenidos del catálogo para esa área
 */
export function temasDeArea(area, contenidos = [], max = MAX_TEMAS) {
  const propios = (area?.temas ?? []).filter((t) => t?.id)
  if (propios.length > 0) return { temas: propios.slice(0, max), sugeridos: false }
  return { temas: contenidos.slice(0, max), sugeridos: true }
}

/**
 * Marca/desmarca un tema respetando el tope, el mínimo y el orden del catálogo.
 *
 * El orden importa: `autoCompletarPorTemas` reparte los temas por las semanas
 * en el orden en que llegan, y el catálogo viene ordenado por `semana_sugerida`.
 * Si un tema elegido no está en el catálogo (PDC clonado, catálogo cambiado) se
 * conserva al final en vez de perderlo.
 *
 * No deja quitar el último tema: un área con la lista vacía volvería a mostrar
 * la sugerencia del catálogo (no distinguimos "no eligió" de "desmarcó todo"),
 * así que el maestro vería reaparecer lo que acaba de quitar. Además un plan
 * sin ningún tema no se puede armar.
 */
export function alternarTema(seleccion = [], contenido, catalogo = [], max = MAX_TEMAS) {
  if (!contenido?.id) return seleccion
  const ya = seleccion.some((t) => t?.id === contenido.id)
  if (ya && seleccion.length <= 1) return seleccion
  if (!ya && seleccion.length >= max) return seleccion
  const ids = new Set(seleccion.map((t) => t?.id))
  if (ya) ids.delete(contenido.id)
  else ids.add(contenido.id)
  const idsCatalogo = new Set(catalogo.map((c) => c.id))
  const enCatalogo = catalogo.filter((c) => ids.has(c.id))
  const fuera = seleccion.filter((t) => ids.has(t?.id) && !idsCatalogo.has(t?.id))
  return [...enCatalogo, ...fuera]
}

/**
 * Lo que se le manda a «armar el PDC»: por cada área, los temas del maestro o,
 * si no eligió, los que propone el catálogo. Es exactamente lo que ve en
 * pantalla, así que el plan no puede salir de algo que no vio.
 */
export function mapaTemasDelPlan(areas = [], contenidosPorArea = {}, max = MAX_TEMAS) {
  const mapa = {}
  for (const a of areas) {
    if (!a?.area) continue
    mapa[a.area] = temasDeArea(a, contenidosPorArea[a.area] ?? [], max).temas
  }
  return mapa
}

/**
 * Áreas que quedarán en blanco al armar el PDC: ni el maestro eligió temas ni
 * el catálogo tiene qué proponerles. Se avisan antes de generar para que sepa
 * cuáles tendrá que llenar a mano.
 */
export function areasSinTemas(areas = [], contenidosPorArea = {}) {
  return areas
    .filter((a) => a?.area && temasDeArea(a, contenidosPorArea[a.area] ?? []).temas.length === 0)
    .map((a) => a.area)
}
