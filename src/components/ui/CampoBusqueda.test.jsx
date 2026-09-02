// @vitest-environment happy-dom
import { afterEach, describe, expect, it, vi } from 'vitest'
import { useState } from 'react'
import { cleanup, fireEvent, render, screen } from '../../test/domTesting.js'
import CampoBusqueda from './CampoBusqueda.jsx'
import Resaltado from './Resaltado.jsx'
import { buscarEnCatalogo, terminosDe } from '../../lib/buscarTemas.js'

afterEach(cleanup)

const campo = () => document.querySelector('input[type="search"]')

describe('CampoBusqueda', () => {
  it('tiene nombre accesible aunque la etiqueta no se vea', () => {
    render(<CampoBusqueda valor="" onCambiar={() => {}} etiqueta="Buscar un tema" />)
    const input = campo()
    const label = document.querySelector(`label[for="${input.id}"]`)
    expect(label.textContent).toBe('Buscar un tema')
  })

  it('avisa de cada tecla', () => {
    const onCambiar = vi.fn()
    render(<CampoBusqueda valor="" onCambiar={onCambiar} />)
    fireEvent.change(campo(), { target: { value: 'fracciones' } })
    expect(onCambiar).toHaveBeenCalledWith('fracciones')
  })

  // La ✕ sólo aparece cuando hay algo que borrar: si estuviera siempre, sería un
  // botón que no hace nada.
  it('la ✕ borra, y no está cuando el campo está vacío', () => {
    const onCambiar = vi.fn()
    const { rerender } = render(<CampoBusqueda valor="" onCambiar={onCambiar} />)
    expect(screen.queryByRole('button', { name: 'Limpiar la búsqueda' })).toBeNull()

    rerender(<CampoBusqueda valor="algo" onCambiar={onCambiar} />)
    fireEvent.click(screen.getByRole('button', { name: 'Limpiar la búsqueda' }))
    expect(onCambiar).toHaveBeenCalledWith('')
  })

  // Escape borra la búsqueda, pero NO puede cerrar la ventana: el maestro
  // perdería los temas que llevaba elegidos.
  // El modal escucha Escape en el documento para cerrarse: así se comprueba
  // que el evento llega —o no— hasta él.
  const conEscuchaDelModal = (fn) => {
    const alModal = vi.fn()
    document.addEventListener('keydown', alModal)
    try {
      fn(alModal)
    } finally {
      document.removeEventListener('keydown', alModal)
    }
  }

  it('Escape borra la búsqueda sin dejar que el evento suba al modal', () => {
    const onCambiar = vi.fn()
    conEscuchaDelModal((alModal) => {
      render(<CampoBusqueda valor="fracciones" onCambiar={onCambiar} />)
      fireEvent.keyDown(campo(), { key: 'Escape' })
      expect(onCambiar).toHaveBeenCalledWith('')
      expect(alModal).not.toHaveBeenCalled()
    })
  })

  it('con el campo vacío, Escape sí sube (cerrar la ventana sigue funcionando)', () => {
    conEscuchaDelModal((alModal) => {
      render(<CampoBusqueda valor="" onCambiar={() => {}} />)
      fireEvent.keyDown(campo(), { key: 'Escape' })
      expect(alModal).toHaveBeenCalled()
    })
  })

  it('muestra cuántos resultados quedaron', () => {
    render(<CampoBusqueda valor="pac" onCambiar={() => {}} resultado="2 de 12 temas" />)
    expect(screen.getByText('2 de 12 temas')).toBeTruthy()
  })
})

describe('la lista filtrada, tal como la ve el maestro', () => {
  const CATALOGO = [
    { id: 1, titulo: 'La Guerra del Pacífico', descripcion: 'Pérdida del litoral.' },
    { id: 2, titulo: 'Fracciones propias', descripcion: 'Representación gráfica.' },
    { id: 3, titulo: 'Los recursos naturales', descripcion: 'Leyes de Exvinculación.' },
  ]

  function Lista() {
    const [busqueda, setBusqueda] = useState('')
    const { porTitulo, rescatados } = buscarEnCatalogo(CATALOGO, busqueda)
    const visibles = [...porTitulo, ...rescatados]
    const terminos = terminosDe(busqueda)
    return (
      <div>
        <CampoBusqueda valor={busqueda} onCambiar={setBusqueda} />
        <ul>
          {visibles.map((c) => (
            <li key={c.id}>
              <Resaltado texto={c.titulo} terminos={terminos} />
            </li>
          ))}
        </ul>
      </div>
    )
  }

  it('al escribir se queda sólo lo que corresponde, y se ve por qué', () => {
    const { container } = render(<Lista />)
    expect(container.querySelectorAll('li')).toHaveLength(3)

    fireEvent.change(campo(), { target: { value: 'fraccion' } })
    const items = container.querySelectorAll('li')
    expect(items).toHaveLength(1)
    expect(items[0].textContent).toBe('Fracciones propias')
    // Lo buscado queda marcado: es lo que explica por qué salió esa tarjeta.
    expect(container.querySelector('mark').textContent).toBe('Fraccion')
  })

  // La lista sale limpia por titulo, pero la palabra de la norma se rescata.
  it('rescata por la palabra de la norma, que vive en la descripción', () => {
    const { container } = render(<Lista />)
    fireEvent.change(campo(), { target: { value: 'exvinculacion' } })
    expect([...container.querySelectorAll('li')].map((l) => l.textContent)).toEqual([
      'Los recursos naturales',
    ])
  })
})
