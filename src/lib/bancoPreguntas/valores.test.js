import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { VALORES_1, VALORES_4 } from './valores.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

describe.each([
  ['1.° a 3.°', VALORES_1],
  ['4.° a 6.°', VALORES_4],
])('el banco de Valores, Espiritualidades y Religiones %s de Primaria', (_, BANCO) => {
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
  for (const tema of VALORES_1) for (const q of tema.preguntas) expect(q.o).toHaveLength(3)
})

it('1.° a 3.° de Primaria comparten un banco y 4.° a 6.° el otro; Secundaria no tiene', async () => {
  const de = (grade, level = 'Primaria') =>
    bancoDe({ area: 'Valores, Espiritualidades y Religiones', curso: { level, grade } })
  for (const g of ['1', '2', '3']) expect(await de(g).cargar()).toBe(VALORES_1)
  for (const g of ['4', '5', '6°']) expect(await de(g).cargar()).toBe(VALORES_4)
  expect(de('2', 'Secundaria')).toBeNull()
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022). Un
// título puede traer más de un tema: basta con que traiga el que se espera.
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.° a 3.°',
    VALORES_1,
    [
      ['El respeto', 'respeto-normas'],
      ['Las emociones: alegría, tristeza y miedo', 'emociones'],
      ['La reciprocidad', 'reciprocidad'],
      ['La identidad cultural: soy uno en relación a otros', 'inclusion-diversidad'],
      ['La inclusion', 'inclusion-diversidad'],
      [
        'La amistad: relaciones interpersonales en la familia, escuela y comunidad',
        'inclusion-diversidad',
      ],
      ['Autoestima: me acepto y me quiero tal como soy', 'emociones'],
      ['Mi comunidad: espacios seguros e inseguros', 'espacios-seguros'],
      ['Equidad y complementariedad entre hombre y mujer', 'equidad'],
      ['Diversidad cultural: somos distintos e iguales a la vez', 'inclusion-diversidad'],
      [
        'Principios ético morales que regulan la convivencia pacífica entre mujeres y hombres',
        'respeto-normas',
      ],
      ['Las emociones: ira', 'emociones'],
      [
        'Convivencia armónica en las organizaciones e instituciones de la comunidad',
        'respeto-normas',
      ],
      ['Igualdad de oportunidades entre el hombre y la mujer', 'equidad'],
      ['Las normas y los acuerdos', 'respeto-normas'],
      ['Equidad de género', 'equidad'],
      ['Mi identidad, autoestima y estima por el otro', 'emociones'],
    ],
  ],
  [
    '4.° a 6.°',
    VALORES_4,
    [
      ['Reciprocidad y complementariedad entre mujer y varón', 'equidad'],
      [
        'Identidad personal y cultural: somos iguales y diversos en nuestras costumbres',
        'diversidad',
      ],
      ['La conducta y el autocontrol', 'emociones-autocontrol'],
      ['El Vivir bien: interrelación intra e interpersonal', 'convivencia-paz'],
      [
        'Equilibrio y armonía de la persona en cuerpo, mente y espíritu, en sus relaciones socioculturales',
        'emociones-autocontrol',
      ],
      ['Igualdad de oportunidades en la convivencia comunitaria y el vivir bien', 'equidad'],
      ['Sensibilidad ante el sufrimiento de unos: cultura de la paz', 'convivencia-paz'],
      ['Justicia social', 'etica'],
      ['La diversidad religiosa en el Estado Plurinacional', 'diversidad'],
      ['Bienestar común', 'etica'],
      ['La interrelación en la diversidad cultural de los pueblos del Abyayala', 'diversidad'],
      ['El autoconcepto: quién soy yo', 'emociones-autocontrol'],
      ['interdependencias entre la Madre Tierra y el ser humano', 'madre-tierra'],
      ['Resolución de conflictos', 'convivencia-paz'],
      ['Valores sociocomunitarios de los pueblos del Abya Yala', 'etica'],
      ['Transparencia y honradez', 'etica'],
      ['Regulación de emociones (alegría, enojo, ira y tristeza)', 'emociones-autocontrol'],
      ['Normas de convivencia para una vida armónica', 'convivencia-paz'],
      ['Tolerancia', 'convivencia-paz'],
      ['Autonomía de los pueblos en la convivencia (trilogía andina)', 'etica'],
      ['Mi identidad: autoconocimiento, soy único en relación con otros', 'emociones-autocontrol'],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toContain(id)
  })
})

it('los contenidos de creencias, ritos y lugares sagrados no traen preguntas de alternativas (CPE Art. 4)', () => {
  for (const titulo of [
    'Creencias religiosas y espirituales de la comunidad',
    'Rituales de agradecimiento a la Madre tierra desde las cosmovisiones',
    'Lugares sagrados de espiritualidad',
    'Ritualidades y espiritualidades',
    'Ritos, espirituales realizados en festividades de la comunidad',
  ])
    expect(ids(VALORES_1, titulo)).toEqual([])
  for (const titulo of [
    'Ceremonias y ritos espirituales practicados desde la diversidad de nuestro país',
    'Cosmogonía y panteísmo en las NyPIOs',
    'Espiritualidad y Religiosidad representadas en las artes de las NyPIOs',
    'Ritos y ofrendas en las festividades de nuestra comunidad',
  ])
    expect(ids(VALORES_4, titulo)).toEqual([])
})
