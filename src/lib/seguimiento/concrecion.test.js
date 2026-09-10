import { expect, it } from 'vitest'
import { areasDelPlan, desdePlan } from './concrecion.js'

it('conserva el objetivo holístico y la semana elegida sin confundirlo con aprendizaje', () => {
  const pdc = {
    id: 'pdc1',
    pdc_areas: [
      {
        area: 'Educación Física',
        objetivoHolistico: 'Texto literal del objetivo.',
        objetivoAprendizaje: 'Objetivo específico.',
        semanas: [
          { contenido: 'Primera' },
          { contenido: 'Segunda', momentos: 'Texto de los cuatro momentos.' },
        ],
        criterios: { hacer: ['Ejecuta con control.'] },
      },
    ],
  }
  const guide = desdePlan(pdc, 0, 1)
  expect(guide.objective).toBe('Texto literal del objetivo.')
  expect(guide.learningObjective).toBe('Objetivo específico.')
  expect(guide.content).toBe('Segunda')
  expect(guide.sourceCriteria).toContain('HACER: Ejecuta con control.')
  expect(guide.practica).toBe('')
})
it('no inventa un objetivo holístico ausente y reconoce modalidades anidadas', () => {
  expect(desdePlan({ id: 'a', objetivo_aprendizaje: 'Aprendizaje' }).objective).toBe('')
  expect(areasDelPlan({ pdc_areas: { multigrado: { areas: [{ area: 'Arte' }] } } })[0].area).toBe(
    'Arte',
  )
})
