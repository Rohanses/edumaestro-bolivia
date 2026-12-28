// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { act, useState } from 'react'
import { cleanup, fireEvent, render, screen } from '../../../test/domTesting.js'
import { LECTOR } from './juegos.jsx'

// El patio no habla con la base en el lector; sin esto, Node 22 pide WebSocket.
vi.mock('../../../lib/supabase.js', () => ({ supabase: {} }))
import * as L from '../../../lib/juegosFamilia/patio/lector.js'

// Un reconocimiento de voz de mentira: la prueba decide qué «entendió».
let ultimo = null
class RecFalso {
  start() {
    ultimo = this
  }
  stop() {
    this.parado = true
  }
  oir(texto) {
    act(() =>
      this.onresult({
        resultIndex: 0,
        results: [Object.assign([{ transcript: texto }], { isFinal: true })],
      }),
    )
  }
}

const reto = { ...L.armarLector(2, 'N')[0], preguntas: [] }

function Prueba({ alCambiar }) {
  const [valor, setValor] = useState(L.inicialLector())
  alCambiar?.(valor)
  return (
    <LECTOR.Area
      reto={reto}
      valor={valor}
      setValor={setValor}
      listo={false}
      hijo={{ id: 'h' }}
      grado={2}
    />
  )
}

afterEach(() => {
  cleanup()
  delete window.webkitSpeechRecognition
  ultimo = null
})

describe('Cronómetro lector con 🎤 (nuevas tecnologías, 28-12-2026)', () => {
  it('sin reconocimiento de voz sólo ofrece el reloj de siempre', () => {
    render(<Prueba />)
    expect(screen.getByRole('button', { name: /Empezar$/ })).toBeTruthy()
    expect(screen.queryByRole('button', { name: /celular escuche/ })).toBeNull()
  })

  it('escucha, para solo al final y deja revisar las palabras que no oyó', () => {
    window.webkitSpeechRecognition = RecFalso
    let v
    render(<Prueba alCambiar={(x) => (v = x)} />)
    fireEvent.click(screen.getByRole('button', { name: /celular escuche/ }))
    expect(v.fase).toBe('leyendo')
    expect(ultimo.lang).toBe('es-BO')
    // Se salta la segunda palabra y lee todo lo demás.
    const sinUna = reto.palabras.filter((_, k) => k !== 1).join(' ')
    ultimo.oir(sinUna)
    expect(v.fase).toBe('listo')
    expect(v.revisarVoz).toBe(true)
    expect(v.trabas).toEqual([1])
    expect(ultimo.parado).toBe(true)
    // El adulto la sí oyó: la desmarca y sigue.
    fireEvent.click(screen.getByRole('button', { name: reto.palabras[1] }))
    expect(v.trabas).toEqual([])
    fireEvent.click(screen.getByRole('button', { name: /Ya revisé/ }))
    expect(v.revisarVoz).toBe(false)
    expect(L.revisarLector(reto, v).ok).toBe(true)
  })

  it('mientras revisa, todavía no se puede comprobar', () => {
    expect(
      L.revisarLector(reto, { ...L.inicialLector(), fase: 'listo', revisarVoz: true }).espera,
    ).toBe(true)
  })
})
