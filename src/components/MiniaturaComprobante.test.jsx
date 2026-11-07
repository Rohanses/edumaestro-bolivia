// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, render, screen, fireEvent } from '../test/domTesting.js'

const esperar = () => act(() => new Promise((r) => setTimeout(r, 20)))

const urlComprobante = vi.fn()
vi.mock('../lib/adminQueries.js', () => ({ urlComprobante: (p) => urlComprobante(p) }))

const { default: MiniaturaComprobante } = await import('./MiniaturaComprobante.jsx')

/**
 * En /admin → Pagos la foto del comprobante se ve dentro de la tarjeta: antes
 * había que tocar «Ver comprobante» en cada una para saber qué se subió.
 */
describe('miniatura del comprobante', () => {
  afterEach(() => {
    cleanup()
    urlComprobante.mockReset()
  })

  it('muestra la foto firmada y al tocarla la abre en grande', async () => {
    urlComprobante.mockResolvedValue('https://firmada/foto.jpg')
    const onAbrir = vi.fn()
    render(<MiniaturaComprobante path="u1/pago.jpg" onAbrir={onAbrir} />)
    await esperar()
    const img = document.querySelector('img[alt="Comprobante"]')
    expect(img.getAttribute('src')).toBe('https://firmada/foto.jpg')
    expect(urlComprobante).toHaveBeenCalledWith('u1/pago.jpg')
    fireEvent.click(screen.getByRole('button', { name: /Ver comprobante en grande/ }))
    expect(onAbrir).toHaveBeenCalledWith('https://firmada/foto.jpg')
  })

  it('si no se puede firmar, queda el enlace de siempre', async () => {
    urlComprobante.mockRejectedValue(new Error('sin permiso'))
    vi.spyOn(console, 'error').mockImplementation(() => {})
    const onAbrir = vi.fn()
    render(<MiniaturaComprobante path="u1/pago.jpg" onAbrir={onAbrir} />)
    await esperar()
    expect(document.querySelector('img')).toBeNull()
    fireEvent.click(screen.getByRole('button', { name: 'Ver comprobante' }))
    expect(onAbrir).toHaveBeenCalledWith(null)
  })

  it('sin foto no pinta nada', () => {
    const { container } = render(<MiniaturaComprobante path={null} onAbrir={() => {}} />)
    expect(container.textContent).toBe('')
    expect(urlComprobante).not.toHaveBeenCalled()
  })
})
