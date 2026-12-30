import { describe, expect, it } from 'vitest'
import {
  conDestino,
  destinoAlGuardar,
  esDeEsteCuaderno,
  esParaOtro,
  esSuelto,
  lineaDelPDC,
  idsDelCuaderno,
  masNuevoQueElFijado,
  porFijar,
  tieneCuaderno,
} from './pdcsDelCuaderno.js'

describe('pdcsDelCuaderno', () => {
  it('marca y reconoce los PDC para otros sin perder el formato', () => {
    expect(conDestino(null, 'mios')).toEqual({ destino: 'cuaderno' })
    expect(conDestino(null, '')).toBeNull()
    expect(conDestino(null, 'otro')).toEqual({ destino: 'otro' })
    expect(conDestino({ id: 'globalizado' }, 'otro')).toEqual({ id: 'globalizado', destino: 'otro' })
    expect(conDestino({ id: 'x', destino: 'otro' }, 'mios', 'u2')).toEqual({ id: 'x', destino: 'cuaderno', unidad: 'u2' })
    expect(conDestino({ id: 'x', destino: 'cuaderno', unidad: 'u2' }, '')).toEqual({ id: 'x' })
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

  it('ofrece uno más nuevo sólo si es del cuaderno', () => {
    const fijado = { id: 'a', created_at: '2026-10-01' }
    const delCuaderno = { formato_salida: { destino: 'cuaderno' } }
    expect(masNuevoQueElFijado(fijado, { id: 'b', created_at: '2026-11-01', ...delCuaderno })?.id).toBe('b')
    expect(masNuevoQueElFijado(fijado, { id: 'b', created_at: '2026-09-01', ...delCuaderno })).toBeNull()
    // Uno suelto (sin marca) no se ofrece como reemplazo.
    expect(masNuevoQueElFijado(fijado, { id: 'b', created_at: '2026-11-01' })).toBeNull()
    expect(
      masNuevoQueElFijado(fijado, {
        id: 'b',
        created_at: '2026-11-01',
        formato_salida: { destino: 'otro' },
      }),
    ).toBeNull()
  })

  it('separa las dos líneas: el cuaderno y lo demás (dueño, 30-12-2026)', () => {
    const cuaderno = { id: 'c', formato_salida: { destino: 'cuaderno', unidad: 'u1' } }
    const prueba = { id: 'p', formato_salida: { destino: 'cuaderno', unidad: 'u2' } }
    const sinUnidad = { id: 's', formato_salida: { destino: 'cuaderno' } }
    const suelto = { id: 'x', formato_salida: null }
    const otro = { id: 'o', formato_salida: { destino: 'otro' } }
    expect(esDeEsteCuaderno(cuaderno, 'u1')).toBe(true)
    // El de la «U.E. de Prueba» no entra al cuaderno de verdad.
    expect(esDeEsteCuaderno(prueba, 'u1')).toBe(false)
    expect(esDeEsteCuaderno(sinUnidad, 'u1')).toBe(true)
    // Ni el suelto ni el hecho para otro entran solos.
    expect(esDeEsteCuaderno(suelto, 'u1')).toBe(false)
    expect(esDeEsteCuaderno(otro, 'u1')).toBe(false)
    expect(esSuelto(suelto)).toBe(true)
    expect(esSuelto(otro)).toBe(false)
    expect(lineaDelPDC(cuaderno)).toBe('cuaderno')
    expect(lineaDelPDC(otro)).toBe('otros')
    expect(lineaDelPDC(suelto)).toBe('otros')
    // Uno de antes que el cuaderno ya usa va en la línea del cuaderno.
    expect(lineaDelPDC(suelto, new Set(['x']))).toBe('cuaderno')
  })
})

// Dueño, 30-12-2026: «la única forma de añadir PDC al cuaderno que sea por
// medio del cuaderno». Lo de «Elaborar PDC» es libre y nunca entra solo.
describe('sólo el cuaderno crea PDC para el cuaderno', () => {
  it('lo que abrió el cuaderno se guarda suyo; todo lo demás, para otro', () => {
    expect(destinoAlGuardar('mios')).toBe('mios')
    expect(destinoAlGuardar('')).toBe('otro')
    expect(destinoAlGuardar(undefined)).toBe('otro')
    expect(destinoAlGuardar('otro')).toBe('otro')
  })
  it('un PDC libre no entra a ningún cuaderno ni queda suelto', () => {
    const libre = { id: 'x', formato_salida: conDestino(null, destinoAlGuardar(undefined), 'u1') }
    expect(esParaOtro(libre)).toBe(true)
    expect(esSuelto(libre)).toBe(false)
    expect(esDeEsteCuaderno(libre, 'u1')).toBe(false)
  })
})
