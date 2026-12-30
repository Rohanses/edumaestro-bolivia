// @vitest-environment happy-dom
import { beforeEach, describe, expect, it } from 'vitest'
import './generadores.js'
import { registrarTodo } from './porGrado/todos.js'
import './cartillaPrimaria.js'
import { temasDe } from './cartilla.js'
import {
  huboClases,
  marcarSaludo,
  materiasDelBuho,
  medallasDelTrimestre,
  preguntaDelBuho,
  saludoDeHora,
  sigueDondeQuedaste,
  yaSaludoHoy,
} from './buhoSaluda.js'

registrarTodo()

describe('El búho saluda', () => {
  it('saluda según la hora', () => {
    expect(saludoDeHora(8)).toBe('Buenos días')
    expect(saludoDeHora(15)).toBe('Buenas tardes')
    expect(saludoDeHora(20)).toBe('Buenas noches')
  })
  it('sólo pregunta por la escuela los días con clases', () => {
    expect(huboClases('2027-03-10')).toBe(true) // miércoles
    expect(huboClases('2027-03-13')).toBe(false) // sábado
    expect(huboClases('2027-01-12')).toBe(false) // vacaciones
    expect(huboClases('2026-12-01')).toBe(false)
    expect(preguntaDelBuho('2027-03-10')).toBe('¿Qué materia viste hoy en la escuela?')
    expect(preguntaDelBuho('2027-03-13')).toBe('¿Qué materia quieres repasar hoy?')
  })
  it.each([1, 2, 3, 4, 5, 6])('en %i.° muestra las materias de todos los días y «otra»', (g) => {
    const { primero, otras } = materiasDelBuho(g)
    expect(primero.slice(0, 4)).toEqual(['mat', 'cyl', 'cn', 'cs'])
    expect(otras.length).toBeGreaterThan(0)
    expect(otras).not.toContain('mat')
  })
})

describe('Sigue donde quedaste y medallas del trimestre', () => {
  beforeEach(() => localStorage.clear())
  const fecha = '2027-03-10'
  it('sin jugar nada no hay tema a medias ni medallas', () => {
    expect(sigueDondeQuedaste(3, 'Primaria', fecha, new Set())).toBeNull()
    const m = medallasDelTrimestre(3, 'Primaria', fecha, new Set())
    expect(m.ganadas).toBe(0)
    expect(m.total).toBeGreaterThan(5)
    expect(m.tri).toBe(1)
  })
  it('encuentra el tema empezado y no terminado; el terminado cuenta como medalla', () => {
    const [t1, t2] = temasDe(3, 'mat')[0].filter((t) => t.juegos.length > 1)
    const jugados = new Set([...t1.juegos.map((j) => j.clave), t2.juegos[0].clave])
    const s = sigueDondeQuedaste(3, 'Primaria', fecha, jugados)
    expect(s.area).toBe('mat')
    expect(s.tema.n).toBe(t2.n)
    expect(s.hechos).toBe(1)
    expect(medallasDelTrimestre(3, 'Primaria', fecha, jugados).ganadas).toBe(1)
  })
  it('habla sola una vez al día por niño', () => {
    expect(yaSaludoHoy('h1', fecha)).toBe(false)
    marcarSaludo('h1', fecha)
    expect(yaSaludoHoy('h1', fecha)).toBe(true)
    expect(yaSaludoHoy('h1', '2027-03-11')).toBe(false)
    expect(yaSaludoHoy('h2', fecha)).toBe(false)
  })
})
