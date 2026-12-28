import { describe, it, expect } from 'vitest'
import { readFileSync } from 'node:fs'
import {
  accionDeEvento,
  leerEvento,
  leerProductos,
  nuevoVencimiento,
  tokenValido,
} from './hotmartEventos.js'
import { SESIONES_GRATIS, enlaceDePago } from './oferta.js'

const ENVIO = {
  event: 'PURCHASE_APPROVED',
  data: {
    buyer: { email: '  Docente@Ejemplo.PE ' },
    product: { id: 4321 },
    purchase: { transaction: 'HP123' },
    subscription: { subscriber: { code: 'SUB9' } },
  },
}

describe('webhook de Hotmart', () => {
  it('la Edge Function lleva una copia idéntica de esta lógica', () => {
    expect(readFileSync('supabase/functions/hotmart-webhook/eventos.js', 'utf8')).toBe(
      readFileSync('src/lib/peru/hotmartEventos.js', 'utf8'),
    )
  })

  it('lee correo (en minúsculas), producto, transacción y suscriptor', () => {
    expect(leerEvento(ENVIO)).toEqual({
      evento: 'PURCHASE_APPROVED',
      email: 'docente@ejemplo.pe',
      productoId: '4321',
      transaccion: 'HP123',
      suscriptor: 'SUB9',
    })
    expect(leerEvento({ event: 'X', data: {} }).email).toBeNull()
  })

  it('aprobar activa; reembolso o contracargo quitan; cancelar la suscripción sólo deja de renovar', () => {
    expect(accionDeEvento('PURCHASE_APPROVED')).toBe('activar')
    expect(accionDeEvento('PURCHASE_REFUNDED')).toBe('quitar')
    expect(accionDeEvento('PURCHASE_CHARGEBACK')).toBe('quitar')
    expect(accionDeEvento('SUBSCRIPTION_CANCELLATION')).toBe('no_renovar')
    expect(accionDeEvento('PURCHASE_BILLET_PRINTED')).toBe('ignorar')
  })

  it('la renovación suma días al vencimiento que ya tenía', () => {
    const hoy = new Date('2027-03-08T12:00:00Z')
    expect(nuevoVencimiento(null, 'mensual', hoy)).toBe('2027-04-07T12:00:00.000Z')
    expect(nuevoVencimiento('2027-04-07T12:00:00Z', 'mensual', hoy)).toBe(
      '2027-05-07T12:00:00.000Z',
    )
    // Un vencimiento ya pasado no se arrastra: cuenta desde hoy.
    expect(nuevoVencimiento('2026-01-01T00:00:00Z', 'anual', hoy)).toBe('2028-03-07T12:00:00.000Z')
    expect(nuevoVencimiento(null, 'otro', hoy)).toBeNull()
  })

  it('los productos salen de la variable de entorno y descarta planes desconocidos', () => {
    expect(leerProductos('111:mensual, 222:anual,333:vitalicio')).toEqual({
      111: 'mensual',
      222: 'anual',
    })
    expect(leerProductos(undefined)).toEqual({})
  })

  it('el token: igual pasa, distinto o vacío no', () => {
    expect(tokenValido('abc123', 'abc123')).toBe(true)
    expect(tokenValido('abc124', 'abc123')).toBe(false)
    expect(tokenValido('', '')).toBe(false)
    expect(tokenValido(null, 'abc')).toBe(false)
  })
})

describe('cobro apagado', () => {
  it('sin cobro activo o sin enlace, no hay a dónde pagar', () => {
    expect(enlaceDePago('mensual')).toBeNull()
    expect(enlaceDePago('mensual', true, { mensual: '' })).toBeNull()
    expect(enlaceDePago('mensual', true, { mensual: 'https://pay.hotmart.com/X' })).toBe(
      'https://pay.hotmart.com/X',
    )
  })

  it('la base y la app dan las mismas sesiones gratis', () => {
    const sql = readFileSync('supabase/migrations/2026-12-28-peru-accesos.sql', 'utf8')
    expect(sql).toContain(`gratis constant int := ${SESIONES_GRATIS};`)
  })
})
