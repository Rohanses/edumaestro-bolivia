// @vitest-environment happy-dom
import { useEffect } from 'react'
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../../test/domTesting.js'
import { ToastProvider, useToast } from './Toast.jsx'

// Sonda que expone el hook para dispararlo desde los tests. La captura va en un
// efecto (no en el render) para no reasignar una variable externa durante el
// render, que es un efecto secundario prohibido (regla react-hooks/globals).
let api = null
function Sonda() {
  const valor = useToast()
  useEffect(() => {
    api = valor
  })
  return null
}

function montar() {
  return render(
    <ToastProvider>
      <Sonda />
    </ToastProvider>,
  )
}

afterEach(() => {
  cleanup()
  api = null
})

describe('useToast fuera del provider', () => {
  it('devuelve valores seguros por defecto', async () => {
    let hook = null
    function Solo() {
      const valor = useToast()
      useEffect(() => {
        hook = valor
      })
      return null
    }
    render(<Solo />)
    expect(typeof hook.toast).toBe('function')
    expect(typeof hook.confirmar).toBe('function')
    // No lanza y confirmar() resuelve false.
    expect(hook.toast('x')).toBeUndefined()
    await expect(hook.confirmar({})).resolves.toBe(false)
  })
})

describe('ToastProvider — toasts', () => {
  beforeEach(() => vi.useFakeTimers())
  afterEach(() => vi.useRealTimers())

  it('muestra un aviso con role="status"', () => {
    montar()
    act(() => api.toast('Guardado con éxito'))
    const aviso = screen.getByRole('status')
    expect(aviso.textContent).toContain('Guardado con éxito')
  })

  it('apila varios avisos', () => {
    montar()
    act(() => {
      api.toast('Uno')
      api.toast('Dos')
    })
    expect(screen.getAllByRole('status')).toHaveLength(2)
  })

  it('se descarta al hacer clic', () => {
    montar()
    act(() => api.toast('Ciérrame'))
    fireEvent.click(screen.getByRole('button', { name: /Descartar aviso: Ciérrame/ }))
    expect(screen.queryByRole('status')).toBeNull()
  })

  it('se autodescarta a los 3,5 s', () => {
    montar()
    act(() => api.toast('Temporal'))
    expect(screen.getByRole('status')).toBeTruthy()
    act(() => vi.advanceTimersByTime(3500))
    expect(screen.queryByRole('status')).toBeNull()
  })

  it('aplica el estilo según el tipo', () => {
    montar()
    act(() => api.toast('malo', 'error'))
    expect(screen.getByRole('status').className).toContain('text-danger')

    act(() => api.toast('bueno', 'exito'))
    const avisos = screen.getAllByRole('status')
    expect(avisos.some((a) => a.className.includes('text-success'))).toBe(true)
  })

  it('cae al estilo info cuando el tipo es desconocido', () => {
    montar()
    act(() => api.toast('raro', 'inexistente'))
    expect(screen.getByRole('status').className).toContain('text-slate-700')
  })
})

describe('ToastProvider — confirmar()', () => {
  it('muestra el modal con el mensaje y los textos por defecto', () => {
    montar()
    act(() => {
      api.confirmar({ mensaje: '¿Seguro?' })
    })
    expect(screen.getByRole('dialog')).toBeTruthy()
    expect(screen.getByText('¿Seguro?')).toBeTruthy()
    expect(screen.getByRole('heading', { name: 'Confirmar' })).toBeTruthy()
    expect(screen.getByRole('button', { name: 'Confirmar' })).toBeTruthy()
    expect(screen.getByRole('button', { name: 'Cancelar' })).toBeTruthy()
  })

  it('resuelve true al confirmar y cierra el modal', async () => {
    montar()
    let promesa
    act(() => {
      promesa = api.confirmar({ mensaje: 'x' })
    })
    fireEvent.click(screen.getByRole('button', { name: 'Confirmar' }))
    await expect(promesa).resolves.toBe(true)
    expect(screen.queryByRole('dialog')).toBeNull()
  })

  it('resuelve false al cancelar', async () => {
    montar()
    let promesa
    act(() => {
      promesa = api.confirmar({ mensaje: 'x' })
    })
    fireEvent.click(screen.getByRole('button', { name: 'Cancelar' }))
    await expect(promesa).resolves.toBe(false)
    expect(screen.queryByRole('dialog')).toBeNull()
  })

  it('resuelve false al cerrar el modal con «Cerrar»', async () => {
    montar()
    let promesa
    act(() => {
      promesa = api.confirmar({ mensaje: 'x' })
    })
    fireEvent.click(screen.getByRole('button', { name: 'Cerrar' }))
    await expect(promesa).resolves.toBe(false)
  })

  it('respeta títulos y textos personalizados', () => {
    montar()
    act(() => {
      api.confirmar({
        titulo: 'Eliminar PDC',
        mensaje: 'Esta acción no se puede deshacer',
        textoConfirmar: 'Eliminar',
        textoCancelar: 'No, volver',
      })
    })
    expect(screen.getByRole('heading', { name: 'Eliminar PDC' })).toBeTruthy()
    expect(screen.getByRole('button', { name: 'Eliminar' })).toBeTruthy()
    expect(screen.getByRole('button', { name: 'No, volver' })).toBeTruthy()
  })
})
