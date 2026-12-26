import { describe, expect, it } from 'vitest'
import { bancoDe, sugerirPreguntas, temasDelContenido } from './index.js'
import { MATEMATICA_5 } from './matematica5.js'
import { MATEMATICA_6 } from './matematica6.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['5.°', MATEMATICA_5],
  ['6.°', MATEMATICA_6],
]

describe.each(BANCOS)('el banco de Matemática %s de Primaria', (_, BANCO) => {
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

describe('qué banco le toca a cada curso de Primaria', () => {
  it('5.° y 6.° tienen el suyo', async () => {
    expect(
      await bancoDe({ area: 'Matemática', curso: { level: 'Primaria', grade: '5°' } }).cargar(),
    ).toBe(MATEMATICA_5)
    expect(
      await bancoDe({ area: 'Matemática', curso: { level: 'Primaria', grade: '6' } }).cargar(),
    ).toBe(MATEMATICA_6)
  })
})

// Los enunciados oficiales de 5.° y 6.° (Planes y Programas Primaria, RM 1040/2022).
const de = (banco, titulo, descripcion = '') =>
  temasDelContenido(banco, { titulo, descripcion }).map((t) => t.id)

describe('qué temas trae cada contenido oficial de 5.° de Primaria', () => {
  it.each([
    ['Múltiplos y divisores', 'multiplos-divisores'],
    ['Fracciones', 'fracciones'],
    ['Adición y sustracción de fracciones heterogéneas', 'operaciones-fracciones'],
    ['Clasificación y propiedades del paralelogramo', 'cuadrilateros'],
    ['Paralelismo e Intersección', 'paralelismo'],
    ['Plano cartesiano', 'plano-cartesiano'],
    ['Reglas de tres simple', 'razones-regla-de-tres'],
    [
      'Sistema Internacional de Medidas, no convencionales del contexto y NyPIOs',
      'medidas-superficie-volumen',
    ],
    ['Potencia', 'potencias'],
    ['Mínimo común múltiplo y máximo común divisor', 'mcm-mcd'],
  ])('«%s» → %s', (titulo, id) => {
    expect(de(MATEMATICA_5, titulo)).toEqual([id])
  })
})

describe('qué temas trae cada contenido oficial de 6.° de Primaria', () => {
  it.each([
    ['Números enteros', 'enteros'],
    ['Adición de Z con 1,2 y 3 dígitos', 'adicion-enteros'],
    ['Ángulos', 'angulos'],
    ['Construcción de ángulos', 'angulos'],
    ['Polígonos', 'poligonos'],
    ['Triángulos', 'triangulos'],
    ['Volumen', 'volumen'],
    ['Multiplicación y división de números enteros', 'multiplicacion-enteros'],
    ['Operaciones combinadas', 'multiplicacion-enteros'],
    ['Razones y proporciones', 'proporcionalidad'],
    ['Tanto por ciento', 'porcentajes'],
    [
      'Sistema Internacional de Medidas, no convencionales del contexto y NyPIOS: Proporcionalidad y medida',
      'medidas',
    ],
    ['Potenciación', 'potenciacion'],
    ['Radicación', 'radicacion'],
    ['Estimación de radicales', 'radicacion'],
    ['Tablas de frecuencia con datos agrupados', 'estadistica'],
  ])('«%s» → %s', (titulo, id) => {
    expect(de(MATEMATICA_6, titulo)).toEqual([id])
  })

  it('una prueba de lo avanzado mezcla los temas por turnos', () => {
    const r = sugerirPreguntas({
      temas: MATEMATICA_6,
      contenidos: [{ titulo: 'Números enteros' }, { titulo: 'Ángulos' }],
      cantidad: 4,
    })
    expect(r.temas).toHaveLength(2)
    expect(r.preguntas).toHaveLength(4)
  })
})
