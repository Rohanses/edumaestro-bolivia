// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import { useRecarga } from '../hooks/recargaContext.js'
import RecargaProvider from './RecargaProvider.jsx'

const PAQUETES = [
  { clave: 'esencial', nombre: 'Esencial', precio: 15, creditos: 10 },
  { clave: 'completo', nombre: 'Completo', precio: 25, creditos: 20, destacado: true },
  { clave: 'maximo', nombre: 'Máximo', precio: 50, creditos: 50 },
]

vi.mock('../hooks/useAuth.js', () => ({
  useAuth: () => ({ profile: { creditos: 0 }, refreshProfile: async () => ({ creditos: 0 }) }),
}))
vi.mock('../lib/pagosQueries.js', () => ({
  fetchConfigPago: async () => ({ qrUrl: 'https://x/qr.png' }),
  fetchPaquetes: async () => PAQUETES,
  subirComprobante: async () => {},
}))
vi.mock('../lib/analytics.js', () => ({ track: () => {} }))
vi.mock('./ui/Toast.jsx', () => ({ useToast: () => ({ toast: () => {} }) }))

function BotonRecargar() {
  const { abrirRecarga } = useRecarga()
  return <button onClick={() => abrirRecarga('prueba')}>abrir</button>
}

// El catálogo llega por promesas: se deja que se resuelvan antes de mirar.
const esperar = () => act(async () => {})

const montar = () =>
  render(
    <RecargaProvider>
      <BotonRecargar />
    </RecargaProvider>,
  )

beforeEach(() => localStorage.clear())
afterEach(() => {
  cleanup()
  document.body.style.overflow = ''
})

describe('RecargaProvider · volver del banco', () => {
  it('sin pago a medias no muestra ningún recordatorio', () => {
    montar()
    expect(screen.queryByText(/ya pagaste/i)).toBeNull()
  })

  it('recuerda el pago al llegar al QR y, al volver, lleva directo a subir la foto', async () => {
    const primera = montar()
    fireEvent.click(screen.getByText('abrir'))
    await esperar()
    fireEvent.click(screen.getByRole('button', { name: /pagar bs\. 25/i }))
    expect(screen.getByText(/monto exacto/i)).toBeTruthy()

    // El sistema cierra la app mientras el maestro está en su banco.
    primera.unmount()
    montar()

    expect(screen.getByText(/ya pagaste/i)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: /subir comprobante/i }))
    await esperar()
    expect(screen.getByRole('heading', { name: /sube tu comprobante/i })).toBeTruthy()
    expect(screen.getByText(/⚡ 20 créditos/)).toBeTruthy()
  })

  it('se puede descartar, y no vuelve a aparecer', () => {
    localStorage.setItem(
      'pdcfast:pago-pendiente',
      JSON.stringify({ clave: 'completo', precio: 25, creditos: 20, desde: Date.now() }),
    )
    const primera = montar()
    fireEvent.click(screen.getByRole('button', { name: /ya no voy a pagar/i }))
    expect(screen.queryByText(/ya pagaste/i)).toBeNull()
    primera.unmount()
    montar()
    expect(screen.queryByText(/ya pagaste/i)).toBeNull()
  })
})
