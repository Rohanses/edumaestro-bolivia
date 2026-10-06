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
 *
 * Cuál sea "los primeros" depende del PDC: un trimestre son unas 12 semanas y
 * cada PDC cubre 4, así que en un trimestre entran tres. Antes los tres tomaban
 * los mismos cuatro contenidos y el maestro entregaba tres veces el mismo plan;
 * ahora el PDC 2 sigue donde terminó el 1, y el 3 donde terminó el 2.
 */
import { dondeSeTrabajo } from './temasTrabajados.js'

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
/**
 * Sólo los contenidos que pueden armar su semana solos.
 *
 * Los enunciados oficiales de los Planes y Programas se cargaron para que el
 * maestro encuentre los contenidos con el nombre de la norma, pero llegaron SIN
 * secuencia didáctica. Como ordenan alfabéticamente antes que los curados, se
 * colaban en la propuesta por defecto y el PDC salía con semanas en blanco:
 * de 397 contextos sólo 23 generaban un plan completo.
 *
 * Siguen estando en la lista para elegirlos a mano —ese era su objetivo— pero
 * no se proponen solos. Si en un contexto NINGUNO tuviera secuencia, se propone
 * lo que haya: mejor un plan que el maestro completa que ninguna propuesta.
 *
 * `!== false` y no `=== true` a propósito: un contenido sin el dato (caché
 * viejo, PDC clonado, tests) cuenta como utilizable en vez de desaparecer.
 */
const armables = (contenidos = []) => {
  // El MÓDULO de BTH y CEA no se propone: es el contenedor de los temas que
  // vienen justo detrás (ver `contenidosModulares.js`). Proponerlo gastaría uno
  // de los cuatro huecos en algo que el maestro no planifica por semana.
  const sinContenedores = contenidos.filter((c) => !c?.esModulo)
  const lista = sinContenedores.length > 0 ? sinContenedores : contenidos
  const conPlan = lista.filter((c) => c?.tiene_secuencia !== false)
  return conPlan.length > 0 ? conPlan : lista
}

/**
 * Áreas de UN TEMA POR PDC. En Primaria, Artes, Música, Técnica y Valores
 * tienen 2 h/sem y el catálogo trae 3 temas por trimestre (06-10-2026: los 6
 * grados de las 4 áreas, sin excepción), cada uno con secuencias de 4 períodos
 * = dos semanas. Un trimestre son 3 PDC: un tema por PDC, con su secuencia
 * inicial (semanas 1 y 2) y la de continuación (3 y 4), que `construirSemanas`
 * desarrolla en espiral. Antes el PDC 1 se llevaba los tres temas y los PDC 2 y
 * 3 salían vacíos.
 *
 * Un área entra a la lista recién cuando TODOS sus grados tienen la
 * continuación: si no, el tema estiraría una sola secuencia por cuatro semanas.
 */
export const AREAS_DOS_SEMANAS = {
  Primaria: [
    'Artes Plásticas y Visuales',
    'Educación Musical',
    'Técnica Tecnológica',
    'Valores, Espiritualidades y Religiones',
  ],
}

export const esDeDosSemanas = (area, nivel) => (AREAS_DOS_SEMANAS[nivel] ?? []).includes(area)

/** Cuántos temas se SUGIEREN en un área: el tope del PDC, o 1 si va de a dos semanas por secuencia. */
export function topeSugerido(area, nivel, max = MAX_TEMAS) {
  return esDeDosSemanas(area, nivel) ? Math.min(max, 1) : max
}

export function ventanaDelPdc(contenidos = [], numPdc = 1, max = MAX_TEMAS, usados = null) {
  const n = Math.max(Number(numPdc) || 1, 1)
  const inicio = (n - 1) * max
  const lista = armables(contenidos ?? [])
  if (!usados?.size) return lista.slice(inicio, inicio + max)
  // Los temas ya trabajados en otro PDC no se proponen: desde donde empieza la
  // ventana de este PDC se toman los siguientes que no se hayan trabajado. Si el
  // PDC 1 usó otros temas que los sugeridos, el PDC 2 no los repite.
  return lista
    .slice(inicio)
    .filter((c) => !dondeSeTrabajo(c, usados))
    .slice(0, max)
}

export function temasDeArea(area, contenidos = [], max = MAX_TEMAS, numPdc = 1, usados = null) {
  const propios = (area?.temas ?? []).filter((t) => t?.id)
  // Lo elegido a mano manda y no se recorta con la cantidad SUGERIDA (`max`):
  // ésa sólo decide cuántos se proponen (05-10-2026).
  if (propios.length > 0) return { temas: propios.slice(0, MAX_TEMAS), sugeridos: false }
  // `temasElegidos` distingue «todavía no eligió» de «eligió que ninguno».
  // Sin esa marca, vaciar la lista devolvía la sugerencia del catálogo y el
  // maestro veía reaparecer lo que acababa de quitar; por eso antes no se
  // dejaba quitar el último tema, y de ahí venía el desmarcar uno a uno.
  // Los PDC guardados antes de esta marca no la traen: lista vacía sin marca
  // sigue significando «no eligió», así que se les propone como siempre.
  if (area?.temasElegidos) return { temas: [], sugeridos: false }
  const tope = topeSugerido(area?.area, contenidos?.[0]?.nivel, max)
  return { temas: ventanaDelPdc(contenidos, numPdc, tope, usados), sugeridos: true }
}

/**
 * Marca/desmarca un tema respetando el tope, el mínimo y el orden del catálogo.
 *
 * El orden importa: `autoCompletarPorTemas` reparte los temas por las semanas
 * en el orden en que llegan, y el catálogo viene ordenado por `semana_sugerida`.
 * Si un tema elegido no está en el catálogo (PDC clonado, catálogo cambiado) se
 * conserva al final en vez de perderlo.
 *
 * Se puede quitar hasta el último tema: quien lo guarda marca además
 * `temasElegidos`, así que la lista vacía ya no se confunde con "no eligió" y
 * la sugerencia no reaparece sola (ver `temasDeArea`). Un área sin temas no
 * genera plan, y `areasSinTemas` lo avisa antes de armar el PDC.
 */
export function alternarTema(seleccion = [], contenido, catalogo = [], max = MAX_TEMAS) {
  if (!contenido?.id) return seleccion
  const ya = seleccion.some((t) => t?.id === contenido.id)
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
export function mapaTemasDelPlan(
  areas = [],
  contenidosPorArea = {},
  max = MAX_TEMAS,
  numPdc = 1,
  usadosPorArea = {},
) {
  const mapa = {}
  for (const a of areas) {
    if (!a?.area) continue
    mapa[a.area] = temasDeArea(
      a,
      contenidosPorArea[a.area] ?? [],
      max,
      numPdc,
      usadosPorArea[a.area],
    ).temas
  }
  return mapa
}

/**
 * Áreas que quedarán en blanco al armar el PDC: ni el maestro eligió temas ni
 * el catálogo tiene qué proponerles. Se avisan antes de generar para que sepa
 * cuáles tendrá que llenar a mano.
 *
 * También salta cuando el catálogo se queda corto para el PDC pedido: si un
 * campo tiene 10 contenidos, el PDC 3 alcanza sólo para dos semanas y el 4 para
 * ninguna. Eso es cierto y hay que decirlo, no rellenarlo repitiendo lo del
 * PDC anterior.
 */
export function areasSinTemas(
  areas = [],
  contenidosPorArea = {},
  numPdc = 1,
  usadosPorArea = {},
  max = MAX_TEMAS,
) {
  return areas
    .filter(
      (a) =>
        a?.area &&
        temasDeArea(a, contenidosPorArea[a.area] ?? [], max, numPdc, usadosPorArea[a.area]).temas
          .length === 0,
    )
    .map((a) => a.area)
}
