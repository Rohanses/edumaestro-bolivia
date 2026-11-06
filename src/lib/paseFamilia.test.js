import { describe, it, expect } from 'vitest'
import { readFileSync } from 'node:fs'
import {
  DIAS_PRUEBA,
  PLANES_PASE,
  estadoPaseHijo,
  gratisPorMateria,
  juegoConCandado,
} from './paseFamilia.js'

const AHORA = Date.parse('2026-11-10T12:00:00Z')
const SQL = readFileSync(
  new URL('../../supabase/migrations/2026-10-31-pase-familia.sql', import.meta.url),
  'utf8',
)
const SQL_CREDITOS = readFileSync(
  new URL('../../supabase/migrations/2026-11-06-pase-familia-creditos.sql', import.meta.url),
  'utf8',
)

describe('Pase familia: por tiempo y por hijo (dueño, 31-10-2026)', () => {
  it('5 créditos la semana, 10 el mes y 3 días de prueba (dueño, 06-11-2026)', () => {
    expect(PLANES_PASE.semana).toMatchObject({ creditos: 5, dias: 7 })
    expect(PLANES_PASE.mes).toMatchObject({ creditos: 10, dias: 30 })
    expect(DIAS_PRUEBA).toBe(3)
  })

  it('la base da los mismos días y montos que la app', () => {
    expect(SQL).toMatch(/WHEN 'semana' THEN 7/)
    expect(SQL).toMatch(/WHEN 'mes' THEN 30/)
  })

  it('la base cobra los mismos créditos que muestra la app', () => {
    expect(SQL_CREDITOS).toMatch(/WHEN 'semana' THEN 5 WHEN 'mes' THEN 10/)
    expect(SQL_CREDITOS).toMatch(/'consumo_pase'/)
  })

  it('el regalo de las familias (4 + 1) alcanza justo para una semana', () => {
    expect(SQL_CREDITOS).toMatch(/_asentar_credito\(v_uid, 1, 'apertura'/)
    expect(4 + 1).toBe(PLANES_PASE.semana.creditos)
  })

  it('cada hijo tiene su prueba de 3 días desde que lo registran', () => {
    const hijo = { creado: '2026-11-09T12:00:00Z', pase_hasta: null }
    expect(estadoPaseHijo(hijo, AHORA)).toMatchObject({ estado: 'prueba', dias: 2 })
    const viejo = { creado: '2026-11-06T12:00:00Z', pase_hasta: null }
    expect(estadoPaseHijo(viejo, AHORA).estado).toBe('cerrado')
  })

  it('los hijos de antes del estreno empiezan a contar el 1 de noviembre', () => {
    const hijo = { creado: '2026-10-18T12:00:00Z', pase_hasta: null }
    expect(estadoPaseHijo(hijo, Date.parse('2026-11-02T12:00:00Z')).estado).toBe('prueba')
    expect(estadoPaseHijo(hijo, Date.parse('2026-11-05T12:00:00Z')).estado).toBe('cerrado')
  })

  it('con pase vigente cuenta los días que le quedan; al vencer, candado', () => {
    const hijo = { creado: '2026-10-01T00:00:00Z', pase_hasta: '2026-11-15T12:00:00Z' }
    expect(estadoPaseHijo(hijo, AHORA)).toMatchObject({ estado: 'pase', dias: 5 })
    expect(estadoPaseHijo(hijo, Date.parse('2026-11-16T00:00:00Z')).estado).toBe('cerrado')
  })

  it('sin la columna en la base (antes de la migración), todo abierto', () => {
    expect(estadoPaseHijo({ creado: '2026-01-01T00:00:00Z' }, AHORA).estado).toBe('abierto')
    expect(estadoPaseHijo(null).estado).toBe('abierto')
  })

  it('gratis siempre: el primer juego de cada materia y todo lo de casa', () => {
    const lista = [
      { id: 'cyl-1-eo-f0', area: 'cyl', modo: 'casa' },
      { id: 'cyl-1-co-f0', area: 'cyl', modo: 'juego' },
      { id: 'cyl-1-cl-f0', area: 'cyl', modo: 'juego' },
      { id: 'mat-1-n-f0', area: 'mat', modo: 'juego' },
      { id: 'mat-1-n-f1', area: 'mat', modo: 'juego' },
    ]
    const gratis = gratisPorMateria(lista)
    expect([...gratis]).toEqual(['cyl-1-co-f0', 'mat-1-n-f0'])
    const candado = lista.filter((a) => juegoConCandado('cerrado', a, gratis)).map((a) => a.id)
    expect(candado).toEqual(['cyl-1-cl-f0', 'mat-1-n-f1'])
    expect(lista.some((a) => juegoConCandado('prueba', a, gratis))).toBe(false)
  })
})

describe('estadoPaseHijo · administrador', () => {
  it('el admin nunca ve el candado, aunque la prueba haya vencido', () => {
    const hijo = { creado: '2026-11-01T12:00:00Z', pase_hasta: null }
    const ahora = Date.parse('2026-12-01T12:00:00Z')
    expect(estadoPaseHijo(hijo, ahora).estado).toBe('cerrado')
    expect(estadoPaseHijo(hijo, ahora, { admin: true }).estado).toBe('abierto')
  })
})
