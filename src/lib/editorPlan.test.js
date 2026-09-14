import { describe, it, expect } from 'vitest'
import { areasPorRevisar, areasSinPlan, debePreguntarTemas, pdcSinArmar, resumenArea, tienePlan } from './editorPlan.js'

const semana = (conSecuencia) => ({ contenido: null, secuencia: conSecuencia ? { id: 's' } : null })
const area = (nombre, { objetivo = true, armadas = 4 } = {}) => ({
  area: nombre,
  objetivo: objetivo ? { texto: 'Objetivo' } : null,
  semanas: [0, 1, 2, 3].map((i) => semana(i < armadas)),
})

describe('antes de armar se pregunta con qué temas', () => {
  it('pregunta cuando ninguna materia tiene plan ni temas elegidos', () => {
    expect(debePreguntarTemas([area('Matemática', { armadas: 0 })])).toBe(true)
  })

  it('NO pregunta sobre un borrador o una vuelta desde «Datos básicos» que ya traen plan', () => {
    expect(debePreguntarTemas([area('Matemática'), area('Física', { armadas: 0 })])).toBe(false)
  })

  it('NO vuelve a preguntar si ya eligió temas en alguna materia: toca armar', () => {
    const conTemas = { ...area('Física', { armadas: 0 }), temasElegidos: ['t1'] }
    expect(debePreguntarTemas([area('Matemática', { armadas: 0 }), conTemas])).toBe(false)
  })

  it('sin materias no hay nada que preguntar', () => {
    expect(debePreguntarTemas([])).toBe(false)
  })
})

describe('qué tiene que ver el maestro aunque la sección esté plegada', () => {
  it('una materia sin objetivo se revisa: es obligatorio para descargar', () => {
    expect(areasPorRevisar([area('Matemática', { objetivo: false })])).toEqual(['Matemática'])
  })

  it('una materia sin semanas armadas se revisa: saldría en blanco', () => {
    expect(areasPorRevisar([area('Física', { armadas: 0 })])).toEqual(['Física'])
  })

  it('con todo completo no hay nada que abrir', () => {
    expect(areasPorRevisar([area('Matemática'), area('Física')])).toEqual([])
  })

  it('resume cada materia en una línea', () => {
    expect(resumenArea(area('A'))).toBe('objetivo y 4 semanas')
    expect(resumenArea(area('A', { armadas: 1 }))).toBe('objetivo y 1 semana')
    expect(resumenArea(area('A', { objetivo: false }))).toBe('falta el objetivo de aprendizaje')
    expect(resumenArea(area('A', { armadas: 0 }))).toBe('sin semanas armadas')
    expect(tienePlan(area('A', { armadas: 0 }))).toBe(false)
  })
})

describe('un PDC sin armar no se guarda ni se descarga', () => {
  it('nombra las materias cuyas semanas están todas vacías', () => {
    expect(areasSinPlan([area('Matemática'), area('Educación Física y Deportes', { armadas: 0 })])).toEqual([
      'Educación Física y Deportes',
    ])
  })

  it('frena sólo si TODAS están vacías: una sin catálogo se deja en blanco a propósito', () => {
    expect(pdcSinArmar([area('Educación Física y Deportes', { armadas: 0 })])).toBe(true)
    expect(pdcSinArmar([area('Matemática'), area('Lengua Originaria', { armadas: 0 })])).toBe(false)
    expect(pdcSinArmar([])).toBe(false)
  })

  it('una semana con el tema elegido a mano cuenta, aunque no tenga secuencia', () => {
    const conTema = { area: 'Música', semanas: [{ contenido: { titulo: 'El pentagrama' }, secuencia: null }, semana(false)] }
    expect(areasSinPlan([conTema])).toEqual([])
  })
})
