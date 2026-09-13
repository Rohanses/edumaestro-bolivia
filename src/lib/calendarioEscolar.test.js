import { describe, it, expect } from 'vitest'
import {
  expandirRango,
  fechasDeClase,
  fechasSinClase,
  feriadosNacionales,
  pascua,
  rangosOficiales,
  rangosPorDefecto,
} from './calendarioEscolar.js'
import { aISO } from './calendarioEscolar.js'

describe('los trimestres de la RM 0001/2026', () => {
  it('trae las fechas del Art. 4 para la gestión 2026', () => {
    expect(rangosPorDefecto('regular', '2026')).toEqual({
      'trimestre-1': { inicio: '2026-02-02', fin: '2026-05-08' },
      'trimestre-2': { inicio: '2026-05-11', fin: '2026-08-31' },
      'trimestre-3': { inicio: '2026-09-01', fin: '2026-12-02' },
    })
    expect(rangosOficiales('regular', '2026')).toBe(true)
  })

  it('en otra gestión propone los mismos días, pero no los da por oficiales', () => {
    expect(rangosPorDefecto('regular', '2027')['trimestre-1'].inicio).toBe('2027-02-02')
    expect(rangosOficiales('regular', '2027')).toBe(false)
  })

  it('EPJA va por semestres del CEA: se dejan vacíos para que los ponga el maestro', () => {
    expect(rangosPorDefecto('epja', '2026')['semestre-1']).toEqual({ inicio: '', fin: '' })
  })
})

describe('los feriados que dependen de la Pascua', () => {
  it('Pascua 2026 es el 5 de abril', () => {
    expect(aISO(pascua(2026))).toBe('2026-04-05')
    expect(aISO(pascua(2025))).toBe('2025-04-20')
  })

  it('Carnaval, Viernes Santo y Corpus Christi 2026 caen donde deben', () => {
    const f = Object.fromEntries(feriadosNacionales(2026).map((x) => [x.nombre, x.fecha]))
    expect(f['Carnaval (lunes)']).toBe('2026-02-16')
    expect(f['Carnaval (martes)']).toBe('2026-02-17')
    expect(f['Viernes Santo']).toBe('2026-04-03')
    expect(f['Corpus Christi']).toBe('2026-06-04')
    expect(f['Día de la Patria']).toBe('2026-08-06')
  })
})

describe('los días de clase', () => {
  it('son los días elegidos dentro del trimestre, nunca después de su fin', () => {
    const lunes = fechasDeClase({ inicio: '2026-02-02', fin: '2026-05-08', dias: [1] })
    expect(lunes[0]).toBe('2026-02-02')
    expect(lunes.at(-1)).toBe('2026-05-04')
    // El error que se corrige: con 18 sesiones seguidas el trimestre llegaba a junio.
    expect(lunes.every((d) => d <= '2026-05-08')).toBe(true)
  })

  it('el lunes de Carnaval no es día de clase', () => {
    const sinClase = fechasSinClase({ gestion: 2026 })
    const lunes = fechasDeClase({ inicio: '2026-02-02', fin: '2026-05-08', dias: [1], sinClase })
    expect(lunes).not.toContain('2026-02-16')
    expect(lunes).toHaveLength(13)
  })

  it('un feriado quitado vuelve a ser día de clase, y un rango agregado se descuenta', () => {
    const sinClase = fechasSinClase({
      gestion: 2026,
      quitados: ['2026-02-16'],
      agregadas: expandirRango('2026-07-06', '2026-07-17'),
    })
    expect(sinClase.has('2026-02-16')).toBe(false)
    expect(sinClase.has('2026-07-10')).toBe(true)
  })

  it('sin días elegidos no hay clases, y un rango al revés no rompe nada', () => {
    expect(fechasDeClase({ inicio: '2026-02-02', fin: '2026-05-08', dias: [] })).toEqual([])
    expect(expandirRango('2026-05-08', '2026-02-02')).toEqual([])
  })
})

describe('las fechas sin clase se muestran en rangos', () => {
  it('junta los días seguidos y deja sueltos los demás', async () => {
    const { agruparRangos } = await import('./calendarioEscolar.js')
    expect(
      agruparRangos(['2026-07-07', '2026-07-06', '2026-07-08', '2026-09-14', '2026-07-08']),
    ).toEqual([
      { desde: '2026-07-06', hasta: '2026-07-08' },
      { desde: '2026-09-14', hasta: '2026-09-14' },
    ])
  })
})

describe('el trimestre en curso', () => {
  it('el que contiene la fecha; entre trimestres, el que viene; al final del año, el último', async () => {
    const { periodoActual, rangosPorDefecto } = await import('./calendarioEscolar.js')
    const periodos = [{ id: 'trimestre-1' }, { id: 'trimestre-2' }, { id: 'trimestre-3' }]
    const rangos = rangosPorDefecto('regular', '2026')
    expect(periodoActual(periodos, rangos, '2026-09-13')).toBe('trimestre-3')
    expect(periodoActual(periodos, rangos, '2026-05-09')).toBe('trimestre-2')
    expect(periodoActual(periodos, rangos, '2026-01-15')).toBe('trimestre-1')
    expect(periodoActual(periodos, rangos, '2026-12-20')).toBe('trimestre-3')
  })
})
