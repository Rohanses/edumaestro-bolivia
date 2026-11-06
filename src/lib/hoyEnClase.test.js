import { describe, expect, it } from 'vitest'
import { clasesDeHoy, cuantoFalta, cursoDelMomento, estadoDelBloque, fechaLarga, horarioDe, proximaClase, separarPasadas } from './hoyEnClase.js'

// Jueves 1 de octubre de 2026, 08:30 hora local.
const ahora = new Date(2026, 9, 1, 8, 30)
const JUEVES = 4
const c5 = { id: 'c5', label: '5° A', shift: 'Mañana' }
const c6 = { id: 'c6', label: '6° B', shift: 'Mañana' }
const c4 = { id: 'c4', label: '4° C', shift: 'Mañana' }
const fechas = {
  c5: ['2026-09-24', '2026-10-01', '2026-10-08'],
  c6: ['2026-10-01'],
  c4: ['2026-10-05'],
}
const mes = (id, clases) => ({ id, etiqueta: 'PDC 1', clases })
const meses = {
  c5: [mes('t3-1', [{ fecha: '2026-10-01', numero: 2, tema: 'Fútbol: el cabeceo técnico' }])],
  c6: [],
  c4: [],
}
const args = {
  grupos: [c6, c5, c4],
  diasPorCurso: { c5: [JUEVES], c6: [JUEVES], c4: [1] },
  horasPorCurso: {
    c5: { [JUEVES]: { inicio: '08:00', fin: '09:20' } },
    c6: { [JUEVES]: { inicio: '10:00', fin: '11:20' } },
  },
  mesesDe: (c) => meses[c.id],
  fechasDe: (c) => fechas[c.id],
  ahora,
}

describe('hoy en clase', () => {
  it('lista los cursos de hoy en el orden del horario, con su estado', () => {
    const hoy = clasesDeHoy(args)
    expect(hoy.map((x) => [x.curso.label, x.estado])).toEqual([
      ['5° A', 'en-curso'],
      ['6° B', 'siguiente'],
    ])
    expect(horarioDe(hoy[0].bloque)).toBe('08:00–09:20')
  })

  it('trae la clase del PDC de hoy con su tema', () => {
    const [cinco, seis] = clasesDeHoy(args)
    expect(cinco.clase.tema).toBe('Fútbol: el cabeceo técnico')
    expect(seis.clase).toBeNull() // sin PDC conectado: igual se puede pasar lista
  })

  it('el curso del momento es el que está en clase', () => {
    expect(cursoDelMomento(clasesDeHoy(args)).curso.id).toBe('c5')
  })

  it('un feriado: el horario dice que sí, el calendario que no', () => {
    const feriado = clasesDeHoy({
      ...args,
      fechasDe: (c) => fechas[c.id].filter((f) => f !== '2026-10-01'),
    })
    expect(feriado.every((x) => x.sinClaseHoy)).toBe(true)
    expect(cursoDelMomento(feriado)).toBeNull()
  })

  it('sin clases hoy, dice cuál es la próxima', () => {
    const lunes = new Date(2026, 9, 2, 9, 0) // viernes 2
    expect(clasesDeHoy({ ...args, ahora: lunes })).toEqual([])
    expect(
      proximaClase({ grupos: args.grupos, fechasDe: args.fechasDe, ahora: lunes }),
    ).toMatchObject({
      curso: { id: 'c4' },
      fecha: '2026-10-05',
    })
  })

  /**
   * En Bolivia (UTC−4), a las 21:00 del jueves Greenwich ya es viernes: con
   * `toISOString()` la app mostraba las clases de mañana.
   */
  it('hoy es la fecha local, también de noche', () => {
    const noche = new Date(2026, 9, 1, 21, 30)
    expect(clasesDeHoy({ ...args, ahora: noche }).map((x) => x.curso.id)).toEqual(['c5', 'c6'])
    expect(fechaLarga(noche)).toBe('Jueves 1 de octubre')
  })
})

describe('ahora y después, con la hora que avanza', () => {
  const bloque = { inicio: '08:00', fin: '09:20' }
  it('el estado cambia con la hora, sin recalcular el día', () => {
    expect(estadoDelBloque(bloque, 7 * 60 + 30)).toBe('siguiente')
    expect(estadoDelBloque(bloque, 8 * 60 + 30)).toBe('en-curso')
    expect(estadoDelBloque(bloque, 9 * 60 + 30)).toBe('terminada')
    expect(estadoDelBloque({}, 600)).toBe('sin-hora')
  })
  it('cuánto falta se dice sólo cuando sirve', () => {
    expect(cuantoFalta(bloque, 8 * 60 + 65)).toBe('quedan 15 min')
    expect(cuantoFalta(bloque, 7 * 60 + 40)).toBe('empieza en 20 min')
    expect(cuantoFalta(bloque, 6 * 60)).toBe('') // más de una hora: ya está la hora escrita
    expect(cuantoFalta(bloque, 10 * 60)).toBe('')
    expect(cuantoFalta({ inicio: '08:00' }, 8 * 60 + 10)).toBe('')
  })
  it('una clase pasada se dobla sólo si su lista ya se pasó', () => {
    const items = [
      { curso: { id: 'a' }, bloque: { inicio: '08:00', fin: '08:40' } },
      { curso: { id: 'b' }, bloque: { inicio: '08:40', fin: '09:20' } },
      { curso: { id: 'c' }, bloque: { inicio: '10:00', fin: '10:40' } },
    ]
    const { visibles, pasadas } = separarPasadas(items, { minutos: 9 * 60 + 40, listaCompleta: (x) => x.curso.id === 'a' })
    expect(pasadas.map((x) => x.curso.id)).toEqual(['a'])
    expect(visibles.map((x) => [x.curso.id, x.estado])).toEqual([
      ['c', 'siguiente'],
      ['b', 'terminada'],
    ])
  })
})
