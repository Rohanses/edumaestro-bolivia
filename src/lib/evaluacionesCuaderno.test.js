import { describe, expect, it } from 'vitest'
import {
  PAGINAS_UN_PDF,
  crearPruebaEnCursos,
  cursosDeEvaluacion,
  editarPruebaEnGrupo,
  evaluacionesDelCuaderno,
  filtrarEvaluaciones,
  gradosDe,
  hermanasDe,
  planDeImpresion,
  trimestreDe,
  usarEnOtroCurso,
} from './evaluacionesCuaderno.js'
import { crearPrueba, guardarLectura } from './pruebasBurbujas.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

const TRIMESTRES = [
  { id: 'trimestre-1', label: 'Trimestre 1', inicio: '2026-02-02', fin: '2026-05-08' },
  { id: 'trimestre-2', label: 'Trimestre 2', inicio: '2026-05-11', fin: '2026-08-31' },
  { id: 'trimestre-3', label: 'Trimestre 3', inicio: '2026-09-01', fin: '2026-12-02' },
]

const curso = (id, grade, parallel, n = 4) => ({
  id,
  level: 'primaria',
  grade,
  parallel,
  label: `${grade}° ${parallel}`,
  students: Array.from({ length: n }, (_, i) => ({ name: `Estudiante ${id}${i}`, rude: `${id}-${i}` })),
})
const A = curso('a', 3, 'A')
const B = curso('b', 3, 'B')
const C = curso('c', 5, 'A')
const CURSOS = [A, B, C]

const conClave = (prueba, correctas) => ({
  ...prueba,
  preguntas: prueba.preguntas.map((p, i) => ({ ...p, correcta: correctas[i] })),
})

describe('el trimestre de una prueba', () => {
  it('sale de la fecha', () => {
    expect(trimestreDe('2026-03-10', TRIMESTRES)).toBe('trimestre-1')
    expect(trimestreDe('2026-09-01', TRIMESTRES)).toBe('trimestre-3')
    expect(trimestreDe('2026-05-09', TRIMESTRES)).toBe(null) // fin de semana entre trimestres
    expect(trimestreDe('', TRIMESTRES)).toBe(null)
  })
})

describe('una prueba para varios paralelos', () => {
  it('crea un trabajo por curso, cada uno con su fecha, unidos por el grupo', () => {
    const r = crearPruebaEnCursos(
      {},
      [
        { cursoId: 'a', fecha: '2026-11-06' },
        { cursoId: 'b', fecha: '2026-11-09' },
      ],
      { titulo: 'Fracciones', preguntas: 5, opciones: 4 },
    )
    expect(r.creadas).toHaveLength(2)
    const ta = r.trabajos.a[0]
    const tb = r.trabajos.b[0]
    expect(ta.fecha).toBe('2026-11-06')
    expect(tb.fecha).toBe('2026-11-09')
    expect(ta.prueba.grupo).toBeTruthy()
    expect(ta.prueba.grupo).toBe(tb.prueba.grupo)
    expect(ta.id).not.toBe(tb.id)
    expect(hermanasDe(r.trabajos, 'a', ta.id)).toHaveLength(2)
  })

  it('una prueba de un solo curso no lleva grupo (igual que antes)', () => {
    const r = crearPruebaEnCursos({}, [{ cursoId: 'a', fecha: '2026-11-06' }], { titulo: 'X' })
    expect(r.trabajos.a[0].prueba.grupo).toBeUndefined()
  })

  it('sin nombre o sin cursos no crea nada', () => {
    expect(crearPruebaEnCursos({}, [{ cursoId: 'a', fecha: '2026-11-06' }], { titulo: ' ' })).toBe(null)
    expect(crearPruebaEnCursos({}, [], { titulo: 'X' })).toBe(null)
  })

  it('la clave cambia en todos los paralelos y recalcula las notas de cada uno', () => {
    const r = crearPruebaEnCursos(
      {},
      [
        { cursoId: 'a', fecha: '2026-11-06' },
        { cursoId: 'b', fecha: '2026-11-09' },
      ],
      { titulo: 'Fracciones', preguntas: 3, opciones: 4 },
    )
    const ta = r.trabajos.a[0]
    const tb = r.trabajos.b[0]
    let estado = { trabajos: r.trabajos, notas: {}, lecturas: {} }
    estado = { ...estado, ...editarPruebaEnGrupo(estado, 'a', ta.id, conClave(ta.prueba, [0, 1, 2])) }
    const claveB = claveEstudiante(B.students[0], B)
    const leido = guardarLectura(estado, 'b', tb.id, claveB, [0, 1, 3])
    estado = { ...estado, lecturas: leido.lecturas, notas: leido.notas }
    expect(estado.notas.b['2026-11-09'][claveB][`trabajo:${tb.id}`]).toBe(2)

    // Se corrige la clave desde 3.° A: la nota de 3.° B se recalcula sola.
    const corregida = conClave(estado.trabajos.a[0].prueba, [0, 1, 3])
    const fin = editarPruebaEnGrupo(estado, 'a', ta.id, corregida)
    expect(fin.trabajos.b[0].prueba.preguntas[2].correcta).toBe(3)
    expect(fin.trabajos.b[0].prueba.grupo).toBe(ta.prueba.grupo)
    expect(fin.notas.b['2026-11-09'][claveB][`trabajo:${tb.id}`]).toBe(3)
  })

  it('una prueba que ya existía se lleva a otro paralelo con su clave', () => {
    const { trabajos, id } = crearPrueba({}, 'a', { titulo: 'Vieja', fecha: '2026-10-01', preguntas: 2 })
    const conK = {
      ...trabajos,
      a: [{ ...trabajos.a[0], prueba: conClave(trabajos.a[0].prueba, [1, 0]) }],
    }
    const r = usarEnOtroCurso(conK, 'a', id, { cursoId: 'b', fecha: '2026-10-02' })
    const tb = r.trabajos.b[0]
    expect(tb.fecha).toBe('2026-10-02')
    expect(tb.titulo).toBe('Vieja')
    expect(tb.sobre).toBe(2)
    expect(tb.prueba.preguntas.map((p) => p.correcta)).toEqual([1, 0])
    expect(tb.prueba.grupo).toBe(r.trabajos.a[0].prueba.grupo)
    expect(usarEnOtroCurso(conK, 'a', id, { cursoId: 'a', fecha: '2026-10-02' })).toBe(null)
  })
})

describe('la lista de evaluaciones', () => {
  function cuaderno() {
    let t = crearPruebaEnCursos(
      {},
      [
        { cursoId: 'a', fecha: '2026-11-06' },
        { cursoId: 'b', fecha: '2026-11-06' },
      ],
      { titulo: 'Fracciones', preguntas: 4 },
    ).trabajos
    t = crearPrueba(t, 'c', { titulo: 'Lectura', fecha: '2026-04-10', preguntas: 30 }).trabajos
    // Una tarea común no es una evaluación.
    t = { ...t, c: [...t.c, { id: 'maq', titulo: 'Maqueta', fecha: '2026-11-01', dimension: 'hacer', medicion: 'entrega' }] }
    return t
  }

  it('junta los paralelos de la misma prueba y pone la más reciente primero', () => {
    const lista = evaluacionesDelCuaderno({ cursos: CURSOS, trabajos: cuaderno(), trimestres: TRIMESTRES })
    expect(lista.map((e) => e.titulo)).toEqual(['Fracciones', 'Lectura'])
    expect(lista[0].items.map((i) => i.curso.id)).toEqual(['a', 'b'])
    expect(lista[0].trimestres).toEqual(['trimestre-3'])
    expect(lista[0].paso).toBe('sin-clave')
    expect(cursosDeEvaluacion(lista[0])).toBe('3° A y B')
    expect(cursosDeEvaluacion(lista[1])).toBe('5° A')
  })

  it('filtra por trimestre y por curso', () => {
    const lista = evaluacionesDelCuaderno({ cursos: CURSOS, trabajos: cuaderno(), trimestres: TRIMESTRES })
    expect(filtrarEvaluaciones(lista, { trimestreId: 'trimestre-1' }).map((e) => e.titulo)).toEqual(['Lectura'])
    const soloB = filtrarEvaluaciones(lista, { cursoIds: ['b'] })
    expect(soloB).toHaveLength(1)
    expect(soloB[0].items.map((i) => i.curso.id)).toEqual(['b'])
    expect(filtrarEvaluaciones(lista, { trimestreId: 'trimestre-2' })).toEqual([])
  })

  it('agrupa los cursos por grado', () => {
    expect(gradosDe(CURSOS).map((g) => [g.etiqueta, g.cursos.length])).toEqual([
      ['3°', 2],
      ['5°', 1],
    ])
  })
})

describe('lo que se imprime', () => {
  const lista = () => {
    let t = crearPruebaEnCursos(
      {},
      [
        { cursoId: 'a', fecha: '2026-11-06' },
        { cursoId: 'b', fecha: '2026-11-06' },
      ],
      { titulo: 'Fracciones', preguntas: 10 },
    ).trabajos
    // Con preguntas escritas, para que haya cuestionario.
    t = {
      ...t,
      a: t.a.map((x) => ({ ...x, prueba: { ...x.prueba, preguntas: x.prueba.preguntas.map((p) => ({ ...p, texto: '¿?' })) } })),
    }
    return evaluacionesDelCuaderno({ cursos: CURSOS, trabajos: t, trimestres: TRIMESTRES })
  }

  it('hojas por curso, y el cuestionario y la clave una sola vez por prueba', () => {
    const plan = planDeImpresion(lista(), { hojas: true, cuestionario: true, clave: true })
    expect(plan.porCurso.map((c) => c.curso.id)).toEqual(['a', 'b'])
    // 4 estudiantes en media carta: 2 páginas por curso.
    expect(plan.porCurso.map((c) => c.paginas)).toEqual([2, 2])
    expect(plan.porPrueba).toHaveLength(1)
    expect(plan.porPrueba[0]).toMatchObject({ cuestionario: true, clave: true })
    // 4 de hojas + 2 separadores + 2 de cuestionario (10 preguntas) + 1 clave
    expect(plan.paginas).toBe(9)
    expect(plan.enZip).toBe(false)
  })

  it('sin nada elegido no hay páginas', () => {
    expect(planDeImpresion(lista(), {}).paginas).toBe(0)
  })

  it('muy grande para un PDF: va en .zip, un PDF por curso', () => {
    const grandes = [curso('x', 4, 'A', 70), curso('y', 4, 'B', 70)]
    const t = crearPruebaEnCursos(
      {},
      [
        { cursoId: 'x', fecha: '2026-11-06' },
        { cursoId: 'y', fecha: '2026-11-06' },
      ],
      { titulo: 'Larga', preguntas: 60 },
    ).trabajos
    const l = evaluacionesDelCuaderno({ cursos: grandes, trabajos: t, trimestres: TRIMESTRES })
    const plan = planDeImpresion(l, { hojas: true })
    expect(plan.paginas).toBeGreaterThan(PAGINAS_UN_PDF)
    expect(plan.enZip).toBe(true)
  })
})

describe('parte 2: anular preguntas, discriminación y todo el grado', async () => {
  const { ANULADA, analisisPorPregunta, corregir, lecturaDiscriminacion } = await import('./hojaRespuestas.js')
  const { anularPregunta, claveCompleta, editarPrueba } = await import('./pruebasBurbujas.js')
  const { comparacionDeParalelos } = await import('./evaluacionesCuaderno.js')
  const preguntas = [0, 1, 2, 3].map((c) => ({ opciones: ['', '', '', ''], correcta: c, texto: '' }))

  it('«quitar» saca la pregunta de la cuenta; «todos» la da por buena a todos', () => {
    const quitada = preguntas.map((p, i) => (i === 3 ? { ...p, anulada: ANULADA.QUITAR } : p))
    expect(corregir(quitada, [0, 1, 2, 0])).toMatchObject({ aciertos: 3, total: 3 })
    const todos = preguntas.map((p, i) => (i === 3 ? { ...p, anulada: ANULADA.TODOS } : p))
    expect(corregir(todos, [0, 1, 2, null])).toMatchObject({ aciertos: 4, total: 4 })
  })

  it('anular recalcula la nota guardada y el «sobre» del trabajo', () => {
    const { trabajos, id } = crearPrueba({}, 'a', { titulo: 'P', fecha: '2026-11-06', preguntas: 4 })
    const prueba = { ...trabajos.a[0].prueba, preguntas }
    let e = { trabajos, notas: {}, lecturas: {} }
    e = { ...e, ...editarPrueba(e, 'a', id, prueba) }
    const leido = guardarLectura(e, 'a', id, 'K', [0, 1, 2, 0])
    e = { ...e, notas: leido.notas, lecturas: leido.lecturas }
    expect(e.notas.a['2026-11-06'].K[`trabajo:${id}`]).toBe(3)
    const r = editarPrueba(e, 'a', id, anularPregunta(prueba, 3, ANULADA.TODOS))
    expect(r.notas.a['2026-11-06'].K[`trabajo:${id}`]).toBe(4)
    const q = editarPrueba(e, 'a', id, anularPregunta(prueba, 3, ANULADA.QUITAR))
    expect(q.trabajos.a[0].sobre).toBe(3)
    // Volver a contarla deja todo como estaba.
    const vuelta = anularPregunta(anularPregunta(prueba, 3, ANULADA.QUITAR), 3, null)
    expect(vuelta.preguntas[3].anulada).toBeUndefined()
  })

  it('una pregunta anulada no necesita clave', () => {
    const sinClave = preguntas.map((p, i) => (i === 0 ? { ...p, correcta: null, anulada: ANULADA.QUITAR } : p))
    expect(claveCompleta({ preguntas: sinClave })).toBe(true)
  })

  it('discriminación: alta si la aciertan sólo los mejores, baja si la aciertan todos por igual', () => {
    // 10 hojas: las 3 mejores aciertan P1, las 3 peores no. P4 la acierta todo el mundo.
    const hojas = {}
    for (let k = 0; k < 10; k++) {
      const bien = k < 5
      hojas[k] = { r: [bien ? 0 : 1, bien ? 1 : 0, k % 2 ? 2 : 0, 3] }
    }
    const a = analisisPorPregunta(preguntas, hojas)
    expect(a[0].discriminacion).toBe(1)
    expect(a[3].discriminacion).toBe(0)
    expect(lecturaDiscriminacion(a[0].discriminacion).nivel).toBe('buena')
    expect(lecturaDiscriminacion(a[3].discriminacion).nivel).toBe('mala')
    // Con pocas hojas no se calcula.
    expect(analisisPorPregunta(preguntas, { 1: hojas[1] })[0].discriminacion).toBe(null)
  })

  it('compara los paralelos y junta las hojas de todos', () => {
    const r = crearPruebaEnCursos(
      {},
      [
        { cursoId: 'a', fecha: '2026-11-06' },
        { cursoId: 'b', fecha: '2026-11-06' },
      ],
      { titulo: 'F', preguntas: 4 },
    )
    let e = { trabajos: r.trabajos, notas: {}, lecturas: {} }
    e = { ...e, ...editarPruebaEnGrupo(e, 'a', r.creadas[0].id, { ...r.trabajos.a[0].prueba, preguntas }) }
    const ka = claveEstudiante(A.students[0], A)
    const kb = claveEstudiante(B.students[0], B)
    let l = guardarLectura(e, 'a', r.creadas[0].id, ka, [0, 1, 2, 3]).lecturas
    l = guardarLectura({ ...e, lecturas: l }, 'b', r.creadas[1].id, kb, [0, 0, 0, 0]).lecturas
    const c = comparacionDeParalelos({ trabajos: e.trabajos, lecturas: l, cursos: CURSOS, cursoId: 'a', id: r.creadas[0].id })
    expect(c.paralelos.map((p) => [p.curso.id, p.promedio])).toEqual([
      ['a', 4],
      ['b', 1],
    ])
    expect(c.hojas).toBe(2)
    expect(c.analisis[1].porcentaje).toBe(50)
  })
})
