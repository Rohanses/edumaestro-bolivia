import { describe, it, expect } from 'vitest'
import { GEN, JUEGOS, LECTURAS_POR, armarRonda, nombreJuego } from './generadores.js'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'

const NIVELES = ['N', 'P', 'L']
const VECES = 40

describe('juegos del Espacio familia: cada juego es de un aprendizaje fundamental real', () => {
  it('todo id de JUEGOS existe en el Anexo 1 y tiene sus tres niveles', () => {
    const ids = new Set(APRENDIZAJES.map((a) => a.id))
    for (const id of Object.keys(JUEGOS)) {
      expect(ids.has(id), id).toBe(true)
      for (const n of NIVELES) {
        expect(Boolean(GEN[id]?.[n] || LECTURAS_POR[id]?.banco?.[n]?.length), `${id} ${n}`).toBe(
          true,
        )
        expect(nombreJuego(id, n), `${id} ${n}`).toBeTruthy()
      }
    }
  })

  it('expresión oral, producción de textos y fluidez nunca son juego (RM 0001/2026 Art. 52: a mano y en voz alta)', () => {
    expect(Object.keys(JUEGOS).filter((id) => /-(eo|pt|fl)-/.test(id))).toEqual([])
  })
})

describe('cada ronda es justa: la correcta está, las opciones no se repiten', () => {
  for (const id of Object.keys(JUEGOS)) {
    for (const n of NIVELES) {
      it(`${id} · ${n}`, () => {
        for (let v = 0; v < VECES; v++) {
          const ronda = armarRonda(id, n)
          expect(ronda.length).toBe(LECTURAS_POR[id] ? 3 : 6)
          if (!LECTURAS_POR[id]) {
            const claves = ronda.map((e) =>
              [e.pregunta, e.contexto, e.visual, e.serie, e.correcta].join('|'),
            )
            expect(new Set(claves).size).toBe(6)
          }
          for (const e of ronda) {
            const ops = e.ops.map(String)
            expect(ops).toContain(String(e.correcta))
            expect(new Set(ops).size).toBe(ops.length)
            expect(ops.length).toBeGreaterThanOrEqual(2)
          }
        }
      })
    }
  }

  it('el reto de 60 s trae 40 cálculos con la correcta entre las opciones', () => {
    const ronda = armarRonda('mat-3-n-f0', 'L', true)
    expect(ronda).toHaveLength(40)
    for (const e of ronda) expect(e.ops.map(String)).toContain(String(e.correcta))
  })
})

describe('multiplicación y división de 3.°: primero la operación, el material es la ayuda', () => {
  it('🌱 trae caramelos (dividir) y maple (multiplicar) que cuadran con la operación', () => {
    for (let v = 0; v < VECES; v++) {
      for (const e of armarRonda('mat-3-n-f0', 'N')) {
        expect(e.pregunta).toMatch(/[×÷]/)
        if (e.ayudaTipo === 'reparte') {
          expect(e.platos).toHaveLength(e.a)
          expect(e.resto).toBe(e.p)
          expect(e.a * e.correcta).toBe(e.p)
        } else {
          expect(e.ayudaTipo).toBe('maple')
          expect(e.f * e.c).toBe(e.correcta)
          expect(e.filas).toBe(0)
        }
      }
    }
  })

  it('3.° no pide más allá de la tabla del 9: división exacta, sin cuaderno', () => {
    for (let v = 0; v < VECES; v++) {
      for (const n of NIVELES) {
        for (const e of armarRonda('mat-3-n-f0', n)) {
          expect(e.a).toBeLessThanOrEqual(9)
          expect(e.b).toBeLessThanOrEqual(9)
          expect(e.p % e.a).toBe(0)
        }
      }
    }
  })

  it('las ayudas suben con el nivel: maple/caramelos → saltos → tabla', () => {
    const tipos = (n) => new Set(armarRonda('mat-3-n-f0', n).map((e) => e.ayudaTipo))
    expect([...tipos('N')].sort()).toEqual(['maple', 'reparte'])
    expect([...tipos('P')]).toEqual(['saltos'])
    expect([...tipos('L')]).toEqual(['tabla'])
  })
})
