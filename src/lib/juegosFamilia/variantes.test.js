import { describe, it, expect } from 'vitest'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'
import { JUEGOS, armarRonda, juegosDe } from './generadores.js'
import { SEP, VARIANTES } from './variantes.js'

const NIVELES = ['N', 'P', 'L']

describe('más juegos por aprendizaje (dueño, 31-10-2026: 20 por área y curso)', () => {
  it('cada variante es de un aprendizaje con juego y tiene sus tres niveles', () => {
    const ids = new Set(APRENDIZAJES.map((a) => a.id))
    for (const [id, lista] of Object.entries(VARIANTES)) {
      expect(ids.has(id), id).toBe(true)
      expect(JUEGOS[id], id).toBeTruthy()
      const claves = lista.map((v) => v.clave)
      expect(new Set(claves).size, id).toBe(claves.length)
      for (const v of lista)
        for (const n of NIVELES) expect(typeof v.gen[n], `${id} ${v.clave}`).toBe('function')
    }
  })

  for (const [id, lista] of Object.entries(VARIANTES)) {
    for (const v of lista) {
      it(`${id} · ${v.nombre}: rondas justas`, () => {
        for (const n of NIVELES) {
          for (let k = 0; k < 25; k++) {
            const r = armarRonda(id, n, false, v.clave)
            expect(r.length, `${v.clave} ${n}`).toBe(6)
            for (const e of r) {
              if (e.tipo === 'ordena') {
                expect(e.items.length).toBeGreaterThanOrEqual(3)
                expect(new Set(e.items).size).toBe(e.items.length)
                expect([...e.items].sort()).toEqual(String(e.correcta).split(SEP).sort())
              } else {
                const ops = e.ops.map(String)
                expect(ops, `${v.clave} ${n} ${e.pregunta}`).toContain(String(e.correcta))
                expect(new Set(ops).size).toBe(ops.length)
                expect(ops.length).toBeGreaterThanOrEqual(2)
              }
            }
          }
        }
      })
    }
  }

  it.each([1, 2, 3, 4, 5, 6])('%i.° Matemática ya tiene 20 juegos', (grado) => {
    const mat = APRENDIZAJES.filter(
      (a) => a.nivel === 'Primaria' && a.grado === grado && a.area === 'mat',
    )
    expect(mat.reduce((s, a) => s + juegosDe(a.id).length, 0)).toBeGreaterThanOrEqual(20)
  })
})
