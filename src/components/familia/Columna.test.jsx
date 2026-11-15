// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render } from '../../test/domTesting.js'
import Columna, { CuadernoCuentas } from './Columna.jsx'

const tecla = (d) =>
  fireEvent.click(
    [...document.querySelectorAll('.co-tecla')].find((b) => b.textContent === String(d)),
  )
const celdas = () => [...document.querySelectorAll('.co-celda')]
const msg = () => document.querySelector('.co-msg').textContent

beforeEach(() => vi.useFakeTimers())
afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

describe('La cuenta en columna', () => {
  it('suma con llevada: pide anotar lo que lleva y termina «solo» sin errores', () => {
    const onFin = vi.fn()
    render(<Columna cuenta={{ nums: [48, 27], op: '+' }} onFin={onFin} />)
    expect(msg()).toContain('8 + 7')
    tecla(5)
    expect(msg()).toContain('llevas 1')
    expect(document.querySelector('.co-lleva.activa')).toBeTruthy()
    tecla(1) // lo que lleva, arriba
    tecla(7)
    act(() => vi.advanceTimersByTime(800))
    expect(onFin).toHaveBeenCalledWith({ fallos: 0, vio: false })
  })

  it('si se equivoca, marca la casilla y dice dónde mirar; corregido cuenta el error', () => {
    const onFin = vi.fn()
    render(<Columna cuenta={{ nums: [48, 27], op: '+' }} onFin={onFin} />)
    tecla(5)
    fireEvent.click(celdas()[0])
    tecla(6) // se olvidó de la que llevaba
    expect(celdas()[0].className).toContain('mal')
    expect(msg()).toContain('llevabas')
    expect(msg()).not.toContain('75')
    tecla(7)
    act(() => vi.advanceTimersByTime(800))
    expect(onFin).toHaveBeenCalledWith({ fallos: 1, vio: false })
  })

  it('resta: tocar la cifra de arriba presta 10 a su derecha', () => {
    render(<Columna cuenta={{ nums: [52, 17], op: '-' }} onFin={() => {}} />)
    expect(msg()).toContain('no se puede')
    fireEvent.click(document.querySelector('.co-dig.toca'))
    expect(document.querySelector('.co-cuenta').textContent).toContain('12')
    expect(msg()).toContain('queda 4')
  })

  it('en el último escalón revisa al final; tras 3 errores puede ver cómo es', () => {
    const onFin = vi.fn()
    render(<Columna cuenta={{ nums: [36, 4], op: '×' }} porColumna={false} onFin={onFin} />)
    for (let k = 0; k < 3; k++) {
      fireEvent.click(celdas()[2])
      tecla(9)
      fireEvent.click(
        [...document.querySelectorAll('.co-btn')].find((b) => b.textContent === 'Revisar'),
      )
    }
    expect(msg()).toContain('unidades')
    fireEvent.click(
      [...document.querySelectorAll('.co-btn')].find((b) => b.textContent === 'Ver cómo es'),
    )
    expect(
      celdas()
        .map((c) => c.textContent)
        .join(''),
    ).toBe('144')
    act(() => vi.advanceTimersByTime(10))
    expect(onFin).toHaveBeenCalledWith({ fallos: 3, vio: true })
  })

  it('en un problema primero elige el signo', () => {
    render(
      <Columna
        cuenta={{ nums: [45, 18], op: '-', elegir: true }}
        pistaOp="Si regala, le quedan menos."
        onFin={() => {}}
      />,
    )
    fireEvent.click(
      [...document.querySelectorAll('.co-signo')].find((b) => b.textContent.includes('Sumar')),
    )
    expect(msg()).toContain('le quedan menos')
    fireEvent.click(
      [...document.querySelectorAll('.co-signo')].find((b) => b.textContent.includes('Restar')),
    )
    expect(document.querySelector('.co-cuenta')).toBeTruthy()
  })

  it('el cuaderno de cuentas: arma la cuenta que escribe el niño y la pone en columna', () => {
    render(<CuadernoCuentas />)
    fireEvent.click(
      [...document.querySelectorAll('button')].find((b) =>
        b.textContent.includes('Hacer una cuenta'),
      ),
    )
    const [arriba, abajo] = document.querySelectorAll('.cc-armar input')
    fireEvent.change(arriba, { target: { value: '17' } })
    fireEvent.change(abajo, { target: { value: '52' } })
    fireEvent.click(document.querySelector('.cc-signos button[aria-pressed="false"]'))
    fireEvent.click(document.querySelector('.cc-hacer'))
    expect(document.querySelector('.cc-error').textContent).toContain('más grande')
    fireEvent.change(arriba, { target: { value: '52' } })
    fireEvent.change(abajo, { target: { value: '17' } })
    fireEvent.click(document.querySelector('.cc-hacer'))
    expect(document.querySelector('.co-cuenta').textContent.replace(/\s/g, '')).toContain('52')
  })
})
