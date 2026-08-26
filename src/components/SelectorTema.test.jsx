// @vitest-environment happy-dom
import { afterEach, beforeAll, describe, expect, it } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import SelectorTema from './SelectorTema.jsx'

// La app seguía al sistema operativo y no había control ninguno: quien tenía
// Windows en oscuro no podía volver al claro desde aquí.

let sistemaOscuro = false

beforeAll(() => {
  // happy-dom no implementa matchMedia; se simula para poder mover el sistema.
  window.matchMedia = (consulta) => ({
    matches: consulta.includes('dark') && sistemaOscuro,
    addEventListener() {},
    removeEventListener() {},
  })
})

afterEach(() => {
  cleanup()
  localStorage.clear()
  delete document.documentElement.dataset.tema
  sistemaOscuro = false
})

const pulsar = (nombre) => fireEvent.click(screen.getByRole('button', { name: new RegExp(nombre) }))

describe('SelectorTema', () => {
  it('ofrece las tres opciones', () => {
    render(<SelectorTema />)
    for (const n of ['Claro', 'Oscuro', 'Sistema']) {
      expect(screen.queryByRole('button', { name: new RegExp(n) })).toBeTruthy()
    }
  })

  it('elegir «claro» aclara la app aunque el sistema esté en oscuro', () => {
    sistemaOscuro = true
    render(<SelectorTema />)
    pulsar('Claro')
    expect(document.documentElement.dataset.tema).toBe('claro')
  })

  it('elegir «oscuro» la oscurece aunque el sistema esté en claro', () => {
    render(<SelectorTema />)
    pulsar('Oscuro')
    expect(document.documentElement.dataset.tema).toBe('oscuro')
  })

  it('recuerda la elección para la próxima visita', () => {
    render(<SelectorTema />)
    pulsar('Oscuro')
    expect(localStorage.getItem('tema')).toBe('oscuro')
  })

  it('«sistema» devuelve el mando al sistema operativo', () => {
    sistemaOscuro = true
    render(<SelectorTema />)
    pulsar('Claro')
    expect(document.documentElement.dataset.tema).toBe('claro')
    pulsar('Sistema')
    expect(document.documentElement.dataset.tema).toBe('oscuro')
    expect(localStorage.getItem('tema')).toBe('sistema')
  })

  it('marca cuál está activo', () => {
    render(<SelectorTema />)
    pulsar('Oscuro')
    expect(screen.getByRole('button', { name: /Oscuro/ }).getAttribute('aria-pressed')).toBe('true')
    expect(screen.getByRole('button', { name: /Claro/ }).getAttribute('aria-pressed')).toBe('false')
  })
})
