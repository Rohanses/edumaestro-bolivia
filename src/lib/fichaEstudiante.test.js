import { describe, expect, it } from 'vitest'
import { estadoDeTrabajo, fichaDelEstudiante, mensajeDeLaFicha } from './fichaEstudiante.js'
import { crearFichaEstudiantePdf } from './fichaEstudiantePdf.js'

const curso = { id: 'c4a', label: '4° A', students: [{ name: 'Ana Quispe' }] }
const base = {
  curso,
  estudiante: curso.students[0],
  clave: 'ana',
  hoy: '2026-11-30',
  periodos: [
    { id: 't2', label: '2.º trimestre', fechas: ['2026-08-03', '2026-08-05'] },
    { id: 't3', label: '3.er trimestre', fechas: ['2026-11-02', '2026-11-04', '2026-11-06', '2026-11-09', '2026-12-01'] },
  ],
  marcasCurso: {
    '2026-08-03': { ana: 'A' },
    '2026-08-05': { ana: 'F' },
    '2026-11-02': { ana: 'R' },
    '2026-11-04': { ana: 'L' },
    '2026-11-06': { ana: 'F' },
    '2026-11-09': { ana: 'A' },
    // Futura: no cuenta.
    '2026-12-01': { ana: 'F' },
  },
  diasSinClases: { '2026-11-09': { motivo: 'reunion' } },
  trabajosCurso: [
    { id: 't1', titulo: 'Maqueta', fecha: '2026-11-02', medicion: 'entrega' },
    { id: 't2', titulo: 'Lectura', fecha: '2026-11-04', medicion: 'entrega' },
    { id: 't3', titulo: 'Problemas', fecha: '2026-11-06' },
    { id: 'p1', titulo: 'Prueba', fecha: '2026-11-06', prueba: {} },
    { id: 't4', titulo: 'Futura', fecha: '2026-12-05' },
  ],
  notasCurso: {
    '2026-11-02': { ana: { 'trabajo:t1': 'S' } },
    '2026-11-04': { ana: { 'trabajo:t2': 'NP' } },
    '2026-11-06': { ana: { 'trabajo:t3': '7' } },
  },
  filaDe: (id) => (id === 't3' ? { nota: 48, ser: 8, saber: 20, hacer: 17, auto: 3, valoracion: 'ED' } : null),
  observaciones: [
    { f: '2026-11-02', t: 'ayudo' },
    { f: '2026-11-04', t: 'ayudo' },
    { f: '2026-11-06', t: 'participo' },
    { f: '2026-11-06', t: 'material' },
  ],
  necesidad: '',
}

describe('ficha del estudiante', () => {
  const ficha = fichaDelEstudiante(base)

  it('la asistencia cuenta como el panel: A + R sobre A + R + F, sin L, SC ni días futuros', () => {
    expect(ficha.asistencia).toMatchObject({ A: 1, R: 1, F: 2, L: 1, clases: 4, pct: 50 })
    expect(ficha.asistencia.ultimasFaltas).toEqual(['2026-11-06', '2026-08-05'])
  })

  it('las tareas: entregó (también con puntaje), no presentó; las pruebas y las futuras no cuentan', () => {
    expect(ficha.tareas).toMatchObject({ total: 3, entrego: 2, noPresento: 1, enProceso: 0, sinMarcar: 0 })
    expect(ficha.tareas.pendientes).toEqual([{ titulo: 'Lectura', fecha: '2026-11-04' }])
  })

  it('las notas son las de «Notas del trimestre», trimestre por trimestre', () => {
    expect(ficha.notas.map((n) => [n.label, n.nota])).toEqual([
      ['2.º trimestre', null],
      ['3.er trimestre', 48],
    ])
  })

  it('las observaciones: lo bueno primero, con cuántas veces', () => {
    expect(ficha.observaciones.positivas).toBe(3)
    expect(ficha.observaciones.mejorar).toBe(1)
    expect(ficha.observaciones.resumen.map((o) => [o.id, o.veces])).toEqual([
      ['ayudo', 2],
      ['participo', 1],
      ['material', 1],
    ])
  })

  it('el WhatsApp no lleva la nota exacta: dice si va aprobando o necesita reforzar', () => {
    const texto = mensajeDeLaFicha(ficha, { maestro: 'Prof. Mamani', area: 'Matemática' })
    expect(texto).toContain('Le saluda Prof. Mamani, docente de Matemática (4° A)')
    expect(texto).toContain('asistió a 2 de 4 clases')
    expect(texto).toContain('entregó 2 de 3 tareas')
    expect(texto).toContain('ayudó a un compañero')
    expect(texto).toContain('Necesita reforzar algunos temas')
    expect(texto).toContain('«Lectura» (04/11)')
    expect(texto).not.toMatch(/48/)
  })

  it('reconoce cada marca de tarea', () => {
    expect(['S', 'P', 'N', 'NP', '', '15', 'x'].map(estadoDeTrabajo)).toEqual([
      'entrego',
      'en-proceso',
      'no-presento',
      'no-presento',
      'sin-marcar',
      'entrego',
      'sin-marcar',
    ])
  })

  it('el PDF sale en una hoja', () => {
    const doc = crearFichaEstudiantePdf({ ficha, config: { institucion: 'U.E. X', gestion: '2026' } })
    expect(doc.getNumberOfPages()).toBe(1)
  })
})
