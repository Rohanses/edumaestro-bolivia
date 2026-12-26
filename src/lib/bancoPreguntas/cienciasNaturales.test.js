import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import {
  CIENCIAS_NATURALES_4,
  CIENCIAS_NATURALES_5,
  CIENCIAS_NATURALES_6,
} from './cienciasNaturales4a6.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['4.°', CIENCIAS_NATURALES_4],
  ['5.°', CIENCIAS_NATURALES_5],
  ['6.°', CIENCIAS_NATURALES_6],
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

it('4.°, 5.° y 6.° de Primaria tienen cada uno el suyo, y Secundaria no', async () => {
  const de = (level, grade) => bancoDe({ area: 'Ciencias Naturales', curso: { level, grade } })
  expect(await de('Primaria', '4').cargar()).toBe(CIENCIAS_NATURALES_4)
  expect(await de('Primaria', '5°').cargar()).toBe(CIENCIAS_NATURALES_5)
  expect(await de('Primaria', '6').cargar()).toBe(CIENCIAS_NATURALES_6)
  expect(de('Primaria', '3')).toBeNull()
  expect(de('Secundaria', '4')).toBeNull()
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022).
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '4.°',
    CIENCIAS_NATURALES_4,
    [
      ['Sistema locomotor y medidas de cuidado en la actividad física', 'locomotor'],
      ['Sistema nervioso: estructura, función, efectos del alcohol', 'nervioso'],
      [
        'La nutrición: alimentos naturales, transgénicos y sus consecuencias en la salud',
        'nutricion',
      ],
      [
        'Cuidado y protección del cuerpo humano frente a todo tipo de violencia: pedir y brindar ayuda',
        'proteccion-violencia',
      ],
      ['La tierra: geósfera, características, fenómenos internos y externos', 'geosfera'],
      ['Calentamiento global y resiliencia al cambio climático', 'cambio-climatico'],
      ['El agua segura, cualidades y sus beneficios en la vida', 'agua-saneamiento'],
      [
        'Clasificación de plantas y animales de acuerdo a criterios establecidos',
        'clasificacion-seres',
      ],
      ['Adaptación de animales y plantas a los ecosistemas', 'bosques-ecosistemas'],
      [
        'Cambios de estado de la materia: fusión, evaporación, solidificación y condensación',
        'estados-materia',
      ],
      ['Energía hidráulica (agua), energía sonora (sonido) y energía lumínica (luz)', 'energia'],
    ],
  ],
  [
    '5.°',
    CIENCIAS_NATURALES_5,
    [
      [
        'Pisos ecológicos: las cuencas y su relación con el clima, flora y fauna en Bolivia',
        'pisos-ecologicos',
      ],
      [
        'Erosión del suelo por la acción natural y artificial y sus efectos en la biodiversidad',
        'erosion',
      ],
      ['Etapas y procesos que forman el ciclo integral del agua', 'ciclo-agua'],
      ['Sustancias puras y mezclas homogéneas y heterogéneas', 'mezclas'],
      [
        'Sistema respiratorio, estructura, función, efectos del cigarrillo y contaminación del aire',
        'respiratorio',
      ],
      ['Sistema circulatorio: estructura, función y hábitos de cuidado', 'circulatorio'],
      ['Sistema digestivo: estructura, función y trastornos alimenticios', 'digestivo'],
      ['La fotosíntesis: su proceso e importancia', 'fotosintesis'],
      ['Biodiversidad: recuperación y cuidado de especies en extinción', 'biodiversidad'],
      [
        'El sol, la luna y la tierra características, relaciones, influencia e incidencia en los sistemas',
        'sol-luna-tierra',
      ],
    ],
  ],
  [
    '6.°',
    CIENCIAS_NATURALES_6,
    [
      [
        'La pubertad: cambios fisiológicos, anatómicos y conductuales, educación integral en sexualidad',
        'pubertad',
      ],
      [
        'Niveles de organización biológica: célula, tejido, órgano y sistema',
        'niveles-organizacion',
      ],
      ['Los microorganismos y los virus y sus efectos en la salud integral', 'microorganismos'],
      ['Elementos de la materia: tabla periódica', 'tabla-periodica'],
      [
        'Los desastres no son naturales: amenaza, vulnerabilidad, riesgo y desastres (mapa de amenazas y plan de emergencia)',
        'desastres',
      ],
      [
        'Cadena trófica en la transferencia de sistemas de vida entre seres vivos',
        'cadena-trofica',
      ],
      ['La atmósfera: composición, capas y fenómenos', 'atmosfera'],
      ['Sistema solar: constitución y características', 'sistema-solar'],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toEqual([id])
  })
})
