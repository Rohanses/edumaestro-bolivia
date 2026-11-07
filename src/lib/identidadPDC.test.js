import { describe, expect, it } from 'vitest'
import {
  identidadPDC,
  MOTIVO_OTRO_PDC,
  porQueEsOtro,
  sigueSiendoElMismo,
  temasDePDC,
} from './identidadPDC.js'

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

describe('cambio grande = PDC nuevo (04-11-2026)', () => {
  const plan = (temas) => ({
    areas: [
      {
        area: 'Matemática',
        temas: temas.map((titulo) => ({ titulo })),
        semanas: temas.map((contenido) => ({ contenido })),
      },
    ],
  })
  const id = (datos, temas) =>
    identidadPDC({ ...base, ...datos }, undefined, temasDePDC(plan(temas)))
  const guardada = id({ maestro: 'Ana Quispe', unidad_educativa: 'U.E. San José' }, [
    'Números hasta el 1000',
    'Suma con llevadas',
    'Resta',
    'Problemas',
  ])

  it('cambiar algunos temas sigue siendo corregir (gratis)', () => {
    const actual = id({ maestro: 'Ana Quispe', unidad_educativa: 'U.E. San José' }, [
      'Números hasta el 1000',
      'Suma con llevadas',
      'Multiplicación',
      'Problemas',
    ])
    expect(porQueEsOtro(guardada, actual)).toBeNull()
  })

  it('cambiar la mayoría de los temas ya es otro plan', () => {
    const actual = id({ maestro: 'Ana Quispe', unidad_educativa: 'U.E. San José' }, [
      'Fracciones',
      'Decimales',
      'Geometría',
      'Problemas',
    ])
    expect(porQueEsOtro(guardada, actual)).toBe('temas')
    expect(sigueSiendoElMismo(guardada, actual)).toBe(false)
  })

  it('otro maestro u otra unidad educativa es el PDC de otra persona', () => {
    const temas = ['Números hasta el 1000', 'Suma con llevadas', 'Resta', 'Problemas']
    expect(
      porQueEsOtro(
        guardada,
        id({ maestro: 'Luis Mamani', unidad_educativa: 'U.E. San José' }, temas),
      ),
    ).toBe('persona')
    expect(
      porQueEsOtro(
        guardada,
        id({ maestro: 'Ana Quispe', unidad_educativa: 'Simón Bolívar' }, temas),
      ),
    ).toBe('persona')
  })

  it('escribir distinto lo mismo no cuenta como cambio', () => {
    const temas = ['numeros hasta el 1000', 'SUMA CON LLEVADAS', 'Resta.', 'Problemas']
    expect(
      porQueEsOtro(
        guardada,
        id({ maestro: 'ana  quispe', unidad_educativa: 'Unidad Educativa San Jose' }, temas),
      ),
    ).toBeNull()
  })

  it('llenar un dato que estaba vacío es completar, no cambiar', () => {
    const sinNombre = id({}, ['Resta', 'Problemas'])
    expect(porQueEsOtro(sinNombre, id({ maestro: 'Ana' }, ['Resta', 'Problemas']))).toBeNull()
  })

  it('las identidades guardadas antes no traen maestro ni temas: se compara como antes', () => {
    const vieja = { datos: identidadPDC(base).datos, areas: identidadPDC(base).areas }
    expect(porQueEsOtro(vieja, id({ maestro: 'Luis' }, ['Otra cosa', 'Y otra']))).toBeNull()
  })

  it('cambiar el curso sigue siendo otro PDC', () => {
    expect(porQueEsOtro(guardada, id({ grado: '6°' }, ['Resta']))).toBe('curso')
    expect(MOTIVO_OTRO_PDC.temas).toMatch(/mayoría de los temas/)
  })
})
