import { describe, expect, it } from 'vitest'
import { GEN } from './generadores.js'
import * as C from './contextos.js'

/**
 * Los problemas con escena (revisión 30-12-2026): ninguna escena en más del
 * 40 % de las preguntas, y las escenas con región cubren las cuatro.
 */
const PROBLEMAS = [
  ['mat-2-n-f0', 'P'],
  ['mat-2-n-f0', 'L'],
  ['mat-3-n-f1', 'L'],
  ['mat-4-n-f0', 'L'],
  ['mat-4-g-f1', 'L'],
  ['mat-5-n-f0', 'L'],
  ['mat-5-n-f1', 'L'],
  ['mat-5-g-f1', 'L'],
  ['mat-6-n-f0', 'L'],
  ['mat-6-n-f1', 'P'],
  ['mat-6-g-f0', 'P'],
  ['mat-6-g-f1', 'L'],
]
const escena = (t) =>
  String(t)
    .replace(/<[^>]+>/g, ' ')
    .replace(/[−-]?\d+([.,/]\d+)*/g, '#')
    .replace(/\s+/g, ' ')
    .trim()

describe('contextos de los problemas de Matemática', () => {
  it.each(PROBLEMAS)('%s %s no repite la misma escena en más del 40 %%', (id, n) => {
    const veces = new Map()
    let total = 0
    for (let k = 0; k < 400; k++) {
      const p = String(GEN[id][n](k).pregunta ?? '')
      // «3/4 + 1/2 = ?» o «2 m y 30 cm = ? cm» son cuentas, no escenas.
      if (p.split(' ').length < 6 || p.includes('= ?')) continue
      total++
      const e = escena(p)
      veces.set(e, (veces.get(e) ?? 0) + 1)
    }
    expect(total).toBeGreaterThan(50)
    expect(Math.max(...veces.values()) / total).toBeLessThanOrEqual(0.4)
  })

  it('las escenas con región traen altiplano, valles, llanos o Amazonía, y Chaco', () => {
    for (const lista of [C.VENTAS, C.VEHICULOS, C.ENVASES, C.PESADOS, C.POR_KILO, C.VIAJES]) {
      const r = new Set(lista.map((x) => (x.region === 'amazonia' ? 'llanos' : x.region)))
      expect([...r].sort()).toEqual(['altiplano', 'chaco', 'llanos', 'valles'])
    }
  })
})
