import { describe, expect, it } from 'vitest'
import {
  avisoAprobado,
  diferenciaAlAprobar,
  mensajeAprobacion,
  totalDelComprobante,
} from './aprobacionComprobante.js'

const esencial = { clave: 'esencial', nombre: 'Esencial', creditos: 10, precio: 15 }

describe('aprobar un comprobante con anticipo', () => {
  it('no anuncia de nuevo lo que ya se adelantó', () => {
    const m = mensajeAprobacion({ nombre: 'Ana', total: 20, anticipado: 20 })
    expect(m).toContain('ya recibió ⚡20')
    expect(m).toContain('No se suma nada más')
    expect(m).not.toContain('Se acreditarán ⚡20')
  })

  it('sin anticipo acredita el total', () => {
    expect(mensajeAprobacion({ nombre: 'Ana', total: 20 })).toBe(
      'Se acreditarán ⚡20 créditos a Ana.',
    )
  })

  it('eligió 20 y pagó 10: se descuenta lo adelantado de más', () => {
    const total = totalDelComprobante({ creditos: 20, meses: 1 }, esencial, 20)
    expect(total).toBe(10)
    expect(diferenciaAlAprobar(total, 20)).toBe(-10)
    const m = mensajeAprobacion({ nombre: 'Ana', total, anticipado: 20, paqueteCambiado: 'Esencial' })
    expect(m).toContain('paquete Esencial (⚡10)')
    expect(m).toContain('se le descuentan ⚡10')
  })

  it('el aviso final usa lo que la base dice que asentó', () => {
    expect(avisoAprobado({ acreditado: 0 }, 20, 20)).toContain('ya cubría')
    expect(avisoAprobado({ acreditado: -10 }, 10, 20)).toContain('descontaron ⚡10')
    // Base anterior a la migración: no devuelve nada, se calcula igual.
    expect(avisoAprobado(null, 20, 10)).toBe('⚡ 10 créditos sumados ✓')
  })
})
