import { describe, expect, it } from 'vitest'
import { areasDelPlan } from './areasDelPlan.js'

describe('las áreas de un PDC guardado', () => {
  it('lee el arreglo del PDC regular', () => {
    expect(areasDelPlan({ pdc_areas: [{ area: 'Matemática' }, { area: 'Arte' }] })).toHaveLength(2)
  })

  it('lee las modalidades anidadas (multigrado, modular, especial)', () => {
    for (const raiz of ['multigrado', 'modular', 'especial']) {
      const pdc = { pdc_areas: { [raiz]: { areas: [{ area: 'Arte' }] } } }
      expect(areasDelPlan(pdc)[0].area).toBe('Arte')
    }
  })

  it('arma una sola área con las columnas sueltas de los PDC viejos', () => {
    const [a] = areasDelPlan({ area: 'Música', semanas: [{ contenido: 'Ritmo' }] })
    expect(a.area).toBe('Música')
    expect(a.semanas).toHaveLength(1)
    expect(areasDelPlan(null)).toEqual([])
  })
})
