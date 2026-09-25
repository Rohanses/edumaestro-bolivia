import { describe, expect, it } from 'vitest'
import { instrumentoInicial, porQueNoSeDescarga } from './materialesPdc.js'

describe('materiales del PDC: se abre en uno que se puede bajar', () => {
  it('sin plan ni temas, la autoevaluación (no pide nada del plan)', () => {
    expect(instrumentoInicial({ nivel: 'Primaria', pdc_areas: [] })).toBe('autoevaluacion')
  })

  it('lo que falta se dice con el paso que hay que dar', () => {
    expect(porQueNoSeDescarga('trimestral', { hayCriterios: false, hayTemas: true })).toMatch(
      /Armar mi plan/,
    )
    expect(porQueNoSeDescarga('actividades', { hayCriterios: true, hayTemas: false })).toMatch(
      /temas/,
    )
    expect(porQueNoSeDescarga('autoevaluacion', { hayCriterios: false, hayTemas: false })).toBe('')
    expect(porQueNoSeDescarga('trimestral', { hayCriterios: true, hayTemas: true })).toBe('')
  })
})
