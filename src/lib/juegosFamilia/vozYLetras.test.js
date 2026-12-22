import { describe, expect, it } from 'vitest'
import { VOZ_Y_LETRAS, armarVoz } from './vozYLetras.js'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'
import { modoDe } from './escalera.js'

describe('juegos de hablar, leer en voz alta y escribir', () => {
  it('cada uno suma a expresión oral, fluidez o producción de textos de SU grado', () => {
    for (const j of VOZ_Y_LETRAS) {
      const a = APRENDIZAJES.find((x) => x.id === j.aprendizaje)
      expect(a, j.id).toBeTruthy()
      expect(a.grado, j.id).toBe(j.grado)
      expect(j.aprendizaje, j.id).toMatch(/^cyl-\d-(eo|fl|pt)-/)
    }
  })

  it('esos aprendizajes siguen «en casa»: el celular no los califica (Art. 52)', () => {
    for (const j of VOZ_Y_LETRAS) expect(modoDe(j.aprendizaje), j.id).toBe('casa')
  })

  it('siempre dice a la mamá o al papá en qué fijarse', () => {
    for (const j of VOZ_Y_LETRAS) expect(j.escuchar.length, j.id).toBeGreaterThan(0)
  })

  it('no repite ids', () => {
    expect(new Set(VOZ_Y_LETRAS.map((j) => j.id)).size).toBe(VOZ_Y_LETRAS.length)
  })

  it('cada molde arma algo jugable', () => {
    for (const j of VOZ_Y_LETRAS)
      for (let k = 0; k < 20; k++) {
        const m = armarVoz(j)
        if (j.molde === 'grabar') expect(m.guia.length, j.id).toBeGreaterThan(1)
        if (j.molde === 'leerVoz') {
          expect(m.items.length).toBe(5)
          for (const it of m.items) {
            expect(it.ops).toContain(it.dibujo)
            expect(new Set(it.ops).size, `${j.id} ${it.leer}`).toBe(it.ops.length)
          }
        }
        if (j.molde === 'ordenar') {
          expect([...m.mezcla].sort()).toEqual(m.partes.map((_, i) => i))
          expect(
            m.mezcla.every((x, i) => x === i),
            `${j.id} salió ya ordenado`,
          ).toBe(false)
        }
        if (j.molde === 'completar')
          for (const l of m.lineas) {
            expect(l.ops).toContain(l.ok)
            expect(new Set(l.ops).size, `${j.id} ${l.texto}`).toBe(l.ops.length)
          }
      }
  })

  it('los moldes de escribir piden copiar en el cuaderno', () => {
    for (const j of VOZ_Y_LETRAS.filter((x) => ['ordenar', 'completar'].includes(x.molde)))
      expect(j.escribir, j.id).toMatch(/cuaderno|hoja/)
  })
})
