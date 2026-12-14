import { describe, expect, it } from 'vitest'
import {
  PREGUNTAS_PRUEBA,
  armarPractica,
  armarPrueba,
  capitalesAbiertas,
  conMedalla,
  conPractica,
  listaMedallas,
  medallaPor,
  mejorMedalla,
  pruebaAbierta,
  repetir,
} from './medallas.js'
import { CONTINENTES, continenteDe } from './pintaContinente.js'

describe('medallas del juego de mapas', () => {
  it('bronce con 6, plata con 8, oro con 10; menos de 6 no gana', () => {
    expect(medallaPor(5)).toBe(null)
    expect(medallaPor(6)).toBe('bronce')
    expect(medallaPor(7)).toBe('bronce')
    expect(medallaPor(8)).toBe('plata')
    expect(medallaPor(9)).toBe('plata')
    expect(medallaPor(10)).toBe('oro')
  })

  it('nunca pierde una medalla ganada: queda la mejor', () => {
    expect(mejorMedalla('oro', 'bronce')).toBe('oro')
    expect(mejorMedalla('bronce', 'plata')).toBe('plata')
    expect(mejorMedalla(null, 'bronce')).toBe('bronce')
    let m = conMedalla({}, 'sud', 'banderas', 'oro')
    m = conMedalla(m, 'sud', 'banderas', 'bronce')
    expect(m.sud.banderas).toBe('oro')
  })

  it('la prueba tiene 10 preguntas de su región, aun con regiones chicas', () => {
    for (const c of CONTINENTES) {
      const prueba = armarPrueba(c, 'banderas', 4)
      expect(prueba).toHaveLength(PREGUNTAS_PRUEBA)
      for (const q of prueba) {
        expect(c.paises).toContain(q.pais)
        expect(q.modo).not.toBe('capital')
        expect(q.ops.map((o) => o.cod)).toContain(q.pais.cod)
      }
    }
    expect(
      armarPrueba(continenteDe('bol'), 'capitales', 4).every((q) => q.modo === 'capital'),
    ).toBe(true)
  })

  it('la práctica pasa por todos los países una vez y repite los que falla', () => {
    const c = continenteDe('bol')
    const p = armarPractica(c, 3)
    expect(new Set(p.map((q) => q.pais.cod)).size).toBe(c.paises.length)
    const otra = repetir(p[0], c, 3)
    expect(otra.pais).toBe(p[0].pais)
    expect(otra.otraVez).toBe(true)
    // En 1.° y 2.° no se preguntan capitales (todavía no leen).
    expect(armarPractica(c, 1).some((q) => q.modo === 'capital')).toBe(false)
  })

  it('la prueba se abre con una práctica; capitales con oro en banderas desde 3.°', () => {
    let m = {}
    expect(pruebaAbierta(m, 'bol')).toBe(false)
    m = conPractica(m, 'bol')
    expect(pruebaAbierta(m, 'bol')).toBe(true)
    m = conMedalla(m, 'bol', 'banderas', 'plata')
    expect(capitalesAbiertas(m, 'bol', 4)).toBe(false)
    m = conMedalla(m, 'bol', 'banderas', 'oro')
    expect(capitalesAbiertas(m, 'bol', 4)).toBe(true)
    expect(capitalesAbiertas(m, 'bol', 2)).toBe(false)
    expect(listaMedallas(m, CONTINENTES)).toEqual([
      { region: continenteDe('bol'), tipo: 'banderas', medalla: 'oro' },
    ])
  })
})
