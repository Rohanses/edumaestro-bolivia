export function areasDelPlan(pdc) {
  if (!pdc) return []
  if (Array.isArray(pdc.pdc_areas)) return pdc.pdc_areas
  // Las modalidades conservan su payload bajo una raíz identificada.
  const nested = pdc.pdc_areas?.multigrado || pdc.pdc_areas?.modular || pdc.pdc_areas?.especial
  if (Array.isArray(nested?.areas)) return nested.areas
  return [
    {
      area: pdc.area,
      semanas: pdc.semanas || [],
      objetivoAprendizaje: pdc.objetivo_aprendizaje || '',
      criterios: pdc.criterios || {},
    },
  ]
}
export function desdePlan(pdc, areaIndex = 0, weekIndex = 0) {
  const area = areasDelPlan(pdc)[areaIndex] || {},
    week = area.semanas?.[weekIndex] || {}
  return {
    pdcId: pdc.id,
    areaIndex,
    weekIndex,
    objective: area.objetivoHolistico || pdc.formato_salida?.objetivoHolistico || '',
    learningObjective: area.objetivoAprendizaje || pdc.objetivo_aprendizaje || '',
    content: typeof week.contenido === 'string' ? week.contenido : week.contenido?.titulo || '',
    sourceMoments: typeof week.momentos === 'string' ? week.momentos : '',
    sourceCriteria: Object.entries(area.criterios || {})
      .flatMap(([key, values]) =>
        Array.isArray(values) ? values.map((v) => `${key.toUpperCase()}: ${v}`) : [],
      )
      .join('\n'),
    practica: '',
    teoria: '',
    valoracion: '',
    produccion: '',
    evidence: '',
    adaptations: '',
    reflection: '',
  }
}
