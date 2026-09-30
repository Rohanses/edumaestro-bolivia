import { describe, expect, it } from 'vitest'
import { crearCuadernoPdf } from './cuadernoPdf.js'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { evaluacionCualitativa } from './cuadernoPDC.js'
import { marcaAdaptada } from './neeCuaderno.js'

/**
 * El sistema de evaluación del cuaderno contra la norma (análisis del
 * 28-09-2026): Inicial sin puntaje, y el promedio anual con los tres
 * trimestres, con la retención por debajo de 51 (Reglamento, Art. 58).
 */

const alumnos = (nombres) => nombres.map((name) => ({ name, rude: '' }))
const fechas = ['2026-09-07', '2026-09-14']
const trimestres = [1, 2, 3].map((n) => ({ id: `trimestre-${n}`, label: `Trimestre ${n}` }))

describe('Inicial se evalúa sin puntaje', () => {
  it('reconoce los cursos de Inicial', () => {
    expect(evaluacionCualitativa({ level: 'Inicial' })).toBe(true)
    expect(evaluacionCualitativa({ level: 'Primaria' })).toBe(false)
  })

  it('su registro es cualitativo: sin Ser /10, Saber /45 ni Hacer /40, y sin centralizador', () => {
    const curso = {
      id: 'i2',
      label: 'Inicial 2° A',
      level: 'Inicial',
      grade: '2',
      parallel: 'A',
      students: alumnos(['ANA', 'LUIS']),
    }
    const pdf = crearCuadernoPdf({
      config: { gestion: '2026', area: 'Inicial' },
      selectedGroups: [curso],
      calendarMap: { i2: Object.fromEntries(trimestres.map((t) => [t.id, fechas])) },
      periods: trimestres,
      planes: null,
      diasPorCurso: { i2: [1] },
      opciones: { hoja: 'carta', centralizador: true },
    }).output()
    expect(pdf).toContain('EVALUACI')
    expect(pdf).toContain('CUALITATIVA')
    expect(pdf).toContain('LOGROS')
    expect(pdf).not.toContain('(45 PTS)')
    expect(pdf).not.toContain('CENTRALIZADOR')
  })
})

describe('el centralizador', () => {
  const curso = {
    id: 'p5',
    label: 'Primaria 5° A',
    level: 'Primaria',
    grade: '5',
    parallel: 'A',
    students: alumnos(['ANA', 'LUIS']),
  }
  const [ana, luis] = curso.students
  // Una nota completa por trimestre desde el registro de papel.
  const completa = (saber, hacer) => ({
    participacion: '10',
    'saber:0': String(saber),
    'hacer:0': String(hacer),
    auto: '5',
  })
  const casillasDe = (porAna, porLuis) =>
    Object.fromEntries(
      trimestres.map((t, k) => [
        t.id,
        { [claveEstudiante(ana, curso)]: porAna[k], [claveEstudiante(luis, curso)]: porLuis[k] },
      ]),
    )
  const pdfCon = (casillasTrim, periods = trimestres) =>
    crearCuadernoPdf({
      config: { gestion: '2026', area: 'Matemática' },
      selectedGroups: [curso],
      calendarMap: { p5: Object.fromEntries(trimestres.map((t) => [t.id, fechas])) },
      periods,
      planes: null,
      diasPorCurso: { p5: [1] },
      casillas: { p5: casillasTrim },
      opciones: { hoja: 'carta', centralizador: true },
    }).output()

  it('con los tres trimestres saca el promedio anual, su valoración y quién queda retenido', () => {
    // Ana: 10+40+36+5 = 91 los tres trimestres. Luis: 10+20+15+5 = 50.
    const pdf = pdfCon(
      casillasDe(
        [completa(40, 36), completa(40, 36), completa(40, 36)],
        [completa(20, 15), completa(20, 15), completa(20, 15)],
      ),
    )
    expect(pdf).toContain('(91) Tj')
    expect(pdf).toContain('PROMOVIDO')
    expect(pdf).toContain('(50) Tj')
    expect(pdf).toContain('RETENIDO')
  })

  it('sin los tres trimestres no inventa un promedio anual', () => {
    const pdf = pdfCon(casillasDe([completa(40, 36), completa(40, 36), {}], [{}, {}, {}]))
    expect(pdf).not.toContain('PROMOVIDO')
    expect(pdf).not.toContain('RETENIDO')
  })
})

describe('la evaluación adaptada en el registro', () => {
  const curso = {
    id: 'p5',
    label: 'Primaria 5° A',
    level: 'Primaria',
    grade: '5',
    parallel: 'A',
    students: alumnos(['ANA', 'LUIS', 'EVA']),
  }
  const [ana, luis, eva] = curso.students
  const nee = {
    p5: {
      [claveEstudiante(ana, curso)]: { tipo: 'TDAH' },
      [claveEstudiante(luis, curso)]: { tipo: 'Discapacidad', alcance: 'acceso' },
    },
  }

  it('marca con * sólo a quien tiene adaptación significativa, no a los de acceso', () => {
    const marca = marcaAdaptada(nee, claveEstudiante)
    expect(marca(ana, curso)).toBe(' *')
    expect(marca(luis, curso)).toBe('')
    expect(marca(eva, curso)).toBe('')
  })

  it('el registro y el centralizador llevan la marca y su explicación', () => {
    const pdf = crearCuadernoPdf({
      config: { gestion: '2026', area: 'Matemática' },
      selectedGroups: [curso],
      calendarMap: { p5: Object.fromEntries(trimestres.map((t) => [t.id, fechas])) },
      periods: trimestres,
      planes: null,
      diasPorCurso: { p5: [1] },
      nee,
      opciones: { hoja: 'carta', centralizador: true },
    }).output()
    expect(pdf).toContain('ANA *')
    expect(pdf).not.toContain('LUIS *')
    expect(pdf).toContain('adaptaci')
    const sin = crearCuadernoPdf({
      config: { gestion: '2026', area: 'Matemática' },
      selectedGroups: [curso],
      calendarMap: { p5: Object.fromEntries(trimestres.map((t) => [t.id, fechas])) },
      periods: trimestres,
      planes: null,
      diasPorCurso: { p5: [1] },
      opciones: { hoja: 'carta', centralizador: true },
    }).output()
    expect(sin).not.toContain('ANA *')
    expect(sin).not.toContain('curricular significativa')
  })
})
