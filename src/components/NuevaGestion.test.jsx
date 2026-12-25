// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import NuevaGestion, { AvisoNuevaGestion } from './NuevaGestion.jsx'

afterEach(cleanup)

const props = { abierto: true, gestion: '2026', siguiente: '2027', nombreArchivo: 'cuaderno-2026-ue.json' }

describe('empezar la gestión nueva', () => {
  it('sin la copia de 2026 no se puede empezar', () => {
    const onEmpezar = vi.fn()
    render(<NuevaGestion {...props} onGuardarCopia={() => true} onEmpezar={onEmpezar} />)
    const empezar = screen.getByRole('button', { name: 'Empezar 2027' })
    expect(empezar.disabled).toBe(true)
    fireEvent.click(screen.getByRole('button', { name: /Guardar copia de 2026/ }))
    expect(screen.getByText(/Copia guardada en tus Descargas: cuaderno-2026-ue.json/)).toBeTruthy()
    expect(empezar.disabled).toBe(false)
    fireEvent.click(empezar)
    expect(onEmpezar).toHaveBeenCalledWith({ conservarListas: false })
  })

  it('si la copia no se pudo guardar, sigue sin dejar empezar', () => {
    render(<NuevaGestion {...props} onGuardarCopia={() => false} />)
    fireEvent.click(screen.getByRole('button', { name: /Guardar copia de 2026/ }))
    expect(screen.getByRole('button', { name: 'Empezar 2027' }).disabled).toBe(true)
  })

  it('«Sigo con los mismos estudiantes» conserva las listas', () => {
    const onEmpezar = vi.fn()
    render(<NuevaGestion {...props} onGuardarCopia={() => true} onEmpezar={onEmpezar} />)
    fireEvent.click(screen.getByRole('button', { name: /Guardar copia/ }))
    fireEvent.click(screen.getByRole('radio', { name: /Sigo con los mismos estudiantes/ }))
    fireEvent.click(screen.getByRole('button', { name: 'Empezar 2027' }))
    expect(onEmpezar).toHaveBeenCalledWith({ conservarListas: true })
  })

  it('el aviso ofrece empezar o esperar', () => {
    const onAbrir = vi.fn()
    const onPosponer = vi.fn()
    render(<AvisoNuevaGestion gestion="2026" siguiente="2027" onAbrir={onAbrir} onPosponer={onPosponer} />)
    expect(screen.getByText('Terminó tu gestión 2026.')).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Todavía no' }))
    expect(onPosponer).toHaveBeenCalled()
    fireEvent.click(screen.getByRole('button', { name: 'Empezar 2027' }))
    expect(onAbrir).toHaveBeenCalled()
  })
})
