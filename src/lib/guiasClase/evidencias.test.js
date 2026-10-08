import { describe, expect, it } from 'vitest'
import { FAMILIAS } from './index.js'
import {
  CASILLAS,
  casillasPorEvidencia,
  evaluacionDelPdc,
  evaluacionFinal,
  evidenciasDeClase,
  revisionDeLaAnterior,
} from './evidencias.js'
import { EVALUACION_PDC_VOLEIBOL, EVIDENCIAS_VOLEIBOL } from './voleibolEvaluacion.js'

const voleibol = FAMILIAS.find((f) => f.id === 'voleibol')
const guiasDe = (grado) => voleibol.guias[grado]
const todas = Object.values(voleibol.guias).flat()

describe('5 casillas por tipo de evidencia', () => {
  it('Saber y Hacer tienen exactamente 5 casillas, como el registro oficial', () => {
    expect(CASILLAS.saber).toHaveLength(5)
    expect(CASILLAS.hacer).toHaveLength(5)
  })

  it('el cuaderno del estudiante cuenta en el Saber: lecciones, fichas, resumen y cuaderno al día', () => {
    const ids = CASILLAS.saber.map((c) => c.id)
    expect(ids).toEqual(expect.arrayContaining(['lecciones', 'fichas', 'resumen', 'cuaderno']))
  })
})

describe('evidencias de vóley: todo se cuenta, nada a ojo', () => {
  it('cada guía de vóley tiene su evidencia en clase, salvo la de evaluación (clase 4)', () => {
    for (const g of todas) {
      if (/torneo/.test(g.id)) continue
      expect(EVIDENCIAS_VOLEIBOL[g.id], g.id).toBeTruthy()
    }
  })

  it('cada evidencia es un conteo con su total, sin escalas de apreciación', () => {
    for (const g of todas) {
      for (const p of evidenciasDeClase(g, g)) {
        expect(p.medicion, p.id).toBe('conteo')
        expect(p.meta, p.id).toBeGreaterThan(0)
        expect(p.casilla, p.id).toBeTruthy()
      }
    }
  })

  it('cada cotejo tiene entre 2 y 4 conductas observables', () => {
    for (const [id, e] of Object.entries(EVIDENCIAS_VOLEIBOL)) {
      expect(e.enClase.puntos.length, id).toBeGreaterThanOrEqual(3)
      if (e.casa?.puntos) expect(e.casa.puntos.length, id).toBeLessThanOrEqual(4)
    }
  })

  it('la clave de cada ficha coincide con su página del cuadernillo', () => {
    const porId = Object.fromEntries(todas.map((g) => [g.id, g]))
    for (const [id, e] of Object.entries(EVIDENCIAS_VOLEIBOL)) {
      if (!e.casa?.clave) continue
      const bloques = porId[id].pagina.bloques
      const vf = bloques.find((b) => b.tipo === 'vf')
      const tabla = bloques.find((b) => b.tipo === 'tabla')
      const sopa = bloques.find((b) => b.tipo === 'sopa')
      if (vf) expect(e.casa.clave, id).toHaveLength(vf.frases.length)
      if (tabla) expect(e.casa.clave, id).toHaveLength(tabla.filas.length)
      if (sopa) expect(e.casa.clave.slice(0, sopa.palabras.length), id).toEqual(sopa.palabras)
    }
  })

  it('la ficha y el reto de una clase se revisan en la clase siguiente, al pasar lista', () => {
    const [saque, voleo] = guiasDe(4)
    const hoy = evidenciasDeClase(voleo, saque)
    expect(hoy.find((p) => p.id === 'vo4-saque:resumen')?.cuando).toBe('Al pasar lista')
    expect(hoy.find((p) => p.id === 'vo4-saque:retos')).toBeTruthy()
    expect(revisionDeLaAnterior(null)).toEqual([])
  })
})

describe('evaluación del PDC (clase 4) y final del trimestre', () => {
  it('cada grado tiene una lección de 5 preguntas con su respuesta', () => {
    for (const grado of [4, 5, 6]) {
      const { leccion } = EVALUACION_PDC_VOLEIBOL[grado]
      expect(leccion).toHaveLength(5)
      for (const q of leccion) {
        expect(q.r).toBeTruthy()
        if (q.opciones) expect(q.opciones).toContain(q.r)
      }
    }
  })

  it('la evaluación del PDC lleva lección, estaciones, cuaderno y lo de la clase anterior', () => {
    const [, , fundamentos, torneo] = guiasDe(4)
    const ev = evaluacionDelPdc(torneo, fundamentos)
    const casillas = ev.productos.map((p) => p.casilla)
    expect(casillas).toEqual(
      expect.arrayContaining(['lecciones', 'marcas', 'cuaderno', 'fichas', 'retos']),
    )
  })

  it('la evaluación final se arma con las lecciones de los PDC del trimestre', () => {
    const torneos = todas.filter((g) => /torneo/.test(g.id))
    const final = evaluacionFinal(torneos)
    expect(final.preguntas).toHaveLength(12)
    expect(final.producto.casilla).toBe('lecciones')
  })
})

describe('el cálculo de las casillas', () => {
  it('una lección con 4 de 5 vale 36 de 45 en la casilla Lecciones', () => {
    const [, , , torneo] = guiasDe(4)
    const { productos } = evaluacionDelPdc(torneo)
    const c = casillasPorEvidencia({ 'pdc-voleibol-4:leccion': 4 }, productos)
    expect(c.saber[0]).toBe(36)
    expect(c.saber.slice(1).every((v) => v === null)).toBe(true)
    expect(c.promedio.saber).toBe(36)
  })

  it('sin marcas no hay nota: en blanco no es cero', () => {
    const c = casillasPorEvidencia({}, evidenciasDeClase(guiasDe(4)[0]))
    expect(c.promedio).toEqual({ saber: null, hacer: null })
  })

  it('el cotejo de técnica: 2 de 3 puntos son 27 de 40', () => {
    const p = evidenciasDeClase(guiasDe(4)[0])
    const c = casillasPorEvidencia({ 'vo4-saque:tecnica': 2 }, p)
    expect(c.hacer[0]).toBe(27)
  })
})
