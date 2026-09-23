import { describe, it, expect } from 'vitest'
import {
  completarClase,
  fraccion,
  marcadosEnClase,
  ponerNota,
  puntajePorDimension,
  textoDeMarca,
} from './notasDeClase.js'

const hacer = { id: 'ef-voleo', dimension: 'hacer', medicion: 'conteo', meta: 10 }
const saber = { id: 'ef-reglas', dimension: 'saber', medicion: 'conteo', meta: 5 }
const ser = { id: 'ef-limpio', dimension: 'ser', medicion: 'cotejo' }
const clase = { fecha: '2026-09-03', productos: [hacer, saber, ser] }
const curso = { students: [{ name: 'UNO' }, { name: 'DOS' }, { name: 'TRES' }] }
const claveDe = (e) => `N:${e.name}`

describe('marcar la clase sin perder 80 minutos', () => {
  it('«todos cumplieron» no pisa lo que el maestro ya marcó', () => {
    let notas = ponerNota({}, { cursoId: 'c1', fecha: clase.fecha, clave: 'N:DOS', productoId: ser.id, valor: 'N' })
    notas = completarClase(notas, { cursoId: 'c1', fecha: clase.fecha, curso, producto: ser, claveDe })
    expect(notas.c1[clase.fecha]['N:UNO'][ser.id]).toBe('S')
    expect(notas.c1[clase.fecha]['N:DOS'][ser.id]).toBe('N')
    expect(marcadosEnClase(notas, 'c1', clase.fecha)).toBe(3)
  })

  it('en el conteo, «todos cumplieron» pone la meta', () => {
    const notas = completarClase({}, { cursoId: 'c1', fecha: clase.fecha, curso, producto: hacer, claveDe })
    expect(notas.c1[clase.fecha]['N:UNO'][hacer.id]).toBe('10')
  })

  it('borrar una marca la quita, y al quedar vacío el estudiante sale del día', () => {
    let notas = ponerNota({}, { cursoId: 'c1', fecha: clase.fecha, clave: 'N:UNO', productoId: hacer.id, valor: '7' })
    notas = ponerNota(notas, { cursoId: 'c1', fecha: clase.fecha, clave: 'N:UNO', productoId: hacer.id, valor: '' })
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
    let notas = ponerNota({}, { cursoId: 'c1', fecha: clase.fecha, clave: 'N:UNO', productoId: hacer.id, valor: '8' })
    notas = ponerNota(notas, { cursoId: 'c1', fecha: clase.fecha, clave: 'N:UNO', productoId: saber.id, valor: '5' })
    notas = ponerNota(notas, { cursoId: 'c1', fecha: clase.fecha, clave: 'N:UNO', productoId: ser.id, valor: 'P' })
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
