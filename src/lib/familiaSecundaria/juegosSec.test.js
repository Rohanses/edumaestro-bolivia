import { describe, expect, it } from 'vitest'
import { CAPACIDADES_FAMILIA, tramoDe } from './capacidades.js'
import { armarRonda, juegosCap } from './rondasSecundaria.js'

// Dueño, 31-10-2026: «20 juegos por área y curso». En Secundaria la Estrategia
// trabaja por capacidad, no por año: 20 juegos por capacidad que se juega, con
// dificultad por tramo (1.° a 3.° y 4.° a 6.°).
const DE_JUEGO = CAPACIDADES_FAMILIA.filter((c) => c.modo === 'juego')

describe('juegos de Secundaria', () => {
  it('cada capacidad que se juega tiene 20 juegos con nombres distintos', () => {
    for (const c of DE_JUEGO) {
      const lista = juegosCap(c.id)
      expect(lista.length, c.id).toBeGreaterThanOrEqual(20)
      expect(new Set(lista.map((x) => x.nombre)).size).toBe(lista.length)
    }
  })

  it('las capacidades en casa no tienen juegos', () => {
    for (const c of CAPACIDADES_FAMILIA.filter((x) => x.modo !== 'juego')) {
      expect(juegosCap(c.id)).toEqual([])
    }
  })

  it('el tramo separa 1.° a 3.° de 4.° a 6.°', () => {
    expect([1, 2, 3, 4, 5, 6].map(tramoDe).join('')).toBe('aaabbb')
  })

  const casos = DE_JUEGO.flatMap((c) =>
    juegosCap(c.id)
      .filter((x) => x.clave)
      .flatMap((x) => [1, 4].flatMap((g) => ['N', 'P', 'L'].map((n) => [c.id, x.clave, g, n]))),
  )
  it.each(casos)('%s · %s · %s.° · %s: seis preguntas bien armadas', (id, clave, grado, nivel) => {
    for (let vez = 0; vez < 5; vez++) {
      const r = armarRonda(id, nivel, { variante: clave, grado })
      expect(r).toHaveLength(6)
      expect(new Set(r.map((e) => e.origen)).size).toBe(6)
      for (const e of r) {
        expect(e.pregunta).toBeTruthy()
        expect(e.pista).toBeTruthy()
        expect(e.como).toBeTruthy()
        expect(e.ops).toContain(e.correcta)
        expect(new Set(e.ops).size).toBe(e.ops.length)
        expect(e.ops.length).toBeGreaterThanOrEqual(3)
        if (e.tipo === 'lectura') expect(e.titulo).toBeTruthy()
      }
    }
  })
})
