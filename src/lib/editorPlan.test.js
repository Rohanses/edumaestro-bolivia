import { describe, it, expect } from 'vitest'
import { areasPorRevisar, debeArmarseSolo, resumenArea, tienePlan } from './editorPlan.js'

const semana = (conSecuencia) => ({ contenido: null, secuencia: conSecuencia ? { id: 's' } : null })
const area = (nombre, { objetivo = true, armadas = 4 } = {}) => ({
  area: nombre,
  objetivo: objetivo ? { texto: 'Objetivo' } : null,
  semanas: [0, 1, 2, 3].map((i) => semana(i < armadas)),
})

describe('el plan se arma solo al entrar al editor', () => {
  const listo = { cargando: false, generando: false, yaIntentado: false }

  it('se arma cuando ninguna materia tiene plan y el catálogo ya cargó', () => {
    expect(debeArmarseSolo({ ...listo, areas: [area('Matemática', { armadas: 0 })] })).toBe(true)
  })

  it('NO pisa un borrador o una vuelta desde «Datos básicos» que ya traen plan', () => {
    const areas = [area('Matemática'), area('Física', { armadas: 0 })]
    expect(debeArmarseSolo({ ...listo, areas })).toBe(false)
  })

  it('no se arma mientras el catálogo carga: saldría sin temas', () => {
    expect(debeArmarseSolo({ ...listo, cargando: true, areas: [area('A', { armadas: 0 })] })).toBe(false)
  })

  it('no se arma dos veces en la misma visita ni encima de otra generación', () => {
    const areas = [area('A', { armadas: 0 })]
    expect(debeArmarseSolo({ ...listo, yaIntentado: true, areas })).toBe(false)
    expect(debeArmarseSolo({ ...listo, generando: true, areas })).toBe(false)
  })

  it('sin materias no hay nada que armar', () => {
    expect(debeArmarseSolo({ ...listo, areas: [] })).toBe(false)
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
