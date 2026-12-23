// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
// Cada nivel se registra al cargarse: en la app lo hace su pantalla.
import './cartillaPrimaria.js'
import './cartillaSecundaria.js'
import {
  avanceTema,
  leerJugados,
  marcarJugado,
  resolverJuego,
  temasDe,
  trimestreDe,
} from './cartilla.js'
import { CARTILLA } from './cartillaPrimaria.js'
import { juegosDe } from './generadores.js'
import { juegosDelPatio } from './patio.js'
import { APRENDIZAJES } from '../familiaAprendizajesIndice.js'

const GRADOS = [1, 2, 3, 4, 5, 6]

describe('la cartilla de 1.° a 6.° de Primaria', () => {
  it('tiene tres trimestres por materia y 139 temas en total (59 de 1.° a 3.° y 80 de 4.° a 6.°), como los planes', () => {
    let temas = 0
    for (const g of GRADOS)
      for (const area of ['mat', 'cyl']) {
        expect(CARTILLA[g][area]).toHaveLength(3)
        temas += CARTILLA[g][area].flat().length
      }
    expect(temas).toBe(139)
  })

  it('cada juego que ya existe se abre: ninguno quedó con un nombre roto', () => {
    for (const g of GRADOS)
      for (const area of ['mat', 'cyl'])
        for (const t of CARTILLA[g][area].flat())
          for (const j of t.juegos)
            if (Array.isArray(j)) expect(resolverJuego(j, g), `${g}.° ${j}`).not.toBeNull()
  })

  it('pone TODOS los juegos del grado (camino y patio) en algún tema', () => {
    for (const g of GRADOS) {
      const usados = new Set(
        ['mat', 'cyl'].flatMap((area) =>
          temasDe(g, area)
            .flat()
            .flatMap((t) => t.juegos.filter((j) => !j.pronto).map((j) => j.clave)),
        ),
      )
      const todos = [
        ...APRENDIZAJES.filter((a) => a.nivel === 'Primaria' && a.grado === g).flatMap((a) =>
          juegosDe(a.id).map((j) => `${a.id}:${j.clave ?? ''}`),
        ),
        ...juegosDelPatio(g)
          .filter((j) => j.listo && j.aprendizaje)
          .map((j) => `patio:${j.id}`),
      ]
      expect(todos.filter((k) => !usados.has(k))).toEqual([])
    }
  })

  it('nunca usa un juego de otro grado: movería la escalera de otro curso', () => {
    for (const g of GRADOS)
      for (const area of ['mat', 'cyl'])
        for (const t of temasDe(g, area).flat())
          for (const j of t.juegos.filter((x) => !x.pronto))
            expect(Number(j.aprendizaje.split('-')[1])).toBe(g)
  })

  it('cada tema tiene algo: juegos listos o los nuevos que vienen', () => {
    for (const g of GRADOS)
      for (const area of ['mat', 'cyl'])
        for (const t of temasDe(g, area).flat()) {
          expect(t.titulo).toBeTruthy()
          expect(t.juegos.length).toBeGreaterThan(0)
        }
  })

  it('numera los temas de corrido en el año, como el texto', () => {
    const t = temasDe(2, 'cyl')
    expect(t[0][0].n).toBe(1)
    expect(t[1][0].n).toBe(t[0].length + 1)
    expect(t[2].at(-1).n).toBe(t.flat().length)
  })
})

describe('trimestre del calendario escolar boliviano', () => {
  it('febrero-mayo 1.°, junio-agosto 2.°, septiembre-diciembre 3.°', () => {
    expect(trimestreDe('2027-01-20')).toBe(1)
    expect(trimestreDe('2027-03-10')).toBe(1)
    expect(trimestreDe('2027-05-31')).toBe(1)
    expect(trimestreDe('2027-06-01')).toBe(2)
    expect(trimestreDe('2027-08-30')).toBe(2)
    expect(trimestreDe('2027-09-01')).toBe(3)
    expect(trimestreDe('2026-12-19')).toBe(3)
  })
})

describe('medalla del tema', () => {
  beforeEach(() => localStorage.clear())

  it('sale al jugar cada juego listo del tema; los «muy pronto» no cuentan', () => {
    const tema = temasDe(1, 'mat')[1].find((t) => t.titulo === 'Sumo y resto')
    let jug = leerJugados('h1')
    expect(avanceTema(tema, jug).medalla).toBe(false)
    for (const j of tema.juegos) marcarJugado('h1', j.clave)
    jug = leerJugados('h1')
    expect(avanceTema(tema, jug)).toMatchObject({ medalla: true, hechos: tema.juegos.length })
  })

  it('un tema sólo con juegos nuevos todavía no da medalla', () => {
    const tema = temasDe(1, 'mat')[1].find((t) => t.titulo === 'Primero, segundo, tercero')
    expect(avanceTema(tema, new Set()).medalla).toBe(false)
  })
})
