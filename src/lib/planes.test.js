import { describe, it, expect } from 'vitest'
import {
  COSTO_MAXIMO_PDC,
  costoCreditosPDC,
  creditosDe,
  esIlimitado,
  puedeGenerar,
  materiasDePDC,
  puedeGenerar,
} from './planes.js'

const areas = (n) => Array.from({ length: n }, (_, i) => ({ area: `Materia ${i + 1}` }))

describe('materiasDePDC', () => {
  it('cuenta el array plano del PDC regular multi-área', () => {
    expect(materiasDePDC(areas(1))).toBe(1)
    expect(materiasDePDC(areas(10))).toBe(10)
  })

  // Las 19 filas con forma de objeto se contaban como 1 antes de esto, y
  // Modular llega a 4 áreas, Especial a 5 y Multigrado a 10: cobraba de menos.
  it('cuenta las áreas anidadas de modular, especial y multigrado', () => {
    expect(materiasDePDC({ modular: { areas: areas(4) } })).toBe(4)
    expect(materiasDePDC({ especial: { areas: areas(5) } })).toBe(5)
    expect(materiasDePDC({ multigrado: { areas: areas(10) } })).toBe(10)
  })

  it('no asume los nombres de las claves raíz', () => {
    expect(materiasDePDC({ flujoNuevo: { areas: areas(6) } })).toBe(6)
  })

  it('devuelve 1 ante datos ausentes o inesperados', () => {
    for (const v of [null, undefined, {}, [], 'x', 3.5, { multigrado: {} }]) {
      expect(materiasDePDC(v)).toBe(1)
    }
  })
})

describe('costoCreditosPDC', () => {
  // Tabla de verdad: debe ser idéntica a la de costo_creditos_pdc() en la DB.
  it.each([
    [1, 1],
    [2, 2],
    [3, 2],
    [4, 3],
    [5, 3],
    [6, 4],
    [7, 4],
    [10, 4],
    [20, 4],
  ])('%i materias cuestan %i créditos', (n, esperado) => {
    expect(costoCreditosPDC(n)).toBe(esperado)
    expect(costoCreditosPDC(areas(n))).toBe(esperado)
  })

  it('nunca sale del rango 1..4', () => {
    for (let n = 1; n <= 30; n += 1) {
      const c = costoCreditosPDC(n)
      expect(c).toBeGreaterThanOrEqual(1)
      expect(c).toBeLessThanOrEqual(COSTO_MAXIMO_PDC)
    }
  })

  it('cobra por la forma de objeto igual que por el array', () => {
    expect(costoCreditosPDC({ multigrado: { areas: areas(10) } })).toBe(4)
    expect(costoCreditosPDC({ modular: { areas: areas(4) } })).toBe(3)
  })
})

describe('puedeGenerar con costo', () => {
  const conSaldo = (creditos) => ({ plan: 'free', creditos })

  it('exige saldo suficiente para el costo, no solo > 0', () => {
    // El caso que hacía perder el trabajo: saldo 2, plan de 6 materias.
    expect(puedeGenerar(conSaldo(2), costoCreditosPDC(6))).toBe(false)
    expect(puedeGenerar(conSaldo(4), costoCreditosPDC(6))).toBe(true)
    expect(puedeGenerar(conSaldo(2), costoCreditosPDC(3))).toBe(true)
  })

  it('sin saldo no genera ni el PDC más barato', () => {
    expect(puedeGenerar(conSaldo(0), 1)).toBe(false)
  })

  it('mantiene el comportamiento anterior cuando no se pasa costo', () => {
    expect(puedeGenerar(conSaldo(1))).toBe(true)
    expect(puedeGenerar(conSaldo(0))).toBe(false)
  })

  it('admin y plan vigente siguen ilimitados por caro que sea', () => {
    const admin = { rol: 'admin', plan: 'free', creditos: 0 }
    const pro = { plan: 'pro', plan_vence: '2099-12-31', creditos: 0 }
    expect(esIlimitado(admin)).toBe(true)
    expect(puedeGenerar(admin, 4)).toBe(true)
    expect(puedeGenerar(pro, 4)).toBe(true)
  })

  it('un plan vencido vuelve a depender del saldo', () => {
    const vencido = { plan: 'pro', plan_vence: '2020-01-01', creditos: 1 }
    expect(esIlimitado(vencido)).toBe(false)
    expect(puedeGenerar(vencido, 3)).toBe(false)
  })
})

describe('creditosDe', () => {
  it('nunca devuelve negativo ni NaN', () => {
    expect(creditosDe({ creditos: -5 })).toBe(0)
    expect(creditosDe({})).toBe(0)
    expect(creditosDe(null)).toBe(0)
  })
})

describe('el acceso ilimitado APAGA los créditos', () => {
  // La regla que costó 12 cuentas con 271 créditos congelados: mientras el
  // acceso de cortesía esté vigente NO se descuenta nada, así que activarlo
  // para «acreditar una recarga» deja el saldo intacto y sin usar. Está escrita
  // igual en la base (`limitar_pdc_free` y `gastar_creditos`); si alguien cambia
  // una de las dos sin la otra, la app anuncia un precio y la base cobra otro.
  const hoy = new Date().toISOString().slice(0, 10)
  const enUnMes = new Date(Date.now() + 30 * 864e5).toISOString().slice(0, 10)
  const haceUnMes = new Date(Date.now() - 30 * 864e5).toISOString().slice(0, 10)

  it('un plan vigente vuelve ilimitado al maestro aunque tenga créditos', () => {
    expect(esIlimitado({ plan: 'pro', plan_vence: enUnMes, creditos: 22 })).toBe(true)
  })

  it('vencido el plan, vuelve a gastar sus créditos', () => {
    expect(esIlimitado({ plan: 'pro', plan_vence: haceUnMes, creditos: 22 })).toBe(false)
  })

  it('el último día todavía cuenta como vigente', () => {
    expect(esIlimitado({ plan: 'pro', plan_vence: hoy })).toBe(true)
  })

  it('sin plan, manda el saldo', () => {
    expect(esIlimitado({ plan: 'free', creditos: 999 })).toBe(false)
    expect(puedeGenerar({ plan: 'free', creditos: 3 }, 2)) .toBe(true)
    expect(puedeGenerar({ plan: 'free', creditos: 1 }, 2)).toBe(false)
  })

  it('el administrador no gasta nunca', () => {
    expect(esIlimitado({ rol: 'admin', plan: 'free', creditos: 0 })).toBe(true)
  })
})
