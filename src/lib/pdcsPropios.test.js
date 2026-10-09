import { describe, expect, it } from 'vitest'
import { soloPropios } from './pdcsPropios.js'

describe('sólo los PDC del maestro', () => {
  it('deja fuera los de otros docentes, que a un admin la base sí le deja leer (09-10-2026)', () => {
    const pdcs = [
      { id: 'a', user_id: 'yo' },
      { id: 'b', user_id: 'otra' },
      { id: 'c' }, // respaldo viejo del propio equipo
    ]
    expect(soloPropios(pdcs, 'yo').map((p) => p.id)).toEqual(['a', 'c'])
  })

  it('sin saber quién es, no filtra (la base ya filtra a los que no son admin)', () => {
    expect(soloPropios([{ id: 'a', user_id: 'x' }])).toHaveLength(1)
  })
})
