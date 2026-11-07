import { describe, expect, it } from 'vitest'
import {
  PROMO_ILIMITADO,
  diasParaComprar,
  esCuentaFamilia,
  esPaquetePromo,
  esPromoFamilia,
  planDePromo,
  promoAbierta,
  separarPromo,
} from './promoIlimitado.js'

const paquetes = [
  { clave: 'basico', creditos: 10, precio: 15 },
  { clave: 'ilimitado-2026', creditos: 0, precio: 33 },
  { clave: 'completo', creditos: 20, precio: 25 },
  { clave: 'ilimitado-familia-2026', creditos: 0, precio: 20 },
]

describe('promo ilimitado hasta diciembre', () => {
  it('se compra hasta el 22-11 a medianoche de Bolivia', () => {
    expect(promoAbierta(Date.parse('2026-11-22T23:59:00-04:00'))).toBe(true)
    expect(promoAbierta(Date.parse('2026-11-23T00:00:00-04:00'))).toBe(false)
  })

  it('cuenta los días que quedan, con hoy', () => {
    expect(diasParaComprar(Date.parse('2026-11-22T10:00:00-04:00'))).toBe(1)
    expect(diasParaComprar(Date.parse('2026-11-07T10:00:00-04:00'))).toBe(16)
    expect(diasParaComprar(Date.parse('2026-11-24T10:00:00-04:00'))).toBe(0)
  })

  it('saca la promo de las tarjetas de créditos', () => {
    const r = separarPromo(paquetes, { ahora: Date.parse('2026-11-10T12:00:00Z') })
    expect(r.promo?.clave).toBe('ilimitado-2026')
    expect(r.paquetes.map((p) => p.clave)).toEqual(['basico', 'completo'])
  })

  it('fuera de fecha la promo no aparece, ni entre los paquetes', () => {
    const r = separarPromo(paquetes, { ahora: Date.parse('2026-11-25T12:00:00Z') })
    expect(r.promo).toBeNull()
    expect(r.paquetes.some(esPaquetePromo)).toBe(false)
  })

  it('a la cuenta de familia le toca la de Bs 20, y ninguna promo va entre los paquetes', () => {
    const r = separarPromo(paquetes, { familia: true, ahora: Date.parse('2026-11-10T12:00:00Z') })
    expect(r.promo?.precio).toBe(20)
    expect(r.paquetes.map((p) => p.clave)).toEqual(['basico', 'completo'])
    expect(esPromoFamilia(r.promo)).toBe(true)
    expect(esCuentaFamilia({ tipo_cuenta: 'familia' })).toBe(true)
    expect(esCuentaFamilia({ tipo_cuenta: 'docente' })).toBe(false)
  })

  it('sin la fila en la base no hay promo', () => {
    expect(separarPromo(paquetes.filter((p) => !esPaquetePromo(p))).promo).toBeNull()
  })

  it('deja la cuenta ilimitada hasta el 31-12', () => {
    expect(planDePromo()).toEqual({ plan: 'pro', plan_vence: '2026-12-31' })
    expect(PROMO_ILIMITADO.precio).toBe(33)
  })
})
