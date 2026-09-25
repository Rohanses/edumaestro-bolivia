import { describe, expect, it } from 'vitest'
import { crearRegistroDetalladoPdf } from './registroDetalladoPdf.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

describe('el registro detallado', () => {
  const curso = {
    id: 'c',
    label: '4° A',
    grade: '4',
    parallel: 'A',
    students: [{ name: 'ANA', rude: '1' }],
  }
  const clase = (fecha) => ({
    numero: 1,
    fecha,
    productos: [{ id: 'x:hacer1', dimension: 'hacer', medicion: 'cotejo', titulo: 'Saque' }],
  })

  it('una hoja por mes con clases; los meses sin nada que evaluar no ocupan hoja', () => {
    const meses = [
      { id: 'm1', etiqueta: 'PDC 1', clases: [clase('2026-10-05')] },
      { id: 'm2', etiqueta: 'PDC 2', clases: [{ numero: 1, fecha: '2026-11-02', productos: [] }] },
      { id: 'm3', etiqueta: 'PDC 3', clases: [clase('2026-11-30')] },
    ]
    const doc = crearRegistroDetalladoPdf({
      curso,
      meses,
      notasCurso: {},
      cierres: { m1: '2026-10-30' },
    })
    expect(doc.getNumberOfPages()).toBe(2)
  })

  it('trae la asistencia pasada en la app, clase por clase', () => {
    const marcasCurso = { '2026-10-05': { [claveEstudiante(curso.students[0], curso)]: 'R' } }
    const doc = crearRegistroDetalladoPdf({
      curso,
      meses: [{ id: 'm1', etiqueta: 'PDC 1', clases: [clase('2026-10-05')] }],
      notasCurso: {},
      marcasCurso,
    })
    const pdf = doc.output()
    expect(pdf).toContain('(As) Tj')
    expect(pdf).toContain('(R) Tj')
  })
})
