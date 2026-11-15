// @vitest-environment happy-dom
import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest'
import { act, cleanup, fireEvent, render } from '../../test/domTesting.js'

vi.mock('../../lib/juegosFamilia/progreso.js', () => ({ sumarSegundos: () => {} }))
const { default: Tiendita } = await import('./Tiendita.jsx')

const hijo = { id: 'h1', apodo: 'Mateo', grado: 1 }
const a = { id: 'mat-1-n-f1', area: 'mat' }
const boton = (texto) =>
  [...document.querySelectorAll('button')].find((b) => b.textContent.includes(texto))
const pasar = (ms) => act(() => vi.advanceTimersByTime(ms))
const valor = (t) => Number(t.match(/[\d,]+(?!.*\d)/)[0].replace(',', '.'))

/** Lee la lista de la nota, toca cada producto en la vitrina y devuelve el total. */
function elegirLaLista() {
  let total = 0
  for (const it of document.querySelectorAll('.mision .it')) {
    const nombre = it.textContent
    const prod = [...document.querySelectorAll('.prod')].find(
      (b) => b.getAttribute('aria-label').split(',')[0] === nombre,
    )
    total += valor(prod.getAttribute('aria-label').split(', ')[1])
    fireEvent.click(prod)
  }
  pasar(1000)
  return total
}
const tecla = (v) => [...document.querySelectorAll('.key')].find((b) => valor(b.textContent) === v)

/**
 * Responde un monto: si la cuenta va en columna, la escribe cifra por cifra
 * (tocando cada casilla, de las unidades a la izquierda); si no, toca la tecla.
 */
function responder(v) {
  if (!document.querySelector('.columna')) return fireEvent.click(tecla(v))
  const celdas = [...document.querySelectorAll('.co-celda')]
  const cif = String(v).split('').map(Number)
  for (let k = 0; k < cif.length; k++) {
    fireEvent.click(celdas[celdas.length - 1 - k])
    const d = cif[cif.length - 1 - k]
    fireEvent.click(
      [...document.querySelectorAll('.co-tecla')].find((b) => b.textContent === String(d)),
    )
  }
}

/** Paga como lo haría un niño que no da de más: billetes grandes y saca lo que sobra. */
function pagar(total) {
  const plata = () =>
    [...document.querySelectorAll('.panel.monedero .plata button')].map((b) => ({
      b,
      v: valor(b.querySelector('img,svg').getAttribute('alt') ?? b.textContent),
    }))
  let puesto = 0
  while (puesto < total) {
    const [m] = plata().sort((x, y) => y.v - x.v)
    fireEvent.click(m.b)
    puesto += m.v
  }
  // Devuelve lo que no hace falta (lo que se puede sacar y aún alcanza).
  let otra = true
  while (otra) {
    otra = false
    for (const d of document.querySelectorAll('.mesa .devolver')) {
      const v = valor(d.getAttribute('aria-label').replace('Devolver ', ''))
      if (puesto - v >= total) {
        fireEvent.click(d)
        puesto -= v
        otra = true
        break
      }
    }
  }
  fireEvent.click(boton('Pagar'))
  return puesto
}

beforeEach(() => {
  vi.useFakeTimers()
  localStorage.clear()
})
afterEach(() => {
  cleanup()
  vi.useRealTimers()
})

describe('La tiendita de doña Rosa', () => {
  it('portada con los tres modos; el monto de «Con mi plata» es el del nivel', () => {
    render(
      <Tiendita a={a} pr={{ nivel: 'N' }} hijo={hijo} onSalir={() => {}} onTerminar={() => {}} />,
    )
    expect(document.body.textContent).toContain('¡Hola, Mateo!')
    expect(boton('Ir a comprar')).toBeTruthy()
    expect(boton('Atender la tienda')).toBeTruthy()
    expect(boton('Con Bs 10')).toBeTruthy()
  })

  it('dos compras solo, sin errores: la ronda termina con todo «solo»', () => {
    const onTerminar = vi.fn()
    render(
      <Tiendita a={a} pr={{ nivel: 'N' }} hijo={hijo} onSalir={() => {}} onTerminar={onTerminar} />,
    )
    fireEvent.click(boton('Ir a comprar'))
    for (let visita = 0; visita < 2; visita++) {
      const total = elegirLaLista()
      expect(document.querySelector('.pregunta').textContent).toContain('¿Cuánto es en total?')
      responder(total)
      pasar(800)
      const pagado = pagar(total)
      if (pagado > total) {
        // En 🌱 el niño dice el cambio con las teclas.
        responder(pagado - total)
        pasar(800)
      }
      expect(document.querySelector('.boleta').textContent).toContain(`Bs ${total}`)
      expect(document.querySelector('.sello').textContent).toContain('¡Solo!')
      if (visita === 0) fireEvent.click(boton('Otra compra'))
    }
    fireEvent.click(boton('Ver cómo me fue'))
    const fin = onTerminar.mock.calls[0][0]
    expect(fin.res.length).toBeGreaterThanOrEqual(4)
    expect(fin.res.every((x) => x === 'solo')).toBe(true)
  })

  it('dos errores en el total: explica por qué, espera «Entendí» y cuenta «no»', () => {
    const onTerminar = vi.fn()
    render(
      <Tiendita a={a} pr={{ nivel: 'N' }} hijo={hijo} onSalir={() => {}} onTerminar={onTerminar} />,
    )
    fireEvent.click(boton('Ir a comprar'))
    const total = elegirLaLista()
    if (boton('Prefiero elegir')) fireEvent.click(boton('Prefiero elegir'))
    const malas = [...document.querySelectorAll('.key')].filter(
      (b) => valor(b.textContent) !== total,
    )
    fireEvent.click(malas[0])
    expect(document.querySelector('.pizarra')).toBeTruthy()
    fireEvent.click(malas[1])
    expect(document.querySelector('.pizarra').textContent).toContain(`Lo correcto es: Bs ${total}`)
    pasar(5000)
    expect(document.querySelector('.panel.monedero')).toBeNull()
    fireEvent.click(boton('Entendí'))
    expect(document.querySelector('.panel.monedero')).toBeTruthy()
  })

  it('atender: la clienta paga y el niño dice el cambio, que nunca es negativo', () => {
    render(
      <Tiendita a={a} pr={{ nivel: 'N' }} hijo={hijo} onSalir={() => {}} onTerminar={() => {}} />,
    )
    fireEvent.click(boton('Atender la tienda'))
    const total = elegirLaLista()
    responder(total)
    pasar(800)
    const paga = valor(
      document
        .querySelector('.mesa img')
        .getAttribute('alt')
        .replace(/^\D+de /, ''),
    )
    expect(paga).toBeGreaterThan(total)
    responder(paga - total)
    pasar(800)
    expect(document.querySelector('.panel.cajon')).toBeTruthy()
  })
})
