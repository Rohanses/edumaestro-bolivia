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
