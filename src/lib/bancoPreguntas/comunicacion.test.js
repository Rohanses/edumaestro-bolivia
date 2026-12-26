import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { COMUNICACION_4, COMUNICACION_5, COMUNICACION_6 } from './comunicacion4a6.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['4.°', COMUNICACION_4],
  ['5.°', COMUNICACION_5],
  ['6.°', COMUNICACION_6],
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

it('4.°, 5.° y 6.° de Primaria tienen cada uno el suyo, y Secundaria no', async () => {
  const de = (level, grade) =>
    bancoDe({ area: 'Comunicación y Lenguajes', curso: { level, grade } })
  expect(await de('Primaria', '4').cargar()).toBe(COMUNICACION_4)
  expect(await de('Primaria', '5°').cargar()).toBe(COMUNICACION_5)
  expect(await de('Primaria', '6').cargar()).toBe(COMUNICACION_6)
  expect(de('Primaria', '3')).toBeNull()
  expect(de('Secundaria', '4')).toBeNull()
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022).
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '4.°',
    COMUNICACION_4,
    [
      ['El cuento fantástico: comprensión lectora y producción escrita', 'cuento-fantastico'],
      ['La noticia: compresión lectora y producción escrita', 'noticia'],
      ['La leyenda: compresión lectora y producción escrita', 'leyenda'],
      ['El correo electrónico', 'correo'],
      ['La receta: compresión lectora y producción escrita', 'receta'],
      ['La fábula: comprensión lectora y producción escrita', 'fabula'],
      ['La exposición: expresión oral', 'exposicion-carta'],
      ['Reglas de juego: compresión lectora y producción escrita', 'reglas-de-juego'],
      ['Portada de revista: compresión lectora y producción escrita', 'portada-revista'],
      ['La comunicación', 'comunicacion'],
    ],
  ],
  [
    '5.°',
    COMUNICACION_5,
    [
      ['El folleto: comprensión lectora y producción escrita', 'folleto'],
      ['La poesía: compresión lectora y producción escrita', 'poesia'],
      ['La declamación: expresión oral', 'poesia'],
      ['El debate: expresión oral', 'articulo-debate'],
      ['La entrevista: Expresión oral', 'entrevista'],
      ['La cuña radial: compresión lectora y producción escrita', 'cuna-radial'],
      ['El reportaje: expresión oral', 'reportaje'],
      ['Refranes y proverbios: comprensión lectora y producción escrita', 'refranes'],
      ['El cómic: compresión lectora y producción escrita', 'comic'],
      ['El lenguaje, la lengua y el habla', 'lenguaje-lengua-habla'],
    ],
  ],
  [
    '6.°',
    COMUNICACION_6,
    [
      ['La canción: compresión lectora y producción escrita', 'cancion'],
      ['El cuento de miedo: comprensión lectora y producción escrita', 'cuento-de-miedo'],
      ['La mesa redonda: expresión oral', 'oral'],
      ['El mito: compresión lectora y producción escrita', 'mito'],
      [
        'El texto expositivo-científico: comprensión lectora y producción escrita',
        'expositivo-cientifico',
      ],
      ['El afiche: compresión lectora y producción escrita', 'afiche'],
      ['El discurso: escritura y expresión oral', 'oral'],
      ['La novela corta: comprensión lectora y producción escrita', 'novela-corta'],
      ['El testimonio: escritura y expresión oral', 'autobiografia'],
      ['El texto dramático: comprensión lectora y producción escrita', 'texto-dramatico'],
      ['Plan de redacción para la escritura de textos', 'redaccion-redes'],
      ['Las redes sociales', 'redaccion-redes'],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toEqual([id])
  })
})

it('Lengua Originaria y Lengua Extranjera no traen preguntas de castellano', () => {
  expect(ids(COMUNICACION_4, 'Lengua Originaria (LO)')).toEqual([])
  expect(ids(COMUNICACION_6, 'Lengua Extranjera (LE)')).toEqual([])
})
