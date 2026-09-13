import { NUMEROS_PDC, TRIMESTRES } from '../constants/sep.js'

/**
 * «Siguiente PDC»: el PDC que viene después de uno ya hecho.
 *
 * POR QUÉ. Un trimestre pide tres PDC por área, pero de 407 maestros que
 * hicieron uno sólo 157 hicieron un segundo y 49 un tercero (2026-09-13). El
 * segundo PDC obligaba a repetir todo el paso 1 —nivel, áreas, grado, unidad
 * educativa, director, formato— para cambiar sólo el número.
 *
 * QUÉ SE COPIA Y QUÉ NO. Se copia lo que no cambia de un PDC al siguiente: los
 * datos del documento, las áreas, las adaptaciones (los estudiantes son los
 * mismos), el formato y la hoja. NO se copian los temas, los objetivos ni las
 * semanas: el siguiente PDC trae otros temas (`ventanaDelPdc` los elige por el
 * número) y copiarlos entregaría el mismo plan con otro número. Para eso ya
 * está «Clonar».
 */

/** Los niveles cuyo PDC se arma en NuevoPDC. Los de formato propio tienen su editor. */
const NIVELES_REGULARES = ['Inicial', 'Primaria', 'Secundaria', 'BTH', 'CEA']

export const admiteSiguiente = (pdc) => NIVELES_REGULARES.includes(pdc?.nivel)

/**
 * El número y el trimestre que siguen. Después del último PDC del trimestre se
 * pasa al primero del siguiente; después del último del año no hay siguiente.
 * Cuántos PDC entran en un trimestre lo decide cada unidad educativa, así que
 * es sólo la propuesta: el maestro la ve en el paso 1 y la puede cambiar.
 */
export function numeroSiguiente({ trimestre, num_pdc }) {
  const t = Number(trimestre) || 1
  const n = Number(num_pdc) || 1
  const ultimoNumero = NUMEROS_PDC[NUMEROS_PDC.length - 1]
  if (n < ultimoNumero) return { trimestre: t, num_pdc: n + 1 }
  const ultimoTrimestre = TRIMESTRES[TRIMESTRES.length - 1]
  if (t < ultimoTrimestre) return { trimestre: t + 1, num_pdc: NUMEROS_PDC[0] }
  return null
}

/** Las áreas de un PDC guardado, en su orden. */
const areasDe = (p) => {
  const lista = Array.isArray(p.pdc_areas) ? p.pdc_areas.map((a) => a?.area).filter(Boolean) : []
  return lista.length > 0 ? lista : [p.area].filter(Boolean)
}

/**
 * El borrador del siguiente PDC a partir de uno GUARDADO (fila de `pdcs`), en el
 * formato que restaura NuevoPDC. `null` si no hay siguiente o el nivel no aplica.
 */
export function borradorSiguiente(p) {
  if (!admiteSiguiente(p)) return null
  const siguiente = numeroSiguiente(p)
  if (!siguiente) return null
  return {
    datos: {
      nivel: p.nivel,
      areas_iniciales: areasDe(p),
      grado: p.grado || '',
      ...siguiente,
      periodos_semana: Number(p.periodos_semana) || 4,
      // Las fechas son de otro período: las pone el maestro.
      fecha_inicio: '',
      fecha_fin: '',
      distrito: p.distrito || '',
      unidad_educativa: p.unidad_educativa || '',
      director: p.director || '',
      maestro: p.maestro || '',
    },
    // Sin áreas armadas: al entrar al editor se crean con su objetivo por
    // defecto y se pregunta con qué temas armar el plan.
    pdc: { areas: [], adaptaciones: p.adaptaciones ?? { general: '', significativas: [] } },
    formato: p.formato_salida?.id ?? null,
    orientacion: p.formato_salida?.orientacion ?? 'vertical',
    siguienteDe: { num_pdc: Number(p.num_pdc) || 1, trimestre: Number(p.trimestre) || 1 },
    ts: Date.now(),
  }
}
