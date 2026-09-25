import { describe, expect, it } from 'vitest'
import { crearListaNeePdf } from './neePdf.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

describe('la lista de estudiantes con necesidades en PDF', () => {
  it('trae a los marcados de cada curso, con su necesidad, y el aviso de confidencialidad', () => {
    const curso = {
      id: 'c5a',
      label: '5° A',
      grade: '5',
      parallel: 'A',
      students: [{ name: 'APAZA ANA' }, { name: 'CHOQUE LUIS' }],
    }
    const nee = {
      c5a: {
        [claveEstudiante(curso.students[1], curso)]: { tipo: 'TDAH', apoyo: 'Consignas cortas' },
      },
    }
    const pdf = crearListaNeePdf({
      config: { institucion: 'U.E. Bolívar' },
      grupos: [curso],
      nee,
    }).output()
    expect(pdf).toContain('(CHOQUE LUIS) Tj')
    expect(pdf).toContain('(TDAH) Tj')
    expect(pdf).not.toContain('(APAZA ANA) Tj')
    expect(pdf).toContain('Documento confidencial')
  })
})
