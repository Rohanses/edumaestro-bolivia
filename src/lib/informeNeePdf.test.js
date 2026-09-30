import { describe, expect, it } from 'vitest'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { crearInformeNeePdf, datosInforme, lecturaSeguimiento } from './informeNeePdf.js'

const curso = {
  id: 'c5',
  label: 'Primaria 5° A',
  level: 'Primaria',
  grade: '5',
  parallel: 'A',
  students: [{ name: 'APAZA ANA' }, { name: 'BLANCO LUIS' }, { name: 'CHOQUE EVA' }],
}
const [ana, luis] = curso.students
const k = (s) => claveEstudiante(s, curso)
const fechas = ['2026-09-01', '2026-09-08', '2026-09-15']
const plan = {
  porNumero: {
    1: {
      adaptaciones: {
        general: 'Ubicación cerca de la pizarra',
        significativas: [
          {
            tipo: 'TDAH',
            adaptacion: 'Consignas de a una',
            criterio: 'Resuelve 3 de 5',
            cantidad: 2,
          },
        ],
      },
    },
  },
  avance: [
    { num: 1, semana: 1, contenido: 'Fracciones', fechas: ['2026-09-01'] },
    { num: 1, semana: 2, contenido: 'Decimales', fechas: ['2026-09-08'] },
  ],
}
const nee = {
  c5: {
    [k(ana)]: {
      tipo: 'TDAH',
      apoyo: 'Se sienta adelante',
      seguimiento: {
        '2026-09-01': { resultado: 'bien' },
        '2026-09-08': { resultado: 'no', nota: 'Llegó cansada' },
        '2026-11-10': { resultado: 'bien' }, // otro trimestre: no entra
      },
    },
    [k(luis)]: { tipo: 'Discapacidad', subtipo: 'Visual', alcance: 'acceso' },
  },
}
const marcas = { c5: { '2026-09-01': { [k(ana)]: 'A' }, '2026-09-08': { [k(ana)]: 'R' } } }

describe('el informe del trimestre por estudiante', () => {
  it('junta la necesidad, lo que trajo cada PDC, la asistencia y el seguimiento DEL trimestre', () => {
    const d = datosInforme({
      estudiante: ana,
      curso,
      necesidad: nee.c5[k(ana)],
      fechas,
      plan,
      marcasCurso: marcas.c5,
    })
    expect(d.alcance).toMatch(/significativa/)
    expect(d.pdcs).toEqual([
      {
        num: 1,
        temas: ['Fracciones', 'Decimales'],
        adaptacion: expect.objectContaining({
          adaptacion: 'Consignas de a una',
          criterio: 'Resuelve 3 de 5',
        }),
      },
    ])
    expect(d.asistencia).toMatchObject({ clases: 2, A: 1, R: 1, F: 0 })
    expect(d.seguimiento.map((x) => x.fecha)).toEqual(['2026-09-01', '2026-09-08'])
    expect(lecturaSeguimiento(d.resumen)).toBe(
      'De 2 clases anotadas, la adaptación funcionó en 1, no funcionó en 1.',
    )
  })

  it('a quien sólo necesita acceso le muestra la adaptación de todo el curso', () => {
    const d = datosInforme({ estudiante: luis, curso, necesidad: nee.c5[k(luis)], fechas, plan })
    expect(d.alcance).toMatch(/acceso/)
    expect(d.pdcs[0].adaptacion).toMatchObject({
      adaptacion: '',
      general: 'Ubicación cerca de la pizarra',
    })
  })

  it('una hoja por estudiante marcado, con su nombre, y nada de los demás', () => {
    const { doc, hojas } = crearInformeNeePdf({
      config: { gestion: '2026', area: 'Matemática' },
      periodo: { id: 't3', label: 'Tercer trimestre' },
      cursos: [{ curso, fechas, plan }],
      nee,
      marcas,
    })
    expect(hojas).toBe(2)
    const pdf = doc.output()
    expect(pdf).toContain('APAZA ANA')
    expect(pdf).toContain('BLANCO LUIS')
    expect(pdf).not.toContain('CHOQUE EVA')
    expect(pdf).toContain('Llegó cansada')
  })

  it('sin seguimiento lo dice, no inventa', () => {
    expect(lecturaSeguimiento({ bien: 0, medias: 0, no: 0, clases: 0 })).toMatch(/Sin clases/)
  })
})
