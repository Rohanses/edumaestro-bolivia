import { describe, expect, it } from 'vitest'
import {
  completarLista,
  enTramos,
  huella,
  planDeSincronizacion,
  sinMarcas,
} from './sincronizarPDCs.js'
import { borradorDeLista } from './pdcBorradoresQueries.js'

const pdc = (id, extra = {}) => ({
  id,
  user_id: 'u1',
  created_at: `2026-10-0${id}T10:00:00Z`,
  updated_at: `2026-10-0${id}T10:00:00Z`,
  formato_salida: null,
  docx_url: null,
  semanas: [{ contenido: `pesado ${id}` }],
  ...extra,
})
const resumenDe = ({ id, user_id, created_at, updated_at, formato_salida, docx_url }) => ({
  id,
  user_id,
  created_at,
  updated_at,
  formato_salida,
  docx_url,
})

describe('planDeSincronizacion', () => {
  it('no baja nada si el respaldo está igual que el servidor', () => {
    const respaldo = [pdc(3), pdc(2), pdc(1)].map((p) => ({ ...p, _local: true, _guardadoEn: 'x' }))
    const plan = planDeSincronizacion([pdc(3), pdc(2), pdc(1)].map(resumenDe), respaldo)
    expect(plan.traer).toEqual([])
    expect(plan.cambio).toBe(false)
    expect(plan.lista.map((p) => p.id)).toEqual([3, 2, 1])
    // Sin las marcas del respaldo: si no, la pantalla diría «Sin conexión».
    expect(plan.lista.every((p) => p._local === undefined && p._guardadoEn === undefined)).toBe(
      true,
    )
    expect(plan.lista[0].semanas[0].contenido).toBe('pesado 3')
  })

  it('baja sólo los nuevos y los que cambiaron', () => {
    const respaldo = [pdc(2), pdc(1)]
    const servidor = [pdc(3), pdc(2, { updated_at: '2026-11-01T00:00:00Z' }), pdc(1)]
    const plan = planDeSincronizacion(servidor.map(resumenDe), respaldo)
    expect(plan.traer).toEqual([3, 2])
    expect(plan.cambio).toBe(true)
  })

  it('el formato de descarga y el enlace del Word también cuentan como cambio', () => {
    const respaldo = [pdc(1)]
    const plan = planDeSincronizacion(
      [resumenDe(pdc(1, { formato_salida: { orientacion: 'horizontal' } }))],
      respaldo,
    )
    expect(plan.traer).toEqual([1])
    expect(huella(pdc(1, { docx_url: 'a' }))).not.toBe(huella(pdc(1)))
  })

  it('los borrados en otro equipo salen de la lista y del respaldo', () => {
    const plan = planDeSincronizacion([resumenDe(pdc(2))], [pdc(2), pdc(1)])
    expect(plan.traer).toEqual([])
    expect(plan.cambio).toBe(true)
    expect(plan.lista.map((p) => p.id)).toEqual([2])
  })
})

describe('completarLista', () => {
  it('pone los recién bajados en su lugar, en el orden del servidor', () => {
    const plan = planDeSincronizacion([pdc(4), pdc(3), pdc(2), pdc(1)].map(resumenDe), [
      pdc(3),
      pdc(1),
    ])
    const lista = completarLista(plan, [pdc(2, { nuevo: true }), pdc(4, { nuevo: true })])
    expect(lista.map((p) => p.id)).toEqual([4, 3, 2, 1])
    expect(lista[0].nuevo).toBe(true)
    expect(lista[2].nuevo).toBe(true)
  })

  it('si uno se borró mientras tanto, no deja un hueco', () => {
    const plan = planDeSincronizacion([pdc(2), pdc(1)].map(resumenDe), [pdc(1)])
    expect(completarLista(plan, []).map((p) => p.id)).toEqual([1])
  })
})

describe('enTramos', () => {
  it('parte la lista para que la URL no sea demasiado larga', () => {
    const ids = Array.from({ length: 95 }, (_, i) => i)
    const tramos = enTramos(ids, 40)
    expect(tramos.map((t) => t.length)).toEqual([40, 40, 15])
    expect(enTramos([])).toEqual([])
  })
})

describe('sinMarcas', () => {
  it('quita sólo las marcas del respaldo', () => {
    expect(sinMarcas({ id: 1, _local: true, _guardadoEn: 'x', area: 'Mat' })).toEqual({
      id: 1,
      area: 'Mat',
    })
  })
})

describe('borradorDeLista', () => {
  it('rearma lo que necesitan la lista y borradoresVigentes, y se marca como resumen', () => {
    const b = borradorDeLista({
      id: 'b1',
      actualizado_en: '2026-11-01',
      tipo: null,
      datos: { nivel: 'Primaria', grado: '3°', trimestre: 3, num_pdc: 2 },
      a0: 'Matemática',
      a1: 'Ciencias Naturales',
      a2: null,
    })
    expect(b.payload.pdc.areas).toEqual([{ area: 'Matemática' }, { area: 'Ciencias Naturales' }])
    expect(b.payload.datos.grado).toBe('3°')
    expect('tipo' in b.payload).toBe(false)
    expect(b._resumen).toBe(true)
  })

  it('conserva el tipo (CEA, multigrado) para abrir el editor que corresponde', () => {
    expect(borradorDeLista({ id: 'x', tipo: 'multigrado', datos: {} }).payload.tipo).toBe(
      'multigrado',
    )
  })
})
