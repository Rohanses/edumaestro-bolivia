import { describe, expect, it } from 'vitest'
import {
  alternarObservacion,
  participacionSugerida,
  ponerParticipacionSugerida,
  resumenObservaciones,
  tiposDelDia,
} from './observacionesSer.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

const curso = { id: 'c1', grade: '3', parallel: 'A', students: [{ name: 'Ana' }, { name: 'Luis' }, { name: 'Rosa' }] }
const [ana, luis, rosa] = curso.students.map((s) => claveEstudiante(s, curso))

describe('observaciones del Ser', () => {
  it('un toque anota y el segundo toque del mismo día deshace', () => {
    let obs = alternarObservacion({}, { cursoId: 'c1', clave: ana, fecha: '2026-11-06', tipo: 'ayudo' })
    expect([...tiposDelDia(obs, 'c1', ana, '2026-11-06')]).toEqual(['ayudo'])
    obs = alternarObservacion(obs, { cursoId: 'c1', clave: ana, fecha: '2026-11-06', tipo: 'ayudo' })
    expect(tiposDelDia(obs, 'c1', ana, '2026-11-06').size).toBe(0)
    expect(alternarObservacion(obs, { cursoId: 'c1', clave: ana, fecha: '2026-11-06', tipo: 'inventado' })).toBe(obs)
  })

  it('la sugerida: 8, +1 por cada 2 positivas, −1 por cada por mejorar, entre 4 y 10', () => {
    expect(participacionSugerida(0, 0)).toBe(null)
    expect(participacionSugerida(1, 0)).toBe(8)
    expect(participacionSugerida(4, 0)).toBe(10)
    expect(participacionSugerida(9, 0)).toBe(10)
    expect(participacionSugerida(2, 2)).toBe(7)
    expect(participacionSugerida(0, 9)).toBe(4)
  })

  it('el resumen cuenta sólo el rango y lo más nuevo va primero', () => {
    const obs = {
      c1: {
        [ana]: [
          { f: '2026-09-01', t: 'participo' },
          { f: '2026-10-02', t: 'participo' },
          { f: '2026-10-09', t: 'respeto' },
        ],
      },
    }
    const filas = resumenObservaciones({ curso, obs, desde: '2026-10-01', hasta: '2026-12-01', claveDe: claveEstudiante })
    expect(filas[0]).toMatchObject({ positivas: 1, mejorar: 1, sugerida: 7 })
    expect(filas[0].lista.map((o) => o.f)).toEqual(['2026-10-09', '2026-10-02'])
    expect(filas[1].sugerida).toBe(null)
  })

  it('poner la sugerida no pisa lo que el maestro ya escribió', () => {
    const casillas = { c1: { T3: { [luis]: { participacion: '6' } } } }
    const filas = [
      { clave: ana, sugerida: 9, escrita: null },
      { clave: luis, sugerida: 10, escrita: 6 },
      { clave: rosa, sugerida: null, escrita: null },
    ]
    const r = ponerParticipacionSugerida(casillas, { cursoId: 'c1', periodoId: 'T3', filas })
    expect(r.puestas).toBe(1)
    expect(r.casillas.c1.T3[ana].participacion).toBe('9')
    expect(r.casillas.c1.T3[luis].participacion).toBe('6')
    expect(r.casillas.c1.T3[rosa]).toBeUndefined()
  })
})
