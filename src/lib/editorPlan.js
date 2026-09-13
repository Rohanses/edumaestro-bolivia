/**
 * Decisiones del editor de PDC que no dependen de la pantalla.
 *
 * Viven aquí para poder probarlas sin montar el editor: son justo las que, si
 * fallan, o pisan el trabajo del maestro o le esconden algo que tiene que ver.
 */

/** ¿Esta materia ya tiene su plan armado? */
export const tienePlan = (area) => !!area?.semanas?.some((s) => s?.secuencia)

/**
 * ¿Se arma el plan solo al entrar al editor?
 *
 * POR QUÉ SOLO. «Armar mi plan automáticamente» era el paso clave y había que
 * encontrarlo: la guía de bienvenida tenía que marcarlo como «¡el paso clave!».
 * Los temas ya vienen sugeridos por el catálogo, así que no hay nada que decidir
 * antes: se arma y el maestro revisa. No cobra: el crédito se usa al descargar.
 *
 * CUÁNDO NO. Sólo si NINGUNA materia tiene plan: un borrador restaurado o una
 * vuelta desde «Datos básicos» ya traen su plan, y rearmarlo pisaría lo que el
 * maestro ajustó. Tampoco mientras el catálogo carga —se armaría sin temas— ni
 * dos veces en la misma visita.
 */
export function debeArmarseSolo({ areas = [], cargando, generando, yaIntentado }) {
  if (yaIntentado || cargando || generando) return false
  return areas.length > 0 && !areas.some(tienePlan)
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
