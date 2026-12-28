// @vitest-environment happy-dom
import { act } from 'react'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, render } from '../test/domTesting.js'
import LeerListaDeFoto from './LeerListaDeFoto.jsx'

afterEach(() => cleanup())

function elegirFoto(container) {
  const input = container.querySelector('input[type="file"]')
  const foto = new File(['x'], 'lista.jpg', { type: 'image/jpeg' })
  Object.defineProperty(input, 'files', { value: [foto], configurable: true })
  // Un input de archivo avisa con «change», no con «input» como fireEvent.change.
  return act(async () => {
    input.dispatchEvent(new Event('change', { bubbles: true }))
  })
}

describe('LeerListaDeFoto', () => {
  it('pide sólo imágenes y deja elegir de la galería, no sólo la cámara', () => {
    const { container } = render(<LeerListaDeFoto alLeer={() => {}} />)
    const input = container.querySelector('input[type="file"]')
    expect(input.getAttribute('accept')).toBe('image/*')
    expect(input.hasAttribute('capture')).toBe(false)
    expect(container.textContent).toContain('Leer de una foto')
  })

  it('lo leído va a alLeer, para revisarlo en el cuadro', async () => {
    const alLeer = vi.fn()
    const leer = vi.fn(async () => ({ texto: 'CHOQUE ANA\nVARGAS LUIS', nombres: 2 }))
    const { container } = render(<LeerListaDeFoto alLeer={alLeer} leer={leer} />)
    await elegirFoto(container)
    expect(alLeer).toHaveBeenCalledWith('CHOQUE ANA\nVARGAS LUIS', 2)
  })

  it('una foto sin nombres avisa cómo sacarla, sin tocar el cuadro', async () => {
    const alLeer = vi.fn()
    const alError = vi.fn()
    const leer = vi.fn(async () => ({ texto: '', nombres: 0 }))
    const { container } = render(<LeerListaDeFoto alLeer={alLeer} alError={alError} leer={leer} />)
    await elegirFoto(container)
    expect(alLeer).not.toHaveBeenCalled()
    expect(alError.mock.calls[0][0]).toMatch(/impresa/)
  })

  it('si el lector no carga, lo dice y vuelve a quedar listo', async () => {
    const alError = vi.fn()
    const leer = vi.fn(async () => {
      throw new Error('red')
    })
    const { container } = render(<LeerListaDeFoto alLeer={() => {}} alError={alError} leer={leer} />)
    await elegirFoto(container)
    expect(alError.mock.calls[0][0]).toMatch(/internet/)
    expect(container.textContent).toContain('Leer de una foto')
  })
})
