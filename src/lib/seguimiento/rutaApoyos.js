import { fechaValida } from './domain.js'

export function proponerApoyos(record) {
  if (!record?.assessmentComplete || !record.motorSnapshot) return []
  return record.motorSnapshot.items
    .filter((item) => ['parcial', 'explorando'].includes(record.answers?.[item.id]?.level))
    .map((item) => ({
      sourceAssessmentId: record.id,
      sourceItemId: item.id,
      sourceVersion: record.motorVersion,
      sourceDate: record.date,
      sourceContext: record.context,
      sourceAdaptations: record.adaptations || '',
      studentId: record.studentId,
      period: record.period,
      domain: record.domain,
      baseline: item.levels.find((level) => level.id === record.answers[item.id].level).description,
      sourceNote: record.answers[item.id].note || '',
      objective: `Practicar ${item.name.toLowerCase()} con el apoyo acordado y registrar lo que realiza.`,
      activity: item.task,
      support: item.support,
      reviewCriterion: 'Describir qué realizó, con qué ayuda y qué conviene ajustar.',
      reviewDate: '',
      lessonId: '',
    }))
}

export function aprobarApoyo(draft, lesson, student, existing = []) {
  if (!draft.sourceAssessmentId || !draft.sourceItemId || draft.studentId !== student.id)
    throw new Error('Falta la observación de origen del estudiante.')
  if (!lesson || lesson.group !== student.group || lesson.period !== draft.period)
    throw new Error('Elige una clase del curso y periodo de la evaluación.')
  if (!fechaValida(draft.reviewDate) || draft.reviewDate < lesson.date)
    throw new Error('La revisión debe ser en la fecha de clase o después.')
  if (['objective', 'activity', 'support', 'reviewCriterion'].some((key) => !draft[key]?.trim()))
    throw new Error('Completa objetivo, actividad, apoyo y qué observarás.')
  if (
    existing.some(
      (g) =>
        g.sourceAssessmentId === draft.sourceAssessmentId &&
        g.sourceItemId === draft.sourceItemId &&
        g.lessonId === lesson.id &&
        !g.withdrawn,
    )
  )
    throw new Error('Este apoyo ya está vinculado a esa clase.')
  return {
    ...draft,
    lessonId: lesson.id,
    lessonDate: lesson.date,
    pdcId: lesson.pdcId || '',
    approvedAt: new Date().toISOString(),
    achieved: false,
    reviews: [],
    shareFamily: false,
  }
}

export function registrarRevision(goal, review) {
  if (
    !fechaValida(review.date) ||
    review.date < goal.lessonDate ||
    !review.observation?.trim() ||
    !review.conditions?.trim() ||
    !['Ayudó', 'Ayudó en parte', 'Necesita ajustes', 'No se pudo observar'].includes(review.result)
  )
    throw new Error('Registra fecha válida, resultado, condiciones y una observación concreta.')
  return { ...goal, reviews: [...(goal.reviews || []), { ...review, id: crypto.randomUUID() }] }
}
