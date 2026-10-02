import { describe, expect, it } from 'vitest'
import {
  agregarEstudiante,
  dudasDelCurso,
  dudasDelNombre,
  editarEstudiante,
  quitarEstudiante,
  reclavar,
  sumarCurso,
} from './editarLista.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

const curso = {
  id: 'c5',
  level: 'Primaria',
  grade: '5',
  parallel: 'A',
  shift: 'MAÑANA',
  students: [
    { name: 'CHOQUE FLORES LUIS', rude: '' },
    { name: 'MAMANI ANA 4412', rude: '' },
    { name: 'QUISPE ROSA', rude: '801234567890123' },
  ],
}
const data = { groups: [curso], students: curso.students }

describe('los nombres que parecen mal leídos', () => {
  it('números, símbolos, un solo nombre, repetidos', () => {
    expect(dudasDelNombre('QUISPE MAMANI ANA')).toEqual([])
    expect(dudasDelNombre('MAMANI ANA 4412')).toContain('tiene números')
    expect(dudasDelNombre('QUISPE#ROSA')).toContain('tiene símbolos raros')
    expect(dudasDelNombre('ROSA')).toContain('le falta apellido o nombre')
    expect(dudasDelNombre('PENDIENTE DE VALIDACIÓN')).toEqual(['sin nombre'])
  })

  it('en el curso, marca los repetidos', () => {
    const dos = { students: [{ name: 'ANA QUISPE' }, { name: 'ana  quispe' }] }
    expect(dudasDelCurso(dos).map((d) => d.includes('está repetido'))).toEqual([true, true])
  })
})

describe('corregir un estudiante', () => {
  /**
   * Sin RUDE, la clave es el nombre: corregirlo movía su asistencia y sus notas
   * a una clave que nadie tenía. Tienen que ir con él.
   */
  it('corregir el nombre de alguien sin RUDE se lleva su asistencia y sus notas', () => {
    const vieja = claveEstudiante(curso.students[1], curso)
    const marcas = { c5: { '2026-10-01': { [vieja]: 'A' } } }
    const notas = { c5: { '2026-10-01': { [vieja]: { 'x:hacer1': '7' } } } }
    const r = editarEstudiante(
      { data, marcas, notas },
      { cursoId: 'c5', indice: 1, cambios: { nombre: 'mamani  ana' } },
    )
    const nueva = claveEstudiante(r.data.groups[0].students[1], curso)
    expect(r.data.groups[0].students[1].name).toBe('MAMANI ANA')
    expect(r.cambioClave).toBe(true)
    expect(r.marcas.c5['2026-10-01']).toEqual({ [nueva]: 'A' })
    expect(r.notas.c5['2026-10-01'][nueva]).toEqual({ 'x:hacer1': '7' })
  })

  it('también se lleva sus notas del registro de papel y su necesidad educativa', () => {
    const vieja = claveEstudiante(curso.students[1], curso)
    const casillas = { c5: { 'trimestre-3': { [vieja]: { 'saber:0': '40' } } } }
    const nee = { c5: { [vieja]: { tipo: 'TDAH' } } }
    const r = editarEstudiante(
      { data, marcas: {}, notas: {}, casillas, nee },
      { cursoId: 'c5', indice: 1, cambios: { nombre: 'mamani ana' } },
    )
    const nueva = claveEstudiante(r.data.groups[0].students[1], curso)
    expect(r.casillas.c5['trimestre-3']).toEqual({ [nueva]: { 'saber:0': '40' } })
    expect(r.nee.c5).toEqual({ [nueva]: { tipo: 'TDAH' } })
  })

  it('con RUDE, corregir el nombre no toca su clave', () => {
    const r = editarEstudiante(
      { data, marcas: {}, notas: {} },
      { cursoId: 'c5', indice: 2, cambios: { nombre: 'QUISPE CONDORI ROSA' } },
    )
    expect(r.cambioClave).toBe(false)
  })

  it('agregar va en su lugar alfabético y quitar no borra lo marcado', () => {
    const con = agregarEstudiante(data, 'c5', { nombre: 'Apaza Luna Juan' })
    expect(con.groups[0].students.map((s) => s.name)[0]).toBe('APAZA LUNA JUAN')
    expect(con.students).toHaveLength(4)
    expect(agregarEstudiante(data, 'c5', { nombre: '12' })).toBeNull()
    const sin = quitarEstudiante(con, 'c5', 0)
    expect(sin.groups[0].students).toHaveLength(3)
  })

  it('cambiar el paralelo mueve a todos los que no tienen RUDE', () => {
    const r = reclavar({ marcas: { c5: { d: { a: 'A', b: 'F' } } }, notas: {} }, 'c5', [
      ['a', 'a2'],
    ])
    expect(r.marcas.c5.d).toEqual({ a2: 'A', b: 'F' })
  })
})

describe('pegar un curso que ya existe', () => {
  it('suma sólo los que faltaban, no reemplaza el curso', () => {
    const pegado = {
      id: 'c5',
      students: [
        { name: 'QUISPE ROSA', rude: '801234567890123' },
        { name: 'ZENTENO MARIO', rude: '' },
      ],
    }
    const { data: nuevo, agregados } = sumarCurso(data, pegado)
    expect(agregados).toBe(1)
    expect(nuevo.groups[0].students.map((s) => s.name)).toEqual([
      'CHOQUE FLORES LUIS',
      'MAMANI ANA 4412',
      'QUISPE ROSA',
      'ZENTENO MARIO',
    ])
  })

  it('un curso nuevo se agrega entero', () => {
    const { data: nuevo, agregados } = sumarCurso(data, { id: 'c6', students: [{ name: 'X Y' }] })
    expect(agregados).toBe(1)
    expect(nuevo.groups).toHaveLength(2)
  })
})

describe('la evaluación de logros acompaña al estudiante', () => {
  // Auditoría del 02-10-2026: al corregir un nombre, sus marcas de la evaluación
  // de logros del trimestre quedaban con la clave vieja.
  it('al corregir el nombre, sus marcas pasan a la clave nueva', () => {
    const vieja = claveEstudiante(curso.students[1], curso)
    const logros = { c5: { 'trimestre-1': { [vieja]: { 'p1-hacer': 'N' } } } }
    const r = editarEstudiante(
      { data, logros },
      { cursoId: 'c5', indice: 1, cambios: { nombre: 'MAMANI ANA' } },
    )
    const nueva = claveEstudiante(r.data.groups[0].students[1], r.data.groups[0])
    expect(r.cambioClave).toBe(true)
    expect(r.logros.c5['trimestre-1'][nueva]).toEqual({ 'p1-hacer': 'N' })
    expect(r.logros.c5['trimestre-1'][vieja]).toBeUndefined()
  })

  it('sin logros todavía, no se rompe', () => {
    expect(reclavar({}, 'c5', [['a', 'b']]).logros).toBeUndefined()
  })
})
