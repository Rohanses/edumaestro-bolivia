import { describe, expect, it } from 'vitest'
import { VARIANTES_RECTA } from './variantesRecta.js'

// La letra buena tiene que señalar de verdad el número que se pide: si la
// flecha cae en otro lugar, el juego le enseña al niño una recta equivocada.
const flechas = (svg) => [...svg.matchAll(/<circle cx="([\d.]+)"/g)].map((m) => Number(m[1]))
const xDe = (v, desde, hasta) => 22 + ((v - desde) / (hasta - desde)) * (340 - 44)

const valorDicho = (dice) => {
  const t = dice.replace('−', '-')
  if (t.includes('/')) {
    const [n, d] = t.split('/').map(Number)
    return n / d
  }
  return Number(t)
}

describe('«¿Dónde va el número?»', () => {
  for (const [id, variantes] of Object.entries(VARIANTES_RECTA)) {
    for (const v of variantes) {
      for (const [nivel, gen] of Object.entries(v.gen)) {
        it(`${id} ${nivel}: la letra correcta señala el número pedido`, () => {
          for (let k = 0; k < 200; k++) {
            const e = gen()
            const dice = e.pregunta.match(/¿Dónde va el (.+)\?/)[1]
            const meta = valorDicho(dice)
            const [, desde, hasta] = e.visual.match(/Recta numérica de (\S+) a (\S+) con/)
            const xs = flechas(e.visual)
            expect(xs.length).toBe(e.ops.length)
            expect(e.ops.length).toBeGreaterThanOrEqual(2)
            expect(e.ops).toContain(e.correcta)
            const x = xs[e.ops.indexOf(e.correcta)]
            // Medio píxel de tolerancia: los tercios se guardan con tres decimales.
            expect(Math.abs(x - xDe(meta, valorDicho(desde), valorDicho(hasta)))).toBeLessThan(0.5)
            // Las flechas van de izquierda a derecha y no se pisan.
            for (let i = 1; i < xs.length; i++) expect(xs[i] - xs[i - 1]).toBeGreaterThan(8)
          }
        })
      }
    }
  }
})
