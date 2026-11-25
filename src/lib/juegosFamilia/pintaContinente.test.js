import { existsSync } from 'node:fs'
import { describe, expect, it } from 'vitest'
import { TODOS, VIAJES, banderaDe } from './explorador.js'
import {
  CONTINENTES,
  POR_TRAMO,
  armarTramo,
  completo,
  continenteActual,
  otrasOpciones,
  pistaPinta,
  vecinosDe,
} from './pintaContinente.js'

const america = CONTINENTES.flatMap((c) => c.paises)

describe('Pinta tu continente', () => {
  it('toda América: los 35 países, cada uno en un solo continente y con su bandera', () => {
    expect(america).toHaveLength(35)
    expect(america.every(Boolean)).toBe(true)
    expect(new Set(america.map((p) => p.cod)).size).toBe(35)
    for (const p of america) expect(existsSync(`public${banderaDe(p.cod)}`), p.cod).toBe(true)
    // Son los mismos de los viajes de Sudamérica y América.
    const viajes = VIAJES.filter((v) => v.k !== 'mun').flatMap((v) => v.paises.map((p) => p.cod))
    expect([...america.map((p) => p.cod)].sort()).toEqual([...viajes].sort())
  })

  it('empieza por casa: Bolivia y después sus 5 vecinos', () => {
    const sud = CONTINENTES[0]
    expect(sud.orden[0]).toBe('bo')
    expect(sud.orden.slice(1, 6).sort()).toEqual(['ar', 'br', 'cl', 'pe', 'py'])
    expect(vecinosDe('bo').sort()).toEqual(['ar', 'br', 'cl', 'pe', 'py'])
  })

  it('los vecinos son de verdad mutuos (si A es vecino de B, B lo es de A)', () => {
    const cods = new Set(america.map((p) => p.cod))
    for (const p of america)
      for (const v of vecinosDe(p.cod)) {
        expect(cods.has(v), `${p.cod}→${v}`).toBe(true)
        expect(vecinosDe(v), `${v} debería tener a ${p.cod}`).toContain(p.cod)
      }
  })

  it('cada pregunta: 4 opciones distintas con la correcta, aun en Norteamérica (3 países)', () => {
    for (const c of CONTINENTES)
      for (const p of c.paises)
        for (const g of [1, 3, 6]) {
          const ops = otrasOpciones(p, c, g)
          expect(ops).toHaveLength(4)
          expect(new Set(ops.map((o) => o.cod)).size).toBe(4)
          expect(ops).toContain(p)
          // Sin dos capitales iguales: habría dos respuestas buenas.
          expect(new Set(ops.map((o) => o.capital)).size).toBe(4)
        }
  })

  it('desde 5.° de Primaria entran juntas las banderas parecidas', () => {
    const sud = CONTINENTES[0]
    const co = sud.paises.find((p) => p.cod === 'co')
    for (let i = 0; i < 20; i++) {
      const cods = otrasOpciones(co, sud, 5).map((o) => o.cod)
      expect(cods).toContain('ec')
      expect(cods).toContain('ve')
    }
  })

  it('el tramo: 4 países sin pintar en orden, con repaso de 2 ya pintados', () => {
    const t0 = armarTramo('sud', {})
    expect(t0.map((x) => x.pais.cod)).toEqual(['bo', 'pe', 'br', 'py'])
    expect(t0.every((x) => x.tipo === 'pintar')).toBe(true)
    const pint = { bo: true, pe: true, br: true, py: true }
    const t1 = armarTramo('sud', pint)
    expect(t1.filter((x) => x.tipo === 'repaso')).toHaveLength(2)
    expect(t1.filter((x) => x.tipo === 'repaso').every((x) => pint[x.pais.cod])).toBe(true)
    expect(t1.filter((x) => x.tipo === 'pintar').map((x) => x.pais.cod)).toEqual(
      CONTINENTES[0].orden.slice(4, 4 + POR_TRAMO),
    )
  })

  it('completo el continente: el tramo es sólo repaso y se pasa al siguiente', () => {
    const todo = Object.fromEntries(CONTINENTES[0].orden.map((c) => [c, true]))
    expect(completo('sud', todo)).toBe(true)
    expect(armarTramo('sud', todo).every((x) => x.tipo === 'repaso')).toBe(true)
    expect(continenteActual(todo)).toBe(CONTINENTES[1].k)
    expect(continenteActual({})).toBe('sud')
  })

  it('la pista usa un vecino ya pintado; si no hay, dice dónde está', () => {
    const py = TODOS.find((p) => p.cod === 'py')
    expect(pistaPinta(py, { bo: true })).toBe('Paraguay es vecino de Bolivia, que ya pintaste.')
    expect(pistaPinta(py, {})).toMatch(/^Paraguay está /)
  })
})
