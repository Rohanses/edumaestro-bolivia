import { describe, expect, it } from 'vitest'
import {
  abrirConPreguntas,
  indicePregunta,
  moverPregunta,
  pasosDelAsistente,
  trimestreDeHoy,
} from './asistentePDC.js'

describe('pasosDelAsistente', () => {
  it('pregunta lo mínimo a quien ya hizo PDC: nivel, área, curso y cuál PDC', () => {
    expect(pasosDelAsistente({ variosFormatos: true })).toEqual(['nivel', 'areas', 'grado', 'pdc'])
  })
  it('el formato y los datos del encabezado sólo la primera vez', () => {
    expect(
      pasosDelAsistente({
        primeraVez: true,
        variosFormatos: true,
        faltanDatos: true,
      }),
    ).toEqual(['nivel', 'areas', 'grado', 'pdc', 'formato', 'datos'])
  })
  // Elaborar PDC ya no pregunta para quién es (dueño, 30-12-2026): sólo el
  // Cuaderno crea PDC para el Cuaderno.
  it('no pregunta «para quién es», aunque el maestro tenga cuaderno', () => {
    expect(pasosDelAsistente({ conCuaderno: true, primeraVez: true })).not.toContain('destino')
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

// Una pregunta que aparece delante mientras la maestra contesta (pasó el
// 24-11-2026 con «para quién es», que ya no existe): no debe saltar de pregunta
// sin tocar nada. `moverPregunta` sigue la pregunta por su nombre.
describe('moverPregunta', () => {
  const sin = ['nivel', 'areas', 'grado', 'pdc']
  const con = ['destino', ...sin]

  it('sigue en la misma pregunta aunque aparezca una antes', () => {
    const r = moverPregunta(sin, { nombre: 'nivel', i: 0 }, 1)
    expect(r).toEqual({ nombre: 'areas', i: 1 })
    // Llega el cuaderno: «areas» pasa del 1 al 2, pero sigue siendo «areas».
    expect(indicePregunta(con, r)).toBe(2)
    expect(moverPregunta(con, r, 3).nombre).toBe('grado')
  })

  it('sin pregunta elegida empieza por la primera', () => {
    expect(indicePregunta(con, null)).toBe(0)
    expect(moverPregunta(con, null, 1).nombre).toBe('nivel')
  })

  it('si su pregunta desaparece, no vuelve al principio', () => {
    // «datos» se va al llegar el perfil y «para quién es» aparece adelante.
    const enDatos = { nombre: 'datos', i: 4 }
    expect(indicePregunta(con, enDatos)).toBe(4)
    expect(con[indicePregunta(con, enDatos)]).toBe('pdc')
    expect(indicePregunta(sin, { nombre: 'datos', i: 9 })).toBe(3)
  })

  it('no se pasa de la última ni de la primera', () => {
    expect(moverPregunta(sin, { nombre: 'pdc', i: 3 }, 9).nombre).toBe('pdc')
    expect(moverPregunta(sin, { nombre: 'nivel', i: 0 }, -1).nombre).toBe('nivel')
  })

  it('tras contestar la que faltaba vuelve directo a la última', () => {
    expect(moverPregunta(con, { nombre: 'destino', i: 0 }, 1, true)).toEqual({ nombre: 'pdc', i: 4 })
  })
})
