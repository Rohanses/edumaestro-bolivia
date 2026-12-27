import { describe, it, expect } from 'vitest'
import { EVENTO_PAGO, EVENTO_SESION, calcularMetas } from './metricas.js'

const ev = (user_id, created_at, evento = EVENTO_SESION) => ({ user_id, created_at, evento })

describe('metas de la prueba en Perú', () => {
  it('sin eventos todo en cero, sin dividir entre cero', () => {
    expect(calcularMetas([])).toMatchObject({ crean: 0, vuelven: 0, tasaVuelven: 0, pagan: 0 })
  })

  it('cuenta docentes distintos, no descargas', () => {
    const m = calcularMetas([
      ev('a', '2027-03-08T10:00Z'),
      ev('a', '2027-03-08T11:00Z'),
      ev('b', '2027-03-09T10:00Z'),
    ])
    expect(m.crean).toBe(2)
    expect(m.sesiones).toBe(3)
  })

  it('volver el mismo día no cuenta; otro día dentro de 2 semanas sí; a los 20 días no', () => {
    const m = calcularMetas([
      ev('mismo-dia', '2027-03-08T10:00Z'),
      ev('mismo-dia', '2027-03-08T18:00Z'),
      ev('vuelve', '2027-03-08T10:00Z'),
      ev('vuelve', '2027-03-15T10:00Z'),
      ev('tarde', '2027-03-08T10:00Z'),
      ev('tarde', '2027-03-28T10:00Z'),
    ])
    expect(m.vuelven).toBe(1)
    expect(m.tasaVuelven).toBeCloseTo(1 / 3)
  })

  it('los pagos cuentan docentes; sin cuenta no se cuenta nada', () => {
    const m = calcularMetas([
      ev('a', '2027-03-08T10:00Z', EVENTO_PAGO),
      ev('a', '2027-04-08T10:00Z', EVENTO_PAGO),
      ev(null, '2027-03-08T10:00Z'),
    ])
    expect(m.pagan).toBe(1)
    expect(m.crean).toBe(0)
  })
})
