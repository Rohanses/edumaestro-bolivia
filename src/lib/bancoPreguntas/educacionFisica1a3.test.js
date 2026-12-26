import { describe, expect, it } from 'vitest'
import { bancoDe, temasDelContenido } from './index.js'
import { EDUCACION_FISICA_1, EDUCACION_FISICA_2, EDUCACION_FISICA_3 } from './educacionFisica1a3.js'
import { MAX_OPCIONES, MIN_OPCIONES } from '../hojaRespuestas.js'

describe('el banco de Educación Física 1.° a 3.° de Primaria', () => {
  it('cada pregunta tiene tres alternativas y una sola correcta, para leerla en voz alta', () => {
    for (const tema of EDUCACION_FISICA_1) {
      expect(tema.preguntas.length).toBeGreaterThanOrEqual(6)
      for (const q of tema.preguntas) {
        expect(q.o).toHaveLength(3)
        expect(q.o.length).toBeGreaterThanOrEqual(MIN_OPCIONES)
        expect(q.o.length).toBeLessThanOrEqual(MAX_OPCIONES)
        expect(new Set(q.o).size).toBe(q.o.length)
        expect(q.o).toContain(q.r)
      }
    }
  })

  it('sólo usa letras que la hoja impresa sabe dibujar (Helvetica de jsPDF)', () => {
    const winAnsi = /^[\x20-\x7e¡-ÿ€‚ƒ„…†‡ˆ‰Š‹ŒŽ‘’“”•–—˜™š›œžŸ]*$/
    for (const tema of EDUCACION_FISICA_1) {
      for (const q of tema.preguntas) for (const t of [q.p, ...q.o]) expect(t).toMatch(winAnsi)
    }
  })

  it('los ids de tema no se repiten', () => {
    expect(new Set(EDUCACION_FISICA_1.map((t) => t.id)).size).toBe(EDUCACION_FISICA_1.length)
  })
})

it('1.°, 2.° y 3.° de Primaria comparten banco, porque comparten contenidos oficiales', async () => {
  const de = (grade) =>
    bancoDe({ area: 'Educación Física y Deportes', curso: { level: 'Primaria', grade } })
  expect(await de('1').cargar()).toBe(EDUCACION_FISICA_1)
  expect(await de('2°').cargar()).toBe(EDUCACION_FISICA_2)
  expect(await de('3').cargar()).toBe(EDUCACION_FISICA_3)
  expect(EDUCACION_FISICA_2).toBe(EDUCACION_FISICA_1)
})

// Los enunciados oficiales (Planes y Programas Primaria, RM 1040/2022), iguales en 1.°, 2.° y 3.°.
const ids = (titulo) => temasDelContenido(EDUCACION_FISICA_1, { titulo }).map((t) => t.id)

describe('qué tema trae cada contenido oficial de 1.° a 3.° de Primaria', () => {
  it.each([
    [
      'Medidas antropométricas: (Peso talla) e índice de masa corporal, detección de alteraciones posturales',
      ['medidas-salud'],
    ],
    ['Juegos motores, tradicionales y populares en actividades recreativas', ['juegos']],
    ['Gimnasia educativa: Procedimientos organizativos y formaciones', ['gimnasia']],
    [
      'Ejercicios de atletismo (mini atletismo): Arrancada, pasos normales, transitorios y carrera de rendimiento de',
      ['atletismo'],
    ],
    [
      'Arrancada, pasos normales, transitorios y carrera de rendimiento de 30 a 50 m, carrera de relevo con reglas',
      ['atletismo'],
    ],
    [
      'Mini básquet: Juegos pre deportivos individuales y grupales y hábitos del consumo de alimentos que',
      ['medidas-salud', 'basquet'],
    ],
    ['Mini Voleibol: Digitación, antebrazo', ['voley']],
    ['Fútbol: Pase, recepción y conducción con reglas de juego', ['futbol']],
    [
      'Deportes individuales, tenis de mesa (simples, dobles y mixtos), natación',
      ['tenis-natacion'],
    ],
    ['Deportes de mesa Ajedrez, tablero y piezas reglas básicas', ['ajedrez']],
  ])('«%s» → %s', (titulo, esperados) => {
    expect(ids(titulo)).toEqual(esperados)
  })
})
