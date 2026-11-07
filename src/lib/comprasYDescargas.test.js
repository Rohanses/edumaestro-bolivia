import { describe, expect, it } from 'vitest'
import {
  bsDeVentaDirecta,
  contarDescargas,
  resumirCompras,
  unirCompras,
} from './comprasYDescargas.js'

const PAQUETES = [
  { clave: 'esencial', nombre: 'Esencial', creditos: 10, precio: '15.00' },
  { clave: 'completo', nombre: 'Completo', creditos: 20, precio: '25.00' },
  { clave: 'maximo', nombre: 'Máximo', creditos: 50, precio: '50.00' },
]

describe('bsDeVentaDirecta', () => {
  it('toma el precio del paquete nombrado en el motivo, por la cantidad de veces', () => {
    expect(bsDeVentaDirecta({ motivo: 'Venta directa · Máximo', cantidad: 50 }, PAQUETES).bs).toBe(
      50,
    )
    expect(
      bsDeVentaDirecta({ motivo: 'Venta directa · Completo x2', cantidad: 40 }, PAQUETES).bs,
    ).toBe(50)
  })

  it('sin paquete en el motivo, lo deduce de los créditos (las primeras eran de 20)', () => {
    expect(bsDeVentaDirecta({ motivo: 'Venta directa', cantidad: 20 }, PAQUETES)).toEqual({
      bs: 25,
      paquete: 'Completo',
    })
  })
})

describe('unirCompras y resumirCompras', () => {
  const compras = unirCompras(
    [
      {
        id: 1,
        user_id: 'a',
        created_at: '2026-10-02T10:00:00Z',
        monto: '25.00',
        paquete_clave: 'completo',
      },
      {
        id: 2,
        user_id: 'b',
        created_at: '2026-09-20T10:00:00Z',
        monto: '15.00',
        paquete_clave: 'esencial',
      },
    ],
    [
      {
        id: 9,
        user_id: 'a',
        created_at: '2026-09-05T10:00:00Z',
        motivo: 'Venta directa · Máximo',
        cantidad: 50,
      },
    ],
    PAQUETES,
  )

  it('cuenta las ventas directas junto con las de QR, de la más nueva a la más vieja', () => {
    expect(compras.map((c) => c.via)).toEqual(['QR', 'QR', 'Directa'])
    expect(compras[2]).toMatchObject({ bs: 50, paquete: 'Máximo' })
  })

  it('quien compró por QR y también a mano cuenta como recompra', () => {
    const r = resumirCompras(compras, new Date('2026-10-13T12:00:00Z'))
    expect(r).toMatchObject({
      bsTotal: 90,
      n: 3,
      compradores: 2,
      recompradores: 1,
      bsMes: 25,
      bsPrevio: 65,
    })
    expect(r.porVia.Directa).toEqual({ n: 1, bs: 50 })
  })
})

describe('contarDescargas', () => {
  it('separa planes de clase y Cuaderno, y cuenta personas distintas', () => {
    const [planes, cuaderno] = contarDescargas([
      { evento: 'docx_descargado', user_id: 'a' },
      { evento: 'docx_descargado', user_id: 'a' },
      { evento: 'docx_descargado', user_id: 'b' },
      { evento: 'cuaderno_exportado', user_id: 'a' },
      { evento: 'otro_evento', user_id: 'c' },
    ])
    expect(planes.grupo).toBe('Planes de clase')
    expect(planes.items[0]).toMatchObject({ evento: 'docx_descargado', veces: 3, personas: 2 })
    expect(cuaderno).toMatchObject({ grupo: 'Cuaderno pedagógico', veces: 1, personas: 1 })
  })
})
