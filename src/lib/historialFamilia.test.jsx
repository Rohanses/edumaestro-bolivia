// @vitest-environment happy-dom
import { describe, it, expect, afterEach, beforeEach } from 'vitest'
import { render, screen, fireEvent, cleanup, act } from '../test/domTesting.js'
import { pasoDeJuego, usePantallaFamilia } from './historialFamilia.js'

// Un Espacio familia de juguete: la página (nivel 0) y lo de dentro del hijo (nivel 1).
function Dentro({ onVolver }) {
  const [p, ir] = usePantallaFamilia(1, { tipo: 'materias' }, { reemplazar: pasoDeJuego })
  return (
    <div>
      <p>dentro:{p.tipo}</p>
      <button onClick={() => ir({ tipo: 'camino', area: 'mat' })}>camino</button>
      <button onClick={() => ir({ tipo: 'juego', id: 'x' })}>juego</button>
      <button onClick={() => ir({ tipo: 'resultado', id: 'x' })}>resultado</button>
      <button onClick={() => ir({ tipo: 'materias' })}>volverMaterias</button>
      <button onClick={onVolver}>volverInicio</button>
    </div>
  )
}

function Pagina() {
  const [nav, ir] = usePantallaFamilia(0, { vista: 'inicio' })
  if (nav.vista === 'hijo') return <Dentro onVolver={() => ir({ vista: 'inicio' })} />
  return (
    <div>
      <p>pagina:{nav.vista}</p>
      <button onClick={() => ir({ vista: 'hijo' })}>abrirHijo</button>
      <button onClick={() => ir({ vista: 'avance' })}>avance</button>
    </div>
  )
}

const tocar = (n) => fireEvent.click(screen.getByRole('button', { name: n }))
const texto = () => document.body.querySelector('p').textContent
const atras = async () => {
  await act(async () => {
    window.history.back()
    await new Promise((r) => setTimeout(r, 30))
  })
}

// happy-dom no recorre el historial (back/go no disparan popstate): un
// historial de mentira que se porta como el del navegador.
function historialFalso() {
  const pila = [{ state: null }]
  let i = 0
  const h = {
    get state() {
      return pila[i].state
    },
    get length() {
      return pila.length
    },
    pushState(s) {
      pila.length = i + 1
      pila.push({ state: s })
      i += 1
    },
    replaceState(s) {
      pila[i] = { state: s }
    },
    go(n) {
      const j = i + n
      if (j < 0 || j >= pila.length) return
      i = j
      setTimeout(() => window.dispatchEvent(new PopStateEvent('popstate')), 0)
    },
    back() {
      h.go(-1)
    },
  }
  Object.defineProperty(window, 'history', { value: h, configurable: true })
}

beforeEach(historialFalso)
afterEach(cleanup)

describe('el atrás del celular dentro del Espacio familia (dueño, 07-11-2026)', () => {
  it('vuelve a la pantalla anterior del Espacio familia, no sale de él', async () => {
    render(<Pagina />)
    const largo = window.history.length
    tocar('abrirHijo')
    tocar('camino')
    tocar('juego')
    expect(texto()).toBe('dentro:juego')
    expect(window.history.length).toBe(largo + 3)
    await atras()
    expect(texto()).toBe('dentro:camino')
    await atras()
    expect(texto()).toBe('dentro:materias')
    await atras()
    expect(texto()).toBe('pagina:inicio')
  })

  it('el resultado de un juego no suma un paso: el atrás vuelve al camino', async () => {
    render(<Pagina />)
    tocar('abrirHijo')
    tocar('camino')
    tocar('juego')
    tocar('resultado')
    expect(texto()).toBe('dentro:resultado')
    await atras()
    expect(texto()).toBe('dentro:camino')
  })

  it('el «Volver» de la app retrocede en el historial en vez de sumar pasos', async () => {
    render(<Pagina />)
    const largo = window.history.length
    tocar('abrirHijo')
    tocar('camino')
    tocar('volverMaterias')
    expect(texto()).toBe('dentro:materias')
    tocar('volverInicio')
    expect(texto()).toBe('pagina:inicio')
    await act(async () => {
      await new Promise((r) => setTimeout(r, 30))
    })
    expect(texto()).toBe('pagina:inicio')
    // Lo que se abre después reemplaza los pasos viejos, no se apila encima.
    tocar('avance')
    expect(window.history.length).toBeLessThanOrEqual(largo + 2)
  })
})
