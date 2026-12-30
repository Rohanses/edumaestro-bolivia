import { describe, expect, it } from 'vitest'
import { TODOS_CIENCIA } from './porGrado/todos.js'
import { JUEGOS_SEC } from '../familiaSecundaria/juegosCartillaSec.js'
import { armarCiencia } from './ciencias.js'
import { MINIMO_MOLDE, faltaDe, piezasDe } from './tamanoJuegos.js'
import { LECTURAS_POR } from './generadores.js'

/**
 * Guardia de la revisión de calidad (dueño, 30-12-2026). Antes de esto había
 * 426 juegos con muy pocas tarjetas, 22 bancos idénticos en grados distintos y
 * opciones de 1.° y 2.° demasiado largas para un niño que recién lee. Estas
 * pruebas impiden volver atrás: un juego nuevo tiene que nacer completo.
 */
const TODOS = [...TODOS_CIENCIA, ...JUEGOS_SEC.filter((j) => j.molde)]
const grado = (j) => `${j.sec ? 'S' : 'P'}${j.grado}`
const palabras = (s) =>
  String(s)
    .replace(/\p{Extended_Pictographic}|\uFE0F/gu, '')
    .trim()
    .split(/\s+/)
    .filter(Boolean).length

describe('calidad de los juegos de la cartilla', () => {
  it('cada juego tiene al menos el mínimo de preguntas distintas de su molde', () => {
    const cortos = TODOS.filter((j) => faltaDe(j) > 0).map(
      (j) => `${j.id} (${j.molde}: ${new Set(piezasDe(j)).size} de ${MINIMO_MOLDE[j.molde]})`,
    )
    expect(cortos).toEqual([])
  })

  it('ningún banco se repite en otro grado, ni a medias', () => {
    // Un mismo tema en dos grados vale, pero con tarjetas propias o más
    // difíciles: si más de la mitad coincide, el niño ya jugó ese juego.
    const malos = []
    for (let a = 0; a < TODOS.length; a++) {
      const A = TODOS[a]
      const pa = new Set(piezasDe(A))
      if (!pa.size) continue
      for (let b = a + 1; b < TODOS.length; b++) {
        const B = TODOS[b]
        if (A.molde !== B.molde || grado(A) === grado(B)) continue
        const pb = new Set(piezasDe(B))
        if (!pb.size) continue
        let comunes = 0
        for (const x of pb) if (pa.has(x)) comunes++
        if (comunes / Math.min(pa.size, pb.size) > 0.5)
          malos.push(`${A.id} y ${B.id}: ${comunes} iguales`)
      }
    }
    expect(malos).toEqual([])
  })

  it('en 1.° y 2.° de Primaria ninguna opción pasa de 7 palabras (se leen en voz alta)', () => {
    const largas = []
    for (const j of TODOS_CIENCIA.filter((x) => x.grado <= 2)) {
      for (let k = 0; k < 30; k++) {
        for (const p of armarCiencia(j).pasos) {
          for (const o of p.ops ?? []) if (palabras(o) > 7) largas.push(`${j.id}: «${o}»`)
        }
      }
    }
    expect([...new Set(largas)]).toEqual([])
  })

  it('ritmo, camino y pinta: el primero queda fijo y los otros rotan', () => {
    for (const j of TODOS.filter((x) => ['ritmo', 'camino', 'pinta'].includes(x.molde))) {
      const vistos = new Set()
      for (let k = 0; k < 40; k++) {
        const { pasos } = armarCiencia(j)
        expect(pasos).toHaveLength(4)
        vistos.add(JSON.stringify(pasos.slice(1)))
        if (j.molde !== 'camino') expect(pasos[0].titulo, j.id).toBe(piezasDe(j)[0])
      }
      expect(vistos.size, j.id).toBeGreaterThan(1)
    }
  })

  it('las lecturas y relatos traen cinco textos por nivel', () => {
    for (const [id, lp] of Object.entries(LECTURAS_POR)) {
      for (const n of ['N', 'P', 'L'])
        expect(lp.banco[n].length, `${id} ${n}`).toBeGreaterThanOrEqual(5)
    }
  })

  it('en las lecturas de 2.° las opciones también son cortas', () => {
    for (const [id, lp] of Object.entries(LECTURAS_POR)) {
      if (!/^cyl-[12]-/.test(id)) continue
      for (const n of ['N', 'P', 'L'])
        for (const t of lp.banco[n])
          for (const [, ok, malas] of t.q)
            for (const o of [ok, ...malas])
              expect(palabras(o), `${id}: «${o}»`).toBeLessThanOrEqual(7)
    }
  })
})
