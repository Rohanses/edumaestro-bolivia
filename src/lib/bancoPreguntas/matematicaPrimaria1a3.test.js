import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { MATEMATICA_1, MATEMATICA_2, MATEMATICA_3 } from './matematica1a3.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['1.°', MATEMATICA_1],
  ['2.°', MATEMATICA_2],
  ['3.°', MATEMATICA_3],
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

it('1.°, 2.° y 3.° de Primaria tienen cada uno el suyo', async () => {
  const de = (grade) =>
    bancoDe({ area: 'Matemática', curso: { level: 'Primaria', grade } }).cargar()
  expect(await de('1')).toBe(MATEMATICA_1)
  expect(await de('2°')).toBe(MATEMATICA_2)
  expect(await de('3')).toBe(MATEMATICA_3)
})

// Los enunciados oficiales de 1.° a 3.° (Planes y Programas Primaria, RM 1040/2022).
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.°',
    MATEMATICA_1,
    [
      ['Nociones fundamentales de la matemática', 'nociones'],
      ['Adición de números naturales de un dígito', 'adicion'],
      ['Sustracción de números naturales de dos dígitos hasta el 50', 'sustraccion'],
      ['Ampliando los números naturales hasta el 100', 'numeros-100'],
      ['Figuras geométricas en el entorno', 'figuras'],
      ['Líneas y curvas', 'figuras'],
      ['Números ordinales', 'ordinales-romanos'],
      ['Nociones de estadística', 'estadistica'],
    ],
  ],
  [
    '2.°',
    MATEMATICA_2,
    [
      ['Adición de números naturales de tres dígitos', 'adicion-sustraccion'],
      ['Rectas paralelas y perpendiculares', 'geometria'],
      ['Simetría', 'geometria'],
      ['Fracciones', 'fracciones'],
      ['Multiplicación de números naturales', 'multiplicacion-division'],
      ['Registro de datos', 'estadistica'],
    ],
  ],
  [
    '3.°',
    MATEMATICA_3,
    [
      ['Adición y sustracción de números naturales', 'adicion-sustraccion'],
      ['Secuencia y patrones', 'patrones'],
      ['Clasificación de los ángulos', 'angulos'],
      ['Círculo y circunferencia', 'circulo'],
      ['Perímetro y áreas', 'perimetro-area'],
      ['Multiplicación de números naturales', 'multiplicacion'],
      ['División de números naturales de 2 y 3 dígitos', 'division'],
      ['Operaciones combinadas', 'combinadas'],
      ['Fracciones', 'fracciones'],
      ['Organización, representación e interpretación en gráfico barras y líneas', 'graficos'],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toEqual([id])
  })
})
