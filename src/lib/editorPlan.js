/**
 * Decisiones del editor de PDC que no dependen de la pantalla.
 *
 * Viven aquí para poder probarlas sin montar el editor: son justo las que, si
 * fallan, o pisan el trabajo del maestro o le esconden algo que tiene que ver.
 */

/** ¿Esta materia ya tiene su plan armado? */
export const tienePlan = (area) => !!area?.semanas?.some((s) => s?.secuencia)

/**
 * ¿Se le pregunta al maestro con qué temas armar el plan?
 *
 * POR QUÉ SE PREGUNTA. Primero el plan se armaba solo con los temas sugeridos
 * al entrar, y eso atrasaba al maestro que ya traía sus temas pensados: tenía
 * que esperar ese armado y rehacerlo. Ahora elige: sus temas o los sugeridos.
 *
 * CUÁNDO NO. Si alguna materia ya tiene plan (un borrador restaurado o una
 * vuelta desde «Datos básicos») o si ya eligió temas en alguna: entonces lo que
 * toca es el botón de armar, no volver a preguntar.
 */
export function debePreguntarTemas(areas = []) {
  return areas.length > 0 && !areas.some(tienePlan) && !areas.some((a) => a?.temasElegidos)
}

/**
 * Las materias en las que al maestro le falta algo que tiene que ver.
 *
 * El objetivo de aprendizaje es obligatorio para descargar; las semanas sin
 * plan salen en blanco en el documento. Si alguna materia está así, la sección
 * del plan se abre sola: plegarla escondería justo lo que falta.
 */
export function areasPorRevisar(areas = []) {
  return areas.filter((a) => !a?.objetivo || !tienePlan(a)).map((a) => a.area)
}

/** El resumen de una materia en una línea, para la sección plegada del plan. */
export function resumenArea(area) {
  const semanas = (area?.semanas ?? []).filter((s) => s?.secuencia).length
  if (!area?.objetivo) return 'falta el objetivo de aprendizaje'
  if (semanas === 0) return 'sin semanas armadas'
  return `objetivo y ${semanas} ${semanas === 1 ? 'semana' : 'semanas'}`
}

/**
 * Las materias que saldrían EN BLANCO: ninguna semana tiene tema ni secuencia.
 * Una semana con el tema escrito a mano, aunque sin secuencia, sí cuenta.
 */
export function areasSinPlan(areas = []) {
  return areas.filter((a) => !a?.semanas?.some((s) => s?.contenido || s?.secuencia)).map((a) => a.area)
}

/**
 * ¿El PDC entero está sin armar? Entonces no se guarda ni se descarga.
 *
 * POR QUÉ. El objetivo de aprendizaje se pone solo al entrar al editor, así que
 * pedir el objetivo ya no frenaba nada: un maestro guardó y descargó su PDC 2 de
 * 4° sin pulsar «Armar mi plan» y se llevó un documento vacío (y pagó por él).
 *
 * Sólo cuando TODAS están vacías: una materia sin temas en el catálogo (Lengua
 * Originaria) se deja en blanco a propósito para llenarla a mano.
 */
export const pdcSinArmar = (areas = []) => areas.length > 0 && areasSinPlan(areas).length === areas.length

/** El aviso con el que la página pide al panel de materias señalar el botón de armar. */
export const EVENTO_FALTA_ARMAR = 'pdc:falta-armar'
