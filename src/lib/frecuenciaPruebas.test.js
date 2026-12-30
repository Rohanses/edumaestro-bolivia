import { describe, expect, it } from 'vitest'
import { frecuenciaDelPdc, pruebasDelPlan, yaHayPrueba } from './frecuenciaPruebas.js'

// Un PDC de 4 semanas: «Fracciones» dura dos semanas, luego dos temas.
const plan = (pruebas = 'tema') => ({
  porNumero: { 1: { formato_salida: { pruebas } } },
  avance: [
    {
      num: 1,
      semana: 1,
      tienePdc: true,
      contenido: 'Fracciones',
      fechas: ['2027-02-08', '2027-02-10'],
    },
    {
      num: 1,
      semana: 2,
      tienePdc: true,
      contenido: 'Fracciones',
      fechas: ['2027-02-15', '2027-02-17'],
    },
    {
      num: 1,
      semana: 3,
      tienePdc: true,
      contenido: 'Decimales',
      fechas: ['2027-02-22', '2027-02-24'],
    },
    {
      num: 1,
      semana: 4,
      tienePdc: true,
      contenido: 'Porcentajes',
      fechas: ['2027-03-01', '2027-03-03'],
    },
    { num: 2, semana: 1, tienePdc: false, contenido: '', fechas: ['2027-03-08'] },
  ],
})

describe('cada cuánto se toma prueba', () => {
  it('por tema: un tema de dos semanas lleva UNA prueba, al terminarlo', () => {
    const p = pruebasDelPlan(plan('tema'))
    expect(p.map((x) => [x.fecha, x.temas])).toEqual([
      ['2027-02-17', ['Fracciones']],
      ['2027-02-24', ['Decimales']],
      ['2027-03-03', ['Porcentajes']],
    ])
  })

  it('por semana: cuatro, en la última clase de cada semana', () => {
    expect(pruebasDelPlan(plan('semana')).map((x) => x.fecha)).toEqual([
      '2027-02-10',
      '2027-02-17',
      '2027-02-24',
      '2027-03-03',
    ])
  })

  it('al mes: una por PDC que cubre todos sus temas', () => {
    const [p] = pruebasDelPlan(plan('mes'))
    expect(p).toMatchObject({
      fecha: '2027-03-03',
      titulo: 'Prueba: Fracciones · Decimales · Porcentajes',
    })
  })

  it('sin elección no propone nada, y lo elegido en el Cuaderno manda sobre el PDC', () => {
    expect(pruebasDelPlan(plan(null))).toEqual([])
    expect(pruebasDelPlan(plan('tema'), { frecuencia: 'mes' })).toHaveLength(1)
    expect(frecuenciaDelPdc({ formato_salida: { pruebas: 'otra' } })).toBeNull()
  })

  it('un PDC sin armar no lleva pruebas', () => {
    expect(pruebasDelPlan(plan('semana')).every((x) => x.num === 1)).toBe(true)
  })

  it('no se propone de nuevo una prueba que ya existe esa fecha', () => {
    const trabajos = { c1: [{ id: 't1', fecha: '2027-02-17', prueba: { preguntas: [] } }] }
    expect(yaHayPrueba(trabajos, 'c1', '2027-02-17')).toBe(true)
    expect(yaHayPrueba(trabajos, 'c1', '2027-02-24')).toBe(false)
  })
})
