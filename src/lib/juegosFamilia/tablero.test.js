import { describe, expect, it } from 'vitest'
import { TODOS_CIENCIA } from './porGrado/todos.js'
import { JUEGOS_SEC } from '../familiaSecundaria/juegosCartillaSec.js'
import { armarJuego } from './tablero.js'

/**
 * Dueño, 30-12-2026: «no quiero que sigan las preguntas vacías». Los juegos de
 * canastas, mapa, parejas y línea se juegan manipulando. Estas pruebas fijan que
 * cada uno arma una mesa que se puede terminar y que no hay respuestas ambiguas.
 */
const JUEGOS = [...TODOS_CIENCIA, ...JUEGOS_SEC]
const semilla = (n) => () => ((n = (n * 16807) % 2147483647) - 1) / 2147483646

describe('mesas para manipular', () => {
  const de = (m) => JUEGOS.filter((j) => m.includes(j.molde))

  it('canastas y mapa: cada mesa con 2 a 4 canastas y tarjetas que van en ellas', () => {
    const malos = []
    for (const j of de(['canastas', 'mapa']))
      for (let s = 1; s <= 5; s++) {
        const r = armarJuego(j, semilla(s))
        for (const m of r.pasos) {
          expect(m.tipo).toBe('clasifica')
          const textos = m.tarjetas.map((t) => t.texto)
          const ok =
            m.grupos.length >= 2 &&
            m.grupos.length <= 4 &&
            m.tarjetas.length >= 3 &&
            new Set(textos).size === textos.length &&
            m.tarjetas.every((t) => m.grupos.includes(t.grupo))
          if (!ok) malos.push(j.id)
        }
        expect(r.total).toBe(r.pasos.reduce((n, m) => n + m.tarjetas.length, 0))
      }
    expect([...new Set(malos)]).toEqual([])
  })

  it('parejas y dibujo: cada mesa con 3 a 5 parejas, sin dos iguales de un lado', () => {
    const malos = []
    for (const j of de(['parejas', 'dibujo']))
      for (let s = 1; s <= 5; s++)
        for (const m of armarJuego(j, semilla(s)).pasos) {
          expect(m.tipo).toBe('une')
          const a = m.izq.map((t) => t.texto)
          const b = m.der.map((t) => t.texto)
          const ok =
            a.length >= 3 &&
            a.length <= 5 &&
            new Set(a).size === a.length &&
            new Set(b).size === b.length
          if (!ok) malos.push(j.id)
        }
    expect([...new Set(malos)]).toEqual([])
  })

  it('línea: sólo secuencias para armar, ninguna pregunta de opción', () => {
    for (const j of de(['linea'])) {
      const r = armarJuego(j, semilla(3))
      expect(r.pasos.length).toBeGreaterThan(0)
      expect(r.pasos.every((p) => p.tipo === 'orden')).toBe(true)
    }
  })
})
