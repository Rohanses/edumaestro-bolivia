import { describe, expect, it } from 'vitest'
import { planDeHoy } from './planHoy.js'

const A = (id, area, modo = 'juego') => ({ id, area, modo })
const lista = [
  A('m1', 'mat'),
  A('m2', 'mat'),
  A('m3', 'mat', 'casa'),
  A('m4', 'mat'),
  A('c1', 'cyl'),
  A('c2', 'cyl'),
]
const HOY = '2026-11-15'

describe('planDeHoy', () => {
  it('sin progreso: lo primero de cada materia y uno más', () => {
    expect(planDeHoy(lista, {}, HOY)).toEqual([
      { id: 'm1', porque: 'sigue' },
      { id: 'c1', porque: 'sigue' },
      { id: 'm2', porque: 'sigue' },
    ])
  })

  it('el repaso que toca va primero, y sólo uno', () => {
    const prog = {
      m1: { nivel: 'OK', repasoEn: '2026-11-14' },
      c1: { nivel: 'OK', repasoEn: '2026-11-15' },
    }
    const plan = planDeHoy(lista, prog, HOY)
    expect(plan[0]).toEqual({ id: 'm1', porque: 'repaso' })
    expect(plan.filter((x) => x.porque === 'repaso')).toHaveLength(1)
    expect(plan.map((x) => x.id)).toEqual(['m1', 'm2', 'c2'])
  })

  it('un repaso que todavía no toca no entra como repaso', () => {
    const prog = { m1: { nivel: 'OK', repasoEn: '2026-11-20' } }
    expect(planDeHoy(lista, prog, HOY).some((x) => x.porque === 'repaso')).toBe(false)
  })

  it('nunca pone paradas en casa ni juegos con candado', () => {
    const plan = planDeHoy(lista, {}, HOY, { conCandado: (a) => a.id === 'c1', max: 10 })
    const ids = plan.map((x) => x.id)
    expect(ids).not.toContain('m3')
    expect(ids).not.toContain('c1')
  })

  it('con todo superado, igual arma el día como práctica', () => {
    const prog = Object.fromEntries(lista.map((a) => [a.id, { nivel: 'OK' }]))
    const plan = planDeHoy(lista, prog, HOY)
    expect(plan).toHaveLength(3)
    expect(plan.every((x) => x.porque === 'practica')).toBe(true)
  })
})
