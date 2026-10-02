import { describe, expect, it } from 'vitest'
import { writeFileSync } from 'node:fs'
import { evaluacionDeCierre } from './evaluacionCierre.js'
import { crearEvaluacionCierrePdf } from './evaluacionCierrePdf.js'
import { guiaPorId } from './guiasClase/index.js'

const plan = {
  criterios: {
    ser: [{ num: 2, texto: 'Coopera con su equipo' }],
    saber: [{ num: 2, texto: 'Explica la rotación' }],
    hacer: [
      { num: 1, texto: 'Del PDC 1' },
      { num: 2, texto: 'Rota sin errores' },
    ],
  },
}

describe('la evaluación de cierre de cada PDC', () => {
  it('con guías: estaciones con sus metas, preguntas de los temas y lo que se observa del Ser', () => {
    const g1 = guiaPorId('vo5-rotacion')
    const clases = [
      { fecha: '2026-10-05', tema: 'Voleibol: rotación', guia: g1 },
      { fecha: '2026-10-19', tema: 'Voleibol: rotación', guia: g1 },
    ]
    const e = evaluacionDeCierre({
      mes: { num: 2, clases },
      plan,
      area: 'Educación Física',
      nivel: 'Primaria',
      grado: '5',
    })
    expect(e.fecha).toBe('2026-10-19')
    expect(e.estaciones).toHaveLength(1)
    expect(e.estaciones[0].que).toContain('Posiciones y rotación')
    expect(e.preguntas.length).toBe(2)
    expect(e.ser[0]).toMatch(/compañero/)
    expect(e.criterios.hacer.map((c) => c.texto)).toEqual(['Rota sin errores'])
  })

  it('sin guías: los criterios del PDC hacen de estaciones', () => {
    const e = evaluacionDeCierre({
      mes: { num: 2, clases: [{ fecha: '2026-10-05', tema: 'Fracciones' }] },
      plan,
      area: 'Matemática',
    })
    expect(e.estaciones.map((x) => x.que)).toEqual(['Rota sin errores'])
    expect(e.ser).toEqual(['Coopera con su equipo'])
    expect(e.preguntas.length).toBeGreaterThan(0)
  })

  it('el PDF trae la clase, la planilla con nombres y la hoja del estudiante', () => {
    const g1 = guiaPorId('vo5-rotacion')
    const mes = {
      num: 2,
      etiqueta: 'PDC 2 · octubre',
      clases: [{ fecha: '2026-10-19', tema: 'Voleibol', guia: g1 }],
    }
    const evaluacion = evaluacionDeCierre({ mes, plan, area: 'Educación Física' })
    const doc = crearEvaluacionCierrePdf({
      config: { area: 'Educación Física' },
      curso: { label: '5° A', students: [{ name: 'QUISPE ANA' }] },
      mes,
      evaluacion,
    })
    const texto = doc.output()
    expect(texto).toContain('EVALUACI')
    expect(texto).toContain('QUISPE ANA')
    expect(texto).toContain('Lo que aprend')
    if (process.env.MUESTRA)
      writeFileSync(process.env.MUESTRA, Buffer.from(doc.output('arraybuffer')))
  })
})
