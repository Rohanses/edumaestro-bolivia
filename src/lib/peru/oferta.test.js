import { describe, it, expect } from 'vitest'
import { COBRO_ACTIVO, PLANES, PRECIOS_CONFIRMADOS, porMes, soles } from './oferta.js'

describe('oferta de Perú', () => {
  it('no cobra: activar el cobro necesita el «sí» del dueño', () => {
    expect(COBRO_ACTIVO).toBe(false)
    expect(PRECIOS_CONFIRMADOS).toBe(false)
  })

  it('escribe los soles como en Perú', () => {
    expect(soles(9.9)).toBe('S/ 9.90')
    expect(soles(79)).toBe('S/ 79.00')
  })

  it('el anual sale más barato por mes que el mensual (lo que dice su nota)', () => {
    const mensual = PLANES.find((p) => p.id === 'mensual')
    const anual = PLANES.find((p) => p.id === 'anual')
    expect(porMes(anual)).toBeLessThan(mensual.precio)
    expect(anual.nota).toContain(soles(porMes(anual)).replace('S/ ', ''))
  })
})
