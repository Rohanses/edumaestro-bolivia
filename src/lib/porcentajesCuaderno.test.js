import { describe, expect, it } from 'vitest'
import { porcentajesDelCurso, rangosDelPanel } from './porcentajesCuaderno.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

const curso = {
  id: 'c1',
  grade: '4',
  parallel: 'B',
  students: [{ name: 'Ana' }, { name: 'Brayan' }, { name: 'Rosa' }],
}
const [ana, bra, rosa] = curso.students.map((s) => claveEstudiante(s, curso))

describe('panel de porcentajes', () => {
  it('la licencia y el día sin clases no bajan la asistencia', () => {
    const r = porcentajesDelCurso({
      curso,
      fechas: ['2026-10-01', '2026-10-02', '2026-10-03'],
      marcasCurso: {
        '2026-10-01': { [ana]: 'A', [bra]: 'R', [rosa]: 'F' },
        '2026-10-02': { [ana]: 'A', [bra]: 'L', [rosa]: 'A' },
        '2026-10-03': { [ana]: 'F', [bra]: 'F', [rosa]: 'F' },
      },
      diasSinClases: { '2026-10-03': { motivo: 'reunion' } },
    })
    // A+R = 4 de 5 (la L y todo el día SC fuera)
    expect(r.asistencia.pct).toBe(80)
    expect(r.asistencia.L).toBe(1)
  })

  it('cuenta sólo los trabajos «Entregó o no», y en blanco no es No', () => {
    const r = porcentajesDelCurso({
      curso,
      trabajosCurso: [
        { id: 't1', titulo: 'Fracciones', fecha: '2026-10-27', medicion: 'entrega' },
        { id: 't2', titulo: 'Tabla', fecha: '2026-10-20', medicion: 'entrega' },
        { id: 't3', titulo: 'Maqueta', fecha: '2026-10-21', medicion: 'puntaje', sobre: 20 },
      ],
      notasCurso: {
        '2026-10-27': { [ana]: { 'trabajo:t1': 'S' }, [bra]: { 'trabajo:t1': 'P' }, [rosa]: { 'trabajo:t1': 'N' } },
        '2026-10-20': { [ana]: { 'trabajo:t2': 'S' }, [bra]: { 'trabajo:t2': 'S' } },
        '2026-10-21': { [ana]: { 'trabajo:t3': 18 } },
      },
      fotosPorTrabajo: { t1: 2, t3: 1 },
    })
    expect(r.entregas).toMatchObject({ S: 3, P: 1, N: 1, marcadas: 5, trabajos: 2, pctS: 60 })
    expect(r.porTrabajo.map((t) => [t.id, t.pct])).toEqual([['t1', 33], ['t2', 100]])
    expect(r.apoyo.map((e) => e.nombre)).toEqual(['Rosa'])
    // 3 fotos de 3 trabajos × 3 estudiantes
    expect(r.fotos).toEqual({ cantidad: 3, posibles: 9, pct: 33 })
  })

  it('filtra por mes o trimestre', () => {
    const r = porcentajesDelCurso({
      curso,
      rango: { desde: '2026-10-01', hasta: '2026-10-31' },
      trabajosCurso: [
        { id: 't1', titulo: 'Oct', fecha: '2026-10-27', medicion: 'entrega' },
        { id: 't2', titulo: 'Sep', fecha: '2026-09-20', medicion: 'entrega' },
      ],
    })
    expect(r.porTrabajo.map((t) => t.id)).toEqual(['t1'])
    expect(r.asistencia.pct).toBeNull()
    const rangos = rangosDelPanel({
      fechas: ['2026-09-02', '2026-10-01'],
      periodos: [{ id: 'trimestre-3', label: '3er trimestre', fechas: ['2026-09-02', '2026-10-01'] }],
    })
    expect(rangos.map((x) => x.etiqueta)).toEqual(['Octubre', 'Septiembre', '3er trimestre'])
  })
})
