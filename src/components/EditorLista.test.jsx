// @vitest-environment happy-dom
import { act, useState } from 'react'
import { afterEach, describe, expect, it } from 'vitest'
import { cleanup, render } from '../test/domTesting.js'
import EditorLista from './EditorLista.jsx'
import { editarEstudiante } from '../lib/editarLista.js'

afterEach(() => cleanup())

const CURSOS = [
  { id: 'g1', label: '3° A', grade: '3', parallel: 'A', level: 'Primaria', shift: 'MAÑANA', students: [
    { name: 'CHOQUE ANA', rude: '123' },
    { name: 'MAMANI QUISPE JUAN', rude: '' },
  ] },
  { id: 'g2', label: '3° B', grade: '3', parallel: 'B', level: 'Primaria', shift: 'MAÑANA', students: [
    { name: 'FLORES LUIS', rude: '' },
  ] },
]

const estado = {}
function Envoltorio() {
  const [data, setData] = useState({ groups: CURSOS })
  const [abierto, setAbierto] = useState('g1')
  Object.assign(estado, { data, abierto })
  if (!abierto) return null
  return (
    <EditorLista
      abierto
      onCerrar={() => setAbierto(null)}
      curso={data.groups.find((g) => g.id === abierto)}
      cursos={data.groups}
      onCambiarCurso={setAbierto}
      // Como el cuaderno: todos los cambios a la vez, sobre la lista de ahora.
      onEditar={(lista) => {
        let r = { data, marcas: {}, notas: {} }
        for (const [indice, cambios] of lista) r = editarEstudiante(r, { cursoId: abierto, indice, cambios })
        setData(r.data)
        return r
      }}
      onAgregar={() => true}
      onQuitar={() => {}}
      onCorregirCurso={() => {}}
    />
  )
}

const campo = (etiqueta) => document.querySelector(`[aria-label="${etiqueta}"]`)
function escribir(input, valor) {
  act(() => {
    Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set.call(input, valor)
    input.dispatchEvent(new Event('input', { bubbles: true }))
  })
}
const nombres = (id = 'g1') => estado.data.groups.find((g) => g.id === id).students.map((s) => s.name)
const boton = (texto) => [...document.querySelectorAll('button')].find((b) => b.textContent.trim() === texto)

describe('corregir la lista', () => {
  it('lo escrito se guarda al cerrar aunque no se haya salido de la casilla', () => {
    render(<Envoltorio />)
    escribir(campo('Nombre del estudiante 2'), 'Mamani Quispe Juan Carlos')
    expect(boton('Guardar y cerrar')).toBeTruthy()
    act(() => boton('Guardar y cerrar').click())
    expect(estado.abierto).toBe(null)
    expect(nombres()).toEqual(['CHOQUE ANA', 'MAMANI QUISPE JUAN CARLOS'])
  })

  it('cerrar con la ✕ también guarda', () => {
    render(<Envoltorio />)
    escribir(campo('Nombre del estudiante 1'), 'CHOQUE APAZA ANA')
    act(() => campo('Cerrar').click())
    expect(nombres()).toEqual(['CHOQUE APAZA ANA', 'MAMANI QUISPE JUAN'])
  })

  it('varios nombres corregidos a la vez se guardan todos', () => {
    render(<Envoltorio />)
    escribir(campo('Nombre del estudiante 1'), 'CHOQUE APAZA ANA')
    escribir(campo('Nombre del estudiante 2'), 'MAMANI QUISPE JUAN CARLOS')
    escribir(campo('RUDE del estudiante 2'), '999')
    act(() => boton('Guardar y cerrar').click())
    expect(nombres()).toEqual(['CHOQUE APAZA ANA', 'MAMANI QUISPE JUAN CARLOS'])
    expect(estado.data.groups[0].students[1].rude).toBe('999')
  })

  it('Enter guarda el nombre y la casilla muestra lo corregido', () => {
    render(<Envoltorio />)
    const input = campo('Nombre del estudiante 2')
    escribir(input, 'MAMANI QUISPE JUAN CARLOS')
    act(() => input.dispatchEvent(new KeyboardEvent('keydown', { key: 'Enter', bubbles: true })))
    expect(nombres()[1]).toBe('MAMANI QUISPE JUAN CARLOS')
    expect(campo('Nombre del estudiante 2').value).toBe('MAMANI QUISPE JUAN CARLOS')
  })

  it('se cambia de curso sin salir, y lo escrito en el primero se guarda', () => {
    render(<Envoltorio />)
    escribir(campo('Nombre del estudiante 1'), 'CHOQUE APAZA ANA')
    const select = campo('Curso cuya lista corriges')
    act(() => {
      select.value = 'g2'
      select.dispatchEvent(new Event('change', { bubbles: true }))
    })
    expect(nombres()[0]).toBe('CHOQUE APAZA ANA')
    expect(campo('Nombre del estudiante 1').value).toBe('FLORES LUIS')
  })
})
