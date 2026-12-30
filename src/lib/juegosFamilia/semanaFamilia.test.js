// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import {
  anotarJuego,
  anotarPrueba,
  chispasDeLaSemana,
  diasDeLaSemana,
  lunesDe,
  resumenSemana,
  textoWhatsApp,
} from './semanaFamilia.js'

// Semana del lunes 4 al domingo 10 de enero de 2027.
const MIE = '2027-01-06'

describe('«La semana de…» para papá y mamá (paquete CHISPA, parte 5)', () => {
  beforeEach(() => localStorage.clear())

  it('la semana va de lunes a domingo', () => {
    expect(lunesDe(MIE)).toBe('2027-01-04')
    expect(lunesDe('2027-01-10')).toBe('2027-01-04')
    expect(lunesDe('2027-01-04')).toBe('2027-01-04')
    expect(diasDeLaSemana(MIE)).toEqual([
      '2027-01-04',
      '2027-01-05',
      '2027-01-06',
      '2027-01-07',
      '2027-01-08',
      '2027-01-09',
      '2027-01-10',
    ])
  })

  it('junta los días de la cuenta (camino) y los del diario (cartilla), sin contar dos veces', () => {
    const prog = {
      'mat-3-n-f0': {
        historial: [
          { fecha: '2027-01-04', solo: 3 },
          { fecha: '2027-01-05', solo: 2 },
          { fecha: '2027-01-05', casa: true }, // actividad en casa: no es un juego
          { fecha: '2026-12-30', solo: 3 }, // semana pasada
        ],
      },
    }
    // Un juego del camino jugado desde la cartilla deja también su ronda: no suma aparte.
    anotarJuego('h1', 'mat-3-n-f0:vecinos', '2027-01-05')
    anotarJuego('h1', 'patio:geoplano', '2027-01-07')
    anotarJuego('h1', 'patio:geoplano', '2027-01-07') // repetir cuenta
    // Las marcas de medalla y del reto no son juegos.
    anotarJuego('h1', 'saber:pri:3:mat:2:oro', '2027-01-07')
    anotarJuego('h1', 'reto:vac27:2027-01-07', '2027-01-07')
    const r = resumenSemana('h1', prog, MIE)
    expect(r.dias).toEqual([true, true, false, true, false, false, false])
    expect(r.diasJugados).toBe(3)
    expect(r.juegos).toBe(4) // 2 rondas del camino + 2 del patio
  })

  it('medallas de la semana (la mejor por tema) y lo que más le cuesta', () => {
    const v = { area: 'cn', tri: 1, abierto: 3 }
    anotarPrueba(
      'h1',
      { clave: 'k1', tema: 'Agudo y grave', aciertos: 10, total: 10, medalla: 'oro' },
      MIE,
    )
    anotarPrueba(
      'h1',
      { clave: 'k2', tema: 'Normas', aciertos: 6, total: 10, medalla: 'bronce' },
      MIE,
    )
    anotarPrueba(
      'h1',
      { clave: 'k2', tema: 'Normas', aciertos: 8, total: 10, medalla: 'plata' },
      MIE,
    )
    anotarPrueba(
      'h1',
      { clave: 'k3', tema: 'Pisos ecológicos', aciertos: 5, total: 10, medalla: null, vista: v },
      MIE,
    )
    const r = resumenSemana('h1', {}, MIE)
    expect(r.medallas.map((m) => [m.medalla, m.tema])).toEqual([
      ['oro', 'Agudo y grave'],
      ['plata', 'Normas'],
    ])
    expect(r.cuesta).toMatchObject({ tema: 'Pisos ecológicos', aciertos: 5, total: 10, vista: v })
  })

  it('con todo en oro no inventa una dificultad', () => {
    anotarPrueba('h1', { clave: 'k1', tema: 'A', aciertos: 10, total: 10, medalla: 'oro' }, MIE)
    expect(resumenSemana('h1', {}, MIE).cuesta).toBeNull()
  })

  it('lo de otra semana no entra', () => {
    anotarPrueba('h1', { clave: 'k1', tema: 'A', aciertos: 3, total: 10 }, '2026-12-30')
    anotarJuego('h1', 'patio:geoplano', '2026-12-30')
    const r = resumenSemana('h1', {}, MIE)
    expect(r.juegos).toBe(0)
    expect(r.cuesta).toBeNull()
    expect(r.diasJugados).toBe(0)
  })

  it('las chispas de la semana cuentan desde la primera vez que se mira la semana', () => {
    expect(chispasDeLaSemana('h1', 100, '2027-01-04')).toBe(0)
    expect(chispasDeLaSemana('h1', 130, MIE)).toBe(30)
    // Semana nueva: vuelve a cero.
    expect(chispasDeLaSemana('h1', 140, '2027-01-11')).toBe(0)
  })

  it('el texto de WhatsApp dice lo de la semana', () => {
    anotarJuego('h1', 'patio:geoplano', MIE)
    anotarPrueba(
      'h1',
      { clave: 'k1', tema: 'Agudo y grave', aciertos: 10, total: 10, medalla: 'oro' },
      MIE,
    )
    anotarPrueba('h1', { clave: 'k3', tema: 'Pisos ecológicos', aciertos: 5, total: 10 }, MIE)
    const t = textoWhatsApp('Ana', resumenSemana('h1', {}, MIE), 30)
    expect(t).toContain('La semana de Ana')
    expect(t).toContain('Jugó 1 de 7 días · 1 juego')
    expect(t).toContain('30 chispas')
    expect(t).toContain('🥇 Oro en «Agudo y grave»')
    expect(t).toContain('Le cuesta: Pisos ecológicos (5 de 10)')
    expect(t).toContain('chispa.pdcfaster.com')
    expect(textoWhatsApp('Ana', resumenSemana('h2', {}, MIE), 0)).toContain('todavía no jugó')
  })
})
