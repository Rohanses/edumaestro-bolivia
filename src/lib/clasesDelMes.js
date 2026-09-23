import { productosParaClase } from './productosEvaluables.js'

/**
 * El cronograma diario que sale del PDC mensual.
 *
 * POR QUÉ. El maestro planifica por mes —un PDC de 4 semanas— pero da clases
 * por día: «2 períodos por semana, 4 clases al mes con cada curso» (el caso del
 * usuario, 2026-09-23). Entre el plan del mes y la clase del jueves no había
 * nada, y la evaluación terminaba saliendo de la memoria.
 *
 * Aquí cada FECHA de clase se convierte en una ficha: qué tema toca, qué se
 * hace y qué se evalúa ese día, con su forma de medir. No inventa contenido: el
 * tema y la actividad salen de la semana del PDC; lo único que agrega es el
 * producto evaluable, que se elige del catálogo y el maestro puede cambiar.
 */

const primeraLinea = (texto, max = 220) => {
  const limpio =
    String(texto ?? '')
      .split('\n')
      .map((l) => l.replace(/^[\s•\-*]+/, '').trim())
      .find(Boolean) ?? ''
  return limpio.length > max ? `${limpio.slice(0, max - 1)}…` : limpio
}

/**
 * Las clases de un curso en un periodo, en orden.
 *
 * @param plan   lo que devuelve `planDelTrimestre` (trae avance y temaPorFecha)
 * @param fechas las fechas de clase de ese curso en el periodo
 * @param curso  para saber el grado (el ciclo decide qué se le puede pedir)
 * @param area   el área del cuaderno
 */
export function clasesDelPeriodo({ plan, fechas = [], curso, area } = {}) {
  if (!fechas.length) return []
  const usados = []
  return fechas.map((fecha, i) => {
    const tramo = plan?.avance?.find((a) => (a.fechas ? a.fechas.includes(fecha) : fecha >= a.desde && fecha <= a.hasta))
    const tema = tramo?.contenido ?? ''
    const productos = productosParaClase({ area, grado: curso?.grade, tema, usados })
    for (const p of productos) if (p) usados.push(p.id)
    return {
      numero: i + 1,
      fecha,
      num: tramo?.num ?? null,
      semana: tramo?.semana ?? null,
      tema,
      objetivo: tramo?.objetivo ?? '',
      actividad: primeraLinea(tramo?.actividad),
      tienePdc: Boolean(tramo?.tienePdc),
      productos,
    }
  })
}

/** «PDC 2 · semana 3» o «Sin PDC» para la cabecera de la ficha. */
export const rotuloDeClase = (clase) =>
  clase?.num && clase?.semana ? `PDC ${clase.num} · semana ${clase.semana}` : 'Sin PDC conectado'
