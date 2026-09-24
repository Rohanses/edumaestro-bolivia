import { describe, it, expect } from 'vitest'
import { CARGA_INICIAL, cargaHorariaSemanal, periodosDeLaSemana } from './cargaHoraria.js'

describe('carga horaria de Inicial (RM 0001/2026, Art. 7.a)', () => {
  it('son 25 h/semana: 5 horas pedagógicas diarias', () => {
    expect(CARGA_INICIAL).toBe(25)
    expect(cargaHorariaSemanal({ nivel: 'Inicial', grado: '1°' })).toBe(25)
  })

  it('no distingue zona urbana ni rural', () => {
    // La norma fija las horas por día sin diferenciar el área. Si alguien vuelve
    // a introducir el 22 de zona urbana, este test lo detecta.
    const urbana = cargaHorariaSemanal({ nivel: 'Inicial', grado: '1°', zona: 'urbana' })
    const rural = cargaHorariaSemanal({ nivel: 'Inicial', grado: '1°', zona: 'rural' })
    expect(urbana).toBe(25)
    expect(rural).toBe(25)
  })
})

describe('carga horaria de Primaria y Secundaria (sin cambios)', () => {
  it('Primaria: Comunicación 11 h en 1°-3° y 9 h en 4°-6°', () => {
    expect(
      cargaHorariaSemanal({ nivel: 'Primaria', area: 'Comunicación y Lenguajes', grado: '2°' }),
    ).toBe(11)
    expect(
      cargaHorariaSemanal({ nivel: 'Primaria', area: 'Comunicación y Lenguajes', grado: '5°' }),
    ).toBe(9)
  })

  it('Primaria: Matemática 5 h en 1°-3° y 7 h en 4°-6°; otras áreas 2 h', () => {
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Matemática', grado: '3°' })).toBe(5)
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Matemática', grado: '6°' })).toBe(7)
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Educación Musical', grado: '4°' })).toBe(
      2,
    )
  })

  it('Secundaria: Física y Química solo desde 3°', () => {
    expect(cargaHorariaSemanal({ nivel: 'Secundaria', area: 'Física', grado: '2°' })).toBeNull()
    expect(cargaHorariaSemanal({ nivel: 'Secundaria', area: 'Física', grado: '4°' })).toBe(2)
  })

  it('devuelve null cuando el nivel no se reconoce', () => {
    expect(cargaHorariaSemanal({ nivel: 'Especial', grado: '1°' })).toBeNull()
  })
})

describe('los períodos de cada semana salen de la carga oficial', () => {
  /**
   * POR QUÉ ESTA REGLA. La columna «Períodos» del PDC significa, literalmente,
   * cuántos períodos ocupa esa semana, y el documento se entrega firmado. Las
   * secuencias del catálogo traen ese número puesto por lote —4 en casi toda
   * Primaria, 6 en casi toda Secundaria— sin mirar el área: de las 4.127 del
   * catálogo, sólo 272 coincidían con la norma (medido el 23-09-2026).
   */
  it('Ed. Física de Primaria son 2, aunque la secuencia diga 3 o 4', () => {
    const contexto = { nivel: 'Primaria', area: 'Educación Física y Deportes', grado: '5°' }
    expect(periodosDeLaSemana({ ...contexto, secuencia: { duracion_periodos: 3 } })).toBe(2)
    expect(periodosDeLaSemana({ ...contexto, secuencia: { duracion_periodos: 4 } })).toBe(2)
  })

  it('Comunicación y Lenguajes de Primaria son 11 en 1°-3°: ahí la secuencia se queda CORTA', () => {
    expect(
      periodosDeLaSemana({
        nivel: 'Primaria',
        area: 'Comunicación y Lenguajes',
        grado: '2°',
        secuencia: { duracion_periodos: 4 },
      }),
    ).toBe(11)
  })

  it('Matemática de 4°-6° de Primaria son 7', () => {
    expect(
      periodosDeLaSemana({
        nivel: 'Primaria',
        area: 'Matemática',
        grado: '5°',
        secuencia: { duracion_periodos: 4 },
      }),
    ).toBe(7)
  })

  it('las cifras de Primaria suman 30: las 6 horas diarias de la RM 0001/2026 Art. 7.b', () => {
    const areas = [
      'Comunicación y Lenguajes',
      'Matemática',
      'Ciencias Sociales',
      'Artes Plásticas y Visuales',
      'Educación Física y Deportes',
      'Educación Musical',
      'Técnica Tecnológica',
      'Ciencias Naturales',
      'Valores, Espiritualidad y Religiones',
    ]
    for (const grado of ['1°', '2°', '3°', '4°', '5°', '6°']) {
      const total = areas.reduce(
        (suma, area) => suma + periodosDeLaSemana({ nivel: 'Primaria', area, grado }),
        0,
      )
      expect(total, grado).toBe(30)
    }
  })

  it('Matemática de Secundaria son 5, no los 6 que dice todo el catálogo', () => {
    expect(
      periodosDeLaSemana({
        nivel: 'Secundaria',
        area: 'Matemática',
        grado: '3°',
        secuencia: { duracion_periodos: 6 },
      }),
    ).toBe(5)
  })

  it('Ed. Física de Secundaria son 2, no 6', () => {
    expect(
      periodosDeLaSemana({
        nivel: 'Secundaria',
        area: 'Educación Física y Deportes',
        grado: '5°',
        secuencia: { duracion_periodos: 6 },
      }),
    ).toBe(2)
  })

  it('sin carga conocida se respeta lo que traiga la secuencia', () => {
    expect(
      periodosDeLaSemana({
        nivel: 'Secundaria',
        area: 'Física',
        grado: '1°', // no se imparte hasta 3°: la norma no dice nada
        secuencia: { duracion_periodos: 6 },
      }),
    ).toBe(6)
  })

  it('fuera de Primaria y Secundaria manda la secuencia', () => {
    expect(
      periodosDeLaSemana({
        nivel: 'BTH',
        area: 'Contaduría',
        grado: '5°',
        secuencia: { duracion_periodos: 6 },
      }),
    ).toBe(6)
  })

  it('sin nada de nada, 4: un número con el que el maestro puede seguir', () => {
    expect(periodosDeLaSemana({})).toBe(4)
  })
})
