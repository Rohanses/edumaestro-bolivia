import { describe, it, expect } from 'vitest'
import { JUEGOS, armarRonda, juegosDe } from './generadores.js'

// Dueño, 07-11-2026: «en las restas primero va el número mayor: a 90 puedo
// quitarle 30, pero si a 10 le quito 90 sale un número negativo». En Primaria
// los números negativos no son parte del Anexo 1, así que ninguna resta puede
// empezar por el número menor ni dar (o proponer) un resultado bajo cero.
// La excepción es la del propio Anexo 1: en 6.° «operaciones con números
// enteros» (mat-6-n-f1) los negativos SON el contenido (termómetro de Oruro).
// En «(2 + 6) × 2 − 8» lo que se resta no es al 2: sólo cuenta la resta suelta.
const RESTA = /(?<![\d,)×÷+−-]\s*)(\d+(?:,\d+)?)\s*[−-]\s*(\d+(?:,\d+)?)(?!\s*[×÷])/g
const ENTEROS = 'mat-6-n-f1'
const n = (t) => Number(String(t).replace(/\./g, '').replace(',', '.'))
const texto = (e) =>
  [e.pregunta, e.hablar, e.contexto, e.visual, e.pista].filter(Boolean).join(' \n ')

describe('las restas de Primaria van del número mayor al menor (dueño, 07-11-2026)', () => {
  const ids = Object.keys(JUEGOS).filter((id) => id.startsWith('mat-') && id !== ENTEROS)
  for (const id of ids)
    it(id, () => {
      for (const v of juegosDe(id))
        for (const nivel of ['N', 'P', 'L'])
          for (let k = 0; k < 15; k++)
            for (const e of armarRonda(id, nivel, false, v.clave)) {
              const t = texto(e).replace(/<[^>]+>/g, ' ')
              for (const [, a, b] of t.matchAll(RESTA))
                expect(
                  n(a),
                  `${id} ${v.clave} ${nivel}: ${t.slice(0, 140)}`,
                ).toBeGreaterThanOrEqual(n(b))
              const ops = e.tipo === 'ordena' ? [] : [e.correcta, ...(e.ops ?? [])]
              for (const o of ops) {
                const m = String(o).match(/^(Bs\.?\s*)?(−|-)\s*\d/)
                expect(
                  m,
                  `${id} ${v.clave} ${nivel}: opción negativa ${o} en «${e.pregunta}»`,
                ).toBeNull()
                if (typeof o === 'number')
                  expect(o, `${id} ${v.clave} ${nivel}: ${e.pregunta}`).toBeGreaterThanOrEqual(0)
              }
            }
    })
})
