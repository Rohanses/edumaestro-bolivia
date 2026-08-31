// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, render, screen } from '../test/domTesting.js'
import AvisoSaldoAgotado from './AvisoSaldoAgotado.jsx'

// El aviso sólo depende del saldo del perfil; se sustituyen las dos únicas
// piezas externas para poder mover ese saldo a mano.
let perfil = { creditos: 3, plan: 'free', rol: 'docente' }
vi.mock('../hooks/useAuth.js', () => ({ useAuth: () => ({ profile: perfil }) }))
vi.mock('../hooks/recargaContext.js', () => ({ useRecarga: () => ({ abrirRecarga: () => {} }) }))
vi.mock('../lib/analytics.js', () => ({ track: () => {} }))

const conSaldo = (creditos) => {
  perfil = { ...perfil, creditos }
}

afterEach(() => {
  cleanup()
  document.body.style.overflow = ''
  perfil = { creditos: 3, plan: 'free', rol: 'docente' }
})

describe('AvisoSaldoAgotado', () => {
  it('no molesta a quien entra ya sin créditos', () => {
    // Es la diferencia entre avisar y regañar: quien abre la aplicación sin
    // saldo ya lo sabe, y lo tiene delante en la barra de créditos.
    conSaldo(0)
    render(<AvisoSaldoAgotado />)
    expect(screen.queryByRole('dialog')).toBeNull()
  })

  it('avisa en el momento en que el saldo baja a cero', () => {
    conSaldo(1)
    const { rerender } = render(<AvisoSaldoAgotado />)
    expect(screen.queryByRole('dialog')).toBeNull()

    conSaldo(0)
    rerender(<AvisoSaldoAgotado />)
    expect(screen.getByRole('dialog')).toBeTruthy()
    expect(screen.getByRole('heading', { name: /último crédito/i })).toBeTruthy()
  })

  it('lleva a recargar y deja claro que lo ya hecho no se pierde', () => {
    conSaldo(2)
    const { rerender } = render(<AvisoSaldoAgotado />)
    conSaldo(0)
    rerender(<AvisoSaldoAgotado />)
    expect(screen.getByRole('button', { name: /recargar/i })).toBeTruthy()
    expect(screen.getByText(/descargar las veces que quieras/i)).toBeTruthy()
  })

  it('no aparece con acceso ilimitado, que no gasta créditos', () => {
    perfil = { creditos: 1, plan: 'pro', plan_vence: '2099-12-31', rol: 'docente' }
    const { rerender } = render(<AvisoSaldoAgotado />)
    perfil = { ...perfil, creditos: 0 }
    rerender(<AvisoSaldoAgotado />)
    expect(screen.queryByRole('dialog')).toBeNull()
  })

  it('vuelve a avisar la próxima vez que se agote, tras recargar', () => {
    conSaldo(1)
    const { rerender } = render(<AvisoSaldoAgotado />)
    conSaldo(0)
    rerender(<AvisoSaldoAgotado />)
    expect(screen.getByRole('dialog')).toBeTruthy()

    conSaldo(20) // recarga: el aviso se guarda y se rearma
    rerender(<AvisoSaldoAgotado />)
    expect(screen.queryByRole('dialog')).toBeNull()

    conSaldo(0) // se vuelve a quedar seco meses después
    rerender(<AvisoSaldoAgotado />)
    expect(screen.getByRole('dialog')).toBeTruthy()
  })
})
