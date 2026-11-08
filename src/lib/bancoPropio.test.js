import { describe, expect, it } from 'vitest'
import { agregarDelBanco, buscarEnBanco, preguntasDelCuaderno } from './bancoPropio.js'
import { TIPOS } from './hojaRespuestas.js'

const q = (texto, correcta = 0, extra = {}) => ({
  texto,
  opciones: ['1', '2', '3', '4'],
  correcta,
  ...extra,
})
const vacia = () => ({ texto: '', opciones: ['', '', '', ''], correcta: null })
const prueba = (id, fecha, preguntas, grupo) => ({
  id,
  fecha,
  titulo: `P ${id}`,
  prueba: { opciones: 4, grupo, preguntas },
})

describe('el banco propio: las preguntas que ya escribió el maestro', () => {
  const trabajos = {
    a: [
      prueba('p1', '2026-10-01', [q('¿Cuánto es 2 + 2?'), vacia()]),
      { id: 't', titulo: 'Tarea' },
    ],
    b: [
      // La misma prueba en otro paralelo: sus preguntas cuentan una vez.
      prueba('p2', '2026-10-01', [q('¿Cuánto es 2 + 2?')], 'g'),
      prueba('p3', '2026-11-05', [q('Fracción equivalente a un medio', 1, { anulada: 'quitar' })]),
    ],
  }
  const cursos = [
    { id: 'a', label: '4.° A' },
    { id: 'b', label: '4.° B' },
  ]

  it('junta las preguntas con texto, sin repetidas, la más reciente primero', () => {
    const lista = preguntasDelCuaderno({ trabajos, cursos })
    expect(lista.map((e) => e.pregunta.texto)).toEqual([
      'Fracción equivalente a un medio',
      '¿Cuánto es 2 + 2?',
    ])
    expect(lista[0]).toMatchObject({ titulo: 'P p3', curso: '4.° B', fecha: '2026-11-05' })
    // La anulación era de aquella prueba, no de la pregunta.
    expect(lista[0].pregunta.anulada).toBeUndefined()
  })

  it('no ofrece las preguntas de la misma prueba que se está editando', () => {
    expect(preguntasDelCuaderno({ trabajos, cursos, excluir: 'p3' })).toHaveLength(1)
  })

  it('busca sin tildes por palabras', () => {
    const lista = preguntasDelCuaderno({ trabajos, cursos })
    expect(buscarEnBanco(lista, 'fraccion medio')).toHaveLength(1)
    expect(buscarEnBanco(lista, '')).toHaveLength(2)
  })

  it('pone las elegidas primero en las preguntas vacías y después al final', () => {
    const lista = preguntasDelCuaderno({ trabajos, cursos })
    const base = { opciones: 4, preguntas: [q('Ya escrita'), vacia()] }
    const { prueba: nueva, puestas } = agregarDelBanco(base, lista)
    expect(puestas).toBe(2)
    expect(nueva.preguntas.map((p) => p.texto)).toEqual([
      'Ya escrita',
      'Fracción equivalente a un medio',
      '¿Cuánto es 2 + 2?',
    ])
    // Es una copia: cambiar la nueva no cambia la de la otra prueba.
    nueva.preguntas[1].opciones[0] = 'X'
    expect(trabajos.b[1].prueba.preguntas[0].opciones[0]).toBe('1')
  })

  it('una numérica vacía (sin respuesta) también se llena', () => {
    const base = {
      opciones: 4,
      preguntas: [{ tipo: TIPOS.NUMERICA, texto: '', opciones: [], correcta: '' }],
    }
    const { prueba: nueva } = agregarDelBanco(base, [{ pregunta: q('Hola') }])
    expect(nueva.preguntas).toHaveLength(1)
    expect(nueva.preguntas[0].texto).toBe('Hola')
  })
})
