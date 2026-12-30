import { describe, expect, it } from 'vitest'
import { conCursosLegibles, etiquetaDeCurso } from './cursoLegible.js'

describe('el curso se dice con su nivel', () => {
  it('«Secundaria · 1° A» pasa a «1.° A de Secundaria»', () => {
    expect(etiquetaDeCurso({ level: 'Secundaria', grade: '1', parallel: 'A', label: 'Secundaria · 1° A' })).toBe('1.° A de Secundaria')
  })
  it('sin paralelo no deja un hueco', () => {
    expect(etiquetaDeCurso({ level: 'Primaria', grade: '4', parallel: 'PENDIENTE' })).toBe('4.° de Primaria')
  })
  it('sin grado o sin nivel confirmado deja la etiqueta que había', () => {
    expect(etiquetaDeCurso({ level: 'Secundaria', grade: 'PENDIENTE', label: 'Secundaria · curso sin grado' })).toBe('Secundaria · curso sin grado')
    expect(etiquetaDeCurso({ level: 'Nivel por confirmar', grade: '2', parallel: 'B', label: 'x' })).toBe('x')
  })
  it('no cambia el objeto si ya estaba bien', () => {
    const data = { groups: [{ level: 'Inicial', grade: '2', parallel: 'A', label: '2.° A de Inicial' }] }
    expect(conCursosLegibles(data)).toBe(data)
    const viejo = { groups: [{ level: 'Inicial', grade: '2', parallel: 'A', label: 'Inicial · 2° A' }] }
    expect(conCursosLegibles(viejo).groups[0].label).toBe('2.° A de Inicial')
  })
})
