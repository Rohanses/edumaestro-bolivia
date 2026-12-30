import { PREFIJO_CIERRE } from './prefijos.js'

/**
 * La escritura de cierre «Y a mí, ¿para qué me sirve?» como evidencia de Ser
 * en el Cuaderno.
 *
 * POR QUÉ. El plan elegido por el usuario (29-12-2026, función 2) pide que esa
 * escritura de 5 minutos quede registrada, no sólo impresa en el PDC. El
 * Cuaderno ya tiene dónde: un trabajo de Ser que se marca «entregó o no»
 * (lib/trabajosCuaderno.js), que cuenta en el criterio de Ser del PDC de esa
 * clase como cualquier nota. No se crea solo: el maestro lo registra con un
 * toque cuando la clase de esa fecha trae la escritura, porque una casilla
 * creada sin que él la pida cambiaría el Ser de sus estudiantes.
 */

export const TITULO_ESCRITURA = 'Escritura «Y a mí, ¿para qué me sirve?»'

/**
 * La pregunta de la escritura de cierre que trae una semana del PDC guardado,
 * o null si esa semana no la tiene (otra área, o el maestro la quitó).
 */
export function cierreDeMomentos(momentos) {
  const linea = String(momentos ?? '')
    .split('\n')
    .map((l) => l.replace(/^[\s•\-*]+/, '').trim())
    .find((l) => l.startsWith(PREFIJO_CIERRE))
  if (!linea) return null
  // «… Cada estudiante escribe en su cuaderno tres o cuatro oraciones: <pregunta>»
  const i = linea.indexOf(': ')
  return i >= 0 ? linea.slice(i + 2).trim() : linea.slice(PREFIJO_CIERRE.length).trim()
}

/** ¿Ya registró la escritura de esa clase? */
export const escrituraRegistrada = (trabajos, cursoId, fecha) =>
  (trabajos?.[cursoId] ?? []).some(
    (t) => t.fecha === fecha && t.titulo?.startsWith(TITULO_ESCRITURA),
  )

/** Los datos del trabajo de Ser para `agregarTrabajo`. */
export const datosEscritura = ({ fecha, tema }) => ({
  titulo: tema ? `${TITULO_ESCRITURA} - ${tema}` : TITULO_ESCRITURA,
  fecha,
  dimension: 'ser',
  medicion: 'entrega',
})
