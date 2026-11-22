import { describe, expect, it } from 'vitest'
import { claseQueToca, cuadernoPrimero } from './ordenInicio.js'

const item = (label, estado, lista = 0, total = 30) => ({
  curso: { id: label, label, lista, total },
  estado,
})

describe('orden de Inicio', () => {
  it('sin cuaderno o sin clases hoy, el PDC va primero', () => {
    expect(cuadernoPrimero(null)).toBe(false)
    expect(cuadernoPrimero({ items: [] })).toBe(false)
  })

  it('con una clase en curso sin lista, el Cuaderno va primero y la nombra', () => {
    const hoy = { items: [item('3° A', 'terminada'), item('5° B', 'en-curso')] }
    expect(cuadernoPrimero(hoy)).toBe(true)
    expect(claseQueToca(hoy).curso.label).toBe('5° B')
  })

  it('la clase en curso gana a la siguiente', () => {
    const hoy = { items: [item('4° A', 'siguiente'), item('2° C', 'en-curso')] }
    expect(claseQueToca(hoy).curso.label).toBe('2° C')
  })

  it('si todas las listas de hoy ya se pasaron, vuelve el PDC', () => {
    const hoy = { items: [item('3° A', 'en-curso', 30, 30), item('5° B', 'terminada')] }
    expect(cuadernoPrimero(hoy)).toBe(false)
  })
})
