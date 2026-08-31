import { describe, it, expect } from 'vitest'
import { AREAS_POR_NIVEL, ENCABEZADOS_NIVEL, GRADOS_POR_NIVEL, NIVEL_ES_MULTIAREA } from './sep.js'
import { FORMATOS_PDC, formatoPorDefecto, formatosDeNivel } from './formatosPDC.js'
import { cargaHorariaSemanal } from '../lib/cargaHoraria.js'

// BTH no es un nivel del sistema educativo: es Educación Secundaria Comunitaria
// Productiva con el área Técnica Especializada (Reglamento BTH, arts. 12.b y 13).
// En la app es una puerta de entrada para que el maestro de una unidad técnica
// encuentre su carrera, pero el DOCUMENTO que genera es el de Secundaria. Estos
// tests fijan esa equivalencia: si alguien la rompe, el PDC saldría diciendo que
// pertenece a un nivel que no existe.

describe('BTH — es Secundaria con especialidad técnica', () => {
  it('su documento lleva el encabezado de Secundaria, no uno propio', () => {
    expect(ENCABEZADOS_NIVEL.BTH).toBe(ENCABEZADOS_NIVEL.Secundaria)
  })

  it('sólo existe de 4° a 6°: antes es Técnica General, que está en Secundaria', () => {
    expect(GRADOS_POR_NIVEL.BTH).toEqual(['4°', '5°', '6°'])
  })

  it('un PDC es de UNA carrera, como el de Secundaria es de un área', () => {
    expect(NIVEL_ES_MULTIAREA.BTH).toBe(false)
  })

  it('ofrece las 37 carreras que desarrollan los Planes y Programas', () => {
    // Eran tres, luego catorce, y el comentario de entonces decía que si el
    // catálogo ganaba carreras esta lista tenía que crecer con él. Al leer el
    // documento oficial completo resultó que desarrolla 37: faltaban 23, entre
    // ellas Turismo y Hotelería, Agropecuaria y las cuatro de música. Un maestro
    // de esas carreras no encontraba la suya, por mucho contenido que hubiera
    // en la base: es esta lista la que decide lo que puede elegir.
    expect(AREAS_POR_NIVEL.BTH).toHaveLength(37)
    expect(AREAS_POR_NIVEL.BTH).toContain('Robótica')
    expect(AREAS_POR_NIVEL.BTH).toContain('Gastronomía')
    expect(AREAS_POR_NIVEL.BTH).toContain('Turismo y Hotelería')
    expect(AREAS_POR_NIVEL.BTH).toContain('Instrumento Musical: Percusión')
  })

  it('lista las carreras alfabéticamente, que es como se busca la propia', () => {
    // Con catorce daba igual el orden; con 37 no.
    const ordenadas = [...AREAS_POR_NIVEL.BTH].sort((a, b) => a.localeCompare(b, 'es'))
    expect(AREAS_POR_NIVEL.BTH).toEqual(ordenadas)
  })

  it('no repite ninguna carrera', () => {
    expect(new Set(AREAS_POR_NIVEL.BTH).size).toBe(AREAS_POR_NIVEL.BTH.length)
  })
})

describe('BTH — formato y carga horaria', () => {
  it('puede elegir entre los mismos formatos que Secundaria', () => {
    expect(formatosDeNivel('BTH').map((f) => f.id)).toEqual(
      formatosDeNivel('Secundaria').map((f) => f.id),
    )
    expect(formatoPorDefecto('BTH')).toBe('periodos')
  })

  it('el formato con perfiles de salida le aplica', () => {
    expect(FORMATOS_PDC.perfiles.niveles).toContain('BTH')
  })

  it('la carga semanal es la del Reglamento BTH: 8 en 4°, 12 en 5° y 6°', () => {
    // El Reglamento publica horas MENSUALES (32/48/48); la app trabaja en
    // períodos por semana, que es esa cifra entre cuatro.
    expect(cargaHorariaSemanal({ nivel: 'BTH', area: 'Gastronomía', grado: '4°' })).toBe(8)
    expect(cargaHorariaSemanal({ nivel: 'BTH', area: 'Gastronomía', grado: '5°' })).toBe(12)
    expect(cargaHorariaSemanal({ nivel: 'BTH', area: 'Mecánica Automotriz', grado: '6°' })).toBe(12)
  })

  it('no inventa carga para un año que BTH no tiene', () => {
    expect(cargaHorariaSemanal({ nivel: 'BTH', area: 'Gastronomía', grado: '1°' })).toBeNull()
  })
})
