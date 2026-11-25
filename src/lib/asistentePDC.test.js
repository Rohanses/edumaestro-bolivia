import { describe, expect, it } from 'vitest'
import {
  abrirConPreguntas,
  moverPregunta,
  pasosDelAsistente,
  preguntaQueFalta,
  trimestreDeHoy,
} from './asistentePDC.js'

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

// El cuaderno de la cuenta llega tarde y agrega «para quién es» al principio
// (24-11-2026): la maestra no debe saltar de pregunta sin tocar nada.
describe('moverPregunta', () => {
  const sin = ['nivel', 'areas', 'grado', 'pdc']
  const con = ['destino', ...sin]

  it('sigue en la misma pregunta aunque aparezca una antes', () => {
    const r = moverPregunta(sin, 'nivel', 1)
    expect(r.nombre).toBe('areas')
    // Llega el cuaderno: «areas» pasa del 1 al 2, pero sigue siendo «areas».
    expect(con.indexOf(r.nombre)).toBe(2)
    expect(moverPregunta(con, 'areas', 3).nombre).toBe('grado')
  })

  it('sin pregunta elegida empieza por la primera', () => {
    expect(moverPregunta(con, null, 0).nombre).toBe('destino')
  })

  it('no se pasa de la última ni de la primera', () => {
    expect(moverPregunta(sin, 'pdc', 9).nombre).toBe('pdc')
    expect(moverPregunta(sin, 'nivel', -1).nombre).toBe('nivel')
  })

  it('tras contestar la que faltaba vuelve directo a la última', () => {
    const r = moverPregunta(con, 'destino', 1, true)
    expect(r).toEqual({ nombre: 'pdc', volverAlFinal: false })
  })
})

describe('preguntaQueFalta', () => {
  it('pide «para quién es» si apareció y no se contestó', () => {
    expect(preguntaQueFalta(['destino', 'nivel'], {})).toBe('destino')
    expect(preguntaQueFalta(['destino', 'nivel'], { destino: 'mios' })).toBeNull()
    expect(preguntaQueFalta(['nivel'], {})).toBeNull()
  })
})
