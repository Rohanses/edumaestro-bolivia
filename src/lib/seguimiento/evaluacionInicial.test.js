import { expect, it } from 'vitest'
import { MOTORES, registroInicial, resumirInicial } from './evaluacionInicial.js'
const motor = MOTORES[0]
const base = {
  studentId: 's1',
  date: '2026-09-11',
  context: 'Patio; demostración y señal visual',
  answers: {},
}
it('conserva pendientes en un borrador y nunca los convierte en notas', () => {
  const row = registroInicial(base, motor)
  expect(row.graded).toBe(false)
  expect(row.score).toBe('')
  expect(row.status).toBe('no evaluado')
  expect(resumirInicial(row, motor)).toMatchObject({ observed: 0, notObserved: 0, answered: 0 })
  expect(() => registroInicial(base, motor, true)).toThrow('cada ítem')
})
it('distingue no observación de desempeño y conserva los descriptores aplicados', () => {
  const answers = Object.fromEntries(motor.items.map((i) => [i.id, { level: 'logrado' }]))
  answers[motor.items[0].id] = { level: 'no_observado', note: 'Faltó material' }
  const row = registroInicial({ ...base, answers }, motor, true)
  expect(resumirInicial(row, motor)).toMatchObject({
    observed: motor.items.length - 1,
    notObserved: 1,
  })
  expect(row.motorSnapshot).toEqual(motor)
  expect(row.motorSnapshot).not.toBe(motor)
  answers[motor.items[0].id].note = ''
  expect(() => registroInicial({ ...base, answers }, motor, true)).toThrow('Describe el motivo')
})
it('rechaza fechas imposibles y resultados ajenos a la rúbrica', () => {
  expect(() => registroInicial({ ...base, date: '2026-02-30' }, motor)).toThrow()
  expect(() =>
    registroInicial({ ...base, answers: { [motor.items[0].id]: { level: 'diagnostico' } } }, motor),
  ).toThrow('no válido')
})
