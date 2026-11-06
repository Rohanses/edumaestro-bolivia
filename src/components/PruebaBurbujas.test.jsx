// @vitest-environment happy-dom
import { useState } from 'react'
import { afterEach, describe, expect, it } from 'vitest'
import { cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import PruebaBurbujas from './PruebaBurbujas.jsx'
import { crearPrueba, guardarLectura } from '../lib/pruebasBurbujas.js'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'

afterEach(cleanup)

const curso = {
  id: 'c1',
  label: '5° A',
  grade: '5',
  parallel: 'A',
  students: [{ name: 'ANA PEREZ', rude: '111' }],
}

function Envoltura({ inicial, lecturasIniciales = {}, notasIniciales = {} }) {
  const [trabajos, setTrabajos] = useState(inicial)
  const [notas, setNotas] = useState(notasIniciales)
  const [lecturas, setLecturas] = useState(lecturasIniciales)
  return (
    <PruebaBurbujas
      abierto
      onCerrar={() => {}}
      curso={curso}
      trabajo={trabajos.c1[0]}
      trabajos={trabajos}
      onTrabajos={setTrabajos}
      notas={notas}
      onNotas={setNotas}
      lecturas={lecturas}
      onLecturas={setLecturas}
      config={{}}
    />
  )
}

describe('la prueba con hoja de burbujas', () => {
  it('no deja pasar a imprimir hasta que cada pregunta tenga su clave', () => {
    const { trabajos } = crearPrueba({}, 'c1', {
      titulo: 'Fracciones',
      fecha: '2026-10-14',
      preguntas: 2,
    })
    render(<Envoltura inicial={trabajos} />)
    expect(screen.getByText('Falta marcar la respuesta de alguna pregunta').disabled).toBe(true)
    const [b1] = document.querySelectorAll('[aria-label="Respuesta correcta de la 1"] button')
    const d2 = document.querySelectorAll('[aria-label="Respuesta correcta de la 2"] button')[3]
    fireEvent.click(b1)
    fireEvent.click(d2)
    expect(screen.getByText('Clave lista → imprimir').disabled).toBe(false)
  })

  it('en resultados muestra la nota y deja corregir una burbuja mal leída', () => {
    const { trabajos } = crearPrueba({}, 'c1', {
      titulo: 'Fracciones',
      fecha: '2026-10-14',
      preguntas: 2,
    })
    trabajos.c1[0].prueba.preguntas[0].correcta = 0
    trabajos.c1[0].prueba.preguntas[1].correcta = 1
    const clave = claveEstudiante(curso.students[0], curso)
    const leida = guardarLectura(
      { trabajos, notas: {}, lecturas: {} },
      'c1',
      trabajos.c1[0].id,
      clave,
      [0, 2],
    )
    render(
      <Envoltura
        inicial={trabajos}
        lecturasIniciales={leida.lecturas}
        notasIniciales={leida.notas}
      />,
    )
    fireEvent.click(screen.getByText('4. Resultados (1)'))
    expect(document.body.textContent).toMatch(/1\/2/)
    fireEvent.click(screen.getByText('ANA PEREZ'))
    // La cámara leyó C en la 2; el maestro ve que era B y la corrige.
    const fila2 = [...document.querySelectorAll('button[aria-pressed]')].filter(
      (b) => b.textContent === 'B',
    )[1]
    fireEvent.click(fila2)
    expect(document.body.textContent).toMatch(/2\/2/)
  })
})
