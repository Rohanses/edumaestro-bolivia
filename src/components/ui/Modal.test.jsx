// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../../test/domTesting.js'
import Modal from './Modal.jsx'

afterEach(() => {
  cleanup()
  // El Modal fija document.body.style.overflow; lo dejamos limpio entre casos.
  document.body.style.overflow = ''
})

describe('Modal', () => {
  it('no renderiza nada cuando open es false', () => {
    const { container } = render(
      <Modal open={false} onClose={() => {}} title="Hola">
        <p>contenido</p>
      </Modal>,
    )
    expect(container.innerHTML).toBe('')
    expect(screen.queryByRole('dialog')).toBeNull()
  })

  it('renderiza título y contenido cuando open es true', () => {
    render(
      <Modal open onClose={() => {}} title="Confirmar acción">
        <p>¿Continuar?</p>
      </Modal>,
    )
    expect(screen.getByRole('dialog')).toBeTruthy()
    expect(screen.getByRole('heading', { name: 'Confirmar acción' })).toBeTruthy()
    expect(screen.getByText('¿Continuar?')).toBeTruthy()
  })

  it('marca el diálogo como modal y lo asocia al título con aria-labelledby', () => {
    render(
      <Modal open onClose={() => {}} title="Título accesible">
        <p>x</p>
      </Modal>,
    )
    const dialog = screen.getByRole('dialog')
    expect(dialog.getAttribute('aria-modal')).toBe('true')
    const heading = screen.getByRole('heading', { name: 'Título accesible' })
    expect(dialog.getAttribute('aria-labelledby')).toBe(heading.id)
    expect(heading.id).toBeTruthy()
  })

  it('omite aria-labelledby cuando no hay título', () => {
    render(
      <Modal open onClose={() => {}}>
        <p>sin título</p>
      </Modal>,
    )
    const dialog = screen.getByRole('dialog')
    expect(dialog.getAttribute('aria-labelledby')).toBeNull()
    expect(screen.queryByRole('heading')).toBeNull()
  })

  it('llama onClose al pulsar el botón «Cerrar»', () => {
    const onClose = vi.fn()
    render(
      <Modal open onClose={onClose} title="x">
        <p>y</p>
      </Modal>,
    )
    fireEvent.click(screen.getByRole('button', { name: 'Cerrar' }))
    expect(onClose).toHaveBeenCalledTimes(1)
  })

  it('llama onClose al hacer clic en el fondo', () => {
    const onClose = vi.fn()
    render(
      <Modal open onClose={onClose} title="x">
        <p>y</p>
      </Modal>,
    )
    // El fondo es el hermano decorativo con aria-hidden.
    const fondo = document.querySelector('[aria-hidden="true"]')
    expect(fondo).toBeTruthy()
    fireEvent.click(fondo)
    expect(onClose).toHaveBeenCalledTimes(1)
  })

  it('llama onClose al pulsar Escape y lo ignora tras cerrarse', () => {
    const onClose = vi.fn()
    const { rerender } = render(
      <Modal open onClose={onClose} title="x">
        <p>y</p>
      </Modal>,
    )
    fireEvent.keyDown(document, { key: 'Escape' })
    expect(onClose).toHaveBeenCalledTimes(1)

    // Al cerrar, el listener se desmonta: un segundo Escape no vuelve a disparar.
    rerender(
      <Modal open={false} onClose={onClose} title="x">
        <p>y</p>
      </Modal>,
    )
    fireEvent.keyDown(document, { key: 'Escape' })
    expect(onClose).toHaveBeenCalledTimes(1)
  })

  it('ignora otras teclas distintas de Escape', () => {
    const onClose = vi.fn()
    render(
      <Modal open onClose={onClose} title="x">
        <p>y</p>
      </Modal>,
    )
    fireEvent.keyDown(document, { key: 'Enter' })
    expect(onClose).not.toHaveBeenCalled()
  })

  it('bloquea el scroll del body mientras está abierto y lo restaura al cerrar', () => {
    const { rerender } = render(
      <Modal open onClose={() => {}} title="x">
        <p>y</p>
      </Modal>,
    )
    expect(document.body.style.overflow).toBe('hidden')

    rerender(
      <Modal open={false} onClose={() => {}} title="x">
        <p>y</p>
      </Modal>,
    )
    expect(document.body.style.overflow).toBe('')
  })

  it('restaura el scroll del body al desmontarse', () => {
    const { unmount } = render(
      <Modal open onClose={() => {}} title="x">
        <p>y</p>
      </Modal>,
    )
    expect(document.body.style.overflow).toBe('hidden')
    unmount()
    expect(document.body.style.overflow).toBe('')
  })

  it('aplica el ancho según la prop size', () => {
    render(
      <Modal open onClose={() => {}} title="x" size="xl">
        <p>y</p>
      </Modal>,
    )
    expect(screen.getByRole('dialog').className).toContain('max-w-5xl')
  })

  it('cae al ancho md cuando size es desconocido', () => {
    render(
      <Modal open onClose={() => {}} title="x" size="gigante">
        <p>y</p>
      </Modal>,
    )
    expect(screen.getByRole('dialog').className).toContain('max-w-md')
  })
})
