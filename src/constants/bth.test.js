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

  it('ofrece las nueve carreras de los Planes y Programas', () => {
    // Eran tres hasta que se cargó el paquete normativo completo. Si mañana el
    // catálogo gana otra carrera, esta lista tiene que crecer con él: es la que
    // decide lo que el maestro puede elegir, por muchos contenidos que haya en
    // la base.
    expect(AREAS_POR_NIVEL.BTH).toEqual([
      'Sistemas Informáticos',
      'Construcción Civil',
      'Carpintería en Madera y Metal',
      'Transformación de Alimentos',
      'Contaduría General',
      'Química Industrial',
      'Textiles y Confecciones',
      'Mecánica Automotriz',
      'Gastronomía',
    ])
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
