import { describe, expect, it } from 'vitest'
import {
  PROYECTOS_FAMILIA,
  marcarPaso,
  pasosHechos,
  proyectoDelHijo,
  tramoDe,
} from './proyectoFamilia.js'

const memoria = () => {
  const m = new Map()
  return { getItem: (k) => m.get(k) ?? null, setItem: (k, v) => m.set(k, v) }
}

describe('el proyecto en familia del trimestre (CHISPA)', () => {
  it('uno por tramo y trimestre, con tres pasos: investigamos, hacemos, mostramos', () => {
    for (const tramo of ['p13', 'p46', 'sec'])
      for (const t of [1, 2, 3]) {
        const p = PROYECTOS_FAMILIA[tramo][t]
        expect(p.pasos.map((x) => x.fase)).toEqual(['Investigamos', 'Hacemos', 'Mostramos'])
        for (const x of p.pasos) expect(x.minutos).toBeLessThanOrEqual(30)
        expect(p.usa.length).toBeGreaterThan(0)
      }
  })

  it('cuida el contexto: nada de salir solo, de gastar ni de subir fotos', () => {
    const todo = JSON.stringify(PROYECTOS_FAMILIA)
    expect(todo).not.toMatch(
      /\bsolo a la calle\b|sube(n)? (la|una) foto|publica|compra(r)? (materiales|una)/i,
    )
  })

  it('el tramo y el trimestre salen del curso y la fecha; Inicial no lleva', () => {
    expect(tramoDe({ nivel: 'Primaria', grado: '2' })).toBe('p13')
    expect(tramoDe({ nivel: 'Primaria', grado: '5' })).toBe('p46')
    expect(tramoDe({ nivel: 'Secundaria', grado: '3' })).toBe('sec')
    expect(tramoDe({ nivel: 'Inicial', grado: '2' })).toBeNull()
    expect(proyectoDelHijo({ nivel: 'Primaria', grado: '5' }, '2027-07-10').id).toBe(
      'mercado-precios',
    )
    expect(proyectoDelHijo({ nivel: 'Secundaria', grado: '1' }, '2027-03-02').trimestre).toBe(1)
    expect(proyectoDelHijo({ nivel: 'Inicial', grado: '1' }, '2027-03-02')).toBeNull()
  })

  it('las marcas son de cada hijo y de cada trimestre', () => {
    const al = memoria()
    const p = proyectoDelHijo({ nivel: 'Primaria', grado: '1' }, '2027-03-02')
    expect(marcarPaso('h1', p, 0, true, al)).toEqual([0])
    expect(marcarPaso('h1', p, 2, true, al)).toEqual([0, 2])
    expect(marcarPaso('h1', p, 0, false, al)).toEqual([2])
    expect(pasosHechos('h2', p, al)).toEqual([])
    const otro = proyectoDelHijo({ nivel: 'Primaria', grado: '1' }, '2027-07-02')
    expect(pasosHechos('h1', otro, al)).toEqual([])
  })
})
