import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { ARTES_PLASTICAS_1, ARTES_PLASTICAS_4 } from './artesPlasticas.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

describe.each([
  ['1.° a 3.°', ARTES_PLASTICAS_1],
  ['4.° a 6.°', ARTES_PLASTICAS_4],
])('el banco de Artes Plásticas y Visuales %s de Primaria', (_, BANCO) => {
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
  for (const tema of ARTES_PLASTICAS_1) for (const q of tema.preguntas) expect(q.o).toHaveLength(3)
})

it('1.° a 3.° de Primaria comparten un banco y 4.° a 6.° el otro; Secundaria no tiene', async () => {
  const de = (grade, level = 'Primaria') =>
    bancoDe({ area: 'Artes Plásticas y Visuales', curso: { level, grade } })
  for (const g of ['1', '2', '3']) expect(await de(g).cargar()).toBe(ARTES_PLASTICAS_1)
  for (const g of ['4', '5', '6°']) expect(await de(g).cargar()).toBe(ARTES_PLASTICAS_4)
  expect(de('2', 'Secundaria')).toBeNull()
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022). Un
// título puede traer más de un tema: basta con que traiga el que se espera.
const ids = (banco, titulo) => temasDelContenido(banco, { titulo }).map((t) => t.id)

describe.each([
  [
    '1.° a 3.°',
    ARTES_PLASTICAS_1,
    [
      ['Psicomotricidad (trazo a mano alzada)', 'punto-linea'],
      ['El arte del garabato', 'punto-linea'],
      ['El punto y la línea', 'punto-linea'],
      ['Dibujo de la familia', 'dibujo'],
      ['Diseños creativos con diferentes tipos de líneas', 'punto-linea'],
      ['Caligrafía I', 'caligrafia'],
      [
        'Percepción del tono y color (negro - blanco, amarillo - verde, azul - rojo, entre otros)',
        'color',
      ],
      ['Pintura con sorbete (bombilla)', 'color'],
      [
        'Composiciones de simetría y asimetría (pintura al dedo u otros propios del contexto)',
        'simetria',
      ],
      [
        'Primeras creaciones tridimensionales en materiales blandos (plastilina, masa, greda y otros) de acuerdo al',
        'modelado',
      ],
      [
        'Manualidades con materiales en desuso representando animales domésticos o salvajes',
        'manualidades',
      ],
      ['Decoraciones con papel, moldes ilustrados o impresos recortados', 'manualidades'],
      [
        'Trazados de figuras geométricas predefinidas con instrumentos geométricos. (regla recta)',
        'geometria',
      ],
      ['Técnicas pictóricas', 'color'],
      ['Origami como recurso expresivo y creativo', 'manualidades'],
      [
        'Trenzado o tejido con fibras vegetales, materiales reciclables u otros materiales del contexto',
        'manualidades',
      ],
      ['Dibujo contorno, silueta, dintorno de animales, plantas y personas', 'dibujo'],
      ['Concepto y aplicación de la luz y la sombra', 'dibujo'],
      ['El círculo y sus diseños creativos con el manejo del compás', 'geometria'],
      ['Aplicación de los colores primarios y secundarios en composiciones pictóricas', 'color'],
      ['Escultura con papel y otros materiales', 'modelado'],
      ['Composiciones artísticas a través del collage', 'manualidades'],
      ['Recortado y armado de formas volumétricas', 'modelado'],
    ],
  ],
  [
    '4.° a 6.°',
    ARTES_PLASTICAS_4,
    [
      ['DIBUJO ARTÍSTICO', 'dibujo-sombreado'],
      ['Dibujo de expresiones faciales en el estilo infantil', 'dibujo-sombreado'],
      [
        'Uso del sombreado en cuerpos simples (frutas, vasijas, cacharros, etc.)',
        'dibujo-sombreado',
      ],
      ['DIBUJO TÉCNICO', 'geometria'],
      ['Creatividad y lógica con tangram', 'geometria'],
      ['Caligrafía IV', 'letras'],
      ['Saturación del color', 'color'],
      [
        'Pintura de témpera sobre venesta, lienzo, etc. Temática bodegón (frutas y/o verduras del contexto)',
        'color',
      ],
      ['ESCULTURA', 'escultura'],
      [
        'Diseños de animales con relieve (usando semillas, canela, trompos, corteza de árbol, etc.)',
        'escultura',
      ],
      ['Composiciones artísticas con técnicas mixtas', 'composicion'],
      ['Degradación tonal orientada a la sensación del volumen', 'dibujo-sombreado'],
      ['Diseños decorativos ancestrales con instrumentos geométricos', 'geometria'],
      ['Medición de ángulos con el transportador', 'geometria'],
      ['Obtención de los colores del círculo cromático. (describimos en LC y LO)', 'color'],
      ['Follaje y celaje', 'color'],
      [
        'Maquetismo: en plastilina, arcilla, greda, masa, o pasta base con temática: “las culturas del Abya Yala”',
        'escultura',
      ],
      [
        'Diseño y pintado de polígonos regulares estrellados triángulo, cuadrado, rectángulo, rombo',
        'geometria',
      ],
      ['Diseño de carátulas', 'letras'],
      ['Diseño y Calado de letras molde', 'letras'],
      ['Estudio y análisis del Arte de las Culturas Aymara, Quechua, Guaraní', 'culturas'],
      [
        'Vestigios del arte colonial en Bolivia representados en los diferentes departamentos',
        'culturas',
      ],
      ['Concepto y ejercicio de composición, encuadre y encaje', 'composicion'],
      [
        'Técnicas de sombreado: Liso, achurado, jaspeado, puntillismo, circulismo, difuminado, garabateado',
        'dibujo-sombreado',
      ],
      ['Apreciación de obras artísticas de artistas bolivianos', 'culturas'],
      [
        'Primeras expresiones artísticas de orfebrería en arcilla u otros materiales del contexto',
        'escultura',
      ],
      ['Tallado en Jabón como Expresión artística cultural de los pueblos', 'escultura'],
    ],
  ],
])('qué tema trae cada contenido oficial de %s de Primaria', (_, banco, casos) => {
  it.each(casos)('«%s» → %s', (titulo, id) => {
    expect(ids(banco, titulo)).toContain(id)
  })
})
