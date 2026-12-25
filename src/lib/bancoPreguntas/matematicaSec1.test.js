import { describe, expect, it } from 'vitest'
import { bancoDe, sugerirPreguntas, temasDelContenido } from './index.js'
import { MATEMATICA_SEC_1 } from './matematicaSec1.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const primero = { level: 'Secundaria Comunitaria Productiva', grade: '1' }
const ids = (titulo) => temasDelContenido(MATEMATICA_SEC_1, { titulo }).map((t) => t.id)

describe('el banco de Matemática 1.° de Secundaria', () => {
  it('cada pregunta tiene una sola respuesta correcta entre sus alternativas', () => {
    for (const tema of MATEMATICA_SEC_1) {
      expect(tema.preguntas.length).toBeGreaterThanOrEqual(6)
      for (const q of tema.preguntas) {
        expect(q.o.length).toBeGreaterThanOrEqual(MIN_OPCIONES)
        expect(q.o.length).toBeLessThanOrEqual(MAX_OPCIONES)
        expect(new Set(q.o).size).toBe(q.o.length)
        expect(q.o).toContain(q.r)
      }
    }
  })

  it('sólo usa letras que la hoja impresa sabe dibujar (Helvetica de jsPDF)', () => {
    const winAnsi = /^[\x20-\x7e¡-ÿ€‚ƒ„…†‡ˆ‰Š‹ŒŽ‘’“”•–—˜™š›œžŸ]*$/
    for (const tema of MATEMATICA_SEC_1) {
      for (const q of tema.preguntas) for (const t of [q.p, ...q.o]) expect(t).toMatch(winAnsi)
    }
  })

  it('es el de 1.° de Secundaria y no el de Primaria', async () => {
    expect(await bancoDe({ area: 'Matemática', curso: primero }).cargar()).toBe(MATEMATICA_SEC_1)
    expect(bancoDe({ area: 'Matemática', curso: { level: 'Secundaria', grade: '2' } })).toBeNull()
    expect(
      await bancoDe({ area: 'Matemática', curso: { level: 'Primaria', grade: '4' } }).cargar(),
    ).not.toBe(MATEMATICA_SEC_1)
    expect(bancoDe({ area: 'Matemática', curso: { level: 'Primaria', grade: '1' } })).toBeNull()
  })
})

describe('qué temas trae cada contenido oficial de 1.° de Secundaria', () => {
  // Los enunciados de los Planes y Programas (RM 1040/2022), como están en el catálogo.
  it.each([
    ['Representación de los números enteros en la recta numérica', ['enteros']],
    [
      'Operaciones con números enteros: Adición y sustracción; Multiplicación y división',
      ['operaciones-enteros'],
    ],
    ['La recta, semirecta y segmento', ['geometria-basica']],
    ['Clasificación de ángulos', ['angulos']],
    ['Puntos, segmentos, rectas y polígonos', ['cartesiano']],
    ['Simplificación de fracciones', ['racionales']],
    ['Notación científica', ['notacion-cientifica']],
    ['Regla de tres compuesta', ['regla-de-tres']],
    ['Congruencia de triángulos en el entorno', ['triangulos']],
    ['Criterios de semejanza de triángulos: (AAA, LAL, LLL)', ['semejanza']],
    ['Círculo y circunferencia', ['perimetro-area']],
  ])('«%s»', (titulo, esperado) => {
    expect(ids(titulo)).toEqual(esperado)
  })

  it('un contenido general no trae preguntas de un tema al azar', () => {
    expect(ids('Problemas aplicados al contexto y la tecnología')).toEqual([])
    expect(ids('Manejo de la calculadora')).toEqual([])
  })

  it('una prueba de lo avanzado reparte preguntas entre los temas', () => {
    const r = sugerirPreguntas({
      temas: MATEMATICA_SEC_1,
      contenidos: [{ titulo: 'Porcentaje' }, { titulo: 'Regla de tres simple' }],
      cantidad: 6,
    })
    expect(r.temas).toEqual(['Porcentaje', 'Regla de tres simple y compuesta'])
    expect(r.preguntas).toHaveLength(6)
  })
})
