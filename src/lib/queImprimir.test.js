import { describe, expect, it } from 'vitest'
import {
  PARTES,
  algoDelCuaderno,
  algoElegido,
  aplicarAtajo,
  elegido,
  hojasElegidas,
  opcionesDelPdf,
  partesDisponibles,
} from './queImprimir.js'

describe('qué se imprime del cuaderno', () => {
  it('sin tocar nada, sale lo de siempre: registro, PDC, guías y evaluaciones; el cuadernillo no', () => {
    expect(elegido({}, 'conRegistro')).toBe(true)
    expect(elegido({}, 'anexoPdc')).toBe(true)
    expect(elegido({}, 'anexoCuadernillo')).toBe(false)
    expect(elegido({}, 'conFiliacion')).toBe(false)
  })

  it('respeta lo que el maestro ya tenía guardado', () => {
    expect(elegido({ conHorario: false }, 'conHorario')).toBe(false)
    // El viejo interruptor único de los anexos apaga todo lo de los PDC.
    expect(elegido({ conAnexos: false }, 'anexoGuias')).toBe(false)
    expect(elegido({ conAnexos: false, anexoGuias: true }, 'anexoGuias')).toBe(true)
  })

  it('«Solo el registro» deja el registro y apaga los PDC', () => {
    const c = aplicarAtajo('registro')
    expect(c.conRegistro).toBe(true)
    expect(c.anexoPdc).toBe(false)
    expect(c.conClases).toBe(false)
  })

  it('«Solo PDC y guías» no lleva nada del cuaderno', () => {
    const c = aplicarAtajo('pdc')
    expect(algoDelCuaderno(c)).toBe(false)
    expect(c.anexoPdc && c.anexoGuias).toBe(true)
  })

  it('sin PDC conectados no se ofrece lo que sale de ellos', () => {
    const sin = partesDisponibles({ conPdc: false })
    expect(sin.some((p) => p.clave === 'anexoPdc')).toBe(false)
    expect(sin.some((p) => p.clave === 'conRegistro')).toBe(true)
  })

  it('se puede quitar todo, y entonces no hay nada que descargar', () => {
    const nada = Object.fromEntries(PARTES.map((p) => [p.clave, false]))
    expect(algoElegido(nada)).toBe(false)
    expect(opcionesDelPdf(nada).registro).toBe(false)
  })

  it('lo que no se ofrece no sale: sin PDC, ni avance ni hojas de clase', () => {
    const o = opcionesDelPdf({}, partesDisponibles({ conPdc: false }))
    expect(o.avance).toBe(false)
    expect(o.clases).toBe(false)
    expect(o.registro).toBe(true)
  })
})

describe('cuántas hojas sale lo marcado', () => {
  const conteo = { conPortada: 1, conRegistro: 6, conClases: 40, anexoPdc: 9, anexoCuadernillo: 50 }
  it('suma sólo lo marcado (el cuadernillo no va por defecto)', () => {
    expect(hojasElegidas({}, PARTES, conteo)).toEqual({ paginas: 56, dobleCara: 28 })
    expect(hojasElegidas({ anexoCuadernillo: true }, PARTES, conteo).paginas).toBe(106)
  })
  it('sin PDC no suma lo que sale de ellos aunque esté contado', () => {
    expect(hojasElegidas({}, partesDisponibles({ conPdc: false }), conteo)).toEqual({ paginas: 7, dobleCara: 4 })
  })
})
