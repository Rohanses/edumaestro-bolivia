// @vitest-environment happy-dom
import { useState } from 'react'
import { afterEach, describe, expect, it } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import FichaNee from './FichaNee.jsx'
import HoyEnClase from './HoyEnClase.jsx'

afterEach(cleanup)

const plan = {
  porNumero: {
    1: {
      adaptaciones: {
        general: '',
        significativas: [
          { tipo: 'Discapacidad', subtipo: 'Visual', adaptacion: 'Material en letra grande' },
        ],
      },
    },
  },
  avance: [{ num: 1, semana: 1, fechas: ['2026-10-01'] }],
}

function Fila() {
  const [nee, setNee] = useState({
    c5: { ana: { tipo: 'Discapacidad', subtipo: 'Visual', apoyo: 'Se sienta adelante' } },
  })
  const [abierta, setAbierta] = useState(false)
  const n = nee.c5.ana
  return (
    <div>
      <FichaNee.Boton
        necesidad={n}
        nombre="APAZA ANA"
        abierta={abierta}
        onClick={() => setAbierta(!abierta)}
      />
      {abierta ? (
        <FichaNee.Panel
          necesidad={n}
          plan={plan}
          fecha="2026-10-01"
          nee={nee}
          onNee={setNee}
          cursoId="c5"
          clave="ana"
        />
      ) : null}
    </div>
  )
}

describe('el 🧩 en la clase', () => {
  it('se abre con los apoyos y la adaptación de hoy, y anota cómo le fue', () => {
    render(<Fila />)
    fireEvent.click(screen.getByRole('button', { name: /Adaptaciones de APAZA ANA/ }))
    expect(screen.getByText(/Se sienta adelante/)).toBeTruthy()
    expect(screen.getByText('Material en letra grande')).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: /Funcionó/ }))
    expect(screen.getByRole('button', { name: /Funcionó/ }).getAttribute('aria-pressed')).toBe(
      'true',
    )
    expect(screen.getByText(/En 1 clase anotada/)).toBeTruthy()
  })

  it('sin necesidad no aparece', () => {
    const { container } = render(<FichaNee.Boton necesidad={undefined} nombre="X" />)
    expect(container.textContent).toBe('')
  })

  it('«Hoy en clase» avisa quiénes necesitan su adaptación', () => {
    const curso = { id: 'c5', label: '5° A', students: [{ name: 'APAZA ANA' }] }
    render(
      <HoyEnClase
        items={[{ curso, clase: null, estado: 'sin-hora' }]}
        ahora={new Date(2026, 9, 1)}
        onPasarLista={() => {}}
        conNeeDe={() => [{ nombre: 'APAZA ANA', necesidad: 'Discapacidad · Visual' }]}
      />,
    )
    expect(screen.getByText(/Con adaptaciones: APAZA ANA \(Discapacidad · Visual\)/)).toBeTruthy()
  })
})
