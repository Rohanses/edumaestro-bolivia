import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { TECNICA_TECNOLOGICA_1, TECNICA_TECNOLOGICA_4 } from './tecnicaTecnologica.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

describe.each([
  ['1.° a 3.°', TECNICA_TECNOLOGICA_1],
  ['4.° a 6.°', TECNICA_TECNOLOGICA_4],
])('el banco de Técnica Tecnológica %s de Primaria', (_, BANCO) => {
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
  for (const tema of TECNICA_TECNOLOGICA_1)
    for (const q of tema.preguntas) expect(q.o).toHaveLength(3)
})

it('1.° a 3.° de Primaria comparten un banco y 4.° a 6.° el otro; Secundaria no tiene', async () => {
  const de = (grade, level = 'Primaria') =>
    bancoDe({ area: 'Técnica Tecnológica', curso: { level, grade } })
  for (const g of ['1', '2', '3']) expect(await de(g).cargar()).toBe(TECNICA_TECNOLOGICA_1)
  for (const g of ['4', '5', '6°']) expect(await de(g).cargar()).toBe(TECNICA_TECNOLOGICA_4)
  expect(de('2', 'Secundaria')).toBeNull()
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022). Un
// título puede traer más de un tema: basta con que traiga el que se espera.
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.° a 3.°',
    TECNICA_TECNOLOGICA_1,
    [
      [
        'Artefactos y herramientas: utilidad, precaución y uso adecuado en la vida cotidiana',
        'herramientas',
      ],
      ['Figuras básicas de papel en la elaboración de origami', 'origami-juguetes'],
      [
        'Productos tecnológicos del contexto: computadora, celular, radio, televisión y otros',
        'productos-tecnologicos',
      ],
      [
        'Objetos o juguetes del contexto con: arcilla, plastilina y/o materiales del contexto y lego',
        'origami-juguetes',
      ],
      [
        'Herramientas básicas en la agricultura y cocina: utilidad, precaución y uso adecuado en la vida cotidiana',
        'herramientas',
      ],
      [
        'Teoría básica de la robótica en nuestro entorno expresado en dibujos (carrusel, teleférico, movilidades',
        'robotica',
      ],
      [
        'Herramientas y materiales: Utilización pertinentes para la elaboración de juguetes',
        'origami-juguetes',
      ],
      [
        'Partes elementales de la computadora y sus funciones: Teclado, monitor, CPU, mouse, cámara, parlantes',
        'computadora',
      ],
      ['Manejo de programas sencillos (Paint, Scratch, Gcompris)', 'programas'],
      ['Dibujo y diseño de juguete robot a mano alzada y/o digital (Paint)', 'robotica'],
      ['Opciones del procesador de textos Word (producción de textos)', 'programas'],
      ['Correos electrónicos (Gmail, Hotmail y otros)', 'internet-seguro'],
      ['Navegadores en internet (Google, Mozilla, Firefox y otros)', 'programas'],
      [
        'Plataformas de comunicación: Zoom, Google Meet y otros (función y uso adecuado)',
        'internet-seguro',
      ],
      [
        'Seguridad informática: antivirus, cortafuegos (firewall) en la computadora personal',
        'internet-seguro',
      ],
    ],
  ],
  [
    '4.° a 6.°',
    TECNICA_TECNOLOGICA_4,
    [
      [
        'Componentes electrónicos para la construcción de mecanismos (pequeños motores o transformadores)',
        'electronica',
      ],
      ['Diseño físico y/o digital (Paint) del plano de construcción de un robot móvil', 'robotica'],
      ['Juguete robot móvil y el empleo de fuentes de energía (pilas y/o baterías)', 'robotica'],
      [
        'Hoja de cálculo Excel: funciones básicas (combinación y operaciones básicas con celdas, tablas y gráfico de',
        'excel',
      ],
      [
        'Redes sociales: WhatsApp, Telegram, Facebook, Instagram y TikTok. (empleo adecuado y responsable de las',
        'redes-sociales',
      ],
      [
        'Plataforma de gestión de aula: Classroom, Moodle y otros (función y uso adecuado)',
        'plataformas',
      ],
      ['Aplicaciones de Google Drive y Jamboard', 'plataformas'],
      ['Creación de blogs personalizados', 'plataformas'],
      ['Programación por bloques: Scratch Jr, TinkerCad, S4A, Mbloc y/o otros)', 'programacion'],
      ['Robot seguidor de luz con material del entorno y casos de prueba', 'robotica'],
      [
        'Introducción al uso y las bondades del Arduino (físico y/o simulador), instalación del IDE Arduino',
        'electronica',
      ],
      ['Programación de un semáforo con LED', 'electronica'],
      ['Hojas electrónicas Excel en la computadora personal y dispositivos móviles', 'excel'],
      ['Programación con Robomint', 'programacion'],
      ['Aplicaciones educativas: Kahoot, Khan Academy y/o otros', 'plataformas'],
      [
        'Edición de imágenes y videos educativos (Window Movie Maker, KineMaster, Canva, y otros)',
        'edicion',
      ],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toContain(id)
  })
})

it('«Tecnologías propias y NyPIOs» es el título de una unidad y no trae preguntas', () => {
  expect(ids(TECNICA_TECNOLOGICA_1, 'TECNOLOGÍAS PROPIAS Y NyPIOs')).toEqual([])
  expect(ids(TECNICA_TECNOLOGICA_4, 'TECNOLOGÍAS PROPIAS Y NyPIOs')).toEqual([])
})
