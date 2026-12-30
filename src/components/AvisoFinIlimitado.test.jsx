// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { MemoryRouter } from 'react-router-dom'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import AvisoFinIlimitado from './AvisoFinIlimitado.jsx'

const maestro = { plan: 'pro', plan_vence: '2026-12-31', rol: 'docente', tipo_cuenta: 'docente', creditos: 7 }
const ver = (p) =>
  render(
    <MemoryRouter>
      <AvisoFinIlimitado profile={p} />
    </MemoryRouter>,
  )

beforeEach(() => localStorage.clear())
afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

describe('aviso de fin del acceso ilimitado en Inicio', () => {
  it('el 30-12 dice «mañana», qué cambia y sus créditos; la ✕ lo cierra', () => {
    vi.useFakeTimers({ now: new Date('2026-12-30T10:00:00-04:00'), toFake: ['Date'] })
    ver(maestro)
    expect(screen.getByText(/termina mañana/)).toBeTruthy()
    expect(screen.getByText(/⚡ 7/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: /no mostrar de nuevo/ }))
    expect(screen.queryByText(/termina mañana/)).toBeNull()
  })
  it('el 2-1 dice que terminó, aunque el de antes se haya cerrado', () => {
    localStorage.setItem('edumaestro:fin-ilimitado:2026-12-31:antes', '1')
    vi.useFakeTimers({ now: new Date('2027-01-02T10:00:00-04:00'), toFake: ['Date'] })
    ver({ ...maestro, creditos: 0 })
    expect(screen.getByText(/terminó el 31 de diciembre/)).toBeTruthy()
    expect(screen.getByText('Ver cómo recargar')).toBeTruthy()
  })
})
