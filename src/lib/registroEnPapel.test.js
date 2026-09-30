import { describe, expect, it } from 'vitest'
import {
  combinarCasillas,
  cuantasCasillas,
  leerNotas,
  ponerCasilla,
  problemaDeCasilla,
  valorDeCasilla,
  autoevaluacionDesdeFicha,
  tablaFicha,
} from './registroEnPapel.js'

describe('pasar el registro de papel: las casillas', () => {
  it('una casilla acepta una nota o varias, y las promedia', () => {
    expect(valorDeCasilla('35', 'saber:0')).toBe(35)
    expect(valorDeCasilla('35 40 38', 'saber:0')).toBe(38) // 37,67
    expect(valorDeCasilla('7,5 8', 'ser:0')).toBe(8) // coma decimal: 7,75
    expect(leerNotas('30;40/ 45').notas).toEqual([30, 40, 45])
    expect(valorDeCasilla('', 'hacer:1')).toBeNull()
  })

  it('cada casilla se califica sobre su dimensión (RM 0001/2026)', () => {
    expect(problemaDeCasilla('46', 'saber:0')).toMatch(/pasa de 45/)
    expect(problemaDeCasilla('41', 'hacer:2')).toMatch(/pasa de 40/)
    expect(problemaDeCasilla('11', 'participacion')).toMatch(/pasa de 10/)
    expect(problemaDeCasilla('6', 'auto')).toMatch(/pasa de 5/)
    expect(problemaDeCasilla('3x', 'saber:0')).toMatch(/no es una nota/)
    // Una casilla mal escrita no cuenta, en vez de colar un número raro.
    expect(valorDeCasilla('46', 'saber:0')).toBeNull()
  })

  it('el registro trae al menos 2 casillas de Ser y 5 de Saber y Hacer, o las de los criterios', () => {
    expect(cuantasCasillas(null)).toEqual({ ser: 2, saber: 5, hacer: 5 })
    const criterios = { ser: ['a', 'b', 'c'], saber: [], hacer: Array(7).fill('x') }
    expect(cuantasCasillas(criterios)).toEqual({ ser: 3, saber: 5, hacer: 7 })
  })

  it('escribir una casilla no toca las demás, y vaciarla la borra', () => {
    let c = ponerCasilla(
      {},
      { cursoId: 'c', periodoId: 't3', clave: 'e1', campo: 'saber:0', texto: '40' },
    )
    c = ponerCasilla(c, {
      cursoId: 'c',
      periodoId: 't3',
      clave: 'e1',
      campo: 'hacer:0',
      texto: ' 35 ',
    })
    // El espacio del final se queda: es el que separa la nota siguiente.
    expect(c.c.t3.e1).toEqual({ 'saber:0': '40', 'hacer:0': '35 ' })
    c = ponerCasilla(c, { cursoId: 'c', periodoId: 't3', clave: 'e1', campo: 'saber:0', texto: '' })
    expect(c.c.t3.e1).toEqual({ 'hacer:0': '35 ' })
  })
})

describe('el registro oficial con lo del papel', () => {
  it('saca los promedios por dimensión y la nota trimestral', () => {
    const manual = {
      participacion: '9',
      'ser:0': '10',
      'saber:0': '40',
      'saber:1': '35 45', // 40
      'hacer:0': '36',
      auto: '5',
    }
    const r = combinarCasillas({ auto: null, manual, asistencia: 8 })
    expect(r.saber).toEqual({ 0: 40, 1: 40 })
    expect(r.promedio).toEqual({ ser: 9, saber: 40, hacer: 36 }) // Ser: 8, 9, 10
    expect(r.nota).toBe(9 + 40 + 36 + 5)
  })

  it('sin Participación el promedio del Ser queda a mano y no hay nota trimestral', () => {
    const r = combinarCasillas({
      auto: null,
      manual: { 'saber:0': '40', 'hacer:0': '30', auto: '5' },
      asistencia: 10,
    })
    expect(r.promedio.ser).toBeNull()
    expect(r.nota).toBeNull()
  })

  it('con el Ser de las clases no hace falta escribir la Participación', () => {
    const auto = { ser: { 0: 8, 1: 10 }, saber: { 0: 40 }, hacer: { 0: 36 }, promedio: {} }
    const r = combinarCasillas({ auto, manual: { auto: '5' }, asistencia: 9 })
    expect(r.promedio.ser).toBe(9) // 9, 8, 10
    expect(r.nota).toBe(9 + 40 + 36 + 5)
  })

  it('lo de las clases y lo del papel en la misma casilla se promedian juntos', () => {
    const auto = { ser: {}, saber: { 0: 45 }, hacer: {}, promedio: {} }
    const r = combinarCasillas({ auto, manual: { 'saber:0': '35' } })
    expect(r.saber[0]).toBe(40)
  })

  it('una casilla mal escrita no entra a la cuenta', () => {
    const r = combinarCasillas({ auto: null, manual: { 'saber:0': '40', 'saber:1': '99' } })
    expect(r.saber).toEqual({ 0: 40 })
    expect(r.promedio.saber).toBe(40)
  })
})

describe('la autoevaluación desde la ficha del estudiante', () => {
  it('2 por «Siempre» y 1 por «A veces», de 12 a 5 puntos', () => {
    expect(autoevaluacionDesdeFicha(12)).toBe(5)
    expect(autoevaluacionDesdeFicha(11)).toBe(5)
    expect(autoevaluacionDesdeFicha(9)).toBe(4)
    expect(autoevaluacionDesdeFicha(6)).toBe(3)
    expect(autoevaluacionDesdeFicha(0)).toBe(0)
    expect(autoevaluacionDesdeFicha(40)).toBe(5)
  })

  it('la tabla para el maestro cubre de 0 a 12 sin huecos', () => {
    const tabla = tablaFicha()
    expect(tabla[0]).toEqual({ nota: 5, desde: 11, hasta: 12 })
    expect(tabla.at(-1)).toEqual({ nota: 0, desde: 0, hasta: 1 })
    expect(tabla.reduce((t, x) => t + x.hasta - x.desde + 1, 0)).toBe(13)
  })
})
