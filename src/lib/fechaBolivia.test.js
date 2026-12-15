import { describe, expect, it } from 'vitest'
import { hoyEnBolivia } from './fechaBolivia.js'
import { planEfectivo, planVigente } from './planes.js'

// Revisión del 14-12-2026: con la fecha UTC, un plan que vence el 31-12 se
// cerraba a las 20:00 de Bolivia. Debe valer hasta la medianoche de Bolivia.
const PROMO = { plan: 'pro', plan_vence: '2026-12-31' }
const bolivia = (fechaHora) => Date.parse(`${fechaHora}-04:00`)

describe('hoyEnBolivia', () => {
  it('a las 21:00 del 31-12 en Bolivia sigue siendo 31-12 (en UTC ya es 1-1)', () => {
    expect(hoyEnBolivia(bolivia('2026-12-31T21:00:00'))).toBe('2026-12-31')
  })
  it('a la medianoche de Bolivia ya es el día siguiente', () => {
    expect(hoyEnBolivia(bolivia('2027-01-01T00:00:00'))).toBe('2027-01-01')
  })
  it('acepta un Date', () => {
    expect(hoyEnBolivia(new Date(bolivia('2026-06-15T23:59:00')))).toBe('2026-06-15')
  })
})

describe('el plan vence a la medianoche de Bolivia', () => {
  it('sigue vigente a las 23:59 del último día', () => {
    expect(planVigente(PROMO, bolivia('2026-12-31T23:59:00'))).toBe(true)
    expect(planEfectivo(PROMO, bolivia('2026-12-31T23:59:00'))).toBe('pro')
  })
  it('vence al empezar el día siguiente', () => {
    expect(planVigente(PROMO, bolivia('2027-01-01T00:00:01'))).toBe(false)
    expect(planEfectivo(PROMO, bolivia('2027-01-01T00:00:01'))).toBe('free')
  })
})
