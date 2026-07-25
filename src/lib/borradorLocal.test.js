import { describe, it, expect } from 'vitest'
import { leerBorradorLocal } from './borradorLocal.js'

// Almacén falso con la interfaz mínima de localStorage.
const almacenCon = (valor) => ({ getItem: () => valor })

const DIA = 24 * 60 * 60 * 1000

describe('leerBorradorLocal', () => {
  it('devuelve null si no hay nada guardado', () => {
    expect(leerBorradorLocal('k', { almacen: almacenCon(null) })).toBeNull()
  })

  it('devuelve null si el JSON está corrupto', () => {
    expect(leerBorradorLocal('k', { almacen: almacenCon('{rota') })).toBeNull()
  })

  it('devuelve null si no es un objeto o falta el timestamp', () => {
    expect(leerBorradorLocal('k', { almacen: almacenCon('"texto"') })).toBeNull()
    expect(leerBorradorLocal('k', { almacen: almacenCon('null') })).toBeNull()
    const sinTs = JSON.stringify({ datos: {}, pdc: {} })
    expect(leerBorradorLocal('k', { almacen: almacenCon(sinTs) })).toBeNull()
  })

  it('devuelve null si el borrador venció (7 días por defecto)', () => {
    const viejo = JSON.stringify({ datos: {}, pdc: {}, ts: Date.now() - 8 * DIA })
    expect(leerBorradorLocal('k', { almacen: almacenCon(viejo) })).toBeNull()
  })

  it('devuelve el borrador vigente con todos sus campos', () => {
    const guardado = { datos: { nivel: 'Primaria' }, pdc: { areas: [] }, pdcGuardadoId: 'abc', ts: Date.now() - DIA }
    const leido = leerBorradorLocal('k', { almacen: almacenCon(JSON.stringify(guardado)) })
    expect(leido).toEqual(guardado)
  })

  it('respeta un maxDias distinto', () => {
    const ayer = JSON.stringify({ ts: Date.now() - 2 * DIA })
    expect(leerBorradorLocal('k', { maxDias: 1, almacen: almacenCon(ayer) })).toBeNull()
    expect(leerBorradorLocal('k', { maxDias: 3, almacen: almacenCon(ayer) })).not.toBeNull()
  })

  it('no explota sin localStorage (entorno Node)', () => {
    expect(leerBorradorLocal('k')).toBeNull()
  })
})
