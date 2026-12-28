import { describe, it, expect } from 'vitest'
import { preguntaRetadora, proponerMomentos } from './proponerMomentos.js'
import { cargarEjemplo, sesionVacia } from './sesionPeru.js'

const vaciar = (s) => ({
  ...s,
  momentos: Object.fromEntries(
    Object.entries(s.momentos).map(([k, v]) => [k, { ...v, actividades: '' }]),
  ),
})

describe('proponer momentos de la sesión', () => {
  it('nunca pisa lo que el docente ya escribió', () => {
    const s = cargarEjemplo('feria-puno')
    const antes = s.momentos.desarrollo.actividades
    s.momentos.inicio.actividades = ''
    const { momentos, propuestos } = proponerMomentos(s)
    expect(propuestos).toEqual(['inicio'])
    expect(momentos.desarrollo.actividades).toBe(antes)
  })

  it('Matemática sigue las fases de resolución de problemas y usa la situación de Puno', () => {
    const s = vaciar(cargarEjemplo('feria-puno'))
    const { momentos } = proponerMomentos(s)
    expect(momentos.inicio.actividades).toMatch(/Kamisaki/)
    expect(momentos.inicio.actividades).toMatch(/Pregunta retadora: ¿Qué producto llevan más/)
    expect(momentos.desarrollo.actividades).toMatch(/Comprenden el problema/)
    expect(momentos.desarrollo.actividades).toMatch(/Formalizan/)
    // Los criterios del propósito aparecen como lo que el docente observa.
    expect(momentos.desarrollo.actividades).toMatch(
      /registra en la lista de cotejo: registra los datos/,
    )
    expect(momentos.cierre.actividades).toMatch(/Metacognición/)
    expect(momentos.cierre.actividades).toMatch(/Jikisiñkama/)
  })

  it('Comunicación usa la secuencia de su competencia', () => {
    const s = sesionVacia()
    s.datos.area = 'Comunicación'
    s.propositos[0].competencia = 'escribe'
    expect(proponerMomentos(s).momentos.desarrollo.actividades).toMatch(/^Planifican/)
    s.propositos[0].competencia = 'lee'
    expect(proponerMomentos(s).momentos.desarrollo.actividades).toMatch(/^Antes de la lectura/)
    s.propositos[0].competencia = 'oral'
    expect(proponerMomentos(s).momentos.desarrollo.actividades).toMatch(
      /^Preparan su participación/,
    )
  })

  it('sin situación ni lengua igual arma un borrador completo, sin huecos', () => {
    const { momentos, propuestos } = proponerMomentos(sesionVacia())
    expect(propuestos).toEqual(['inicio', 'desarrollo', 'cierre'])
    for (const m of Object.values(momentos)) {
      expect(m.actividades).not.toMatch(/undefined|null|«»|\(\)/)
      expect(m.actividades.split('\n').length).toBeGreaterThanOrEqual(2)
    }
    expect(momentos.inicio.actividades).not.toMatch(/Pregunta retadora/)
  })

  it('saca la pregunta retadora de la situación', () => {
    expect(
      preguntaRetadora('Hay basura. ¿Cómo convencemos a las familias? Haremos un afiche.'),
    ).toBe('¿Cómo convencemos a las familias?')
    expect(preguntaRetadora('Sin pregunta.')).toBe('')
  })
})
