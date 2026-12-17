import { describe, expect, it } from 'vitest'
import {
  PROMO_ILIMITADO,
  diasParaComprar,
  esHermanosDespues,
  hijosPagadosDe,
  esCuentaFamilia,
  esPaquetePromo,
  esPromoFamilia,
  claveFamiliaPara,
  hijosDePromo,
  precioFamiliaPara,
  planDePromo,
  promoAbierta,
  separarPromo,
} from './promoIlimitado.js'

const paquetes = [
  { clave: 'basico', creditos: 10, precio: 15 },
  { clave: 'ilimitado-2026', creditos: 0, precio: 33 },
  { clave: 'completo', creditos: 20, precio: 25 },
  { clave: 'ilimitado-familia-2026', creditos: 0, precio: 30 },
  ...[1, 2, 3, 4, 5].map((n) => ({
    clave: `ilimitado-familia-2026-h${n}`,
    creditos: 0,
    precio: 30 + 20 * (n - 1),
  })),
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

  it('a la cuenta de familia le toca la de Bs 30 por hijo, y ninguna promo va entre los paquetes', () => {
    const r = separarPromo(paquetes, { familia: true, ahora: Date.parse('2026-11-10T12:00:00Z') })
    expect(r.promo?.precio).toBe(30)
    expect(r.promo?.clave).toBe('ilimitado-familia-2026-h1')
    expect(r.paquetes.map((p) => p.clave)).toEqual(['basico', 'completo'])
    expect(esPromoFamilia(r.promo)).toBe(true)
    expect(esCuentaFamilia({ tipo_cuenta: 'familia' })).toBe(true)
    expect(esCuentaFamilia({ tipo_cuenta: 'docente' })).toBe(false)
  })

  it('familia: se compra hasta el 31-01, aunque la del maestro ya cerró (dueño, 17-12-2026)', () => {
    const despues = Date.parse('2026-11-25T12:00:00Z')
    expect(promoAbierta(despues)).toBe(false)
    expect(promoAbierta(despues, { familia: true })).toBe(true)
    expect(promoAbierta(Date.parse('2027-01-01T00:00:00-04:00'), { familia: true })).toBe(true)
    expect(promoAbierta(Date.parse('2027-01-31T23:59:00-04:00'), { familia: true })).toBe(true)
    expect(promoAbierta(Date.parse('2027-02-01T00:00:00-04:00'), { familia: true })).toBe(false)
    expect(diasParaComprar(Date.parse('2027-01-31T10:00:00-04:00'), { familia: true })).toBe(1)
    expect(separarPromo(paquetes, { familia: true, ahora: despues }).promo?.precio).toBe(30)
    expect(separarPromo(paquetes, { ahora: despues }).promo).toBeNull()
  })

  it('hermano agregado después: Bs 20 cada uno, sin volver a pagar la promo (dueño, 15-11-2026)', () => {
    const ahora = Date.parse('2026-11-20T12:00:00Z')
    const conMas = [
      ...paquetes,
      ...[1, 2, 3, 4].map((n) => ({
        clave: `ilimitado-familia-2026-mas${n}`,
        creditos: 0,
        precio: 20 * n,
      })),
    ]
    // Pagó 1 hijo y ahora tiene 2: se ofrece sumar 1, Bs 20.
    const r = separarPromo(conMas, { familia: true, hijos: 2, pagados: 1, ahora })
    expect(r.promo?.clave).toBe('ilimitado-familia-2026-mas1')
    expect(r.promo?.precio).toBe(20)
    expect(r.opciones.map((p) => p.precio)).toEqual([20, 40, 60, 80])
    expect(r.paquetes.some(esPaquetePromo)).toBe(false)
    expect(esHermanosDespues('ilimitado-familia-2026-mas2')).toBe(true)
    expect(esHermanosDespues('ilimitado-familia-2026-h2')).toBe(false)
    // Los hijos abiertos son la suma de todo lo aprobado.
    expect(hijosPagadosDe(['ilimitado-familia-2026-h1', 'ilimitado-familia-2026-mas1'])).toBe(2)
    expect(hijosPagadosDe(['ilimitado-familia-2026-h2', 'ilimitado-familia-2026-mas2'])).toBe(4)
    expect(hijosPagadosDe([])).toBe(0)
    // Sin pagos previos sigue la promo normal.
    expect(separarPromo(conMas, { familia: true, hijos: 2, ahora }).promo?.precio).toBe(50)
  })

  it('sin la fila en la base no hay promo', () => {
    expect(separarPromo(paquetes.filter((p) => !esPaquetePromo(p))).promo).toBeNull()
  })

  it('deja la cuenta ilimitada hasta el 31-12', () => {
    expect(planDePromo()).toEqual({ plan: 'pro', plan_vence: '2026-12-31' })
    // Pase vacaciones (dueño, 17-12-2026): las familias juegan hasta el 31-01.
    expect(planDePromo({ familia: true })).toEqual({ plan: 'pro', plan_vence: '2027-01-31' })
    expect(PROMO_ILIMITADO.precio).toBe(33)
  })

  it('familia: Bs 30 el primer hijo y Bs 20 cada hermano (dueño, 15-11-2026)', () => {
    expect([1, 2, 3, 4, 5].map(precioFamiliaPara)).toEqual([30, 50, 70, 90, 110])
    expect(claveFamiliaPara(3)).toBe('ilimitado-familia-2026-h3')
    // Más de 5 se paga como 5; 0 hijos registrados, como 1.
    expect(claveFamiliaPara(8)).toBe('ilimitado-familia-2026-h5')
    expect(claveFamiliaPara(0)).toBe('ilimitado-familia-2026-h1')
  })

  it('familia: abre ya elegida la cantidad de hijos registrados y ofrece de 1 a 5', () => {
    const ahora = Date.parse('2026-11-15T12:00:00Z')
    const r = separarPromo(paquetes, { familia: true, hijos: 2, ahora })
    expect(r.promo?.precio).toBe(50)
    expect(r.opciones.map((p) => p.precio)).toEqual([30, 50, 70, 90, 110])
    expect(r.paquetes.some(esPaquetePromo)).toBe(false)
  })

  it('cada promo abre sus hijos; quien pagó la de antes conserva 5', () => {
    expect(hijosDePromo('ilimitado-familia-2026-h2')).toBe(2)
    expect(hijosDePromo('ilimitado-familia-2026')).toBe(5)
    expect(hijosDePromo('ilimitado-2026')).toBe(5)
    expect(hijosDePromo('basico')).toBe(0)
    expect(hijosDePromo(null)).toBe(0)
    expect(esPromoFamilia({ clave: 'ilimitado-familia-2026-h4' })).toBe(true)
    expect(esPaquetePromo({ clave: 'ilimitado-familia-2026-h4' })).toBe(true)
  })
})
