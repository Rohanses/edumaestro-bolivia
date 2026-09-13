import { describe, it, expect } from 'vitest'
import { claveTema, dondeSeTrabajo, temasYaTrabajados } from './temasTrabajados.js'
import { ventanaDelPdc } from './temasSugeridos.js'

/**
 * Un tema trabajado en un PDC no se vuelve a elegir en otro (pedido del usuario,
 * 2026-09-13): el maestro se confundía o repetía un tema ya desarrollado.
 */

const anio = new Date().getFullYear()
let n = 0
const pdc = (extra = {}, temas = ['Fracciones equivalentes', 'Suma de fracciones']) => ({
  id: `p${++n}`,
  nivel: 'Secundaria',
  grado: '2°',
  trimestre: 3,
  num_pdc: 1,
  created_at: `${anio}-09-01T10:00:00Z`,
  pdc_areas: [
    {
      area: 'Matemática',
      semanas: temas.map((t) => ({ contenido: `${t}\nDescripción del tema ${t}.` })),
    },
  ],
  ...extra,
})

const contexto = {
  nivel: 'Secundaria',
  area: 'Matemática',
  grado: '2°',
  paralelo: 'A',
  trimestre: 3,
  numPdc: 2,
}

describe('qué temas cuentan como ya trabajados', () => {
  it('los del PDC 1 cuentan para el PDC 2, con dónde se trabajaron', () => {
    const usados = temasYaTrabajados([pdc()], contexto)
    expect(dondeSeTrabajo({ titulo: 'Fracciones equivalentes' }, usados)).toEqual({
      num: 1,
      trimestre: 3,
    })
    expect(dondeSeTrabajo({ titulo: 'Resta de fracciones' }, usados)).toBeNull()
  })

  it('también los de otro trimestre de la misma gestión', () => {
    const usados = temasYaTrabajados([pdc({ trimestre: 1, num_pdc: 3 })], contexto)
    expect(dondeSeTrabajo({ titulo: 'Suma de fracciones' }, usados)).toEqual({
      num: 3,
      trimestre: 1,
    })
  })

  it('NO cuenta otra versión del mismo PDC ni el PDC que se está editando', () => {
    const mismoNumero = pdc({ num_pdc: 2 })
    expect(temasYaTrabajados([mismoNumero], contexto).size).toBe(0)
    const editando = pdc({ num_pdc: 1 })
    expect(temasYaTrabajados([editando], { ...contexto, excluirId: editando.id }).size).toBe(0)
  })

  it('NO cuenta otro paralelo, otro grado, otra área, otro nivel ni otra gestión', () => {
    const otros = [
      pdc({ grado: '2° B' }),
      pdc({ grado: '3°' }),
      pdc({ nivel: 'Primaria' }),
      pdc({ created_at: `${anio - 1}-09-01T10:00:00Z` }),
      {
        ...pdc(),
        pdc_areas: [{ area: 'Física', semanas: [{ contenido: 'Fracciones equivalentes' }] }],
      },
    ]
    expect(temasYaTrabajados(otros, contexto).size).toBe(0)
  })

  it('un PDC sin paralelo escrito cuenta para cualquier paralelo del grado', () => {
    expect(temasYaTrabajados([pdc({ grado: '2°' })], contexto).size).toBeGreaterThan(0)
  })

  it('reconoce el tema aunque venga numerado o con viñeta (BTH y CEA)', () => {
    expect(claveTema('• 1. DESGASTE Y AVERÍAS DEL MOTOR')).toBe(
      claveTema('Desgaste y averias del motor'),
    )
    const bth = pdc({}, ['MOTORES A GASOLINA III\n• 1. DESGASTE Y AVERÍAS DEL MOTOR'])
    const usados = temasYaTrabajados([bth], contexto)
    expect(dondeSeTrabajo({ titulo: '1. Desgaste y averías del motor' }, usados)).not.toBeNull()
  })
})

describe('las sugerencias no repiten lo ya trabajado', () => {
  const doce = Array.from({ length: 12 }, (_, i) => ({ id: `c${i + 1}`, titulo: `Tema ${i + 1}` }))

  it('si el PDC 1 usó otros temas que los sugeridos, el PDC 2 no los repite', () => {
    // El PDC 1 se armó con los temas 5 a 8 (los que el catálogo pensaba para el PDC 2).
    const pdc1 = pdc({}, ['Tema 5', 'Tema 6', 'Tema 7', 'Tema 8'])
    const usados = temasYaTrabajados([pdc1], contexto)
    expect(ventanaDelPdc(doce, 2, 4, usados).map((c) => c.id)).toEqual(['c9', 'c10', 'c11', 'c12'])
  })

  it('sin PDC anteriores la propuesta es la de siempre', () => {
    expect(ventanaDelPdc(doce, 2, 4, new Map()).map((c) => c.id)).toEqual(['c5', 'c6', 'c7', 'c8'])
  })
})
