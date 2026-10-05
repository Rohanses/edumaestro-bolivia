// @vitest-environment happy-dom
import { describe, it, expect } from 'vitest'
import {
  borradorNuevoPDC,
  gradoDelEditor,
  nivelDelEditor,
  restaurarBorradorDeCuenta,
} from './borradorNuevoPDC.js'

describe('el PDC que falta se abre ya configurado', () => {
  it('traduce el nivel y el grado del SIE a lo que usa el editor', () => {
    expect(nivelDelEditor('Primaria Comunitaria Vocacional')).toBe('Primaria')
    expect(nivelDelEditor('Secundaria Comunitaria Productiva')).toBe('Secundaria')
    expect(nivelDelEditor('Educación Inicial en Familia Comunitaria')).toBe('Inicial')
    expect(nivelDelEditor('Técnico Medio')).toBe('')
    expect(gradoDelEditor('4')).toBe('4°')
    expect(gradoDelEditor('4° C')).toBe('4°')
    expect(gradoDelEditor('PENDIENTE')).toBe('')
  })

  it('lleva el área, el trimestre, el N° y los datos de la unidad educativa', () => {
    const b = borradorNuevoPDC({
      nivel: 'Primaria Comunitaria Vocacional',
      grado: '4',
      paralelo: 'C',
      area: 'Educación Física y Deportes',
      trimestre: 'trimestre-3',
      numPdc: 2,
      config: { institucion: 'JUAN HERSCHEL A', distrito: 'La Paz 2', maestro: 'Docente' },
    })
    expect(b.datos).toMatchObject({
      nivel: 'Primaria',
      grado: '4°',
      paralelo: 'C',
      areas_iniciales: ['Educación Física y Deportes'],
      num_pdc: 2,
      unidad_educativa: 'JUAN HERSCHEL A',
    })
    // El trimestre puede llegar como el id del periodo del cuaderno.
    expect(b.datos.trimestre).toBe(3)
    expect(b.pdc.areas[0].semanas).toHaveLength(4)
    expect(b.pdc.areas[0].semanas.every((s) => !s.contenido && !s.secuencia)).toBe(true)
  })

  it('sin nivel, grado o área no se ofrece: el editor abriría en blanco', () => {
    expect(borradorNuevoPDC({ nivel: 'Primaria', grado: '4', area: '' })).toBeNull()
    expect(borradorNuevoPDC({ nivel: '', grado: '4', area: 'Matemática' })).toBeNull()
    expect(
      borradorNuevoPDC({ nivel: 'Primaria', grado: 'PENDIENTE', area: 'Matemática' }),
    ).toBeNull()
  })
})

describe('seguir un PDC sin terminar de la cuenta', () => {
  it('el multigrado vuelve a su editor, con su borrador', () => {
    const ruta = restaurarBorradorDeCuenta({
      id: 'b1',
      payload: { tipo: 'multigrado', datos: { anios: ['1°', '2°'] }, pdc: { nucleo: 'x' } },
    })
    expect(ruta).toBe('/nuevo-pdc-multigrado')
    const guardado = JSON.parse(localStorage.getItem('edumaestro:borrador-pdc-multigrado'))
    expect(guardado.borradorId).toBe('b1')
    expect(guardado.datos.anios).toEqual(['1°', '2°'])
  })

  it('el regular sigue yendo a «Nuevo PDC»', () => {
    expect(restaurarBorradorDeCuenta({ id: 'b2', payload: { datos: {}, pdc: {} } })).toBe(
      '/nuevo-pdc',
    )
  })
})
