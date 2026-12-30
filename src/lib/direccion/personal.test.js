import { describe, expect, it } from 'vitest'
import {
  codigoLegible,
  enlaceUnirme,
  mensajeInvitacion,
  normalizarCodigo,
  normalizarSie,
  sieValido,
} from './personal.js'

describe('colegio por código SIE y código del personal (datos por colegio, paso 3)', () => {
  it('el SIE son 8 dígitos, escritos como sea', () => {
    expect(normalizarSie(' 8073-0001 ')).toBe('80730001')
    expect(sieValido('80730001')).toBe(true)
    expect(sieValido('8073 0001')).toBe(true)
    expect(sieValido('1234')).toBe(false)
    expect(sieValido('')).toBe(false)
  })
  it('el código se escribe en minúsculas o con guion y vale igual', () => {
    expect(normalizarCodigo('abcd-efgh')).toBe('ABCDEFGH')
    expect(codigoLegible('ABCDEFGH')).toBe('ABCD-EFGH')
  })
  it('el mensaje de WhatsApp lleva el enlace con el código y para qué rol', () => {
    const m = mensajeInvitacion({
      colegio: 'U.E. Prueba',
      rol: 'docente',
      codigo: 'ABCDEFGH',
      vence: '2027-01-06T12:00:00',
    })
    expect(m).toContain('U.E. Prueba')
    expect(m).toContain('como docente')
    expect(m).toContain(enlaceUnirme('ABCDEFGH'))
    expect(m).toContain('ABCD-EFGH')
    expect(m).toMatch(/6 de enero/)
  })
})

describe('los cursos del docente (datos por colegio, paso 4)', () => {
  it('agrupa a los estudiantes por curso y área, en orden de grado', async () => {
    const { agruparPorCurso, cursosDeDocente } = await import('./personal.js')
    const cursos = [
      { id: 'c4', nivel: 'Primaria', grado: 4, paralelo: 'A' },
      { id: 'c3', nivel: 'Primaria', grado: 3, paralelo: 'A' },
    ]
    const g = agruparPorCurso(
      [
        { estudiante_id: '1', nombres: 'Beto', apellidos: 'P', curso_id: 'c4', area: '' },
        { estudiante_id: '2', nombres: 'Ana', apellidos: 'P', curso_id: 'c3', area: '' },
        { estudiante_id: '3', nombres: 'Ceci', apellidos: 'Q', curso_id: 'c3', area: '' },
      ],
      cursos,
    )
    expect(g.map((x) => [x.curso.id, x.estudiantes.length])).toEqual([
      ['c3', 2],
      ['c4', 1],
    ])
    expect(cursosDeDocente([{ user_id: 'a' }, { user_id: 'b' }], 'a')).toHaveLength(1)
  })
})
