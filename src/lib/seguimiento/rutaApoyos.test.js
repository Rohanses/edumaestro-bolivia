import { expect, it } from 'vitest'
import { informeFamiliar } from './domain.js'
import { proponerApoyos, aprobarApoyo, registrarRevision } from './rutaApoyos.js'
const record = {
  id: 'e1',
  assessmentComplete: true,
  studentId: 's1',
  period: 'T1',
  date: '2026-09-11',
  motorVersion: 'v1',
  motorSnapshot: {
    items: [
      {
        id: 'a',
        name: 'Caminar',
        task: 'Tarea',
        support: 'Señal visual',
        levels: [{ id: 'parcial', description: 'Realiza una parte' }],
      },
      { id: 'b', name: 'Saltar' },
    ],
  },
  answers: { a: { level: 'parcial' }, b: { level: 'no_observado' } },
  context: 'Patio',
}
const lesson = { id: 'l1', group: '4 A', period: 'T1', date: '2026-09-18' }
const student = { id: 's1', group: '4 A' }
it('propone solo a partir de resultados observados y conserva su origen', () => {
  expect(proponerApoyos({ ...record, assessmentComplete: false })).toEqual([])
  expect(proponerApoyos(record)).toHaveLength(1)
  expect(proponerApoyos(record)[0]).toMatchObject({
    sourceAssessmentId: 'e1',
    sourceItemId: 'a',
    sourceVersion: 'v1',
    baseline: 'Realiza una parte',
  })
})
it('exige revisión docente y evita otra clase, fecha inválida o duplicados', () => {
  const draft = { ...proponerApoyos(record)[0], reviewDate: '2026-09-20' }
  expect(() => aprobarApoyo(draft, { ...lesson, group: '5 A' }, student)).toThrow('curso')
  expect(() => aprobarApoyo({ ...draft, reviewDate: '2026-09-01' }, lesson, student)).toThrow(
    'revisión',
  )
  const goal = aprobarApoyo(draft, lesson, student)
  expect(goal).toMatchObject({ achieved: false, shareFamily: false, lessonId: 'l1' })
  expect(informeFamiliar(student, [], [goal], [], 'T1').objetivos).toEqual([])
  expect(() => aprobarApoyo(draft, lesson, student, [goal])).toThrow('ya está')
})
it('conserva revisiones con contexto y no infiere logro ni diagnóstico', () => {
  const goal = aprobarApoyo(
    { ...proponerApoyos(record)[0], reviewDate: '2026-09-20' },
    lesson,
    student,
  )
  const review = {
    date: '2026-09-18',
    result: 'Ayudó',
    conditions: 'Señal visual',
    observation: 'Realizó el tramo y pidió una pausa',
  }
  const saved = registrarRevision(goal, review)
  expect(saved.reviews).toHaveLength(1)
  expect(goal.reviews).toHaveLength(0)
  expect(saved.achieved).toBe(false)
  expect(() => registrarRevision(goal, { ...review, conditions: '' })).toThrow('condiciones')
})
