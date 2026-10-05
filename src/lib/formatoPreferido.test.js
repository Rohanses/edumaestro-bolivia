import { afterEach, describe, expect, it } from 'vitest'
import { orientacionDe, ponerOrientacionPreferida } from './formatoPreferido.js'

afterEach(() => ponerOrientacionPreferida(null))

describe('una sola hoja para todos los PDC', () => {
  // Pedido del usuario (05-10-2026): «que todos salgan en un mismo formato».
  const guardadoHorizontal = { nivel: 'Primaria', formato_salida: { orientacion: 'horizontal' } }
  const guardadoVertical = { nivel: 'Secundaria', formato_salida: { orientacion: 'vertical' } }

  it('sin preferencia, cada PDC sale como se guardó', () => {
    expect(orientacionDe(guardadoHorizontal)).toBe('horizontal')
    expect(orientacionDe(guardadoVertical)).toBe('vertical')
    expect(orientacionDe({ nivel: 'Primaria' })).toBe('vertical')
  })

  it('con preferencia, todos salen igual, también los ya guardados', () => {
    ponerOrientacionPreferida('horizontal')
    expect(orientacionDe(guardadoVertical)).toBe('horizontal')
    expect(orientacionDe(guardadoHorizontal)).toBe('horizontal')
  })

  it('los niveles que no eligen hoja siguen en vertical', () => {
    ponerOrientacionPreferida('horizontal')
    expect(orientacionDe({ nivel: 'Especial' })).toBe('vertical')
  })

  it('un valor raro no cuenta como preferencia', () => {
    ponerOrientacionPreferida('diagonal')
    expect(orientacionDe(guardadoHorizontal)).toBe('horizontal')
  })
})
