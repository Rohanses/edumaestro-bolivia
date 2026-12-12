import { describe, expect, it } from 'vitest'
import {
  avisarAPapas,
  borrarAviso,
  burbujaEscondidaHoy,
  diaLocal,
  esconderBurbujaHoy,
  leerAvisos,
  nombres,
  ofertaVigente,
} from './talleresOferta.js'

const memoria = () => {
  const m = new Map()
  return {
    getItem: (k) => m.get(k) ?? null,
    setItem: (k, v) => m.set(k, v),
    removeItem: (k) => m.delete(k),
  }
}

describe('oferta y burbuja de los talleres de vacaciones', () => {
  it('la oferta vale hasta el 31 de diciembre, en la fecha del celular', () => {
    expect(ofertaVigente(new Date(2026, 11, 31, 23, 50))).toBe(true)
    expect(ofertaVigente(new Date(2027, 0, 1, 0, 5))).toBe(false)
    expect(diaLocal(new Date(2026, 11, 11, 21, 30))).toBe('2026-12-11')
  })
  it('la ✕ la esconde sólo por hoy', () => {
    const ls = memoria()
    const hoy = new Date(2026, 11, 12, 10)
    esconderBurbujaHoy('papas', hoy, ls)
    expect(burbujaEscondidaHoy('papas', hoy, ls)).toBe(true)
    expect(burbujaEscondidaHoy('nino', hoy, ls)).toBe(false)
    expect(burbujaEscondidaHoy('papas', new Date(2026, 11, 13, 8), ls)).toBe(false)
  })
  it('el aviso del niño vuelve a mostrar la burbuja a los papás y no se repite', () => {
    const ls = memoria()
    const hoy = new Date(2026, 11, 12, 10)
    esconderBurbujaHoy('papas', hoy, ls)
    avisarAPapas({ id: 'h1', apodo: 'Lucía' }, hoy, ls)
    avisarAPapas({ id: 'h1', apodo: 'Lucía' }, hoy, ls)
    expect(leerAvisos(ls)).toHaveLength(1)
    expect(burbujaEscondidaHoy('papas', hoy, ls)).toBe(false)
    borrarAviso('h1', ls)
    expect(leerAvisos(ls)).toEqual([])
  })
  it('nombres en castellano', () => {
    expect(nombres(['Lucía'])).toBe('Lucía')
    expect(nombres(['Lucía', 'Mateo', 'Ana'])).toBe('Lucía, Mateo y Ana')
  })
})
