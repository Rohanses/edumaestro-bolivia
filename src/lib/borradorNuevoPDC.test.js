// @vitest-environment happy-dom
import { describe, it, expect } from 'vitest'
import {
  borradorNuevoPDC,
  gradoDelEditor,
  nivelDelEditor,
  restaurarBorradorDeCuenta,
  siguienteEnElCuaderno,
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

// Dueño, 30-12-2026: secuencial para el cuaderno, sólo desde el cuaderno y
// con la misma calidad que el «siguiente PDC» de siempre.
describe('el que falta en el cuaderno sale como siguiente del anterior', () => {
  const base = () =>
    borradorNuevoPDC({
      nivel: 'Secundaria Comunitaria Productiva',
      grado: '1',
      paralelo: 'A, B',
      area: 'Matemática',
      trimestre: 'trimestre-1',
      numPdc: 2,
      config: { institucion: 'U.E. de Prueba', maestro: 'Ana' },
    })
  const anterior = {
    nivel: 'Secundaria',
    grado: '1° A',
    trimestre: 1,
    num_pdc: 1,
    periodos_semana: 6,
    unidad_educativa: 'Otra',
    pdc_areas: [{ area: 'Matemática' }, { area: 'Física' }],
    adaptaciones: { general: 'Letra grande', significativas: [] },
    formato_salida: { id: 'globalizado', orientacion: 'horizontal', destino: 'cuaderno' },
  }

  it('trae del anterior sus áreas, adaptaciones, formato y hoja, y es del cuaderno', () => {
    const b = siguienteEnElCuaderno(base(), anterior)
    expect(b.datos.destino).toBe('mios')
    expect(b.datos.areas_iniciales).toEqual(['Matemática', 'Física'])
    expect(b.datos.periodos_semana).toBe(6)
    expect(b.pdc.adaptaciones.general).toBe('Letra grande')
    expect(b.formato).toBe('globalizado')
    expect(b.orientacion).toBe('horizontal')
    expect(b.siguienteDe).toEqual({ num_pdc: 1, trimestre: 1 })
    expect(b.numFijo).toBe(true)
    // Curso, N° y encabezado, los del cuaderno.
    expect(b.datos).toMatchObject({
      grado: '1°',
      paralelo: 'A, B',
      num_pdc: 2,
      trimestre: 1,
      unidad_educativa: 'U.E. de Prueba',
    })
  })

  it('el PDC 1 del trimestre sigue al PDC 3 del anterior', () => {
    const b1 = borradorNuevoPDC({
      nivel: 'Secundaria',
      grado: '1',
      area: 'Matemática',
      trimestre: 2,
      numPdc: 1,
    })
    const b = siguienteEnElCuaderno(b1, { ...anterior, trimestre: 1, num_pdc: 3 })
    expect(b.siguienteDe).toEqual({ num_pdc: 3, trimestre: 1 })
    expect(b.datos.destino).toBe('mios')
  })

  it('sin anterior, o si no encaja, queda el borrador del cuaderno', () => {
    expect(siguienteEnElCuaderno(base(), null).siguienteDe).toBeUndefined()
    const otroNumero = siguienteEnElCuaderno(base(), { ...anterior, num_pdc: 2 })
    expect(otroNumero.siguienteDe).toBeUndefined()
    expect(otroNumero.datos.areas_iniciales).toEqual(['Matemática'])
  })
})
