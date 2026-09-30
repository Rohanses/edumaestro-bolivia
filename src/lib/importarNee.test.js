import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { aplicar, emparejar, leerLinea, leerLista, reconocerNecesidad } from './importarNee.js'

const curso = (id, grade, parallel, nombres) => ({
  id,
  label: `Primaria ${grade}° ${parallel}`,
  grade,
  parallel,
  students: nombres.map(([name, rude = '']) => ({ name, rude })),
})
const grupos = [
  curso('c5a', '5', 'A', [
    ['APAZA MAMANI ANA LUCÍA', '8098000120150001'],
    ['BLANCO ROJAS LUIS'],
    ['QUISPE CHOQUE JUAN'],
  ]),
  curso('c5b', '5', 'B', [['QUISPE CHOQUE JUAN CARLOS'], ['ÑUFLO TICONA EVA']]),
  curso('c6a', '6', 'A', [['MAMANI PÉREZ ROSA']]),
]
const claveDe = claveEstudiante

describe('reconoce la necesidad como la escribe una dirección', () => {
  it.each([
    ['baja visión', 'Discapacidad', 'Visual'],
    ['Discapacidad auditiva (hipoacusia)', 'Discapacidad', 'Auditiva'],
    ['Síndrome de Down', 'Discapacidad', 'Intelectual'],
    ['usa silla de ruedas', 'Discapacidad', 'Física o motora'],
    ['Trastorno del espectro autista', 'TEA', ''],
    ['TDAH', 'TDAH', ''],
    ['dislexia', 'Dificultad de aprendizaje', 'Dislexia'],
    ['altas capacidades', 'Talento extraordinario', ''],
  ])('«%s»', (texto, tipo, subtipo) => {
    expect(reconocerNecesidad(texto)).toEqual({ tipo, subtipo })
  })
  it('sin necesidad, null', () => expect(reconocerNecesidad('APAZA ANA')).toBeNull())
})

describe('lee cada línea en cualquier orden y formato', () => {
  it('pegada de Excel (tabuladores)', () => {
    expect(leerLinea('1\tAPAZA MAMANI ANA LUCIA\t5° A\tDiscapacidad visual')).toMatchObject({
      nombre: 'APAZA MAMANI ANA LUCIA',
      grado: '5',
      paralelo: 'A',
      necesidad: { tipo: 'Discapacidad', subtipo: 'Visual' },
    })
  })
  it('texto libre con la necesidad primero y el curso escrito', () => {
    expect(leerLinea('Discapacidad auditiva - Blanco Rojas Luis, quinto A')).toMatchObject({
      nombre: 'BLANCO ROJAS LUIS',
      grado: '5',
      paralelo: 'A',
      necesidad: { subtipo: 'Auditiva' },
    })
  })
  it('un título de curso vale para los de abajo', () => {
    const filas = leerLista(
      'LISTA DE ESTUDIANTES CON DISCAPACIDAD\nQUINTO B\nÑuflo Ticona Eva - TEA\n\nSEXTO A\nRosa Mamani: dislexia',
    )
    expect(filas.map((f) => [f.nombre, f.grado, f.paralelo])).toEqual([
      ['NUFLO TICONA EVA', '5', 'B'],
      ['ROSA MAMANI', '6', 'A'],
    ])
  })
})

describe('encuentra a cada uno en su curso', () => {
  it('por el nombre en otro orden, dentro de su curso', () => {
    const [r] = emparejar(leerLista('Ana Apaza, 5° A, baja visión'), { grupos, claveDe })
    expect(r).toMatchObject({
      estado: 'ok',
      eleccion: { cursoId: 'c5a', nombre: 'APAZA MAMANI ANA LUCÍA' },
    })
  })

  it('por RUDE aunque el nombre esté mal escrito', () => {
    const [r] = emparejar(leerLista('APASA ANITA 8098000120150001 sorda'), { grupos, claveDe })
    expect(r).toMatchObject({ estado: 'ok', eleccion: { cursoId: 'c5a' } })
  })

  it('dos que casan igual quedan dudosos; sin curso busca en todos', () => {
    const [r] = emparejar(leerLista('Quispe Choque Juan - TDAH'), { grupos, claveDe })
    expect(r.estado).toBe('dudoso')
    expect(r.opciones.map((o) => o.cursoId).sort()).toEqual(['c5a', 'c5b'])
    const [conCurso] = emparejar(leerLista('Quispe Choque Juan, 5° B, TDAH'), { grupos, claveDe })
    expect(conCurso).toMatchObject({ estado: 'ok', eleccion: { cursoId: 'c5b' } })
  })

  it('quien no está en ningún curso queda «no encontrado»', () => {
    const [r] = emparejar(leerLista('Gutiérrez Flores Pedro, 5° A, autismo'), { grupos, claveDe })
    expect(r.estado).toBe('no')
  })
})

describe('marca en el cuaderno sólo lo confirmado', () => {
  it('pone la necesidad sin borrar apoyos ni seguimiento, y el alcance elegido', () => {
    const ana = claveDe(grupos[0].students[0], grupos[0])
    const antes = {
      c5a: { [ana]: { tipo: 'Otro', apoyo: 'Se sienta adelante', seguimiento: { x: 1 } } },
    }
    const emp = emparejar(leerLista('Ana Apaza, 5° A, baja visión\nQuispe Choque Juan, TDAH'), {
      grupos,
      claveDe,
    })
    const { nee, marcados } = aplicar(antes, emp, { alcance: 'acceso' })
    expect(marcados).toBe(1) // el dudoso sin elegir no se marca
    expect(nee.c5a[ana]).toMatchObject({
      tipo: 'Discapacidad',
      subtipo: 'Visual',
      apoyo: 'Se sienta adelante',
      alcance: 'acceso',
      seguimiento: { x: 1 },
    })
  })
})

describe('paralelos de cualquier letra', () => {
  it('«3° Y» también es un curso', () => {
    expect(leerLinea('Choque Luis, 3° Y, autismo')).toMatchObject({ grado: '3', paralelo: 'Y' })
  })
})
