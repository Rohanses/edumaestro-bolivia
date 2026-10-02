import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import {
  avanceDeLogros,
  fechaSugerida,
  itemsDeLogros,
  listaDeNivelacion,
  ponerLogro,
} from './evaluacionLogros.js'
import { crearEvaluacionLogrosPdf } from './evaluacionLogrosPdf.js'

const plan = {
  criterios: {
    ser: [{ num: 1, texto: 'Respeta las reglas' }],
    saber: [
      { num: 1, texto: 'Explica el saque' },
      { num: 2, texto: 'Reconoce las zonas' },
      { num: 3, texto: 'Explica la rotación' },
    ],
    hacer: [
      { num: 1, texto: 'Saca por debajo' },
      { num: 1, texto: 'Otro del PDC 1' },
      { num: 2, texto: 'Volea en parejas' },
      { num: 3, texto: 'Rota sin errores' },
    ],
  },
}
const curso = {
  id: 'c',
  label: '5° A',
  students: [{ name: 'ANA' }, { name: 'LUIS' }, { name: 'EVA' }],
}
const k = (i) => claveEstudiante(curso.students[i], curso)

describe('la evaluación de logros del trimestre', () => {
  it('engloba los tres PDC: un Hacer y un Saber de cada uno', () => {
    const items = itemsDeLogros(plan)
    expect(items.map((i) => [i.pdc, i.dimension])).toEqual([
      [1, 'hacer'],
      [1, 'saber'],
      [2, 'hacer'],
      [2, 'saber'],
      [3, 'hacer'],
      [3, 'saber'],
    ])
    expect(items[0].texto).toBe('Saca por debajo')
    expect(itemsDeLogros(null)).toEqual([])
  })

  it('se sugiere en la última clase del trimestre, sin pisar la demostración', () => {
    const fechas = ['2026-11-16', '2026-11-30', '2026-11-23']
    expect(fechaSugerida(fechas)).toBe('2026-11-30')
    expect(fechaSugerida(fechas, { demostracion: '2026-11-30' })).toBe('2026-11-23')
  })

  it('nivelación: todo «No logrado», y «En proceso» si es la mitad o más', () => {
    const items = itemsDeLogros(plan)
    let logros = {}
    const poner = (i, itemId, valor) =>
      (logros = ponerLogro(logros, { cursoId: 'c', periodoId: 't1', clave: k(i), itemId, valor }))
    // ANA: todo logrado salvo un N.
    for (const it of items) poner(0, it.id, 'L')
    poner(0, 'p2-saber', 'N')
    // LUIS: un P suelto, el resto logrado: no necesita nivelar.
    for (const it of items) poner(1, it.id, 'L')
    poner(1, 'p3-hacer', 'P')
    // EVA: mitad en proceso.
    items.forEach((it, i) => poner(2, it.id, i < 3 ? 'P' : 'L'))
    const delPeriodo = logros.c.t1
    const lista = listaDeNivelacion({ curso, items, delPeriodo, claveDe: claveEstudiante })
    expect(lista.map((x) => [x.estudiante.name, x.puntos.map((p) => p.id)])).toEqual([
      ['ANA', ['p2-saber']],
      ['EVA', ['p1-hacer', 'p1-saber', 'p2-hacer']],
    ])
    expect(avanceDeLogros({ curso, items, delPeriodo, claveDe: claveEstudiante })).toEqual({
      completos: 3,
      parciales: 0,
      total: 3,
    })
    // Borrar una marca la quita.
    poner(0, 'p2-saber', '')
    expect(logros.c.t1[k(0)]['p2-saber']).toBeUndefined()
  })

  it('el PDF trae lo que se evalúa, la planilla con nombres y la nivelación', () => {
    const items = itemsDeLogros(plan)
    const delPeriodo = ponerLogro(
      {},
      { cursoId: 'c', periodoId: 't1', clave: k(0), itemId: 'p1-hacer', valor: 'N' },
    ).c.t1
    const doc = crearEvaluacionLogrosPdf({
      config: { area: 'Educación Física' },
      curso,
      periodo: { id: 't1', label: 'Trimestre 1' },
      items,
      fecha: '2026-05-04',
      delPeriodo,
      claveDe: claveEstudiante,
    })
    const texto = doc.output()
    expect(texto).toContain('LOGROS DE APRENDIZAJE')
    expect(texto).toContain('Saca por debajo')
    expect(texto).toContain('Lista de nivelaci')
    expect(texto).toContain('EVA')
  })
})

describe('cada área con sus palabras', () => {
  // Auditoría del 02-10-2026: en Matemática no hay «circuito» ni «calentamiento».
  it('fuera de Educación Física, el Hacer es una tarea práctica', async () => {
    const { comoSeEvalua } = await import('./evaluacionLogros.js')
    const it = { dimension: 'hacer' }
    expect(comoSeEvalua(it, { area: 'Matemática' })).toMatch(/Tarea práctica/)
    expect(comoSeEvalua(it, { area: 'Educación Física y Deportes' })).toMatch(/circuito/)
    const doc = crearEvaluacionLogrosPdf({
      config: { area: 'Matemática' },
      curso,
      periodo: { id: 'trimestre-1', label: 'Trimestre 1' },
      items: itemsDeLogros(plan),
      claveDe: claveEstudiante,
    })
    expect(doc.output()).not.toContain('Calentamiento')
  })
})
