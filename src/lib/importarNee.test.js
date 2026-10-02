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
    // Ley 223: mental o psíquica, y múltiple cuando son dos (02-10-2026).
    ['Discapacidad psicológica y motora', 'Discapacidad', 'Múltiple'],
    ['discapacidad múltiple', 'Discapacidad', 'Múltiple'],
    ['discapacidad psíquica', 'Discapacidad', 'Mental o psíquica'],
    ['retraso psicomotor', 'Discapacidad', 'Física o motora'],
    ['retraso mental leve', 'Discapacidad', 'Intelectual'],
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

describe('una lista en tabla, como las que manda la dirección en PDF', () => {
  // Nombres inventados: los de la lista real del usuario no entran al repositorio.
  const tabla = [
    'Lista de estudiantes con discapacidad y dificultades de aprendizaje',
    'N.º Curso Estudiante Diagnóstico o dificultad reportada Certificación o respaldo',
    '1 4.º A Pérez Soliz Maicol Grado leve. Discapacidad intelectual y Certificado IDAI',
    'psicológica.',
    '2 4.º B Ticona Ruiz Esequiel Dificultad de aprendizaje. Certificado IDAI 2024',
    '3 4.º B Flores Kevin Dificultad de aprendizaje. Autismo tipo 1, déficit de',
    'atención en tratamiento.',
    'Lista de estudiantes con problemas de aprendizaje',
    'Lista independiente según el dictado.',
    'N.º Curso Estudiante Observaciones',
    '1 4.º A Peres Maicol Corroborar nombre completo.',
    '2 5.º A Rojas Brayan',
  ].join('\n')
  const grupos = [
    curso('a4', '4', 'A', [['PEREZ SOLIZ MAYCOL']]),
    curso('b4', '4', 'B', [
      ['TICONA RUIZ EZEQUIEL'],
      ['FLORES CHOQUE KEVIN'],
      ['FLORES MAMANI KEVIN'],
    ]),
    curso('a5', '5', 'A', [['ROJAS LIMA BRAYAN']]),
  ]

  it('lee cada fila aunque ocupe varios renglones, con «4.º A» y la necesidad del título', () => {
    const filas = leerLista(tabla)
    expect(filas.map((f) => [f.grado, f.paralelo, f.nombre])).toEqual([
      ['4', 'A', 'PEREZ SOLIZ MAICOL'],
      ['4', 'B', 'TICONA RUIZ ESEQUIEL'],
      ['4', 'B', 'FLORES KEVIN'],
      ['4', 'A', 'PERES MAICOL'],
      ['5', 'A', 'ROJAS BRAYAN'],
    ])
    expect(filas[0].necesidad).toEqual({ tipo: 'Discapacidad', subtipo: 'Intelectual' })
    expect(filas[1].necesidad).toEqual({ tipo: 'Dificultad de aprendizaje', subtipo: 'General' })
    expect(filas[2].necesidad.tipo).toBe('TEA') // autismo antes que déficit de atención
    expect(filas[4].necesidad).toEqual({ tipo: 'Dificultad de aprendizaje', subtipo: 'General' })
  })

  it('con el nombre mal escrito, propone al MÁS PARECIDO de su curso; el repetido se marca una vez', () => {
    const r = emparejar(leerLista(tabla), { grupos, claveDe })
    expect(r[0]).toMatchObject({ eleccion: { nombre: 'PEREZ SOLIZ MAYCOL' } })
    expect(r[1]).toMatchObject({ eleccion: { nombre: 'TICONA RUIZ EZEQUIEL' } }) // Esequiel → Ezequiel
    // Dos «Flores … Kevin» igual de parecidos: no se elige por el maestro.
    expect(r[2]).toMatchObject({ estado: 'dudoso', eleccion: null })
    expect(r[2].opciones).toHaveLength(2)
    expect(r[3].estado).toBe('repetido') // «Peres Maicol» es el mismo de la fila 1
    expect(r[4]).toMatchObject({ eleccion: { nombre: 'ROJAS LIMA BRAYAN' } })
    const { marcados } = aplicar({}, r)
    expect(marcados).toBe(3)
  })

  it('reconoce «dificultad de aprendizaje» con sus espacios (antes sólo la escrita junta)', () => {
    expect(reconocerNecesidad('Dificultad de aprendizaje.')).toEqual({
      tipo: 'Dificultad de aprendizaje',
      subtipo: 'General',
    })
    expect(reconocerNecesidad('problemas de aprendizaje')?.tipo).toBe('Dificultad de aprendizaje')
  })
})

describe('fuera de su curso', () => {
  it('si en su curso no hay nadie parecido, muestra los de otros cursos pero no elige', () => {
    const grupos = [
      curso('a4', '4', 'A', [['PEREZ LUNA ANA']]),
      curso('b4', '4', 'B', [['QUISPE ROJAS EVA']]),
    ]
    const [r] = emparejar(leerLista('Quispe Rojas Eva, 4.º A, TDAH'), { grupos, claveDe })
    expect(r).toMatchObject({ estado: 'dudoso', fueraDeSuCurso: true, eleccion: null })
    expect(r.opciones[0].nombre).toBe('QUISPE ROJAS EVA')
  })
})
