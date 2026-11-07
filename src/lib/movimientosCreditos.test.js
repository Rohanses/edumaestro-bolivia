import { describe, expect, it } from 'vitest'
import { describirMovimiento } from './movimientosCreditos.js'

describe('describirMovimiento', () => {
  it('un cobro de PDC se lee por el documento, con el trimestre escrito', () => {
    const m = { tipo: 'consumo_pdc', cantidad: -1, motivo: 'PDC · Matemática · 4° · T3' }
    expect(describirMovimiento(m)).toEqual({
      titulo: 'PDC · Matemática · 4° · trimestre 3',
      entra: false,
    })
  })

  it('una recarga aprobada suma y lleva la nota debajo', () => {
    const m = { tipo: 'aprobacion_comprobante', cantidad: 20, motivo: 'Paquete Completo' }
    expect(describirMovimiento(m)).toEqual({
      titulo: 'Recarga aprobada',
      detalle: 'Paquete Completo',
      entra: true,
    })
  })

  it('la línea de apertura no muestra la nota técnica', () => {
    const m = { tipo: 'apertura', cantidad: 4, motivo: 'Saldo al empezar a registrar los consumos' }
    expect(describirMovimiento(m).detalle).toBe('')
  })

  it('un tipo nuevo no rompe la lista', () => {
    expect(describirMovimiento({ tipo: 'otro', cantidad: -2 }).titulo).toBe(
      'Movimiento de créditos',
    )
  })

  it('nombra las recargas con QR y las ventas directas, que antes salían genéricas', () => {
    expect(describirMovimiento({ tipo: 'anticipo_comprobante', cantidad: 20 }).titulo).toBe(
      'Recarga con QR',
    )
    expect(describirMovimiento({ tipo: 'venta_directa', cantidad: 20 }).titulo).toBe(
      'Compra de créditos',
    )
  })
})
