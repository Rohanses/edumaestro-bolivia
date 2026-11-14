import { describe, expect, it } from 'vitest'
import {
  agregarEstudiante,
  editarEstudiante,
  enOrdenAlfabetico,
  moverEstudiante,
  ordenarAlfabetico,
  reordenarSiToca,
  sumarCurso,
} from './editarLista.js'

const curso = (students, extra = {}) => ({
  groups: [{ id: 'g1', label: '3° A', grade: '3', parallel: 'A', level: 'Primaria', shift: 'MAÑANA', students, ...extra }],
})
const est = (name, rude = '') => ({ name, rude })
const nombres = (d) => d.groups[0].students.map((s) => s.name)

// Dueño, 14-11-2026: «¿ya se actualizan por orden alfabético de forma
// automática y también se puede ordenar de acuerdo a criterio personal?»
describe('el orden de la lista', () => {
  const abc = curso([est('APAZA LUIS'), est('CHOQUE ANA'), est('MAMANI JUAN')])

  it('corregir un apellido en una lista alfabética la reacomoda sola', () => {
    const r = editarEstudiante({ data: abc }, { cursoId: 'g1', indice: 0, cambios: { nombre: 'ZAPATA LUIS' } })
    expect(nombres(reordenarSiToca(abc, r.data, 'g1'))).toEqual(['CHOQUE ANA', 'MAMANI JUAN', 'ZAPATA LUIS'])
  })

  it('una lista pegada en otro orden no se reordena sola', () => {
    const pegada = curso([est('MAMANI JUAN'), est('APAZA LUIS')])
    const r = editarEstudiante({ data: pegada }, { cursoId: 'g1', indice: 0, cambios: { nombre: 'MAMANI JUAN CARLOS' } })
    expect(nombres(reordenarSiToca(pegada, r.data, 'g1'))).toEqual(['MAMANI JUAN CARLOS', 'APAZA LUIS'])
  })

  it('con las flechas queda el orden propio y ya no se reordena solo', () => {
    const movido = moverEstudiante(abc, 'g1', 2, -1)
    expect(nombres(movido)).toEqual(['APAZA LUIS', 'MAMANI JUAN', 'CHOQUE ANA'])
    expect(movido.groups[0].ordenPropio).toBe(true)
    const r = editarEstudiante({ data: movido }, { cursoId: 'g1', indice: 0, cambios: { nombre: 'ZAPATA LUIS' } })
    expect(nombres(reordenarSiToca(movido, r.data, 'g1'))).toEqual(['ZAPATA LUIS', 'MAMANI JUAN', 'CHOQUE ANA'])
  })

  it('con orden propio, el agregado y lo pegado van al final', () => {
    const movido = moverEstudiante(abc, 'g1', 0, 1)
    expect(nombres(agregarEstudiante(movido, 'g1', { nombre: 'BELTRAN ROSA' })).at(-1)).toBe('BELTRAN ROSA')
    const { data } = sumarCurso(movido, { id: 'g1', students: [est('ARCE PEDRO')] })
    expect(nombres(data).at(-1)).toBe('ARCE PEDRO')
  })

  it('«Ordenar A‑Z» vuelve al orden alfabético automático', () => {
    const d = ordenarAlfabetico(moverEstudiante(abc, 'g1', 2, -2), 'g1')
    expect(nombres(d)).toEqual(['APAZA LUIS', 'CHOQUE ANA', 'MAMANI JUAN'])
    expect(d.groups[0].ordenPropio).toBeUndefined()
    expect(enOrdenAlfabetico(d.groups[0])).toBe(true)
    expect(nombres(agregarEstudiante(d, 'g1', { nombre: 'BELTRAN ROSA' }))[1]).toBe('BELTRAN ROSA')
  })

  it('no se mueve más allá de los extremos', () => {
    expect(moverEstudiante(abc, 'g1', 0, -1)).toBe(abc)
    expect(moverEstudiante(abc, 'g1', 2, 1)).toBe(abc)
  })
})
