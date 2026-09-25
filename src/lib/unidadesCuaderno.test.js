import { describe, expect, it } from 'vitest'
import {
  agregarUnidad,
  cambiarDeUnidad,
  firmaLista,
  hayOtrasConLista,
  nombreUnidad,
  quitarUnidadActiva,
  SIN_UNIDADES,
} from './unidadesCuaderno.js'

const bolivar = {
  data: {
    groups: [{ id: 'g5a', students: [{ name: 'ANA' }] }],
    institution: { name: 'U.E. SIMÓN BOLÍVAR' },
  },
  config: { institucion: 'U.E. Simón Bolívar', director: 'Lic. Mamani', maestro: 'Prof. Quispe' },
  notas: { g5a: { '2026-10-01': { a: { x: '3' } } } },
}

describe('un cuaderno por unidad educativa', () => {
  it('agregar otra unidad guarda la actual y empieza una vacía, con el mismo maestro', () => {
    const r = agregarUnidad({ actual: bolivar, unidades: SIN_UNIDADES }, 'U.E. Junín')
    expect(r.unidades.activa).toBe('u2')
    expect(r.unidades.otras.u1.nombre).toBe('U.E. Simón Bolívar')
    expect(r.unidades.otras.u1.estado.notas).toEqual(bolivar.notas)
    // El director y la lista son de la otra unidad: no se copian.
    expect(r.cargar).toEqual({ config: { institucion: 'U.E. Junín', maestro: 'Prof. Quispe' } })
    expect(agregarUnidad({ actual: bolivar }, '  ')).toBeNull()
  })

  it('cambiar de unidad y volver deja todo como estaba', () => {
    const conDos = agregarUnidad({ actual: bolivar, unidades: SIN_UNIDADES }, 'U.E. Junín')
    const junin = { ...conDos.cargar, data: { groups: [{ id: 'g3b', students: [] }] } }
    const vuelta = cambiarDeUnidad({ actual: junin, unidades: conDos.unidades }, 'u1')
    expect(vuelta.cargar.notas).toEqual(bolivar.notas)
    expect(vuelta.cargar.config.director).toBe('Lic. Mamani')
    expect(vuelta.unidades.activa).toBe('u1')
    expect(vuelta.unidades.otras.u2.nombre).toBe('U.E. Junín')
    expect(vuelta.unidades.otras.u2.estado.data.groups[0].id).toBe('g3b')
    expect(Object.keys(vuelta.unidades.otras)).toEqual(['u2'])
  })

  it('no se cambia a la misma unidad ni a una que no existe', () => {
    expect(cambiarDeUnidad({ actual: bolivar, unidades: SIN_UNIDADES }, 'u1')).toBeNull()
    expect(cambiarDeUnidad({ actual: bolivar, unidades: SIN_UNIDADES }, 'u9')).toBeNull()
  })

  it('quitar la unidad activa pasa a otra; la única no se quita así', () => {
    const conDos = agregarUnidad({ actual: bolivar, unidades: SIN_UNIDADES }, 'U.E. Junín')
    const r = quitarUnidadActiva({ unidades: conDos.unidades })
    expect(r.unidades).toEqual({ activa: 'u1', otras: {} })
    expect(r.cargar.config.institucion).toBe('U.E. Simón Bolívar')
    expect(quitarUnidadActiva({ unidades: SIN_UNIDADES })).toBeNull()
  })

  it('el nombre sale de lo que escribió el maestro o de la nómina', () => {
    expect(nombreUnidad({ config: {}, data: { institution: { name: 'U.E. JUNÍN' } } })).toBe(
      'U.E. JUNÍN',
    )
    expect(nombreUnidad({})).toBe('Unidad sin nombre')
  })

  it('sabe si otra unidad tiene lista, para no perderla al guardar', () => {
    const conDos = agregarUnidad({ actual: bolivar, unidades: SIN_UNIDADES }, 'U.E. Junín')
    expect(hayOtrasConLista(conDos.unidades)).toBe(true)
    expect(hayOtrasConLista(SIN_UNIDADES)).toBe(false)
  })
})

describe('la lista pagada', () => {
  it('agregar estudiantes no cambia la firma; cargar otro curso, sí', () => {
    const a = {
      groups: [
        { id: 'g5a', students: [1] },
        { id: 'g6b', students: [] },
      ],
    }
    const conMas = {
      groups: [
        { id: 'g6b', students: [] },
        { id: 'g5a', students: [1, 2] },
      ],
    }
    const otroCurso = { groups: [...a.groups, { id: 'g4c', students: [] }] }
    expect(firmaLista(conMas)).toBe(firmaLista(a))
    expect(firmaLista(otroCurso)).not.toBe(firmaLista(a))
    expect(firmaLista(null)).toBe('')
  })
})
