import { describe, expect, it } from 'vitest'
import { pruebaDelCurso, ponerPuntaje, resumenDelCurso, nivelacionSugerida, objetivosDeNivelacion, totalesDe } from './diagnosticoInicio.js'
import { crearGuiaPdf, crearInformePdf, crearPruebaPdf } from './diagnosticoInicioPdf.js'
import { BANCO_FORTALECIMIENTO } from './bancoFortalecimientoDatos.js'

const claveDe = (s) => s.name
const curso = (level, g) => ({
  id: `c${g}`,
  level,
  grade: `${g}°`,
  parallel: 'A',
  label: `${g}° A`,
  students: Array.from({ length: 8 }, (_, i) => ({ name: `ESTUDIANTE ${i + 1}` })),
})
const config = { institucion: 'U.E. Ejemplo', maestro: 'Ana' }

describe('el diagnóstico en papel', () => {
  it.each([
    ['Primaria', 1],
    ['Primaria', 5],
    ['Secundaria', 4],
  ])('%s %i.°: cuadernillo, guía e informe', async (l, g) => {
    const c = curso(l, g)
    const armado = pruebaDelCurso(c)
    const prueba = await crearPruebaPdf({ curso: c, config, armado })
    expect(prueba.getNumberOfPages()).toBeGreaterThanOrEqual(1)
    const guia = await crearGuiaPdf({ curso: c, config, armado })
    expect(guia.getNumberOfPages()).toBeGreaterThanOrEqual(1)

    let r = {}
    const t = totalesDe(armado.prueba)
    c.students.forEach((s, i) => {
      for (const k of ['lec', 'esc', 'mat']) r = ponerPuntaje(r, { curso: c, clave: s.name, parte: k, puntos: i % (t[k] + 1), total: t[k] })
    })
    const resumen = resumenDelCurso(r, c, claveDe)
    const nivelacion = objetivosDeNivelacion(BANCO_FORTALECIMIENTO, nivelacionSugerida(resumen))
    const informe = await crearInformePdf({ curso: c, config, armado, resumen, nivelacion: l === 'Primaria' ? nivelacion : nivelacionSugerida(resumen) })
    // Es para la dirección: lleva los grupos con nombres.
    const texto = informe.output()
    expect(texto).toContain('ESTUDIANTE 1')
    expect(texto).toContain('Directora/Director')
  })
})
