import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import {
  CIENCIAS_NATURALES_1,
  CIENCIAS_NATURALES_2,
  CIENCIAS_NATURALES_3,
} from './cienciasNaturales1a3.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['1.°', CIENCIAS_NATURALES_1],
  ['2.°', CIENCIAS_NATURALES_2],
  ['3.°', CIENCIAS_NATURALES_3],
]

describe.each(BANCOS)('el banco de Ciencias Naturales %s de Primaria', (_, BANCO) => {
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
  for (const banco of [CIENCIAS_NATURALES_1, CIENCIAS_NATURALES_2]) {
    for (const tema of banco) for (const q of tema.preguntas) expect(q.o).toHaveLength(3)
  }
})

it('1.°, 2.° y 3.° de Primaria tienen cada uno el suyo', async () => {
  const de = (grade) => bancoDe({ area: 'Ciencias Naturales', curso: { level: 'Primaria', grade } })
  expect(await de('1').cargar()).toBe(CIENCIAS_NATURALES_1)
  expect(await de('2°').cargar()).toBe(CIENCIAS_NATURALES_2)
  expect(await de('3').cargar()).toBe(CIENCIAS_NATURALES_3)
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022).
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.°',
    CIENCIAS_NATURALES_1,
    [
      [
        'Partes del cuerpo humano: estructura externa, función, diversidad en la apariencia física (LC y LO)',
        'cuerpo',
      ],
      [
        'Hábitos de vida saludable: higiene, alimentación, juego, descanso, regulación de emociones',
        'habitos',
      ],
      ['Cambios corporales (peso, talla, dentición y otros)', 'cuerpo'],
      ['La tierra: los fenómenos que derivan en el día y la noche', 'dia-noche'],
      ['Características de las plantas en diferentes hábitats y su utilidad', 'plantas'],
      ['Plantas medicinales y sus propiedades preventivas y curativas', 'plantas'],
      ['Animales domésticos y silvestres del contexto: características', 'animales'],
      ['La materia: diferencia entre objeto y materiales', 'materia'],
      ['Paisajes naturales del contexto: características y cuidado', 'paisajes-agua'],
      ['Fuentes de agua en la comunidad o barrio; su cuidado y protección', 'paisajes-agua'],
      ['Fenómenos naturales y su incidencia en la comunidad', 'fenomenos'],
    ],
  ],
  [
    '2.°',
    CIENCIAS_NATURALES_2,
    [
      [
        'Preservación de los componentes de la Madre Tierra, desde prácticas culturales',
        'madre-tierra',
      ],
      ['Paisajes naturales de la comunidad: sus características', 'madre-tierra'],
      ['Preservación del agua para la vida en la casa y la escuela', 'agua'],
      ['Gestión de riesgos: Lugares seguros en la familia, comunidad y Escuela', 'riesgos'],
      ['Fenómenos atmosféricos y predicción del tiempo según el contexto', 'tiempo-estaciones'],
      ['Las estaciones del año como fenómeno natural', 'tiempo-estaciones'],
      ['Los cinco sentidos: ubicación y función de relación (LC y LO)', 'sentidos'],
      ['La alimentación saludable y su relación con el sistema inmunológico', 'salud'],
      [
        'La salud integral del cuerpo humano desde la actividad física y bienestar emocional',
        'salud',
      ],
      ['Características y necesidades de las plantas', 'plantas'],
      [
        'Deforestación y su efecto en la Madre Tierra en un contexto de cambio climático',
        'plantas',
      ],
      ['Animales como factor de equilibrio en la naturaleza', 'animales'],
      ['La materia: noción y propiedades físicas', 'materia'],
    ],
  ],
  [
    '3.°',
    CIENCIAS_NATURALES_3,
    [
      [
        'Pisos ecológicos y biodiversidad en equilibrio con la Madre Tierra en la provincia',
        'pisos-ecologicos',
      ],
      ['Preservación del agua potable y adaptación al cambio climático', 'agua-saneamiento'],
      [
        'Saneamiento básico: definición (aguas residuales, residuos sólidos, drenaje pluvial, alcantarillado sanitario)',
        'agua-saneamiento',
      ],
      ['Acciones preventivas ante desastres: mochila de emergencias', 'desastres'],
      ['La tierra: características y movimientos de rotación y traslación', 'tierra-movimientos'],
      ['Ciclo de vida de los seres vivos', 'ciclo-vida'],
      [
        'Forestación y reforestación como mecanismos de adaptación al cambio climático',
        'forestacion',
      ],
      [
        'Animales vertebrados e invertebrados: características, clasificación y diversidad',
        'vertebrados',
      ],
      ['Estados de la materia', 'estados-materia'],
      [
        'Energía térmica (calor), energía solar (sol): Energía eólica (aire, viento): noción, características',
        'energia',
      ],
      ['El cuerpo humano: funciones de digestión, respiración y circulación', 'cuerpo-funciones'],
      ['La nutrición: manejo de alimentos y prácticas de higiene', 'nutricion-higiene'],
      ['Medidas de prevención para el cuidado del cuerpo y la salud integral', 'autocuidado'],
      [
        'Autocuidado y cuidado del otro, ante conductas que pongan en riesgo su integridad',
        'autocuidado',
      ],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toEqual([id])
  })
})
