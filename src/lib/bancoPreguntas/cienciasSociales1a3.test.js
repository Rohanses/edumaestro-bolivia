import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import {
  CIENCIAS_SOCIALES_1,
  CIENCIAS_SOCIALES_2,
  CIENCIAS_SOCIALES_3,
} from './cienciasSociales1a3.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['1.°', CIENCIAS_SOCIALES_1],
  ['2.°', CIENCIAS_SOCIALES_2],
  ['3.°', CIENCIAS_SOCIALES_3],
]

describe.each(BANCOS)('el banco de Ciencias Sociales %s de Primaria', (_, BANCO) => {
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
  for (const banco of [CIENCIAS_SOCIALES_1, CIENCIAS_SOCIALES_2]) {
    for (const tema of banco) for (const q of tema.preguntas) expect(q.o).toHaveLength(3)
  }
})

it('1.°, 2.° y 3.° de Primaria tienen cada uno el suyo', async () => {
  const de = (grade) => bancoDe({ area: 'Ciencias Sociales', curso: { level: 'Primaria', grade } })
  expect(await de('1').cargar()).toBe(CIENCIAS_SOCIALES_1)
  expect(await de('2°').cargar()).toBe(CIENCIAS_SOCIALES_2)
  expect(await de('3').cargar()).toBe(CIENCIAS_SOCIALES_3)
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022).
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.°',
    CIENCIAS_SOCIALES_1,
    [
      [
        'Integrantes de la familia: ocupaciones y roles compartidos entre mujeres y varones (LC y LO)',
        'familia',
      ],
      ['La comunidad como espacio de autoaceptación', 'comunidad'],
      ['Espacio geográfico donde habita la familia y características de los paisajes', 'comunidad'],
      ['Servicios básicos en la comunidad o zona', 'servicios'],
      ['Costumbres y tradiciones culturales de la familia y la comunidad', 'costumbres'],
      ['Seguridad en la familia, la escuela y la comunidad', 'seguridad'],
      [
        'Derechos de las niñas y los niños a la identidad y a la expresión de las ideas y sentimientos',
        'derechos-deberes',
      ],
      ['Deberes de las niñas y los niños en la familia, escuela y comunidad', 'derechos-deberes'],
      ['Fechas cívicas de la comunidad/zona', 'fechas-simbolos'],
      ['Actividades económicas en la comunidad', 'economia-transporte'],
      ['Medios de transporte (terrestre, aéreo, ferroviario y fluvial)', 'economia-transporte'],
      ['Expresiones simbólicas en tejidos, cerámica y vestimentas del entorno', 'costumbres'],
      ['Símbolos del municipio y el departamento', 'fechas-simbolos'],
    ],
  ],
  [
    '2.°',
    CIENCIAS_SOCIALES_2,
    [
      ['Despatriarcalización en la familia, escuela y comunidad', 'convivencia'],
      ['Vida armoniosa en la familia y la comunidad', 'convivencia'],
      ['Normas sociales de convivencia comunitaria', 'convivencia'],
      ['Medios y vías de transporte', 'transporte-vial'],
      ['Medios de comunicación del municipio al servicio de la sociedad', 'medios-comunicacion'],
      ['Instituciones importantes en el ámbito local y municipal', 'municipio'],
      ['Formas de organización local y del Municipio', 'municipio'],
      ['Fechas cívicas del municipio y la provincia', 'fechas-simbolos'],
      ['Idiomas y música de nuestras culturas en la comunidad y municipio', 'culturas'],
      ['Educación vial y seguridad ciudadana a nivel local y el municipio', 'transporte-vial'],
      ['Intercambio comercial en el municipio: ferias y mercados', 'economia'],
      ['Importancia del consumo de productos nacionales', 'economia'],
      ['Sistemas de trabajo comunitario: ayni, waqi, faena, mink’a, minga y otros', 'economia'],
      ['Símbolos patrios del Estado Plurinacional', 'fechas-simbolos'],
    ],
  ],
  [
    '3.°',
    CIENCIAS_SOCIALES_3,
    [
      [
        'Ejercicio de la democracia en la elección de dirigentes y autoridades a nivel municipal y departamental',
        'democracia-municipio',
      ],
      ['Gobierno autónomo Municipal: Alcalde y Concejo Municipal', 'democracia-municipio'],
      [
        'Actividades productivas en el municipio y la provincia (ganadería, agricultura e industrial)',
        'produccion',
      ],
      ['Fechas cívicas en el departamento', 'fechas-departamento'],
      ['Organizaciones sociales del municipio y provincia', 'organizacion-dialogo'],
      [
        'Seguridad ciudadana y prevención de riesgos: de violencia, con personas extrañas y trata y tráfico de personas',
        'seguridad',
      ],
      ['Función social de los medios de comunicación: Veracidad e imparcialidad', 'medios'],
      [
        'Importancia del diálogo, consenso y respeto en la toma de decisiones',
        'organizacion-dialogo',
      ],
      ['Ubicación geográfica del departamento', 'geografia'],
      ['Geografía, fauna y clima de la provincia y el departamento', 'geografia'],
      ['División política de Bolivia', 'geografia'],
      ['Recursos naturales: propiedad irrenunciable del pueblo y Estado boliviano', 'recursos'],
      [
        'Naciones y pueblos originarios: su relación con la Madre Tierra y aprovechamiento de los bienes',
        'naciones',
      ],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toEqual([id])
  })
})

it('lo propio de cada comunidad (su historia, su fundación) no trae preguntas de alternativas', () => {
  expect(ids(CIENCIAS_SOCIALES_1, '¿Cómo era antes el lugar donde vivo?')).toEqual([])
  expect(ids(CIENCIAS_SOCIALES_1, 'Creación o fundación de nuestra comunidad/zona')).toEqual([])
  expect(
    ids(CIENCIAS_SOCIALES_3, 'Creación o fundación del municipio y personalidades destacadas'),
  ).toEqual([])
})
