import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { clasesDelPeriodo, idDelMes } from './clasesDelMes.js'
import { completarClase, ponerNota } from './notasDeClase.js'
import { filtrarFilas, notaDelPdc, notasDelTrimestre } from './notasDelTrimestre.js'
import { crearFichasAutoevaluacionPdf } from './fichasAutoevaluacionPdf.js'
import { indicadoresAutoevaluacion } from './evaluacion.js'

// Un trimestre real de Educación Física en 5°: 12 clases, 3 PDC, 2·2·2.
const curso = {
  id: 'c5',
  label: 'Primaria 5° A',
  grade: '5',
  level: 'Primaria',
  students: [{ name: 'APAZA ANA' }, { name: 'BLANCO LUIS' }],
}
const [ana, luis] = curso.students
const k = (s) => claveEstudiante(s, curso)
const fechas = Array.from({ length: 12 }, (_, i) =>
  new Date(2026, 8, 7 + 7 * i, 12).toISOString().slice(0, 10),
)
const temas = [
  'Voleibol: voleo de dedos',
  'Voleibol: el saque',
  'Voleibol: recepción',
  'Voleibol: juego',
  'Baloncesto: dribling',
  'Baloncesto: pase',
  'Baloncesto: lanzamiento',
  'Baloncesto: juego',
  'Atletismo: velocidad',
  'Atletismo: salto largo',
  'Atletismo: relevos',
  'Atletismo: resistencia',
]
const avance = fechas.map((f, i) => ({
  num: Math.floor(i / 4) + 1,
  semana: (i % 4) + 1,
  contenido: temas[i],
  tienePdc: true,
  fechas: [f],
}))
const criterios = { ser: [], saber: [], hacer: [] }
for (const num of [1, 2, 3])
  for (const d of ['ser', 'saber', 'hacer'])
    for (const n of [1, 2]) criterios[d].push({ num, texto: `${d} ${num}.${n}` })
const clases = clasesDelPeriodo({
  plan: { avance, criterios },
  fechas,
  curso,
  area: 'Educación Física',
})

// Todo marcado «como se esperaba» para los dos; a Luis, No en todo el PDC 2.
let notas = {}
for (const c of clases)
  for (const p of c.productos)
    notas = completarClase(notas, { cursoId: 'c5', fecha: c.fecha, curso, producto: p, claveDe: k })
for (const c of clases.filter((x) => x.num === 2))
  for (const p of c.productos)
    notas = ponerNota(notas, {
      cursoId: 'c5',
      fecha: c.fecha,
      clave: k(luis),
      productoId: p.id,
      valor: p.medicion === 'niveles' ? '1' : p.medicion === 'cotejo' ? 'N' : '0',
    })
const marcas = { c5: Object.fromEntries(fechas.map((f) => [f, { [k(ana)]: 'A', [k(luis)]: 'A' }])) }
const todosConfirmados = {
  [idDelMes('t3', 1)]: '1',
  [idDelMes('t3', 2)]: '1',
  [idDelMes('t3', 3)]: '1',
}
const calcular = (cierres, manual = {}) =>
  notasDelTrimestre({
    curso,
    clases,
    fechas,
    notasCurso: notas.c5,
    marcasCurso: marcas.c5,
    manual,
    confirmado: (c) => Boolean(cierres[idDelMes('t3', c.num)]),
    claveDe: claveEstudiante,
  })

describe('las notas del trimestre en el cuaderno', () => {
  it('la nota trimestral sale sola, sin escribir la Participación', () => {
    const r = calcular(todosConfirmados, { [k(ana)]: { auto: '5' } })
    const a = r.filas[0]
    expect(a).toMatchObject({ ser: 10, saber: 45, hacer: 40, auto: 5, nota: 100, valoracion: 'DP' })
    expect(a.faltan).toEqual([])
  })

  it('cada PDC tiene su nota y dice a quién reforzar', () => {
    const r = calcular(todosConfirmados)
    const l = r.filas[1]
    expect(l.porPdc.map((p) => p.nota)).toEqual([100, expect.any(Number), 100])
    expect(l.porPdc[1].nota).toBeLessThan(51)
    expect(l.porPdc[1].refuerzo).toBe(true)
    expect(r.resumen.refuerzoPorPdc[2]).toEqual(['BLANCO LUIS'])
  })

  it('sin autoevaluación dice que falta; un PDC sin cerrar no entra a la nota', () => {
    const r = calcular({ [idDelMes('t3', 1)]: '1' })
    expect(r.filas[0].faltan).toContain('autoevaluación')
    expect(r.filas[0].nota).toBeNull()
    expect(r.pdcs.map((p) => p.confirmado)).toEqual([true, false, false])
    // La nota del PDC 2 se ve igual (provisional), aunque no esté cerrado.
    expect(r.filas[0].porPdc[1].nota).toBe(100)
  })

  it('la nota del PDC es Ser + Saber + Hacer sobre 100 (la autoevaluación es del trimestre)', () => {
    expect(notaDelPdc({ ser: 10, saber: 45, hacer: 40 })).toBe(100)
    expect(notaDelPdc({ ser: 5, saber: 20, hacer: 20 })).toBe(47)
    expect(notaDelPdc({ ser: 5, saber: null, hacer: 20 })).toBeNull()
  })
})

describe('la autoevaluación trimestral', () => {
  it('en Educación Física habla de la cancha, con 3 de convivencia y 3 de participación', () => {
    const f = indicadoresAutoevaluacion('Educación Física y Deportes')
    expect(f.filter((x) => x.dimension === 'Convivencia')).toHaveLength(3)
    expect(f.filter((x) => x.dimension === 'Participación')).toHaveLength(3)
    expect(f.map((x) => x.texto).join(' ')).toMatch(/reglas/)
    expect(indicadoresAutoevaluacion('Matemática')[0].texto).toMatch(/respeto/)
  })

  it('las fichas salen con el nombre de cada estudiante, dos por hoja', () => {
    const doc = crearFichasAutoevaluacionPdf({
      config: { area: 'Educación Física', institucion: 'U.E. Bolívar' },
      curso: { ...curso, students: [...curso.students, { name: 'CHOQUE EVA' }] },
      periodo: { label: 'Tercer trimestre' },
    })
    expect(doc.getNumberOfPages()).toBe(2)
    const pdf = doc.output()
    expect(pdf).toContain('APAZA ANA')
    expect(pdf).toContain('CHOQUE EVA')
    expect(pdf).toContain('Tercer trimestre')
    // Sin «→», que la fuente del PDF no tiene y desarmaba la línea del maestro.
    expect(pdf).toContain('Equivale a')
    expect(pdf).not.toContain('!’')
  })
})

describe('los filtros de Notas del trimestre', () => {
  const filas = [
    { clave: 'a', nota: 45, auto: 4 },
    { clave: 'b', nota: 80, auto: null },
    { clave: 'c', nota: null, auto: null },
    { clave: 'd', nota: 51, auto: 5 },
  ]
  it('«por debajo de 51» deja fuera a quien todavía no tiene nota y a quien tiene justo 51', () => {
    expect(filtrarFilas(filas, 'debajo').map((f) => f.clave)).toEqual(['a'])
  })
  it('«sin autoevaluación» cuenta igual que el resumen', () => {
    expect(filtrarFilas(filas, 'faltan').map((f) => f.clave)).toEqual(['b', 'c'])
    expect(filtrarFilas(filas, 'todos')).toHaveLength(4)
  })
})
