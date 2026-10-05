// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, render, screen } from '../test/domTesting.js'
import DocumentosPorActualizar from './DocumentosPorActualizar.jsx'

afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

const doc = (clave) => ({
  clave,
  etiqueta: clave,
  fecha: '2026-10-01',
  cambios: [{ motivo: 'cambió' }],
})

describe('documentos por actualizar', () => {
  it('«Actualizar de una vez» los vuelve a bajar todos, uno tras otro', async () => {
    vi.useFakeTimers()
    const onDescargar = vi.fn(() => Promise.resolve())
    render(
      <DocumentosPorActualizar
        documentos={[doc('guia'), doc('cuadernillo'), doc('logros')]}
        onDescargar={onDescargar}
        onOlvidar={() => {}}
      />,
    )
    await act(async () => {
      screen.getByText('Actualizar los 3 de una vez').click()
      await vi.runAllTimersAsync()
    })
    expect(onDescargar.mock.calls.map(([d]) => d.clave)).toEqual(['guia', 'cuadernillo', 'logros'])
  })

  it('con uno solo no hace falta el botón de todos', () => {
    render(
      <DocumentosPorActualizar
        documentos={[doc('guia')]}
        onDescargar={() => {}}
        onOlvidar={() => {}}
      />,
    )
    expect(document.body.textContent).not.toMatch(/de una vez/)
  })
})
