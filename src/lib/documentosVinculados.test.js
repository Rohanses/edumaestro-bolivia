import { describe, expect, it } from 'vitest'
import {
  documentosConElPdc,
  documentosDesactualizados,
  huellaDe,
  olvidarDescarga,
  registrarDescarga,
  versionDe,
} from './documentosVinculados.js'

const p = (id, v) => ({ id, created_at: '2026-09-01T10:00:00Z', updated_at: v })

describe('documentos por actualizar', () => {
  // Pedido del usuario (02-10-2026): al cambiar o agregar un PDC, saber qué
  // documentos ya descargados quedaron viejos.
  const casilleros = { 'c|t3|1': p('a', '2026-09-01'), 'c|t3|2': p('b', '2026-09-10') }
  const pdcEn = (c) => casilleros[c] ?? null
  const numDe = (c) => `el PDC ${c.split('|')[2]}`
  const descargas = registrarDescarga(
    {},
    {
      clave: 'guia|x',
      etiqueta: 'Guía · octubre',
      fecha: '2026-10-01T12:00:00Z',
      huella: huellaDe([
        { clave: 'c|t3|1', pdc: casilleros['c|t3|1'] },
        { clave: 'c|t3|2', pdc: casilleros['c|t3|2'] },
        { clave: 'c|t3|3', pdc: null },
      ]),
    },
  )

  it('sin cambios, nada que avisar', () => {
    expect(documentosDesactualizados({ descargas, pdcEn, numDe })).toEqual([])
  })

  it('el PDC cambió, se reemplazó, se quitó o apareció: cada uno con su motivo', () => {
    const ahora = {
      'c|t3|1': p('a', '2026-10-05T09:00:00Z'),
      'c|t3|2': p('otro', '2026-09-20'),
      'c|t3|3': p('nuevo', '2026-10-02'),
    }
    const [d] = documentosDesactualizados({ descargas, pdcEn: (c) => ahora[c] ?? null, numDe })
    expect(d.etiqueta).toBe('Guía · octubre')
    expect(d.cambios.map((c) => c.motivo)).toEqual([
      'el PDC 1 cambió el 05/10',
      'el PDC 2 es otro PDC',
      'ahora hay el PDC 3',
    ])
    const sinNada = documentosDesactualizados({ descargas, pdcEn: () => null, numDe })
    expect(sinNada[0].cambios.map((c) => c.motivo)).toEqual([
      'el PDC 1 ya no está',
      'el PDC 2 ya no está',
    ])
  })

  it('sin fecha de modificación todavía, usa la de creación', () => {
    expect(versionDe({ created_at: 'x' })).toBe('x')
    expect(versionDe({ created_at: 'x', updated_at: 'y' })).toBe('y')
  })

  it('volver a descargar reemplaza la huella; «ya no lo necesito» lo olvida', () => {
    const otra = registrarDescarga(descargas, { clave: 'guia|x', etiqueta: 'Guía', huella: {} })
    expect(Object.keys(otra)).toEqual(['guia|x'])
    expect(otra['guia|x'].huella).toEqual({})
    expect(olvidarDescarga(otra, 'guia|x')).toEqual({})
  })
})

describe('qué documentos se hicieron con un PDC', () => {
  it('los busca en todas las unidades del cuaderno', () => {
    const estado = {
      descargas: {
        'guia|m1': { huella: { 'a|t1|1': { id: 'p1', v: 'x' } } },
        'logros|a|t1': { huella: { 'a|t1|1': { id: 'p9', v: 'x' }, 'a|t1|2': null } },
      },
      unidades: {
        otras: {
          u2: { estado: { descargas: { 'cierre|b|m': { huella: { 'b|t1|1': { id: 'p1' } } } } } },
        },
      },
    }
    expect(documentosConElPdc(estado, 'p1')).toHaveLength(2)
    expect(documentosConElPdc(estado, 'p2')).toEqual([])
    expect(documentosConElPdc(null, 'p1')).toEqual([])
  })
})
