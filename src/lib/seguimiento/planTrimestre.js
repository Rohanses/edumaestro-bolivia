import { areasDelPlan, desdePlan } from './concrecion.js'
import { fechaValida } from './domain.js'

export function secuenciarPlanes(selections, group, period, startDate) {
  if (!group || !period || !fechaValida(startDate))
    throw new Error('Elige curso, periodo y fecha de la primera clase.')
  if (selections.length !== 3 || selections.some((s) => !s?.pdc))
    throw new Error('Selecciona los tres planes en el orden del trimestre.')
  const lessons = []
  selections.forEach(({ pdc, areaIndex = 0 }, planIndex) => {
    const area = areasDelPlan(pdc)[areaIndex]
    if (!Array.isArray(area?.semanas) || !area.semanas.length)
      throw new Error(`El plan ${planIndex + 1} no contiene semanas estructuradas.`)
    area.semanas.forEach((week, weekIndex) => {
      const day = new Date(startDate + 'T12:00:00Z')
      day.setUTCDate(day.getUTCDate() + lessons.length * 7)
      const original = desdePlan(pdc, areaIndex, weekIndex)
      const structured = week.momentos && typeof week.momentos === 'object' ? week.momentos : {}
      lessons.push({
        ...original,
        group,
        period,
        date: day.toISOString().slice(0, 10),
        planIndex,
        sequenceIndex: lessons.length,
        scheduledFromPdc: true,
        practica: typeof structured.practica === 'string' ? structured.practica : '',
        teoria: typeof structured.teoria === 'string' ? structured.teoria : '',
        valoracion: typeof structured.valoracion === 'string' ? structured.valoracion : '',
        produccion: typeof structured.produccion === 'string' ? structured.produccion : '',
        resources: typeof week.recursos === 'string' ? week.recursos : '',
        evidence: original.sourceCriteria,
      })
    })
  })
  return lessons
}
export function validarCalendario(lessons, existing = []) {
  const dates = new Set()
  for (const l of lessons) {
    if (!fechaValida(l.date)) throw new Error('Todas las sesiones necesitan una fecha válida.')
    const key = l.group + '|' + l.date
    if (dates.has(key)) throw new Error('Dos sesiones del curso tienen la misma fecha.')
    if (existing.some((e) => e.group === l.group && e.date === l.date))
      throw new Error(`Ya existe una clase para ${l.group} el ${l.date}. No se sobrescribió.`)
    dates.add(key)
  }
  for (let i = 1; i < lessons.length; i++)
    if (lessons[i].date <= lessons[i - 1].date)
      throw new Error('Mantén las fechas en el orden de las semanas del PDC.')
  return lessons
}
