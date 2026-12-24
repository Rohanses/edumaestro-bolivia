import { describe, expect, it } from 'vitest'
import { LECTURAS } from './lecturas.js'
import { PROBLEMAS } from './problemas.js'
import { POR_QUE_NO } from './porQueNo.js'

// Cada pregunta con sus opciones equivocadas y la correcta, con la misma
// clave que usa rondasSecundaria.js.
const preguntas = [
  ...PROBLEMAS.map((p) => ({ clave: p.id, ops: p.ops, correcta: p.ops[0] })),
  ...LECTURAS.flatMap((l) =>
    l.preguntas.map((p, k) => ({ clave: `${l.id}.${k}`, ops: p.ops, correcta: p.ops[p.ok] })),
  ),
]

describe('por qué no es esa respuesta (Secundaria)', () => {
  it('cada opción equivocada de cada problema y cada lectura tiene su mensaje', () => {
    const faltan = preguntas.flatMap((q) =>
      q.ops
        .filter((o) => o !== q.correcta && !POR_QUE_NO[q.clave]?.[o])
        .map((o) => `${q.clave}: ${o}`),
    )
    expect(faltan).toEqual([])
  })

  it('no hay mensajes sueltos: cada clave y cada opción existen en los datos (si cambia una opción, se nota)', () => {
    const porClave = new Map(preguntas.map((q) => [q.clave, q]))
    const sueltos = Object.entries(POR_QUE_NO).flatMap(([clave, m]) => {
      const q = porClave.get(clave)
      if (!q) return [clave]
      return Object.keys(m)
        .filter((o) => !q.ops.includes(o) || o === q.correcta)
        .map((o) => `${clave}: ${o}`)
    })
    expect(sueltos).toEqual([])
  })

  it('el mensaje no da la respuesta: después del primer error puede intentar otra vez', () => {
    const delatan = preguntas.flatMap((q) =>
      Object.values(POR_QUE_NO[q.clave] ?? {})
        .filter((t) => q.correcta.length >= 4 && t.includes(q.correcta))
        .map((t) => `${q.clave}: ${t}`),
    )
    expect(delatan).toEqual([])
  })
})
