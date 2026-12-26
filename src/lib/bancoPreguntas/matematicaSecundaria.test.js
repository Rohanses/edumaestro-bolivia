import { describe, expect, it } from 'vitest'
import { bancoDe, sugerirPreguntas, temasDelContenido } from './index.js'
import { MATEMATICA_SEC_1 } from './matematicaSec1.js'
import { MATEMATICA_SEC_2 } from './matematicaSec2.js'
import { MATEMATICA_SEC_3 } from './matematicaSec3.js'
import { MATEMATICA_SEC_4 } from './matematicaSec4.js'
import { MATEMATICA_SEC_5 } from './matematicaSec5.js'
import { MATEMATICA_SEC_6 } from './matematicaSec6.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const primero = { level: 'Secundaria Comunitaria Productiva', grade: '1' }
const ids = (titulo) => temasDelContenido(MATEMATICA_SEC_1, { titulo }).map((t) => t.id)

const BANCOS = [
  ['1.°', MATEMATICA_SEC_1],
  ['2.°', MATEMATICA_SEC_2],
  ['3.°', MATEMATICA_SEC_3],
  ['4.°', MATEMATICA_SEC_4],
  ['5.°', MATEMATICA_SEC_5],
  ['6.°', MATEMATICA_SEC_6],
]

describe.each(BANCOS)('el banco de Matemática %s de Secundaria', (_, BANCO) => {
  it('cada pregunta tiene una sola respuesta correcta entre sus alternativas', () => {
    for (const tema of BANCO) {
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
    for (const tema of BANCO) {
      for (const q of tema.preguntas) for (const t of [q.p, ...q.o]) expect(t).toMatch(winAnsi)
    }
  })

  it('los ids de tema no se repiten', () => {
    expect(new Set(BANCO.map((t) => t.id)).size).toBe(BANCO.length)
  })
})

describe('qué banco le toca a cada curso', () => {
  it('1.° y 2.° de Secundaria tienen el suyo, y no el de Primaria', async () => {
    expect(await bancoDe({ area: 'Matemática', curso: primero }).cargar()).toBe(MATEMATICA_SEC_1)
    expect(
      await bancoDe({ area: 'Matemática', curso: { level: 'Secundaria', grade: '2°' } }).cargar(),
    ).toBe(MATEMATICA_SEC_2)
    expect(bancoDe({ area: 'Matemática', curso: { level: 'Secundaria', grade: '7' } })).toBeNull()
    expect(
      await bancoDe({ area: 'Matemática', curso: { level: 'Primaria', grade: '4' } }).cargar(),
    ).not.toBe(MATEMATICA_SEC_1)
    expect(
      await bancoDe({ area: 'Matemática', curso: { level: 'Primaria', grade: '1' } }).cargar(),
    ).not.toBe(MATEMATICA_SEC_1)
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

describe('qué temas trae cada contenido oficial de 2.° de Secundaria', () => {
  const ids2 = (titulo) => temasDelContenido(MATEMATICA_SEC_2, { titulo }).map((t) => t.id)
  it.each([
    ['Operaciones con números irracionales', ['irracionales']],
    ['Números trascendentes', ['reales']],
    ['Términos semejantes, reducción y su aplicación', ['terminos']],
    ['Grado relativo y absoluto de un monomio y un polinomio', ['grado']],
    ['Definición de ecuaciones de primer grado Lenguaje matemático', ['ecuaciones']],
    [
      'Aplicación de ecuaciones en la resolución de problemas aplicados al contexto',
      ['problemas-ecuaciones'],
    ],
    ['Áreas y volúmenes de cuerpos geométricos', ['areas-volumenes']],
    ['Clasificación de los cuerpos geométricos', ['cuerpos']],
  ])('«%s»', (titulo, esperado) => {
    expect(ids2(titulo)).toEqual(esperado)
  })
})

describe('qué temas trae cada contenido oficial de 3.° de Secundaria', () => {
  const ids3 = (titulo) => temasDelContenido(MATEMATICA_SEC_3, { titulo }).map((t) => t.id)
  it.each([
    ['Productos notables (identidades algebraicas)', ['productos-notables']],
    ['Triángulo de Pascal', ['cocientes-binomio']],
    ['Factorización de Polinomios (Ruffini)', ['factorizacion']],
    ['Mínimo Común Múltiplo (M.C.M)', ['fracciones-algebraicas']],
    ['Transformación de un radical doble en radicales', ['radicales']],
    ['Racionalización', ['racionalizacion']],
    ['Ecuaciones literales', ['ecuaciones-fraccionarias']],
    ['Ecuaciones de 2do grado con soluciones reales', ['segundo-grado']],
    ['Teoría de exponentes y sus propiedades', ['exponentes']],
  ])('«%s»', (titulo, esperado) => {
    expect(ids3(titulo)).toEqual(esperado)
  })
})

describe('qué temas trae cada contenido oficial de 4.° de Secundaria', () => {
  const ids4 = (titulo) => temasDelContenido(MATEMATICA_SEC_4, { titulo }).map((t) => t.id)
  it.each([
    ['Sistemas de ecuaciones de primer grado con dos incógnitas', ['sistemas']],
    ['Potencias de la unidad imaginaria', ['complejos']],
    ['Análisis de la discriminante', ['cuadratica']],
    ['Inecuaciones cuadráticas y de grado superior', ['inecuaciones']],
    ['Propiedades de logaritmos', ['logaritmos']],
    ['Ecuaciones exponenciales', ['exponencial']],
    ['Progresiones geométricas', ['sucesiones']],
    ['Interés compuesto en actividades financieras', ['financiera']],
    ['Tablas de valor de verdad', ['logica']],
  ])('«%s»', (titulo, esperado) => {
    expect(ids4(titulo)).toEqual(esperado)
  })
})

describe('qué temas trae cada contenido oficial de 5.° y 6.° de Secundaria', () => {
  const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)
  it.each([
    [MATEMATICA_SEC_5, 'Factorial de un número natural y sus propiedades', ['conteo']],
    [MATEMATICA_SEC_5, 'Combinaciones simples', ['combinatoria']],
    [MATEMATICA_SEC_5, 'Medidas de tendencia central', ['estadistica']],
    [MATEMATICA_SEC_5, 'Conversión de un sistema a otro', ['medida-angulos']],
    [MATEMATICA_SEC_5, 'Ángulos notables', ['razones-trigonometricas']],
    [MATEMATICA_SEC_5, 'Teorema de Coseno', ['seno-coseno']],
    [MATEMATICA_SEC_5, 'Identidades de ángulos dobles', ['identidades']],
    [
      MATEMATICA_SEC_5,
      'Resolución de ecuaciones trigonométricas (lineales)',
      ['ecuaciones-trigonometricas'],
    ],
    [MATEMATICA_SEC_5, 'Pendiente de una recta', ['geometria-analitica']],
    [MATEMATICA_SEC_6, 'Distancia de un punto a una recta', ['recta']],
    [MATEMATICA_SEC_6, 'Ecuaciones de la circunferencia', ['circunferencia']],
    [MATEMATICA_SEC_6, 'Tangente a una parábola', ['parabola']],
    [MATEMATICA_SEC_6, 'Hipérbola', ['elipse-hiperbola']],
    [MATEMATICA_SEC_6, 'Diagramas de Venn', ['conjuntos']],
    [MATEMATICA_SEC_6, 'Derivadas', ['derivadas']],
    [MATEMATICA_SEC_6, 'Integrales', ['integrales']],
  ])('%#: «%s»', (banco, titulo, esperado) => {
    expect(ids(banco, titulo)).toEqual(esperado)
  })
})
