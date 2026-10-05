// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { cuantosDelPlan, cuantosPreferido, recordarCuantos } from './temasPorPdc.js'
import { mapaTemasDelPlan, temasDeArea } from './temasSugeridos.js'
import { preseleccionar } from './multigradoSugerencias.js'
import { tablaIntegracion } from './multigradoDiferenciacion.js'

afterEach(() => localStorage.clear())

const doce = Array.from({ length: 12 }, (_, i) => ({ id: `c${i + 1}`, titulo: `Tema ${i + 1}` }))
const ids = (lista) => (lista ?? []).map((t) => t.id)

describe('cuántos temas avanza el maestro en un PDC', () => {
  it('por defecto 4; el equipo recuerda la última elección', () => {
    expect(cuantosPreferido()).toBe(4)
    recordarCuantos(2)
    expect(cuantosPreferido()).toBe(2)
    expect(cuantosDelPlan({})).toBe(2)
    expect(cuantosDelPlan({ temasPorPdc: 3 })).toBe(3)
  })

  it('con 2 por PDC, el PDC 2 sugiere el 3.º y el 4.º tema', () => {
    const area = { area: 'Matemática' }
    expect(ids(mapaTemasDelPlan([area], { Matemática: doce }, 2, 1).Matemática)).toEqual([
      'c1',
      'c2',
    ])
    expect(ids(mapaTemasDelPlan([area], { Matemática: doce }, 2, 2).Matemática)).toEqual([
      'c3',
      'c4',
    ])
  })

  it('lo elegido a mano no se recorta con la cantidad sugerida', () => {
    const propios = doce.slice(0, 4)
    const { temas } = temasDeArea({ area: 'Matemática', temas: propios }, doce, 2, 1)
    expect(ids(temas)).toEqual(['c1', 'c2', 'c3', 'c4'])
  })

  it('multigrado: la preselección usa la cantidad y la cambia si cambia', () => {
    const catalogo = { Matemática: { '1°': doce } }
    const [con4] = preseleccionar([{ area: 'Matemática' }], catalogo, 1, 4)
    const [con2] = preseleccionar([con4], catalogo, 1, 2)
    expect(ids(con4.temasPorAnio['1°'])).toHaveLength(4)
    expect(ids(con2.temasPorAnio['1°'])).toEqual(['c1', 'c2'])
  })

  it('multigrado: con 2 temas las 4 semanas de la integración se reparten, sin guiones', () => {
    const areas = [{ area: 'Matemática', temasPorAnio: { '1°': doce.slice(0, 2) } }]
    const columnas = [{ etiqueta: '1°', anios: ['1°'] }]
    const filas = tablaIntegracion(areas, columnas, 4).map((s) => s.filas[0].porColumna['1°'])
    expect(filas).toEqual(['Tema 1', 'Tema 1', 'Tema 2', 'Tema 2'])
  })
})
