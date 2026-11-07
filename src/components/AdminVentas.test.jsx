// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { cleanup, render, screen } from '../test/domTesting.js'
import AdminVentas from './AdminVentas.jsx'

/**
 * El tablero de ventas tiene que decir dos cosas que el promedio global esconde:
 * si el mes va mejor o peor que el anterior, y qué tanda de maestros nuevos
 * convirtió. Con los datos reales del 01-09: la cohorte del 10-08 pagó al 1,5 %
 * y la del 31-08 al 16 %.
 */
const DATOS = {
  mes: { bs: 75, pagos: 3, bs_previo: 150, pagos_previo: 6 },
  bs_total: 240,
  pagos_total: 10,
  compradores: 10,
  ticket_medio: 24,
  dias_hasta_pago: 2,
  recompradores: 0,
  embudo_pago: { sin_saldo: 66, abrieron: 9, enviaron: 10, aprobados: 6 },
  cohortes: [
    { semana: '2026-08-10', altas: 271, pagaron: 4 },
    { semana: '2026-08-31', altas: 19, pagaron: 3 },
  ],
  por_paquete: [{ paquete: 'completo', pagos: 4, bs: 100 }],
  bs_dia: [
    { d: '2026-08-30', n: 0 },
    { d: '2026-09-01', n: 75 },
  ],
  oportunidades: [
    {
      id: 'a',
      nombre: 'Ana Mamani',
      email: 'a@x.com',
      telefono: '71234567',
      creditos: 1,
      pdcs: 9,
      descargas: 4,
    },
    {
      id: 'b',
      nombre: 'Luis Quispe',
      email: 'b@x.com',
      telefono: null,
      creditos: 0,
      pdcs: 2,
      descargas: 1,
    },
  ],
}

afterEach(cleanup)

describe('AdminVentas', () => {
  it('compara el mes con el anterior en vez de dar un número suelto', () => {
    render(<AdminVentas datos={DATOS} />)
    expect(screen.getByText('Bs. 75')).toBeTruthy()
    // 75 contra 150 del mes pasado es una caída del 50 %.
    expect(screen.getByText(/-50%/)).toBeTruthy()
  })

  // Cero recompras de diez pagos es el dato que justificó los tres paquetes:
  // tiene que verse, y verse como alarma.
  it('marca en alarma que nadie haya comprado dos veces', () => {
    const { container } = render(<AdminVentas datos={DATOS} />)
    expect(screen.getByText(/nadie ha comprado dos veces/i)).toBeTruthy()
    expect(container.querySelector('.bg-amber-50')).toBeTruthy()
  })

  it('calcula la conversión de cada cohorte, que el promedio global esconde', () => {
    render(<AdminVentas datos={DATOS} />)
    expect(screen.getByText(/4\/271/)).toBeTruthy()
    expect(screen.getByText(/3\/19/)).toBeTruthy()
    expect(screen.getByText('16%')).toBeTruthy() // la semana buena
    expect(screen.getByText('1%')).toBeTruthy() // la de la avalancha
  })

  it('ordena las oportunidades por trabajo hecho y ofrece cómo contactar', () => {
    render(<AdminVentas datos={DATOS} />)
    expect(screen.getByText('Ana Mamani')).toBeTruthy()
    expect(screen.getByText(/9 PDC · 4 descargas/)).toBeTruthy()
    // Con teléfono, WhatsApp; sin teléfono, correo. Nunca un callejón sin salida.
    expect(screen.getByText('WhatsApp')).toBeTruthy()
    expect(screen.getByText('Correo')).toBeTruthy()
  })

  it('sin datos todavía no pinta cifras inventadas', () => {
    const { container } = render(<AdminVentas datos={null} />)
    expect(container.textContent).toBe('')
  })
})
