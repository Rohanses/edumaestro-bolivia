import { describe, it, expect } from 'vitest'
import {
  admiteSiguiente,
  borradorSiguiente,
  numeroSiguiente,
  rutaDelBorrador,
} from './siguientePDC.js'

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

// 05-10-2026: el multigrado también ofrece su siguiente PDC, en su editor.
describe('el siguiente PDC multigrado', () => {
  const multigrado = {
    nivel: 'Multigrado',
    trimestre: 1,
    num_pdc: 1,
    pdc_areas: {
      multigrado: {
        anios: ['1°', '2°'],
        matricula: { '1°': '6' },
        areas_iniciales: ['Matemática'],
        modo_agrupamiento: 'anio',
        trimestre: 1,
        num_pdc: 1,
        distrito: 'D1',
        unidad_educativa: 'UE',
        nucleo: 'El agua que usamos',
        eje: 'pregunta',
        orientacion: 'vertical',
        adaptaciones: { general: 'Ubicarlo adelante.', significativas: [] },
      },
    },
  }

  it('copia años, áreas, datos y adaptaciones, pero no el núcleo', () => {
    expect(admiteSiguiente(multigrado)).toBe(true)
    const b = borradorSiguiente(multigrado)
    expect(b.tipo).toBe('multigrado')
    expect(b.datos).toMatchObject({
      anios: ['1°', '2°'],
      areas_iniciales: ['Matemática'],
      num_pdc: 2,
      trimestre: 1,
      distrito: 'D1',
    })
    expect(b.pdc.nucleo).toBe('')
    expect(b.pdc.adaptaciones.general).toBe('Ubicarlo adelante.')
    expect(b.orientacion).toBe('vertical')
    expect(rutaDelBorrador(b)).toBe('/nuevo-pdc-multigrado')
  })
})

// Dueño, 30-12-2026: el siguiente para el cuaderno se arma sólo desde el cuaderno.
describe('para quién es el siguiente PDC', () => {
  const g = {
    nivel: 'Secundaria',
    grado: '1°',
    trimestre: 1,
    num_pdc: 1,
    pdc_areas: [{ area: 'Matemática' }],
    formato_salida: { destino: 'cuaderno' },
  }
  it('desde Mis PDC o el Inicio es libre, aunque el anterior fuera del cuaderno', () => {
    expect(borradorSiguiente(g).datos.destino).toBe('otro')
  })
  it('pedido por el cuaderno, es del cuaderno', () => {
    expect(borradorSiguiente(g, { paraCuaderno: true }).datos.destino).toBe('mios')
  })
})
