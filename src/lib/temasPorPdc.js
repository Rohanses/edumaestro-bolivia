import { MAX_TEMAS } from './temasSugeridos.js'

/**
 * Cuántos temas avanza el maestro en un PDC (pedido del usuario, 05-10-2026:
 * «que con las sugerencias se pueda elegir cuántos temas avanzar en el PDC
 * mensual»). Hay cursos que en un mes avanzan dos temas, no cuatro.
 *
 * Sólo cambia lo que se SUGIERE: con 2, los sugeridos son 2 y cada uno ocupa
 * dos semanas (repartirSemanas). Lo que el maestro elige a mano no se recorta
 * nunca. La ventana del PDC se corre con la misma cantidad: con 2 por mes, el
 * PDC 2 sugiere el 3.º y el 4.º tema.
 *
 * Se guarda en el plan (viaja con el borrador) y este equipo recuerda la última
 * elegida, para no pedirla en cada PDC.
 */
export const OPCIONES_TEMAS = [1, 2, 3, 4]
const CLAVE = 'edumaestro:temas-por-pdc'

export function cuantosPreferido() {
  try {
    const n = Number(localStorage.getItem(CLAVE))
    return OPCIONES_TEMAS.includes(n) ? n : MAX_TEMAS
  } catch {
    return MAX_TEMAS
  }
}

export function recordarCuantos(n) {
  try {
    localStorage.setItem(CLAVE, String(n))
  } catch {
    /* sin almacenamiento: vale sólo para este PDC */
  }
}

/** Los del plan, o los que recuerda el equipo. */
export const cuantosDelPlan = (pdc) =>
  OPCIONES_TEMAS.includes(Number(pdc?.temasPorPdc)) ? Number(pdc.temasPorPdc) : cuantosPreferido()
