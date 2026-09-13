import { describe, it, expect } from 'vitest'
import { admiteSiguiente, borradorSiguiente, numeroSiguiente } from './siguientePDC.js'

const guardado = {
  nivel: 'Secundaria',
  area: 'Matemática',
  grado: '2° B',
  trimestre: 2,
  num_pdc: 1,
  periodos_semana: 4,
  fecha_inicio: '2026-05-04',
  fecha_fin: '2026-05-29',
  distrito: 'Ayata',
  unidad_educativa: 'Sayhuani',
  director: 'Lic. Quispe',
  maestro: 'Docente de prueba',
  pdc_areas: [
    {
      area: 'Matemática',
      objetivoAprendizaje: 'Resolvemos…',
      semanas: [{ contenido: 'Fracciones' }],
    },
    { area: 'Física', objetivoAprendizaje: 'Medimos…', semanas: [{ contenido: 'Vectores' }] },
  ],
  adaptaciones: {
    general: 'Ritmo con margen',
    significativas: [{ tipo: 'TDAH', contenido: 'Fracciones' }],
  },
  formato_salida: { id: 'perfiles', orientacion: 'horizontal' },
}

describe('el número que sigue', () => {
  it('dentro del trimestre sube el N° de PDC', () => {
    expect(numeroSiguiente({ trimestre: 2, num_pdc: 1 })).toEqual({ trimestre: 2, num_pdc: 2 })
    expect(numeroSiguiente({ trimestre: 2, num_pdc: 2 })).toEqual({ trimestre: 2, num_pdc: 3 })
  })

  it('después del último del trimestre pasa al PDC 1 del siguiente', () => {
    expect(numeroSiguiente({ trimestre: 2, num_pdc: 3 })).toEqual({ trimestre: 3, num_pdc: 1 })
  })

  it('después del último del año no hay siguiente', () => {
    expect(numeroSiguiente({ trimestre: 3, num_pdc: 3 })).toBeNull()
    expect(borradorSiguiente({ ...guardado, trimestre: 3, num_pdc: 3 })).toBeNull()
  })
})

describe('qué pasa al siguiente PDC', () => {
  const b = borradorSiguiente(guardado)

  it('copia los datos del documento, las áreas, el formato y la hoja', () => {
    expect(b.datos).toMatchObject({
      nivel: 'Secundaria',
      areas_iniciales: ['Matemática', 'Física'],
      grado: '2° B',
      trimestre: 2,
      num_pdc: 2,
      unidad_educativa: 'Sayhuani',
      director: 'Lic. Quispe',
      maestro: 'Docente de prueba',
    })
    expect(b.formato).toBe('perfiles')
    expect(b.orientacion).toBe('horizontal')
  })

  it('conserva las adaptaciones: los estudiantes son los mismos', () => {
    expect(b.pdc.adaptaciones.significativas[0].tipo).toBe('TDAH')
  })

  it('NO copia temas ni semanas: sería el mismo plan con otro número', () => {
    expect(b.pdc.areas).toEqual([])
    expect(JSON.stringify(b)).not.toContain('Resolvemos')
    expect(JSON.stringify(b.pdc)).not.toContain('Vectores')
  })

  it('las fechas quedan vacías: son de otro período', () => {
    expect(b.datos.fecha_inicio).toBe('')
    expect(b.datos.fecha_fin).toBe('')
  })

  it('sin formato guardado usa el de siempre en vertical', () => {
    const sinFormato = borradorSiguiente({ ...guardado, formato_salida: null })
    expect(sinFormato.formato).toBeNull()
    expect(sinFormato.orientacion).toBe('vertical')
  })

  it('los niveles con editor propio no lo ofrecen', () => {
    for (const nivel of ['Modular', 'Multigrado', 'Especial']) {
      expect(admiteSiguiente({ nivel })).toBe(false)
      expect(borradorSiguiente({ ...guardado, nivel })).toBeNull()
    }
  })
})
