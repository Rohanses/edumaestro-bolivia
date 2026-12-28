// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act } from 'react'
import { cleanup, render, screen } from '../../test/domTesting.js'

const rpc = vi.fn()
vi.mock('../../lib/supabase.js', () => ({
  supabase: { rpc: (...a) => rpc(...a), from: () => ({}) },
}))
const { default: AvisosFamilia } = await import('./AvisosFamilia.jsx')

const esperar = () => act(() => new Promise((r) => setTimeout(r, 0)))

afterEach(() => {
  cleanup()
  delete window.PushManager
  delete window.Notification
  rpc.mockReset()
})

describe('🔔 Avisos en Papá y mamá (28-12-2026)', () => {
  it('no aparece si el celular no recibe avisos', async () => {
    const { container } = render(<AvisosFamilia />)
    await esperar()
    expect(container.textContent).toBe('')
  })

  it('no aparece mientras el servidor no tenga la clave', async () => {
    window.PushManager = function () {}
    window.Notification = { permission: 'default' }
    Object.defineProperty(navigator, 'serviceWorker', { value: {}, configurable: true })
    rpc.mockResolvedValue({ data: null, error: null })
    const { container } = render(<AvisosFamilia />)
    await esperar()
    expect(container.textContent).toBe('')
  })

  it('con todo listo, ofrece activar los avisos con hora', async () => {
    window.PushManager = function () {}
    window.Notification = { permission: 'default' }
    Object.defineProperty(navigator, 'serviceWorker', {
      value: { ready: Promise.resolve({ pushManager: { getSubscription: async () => null } }) },
      configurable: true,
    })
    rpc.mockResolvedValue({ data: 'AQID', error: null })
    render(<AvisosFamilia nombres="Ana" />)
    await esperar()
    expect(screen.getByText(/¿Les recordamos jugar\?/)).toBeTruthy()
    expect(screen.getByRole('button', { name: 'Activar avisos' })).toBeTruthy()
    expect(document.querySelector('select').options).toHaveLength(7)
  })
})
