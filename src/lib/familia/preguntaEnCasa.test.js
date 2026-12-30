import { describe, expect, it } from 'vitest'
import {
  PREGUNTAS_EN_CASA,
  conversada,
  marcarConversada,
  preguntaDeLaSemana,
} from './preguntaEnCasa.js'

describe('pregunta en casa de la semana (Secundaria)', () => {
  it('alcanza para todas las semanas del año sin repetir', () => {
    expect(PREGUNTAS_EN_CASA.length).toBeGreaterThanOrEqual(52)
    expect(new Set(PREGUNTAS_EN_CASA.map((p) => p.pregunta)).size).toBe(PREGUNTAS_EN_CASA.length)
  })

  it('no repite la misma materia dos semanas seguidas', () => {
    PREGUNTAS_EN_CASA.forEach((p, i) => {
      const sig = PREGUNTAS_EN_CASA[(i + 1) % PREGUNTAS_EN_CASA.length]
      expect(sig.area).not.toBe(p.area)
    })
  })

  it('cada pregunta trae una pista para el papá o la mamá', () => {
    for (const p of PREGUNTAS_EN_CASA) {
      expect(p.pregunta).toMatch(/\?$/)
      expect(p.pista.length).toBeGreaterThan(20)
    }
  })

  it('la misma pregunta toda la semana; cambia la siguiente', () => {
    const a = preguntaDeLaSemana(new Date(2027, 2, 1))
    expect(preguntaDeLaSemana(new Date(2027, 2, 3)).pregunta).toBe(a.pregunta)
    expect(preguntaDeLaSemana(new Date(2027, 2, 9)).pregunta).not.toBe(a.pregunta)
  })

  it('la marca es por hijo y por semana', () => {
    const m = new Map()
    const al = {
      getItem: (k) => m.get(k) ?? null,
      setItem: (k, v) => m.set(k, v),
      removeItem: (k) => m.delete(k),
    }
    marcarConversada('h1', '2027-S9', true, al)
    expect(conversada('h1', '2027-S9', al)).toBe(true)
    expect(conversada('h2', '2027-S9', al)).toBe(false)
    expect(conversada('h1', '2027-S10', al)).toBe(false)
    marcarConversada('h1', '2027-S9', false, al)
    expect(conversada('h1', '2027-S9', al)).toBe(false)
  })
})
