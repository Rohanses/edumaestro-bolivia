// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render } from '../../../test/domTesting.js'
import CarreraLlama from './CarreraLlama.jsx'
import { META } from '../../../lib/juegosFamilia/carreraLlama.js'

afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

// En las pruebas no hay canvas: la escena es falsa y cuenta lo que le piden.
function escenaFalsa() {
  const s = { avanzar: vi.fn(), tropezar: vi.fn(), destruir: vi.fn() }
  return { s, cargar: async () => ({ crearCarrera: () => s }) }
}
const boton = (t) => [...document.querySelectorAll('button')].find((b) => b.textContent.includes(t))
const tocar = (bien) => {
  const pregunta = document.querySelector('.pregunta').textContent
  const ops = [...document.querySelectorAll('.op')]
  // La correcta se calcula de la pregunta («a × b», «p ÷ a», «a × ? = p»).
  let m = pregunta.match(/^(\d+) × (\d+)$/)
  let c = m ? m[1] * m[2] : null
  if (!m && (m = pregunta.match(/^(\d+) ÷ (\d+)$/))) c = m[1] / m[2]
  if (!m && (m = pregunta.match(/^(\d+) × \? = (\d+)$/))) c = m[2] / m[1]
  fireEvent.click(ops.find((b) => (Number(b.textContent) === c) === bien))
}

describe('CarreraLlama', () => {
  it('cada acierto hace avanzar a la llama y con 10 llega a la meta', async () => {
    const { s, cargar } = escenaFalsa()
    render(<CarreraLlama onVolver={() => {}} onCarreraDeSiempre={() => {}} cargarEscena={cargar} />)
    await act(async () => {})
    tocar(false)
    expect(s.tropezar).toHaveBeenCalledTimes(1)
    expect(document.body.textContent).toContain('La anterior:')
    for (let k = 0; k < META; k++) tocar(true)
    expect(s.avanzar).toHaveBeenCalledTimes(META)
    expect(document.body.textContent).toContain('¡Llegaste a la meta')
  })

  it('el reloj corre y a los 60 s termina', async () => {
    vi.useFakeTimers()
    const { cargar } = escenaFalsa()
    render(<CarreraLlama onVolver={() => {}} onCarreraDeSiempre={() => {}} cargarEscena={cargar} />)
    await act(async () => {})
    act(() => vi.advanceTimersByTime(60_000))
    expect(document.body.textContent).toContain('Se acabó el tiempo')
  })

  it('sin señal y sin Phaser guardado, ofrece la carrera de siempre', async () => {
    const deSiempre = vi.fn()
    const cargar = () => Promise.reject(new Error('sin red'))
    render(
      <CarreraLlama onVolver={() => {}} onCarreraDeSiempre={deSiempre} cargarEscena={cargar} />,
    )
    await act(async () => {})
    fireEvent.click(boton('carrera de siempre'))
    expect(deSiempre).toHaveBeenCalled()
  })

  it('al salir apaga el juego (no deja el canvas andando)', async () => {
    const { s, cargar } = escenaFalsa()
    render(<CarreraLlama onVolver={() => {}} onCarreraDeSiempre={() => {}} cargarEscena={cargar} />)
    await act(async () => {})
    cleanup()
    expect(s.destruir).toHaveBeenCalled()
  })
})
