import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { EDUCACION_MUSICAL_1, EDUCACION_MUSICAL_4 } from './educacionMusical.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

describe.each([
  ['1.° a 3.°', EDUCACION_MUSICAL_1],
  ['4.° a 6.°', EDUCACION_MUSICAL_4],
])('el banco de Educación Musical %s de Primaria', (_, BANCO) => {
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

it('en 1.° a 3.° de Primaria cada pregunta trae tres alternativas, para leerla en voz alta', () => {
  for (const tema of EDUCACION_MUSICAL_1)
    for (const q of tema.preguntas) expect(q.o).toHaveLength(3)
})

it('1.° a 3.° de Primaria comparten un banco y 4.° a 6.° el otro; Secundaria no tiene', async () => {
  const de = (grade, level = 'Primaria') =>
    bancoDe({ area: 'Educación Musical', curso: { level, grade } })
  for (const g of ['1', '2', '3']) expect(await de(g).cargar()).toBe(EDUCACION_MUSICAL_1)
  for (const g of ['4', '5', '6°']) expect(await de(g).cargar()).toBe(EDUCACION_MUSICAL_4)
  expect(de('2', 'Secundaria')).toBeNull()
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022). Un
// título puede traer más de un tema («Duración del sonido: redonda, blanca…»
// es cualidad y escritura): basta con que traiga el que se espera.
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.° a 3.°',
    EDUCACION_MUSICAL_1,
    [
      ['Ejercicios de respiración básicos para el canto', 'voz-respiracion'],
      [
        'Himno Nacional de Bolivia a través del fraseo de manera progresiva primera parte',
        'himnos',
      ],
      ['Interpretación de rondas y canciones infantiles', 'ritmo'],
      ['Sonidos y ruidos en la naturaleza y los diversos contextos', 'sonido'],
      ['Lectura musical no convencional', 'escritura'],
      ['Instrumentos rítmicos de material reciclado y del contexto', 'instrumentos'],
      ['Orquesta rítmica', 'ritmo'],
      ['Cualidades de sonidos: intensidad (fuerte y suave), duración (corto y largo)', 'sonido'],
      ['Duración del sonido: (redonda, blanca, negra, corchea)', 'escritura'],
      ['Monograma, bigrama, pentagrama y la clave SOL y la FA', 'escritura'],
      ['Ritmos con instrumento reciclado (interpretación musical)', 'instrumentos'],
      ['Danza para el desenvolvimiento de la expresión corporal libre', 'danzas'],
      ['Ensamble de coro con acompañamiento instrumental', 'ritmo'],
      ['Educación de la voz (inspiración, espiración)', 'voz-respiracion'],
      [
        'Cantos corales de canciones tradicionales culturales de acuerdo a la región (LC y LO)',
        'ritmo',
      ],
      [
        'Instrumentos de viento: su clasificación general y los típicos de su región',
        'instrumentos',
      ],
      ['Uso de la escritura musical: Notas, figuras y valores musicales', 'escritura'],
      ['Historia de las danzas tradicionales de Bolivia', 'danzas'],
    ],
  ],
  [
    '4.° a 6.°',
    EDUCACION_MUSICAL_4,
    [
      ['Ejercicios de técnica vocal (relajación, respiración y articulación)', 'tecnica-vocal'],
      ['Historia y entonación de Himnos, marchas y canciones en LC, LO.', 'himnos'],
      [
        'Cánones a dos voces de canciones tradicionales culturales de acuerdo a la región',
        'canto-coral',
      ],
      [
        'Audición e identificación de cualidades de medios sonoros (la voz e instrumentos musicales del contexto)',
        'cualidades-elementos',
      ],
      ['Escritura convencional de la música: Notas, figuras y valores musicales', 'escritura'],
      ['Instrumentos musicales autóctonos y su clasificación', 'instrumentos'],
      [
        'Bailes y músicas tradicionales como manifestación de los ciclos de producción agrícola y/o festiva según las',
        'danzas',
      ],
      ['Elementos de la música (melodía, ritmo y armonía)', 'cualidades-elementos'],
      ['Compases simples en canciones, ritmo y danza, entre otros (2/4, 3/4, 4/4)', 'compases'],
      ['Ensambles instrumentales (melódicos, rítmicos y armónicos)', 'canto-coral'],
      [
        'Canto polifonía vocal: cánones de tres y cuatro voces, en canciones de la región',
        'canto-coral',
      ],
      [
        'Apreciación melódica, ritmo y armonía de música boliviana, géneros musicales',
        'cualidades-elementos',
      ],
      [
        'Compás simples y compás compuestos 6/8, 2/8 en los movimientos, canciones y danzas del Estado Plurinacional',
        'compases',
      ],
      [
        'Historia de Danzas folclóricas tradicionales y autóctonas resaltantes dentro de la región',
        'danzas',
      ],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toContain(id)
  })
})
