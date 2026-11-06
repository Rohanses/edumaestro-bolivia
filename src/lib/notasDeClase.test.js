import { describe, it, expect } from 'vitest'
import {
  completarClase,
  noVinieron,
  fraccion,
  marcadosEnClase,
  ponerNota,
  puntajePorDimension,
  textoDeMarca,
  casillasDelRegistro,
  huecosDelMes,
  pendientesPorClase,
} from './notasDeClase.js'

const hacer = { id: 'ef-voleo', dimension: 'hacer', medicion: 'conteo', meta: 10 }
const saber = { id: 'ef-reglas', dimension: 'saber', medicion: 'conteo', meta: 5 }
const ser = { id: 'ef-limpio', dimension: 'ser', medicion: 'cotejo' }
const clase = { fecha: '2026-09-03', productos: [hacer, saber, ser] }
const curso = { students: [{ name: 'UNO' }, { name: 'DOS' }, { name: 'TRES' }] }
const claveDe = (e) => `N:${e.name}`

describe('marcar la clase sin perder 80 minutos', () => {
  it('«todos cumplieron» no pisa lo que el maestro ya marcó', () => {
    let notas = ponerNota(
      {},
      { cursoId: 'c1', fecha: clase.fecha, clave: 'N:DOS', productoId: ser.id, valor: 'N' },
    )
    notas = completarClase(notas, {
      cursoId: 'c1',
      fecha: clase.fecha,
      curso,
      producto: ser,
      claveDe,
    })
    expect(notas.c1[clase.fecha]['N:UNO'][ser.id]).toBe('S')
    expect(notas.c1[clase.fecha]['N:DOS'][ser.id]).toBe('N')
    expect(marcadosEnClase(notas, 'c1', clase.fecha)).toBe(3)
  })

  it('en el conteo, «todos cumplieron» pone la meta', () => {
    const notas = completarClase(
      {},
      { cursoId: 'c1', fecha: clase.fecha, curso, producto: hacer, claveDe },
    )
    expect(notas.c1[clase.fecha]['N:UNO'][hacer.id]).toBe('10')
  })

  it('«todos cumplieron» no le pone nota al que faltó o tiene licencia ese día', () => {
    const asistencia = { 'N:UNO': 'A', 'N:DOS': 'F', 'N:TRES': 'L' }
    const notas = completarClase(
      {},
      { cursoId: 'c1', fecha: clase.fecha, curso, producto: hacer, claveDe, asistencia },
    )
    expect(notas.c1[clase.fecha]['N:UNO'][hacer.id]).toBe('10')
    expect(notas.c1[clase.fecha]['N:DOS']).toBeUndefined()
    expect(notas.c1[clase.fecha]['N:TRES']).toBeUndefined()
    // Con retraso sí estuvo en la clase.
    const conRetraso = completarClase(
      {},
      {
        cursoId: 'c1',
        fecha: clase.fecha,
        curso,
        producto: ser,
        claveDe,
        asistencia: { 'N:DOS': 'R' },
      },
    )
    expect(conRetraso.c1[clase.fecha]['N:DOS'][ser.id]).toBe('S')
    expect(noVinieron(curso, asistencia, claveDe).map((e) => e.name)).toEqual(['DOS', 'TRES'])
  })

  it('borrar una marca la quita, y al quedar vacío el estudiante sale del día', () => {
    let notas = ponerNota(
      {},
      { cursoId: 'c1', fecha: clase.fecha, clave: 'N:UNO', productoId: hacer.id, valor: '7' },
    )
    notas = ponerNota(notas, {
      cursoId: 'c1',
      fecha: clase.fecha,
      clave: 'N:UNO',
      productoId: hacer.id,
      valor: '',
    })
    expect(marcadosEnClase(notas, 'c1', clase.fecha)).toBe(0)
  })
})

describe('de la marca al puntaje', () => {
  it('el conteo vale lo que logró sobre la meta', () => {
    expect(fraccion(hacer, '7')).toBeCloseTo(0.7)
    expect(fraccion(hacer, '12')).toBe(1) // más que la meta no suma de más
    expect(fraccion(hacer, '')).toBeNull()
  })

  it('el cotejo y los tres niveles tienen su valor', () => {
    expect(fraccion(ser, 'S')).toBe(1)
    expect(fraccion(ser, 'P')).toBeCloseTo(0.6)
    expect(fraccion(ser, 'N')).toBe(0)
    expect(fraccion({ medicion: 'niveles' }, '2')).toBeCloseTo(0.7)
  })

  it('cada dimensión se promedia sobre su peso de la RM (Ser 10 · Saber 45 · Hacer 40)', () => {
    let notas = ponerNota(
      {},
      { cursoId: 'c1', fecha: clase.fecha, clave: 'N:UNO', productoId: hacer.id, valor: '8' },
    )
    notas = ponerNota(notas, {
      cursoId: 'c1',
      fecha: clase.fecha,
      clave: 'N:UNO',
      productoId: saber.id,
      valor: '5',
    })
    notas = ponerNota(notas, {
      cursoId: 'c1',
      fecha: clase.fecha,
      clave: 'N:UNO',
      productoId: ser.id,
      valor: 'P',
    })
    const p = puntajePorDimension({ notas, cursoId: 'c1', clave: 'N:UNO', clases: [clase] })
    expect(p.hacer).toBe(32) // 8/10 de 40
    expect(p.saber).toBe(45) // 5/5 de 45
    expect(p.ser).toBe(6) // 0,6 de 10
  })

  it('sin marcas no hay nota: en blanco no es cero', () => {
    const p = puntajePorDimension({ notas: {}, cursoId: 'c1', clave: 'N:UNO', clases: [clase] })
    expect(p).toEqual({ ser: null, saber: null, hacer: null })
  })

  it('lo marcado se lee en la hoja tal como se entiende', () => {
    expect(textoDeMarca(hacer, '7')).toBe('7/10')
    expect(textoDeMarca(ser, 'P')).toBe('En proceso')
    expect(textoDeMarca({ medicion: 'niveles' }, '3')).toBe('3')
    expect(textoDeMarca(hacer, '')).toBe('')
  })
})

describe('del registro detallado al registro oficial', () => {
  const clases = [
    {
      fecha: '2026-10-05',
      numero: 1,
      productos: [
        { id: 'g:hacer1', dimension: 'hacer', medicion: 'conteo', meta: 10, criterio: 0 },
        { id: 'g:saber', dimension: 'saber', medicion: 'niveles', criterio: 0, cuadernillo: true },
        { id: 'g:ser', dimension: 'ser', medicion: 'cotejo', criterio: 1 },
      ],
    },
    {
      fecha: '2026-10-12',
      numero: 2,
      productos: [
        { id: 'h:hacer1', dimension: 'hacer', medicion: 'conteo', meta: 10, criterio: 0 },
      ],
    },
  ]
  const notasCurso = {
    '2026-10-05': { e1: { 'g:hacer1': '10', 'g:saber': '2', 'g:ser': 'S' } },
    '2026-10-12': { e1: { 'h:hacer1': '5' } },
  }

  it('cada casilla es el promedio de su criterio, en puntos de la dimensión', () => {
    const c = casillasDelRegistro({ notasCurso, clave: 'e1', clases })
    // Hacer: (10/10 + 5/10) / 2 = 0,75 de 40 = 30
    expect(c.hacer).toEqual({ 0: 30 })
    // Saber: nivel 2 = 0,7 de 45 = 32
    expect(c.saber).toEqual({ 0: 32 })
    expect(c.ser).toEqual({ 1: 10 })
    expect(c.promedio).toEqual({ ser: 10, saber: 32, hacer: 30 })
  })

  it('sólo cuentan los meses confirmados: nada llega sin el visto bueno', () => {
    const c = casillasDelRegistro({
      notasCurso,
      clave: 'e1',
      clases,
      confirmado: (clase) => clase.numero === 2,
    })
    expect(c.hacer).toEqual({ 0: 20 })
    expect(c.saber).toEqual({})
    expect(c.promedio.saber).toBeNull()
  })

  it('los huecos del mes no le piden nada a quien faltó', () => {
    const curso = { students: [{ name: 'A' }, { name: 'B' }] }
    const marcasCurso = { '2026-10-05': { B: 'F' } }
    const notas = { '2026-10-05': { A: { 'g:hacer1': '7' } } }
    const [a, b] = huecosDelMes({
      clases: clases.slice(0, 1),
      curso,
      notasCurso: notas,
      marcasCurso,
      claveDe: (e) => e.name,
    })
    expect(a.paginas).toEqual([1]) // falta revisar su página del cuadernillo
    expect(a.notas.map((n) => n.producto)).toHaveLength(1) // el Ser
    expect(b).toMatchObject({ faltas: 1, notas: [], paginas: [] })
  })

  it('un día sin clases no deja notas pendientes en el cierre', () => {
    const curso = { students: [{ name: 'A' }] }
    const [a] = huecosDelMes({
      clases: [{ ...clases[0], sinClases: { motivo: 'reunion' } }],
      curso,
      notasCurso: {},
      marcasCurso: {},
      claveDe: (e) => e.name,
    })
    expect(a).toMatchObject({ faltas: 0, notas: [], paginas: [] })
  })

  it('lo que falta se agrupa por clase: un estudiante con dos notas vacías cuenta una vez', () => {
    const clases = [
      { fecha: '2026-10-05', numero: 1 },
      { fecha: '2026-10-07', numero: 2 },
      { fecha: '2026-10-12', numero: 3 },
    ]
    const huecos = [
      {
        clave: 'a',
        estudiante: { name: 'ANA' },
        notas: [
          { fecha: '2026-10-05', producto: 'Ser' },
          { fecha: '2026-10-05', producto: 'Hacer' },
        ],
        paginas: [2],
      },
      {
        clave: 'b',
        estudiante: { name: 'BETO' },
        notas: [{ fecha: '2026-10-05', producto: 'Ser' }],
        paginas: [],
      },
      { clave: 'c', estudiante: { name: 'CIRO' }, notas: [], paginas: [] },
    ]
    const p = pendientesPorClase({ clases, huecos })
    expect(p.map((x) => x.numero)).toEqual([1, 2]) // la clase 3 está completa: no aparece
    expect(p[0]).toMatchObject({ fecha: '2026-10-05', notas: ['ANA', 'BETO'], paginas: [] })
    expect(p[1]).toMatchObject({ notas: [], paginas: ['ANA'] })
  })
})
