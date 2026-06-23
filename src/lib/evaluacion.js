/**
 * Generación de instrumentos de evaluación a partir del PDC (funciones puras,
 * testeables). La evaluación se DERIVA de los criterios SER/SABER/HACER del PDC,
 * por lo que queda coherente con la planificación por construcción.
 */

export const NIVELES_RUBRICA = ['En desarrollo', 'Logrado', 'Destacado']
export const VALORACION_COTEJO = ['Sí', 'En proceso', 'No']

export const DIMENSIONES = [
  { key: 'ser', etiqueta: 'SER' },
  { key: 'saber', etiqueta: 'SABER' },
  { key: 'hacer', etiqueta: 'HACER' },
]

export const FORMATOS = {
  rubrica: { etiqueta: 'Rúbrica', escala: NIVELES_RUBRICA },
  cotejo: { etiqueta: 'Lista de cotejo', escala: VALORACION_COTEJO },
}

const criteriosVacios = () => ({ ser: [], saber: [], hacer: [] })

/**
 * Normaliza un PDC (fila guardada o datos del editor) a [{ area, criterios }].
 * Soporta multi-área (pdc_areas / areas) y el formato plano (area + criterios).
 */
export function areasDePDC(pdc) {
  if (!pdc) return []
  const fuente =
    (Array.isArray(pdc.pdc_areas) && pdc.pdc_areas.length > 0 && pdc.pdc_areas) ||
    (Array.isArray(pdc.areas) && pdc.areas.length > 0 && pdc.areas) ||
    null
  if (fuente) {
    return fuente.map((a) => ({ area: a.area ?? '', criterios: a.criterios ?? criteriosVacios() }))
  }
  return [{ area: pdc.area ?? '', criterios: pdc.criterios ?? criteriosVacios() }]
}

/** Aplana los criterios de un área en filas [{ dimension, texto }] (los indicadores). */
export function indicadoresDeArea(area) {
  const c = area?.criterios ?? {}
  return DIMENSIONES.flatMap((d) =>
    (Array.isArray(c[d.key]) ? c[d.key] : []).map((texto) => ({ dimension: d.etiqueta, texto })),
  )
}

/** ¿El PDC tiene al menos un criterio para generar evaluación? */
export function tieneCriterios(areas) {
  return (areas ?? []).some((a) => indicadoresDeArea(a).length > 0)
}
