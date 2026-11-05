import { describe, expect, it } from 'vitest'
import {
  conDestino,
  esParaOtro,
  idsDelCuaderno,
  masNuevoQueElFijado,
  porFijar,
  tieneCuaderno,
} from './pdcsDelCuaderno.js'

describe('pdcsDelCuaderno', () => {
  it('marca y reconoce los PDC para otros sin perder el formato', () => {
    expect(conDestino(null, 'mios')).toBeNull()
    expect(conDestino(null, 'otro')).toEqual({ destino: 'otro' })
    expect(conDestino({ id: 'globalizado' }, 'otro')).toEqual({ id: 'globalizado', destino: 'otro' })
    expect(conDestino({ id: 'x', destino: 'otro' }, 'mios')).toEqual({ id: 'x' })
    expect(esParaOtro({ formato_salida: { destino: 'otro' } })).toBe(true)
    expect(esParaOtro({ formato_salida: null })).toBe(false)
  })

  it('junta los PDC elegidos de todas las unidades', () => {
    const estado = {
      data: { groups: [{ id: 'g' }] },
      eleccionesPDC: { 'g|t1|1': 'a', 'g|t1|2': '' },
      unidades: { otras: { u2: { estado: { eleccionesPDC: { 'h|t1|1': 'b' } } } } },
    }
    expect([...idsDelCuaderno(estado)].sort()).toEqual(['a', 'b'])
    expect(tieneCuaderno(estado)).toBe(true)
    expect(tieneCuaderno(null)).toBe(false)
  })

  it('fija sólo lo tomado solo, lleno y todavía no guardado', () => {
    const planes = {
      g: { t1: { elegidos: { 1: { id: 'a' }, 2: { id: 'vacio' }, 3: { id: 'c' } } } },
    }
    const nuevos = porFijar(planes, { 'g|t1|3': 'otro' }, (p) => p.id === 'vacio')
    expect(nuevos).toEqual({ 'g|t1|1': 'a' })
    expect(porFijar(planes, { ...nuevos, 'g|t1|3': 'x' }, (p) => p.id === 'vacio')).toEqual({})
  })

  it('ofrece uno más nuevo sólo si es propio', () => {
    const fijado = { id: 'a', created_at: '2026-10-01' }
    expect(masNuevoQueElFijado(fijado, { id: 'b', created_at: '2026-11-01' })?.id).toBe('b')
    expect(masNuevoQueElFijado(fijado, { id: 'b', created_at: '2026-09-01' })).toBeNull()
    expect(
      masNuevoQueElFijado(fijado, {
        id: 'b',
        created_at: '2026-11-01',
        formato_salida: { destino: 'otro' },
      }),
    ).toBeNull()
  })
})
