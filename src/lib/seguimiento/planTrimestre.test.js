import 'fake-indexeddb/auto'
import { expect, it } from 'vitest'
import { secuenciarPlanes, validarCalendario } from './planTrimestre.js'
import { guardarCalendario, listar } from './store.js'
const pdc = (id, n = 4) => ({
  id,
  area: 'Educación Física',
  semanas: Array.from({ length: n }, (_, i) => ({
    contenido: `${id}: semana ${i + 1}`,
    momentos: `Actividad original ${i + 1}`,
  })),
})
const selections = [{ pdc: pdc('uno') }, { pdc: pdc('dos') }, { pdc: pdc('tres', 5) }]
it('conserva todas las semanas, su orden y el texto original al cruzar el año', () => {
  const rows = secuenciarPlanes(selections, '4 A', 'T3', '2026-12-25')
  expect(rows).toHaveLength(13)
  expect(rows[1]).toMatchObject({ date: '2027-01-01', sourceMoments: 'Actividad original 2' })
  expect(rows[4]).toMatchObject({ pdcId: 'dos', weekIndex: 0, planIndex: 1 })
  expect(rows[12].content).toBe('tres: semana 5')
})
it('impide reemplazos, fechas duplicadas y desorden', () => {
  const rows = secuenciarPlanes(selections, '4 A', 'T3', '2026-09-11')
  expect(() => validarCalendario(rows, [rows[0]])).toThrow('Ya existe')
  expect(() => validarCalendario([rows[0], rows[0]])).toThrow('misma fecha')
  expect(() => validarCalendario([rows[1], rows[0]])).toThrow('orden')
})
it('guarda el trimestre como lote y rechaza un segundo lote completo sin duplicados', async () => {
  const rows = secuenciarPlanes(selections, '4 A', 'T3', '2026-09-11')
  await guardarCalendario('calendar-test', rows)
  await expect(guardarCalendario('calendar-test', rows)).rejects.toThrow('Ya existe')
  expect(await listar('calendar-test')).toHaveLength(13)
  expect((await listar('calendar-test'))[0].dirty).toBe(true)
})
