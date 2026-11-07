// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import { ToastProvider } from './ui/Toast.jsx'
import EvaluarClase from './EvaluarClase.jsx'

afterEach(cleanup)

const curso = { id: 'c1', label: '4° A', students: [{ name: 'ANA', rude: 'A1' }] }

function montar(props) {
  render(
    <ToastProvider>
      <EvaluarClase
        curso={curso}
        fecha="2026-10-15"
        clase={null}
        notas={{}}
        onNotas={() => {}}
        {...props}
      />
    </ToastProvider>,
  )
}

describe('evaluar una clase sin PDC', () => {
  it('lleva al paso de los PDC con un botón, no sólo con un aviso', () => {
    const onPreparar = vi.fn()
    montar({ onPreparar })
    fireEvent.click(screen.getByRole('button', { name: 'Conectar mis PDC' }))
    expect(onPreparar).toHaveBeenCalledWith(3)
  })

  it('sin a dónde ir, sólo avisa', () => {
    montar({})
    expect(screen.getByText(/sale de tus PDC/)).toBeTruthy()
    expect(screen.queryByRole('button', { name: 'Conectar mis PDC' })).toBeNull()
  })
})
