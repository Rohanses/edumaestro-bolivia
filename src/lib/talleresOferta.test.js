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
  primerTallerGratis,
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
  it('el primer taller de cada niño es gratis; desde el segundo, no', () => {
    const insc = [{ taller_id: 'a', hijo_id: 'lu' }]
    expect(primerTallerGratis('lu', 'a', insc)).toBe(true)
    expect(primerTallerGratis('lu', 'b', insc)).toBe(false)
    expect(primerTallerGratis('ma', 'b', insc)).toBe(true)
    expect(primerTallerGratis('ma', 'b', null)).toBe(true)
  })
  it('el día es el del celular, no el de UTC', () => {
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
    for (const t of TALLERES_CATALOGO.filter((x) => x.siguiente))
      expect(titulos.has(t.siguiente)).toBe(true)
  })
})

describe('primer taller: manejo de la plataforma (dueño, 17-12-2026)', () => {
  it('va primero y los demás dicen «Próximamente» mientras esté vigente', async () => {
    const { conPrimerTaller } = await import('./talleresOferta.js')
    const lista = [
      { id: 'a', titulo: 'Hidroponía en casa' },
      { id: 'b', titulo: 'Aprende a usar la plataforma' },
      { id: 'c', titulo: 'Oratoria para niños' },
    ]
    const r = conPrimerTaller(lista)
    expect(r.map((t) => t.id)).toEqual(['b', 'a', 'c'])
    expect(r.map((t) => t.proximamente)).toEqual([false, true, true])
  })
  it('sin el taller de la plataforma (ya terminó), los demás se abren', async () => {
    const { conPrimerTaller } = await import('./talleresOferta.js')
    const r = conPrimerTaller([{ id: 'a', titulo: 'Hidroponía en casa' }])
    expect(r[0].proximamente).toBe(false)
    expect(conPrimerTaller(null)).toEqual([])
  })
})
