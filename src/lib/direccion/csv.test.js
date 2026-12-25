import { describe, expect, it } from 'vitest'
import { aCSV, diasHabiles, reporteMensualCSV } from './csv.js'

describe('CSV para Excel en español', () => {
  it('lleva BOM, separa con punto y coma y escapa comillas', () => {
    const t = aCSV([{ titulo: 'Nombre', valor: (f) => f.n }], [{ n: 'Ñuflo; "Ana"' }])
    expect(t.startsWith('\uFEFF')).toBe(true)
    expect(t).toContain('"Ñuflo; ""Ana"""')
  })
  it('un nombre que empieza con = no se vuelve fórmula', () => {
    expect(aCSV([{ titulo: 'x', valor: (f) => f }], ['=HYPERLINK("x")'])).toContain(`'=HYPERLINK`)
  })
})

describe('el cuadro del mes', () => {
  it('sólo días hábiles', () => {
    expect(diasHabiles('2027-03')).toHaveLength(23)
    expect(diasHabiles('2027-03')[0]).toBe('2027-03-01')
  })
  it('una fila por estudiante con P/A/F/L, totales y porcentaje; días futuros en blanco', () => {
    const e = { id: 'e1', nombres: 'Ana', apellidos: 'Prueba' }
    const csv = reporteMensualCSV({
      mes: '2027-03',
      estudiantes: [e],
      filasPorDia: {
        '2027-03-01': [{ estudiante: e, estado: 'presente' }],
        '2027-03-02': [{ estudiante: e, estado: 'falta' }],
      },
      hoy: '2027-03-02',
    })
    const [cab, fila] = csv.replace('\uFEFF', '').trim().split('\r\n')
    expect(cab).toBe('N.°;Estudiante;01;02;P;A;F;L;% asistencia')
    expect(fila).toBe('1;Prueba Ana;P;F;1;0;1;0;50')
  })
})
