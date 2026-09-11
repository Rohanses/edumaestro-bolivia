import { describe, expect, it } from 'vitest'
import {
  edadMeses,
  fechaValida,
  resumenNotas,
  validarEvidencia,
  progreso,
  informeFamiliar,
  obtenerAsistenciaQR,
  revisarEstudiantes,
} from './domain.js'
import { tablaEstudiantes, proponerDocumento } from './importar.js'

describe('seguimiento educativo', () => {
  it('rechaza fechas imposibles y calcula la edad al evaluar', () => {
    expect(fechaValida('2026-02-30')).toBe(false)
    expect(edadMeses('2016-09-10', '2026-09-09')).toBe(119)
    expect(edadMeses('', '2026-09-09')).toBeNull()
  })
  it('no convierte pendientes ni diagnóstico en ceros o notas', () => {
    expect(resumenNotas([], 'a', 't1').total).toBeNull()
    const base = {
      studentId: 'a',
      period: 't1',
      graded: true,
      status: 'observado',
      purpose: 'curricular',
      score: 80,
    }
    const ev = ['SER', 'SABER', 'HACER', 'AUTO'].map((gradeDimension) => ({
      ...base,
      gradeDimension,
    }))
    ev.push({ ...base, purpose: 'diagnostica', gradeDimension: 'SER', score: 0 })
    expect(resumenNotas(ev, 'a', 't1').total).toBe(80)
    ev.push({ ...base, gradeDimension: 'HACER', score: 0 })
    expect(resumenNotas(ev, 'a', 't1').total).toBe(64)
  })
  it('mantiene un cero observado y excluye una interrupción', () => {
    const rows = [
      {
        studentId: 'a',
        period: 't1',
        purpose: 'curricular',
        graded: true,
        status: 'observado',
        score: 0,
        gradeDimension: 'SER',
      },
      {
        studentId: 'a',
        period: 't1',
        purpose: 'curricular',
        graded: true,
        status: 'interrumpido',
        score: 100,
        gradeDimension: 'SER',
      },
    ]
    expect(resumenNotas(rows, 'a', 't1').dimensiones[0].promedio).toBe(0)
  })
  it('exige documentar adaptaciones y rechaza notas diagnósticas', () => {
    expect(() =>
      validarEvidencia({
        studentId: 'a',
        date: '2026-09-09',
        domain: 'Equilibrio',
        activity: 'Caminar',
        status: 'adaptado',
      }),
    ).toThrow('adaptación')
    expect(() =>
      validarEvidencia({
        studentId: 'a',
        date: '2026-09-09',
        domain: 'Equilibrio',
        activity: 'Caminar',
        status: 'observado',
        purpose: 'diagnostica',
        score: 80,
        graded: true,
        gradeDimension: 'HACER',
      }),
    ).toThrow('curricular')
  })
  it('separa series cuando cambia el protocolo o el apoyo', () => {
    const base = {
      studentId: 'a',
      domain: 'Equilibrio',
      protocol: 'v1',
      unit: 's',
      status: 'observado',
      value: 5,
      date: '2026-09-01',
      id: '1',
    }
    const p = progreso(
      [
        base,
        { ...base, id: '2', date: '2026-09-09', value: 8 },
        { ...base, id: '3', adaptation: 'Con apoyo', value: 20 },
      ],
      'a',
    )
    expect(p).toHaveLength(2)
    expect(p[0].cambio).toBe(3)
    expect(p[1].cambio).toBeNull()
  })
  it('el informe no filtra antecedentes, QR o RUDE', () => {
    const report = informeFamiliar(
      {
        id: 'a',
        name: 'Ejemplo',
        group: '4A',
        rude: 'SECRETO',
        qrToken: 'TOKEN',
        health: 'PRIVADO',
      },
      [{ studentId: 'a', period: 't1', shareFamily: false, feedback: 'PRIVADO' }],
      [],
      [],
      't1',
    )
    expect(JSON.stringify(report)).not.toMatch(/SECRETO|TOKEN|PRIVADO/)
  })
  it('un QR solo identifica al estudiante de ese curso', () => {
    const students = [{ id: 'a', qrToken: 'abc', group: '4A' }]
    expect(obtenerAsistenciaQR('pdcfaster:student:abc', students, '4A').id).toBe('a')
    expect(() => obtenerAsistenciaQR('pdcfaster:student:abc', students, '5A')).toThrow('otro curso')
    expect(() => obtenerAsistenciaQR('https://example.com', students, '4A')).toThrow()
  })
  it('advierte duplicados sin fusionar nombres', () => {
    const rows = revisarEstudiantes([
      { name: 'José Pérez', group: '4A' },
      { name: 'Jose Perez', group: '4A' },
    ])
    expect(rows).toHaveLength(2)
    expect(rows[1].avisos.join('')).toContain('repetido')
  })
  it('lee columnas conservando RUDE como texto', () => {
    const rows = tablaEstudiantes([
      ['Nombre completo', 'Curso', 'Paralelo', 'RUDE', 'Fecha de nacimiento'],
      ['Ana Ejemplo', '4', 'A', '00123456789123', '09/08/2017'],
    ])
    expect(rows[0]).toEqual({
      name: 'Ana Ejemplo',
      group: '4 A',
      rude: '00123456789123',
      birthDate: '2017-08-09',
    })
  })
  it('nunca asigna una fecha detectada como plazo sin revisión', () => {
    const p = proponerDocumento('Citación emitida 09/09/2026 para reunión 15/09/2026')
    expect(p.suggestedDates).toHaveLength(2)
    expect(p.dueDate).toBe('')
  })
})
