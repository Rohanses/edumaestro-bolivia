// @vitest-environment happy-dom
import { afterEach, describe, expect, it } from 'vitest'
import { useState } from 'react'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import ClasesExtra from './ClasesExtra.jsx'

afterEach(cleanup)

const cursos = [
  { id: 'a', label: '6.º A', students: [{ name: 'APAZA, JUAN' }, { name: 'CHOQUE, ANA' }] },
  { id: 'b', label: '6.º B', students: [{ name: 'MAMANI, LUIS' }] },
]
const claveDe = (s) => `N:${s.name}`

function ConEstado({ inicial = {}, onCambio = () => {} }) {
  const [todas, setTodas] = useState(inicial)
  return (
    <ClasesExtra
      abierto
      cursos={cursos}
      clasesExtra={todas}
      claveDe={claveDe}
      hoy="2026-11-21"
      maestro="Prof. Rohanses"
      area="Educación Física"
      onCambiar={(f) =>
        setTodas((t) => {
          const n = f(t)
          onCambio(n)
          return n
        })
      }
    />
  )
}

describe('clase extra fuera de horario', () => {
  it('sin curso ni motivo no se guarda y dice qué falta', () => {
    render(<ConEstado />)
    fireEvent.click(screen.getByRole('button', { name: 'Guardar' }))
    expect(screen.getByText('Elige al menos un curso.')).toBeTruthy()
  })

  it('se crea un sábado, se pasa lista y «No vino» no es falta', () => {
    let ultimo = {}
    render(<ConEstado onCambio={(t) => (ultimo = t)} />)
    fireEvent.click(screen.getByRole('button', { name: '6.º A' }))
    fireEvent.click(screen.getByRole('button', { name: 'Demostración final' }))
    // El aviso a las familias aparece cuando ya está completo.
    expect(screen.getByText(/Avisar a las familias por WhatsApp/)).toBeTruthy()
    fireEvent.click(screen.getByRole('button', { name: 'Guardar' }))
    expect(screen.getByText(/«No vino» no es falta/)).toBeTruthy()
    fireEvent.click(screen.getAllByRole('button', { name: 'Vino' })[0])
    fireEvent.click(screen.getByRole('button', { name: 'Los demás no vinieron' }))
    const [clase] = Object.values(ultimo)
    expect(clase.fecha).toBe('2026-11-21')
    expect(clase.marcas.a).toEqual({ 'N:APAZA, JUAN': 'A', 'N:CHOQUE, ANA': 'N' })
    expect(screen.getByText(/1 de 2 vinieron/)).toBeTruthy()
  })

  it('«¿Cómo fue?» se guarda en la clase', () => {
    let ultimo = {}
    const inicial = {
      x: { id: 'x', fecha: '2026-11-21', desde: '09:00', hasta: '11:00', cursos: ['a'], motivo: 'ensayo', detalle: '', lugar: '', poa: false, marcas: {}, comoFue: null },
    }
    render(<ConEstado inicial={inicial} onCambio={(t) => (ultimo = t)} />)
    fireEvent.click(screen.getByRole('button', { name: '¿Cómo fue?' }))
    fireEvent.click(screen.getByRole('button', { name: /Muy bien/ }))
    fireEvent.click(screen.getByRole('button', { name: 'Ensayo general' }))
    fireEvent.click(screen.getByRole('button', { name: 'Guardar' }))
    expect(ultimo.x.comoFue).toMatchObject({ salio: 'muy-bien', hecho: ['Ensayo general'] })
  })
})

describe('eventos del POA del colegio', () => {
  it('elegir un evento del POA lo marca como evento autorizado (Art. 53)', () => {
    let ultimo = {}
    function ConPoa() {
      const [todas, setTodas] = useState({})
      return (
        <ClasesExtra
          abierto
          cursos={cursos}
          clasesExtra={todas}
          claveDe={claveDe}
          hoy="2027-08-14"
          eventosPoa={[{ nombre: 'Feria de matemática', desde: 8, hasta: 8 }]}
          onCambiar={(f) =>
            setTodas((t) => {
              ultimo = f(t)
              return ultimo
            })
          }
        />
      )
    }
    render(<ConPoa />)
    fireEvent.click(screen.getByRole('button', { name: '6.º A' }))
    fireEvent.click(screen.getByRole('button', { name: 'Feria de matemática' }))
    fireEvent.click(screen.getByRole('button', { name: 'Guardar' }))
    const [clase] = Object.values(ultimo)
    expect(clase.motivo).toBe('evento')
    expect(clase.detalle).toBe('Feria de matemática')
    expect(clase.poa).toBe(true)
  })

  it('sin POA no aparece la pregunta', () => {
    render(<ConEstado />)
    expect(screen.queryByText(/evento del POA de tu colegio/)).toBeNull()
  })
})
