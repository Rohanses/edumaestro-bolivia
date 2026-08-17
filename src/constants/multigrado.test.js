import { describe, it, expect } from 'vitest'
import { NUCLEOS_SUGERIDOS } from './multigrado.js'

const todos = NUCLEOS_SUGERIDOS.flatMap((g) => g.ejemplos)

describe('NUCLEOS_SUGERIDOS', () => {
  it('tiene categorías con ejemplos, sin grupos vacíos', () => {
    expect(NUCLEOS_SUGERIDOS.length).toBeGreaterThanOrEqual(4)
    for (const g of NUCLEOS_SUGERIDOS) {
      expect(g.categoria.trim()).not.toBe('')
      expect(g.ejemplos.length).toBeGreaterThan(0)
    }
  })

  it('no repite ejemplos ni categorías', () => {
    expect(new Set(todos).size).toBe(todos.length)
    const cats = NUCLEOS_SUGERIDOS.map((g) => g.categoria)
    expect(new Set(cats).size).toBe(cats.length)
  })

  // Forma "sustantivo concreto + qué se hace con él": los dos puntos separan el
  // objeto de la acción. Un ejemplo sin acción es un título, no un núcleo.
  it('cada ejemplo declara qué se hace, no sólo de qué trata', () => {
    for (const ej of todos) {
      expect(ej, `«${ej}» no separa objeto y acción con ":"`).toContain(':')
      const [objeto, accion] = ej.split(':')
      expect(objeto.trim().length, `«${ej}» sin objeto`).toBeGreaterThan(3)
      expect(accion.trim().length, `«${ej}» sin acción`).toBeGreaterThan(10)
    }
  })

  it('ninguno es un tema suelto de una sola materia', () => {
    // Los contraejemplos de la guía: temas de un año disfrazados de núcleo.
    const temasSueltos = /^(las vocales|la suma|la resta|el respeto|los números)\b/i
    for (const ej of todos) {
      expect(temasSueltos.test(ej), `«${ej}» parece un tema, no un núcleo`).toBe(false)
    }
  })

  it('entran en el campo sin desbordar la UI', () => {
    for (const ej of todos) {
      expect(ej.length, `«${ej}» es demasiado largo`).toBeLessThanOrEqual(90)
    }
  })

  // La RM 0001/2026 hizo que el PDC absorbiera la intencionalidad del Plan de
  // Convivencia Pacífica y Armónica: tiene que haber por dónde entrarle.
  it('incluye una categoría de convivencia', () => {
    const cats = NUCLEOS_SUGERIDOS.map((g) => g.categoria.toLowerCase())
    expect(cats.some((c) => c.includes('convivencia'))).toBe(true)
  })

  it('el ejemplo del placeholder está entre las sugerencias', () => {
    // Si se cambia uno sin el otro, la ayuda y las sugerencias se contradicen.
    expect(todos).toContain('El agua que usamos: conocerla, medirla y cuidarla')
  })
})
