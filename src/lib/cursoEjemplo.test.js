import { describe, expect, it } from 'vitest'
import { NOMBRES_EJEMPLO, cursoDeEjemplo, esCuadernoDeEjemplo } from './cursoEjemplo.js'

describe('curso de ejemplo del cuaderno', () => {
  it('se parece al curso del último PDC del maestro', () => {
    const d = cursoDeEjemplo({ nivel: 'Secundaria', grado: '3° B' })
    expect(d.groups).toHaveLength(1)
    expect(d.groups[0].label).toBe('Secundaria · 3° A')
    expect(d.students).toHaveLength(NOMBRES_EJEMPLO.length)
    expect(d.students.every((s) => s.groupId === d.groups[0].id)).toBe(true)
  })

  it('sin PDC usa 4° de Primaria', () => {
    expect(cursoDeEjemplo(null).groups[0].label).toBe('Primaria · 4° A')
  })

  it('va marcado como ejemplo, y una lista leída no', () => {
    expect(esCuadernoDeEjemplo(cursoDeEjemplo())).toBe(true)
    expect(esCuadernoDeEjemplo({ groups: [] })).toBe(false)
    expect(esCuadernoDeEjemplo(null)).toBe(false)
  })

  it('no trae RUDE ni carnet: nada que parezca un dato real', () => {
    expect(cursoDeEjemplo().students.every((s) => !s.rude && !s.ci && !s.birthDate)).toBe(true)
  })
})
