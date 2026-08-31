import { describe, it, expect } from 'vitest'
import { readFileSync } from 'node:fs'
import { ahorroPorcentaje, precioPorCredito } from './planes.js'

/**
 * Los paquetes de créditos, y la regla comercial que los sostiene.
 *
 * La escala la fijó el usuario: Bs. 1,50 el crédito suelto, Bs. 1,25 el del
 * paquete de siempre y Bs. 1,00 el del grande. Si un día alguien cambia un
 * precio y rompe esa progresión, el maestro que compra MÁS pagaría más por
 * crédito y las tarjetas mostrarían un «Ahorras» mentiroso. Estos tests miran
 * el seed de la migración, que es lo que de verdad se cobra: el precio del
 * comprobante lo calcula la base desde `cat_paquetes`, no el navegador.
 */
const MIGRACION = 'supabase/migrations/2026-09-01-paquetes-de-creditos.sql'

// Del INSERT del seed: ('clave', 'Nombre', 'Descripción', creditos, precio, …
function paquetesDelSeed() {
  const sql = readFileSync(MIGRACION, 'utf8')
  const filas = [...sql.matchAll(/\('([a-z]+)',\s*'([^']+)',\s*'[^']*',\s*(\d+),\s*(\d+)/g)]
  return filas.map(([, clave, nombre, creditos, precio]) => ({
    clave,
    nombre,
    creditos: Number(creditos),
    precio: Number(precio),
  }))
}

describe('catálogo sembrado', () => {
  it('trae los tres paquetes acordados', () => {
    const paquetes = paquetesDelSeed()
    expect(paquetes.map((p) => p.clave)).toEqual(['esencial', 'completo', 'maximo'])
    expect(paquetes.map((p) => [p.creditos, p.precio])).toEqual([
      [10, 15],
      [20, 25],
      [50, 50],
    ])
  })

  // El precio del medio es el único que ya conocían los maestros que pagaron.
  // Moverlo a la vez que se destapaban los cuellos del embudo habría hecho
  // imposible saber qué cambió las ventas.
  it('mantiene intacto el precio de siempre: 20 créditos por Bs. 25', () => {
    const completo = paquetesDelSeed().find((p) => p.clave === 'completo')
    expect(precioPorCredito(completo)).toBe(1.25)
  })

  it('cobra menos por crédito cuanto más grande es el paquete', () => {
    const porCredito = paquetesDelSeed().map(precioPorCredito)
    expect(porCredito).toEqual([1.5, 1.25, 1])
    for (let i = 1; i < porCredito.length; i++) {
      expect(porCredito[i]).toBeLessThan(porCredito[i - 1])
    }
  })
})

describe('precioPorCredito', () => {
  it('divide el precio entre los créditos', () => {
    expect(precioPorCredito({ creditos: 20, precio: 25 })).toBe(1.25)
  })

  it('no revienta con un paquete a medio escribir', () => {
    expect(precioPorCredito(null)).toBe(0)
    expect(precioPorCredito({ creditos: 0, precio: 10 })).toBe(0)
  })
})

describe('ahorroPorcentaje', () => {
  const catalogo = [
    { creditos: 10, precio: 15 },
    { creditos: 20, precio: 25 },
    { creditos: 50, precio: 50 },
  ]

  it('mide el ahorro contra el paquete más caro por crédito', () => {
    expect(ahorroPorcentaje(catalogo[0], catalogo)).toBe(0)
    expect(ahorroPorcentaje(catalogo[1], catalogo)).toBe(17)
    expect(ahorroPorcentaje(catalogo[2], catalogo)).toBe(33)
  })

  // Si la referencia fuera el paquete destacado, el pequeño mostraría un
  // ahorro negativo: «Ahorras -20%» en la tarjeta de entrada.
  it('nunca devuelve un ahorro negativo', () => {
    expect(ahorroPorcentaje({ creditos: 5, precio: 20 }, catalogo)).toBe(0)
  })

  it('con un solo paquete no hay nada que comparar', () => {
    expect(ahorroPorcentaje(catalogo[1], [catalogo[1]])).toBe(0)
  })
})
