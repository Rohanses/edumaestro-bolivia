import { describe, it, expect } from 'vitest'
import {
  ACTIVIDADES_MIN,
  ACTIVIDADES_MAX,
  temasDeArea,
  actividadesDeTema,
  actividadesDePDC,
  tieneTemas,
} from './actividadesEvaluativas.js'

const areaEjemplo = {
  area: 'Ciencias Naturales',
  criterios: {
    ser: ['Valora el cuidado del agua en su comunidad.'],
    saber: ['Identifica los estados del agua.', 'Describe el ciclo del agua.'],
    hacer: ['Elabora un esquema del ciclo del agua.'],
  },
  semanas: [
    { contenido: 'El ciclo del agua\nProcesos de evaporación y condensación.' },
    { contenido: 'El ciclo del agua\nRepetido a propósito (misma semana 2).' },
    { contenido: 'Estados de la materia' },
    { contenido: '' },
  ],
}

describe('temasDeArea', () => {
  it('extrae los títulos únicos de los contenidos de las semanas', () => {
    const temas = temasDeArea(areaEjemplo)
    expect(temas.map((t) => t.titulo)).toEqual(['El ciclo del agua', 'Estados de la materia'])
    expect(temas[0].descripcion).toContain('evaporación')
  })

  it('devuelve vacío sin semanas o sin contenidos', () => {
    expect(temasDeArea({ semanas: [] })).toEqual([])
    expect(temasDeArea(undefined)).toEqual([])
  })
})

describe('actividadesDeTema', () => {
  it('genera entre 10 y 15 actividades numeradas', () => {
    const items = actividadesDeTema('El ciclo del agua', { criterios: areaEjemplo.criterios })
    expect(items.length).toBeGreaterThanOrEqual(ACTIVIDADES_MIN)
    expect(items.length).toBeLessThanOrEqual(ACTIVIDADES_MAX)
    expect(items[0].n).toBe(1)
    expect(items[items.length - 1].n).toBe(items.length)
  })

  it('en Regular cubre Ser, Saber, Hacer y la autoevaluación, sin «Decidir» (RM 0001/2026 Art. 29 II)', () => {
    for (const nivel of ['Primaria', 'Secundaria', 'Multigrado']) {
      const items = actividadesDeTema('El ciclo del agua', { nivel, grado: '3' })
      const dims = new Set(items.map((i) => i.dimension))
      expect(dims).toEqual(new Set(['Ser', 'Saber', 'Hacer', 'Autoevaluación']))
    }
  })

  it('CEA y Especial conservan el Decidir, con sus puntos en la autoevaluación', () => {
    for (const nivel of ['CEA', 'Modular', 'Especial']) {
      const items = actividadesDeTema('El ciclo del agua', { nivel })
      const decidir = items.filter((i) => i.dimension === 'Decidir')
      expect(decidir.length).toBeGreaterThan(0)
      expect(decidir.every((i) => i.enAutoevaluacion)).toBe(true)
    }
  })

  it('menciona el tema', () => {
    const items = actividadesDeTema('El ciclo del agua', {})
    expect(items.some((i) => i.enunciado.includes('El ciclo del agua'))).toBe(true)
  })

  it('ancla actividades a los criterios del PDC, rotando por tema', () => {
    const t0 = actividadesDeTema('A', { criterios: areaEjemplo.criterios, indiceTema: 0 })
    const t1 = actividadesDeTema('B', { criterios: areaEjemplo.criterios, indiceTema: 1 })
    const criterioDe = (items) => items.find((i) => i.tipo === 'Criterio del PDC')?.enunciado
    expect(criterioDe(t0)).toBe('Identifica los estados del agua.')
    expect(criterioDe(t1)).toBe('Describe el ciclo del agua.')
  })

  it('ordena por dimensión Saber → Hacer → Ser → Autoevaluación', () => {
    const items = actividadesDeTema('A', { criterios: areaEjemplo.criterios, nivel: 'Primaria' })
    const orden = { Saber: 0, Hacer: 1, Ser: 2, Autoevaluación: 3 }
    const indices = items.map((i) => orden[i.dimension])
    expect(indices).toEqual([...indices].sort((a, b) => a - b))
  })
})

describe('actividadesDePDC / tieneTemas', () => {
  it('agrupa por área y por tema, y omite áreas sin temas', () => {
    const pdc = { areas: [areaEjemplo, { area: 'Vacía', criterios: {}, semanas: [] }] }
    const resultado = actividadesDePDC(pdc)
    expect(resultado).toHaveLength(1)
    expect(resultado[0].area).toBe('Ciencias Naturales')
    expect(resultado[0].temas.map((t) => t.tema)).toEqual([
      'El ciclo del agua',
      'Estados de la materia',
    ])
    expect(tieneTemas(pdc)).toBe(true)
    expect(tieneTemas({ areas: [{ area: 'X', semanas: [] }] })).toBe(false)
  })
})
