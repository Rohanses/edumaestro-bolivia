import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import {
  CIENCIAS_SOCIALES_4,
  CIENCIAS_SOCIALES_5,
  CIENCIAS_SOCIALES_6,
} from './cienciasSociales4a6.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const BANCOS = [
  ['4.°', CIENCIAS_SOCIALES_4],
  ['5.°', CIENCIAS_SOCIALES_5],
  ['6.°', CIENCIAS_SOCIALES_6],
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

it('4.°, 5.° y 6.° de Primaria tienen cada uno el suyo, y Secundaria no', async () => {
  const de = (level, grade) => bancoDe({ area: 'Ciencias Sociales', curso: { level, grade } })
  expect(await de('Primaria', '4').cargar()).toBe(CIENCIAS_SOCIALES_4)
  expect(await de('Primaria', '5°').cargar()).toBe(CIENCIAS_SOCIALES_5)
  expect(await de('Primaria', '6').cargar()).toBe(CIENCIAS_SOCIALES_6)
  expect(de('Primaria', '3')).toBeNull()
  expect(de('Secundaria', '4')).toBeNull()
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022).
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '4.°',
    CIENCIAS_SOCIALES_4,
    [
      [
        'Gobierno Autónomo Departamental: Gobernación, Asamblea Departamental y su organización',
        'gobierno-departamental',
      ],
      ['Centros o espacios turísticos del departamento', 'turismo'],
      ['Derecho de la niña y el niño a vivir una vida libre de violencia', 'derechos-ninez'],
      ['Derechos reconocidos a favor de la Madre Tierra', 'madre-tierra-economia'],
      ['Actividades económicas primarias, secundarias y terciarias', 'madre-tierra-economia'],
      [
        'Identidad cultural. Danzas y otras manifestaciones identitarias de la región',
        'identidad-cultural',
      ],
      [
        'Organizaciones indígena originario campesinos y sociales departamentales',
        'luchas-sociales',
      ],
      [
        'Luchas sociales e indígena originarios: “Guerra del Gas”, “Guerra del Agua” y “1ra Marcha Indígena por el',
        'luchas-sociales',
      ],
      ['Fechas cívicas en el Estado Plurinacional', 'identidad-cultural'],
      ['Ubicación geográfica de Bolivia (Sud América)', 'ubicacion-bolivia'],
      [
        'Naciones y pueblos indígena originarios de tierras bajas y tierras altas',
        'naciones-pueblos',
      ],
      [
        'Información y prevención de la trata de personas a través de las TICS y seguridad de las niñas y los niños',
        'derechos-ninez',
      ],
      ['Causas y consecuencias de la migración en Bolivia', 'naciones-pueblos'],
      [
        'Despatriarcalización en las relaciones de personas y ejercicio del poder',
        'convivencia-valores',
      ],
      ['Intolerancia a todo acto de corrupción', 'convivencia-valores'],
    ],
  ],
  [
    '5.°',
    CIENCIAS_SOCIALES_5,
    [
      ['“Guerra Federal” entre liberales y conservadores', 'guerra-federal'],
      ['Mapa de pérdidas territoriales de Bolivia', 'perdidas-chaco'],
      [
        'Usurpación del Litoral por parte de Chile y acciones heroicas de Genoveva Ríos y Juancito Pinto',
        'litoral',
      ],
      ['Guerra del Chaco', 'perdidas-chaco'],
      ['Culturas antes de la colonia, en el territorio nacional', 'culturas-precoloniales'],
      ['Consecuencias contra la vida, cultura y economía de la invasión española', 'colonia'],
      [
        'Organización política y social en la época colonial y resistencia de los pueblos indígenas',
        'colonia',
      ],
      [
        'Movimientos independentistas en el Alto Perú y creación de la República de Bolivia',
        'independencia',
      ],
      [
        'El tributo indígena, resistencia y principales rebeliones de los pueblos indígenas en la República colonial',
        'colonia',
      ],
      [
        'Líderes y héroes de las naciones y pueblos indígena originario campesinos',
        'rebeliones-lideres',
      ],
      ['Mujeres lideresas y sus aportes en la historia de Bolivia', 'rebeliones-lideres'],
      [
        'Lucha de las naciones y pueblos indígena originario campesinos y afrobolivianos en la construcción del Estado',
        'estado-plurinacional',
      ],
      ['Asamblea Constituyente y la fundación del Estado Plurinacional', 'estado-plurinacional'],
      [
        'Constitución Política del Estado Plurinacional: modelo de Estado y derechos fundamentales',
        'estado-plurinacional',
      ],
    ],
  ],
  [
    '6.°',
    CIENCIAS_SOCIALES_6,
    [
      [
        'Organización política y social de las naciones y pueblos originarios del Norte, Centro y Sur del Abya Yala',
        'abya-yala',
      ],
      [
        'Principios de convivencia de los diferentes pueblos del Abya Yala y las consecuencias de la invasión europea',
        'abya-yala',
      ],
      [
        'Movimientos de resistencia de los Pueblos Originarios del Abya Yala, contra la exclusión y sometimiento',
        'abya-yala',
      ],
      ['Rol de la Iglesia Católica en el proceso colonial', 'iglesia-colonia'],
      [
        'Historia territorial de Bolivia, pérdidas por guerras y por vía diplomática',
        'historia-territorial',
      ],
      ['Los “Barones del Estaño” y saqueo de nuestros minerales', 'estano-1952'],
      ['La Revolución Nacional de 1952 y los períodos dictatoriales', 'estano-1952'],
      [
        'Seguridad Vial en ámbito regional y nacional. Análisis de estadísticas, formas de prevención de accidentes',
        'seguridad-vial',
      ],
      [
        'La libertad, el diálogo, la inclusión, la participación, la igualdad y el respeto en las instituciones',
        'convivencia-violencia',
      ],
      [
        'Mecanismos para prevenir el bullyng en la escuela, la familia, y la comunidad',
        'convivencia-violencia',
      ],
      ['Tipos de violencia, sus causas y consecuencias', 'convivencia-violencia'],
      ['Derecho universal al agua potable en nuestro Estado Plurinacional', 'derecho-agua'],
      ['Ejercicio de la democracia representativa, participativa y comunitaria', 'democracia'],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toEqual([id])
  })
})

it('lo que es opinión (modelo económico, política) no trae preguntas de alternativas', () => {
  expect(ids(CIENCIAS_SOCIALES_6, 'Modelo Económico boliviano de redistribución')).toEqual([])
  expect(ids(CIENCIAS_SOCIALES_6, 'Concepción de la política como servicio al pueblo')).toEqual([])
})
