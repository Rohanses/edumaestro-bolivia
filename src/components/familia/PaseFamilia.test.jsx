// @vitest-environment happy-dom
import { describe, it, expect, vi, afterEach } from 'vitest'
import { render, screen, fireEvent, cleanup } from '../../test/domTesting.js'
import PaseFamilia from './PaseFamilia.jsx'

const hijo = { id: 'h1', apodo: 'Ana' }

afterEach(cleanup)

describe('PaseFamilia con créditos (dueño, 06-11-2026)', () => {
  it('con saldo suficiente ofrece pagar con créditos', () => {
    render(<PaseFamilia hijo={hijo} saldo={12} onVolver={() => {}} />)
    expect(screen.getByText(/Su saldo: 12 créditos/)).toBeTruthy()
    expect(screen.getByRole('button', { name: /Pagar 10 créditos y activar 1 mes/ })).toBeTruthy()
  })

  it('sin saldo suficiente lleva a recargar con QR', () => {
    const onRecargar = vi.fn()
    render(<PaseFamilia hijo={hijo} saldo={4} onVolver={() => {}} onRecargar={onRecargar} />)
    expect(screen.getByText(/Le faltan 6 créditos/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: /Recargar créditos con QR/ }))
    expect(onRecargar).toHaveBeenCalled()
  })

  it('el administrador activa sin gastar créditos', () => {
    render(<PaseFamilia hijo={hijo} saldo={0} admin onVolver={() => {}} />)
    expect(screen.getByText(/no se descuentan créditos/)).toBeTruthy()
    expect(screen.getByRole('button', { name: 'Activar 1 mes' })).toBeTruthy()
  })
})

describe('PaseFamilia con la promo por hijo (dueño, 15-11-2026)', () => {
  it('ofrece sólo la promo, sin créditos, y paga con QR', () => {
    const onRecargar = vi.fn()
    render(<PaseFamilia hijo={hijo} saldo={0} promo onVolver={() => {}} onRecargar={onRecargar} />)
    expect(screen.getByText('Primer hijo')).toBeTruthy()
    expect(screen.getByText('Cada hermano')).toBeTruthy()
    expect(screen.queryByText(/Su saldo/)).toBeNull()
    fireEvent.click(screen.getByRole('button', { name: 'Pagar con QR' }))
    expect(onRecargar).toHaveBeenCalled()
  })

  it('el administrador sigue sin cobro', () => {
    render(<PaseFamilia hijo={hijo} saldo={0} promo admin onVolver={() => {}} />)
    expect(screen.getByText(/no se descuentan créditos/)).toBeTruthy()
  })
})

describe('PaseFamilia: hermano sumado después de pagar la promo', () => {
  it('ofrece sumarlo por Bs 20', () => {
    const onRecargar = vi.fn()
    render(
      <PaseFamilia hijo={hijo} promo pagados={1} onVolver={() => {}} onRecargar={onRecargar} />,
    )
    fireEvent.click(screen.getByRole('button', { name: 'Pagar Bs. 20 con QR' }))
    expect(onRecargar).toHaveBeenCalled()
  })
})
