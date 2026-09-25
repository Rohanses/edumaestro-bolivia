import { areasDePDC, tieneCriterios } from './evaluacion.js'
import { tieneTemas } from './actividadesEvaluativas.js'

/*
 * Qué material del PDC se puede bajar ya, y qué decir cuando todavía no.
 *
 * POR QUÉ. La ventana de materiales abría siempre en la evaluación trimestral,
 * que necesita los criterios del plan armado; sin ellos el botón de descargar
 * desaparecía sin explicar nada. De 69 maestros que la abrían, 22 bajaban algo
 * (auditoría 25-09-2026).
 */

/** El primer documento que se puede bajar con lo que ya tiene el plan. */
export function instrumentoInicial(pdc) {
  if (!pdc) return 'trimestral'
  if (tieneCriterios(areasDePDC(pdc))) return 'trimestral'
  if (tieneTemas(pdc)) return 'actividades'
  return 'autoevaluacion'
}

/** Por qué este documento todavía no sale, dicho para el maestro; '' si sale. */
export function porQueNoSeDescarga(instrumento, { hayCriterios, hayTemas }) {
  if (instrumento === 'trimestral' && !hayCriterios)
    return 'La rúbrica sale de los criterios del plan: pulsa «Armar mi plan» y vuelve aquí.'
  if ((instrumento === 'actividades' || instrumento === 'dinamicas') && !hayTemas)
    return 'Primero elige los temas de tu PDC.'
  return ''
}
