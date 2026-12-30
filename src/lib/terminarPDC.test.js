import { describe, expect, it } from 'vitest'
import {
  PASOS_TERMINAR,
  debeArmar,
  extrasDelPDC,
  numeroDePaso,
  pasoAnterior,
  resumenDelPlan,
  terminarConPreguntas,
} from './terminarPDC.js'

const semana = (titulo, conSecuencia = true) => ({
  contenido: titulo ? { id: titulo, titulo } : null,
  secuencia: conSecuencia ? { id: `s-${titulo}` } : null,
})

describe('terminar el PDC con preguntas', () => {
  it('sólo un PDC nuevo empezado con preguntas sigue con preguntas', () => {
    expect(terminarConPreguntas({ modoPreguntas: true })).toBe(true)
    // Un PDC ya guardado se corrige en la tabla, como siempre.
    expect(terminarConPreguntas({ modoPreguntas: true, pdcGuardado: 'id' })).toBe(false)
    // La guía en vivo señala botones del editor.
    expect(terminarConPreguntas({ modoPreguntas: true, guiaActiva: true })).toBe(false)
    expect(terminarConPreguntas({ modoPreguntas: false })).toBe(false)
  })

  it('va de temas a sumar a listo, y «Atrás» desde temas vuelve a las preguntas', () => {
    expect(PASOS_TERMINAR).toEqual(['temas', 'sumar', 'listo'])
    expect(pasoAnterior('listo')).toBe('sumar')
    expect(pasoAnterior('sumar')).toBe('temas')
    expect(pasoAnterior('temas')).toBeNull()
    expect(numeroDePaso('temas')).toBe(1)
    expect(numeroDePaso('listo')).toBe(3)
  })

  it('no vuelve a armar un plan ya armado al volver con «Atrás»', () => {
    expect(debeArmar([{ area: 'Matemática', semanas: [semana(null, false)] }])).toBe(true)
    expect(debeArmar([{ area: 'Matemática', semanas: [semana('Números')] }])).toBe(false)
  })
})

describe('resumen de «Tu PDC está listo»', () => {
  it('nombra el tema de cada semana y dice cuál quedó sin tema', () => {
    const [mat] = resumenDelPlan({
      areas: [
        {
          area: 'Matemática',
          objetivo: { id: 1 },
          semanas: [
            semana('Números'),
            semana('Números'),
            semana('Fracciones'),
            semana(null, false),
          ],
        },
      ],
    })
    expect(mat.area).toBe('Matemática')
    expect(mat.completa).toBe(true)
    expect(mat.semanas.map((s) => s.tema)).toEqual(['Números', 'Números', 'Fracciones', ''])
    expect(mat.semanas[3].armada).toBe(false)
  })

  it('una materia sin objetivo no está completa: no se podría descargar', () => {
    const [a] = resumenDelPlan({ areas: [{ area: 'Física', semanas: [semana('Ondas')] }] })
    expect(a.completa).toBe(false)
  })

  it('cuenta lo que se sumó, y nada si no se sumó nada', () => {
    expect(extrasDelPDC({ areas: [{ area: 'Matemática' }] })).toEqual([])
    expect(
      extrasDelPDC({
        areas: [{ area: 'Matemática', estrategia: { id: 'x' } }, { area: 'Lenguaje' }],
        fortalecimiento: [{}, {}],
        adaptaciones: { general: '', significativas: [{}] },
      }),
    ).toEqual([
      'Estrategia Nacional en 1 materia',
      '2 actividades de fortalecimiento',
      'adaptaciones para 1 estudiante',
    ])
    expect(
      extrasDelPDC({ adaptaciones: { general: 'Trabajo en pares', significativas: [] } }),
    ).toEqual(['adaptaciones curriculares'])
  })
})

describe('cada cuánto se toma prueba, en el resumen', () => {
  it('se nombra entre lo que se sumó', () => {
    expect(extrasDelPDC({ areas: [], pruebas: 'tema' })).toEqual(['una prueba escrita por tema'])
    expect(extrasDelPDC({ areas: [], pruebas: null })).toEqual([])
  })
})
