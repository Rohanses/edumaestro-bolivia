import { existsSync } from 'node:fs'
import { describe, expect, it } from 'vitest'
import { TODOS, VIAJES, banderaDe } from './explorador.js'
import {
  CONTINENTES,
  GRUPOS,
  POR_TRAMO,
  conRepaso,
  costoDe,
  grupoCompleto,
  modosRepaso,
  armarTramo,
  completo,
  continenteDe,
  continenteActual,
  otrasOpciones,
  pistaPinta,
  vecinosDe,
} from './pintaContinente.js'

const america = CONTINENTES.filter((c) => c.grupo === 'ame').flatMap((c) => c.paises)
const europa = CONTINENTES.filter((c) => c.grupo === 'eur').flatMap((c) => c.paises)
const todos = CONTINENTES.flatMap((c) => c.paises)
const bolivia = CONTINENTES.filter((c) => c.grupo === 'bol').flatMap((c) => c.paises)

describe('Pinta tu continente', () => {
  it('toda América: los 35 países, cada uno en un solo continente y con su bandera', () => {
    expect(america).toHaveLength(35)
    expect(america.every(Boolean)).toBe(true)
    expect(new Set(america.map((p) => p.cod)).size).toBe(35)
    for (const p of america) expect(existsSync(`public${banderaDe(p.cod)}`), p.cod).toBe(true)
    // Son los mismos de los viajes de Sudamérica y América.
    const viajes = VIAJES.filter((v) => v.k === 'sud' || v.k === 'ame').flatMap((v) =>
      v.paises.map((p) => p.cod),
    )
    expect([...america.map((p) => p.cod)].sort()).toEqual([...viajes].sort())
  })

  it('empieza por casa: Bolivia y después sus 5 vecinos', () => {
    const sud = continenteDe('sud')
    expect(sud.orden[0]).toBe('bo')
    expect(sud.orden.slice(1, 6).sort()).toEqual(['ar', 'br', 'cl', 'pe', 'py'])
    expect(vecinosDe('bo').sort()).toEqual(['ar', 'br', 'cl', 'pe', 'py'])
  })

  it('toda Europa: 44 países en 5 regiones, empezando por España, con su bandera', () => {
    expect(europa).toHaveLength(44)
    expect(europa.every(Boolean)).toBe(true)
    expect(new Set(europa.map((p) => p.cod)).size).toBe(44)
    for (const p of europa) expect(existsSync(`public${banderaDe(p.cod)}`), p.cod).toBe(true)
    const viaje = VIAJES.find((v) => v.k === 'eur').paises.map((p) => p.cod)
    expect([...europa.map((p) => p.cod)].sort()).toEqual([...viaje].sort())
    expect(GRUPOS.find((g) => g.k === 'eur').regiones).toHaveLength(5)
    expect(GRUPOS.find((g) => g.k === 'eur').regiones[0].orden[0]).toBe('es')
    // Cada país en una sola región de todo el juego.
    expect(new Set(todos.map((p) => p.cod)).size).toBe(todos.length)
  })

  it('las opciones son del mismo continente: en Europa no salen países de América', () => {
    const europeos = new Set(europa.map((p) => p.cod))
    for (const c of CONTINENTES.filter((x) => x.grupo === 'eur'))
      for (const p of c.paises)
        for (const g of [3, 6])
          expect(otrasOpciones(p, c, g).every((o) => europeos.has(o.cod))).toBe(true)
  })

  it('cada país tiene dónde está (la pista cuando no pintó ningún vecino)', () => {
    for (const p of todos) expect(pistaPinta(p, {}), p.cod).toMatch(/ está .{8,}/)
  })

  it('los vecinos son de verdad mutuos (si A es vecino de B, B lo es de A)', () => {
    const cods = new Set(todos.map((p) => p.cod))
    for (const p of todos)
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
    const sud = continenteDe('sud')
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
      continenteDe('sud').orden.slice(4, 4 + POR_TRAMO),
    )
  })

  it('completo el continente: el tramo es sólo repaso y se pasa al siguiente', () => {
    const todo = Object.fromEntries(continenteDe('sud').orden.map((c) => [c, true]))
    expect(completo('sud', todo)).toBe(true)
    expect(armarTramo('sud', todo).every((x) => x.tipo === 'repaso')).toBe(true)
    // Bolivia va primero; con Bolivia y Sudamérica pintadas sigue Centroamérica.
    const bol = Object.fromEntries(continenteDe('bol').orden.map((c) => [c, true]))
    expect(continenteActual({ ...bol, ...todo })).toBe('cen')
    expect(continenteActual({})).toBe('bol')
  })

  it('la pista usa un vecino ya pintado; si no hay, dice dónde está', () => {
    const py = TODOS.find((p) => p.cod === 'py')
    expect(pistaPinta(py, { bo: true })).toBe('Paraguay es vecino de Bolivia, que ya pintaste.')
    expect(pistaPinta(py, {})).toMatch(/^Paraguay está /)
  })

  it('el repaso empieza por lo que más le costó y cambia de pregunta', () => {
    const sud = continenteDe('sud')
    // Bolivia le costó 4 errores; los demás, ninguno.
    const pint = Object.fromEntries(sud.orden.slice(0, 6).map((c) => [c, 1]))
    pint.bo = 5
    for (let i = 0; i < 10; i++) {
      const rep = armarTramo('sud', pint, 4).filter((x) => x.tipo === 'repaso')
      expect(rep[0].pais.cod).toBe('bo')
      expect(rep[0].modo).not.toBe(rep[1].modo)
    }
    // En 1.° y 2.° no se repasan capitales (todavía no leen).
    for (let i = 0; i < 10; i++)
      for (const x of armarTramo('sud', pint, 1).filter((y) => y.tipo === 'repaso'))
        expect(modosRepaso(1)).toContain(x.modo)
    expect(modosRepaso(1)).not.toContain('capital')
  })

  it('lo que costó: sube con un error en el repaso y baja a la primera, sin despintar', () => {
    expect(costoDe(true)).toBe(0)
    expect(costoDe(3)).toBe(2)
    expect(conRepaso(3, true)).toBe(2)
    expect(conRepaso(true, false)).toBe(2)
    expect(conRepaso(1, true)).toBe(1)
    expect(Boolean(conRepaso(1, true))).toBe(true)
  })

  it('pintar toda América da la insignia del continente', () => {
    const todo = Object.fromEntries(america.map((p) => [p.cod, true]))
    expect(grupoCompleto('ame', todo)).toBe(true)
    expect(grupoCompleto('eur', todo)).toBe(false)
    const bol = Object.fromEntries(continenteDe('bol').orden.map((c) => [c, true]))
    expect(continenteActual({ ...bol, ...todo })).toBe('eoes')
  })

  it('Mundo Bolivia: los 9 departamentos, con bandera, capital y dato curioso', () => {
    expect(bolivia).toHaveLength(9)
    expect(bolivia.every(Boolean)).toBe(true)
    for (const d of bolivia) {
      expect(existsSync(`public${banderaDe(d.cod)}`), d.cod).toBe(true)
      expect(d.capital, d.cod).toBeTruthy()
      expect(d.dato?.length, d.cod).toBeGreaterThan(20)
    }
    const cap = Object.fromEntries(bolivia.map((d) => [d.nombre, d.capital]))
    expect(cap).toMatchObject({
      Chuquisaca: 'Sucre',
      'La Paz': 'La Paz',
      Beni: 'Trinidad',
      Pando: 'Cobija',
      'Santa Cruz': 'Santa Cruz de la Sierra',
    })
    expect(GRUPOS[0].k).toBe('bol')
  })
})
