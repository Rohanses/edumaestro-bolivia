// @vitest-environment happy-dom
import { useState } from 'react'
import { afterEach, describe, expect, it } from 'vitest'
import { act, cleanup, fireEvent, render, screen } from '../test/domTesting.js'
import PruebaBurbujas from './PruebaBurbujas.jsx'
import { crearPrueba, guardarLectura } from '../lib/pruebasBurbujas.js'
import { claveEstudiante } from '../lib/asistenciaCuaderno.js'

// El banco de preguntas se carga aparte (import dinámico): en CI tarda más de
// 50 ms, sobre todo el de Educación Física con dibujos. Se espera a que las
// preguntas lleguen, no un tiempo fijo.
async function hastaQueLleguenLasPreguntas(limiteMs = 5000) {
  const inicio = Date.now()
  const llegaron = () =>
    document.querySelector('textarea[aria-label^="Pregunta "]')?.value?.length > 0
  while (!llegaron() && Date.now() - inicio < limiteMs) {
    await new Promise((r) => setTimeout(r, 20))
  }
}

afterEach(cleanup)

const curso = {
  id: 'c1',
  label: '5° A',
  grade: '5',
  parallel: 'A',
  students: [{ name: 'ANA PEREZ', rude: '111' }],
}

function Envoltura({
  inicial,
  lecturasIniciales = {},
  notasIniciales = {},
  tema = null,
  elCurso = curso,
  area = '',
}) {
  const [trabajos, setTrabajos] = useState(inicial)
  const [notas, setNotas] = useState(notasIniciales)
  const [lecturas, setLecturas] = useState(lecturasIniciales)
  return (
    <PruebaBurbujas
      abierto
      onCerrar={() => {}}
      curso={elCurso}
      trabajo={trabajos.c1[0]}
      trabajos={trabajos}
      onTrabajos={setTrabajos}
      notas={notas}
      onNotas={setNotas}
      lecturas={lecturas}
      onLecturas={setLecturas}
      config={{}}
      tema={tema}
      area={area}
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

  it('muestra qué contenidos y criterios del PDC evalúa la prueba', () => {
    const { trabajos } = crearPrueba({}, 'c1', {
      titulo: 'Fracciones',
      fecha: '2026-10-14',
      preguntas: 2,
    })
    const tema = {
      num: 2,
      semana: 3,
      contenidos: [{ semana: 1, titulo: 'Fracciones equivalentes', descripcion: '' }],
      criterios: ['Identifica fracciones equivalentes'],
    }
    render(<Envoltura inicial={trabajos} tema={tema} />)
    const caja = document.querySelector('[aria-label="Lo que evalúa esta prueba"]')
    expect(caja.textContent).toMatch(/PDC 2, hasta la semana 3/)
    expect(caja.textContent).toMatch(/Fracciones equivalentes/)
    expect(caja.textContent).toMatch(/Identifica fracciones equivalentes/)
  })

  it('en Matemática 4.° pone preguntas del banco según el PDC, listas para editar', async () => {
    const { trabajos } = crearPrueba({}, 'c1', {
      titulo: 'Números',
      fecha: '2026-03-16',
      preguntas: 4,
    })
    const tema = {
      num: 1,
      semana: 2,
      contenidos: [
        { semana: 1, titulo: 'Números romanos hasta el mil', descripcion: '' },
        {
          semana: 2,
          titulo: 'Valor posicional: centena de mil y unidad de millón',
          descripcion: '',
        },
      ],
      criterios: [],
    }
    render(
      <Envoltura
        inicial={trabajos}
        tema={tema}
        area="Matemática"
        elCurso={{ ...curso, level: 'Primaria', grade: '4' }}
      />,
    )
    await act(async () => {
      fireEvent.click(screen.getByText('✨ Sugerir preguntas de estos contenidos'))
      await hastaQueLleguenLasPreguntas()
    })
    const textos = [...document.querySelectorAll('textarea[aria-label^="Pregunta "]')].map(
      (i) => i.value,
    )
    expect(textos).toEqual([
      '¿Qué número es XIV?',
      'En 58.347, ¿qué valor tiene la cifra 8?',
      '¿Cómo se escribe 49 en números romanos?',
      'En 304.612, ¿qué cifra está en la centena de mil?',
    ])
    // Con la clave marcada: ya se puede imprimir.
    expect(screen.getByText('Clave lista → imprimir').disabled).toBe(false)
  })

  it('en Educación Física 5.° trae preguntas con dibujo, y el dibujo se puede quitar', async () => {
    const { trabajos } = crearPrueba({}, 'c1', {
      titulo: 'Tenis',
      fecha: '2026-03-16',
      preguntas: 3,
    })
    const tema = {
      num: 1,
      semana: 1,
      contenidos: [
        { semana: 1, titulo: 'Tenis de mesa: el servicio reglamentario', descripcion: '' },
      ],
      criterios: [],
    }
    render(
      <Envoltura
        inicial={trabajos}
        tema={tema}
        area="Educación Física"
        elCurso={{ ...curso, level: 'Primaria', grade: '5' }}
      />,
    )
    await act(async () => {
      fireEvent.click(screen.getByText('✨ Sugerir preguntas de estos contenidos'))
      await hastaQueLleguenLasPreguntas()
    })
    const textos = [...document.querySelectorAll('textarea[aria-label^="Pregunta "]')].map(
      (i) => i.value,
    )
    expect(textos[0]).toBe('La paleta se toma como…')
    expect(textos[1]).toMatch(/^Mira el dibujo\./)
    expect(
      [...document.querySelectorAll('button')].filter((b) => b.textContent === 'Quitar dibujo'),
    ).toHaveLength(1)
    fireEvent.click(screen.getByText('Quitar dibujo'))
    expect(screen.queryByText('Quitar dibujo')).toBeNull()
  })

  it('sin banco para el área no ofrece sugerir', () => {
    const { trabajos } = crearPrueba({}, 'c1', { titulo: 'X', fecha: '2026-03-16', preguntas: 2 })
    const tema = { num: 1, semana: 1, contenidos: [{ titulo: 'El cuento' }], criterios: [] }
    render(<Envoltura inicial={trabajos} tema={tema} area="Comunicación y Lenguajes" />)
    expect(document.body.textContent).not.toMatch(/Sugerir preguntas/)
  })
})
