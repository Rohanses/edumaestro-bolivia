import { describe, expect, it } from 'vitest'
import { juegoDeHoy } from './patio.js'

const J = [
  { id: 'a', listo: true, aprendizaje: 'x1' },
  { id: 'b', listo: true, aprendizaje: 'x2' },
  { id: 'c', listo: true, aprendizaje: 'x3' },
  { id: 'd', listo: false, aprendizaje: 'x4' },
]
const jugado = (nivel) => ({ nivel, historial: [{ ok: 1 }] })

describe('juegoDeHoy · el juego del patio marcado «¡Hoy!»', () => {
  it('prefiere uno que todavía no jugó', () => {
    const pr = { x1: jugado('N'), x2: jugado('P') }
    expect(juegoDeHoy(J, (id) => pr[id], 0)).toBe('c')
  })

  it('si jugó todos, el del escalón más bajo', () => {
    const pr = { x1: jugado('OK'), x2: jugado('P'), x3: jugado('L') }
    expect(juegoDeHoy(J, (id) => pr[id], 5)).toBe('b')
  })

  it('entre empatados rota por día y nunca marca uno que no está listo', () => {
    const vistos = new Set([0, 1, 2, 3].map((d) => juegoDeHoy(J, () => undefined, d)))
    expect([...vistos].sort()).toEqual(['a', 'b', 'c'])
  })

  it('salta los que tienen candado y devuelve null si no queda ninguno', () => {
    expect(
      juegoDeHoy(
        J,
        () => undefined,
        0,
        (j) => j.id === 'b',
      ),
    ).toBe('b')
    expect(
      juegoDeHoy(
        J,
        () => undefined,
        0,
        () => false,
      ),
    ).toBeNull()
  })
})
