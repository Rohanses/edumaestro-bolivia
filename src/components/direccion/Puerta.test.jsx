// @vitest-environment happy-dom
import 'fake-indexeddb/auto'
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../../test/domTesting.js'

// Espera a que aparezca un texto (las cargas de IndexedDB son asíncronas).
async function hasta(fn) {
  for (let i = 0; i < 50; i++) {
    try {
      return fn()
    } catch {
      await act(async () => new Promise((r) => setTimeout(r, 20)))
    }
  }
  return fn()
}

// Sin internet: la base no contesta. La puerta tiene que marcar igual.
vi.mock('../../lib/direccion/consultas.js', () => ({
  bajarPadron: vi.fn(async () => {
    throw new Error('sin señal')
  }),
  enviarMarcas: vi.fn(async () => {
    throw new Error('sin señal')
  }),
}))

const { guardarPadron, cuantasPorSubir } = await import('../../lib/direccion/cola.js')
const { default: Puerta } = await import('./Puerta.jsx')

afterEach(cleanup)

describe('la puerta sin señal', () => {
  it('con la lista guardada, busca por nombre, marca y deja la marca por subir', async () => {
    // Datos inventados.
    await guardarPadron('ue-p', 'u-p', [
      {
        token: 'T1',
        estudiante_id: 'e1',
        nombre: 'Ana P.',
        curso: '3.° A de Primaria',
        hora_entrada: null,
      },
    ])
    render(<Puerta ue={{ id: 'ue-p' }} userId="u-p" turnos={[]} />)
    await hasta(() => screen.getByText(/1 tarjetas en este celular/))
    fireEvent.change(document.getElementById('buscar-puerta'), { target: { value: 'ana' } })
    fireEvent.click(screen.getByRole('button', { name: /Ana P\./ }))
    await hasta(() => screen.getByText(/Presente · 3.° A de Primaria/))
    await act(async () => new Promise((r) => setTimeout(r, 50)))
    expect(await cuantasPorSubir('ue-p', 'u-p')).toBe(1)
  })
})
