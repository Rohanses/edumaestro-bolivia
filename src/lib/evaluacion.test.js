import { describe, it, expect } from 'vitest'
import { areasDePDC, indicadoresDeArea, tieneCriterios } from './evaluacion.js'

const crit = { ser: ['a', 'b'], saber: ['c'], hacer: ['d', 'e'] }

describe('areasDePDC', () => {
  it('usa pdc_areas cuando existe (multi-área)', () => {
    const pdc = {
      area: 'X',
      criterios: { ser: [], saber: [], hacer: [] },
      pdc_areas: [
        { area: 'Matemática', criterios: crit },
        { area: 'Comunicación', criterios: { ser: ['z'], saber: [], hacer: [] } },
      ],
    }
    const a = areasDePDC(pdc)
    expect(a.map((x) => x.area)).toEqual(['Matemática', 'Comunicación'])
  })

  it('cae al formato plano (area + criterios)', () => {
    const a = areasDePDC({ area: 'Física', criterios: crit })
    expect(a).toHaveLength(1)
    expect(a[0].area).toBe('Física')
  })

  it('tolera pdc nulo', () => {
    expect(areasDePDC(null)).toEqual([])
  })
})

describe('indicadoresDeArea', () => {
  it('aplana criterios por dimensión en orden SER, SABER, HACER', () => {
    const ind = indicadoresDeArea({ criterios: crit })
    expect(ind).toHaveLength(5)
    expect(ind[0]).toEqual({ dimension: 'SER', texto: 'a' })
    expect(ind[2]).toEqual({ dimension: 'SABER', texto: 'c' })
    expect(ind[3]).toEqual({ dimension: 'HACER', texto: 'd' })
  })

  it('tolera área sin criterios', () => {
    expect(indicadoresDeArea({})).toEqual([])
  })
})

describe('tieneCriterios', () => {
  it('true si alguna área tiene criterios', () => {
    expect(
      tieneCriterios([{ criterios: { ser: [], saber: [], hacer: [] } }, { criterios: crit }]),
    ).toBe(true)
  })
  it('false si ninguna área tiene criterios', () => {
    expect(tieneCriterios([{ criterios: { ser: [], saber: [], hacer: [] } }])).toBe(false)
    expect(tieneCriterios([])).toBe(false)
  })
})
