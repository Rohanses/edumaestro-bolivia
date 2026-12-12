import { describe, expect, it } from 'vitest'
import { TALLERES_CATALOGO } from './talleresCatalogo.js'
import {
  IDEAS_TALLER,
  ideasParaVotar,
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

describe('ideas para votar', () => {
  it('saca las que ya son taller y ordena por votos', () => {
    const r = ideasParaVotar([{ titulo: 'Pequeño Reportero' }], { ajedrez: 5, huerto: 2 })
    expect(r.some((i) => i.idea === 'reportero')).toBe(false)
    expect(r[0].idea).toBe('ajedrez')
    expect(r[1].idea).toBe('huerto')
  })
  it('el taller que recomienda cada ruta está entre las ideas', () => {
    const titulos = new Set(IDEAS_TALLER.map((i) => i.titulo))
    for (const t of TALLERES_CATALOGO) expect(titulos.has(t.siguiente)).toBe(true)
  })
})
