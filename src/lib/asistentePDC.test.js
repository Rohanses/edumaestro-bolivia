import { describe, expect, it } from 'vitest'
import { abrirConPreguntas, pasosDelAsistente, trimestreDeHoy } from './asistentePDC.js'

describe('pasosDelAsistente', () => {
  it('pregunta lo mínimo a quien ya hizo PDC: nivel, área, curso y cuál PDC', () => {
    expect(pasosDelAsistente({ variosFormatos: true })).toEqual(['nivel', 'areas', 'grado', 'pdc'])
  })
  it('el formato y los datos del encabezado sólo la primera vez', () => {
    expect(
      pasosDelAsistente({
        conCuaderno: true,
        primeraVez: true,
        variosFormatos: true,
        faltanDatos: true,
      }),
    ).toEqual(['destino', 'nivel', 'areas', 'grado', 'pdc', 'formato', 'datos'])
  })
  it('no pregunta el formato si el nivel tiene uno solo', () => {
    expect(pasosDelAsistente({ primeraVez: true, variosFormatos: false })).not.toContain('formato')
  })
})

describe('abrirConPreguntas', () => {
  it('un borrador o la guía en vivo abren el formulario de siempre', () => {
    expect(
      abrirConPreguntas({ prefiereFormulario: false, hayBorrador: false, guiaActiva: false }),
    ).toBe(true)
    expect(
      abrirConPreguntas({ prefiereFormulario: false, hayBorrador: true, guiaActiva: false }),
    ).toBe(false)
    expect(
      abrirConPreguntas({ prefiereFormulario: false, hayBorrador: false, guiaActiva: true }),
    ).toBe(false)
    expect(
      abrirConPreguntas({ prefiereFormulario: true, hayBorrador: false, guiaActiva: false }),
    ).toBe(false)
  })
})

describe('trimestreDeHoy', () => {
  it('sigue el calendario oficial 2026', () => {
    expect(trimestreDeHoy(new Date(2026, 2, 10))).toBe(1)
    expect(trimestreDeHoy(new Date(2026, 6, 10))).toBe(2)
    expect(trimestreDeHoy(new Date(2026, 10, 22))).toBe(3)
  })
})
