import { describe, expect, it } from 'vitest'
import {
  pdcsParaEvaluar,
  ponerSugeridas,
  temaDeLaPrueba,
  temaDelPdc,
} from './preguntasSugeridas.js'
import { crearPrueba } from './pruebasBurbujas.js'

const tramo = (num, semana, fechas, contenido) => ({
  num,
  semana,
  fechas,
  tienePdc: true,
  contenido,
  descripcion: `Descripción de ${contenido}`,
})

const plan = {
  avance: [
    tramo(1, 1, ['2026-02-02'], 'Números naturales'),
    tramo(1, 2, ['2026-02-09'], 'Fracciones'),
    tramo(2, 1, ['2026-03-02'], 'Fracciones equivalentes'),
    tramo(2, 2, ['2026-03-09'], 'Fracciones equivalentes'),
    tramo(2, 3, ['2026-03-16'], 'Suma de fracciones'),
    tramo(2, 4, ['2026-03-23'], 'Resta de fracciones'),
  ],
  criterios: {
    ser: [],
    saber: [
      { num: 1, texto: 'Reconoce los números naturales' },
      { num: 2, texto: 'Identifica fracciones equivalentes' },
      { num: 2, texto: 'Resuelve sumas de fracciones' },
    ],
    hacer: [],
  },
  porPdc: { 1: { saber: [0] }, 2: { saber: [1, 2] }, 3: { saber: [] } },
}

describe('de qué trata una prueba según el PDC', () => {
  it('cubre lo avanzado del PDC hasta la semana de la prueba, sin repetir contenidos', () => {
    const t = temaDeLaPrueba({ t1: plan }, '2026-03-16')
    expect(t).toMatchObject({ num: 2, semana: 3 })
    expect(t.contenidos.map((c) => c.titulo)).toEqual([
      'Fracciones equivalentes',
      'Suma de fracciones',
    ])
  })

  it('trae sólo los criterios de SABER de ese PDC', () => {
    expect(temaDeLaPrueba({ t1: plan }, '2026-03-23').criterios).toEqual([
      'Identifica fracciones equivalentes',
      'Resuelve sumas de fracciones',
    ])
  })

  it('una fecha sin PDC armado no inventa tema', () => {
    expect(temaDeLaPrueba({ t1: plan }, '2026-05-04')).toBeNull()
    const vacio = { ...plan, avance: plan.avance.map((t) => ({ ...t, tienePdc: false })) }
    expect(temaDeLaPrueba({ t1: vacio }, '2026-03-16')).toBeNull()
  })
})

describe('elegir qué PDC evalúa la prueba (12-11-2026)', () => {
  it('ofrece los PDC con contenido de cada trimestre, con su nombre', () => {
    expect(pdcsParaEvaluar({ t1: plan }, [{ id: 't1', label: 'Primer trimestre' }])).toEqual([
      { periodoId: 't1', num: 1, semanas: 2, etiqueta: 'Primer trimestre · PDC 1' },
      { periodoId: 't1', num: 2, semanas: 4, etiqueta: 'Primer trimestre · PDC 2' },
    ])
  })

  it('el PDC elegido manda, aunque la fecha de la prueba caiga en otro', () => {
    const t = temaDelPdc({ t1: plan }, { periodoId: 't1', num: 1 })
    expect(t).toMatchObject({ num: 1, semana: 2 })
    expect(t.contenidos.map((c) => c.titulo)).toEqual(['Números naturales', 'Fracciones'])
    expect(t.criterios).toEqual(['Reconoce los números naturales'])
  })

  it('hasta la semana que diga el maestro', () => {
    const t = temaDelPdc({ t1: plan }, { periodoId: 't1', num: 2, hasta: 1 })
    expect(t.contenidos.map((c) => c.titulo)).toEqual(['Fracciones equivalentes'])
    expect(temaDelPdc({ t1: plan }, { periodoId: 't1', num: 3 })).toBeNull()
  })
})

describe('poner las preguntas sugeridas en la clave', () => {
  const prueba = crearPrueba({}, 'c1', { titulo: 'P', fecha: '2026-03-23', preguntas: 10 }).trabajos
    .c1[0].prueba

  it('reemplaza las preguntas y deja la clave lista para imprimir', () => {
    const nueva = ponerSugeridas(prueba, [
      { texto: '¿1/2 equivale a?', opciones: ['2/4', '1/3', '3/4', '2/3'], correcta: 0 },
      { texto: '¿Es 3/3 un entero?', opciones: ['Sí', 'No'], correcta: 0 },
    ])
    expect(nueva.preguntas).toHaveLength(2)
    expect(nueva.preguntas[1].opciones).toEqual(['Sí', 'No'])
    expect(nueva.opciones).toBe(4)
  })

  it('descarta una pregunta cuya clave no sirve: una clave mal hecha pone notas mal hechas', () => {
    const nueva = ponerSugeridas(prueba, [
      { texto: 'Sin respuesta', opciones: ['a', 'b', 'c'], correcta: 3 },
      { texto: 'Repetidas', opciones: ['a', 'a', 'b'], correcta: 0 },
      { texto: 'Vacía', opciones: ['a', '', 'b'], correcta: 0 },
      { texto: 'Buena', opciones: ['a', 'b', 'c'], correcta: 2 },
    ])
    expect(nueva.preguntas.map((p) => p.texto)).toEqual(['Buena'])
    expect(ponerSugeridas(prueba, [{ texto: '', opciones: ['a', 'b'], correcta: 0 }])).toBeNull()
  })
})
