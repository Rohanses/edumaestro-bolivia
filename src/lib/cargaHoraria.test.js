import { describe, it, expect } from 'vitest'
import { CARGA_INICIAL, cargaHorariaSemanal } from './cargaHoraria.js'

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
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Comunicación y Lenguajes', grado: '2°' })).toBe(11)
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Comunicación y Lenguajes', grado: '5°' })).toBe(9)
  })

  it('Primaria: Matemática 5 h en 1°-3° y 7 h en 4°-6°; otras áreas 2 h', () => {
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Matemática', grado: '3°' })).toBe(5)
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Matemática', grado: '6°' })).toBe(7)
    expect(cargaHorariaSemanal({ nivel: 'Primaria', area: 'Educación Musical', grado: '4°' })).toBe(2)
  })

  it('Secundaria: Física y Química solo desde 3°', () => {
    expect(cargaHorariaSemanal({ nivel: 'Secundaria', area: 'Física', grado: '2°' })).toBeNull()
    expect(cargaHorariaSemanal({ nivel: 'Secundaria', area: 'Física', grado: '4°' })).toBe(2)
  })

  it('devuelve null cuando el nivel no se reconoce', () => {
    expect(cargaHorariaSemanal({ nivel: 'Especial', grado: '1°' })).toBeNull()
  })
})
