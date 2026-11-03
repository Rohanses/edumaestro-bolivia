// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render } from '../../test/domTesting.js'
import FamiliaSecundaria from './FamiliaSecundaria.jsx'
import { LECTURAS } from '../../lib/familiaSecundaria/lecturas.js'

let guardado = {}
vi.mock('../../lib/juegosFamilia/progreso.js', () => ({
  cargarProgreso: async () => ({ ...guardado }),
  guardarProgreso: vi.fn(async (_hijo, id, pr) => {
    guardado[id] = pr
  }),
  minutosHoy: () => 0,
  sumarSegundos: () => {},
}))

const hijo = { id: 'h2', apodo: 'Lucía', nivel: 'Secundaria', grado: 4, paralelo: 'A' }
const Marco = ({ titulo, children }) => (
  <div>
    <h1>{titulo}</h1>
    {children}
  </div>
)
const boton = (texto) =>
  [...document.querySelectorAll('button')].find((b) => b.textContent.includes(texto))

async function montar(verActividad = () => <p>Actividad en casa</p>) {
  render(
    <FamiliaSecundaria hijo={hijo} Marco={Marco} onVolver={() => {}} verActividad={verActividad} />,
  )
  await act(async () => {})
}

/** Busca la pregunta en las lecturas y toca la opción correcta. */
function responderBien() {
  const q = document.querySelector('.pregunta').textContent
  const p = LECTURAS.flatMap((l) => l.preguntas).find((x) => x.q === q)
  fireEvent.click([...document.querySelectorAll('.op')].find((b) => b.textContent === p.ops[p.ok]))
  act(() => vi.advanceTimersByTime(1100))
}

beforeEach(() => {
  guardado = {}
  // La rotación de juegos vive en el celular: cada prueba empieza de cero.
  localStorage.clear()
})
afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

describe('FamiliaSecundaria', () => {
  it('muestra las cinco capacidades: dos con juego y tres en casa', async () => {
    await montar()
    expect(document.querySelectorAll('.cap')).toHaveLength(5)
    expect(document.querySelectorAll('.cap .cap-botones')).toHaveLength(2)
    expect(boton('Lugares · 0 de 12')).toBeTruthy()
  })

  it('una ronda de Lectura toda bien sube a 🌿 y da monedas', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(document.querySelectorAll('.cap')[0].querySelector('.jugar'))
    expect(document.querySelector('.texto-sec')).toBeTruthy()
    for (let k = 0; k < 6; k++) responderBien()
    await act(async () => {})
    expect(guardado['sec-lec'].nivel).toBe('P')
    expect(guardado['sec-lec'].monedas).toBe(8)
    expect(document.querySelector('.resultado h2').textContent).toBe('¡Lo lograste!')
  })

  it('la pista cuenta como ayuda', async () => {
    vi.useFakeTimers()
    await montar()
    fireEvent.click(document.querySelectorAll('.cap')[0].querySelector('.jugar'))
    fireEvent.click(boton('Ver una pista'))
    expect(document.querySelector('.pista')).toBeTruthy()
    responderBien()
    expect(document.querySelector('.puntos i').className).toContain('ayu')
  })

  it('en Escritura, lo que cuenta la familia mueve la escalera', async () => {
    await montar(({ onRegistrado }) => (
      <button type="button" onClick={() => onRegistrado({ resultado: 'si' })}>
        Guardar cómo les fue
      </button>
    ))
    fireEvent.click(document.querySelectorAll('.cap')[2].querySelector('.jugar'))
    fireEvent.click(boton('Guardar cómo les fue'))
    await act(async () => {})
    expect(guardado['sec-esc']).toMatchObject({ nivel: 'P', monedas: 8 })
  })

  it('cada vez toca otro juego de la capacidad, y se puede elegir uno', async () => {
    await montar()
    const lec = () => document.querySelectorAll('.cap')[0]
    fireEvent.click(lec().querySelector('.jugar'))
    expect(document.querySelector('.tipo-juego').textContent).toContain('Detective de textos')
    fireEvent.click(boton('Salir'))
    fireEvent.click(lec().querySelector('.jugar'))
    expect(document.querySelector('.tipo-juego').textContent).toContain('Sinónimos en la oración')
    fireEvent.click(boton('Salir'))
    const chips = lec().querySelectorAll('.sec-chip')
    expect(chips.length).toBeGreaterThanOrEqual(20)
    fireEvent.click([...chips].find((b) => b.textContent.includes('Lee el cuadro')))
    expect(document.querySelector('.tipo-juego').textContent).toContain('Lee el cuadro')
    expect(document.querySelectorAll('.op').length).toBeGreaterThanOrEqual(3)
  })
})
