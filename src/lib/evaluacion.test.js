import { describe, it, expect } from 'vitest'
import {
  areasDePDC,
  indicadoresDeArea,
  tieneCriterios,
  PONDERACION_2026,
  PUNTOS_TOTALES,
  indicadoresAutoevaluacion,
  planDiagnostico,
} from './evaluacion.js'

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

describe('ponderación 2026 (RM 0001/2026)', () => {
  it('es Ser 10 · Saber 45 · Hacer 40 · Autoeval 5 y suma 100', () => {
    expect(PONDERACION_2026.map((d) => [d.key, d.puntos])).toEqual([
      ['ser', 10],
      ['saber', 45],
      ['hacer', 40],
      ['autoevaluacion', 5],
    ])
    expect(PUNTOS_TOTALES).toBe(100)
  })
})

describe('indicadoresAutoevaluacion', () => {
  // RM 0001/2026, Art. 29 II: la autoevaluación va en su propia columna y en
  // Regular 2026 no hay Decidir. Las frases se agrupan sin rotular esa dimensión.
  it('agrupa convivencia y participación, sin Decidir', () => {
    const dims = [...new Set(indicadoresAutoevaluacion().map((f) => f.dimension))]
    expect(dims).toEqual(['Convivencia', 'Participación'])
    expect(indicadoresAutoevaluacion('Educación Física y Deportes')).toHaveLength(6)
  })
})

describe('planDiagnostico', () => {
  it('genera una fila por área; la capacidad sale de los temas o del objetivo', () => {
    const plan = planDiagnostico({
      areas: [
        { area: 'Comunicación', temas: [{ titulo: 'T1' }, { titulo: 'T2' }] },
        { area: 'Matemática', objetivoAprendizaje: 'Resuelve', temas: [] },
      ],
    })
    expect(plan.filas).toHaveLength(2)
    expect(plan.filas[0].capacidad).toBe('T1; T2')
    expect(plan.filas[1].capacidad).toBe('Resuelve')
    expect(plan.filas[0].instrumento).toBeTruthy()
  })
})
