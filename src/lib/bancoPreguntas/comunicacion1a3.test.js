import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { COMUNICACION_1, COMUNICACION_2, COMUNICACION_3 } from './comunicacion1a3.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['1.°', COMUNICACION_1],
  ['2.°', COMUNICACION_2],
  ['3.°', COMUNICACION_3],
]

describe.each(BANCOS)('el banco de Comunicación y Lenguajes %s de Primaria', (_, BANCO) => {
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

it('en 1.° y 2.° de Primaria cada pregunta trae tres alternativas, para leerla en voz alta', () => {
  for (const banco of [COMUNICACION_1, COMUNICACION_2]) {
    for (const tema of banco) for (const q of tema.preguntas) expect(q.o).toHaveLength(3)
  }
})

it('1.°, 2.° y 3.° de Primaria tienen cada uno el suyo', async () => {
  const de = (grade) =>
    bancoDe({ area: 'Comunicación y Lenguajes', curso: { level: 'Primaria', grade } })
  expect(await de('1').cargar()).toBe(COMUNICACION_1)
  expect(await de('2°').cargar()).toBe(COMUNICACION_2)
  expect(await de('3').cargar()).toBe(COMUNICACION_3)
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022).
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.°',
    COMUNICACION_1,
    [
      ['Texto narrativo: escucha comprensiva y expresión oral', 'narrativo'],
      ['Texto instructivo: escucha y expresión oral', 'instructivo'],
      ['Texto corto: lectura y escritura de palabras y oraciones', 'palabras-oraciones'],
      ['Texto literario: lectura comprensiva y expresión oral', 'literario'],
      ['Texto descriptivo: lectura comprensiva y escritura', 'descriptivo'],
    ],
  ],
  [
    '2.°',
    COMUNICACION_2,
    [
      ['Nombre o sustantivo', 'sustantivo'],
      ['La invitación: Lectura y escritura', 'invitacion'],
      ['La oración', 'oracion'],
      ['La historieta: Comprensión lectora y producción escrita', 'historieta-dialogo'],
      ['Textos descriptivos: Expresión oral', 'descriptivo'],
      ['Textos argumentativos', 'argumentativo'],
      ['Textos informativos: Lectura y escritura', 'informativo'],
      ['La poesía: Expresión oral', 'poesia'],
      ['El cuento: Comprensión lectora y producción escrita', 'cuento-leyenda'],
      ['El acento', 'acento'],
      ['La autobiografía: Comprensión y producción escrita', 'autobiografia'],
      ['La leyenda: Comprensión lectora y producción escrita', 'cuento-leyenda'],
      ['Textos instructivos: Lectura y escritura', 'instructivo'],
      ['El diálogo: Expresión oral', 'historieta-dialogo'],
    ],
  ],
  [
    '3.°',
    COMUNICACION_3,
    [
      ['La comunicación: La comunicación verbal y no verbal', 'comunicacion'],
      ['El cuento: Comprensión lectora y producción de textos', 'cuento-anecdota'],
      ['La anécdota: Comprensión lectora y producción de textos', 'cuento-anecdota'],
      ['La exposición: Expresión oral', 'oral'],
      ['Textos instructivos: Lectura y escritura', 'instructivo'],
      ['El lenguaje: Expresión oral', 'oral'],
      ['La historieta: Comprensión lectora y producción de textos', 'historieta'],
      ['Textos literarios: Comprensión lectora y producción escrita', 'literario'],
      ['Textos descriptivos: Lectura y escritura', 'descriptivo'],
      ['La leyenda: Comprensión lectora y producción de textos', 'leyenda-mito'],
      ['El verbo', 'verbo'],
      ['Texto científico: Lectura y escritura', 'cientifico'],
      ['El mito: comprensión lectora y producción escrita', 'leyenda-mito'],
      [
        'Texto: Prevención de la violencia: comprensión lectora y producción escrita',
        'prevencion-violencia',
      ],
      ['La oración', 'oracion'],
      ['La tilde: Expresión oral', 'tilde'],
      ['La carta: Lectura y escritura', 'carta'],
      ['Clases de oraciones', 'oracion'],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toEqual([id])
  })
})

it('Lengua Originaria y Lengua Extranjera no traen preguntas de castellano', () => {
  expect(ids(COMUNICACION_1, 'Lengua Originaria (LO)')).toEqual([])
  expect(ids(COMUNICACION_3, 'Lengua Extranjera (LE)')).toEqual([])
})
