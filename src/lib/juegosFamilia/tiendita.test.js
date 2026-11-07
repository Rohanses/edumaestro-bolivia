import { describe, expect, it } from 'vitest'
import {
  APRENDIZAJE_TIENDITA,
  NIVELES_TIENDA,
  PRODUCTOS_TIENDA,
  asegurar,
  cambioDeRosa,
  desglose,
  nivelTienda,
  nuevaCompra,
  nuevaVenta,
  nuevoPresu,
  opcionesTienda,
  r2,
  saltos,
} from './tiendita.js'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'

const NIVELES = Object.keys(NIVELES_TIENDA)
const VECES = 300
const suma = (xs) => r2(xs.reduce((a, b) => a + b, 0))

describe('La tiendita de doña Rosa', () => {
  it('entra en un aprendizaje de Matemática de cada grado de Primaria que existe', () => {
    for (const [g, id] of Object.entries(APRENDIZAJE_TIENDITA)) {
      const a = APRENDIZAJES.find((x) => x.id === id)
      expect(a, id).toBeTruthy()
      expect(a.nivel).toBe('Primaria')
      expect(a.grado).toBe(Number(g))
      expect(a.area).toBe('mat')
    }
  })

  it('en 1.° no hay billetes de 100 y los centavos sólo llegan en 6.°', () => {
    for (const e of ['N', 'P', 'L', 'OK']) {
      expect(nivelTienda('mat-1-n-f1', e)).not.toBe('L')
      for (let g = 1; g <= 5; g++) expect(nivelTienda(APRENDIZAJE_TIENDITA[g], e)).not.toBe('C')
    }
    expect(nivelTienda('mat-6-n-f0', 'P')).toBe('C')
  })

  it('cada producto tiene foto y precio para cada nivel, del más barato al más caro', () => {
    for (const p of PRODUCTOS_TIENDA)
      for (const nv of NIVELES) {
        const [a, b] = p.pr[nv]
        expect(a, `${p.id} ${nv}`).toBeGreaterThan(0)
        expect(b).toBeGreaterThanOrEqual(a)
      }
  })

  it('el cambio nunca sale negativo: la clienta paga con un billete que alcanza', () => {
    for (const nv of NIVELES)
      for (let i = 0; i < VECES; i++) {
        const v = nuevaVenta(nv)
        expect(v.paga).toBeGreaterThan(v.total)
        expect(v.cambio).toBeGreaterThan(0)
        expect(v.cambio).toBe(r2(v.paga - v.total))
      }
  })

  it('el monedero siempre alcanza para pagar la compra', () => {
    for (const nv of NIVELES)
      for (let i = 0; i < VECES; i++) {
        const c = nuevaCompra(nv)
        expect(suma(asegurar(NIVELES_TIENDA[nv].cartera, c.total))).toBeGreaterThanOrEqual(c.total)
        expect(c.productos).toHaveLength(8)
        for (const e of c.elegidos) expect(c.productos).toContain(e.x)
      }
  })

  it('con el cajón de la caja se puede dar cualquier cambio', () => {
    for (const nv of NIVELES)
      for (let i = 0; i < VECES; i++) {
        const { cambio } = nuevaVenta(nv)
        const billetes = desglose(cambio)
        expect(suma(billetes)).toBe(cambio)
        // El cajón no tiene 200: en L el cambio se arma con lo que hay.
        const caja = NIVELES_TIENDA[nv].caja
        expect(billetes.every((b) => caja.includes(b) || b > Math.max(...caja))).toBe(true)
      }
  })

  it('«Con mi plata» siempre deja elegir algo sin pasarse', () => {
    for (const nv of NIVELES)
      for (let i = 0; i < VECES; i++) {
        const p = nuevoPresu(nv)
        expect(Math.min(...Object.values(p.precios))).toBeLessThanOrEqual(p.presu)
      }
  })

  it('contar hacia arriba: los saltos llegan justo y suman el cambio', () => {
    expect(saltos(32, 50)).toEqual([
      [3, 35],
      [5, 40],
      [10, 50],
    ])
    for (const nv of NIVELES)
      for (let i = 0; i < VECES; i++) {
        const v = nuevaVenta(nv)
        const s = saltos(v.total, v.paga)
        expect(s.at(-1)[1]).toBe(v.paga)
        expect(suma(s.map(([d]) => d))).toBe(v.cambio)
        expect(s.every(([d]) => d > 0)).toBe(true)
      }
  })

  it('cuatro respuestas distintas, la correcta entre ellas y ninguna en cero o negativa', () => {
    for (const nv of NIVELES)
      for (let i = 0; i < VECES; i++) {
        const v = nuevaVenta(nv)
        const ops = opcionesTienda(v.cambio, [v.cambio - 1, v.cambio + 1, v.total, -3, 0], nv)
        expect(ops).toHaveLength(4)
        expect(new Set(ops).size).toBe(4)
        expect(ops).toContain(v.cambio)
        expect(ops.every((x) => x > 0)).toBe(true)
      }
  })

  it('doña Rosa sólo se equivoca dando de menos, y nunca deja el cambio en cero', () => {
    expect(cambioDeRosa(7, 'P', false)).toBe(7)
    expect(cambioDeRosa(7, 'P', true)).toBe(6)
    expect(cambioDeRosa(1, 'P', true)).toBe(1)
    expect(cambioDeRosa(30, 'L', true)).toBe(20)
    expect(cambioDeRosa(2.5, 'C', true)).toBe(2)
  })
})
