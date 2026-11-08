import { describe, expect, it } from 'vitest'
import { bancoDe, sugerirPreguntas, temasDelContenido } from './index.js'
import { EDUCACION_FISICA_4 } from './educacionFisica4.js'
import { EDUCACION_FISICA_5 } from './educacionFisica5.js'
import { EDUCACION_FISICA_6 } from './educacionFisica6.js'
import { ponerSugeridas } from '../preguntasSugeridas.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'
import { existsSync, readFileSync } from 'node:fs'
import { especDeDibujo, ILUSTRADAS, rutaIlustracion, dibujarDePregunta } from '../dibujoPregunta.js'
import { crearCuestionarioPdf } from '../hojaRespuestasPdf.js'

const BANCOS = { 4: EDUCACION_FISICA_4, 5: EDUCACION_FISICA_5, 6: EDUCACION_FISICA_6 }
const curso = (grade, level = 'Primaria') => ({ level, grade })
const ids = (temas, titulo, descripcion = '') =>
  temasDelContenido(temas, { titulo, descripcion }).map((t) => t.id)

describe('los bancos de Educación Física 4.° a 6.° de Primaria', () => {
  for (const [g, temas] of Object.entries(BANCOS)) {
    it(`${g}.°: cada pregunta tiene una sola respuesta correcta entre sus alternativas`, () => {
      expect(new Set(temas.map((t) => t.id)).size).toBe(temas.length)
      for (const tema of temas) {
        expect(tema.preguntas.length).toBeGreaterThanOrEqual(6)
        for (const q of tema.preguntas) {
          expect(q.o.length).toBeGreaterThanOrEqual(MIN_OPCIONES)
          expect(q.o.length).toBeLessThanOrEqual(MAX_OPCIONES)
          expect(new Set(q.o).size).toBe(q.o.length)
          expect(q.o).toContain(q.r)
        }
      }
    })

    it(`${g}.°: sólo usa letras que la hoja impresa sabe dibujar`, () => {
      const winAnsi = /^[\x20-\x7e¡-ÿ€‚ƒ„…†‡ˆ‰Š‹ŒŽ‘’“”•–—˜™š›œžŸ]*$/
      for (const tema of temas)
        for (const q of tema.preguntas) for (const t of [q.p, ...q.o]) expect(t).toMatch(winAnsi)
    })

    it(`${g}.°: cada dibujo existe en el cuadernillo y la pregunta avisa que lo mire`, async () => {
      for (const tema of temas)
        for (const q of tema.preguntas.filter((x) => x.d)) {
          expect(await especDeDibujo(q.d), String(q.d)).toBeTruthy()
          expect(q.p.startsWith('Mira el dibujo.')).toBe(true)
        }
    })

    it(`${g}.°: es el banco de Educación Física de ${g}.° de Primaria`, async () => {
      expect(await bancoDe({ area: 'Educación Física', curso: curso(g) }).cargar()).toBe(temas)
    })
  }

  it('no hay banco de EF para otros grados ni para Secundaria', () => {
    expect(bancoDe({ area: 'Educación Física', curso: curso('3') })).toBeNull()
    expect(bancoDe({ area: 'Educación Física', curso: curso('5', 'Secundaria') })).toBeNull()
  })

  it('suman más de 300 preguntas y unas 50 con dibujo', () => {
    const todas = Object.values(BANCOS).flatMap((b) => b.flatMap((t) => t.preguntas))
    expect(todas.length).toBeGreaterThan(300)
    expect(todas.filter((q) => q.d).length).toBeGreaterThanOrEqual(45)
  })
})

describe('qué temas de EF trae cada contenido del PDC', () => {
  it('reconoce el deporte y el tema por el título', () => {
    expect(ids(EDUCACION_FISICA_4, 'Mini baloncesto: dribling en movimiento')).toEqual([
      'basquet-dribling-pase',
    ])
    expect(ids(EDUCACION_FISICA_4, 'Hidratación: el agua es vida')).toEqual(['hidratacion'])
    expect(ids(EDUCACION_FISICA_5, 'Ajedrez: el jaque y cómo salir de él')).toEqual(['ajedrez'])
    expect(ids(EDUCACION_FISICA_6, 'El bloqueo en la red')).toEqual(['voley-bloqueo-remate'])
  })

  it('el saque de tenis de mesa no trae preguntas de vóley', () => {
    expect(ids(EDUCACION_FISICA_5, 'Tenis de mesa: el servicio y el saque reglamentario')).toEqual([
      'tenis-mesa',
    ])
    expect(ids(EDUCACION_FISICA_5, 'Voleibol: saques con dirección')).toEqual([
      'voley-rotacion-colocacion',
    ])
  })

  it('el arquero del balonmano no trae preguntas de fútbol', () => {
    expect(ids(EDUCACION_FISICA_4, 'Balonmano: lanzamiento y arquero')).toEqual(['balonmano'])
  })

  it('un título sin gesto concreto trae los temas de su deporte por la descripción', () => {
    expect(ids(EDUCACION_FISICA_4, 'Mini vóley', 'Juego recreativo en la cancha')).toEqual([
      'voley-saque-voleo',
      'voley-recepcion-reglas',
    ])
  })

  it('un contenido de otra materia no trae preguntas', () => {
    expect(ids(EDUCACION_FISICA_4, 'La leyenda y el mito')).toEqual([])
  })
})

describe('las preguntas de EF sugeridas para una prueba', () => {
  it('llevan su dibujo hasta la clave y el cuestionario impreso', async () => {
    const r = sugerirPreguntas({
      temas: EDUCACION_FISICA_4,
      contenidos: [{ titulo: 'Voleibol: el saque bajo' }],
      cantidad: 10,
    })
    expect(r.preguntas).toHaveLength(10)
    const prueba = ponerSugeridas({ opciones: 4, preguntas: [] }, r.preguntas)
    expect(prueba.preguntas.filter((p) => p.dibujo).length).toBeGreaterThan(0)
    const doc = await crearCuestionarioPdf({
      trabajo: { titulo: 'Prueba de vóley', fecha: '2026-11-10', prueba },
      curso: { label: '4.° A' },
    })
    expect(doc.getNumberOfPages()).toBeGreaterThanOrEqual(1)
  })
})

describe('las ilustraciones de las preguntas de EF', () => {
  const todos = [EDUCACION_FISICA_4, EDUCACION_FISICA_5, EDUCACION_FISICA_6]
    .flatMap((b) => b.flatMap((t) => t.preguntas))
    .map((q) => q.d)
    .filter((d) => typeof d === 'string')

  it('cada ilustración anunciada existe en public/ y es de una pregunta del banco', () => {
    for (const d of ILUSTRADAS) {
      expect(todos, d).toContain(d)
      expect(existsSync(`public${rutaIlustracion(d)}`), d).toBe(true)
    }
  })

  it('los tableros de ajedrez no usan ilustración: van dibujados', () => {
    expect(rutaIlustracion({ tablero: { n: 4 } })).toBeNull()
  })

  it('la ilustración no se deforma: cuadrada o 5:4, conserva su proporción', async () => {
    const { jsPDF } = await import('jspdf')
    const deDisco = async (ruta) =>
      'data:image/jpeg;base64,' + readFileSync(`public${ruta}`).toString('base64')
    for (const d of ['vo4-saque/2', 'fu5-cabeceo/1']) {
      const doc = new jsPDF({ unit: 'mm', format: 'letter' })
      const llamadas = []
      const original = doc.addImage.bind(doc)
      doc.addImage = (img, fmt, x, y, w, h, ...resto) => {
        llamadas.push({ w, h })
        return original(img, fmt, x, y, w, h, ...resto)
      }
      await dibujarDePregunta(doc, d, 0, 0, 44, 36, { cargarImagen: deDisco })
      const props = doc.getImageProperties(await deDisco(rutaIlustracion(d)))
      const { w, h } = llamadas[0]
      expect(w / h, d).toBeCloseTo(props.width / props.height, 2)
      expect(w, d).toBeLessThanOrEqual(42)
      expect(h, d).toBeLessThanOrEqual(34)
    }
  })

  it('con la ilustración pone la imagen; sin ella, el dibujo de línea', async () => {
    const { jsPDF } = await import('jspdf')
    const doc = new jsPDF({ unit: 'mm', format: 'letter' })
    const deDisco = async (ruta) =>
      'data:image/jpeg;base64,' + readFileSync(`public${ruta}`).toString('base64')
    expect(
      await dibujarDePregunta(doc, 'vo4-saque/2', 10, 10, 44, 36, { cargarImagen: deDisco }),
    ).toBe('ilustracion')
    const sinSenal = async () => {
      throw new Error('sin señal')
    }
    expect(
      await dibujarDePregunta(doc, 'vo4-saque/2', 10, 60, 44, 36, { cargarImagen: sinSenal }),
    ).toBe('linea')
    expect(await dibujarDePregunta(doc, 'no-existe/9', 10, 110, 44, 36)).toBe(false)
  })
})
