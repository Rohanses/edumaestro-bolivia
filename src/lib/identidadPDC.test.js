import { describe, expect, it } from 'vitest'
import { identidadPDC, sigueSiendoElMismo } from './identidadPDC.js'

const base = {
  nivel: 'Primaria',
  grado: '5°',
  paralelo: 'A',
  trimestre: 3,
  num_pdc: 1,
  areas_iniciales: ['Matemática', 'Comunicación y Lenguajes'],
}
const guardado = identidadPDC(base)

describe('un PDC descargado no se sobrescribe con otro', () => {
  it('corregir fechas, maestro o temas sigue siendo el mismo PDC (no cobra otra vez)', () => {
    const corregido = { ...base, fecha_inicio: '2026-09-28', maestro: 'Prof. Quispe' }
    expect(sigueSiendoElMismo(guardado, identidadPDC(corregido))).toBe(true)
    // El orden de las materias o las mayúsculas no cambian el documento.
    const reordenado = {
      ...base,
      grado: ' 5° ',
      areas_iniciales: ['comunicación y lenguajes', 'MATEMÁTICA'],
    }
    expect(sigueSiendoElMismo(guardado, identidadPDC(reordenado))).toBe(true)
  })

  it('otro grado, paralelo, trimestre o N° es OTRO PDC', () => {
    for (const cambio of [{ grado: '6°' }, { paralelo: 'B' }, { trimestre: 2 }, { num_pdc: 2 }]) {
      expect(sigueSiendoElMismo(guardado, identidadPDC({ ...base, ...cambio }))).toBe(false)
    }
  })

  it('una materia más es otro PDC; quitar una es achicar el mismo', () => {
    const conMas = { ...base, areas_iniciales: [...base.areas_iniciales, 'Ciencias Naturales'] }
    expect(sigueSiendoElMismo(guardado, identidadPDC(conMas))).toBe(false)
    const conMenos = { ...base, areas_iniciales: ['Matemática'] }
    expect(sigueSiendoElMismo(guardado, identidadPDC(conMenos))).toBe(true)
  })

  it('las materias pueden llegar como objetos del plan', () => {
    const id = identidadPDC(base, [{ area: 'Matemática' }, { area: 'Comunicación y Lenguajes' }])
    expect(sigueSiendoElMismo(guardado, id)).toBe(true)
  })

  it('en los otros editores cuentan sus propios datos (estudiante, años, rote)', () => {
    const esp = identidadPDC({ nivel: 'Especial', estudiante: 'Ana', num_pdc: 1 }, ['Lenguaje'])
    expect(
      sigueSiendoElMismo(
        esp,
        identidadPDC({ nivel: 'Especial', estudiante: 'Luis', num_pdc: 1 }, ['Lenguaje']),
      ),
    ).toBe(false)
    const multi = identidadPDC({ nivel: 'Multigrado', anios: ['1°', '2°'] })
    expect(
      sigueSiendoElMismo(multi, identidadPDC({ nivel: 'Multigrado', anios: ['2°', '1°'] })),
    ).toBe(true)
    expect(
      sigueSiendoElMismo(multi, identidadPDC({ nivel: 'Multigrado', anios: ['1°', '3°'] })),
    ).toBe(false)
  })

  it('sin identidad guardada (borradores de antes) se da por el mismo', () => {
    expect(sigueSiendoElMismo(null, identidadPDC(base))).toBe(true)
  })
})
