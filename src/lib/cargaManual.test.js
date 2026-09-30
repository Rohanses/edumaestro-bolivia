import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { clasesDelPeriodo } from './clasesDelMes.js'
import { casillasDelRegistro, ponerNota } from './notasDeClase.js'
import { agregarTrabajo, calificados, quitarTrabajo } from './trabajosCuaderno.js'
import { casillasParaExcel } from './casillasExport.js'
import { avisosDelCuaderno } from './avisosCuaderno.js'

const curso = {
  id: 'c5',
  label: '5° A',
  grade: '5',
  level: 'Primaria',
  students: [{ name: 'APAZA ANA' }, { name: 'BLANCO LUIS' }],
}
const [ana, luis] = curso.students
const k = (s) => claveEstudiante(s, curso)
const fechas = ['2026-10-01', '2026-10-08']
const plan = {
  avance: [
    { num: 1, semana: 1, contenido: 'Fracciones', tienePdc: true, fechas: ['2026-10-01'] },
    { num: 1, semana: 2, contenido: 'Decimales', tienePdc: true, fechas: ['2026-10-08'] },
  ],
  criterios: {
    ser: [{ num: 1, texto: 'Respeta' }],
    saber: [{ num: 1, texto: 'Explica fracciones' }],
    hacer: [{ num: 1, texto: 'Resuelve problemas' }],
  },
}

describe('trabajos y presentaciones a mano', () => {
  const r = agregarTrabajo({}, 'c5', {
    titulo: 'Exposición: fracciones',
    fecha: '2026-10-08',
    dimension: 'hacer',
    medicion: 'puntaje',
    sobre: '20',
  })
  const pid = `trabajo:${r.id}`

  it('sin nombre o sin fecha no se guarda', () => {
    expect(
      agregarTrabajo({}, 'c5', { titulo: '  ', fecha: '2026-10-08', dimension: 'hacer' }),
    ).toBeNull()
  })

  it('es una casilla más de la clase de su fecha, con el criterio del PDC', () => {
    const clases = clasesDelPeriodo({
      plan,
      fechas,
      curso,
      area: 'Matemática',
      trabajos: r.trabajos.c5,
    })
    const t = clases[1].productos.find((p) => p.id === pid)
    expect(t).toMatchObject({ dimension: 'hacer', medicion: 'conteo', meta: 20, criterio: 0 })
    expect(clases[0].productos.some((p) => p.id === pid)).toBe(false)
  })

  it('16 sobre 20 llega al registro como 0,8 del Hacer (32 de 40)', () => {
    const clases = clasesDelPeriodo({
      plan,
      fechas,
      curso,
      area: 'Matemática',
      trabajos: r.trabajos.c5,
    })
    const notas = ponerNota(
      {},
      { cursoId: 'c5', fecha: '2026-10-08', clave: k(ana), productoId: pid, valor: '16' },
    )
    expect(casillasDelRegistro({ notasCurso: notas.c5, clave: k(ana), clases }).hacer[0]).toBe(32)
    expect(calificados(notas, 'c5', r.trabajos.c5[0])).toBe(1)
  })

  it('al quitarlo se van también sus notas, sin tocar las demás', () => {
    let notas = ponerNota(
      {},
      { cursoId: 'c5', fecha: '2026-10-08', clave: k(ana), productoId: pid, valor: '16' },
    )
    notas = ponerNota(notas, {
      cursoId: 'c5',
      fecha: '2026-10-08',
      clave: k(ana),
      productoId: 'otro',
      valor: 'S',
    })
    const q = quitarTrabajo({ trabajos: r.trabajos, notas }, 'c5', r.id)
    expect(q.trabajos.c5).toEqual([])
    expect(q.notas.c5['2026-10-08'][k(ana)]).toEqual({ otro: 'S' })
  })
})

describe('el Excel recibe lo de las clases, no sólo lo del papel', () => {
  it('junta la nota de clase con la del papel en la misma casilla', () => {
    const r = agregarTrabajo({}, 'c5', {
      titulo: 'Maqueta',
      fecha: '2026-10-01',
      dimension: 'hacer',
      medicion: 'puntaje',
      sobre: '10',
    })
    const clases = clasesDelPeriodo({
      plan,
      fechas,
      curso,
      area: 'Matemática',
      trabajos: r.trabajos.c5,
    })
    const notas = ponerNota(
      {},
      {
        cursoId: 'c5',
        fecha: '2026-10-01',
        clave: k(ana),
        productoId: `trabajo:${r.id}`,
        valor: '10',
      },
    )
    const x = casillasParaExcel({
      curso,
      manual: { [k(ana)]: { 'hacer:0': '20', participacion: '9' }, [k(luis)]: { 'saber:0': '30' } },
      clases,
      notasCurso: notas.c5,
      claveDe: claveEstudiante,
    })
    // Hacer: 40 (de la clase) y 20 (del papel) → 30.
    expect(x[k(ana)]).toMatchObject({ 'hacer:0': '30', participacion: '9' })
    // Sin notas de clase queda lo del papel tal cual.
    expect(x[k(luis)]).toEqual({ 'saber:0': '30' })
  })
})

describe('los pendientes del cuaderno', () => {
  const ahora = new Date(2026, 9, 9, 10, 0) // viernes 9 de octubre
  const base = {
    grupos: [curso],
    periodos: [{ id: 't3' }],
    fechasDe: () => ['2026-09-24', '2026-10-01', '2026-10-08', '2026-10-15'],
    clasesDe: () => [],
    claveDe: claveEstudiante,
    ahora,
  }

  it('dice qué lista falta pasar, con su fecha, y el PDC que falta para lo que viene', () => {
    const avisos = avisosDelCuaderno({
      ...base,
      marcas: { c5: { '2026-10-01': { x: 'A' } } },
      planDe: () => ({
        avance: [{ num: 2, tienePdc: false, fechas: ['2026-10-15'] }],
      }),
    })
    expect(avisos.map((a) => a.tipo)).toEqual(['pdc', 'lista'])
    expect(avisos[0]).toMatchObject({ num: 2, periodoId: 't3' })
    expect(avisos[1]).toMatchObject({ fecha: '2026-10-08' })
    // El 24/09 ya pasó hace más de 14 días: no se insiste con él.
    expect(avisos[1].texto).toBe('5° A: la lista del 08/10 está sin pasar.')
  })

  it('con todo al día no dice nada', () => {
    const marcas = {
      c5: Object.fromEntries(
        ['2026-09-24', '2026-10-01', '2026-10-08'].map((f) => [f, { x: 'A' }]),
      ),
    }
    expect(avisosDelCuaderno({ ...base, marcas, planDe: () => null })).toEqual([])
  })
})

describe('sin calendario', () => {
  it('no dice «todo al día»: avisa que faltan los días de clase', () => {
    const avisos = avisosDelCuaderno({
      grupos: [curso],
      periodos: [],
      fechasDe: () => [],
      claveDe: claveEstudiante,
    })
    expect(avisos).toEqual([expect.objectContaining({ tipo: 'calendario', cursoId: 'c5' })])
  })
})

describe('un curso sin ningún PDC en el trimestre', () => {
  it('avisa y ofrece crear el PDC 1', () => {
    const avisos = avisosDelCuaderno({
      grupos: [curso],
      periodos: [{ id: 't3', label: '3er trimestre' }],
      planDe: () => null,
      fechasDe: () => ['2026-10-15'],
      fechasDePeriodo: () => ['2026-10-15'],
      marcas: {},
      claveDe: claveEstudiante,
      ahora: new Date(2026, 9, 9),
    })
    expect(avisos[0]).toMatchObject({ tipo: 'pdc', num: 1, periodoId: 't3' })
    expect(avisos[0].texto).toMatch(/ningún PDC/)
  })
})

describe('el trimestre que viene todavía no se reclama', () => {
  it('con el PDC del trimestre en curso, no pide el del siguiente', () => {
    const avisos = avisosDelCuaderno({
      grupos: [curso],
      periodos: [{ id: 't2' }, { id: 't3' }],
      planDe: (g, p) =>
        p.id === 't2' ? { avance: [{ num: 3, tienePdc: true, fechas: ['2026-08-20'] }] } : null,
      fechasDe: () => ['2026-08-20', '2026-09-20'],
      fechasDePeriodo: (g, p) => (p.id === 't2' ? ['2026-08-20'] : ['2026-09-20']),
      marcas: { c5: { '2026-08-20': { x: 'A' } } },
      claveDe: claveEstudiante,
      ahora: new Date(2026, 7, 19),
    })
    expect(avisos.filter((a) => a.tipo === 'pdc')).toEqual([])
  })
})
