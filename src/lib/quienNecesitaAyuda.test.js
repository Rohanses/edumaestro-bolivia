import { describe, expect, it } from 'vitest'
import {
  estaAtendido,
  mensajeParaFamilia,
  queHacer,
  quienNecesitaAyuda,
  urgentesSinAtender,
} from './quienNecesitaAyuda.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

const curso = {
  id: 'c1',
  label: '4.º B',
  grade: '4',
  parallel: 'B',
  students: [{ name: 'Ana' }, { name: 'Brayan' }, { name: 'Rosa' }],
}
const [ana, bra, rosa] = curso.students.map((s) => claveEstudiante(s, curso))
const fechas = ['2026-10-01', '2026-10-02', '2026-10-05', '2026-10-06', '2026-10-07', '2026-11-20']
const base = { curso, fechas, hoy: '2026-10-08', claveDe: claveEstudiante }

describe('¿quién necesita ayuda?', () => {
  it('nadie aparece si todo está bien', () => {
    const marcasCurso = Object.fromEntries(fechas.slice(0, 5).map((f) => [f, { [ana]: 'A', [bra]: 'A', [rosa]: 'A' }]))
    expect(quienNecesitaAyuda({ ...base, marcasCurso })).toEqual([])
  })

  it('faltas seguidas al final: la licencia no corta la racha y 3 es urgente', () => {
    const marcasCurso = {
      '2026-10-01': { [ana]: 'A', [bra]: 'A' },
      '2026-10-02': { [ana]: 'F', [bra]: 'A' },
      '2026-10-05': { [ana]: 'L', [bra]: 'F' },
      '2026-10-06': { [ana]: 'F', [bra]: 'F' },
      '2026-10-07': { [ana]: 'F', [bra]: 'A' },
    }
    const r = quienNecesitaAyuda({ ...base, marcasCurso })
    expect(r.map((e) => e.nombre)).toEqual(['Ana'])
    expect(r[0].senales[0].texto).toBe('Faltó las 3 últimas clases')
    expect(r[0].nivel).toBe('urgente')
  })

  it('un día sin clases o sin lista pasada no cuenta', () => {
    const marcasCurso = {
      '2026-10-05': { [ana]: 'F' },
      '2026-10-06': { [ana]: 'F' },
      '2026-10-07': { [ana]: 'A' },
    }
    const r = quienNecesitaAyuda({ ...base, marcasCurso, diasSinClases: { '2026-10-07': { motivo: 'Paro' } } })
    expect(r[0].senales[0].texto).toBe('Faltó las 2 últimas clases')
    expect(r[0].nivel).toBe('atencion')
  })

  it('muchas faltas sueltas con asistencia baja', () => {
    const marcasCurso = {
      '2026-10-01': { [rosa]: 'F' },
      '2026-10-02': { [rosa]: 'A' },
      '2026-10-05': { [rosa]: 'F' },
      '2026-10-06': { [rosa]: 'F' },
      '2026-10-07': { [rosa]: 'A' },
    }
    const r = quienNecesitaAyuda({ ...base, marcasCurso })
    expect(r[0].senales[0].texto).toBe('3 faltas en el trimestre (asistencia 40\u00a0%)')
  })

  it('tareas «NP» o «No»: desde 2, y las futuras no cuentan', () => {
    const trabajosCurso = [
      { id: 't1', titulo: 'Maqueta', fecha: '2026-10-01', medicion: 'entrega' },
      { id: 't2', titulo: 'Informe', fecha: '2026-10-05', medicion: 'puntaje' },
      { id: 't3', titulo: 'Afiche', fecha: '2026-11-20', medicion: 'entrega' },
    ]
    const notasCurso = {
      '2026-10-01': { [bra]: { 'trabajo:t1': 'N' }, [ana]: { 'trabajo:t1': 'N' } },
      '2026-10-05': { [bra]: { 'trabajo:t2': 'NP' } },
      '2026-11-20': { [ana]: { 'trabajo:t3': 'N' } },
    }
    const r = quienNecesitaAyuda({ ...base, trabajosCurso, notasCurso })
    expect(r.map((e) => e.nombre)).toEqual(['Brayan'])
    expect(r[0].senales[0].texto).toBe('2 tareas sin presentar: Maqueta (01/10), Informe (05/10)')
  })

  it('nota de un PDC bajo 51 es urgente y va primero', () => {
    const marcasCurso = { '2026-10-06': { [ana]: 'F' }, '2026-10-07': { [ana]: 'F' } }
    const filasNotas = [{ clave: rosa, porPdc: [{ num: 1, nota: 43 }, { num: 2, nota: null }] }]
    const r = quienNecesitaAyuda({ ...base, marcasCurso, filasNotas })
    expect(r.map((e) => e.nombre)).toEqual(['Rosa', 'Ana'])
    expect(r[0].senales[0].texto).toBe('PDC 1: 43/100 (menos de 51)')
    expect(queHacer(r[0])).toMatch(/reforzar/)
  })

  it('«Ya lo atendí» dura 14 días y no se cuenta en el botón', () => {
    const filasNotas = [{ clave: rosa, porPdc: [{ num: 1, nota: 40 }] }]
    const r = quienNecesitaAyuda({ ...base, filasNotas, atendidos: { [rosa]: '2026-10-01' } })
    expect(r[0].atendido).toBe('2026-10-01')
    expect(urgentesSinAtender(r)).toBe(0)
    expect(estaAtendido('2026-09-20', '2026-10-08')).toBe(false)
  })

  it('el mensaje a la familia no lleva notas exactas', () => {
    const texto = mensajeParaFamilia({
      estudiante: { nombre: 'Rosa', senales: [{ tipo: 'faltas' }, { tipo: 'notas' }] },
      curso,
      maestro: 'Prof. Quispe',
      area: 'Matemática',
    })
    expect(texto).toContain('Prof. Quispe, docente de Matemática (4.º B)')
    expect(texto).toContain('Rosa ha faltado a varias clases y necesita reforzar algunos temas')
    expect(texto).not.toMatch(/\d+\/100/)
  })
})
