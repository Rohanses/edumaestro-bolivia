import { describe, expect, it } from 'vitest'
import { bancoDe, sugerirPreguntas, temasDelContenido } from './index.js'
import { MATEMATICA_4 } from './matematica4.js'
import { ponerSugeridas } from '../preguntasSugeridas.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

const cuarto = { level: 'Primaria', grade: '4' }
const ids = (contenido) => temasDelContenido(MATEMATICA_4, contenido).map((t) => t.id)

describe('el banco de Matemática 4.°', () => {
  it('cada pregunta tiene una sola respuesta correcta entre sus alternativas', () => {
    for (const tema of MATEMATICA_4) {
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
    // Un carácter fuera de WinAnsi (el «−» de restar, por ejemplo) sale como basura en el PDF.
    const winAnsi = /^[\x20-\x7e¡-ÿ€‚ƒ„…†‡ˆ‰Š‹ŒŽ‘’“”•–—˜™š›œžŸ]*$/
    for (const tema of MATEMATICA_4) {
      for (const q of tema.preguntas) for (const t of [q.p, ...q.o]) expect(t).toMatch(winAnsi)
    }
  })

  it('es el de Matemática de 4.° de Primaria y de nadie más', async () => {
    expect(await bancoDe({ area: 'Matemática', curso: cuarto }).cargar()).toBe(MATEMATICA_4)
    expect(
      bancoDe({ area: 'MATEMATICA', curso: { level: 'Primaria', grade: '4°' } }),
    ).not.toBeNull()
    // 4.° de Secundaria tiene su propio banco (matematicaSec4.js), no este.
    expect(
      await bancoDe({ area: 'Matemática', curso: { level: 'Secundaria', grade: '4' } }).cargar(),
    ).not.toBe(MATEMATICA_4)
    expect(bancoDe({ area: 'Técnica Tecnológica', curso: cuarto })).toBeNull()
  })
})

describe('qué temas trae cada contenido del PDC', () => {
  it('reconoce el tema con el título de la ampliación del catálogo', () => {
    expect(ids({ titulo: 'Números naturales de 5 dígitos: antecesor y sucesor' })).toEqual([
      'lectura',
    ])
    expect(ids({ titulo: 'Números romanos hasta el mil' })).toEqual(['romanos'])
    expect(ids({ titulo: 'Líneas y puntos: rectas, semirrectas y segmentos' })).toEqual(['lineas'])
    expect(ids({ titulo: 'Geometría: figuras planas, perímetro y área' })).toEqual([
      'poligonos',
      'area',
    ])
  })

  it('con el enunciado oficial, que es general, mira también la descripción', () => {
    expect(
      ids({
        titulo: 'Números naturales de 4 y 5 dígitos',
        descripcion:
          'Antecesor y sucesor de números naturales de 4 y 5 dígitos en la recta numérica; Valor posicional: Centena de mil, unidad de millón',
      }),
    ).toEqual(['lectura', 'posicional'])
  })

  it('manda el título: lo que la descripción nombra de paso no trae preguntas', () => {
    expect(
      ids({
        titulo: 'Multiplicación y división de fracciones homogéneas',
        descripcion:
          'Resolución con fracciones homogéneas y representación gráfica de sus resultados.',
      }),
    ).toEqual(['fracciones', 'homogeneas'])
  })

  it('la adición de fracciones es de fracciones, no de números naturales', () => {
    expect(ids({ titulo: 'Multiplicación y división de fracciones homogéneas' })).toEqual([
      'fracciones',
      'homogeneas',
    ])
    expect(ids({ titulo: 'Adición y sustracción de números decimales' })).toEqual(['decimales'])
  })

  it('«números naturales» sólo cuenta si nada más reconoce el contenido', () => {
    expect(ids({ titulo: 'Adición de números naturales con 4 y 5 dígitos' })).toEqual(['adicion'])
    expect(ids({ titulo: 'Números naturales hasta 10.000' })).toEqual(['lectura'])
  })

  it('un contenido de otra materia no trae preguntas', () => {
    expect(ids({ titulo: 'La leyenda y el mito' })).toEqual([])
  })
})

describe('las preguntas sugeridas para una prueba', () => {
  const contenidos = [
    { titulo: 'Números naturales de 5 dígitos: antecesor y sucesor' },
    { titulo: 'Propiedades de la adición: conmutativa, asociativa y elemento neutro' },
    { titulo: 'Triángulos: clasificación según sus lados y ángulos' },
  ]

  it('reparte las preguntas entre todo lo avanzado, no sólo el primer contenido', () => {
    const r = sugerirPreguntas({ temas: MATEMATICA_4, contenidos, cantidad: 9 })
    expect(r.preguntas).toHaveLength(9)
    expect(r.temas).toEqual([
      'Números de 4 y 5 cifras: lectura, antecesor y sucesor',
      'Adición y sus propiedades',
      'Polígonos, triángulos y perímetro',
    ])
    expect(r.preguntas.slice(0, 3).map((q) => q.texto)).toEqual([
      MATEMATICA_4[0].preguntas[0].p,
      MATEMATICA_4[3].preguntas[0].p,
      MATEMATICA_4[12].preguntas[0].p,
    ])
  })

  it('si el banco se queda corto, trae las que hay', () => {
    const r = sugerirPreguntas({
      temas: MATEMATICA_4,
      contenidos: [{ titulo: 'Números romanos hasta el mil' }],
      cantidad: 30,
    })
    expect(r.preguntas).toHaveLength(MATEMATICA_4.find((t) => t.id === 'romanos').preguntas.length)
  })

  it('entran a la clave como preguntas válidas, con su respuesta marcada', () => {
    const r = sugerirPreguntas({ temas: MATEMATICA_4, contenidos, cantidad: 10 })
    const prueba = ponerSugeridas({ opciones: 4, preguntas: [] }, r.preguntas)
    expect(prueba.preguntas).toHaveLength(10)
    for (const p of prueba.preguntas) expect(p.opciones[p.correcta]).toBeTruthy()
  })

  it('sin banco o sin temas reconocidos, no sugiere nada', () => {
    expect(sugerirPreguntas({ temas: null, contenidos })).toBeNull()
    expect(
      sugerirPreguntas({ temas: MATEMATICA_4, contenidos: [{ titulo: 'El cuento' }] }),
    ).toBeNull()
  })
})

describe('cómo se bajan los bancos', () => {
  it('cada import() lleva su ruta escrita, para que Vite la empaquete', async () => {
    const { readFileSync } = await import('node:fs')
    const fuente = readFileSync(new URL('./index.js', import.meta.url), 'utf8')
    const imports = [...fuente.matchAll(/import\(([^)]*)\)/g)].map((m) => m[1].trim())
    expect(imports.length).toBeGreaterThan(0)
    for (const ruta of imports) expect(ruta).toMatch(/^'\.\/[A-Za-z0-9]+\.js'$/)
  })
})
