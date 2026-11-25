import { describe, expect, it } from 'vitest'
import { GEN, armarRonda, juegosDe } from './generadores.js'
import {
  ejemploParecido,
  escenaDe,
  iniciosDePalabras,
  operacionDe,
  puntosMarco,
  resultado,
  saltosRecta,
  sirveMarco,
  sirveRecta,
  tramoRecta,
} from './escenas.js'

const fila = (xs) => `<div class="visual">${xs}</div>`
const sp = (e, n, q = false) =>
  Array.from({ length: n }, () =>
    q ? `<span style="opacity:.25">${e}</span>` : `<span>${e}</span>`,
  ).join('')

describe('escenaDe: lee el dibujo que ya trae el ejercicio', () => {
  it('contar: una fila de cosas iguales', () => {
    const s = escenaDe({ visual: `<div class="visual grande">${sp('🐆', 6)}</div>` })
    expect(s.tipo).toBe('contar')
    expect(s.grupos[0].partes[0]).toHaveLength(6)
  })
  it('suma: dos grupos separados por ➕', () => {
    const s = escenaDe({ visual: fila(`${sp('🦜', 3)}<span>➕</span>${sp('🦜', 2)}`) })
    expect(s).toMatchObject({ tipo: 'suma', a: 3, b: 2, cosa: '🦜' })
  })
  it('resta: los clarito son los que se van', () => {
    const s = escenaDe({ visual: fila(`${sp('🍎', 5)}${sp('🍎', 3, true)}`) })
    expect(s).toMatchObject({ tipo: 'resta', a: 8, b: 3 })
  })
  it('la micro: el 🚌 suelto va de rótulo, no se cuenta', () => {
    const s = escenaDe({ visual: fila(`🚌${sp('🧍', 4)}${sp('🧍', 2, true)}`) })
    expect(s).toMatchObject({ tipo: 'resta', a: 6, b: 2 })
    expect(s.grupos[0].etiqueta).toBe('🚌')
  })
  it('no toca lo que no es una fila de cosas: precios, «…», figuras, gráficos', () => {
    expect(
      escenaDe({ visual: fila('🌽<span>Bs 3</span><span>➕</span>🧃<span>Bs 2</span>') }),
    ).toBeNull()
    expect(escenaDe({ visual: fila(`${sp('📦', 3)}<span>…</span>`) })).toBeNull()
    expect(escenaDe({ visual: '<svg class="figura"></svg>' })).toBeNull()
    expect(escenaDe({ visual: `${fila(sp('🍎', 3))}<svg></svg>` })).toBeNull()
    expect(escenaDe({ visual: '<div class="visual grande">🚌</div>' })).toBeNull()
    expect(escenaDe({ visual: fila(sp('🍬', 24)) })).toBeNull() // muchas: se cuentan de 10 en 10
    expect(escenaDe({})).toBeNull()
  })
  it('en todos los juegos de Matemática de Primaria, la escena dice lo mismo que la respuesta', () => {
    let vistas = 0
    for (const id of Object.keys(GEN).filter((k) => k.startsWith('mat-'))) {
      for (const n of ['N', 'P', 'L']) {
        for (const v of [null, ...juegosDe(id, n).map((x) => x.clave)]) {
          for (const e of armarRonda(id, n, false, v)) {
            const s = escenaDe(e)
            if (!s || s.tipo === 'contar') continue
            // Los grupos: contados todos seguido dan la respuesta del total.
            if (s.tipo === 'grupos') {
              if (/en total/.test(e.pregunta)) expect(s.a * s.b).toBe(e.correcta)
              continue
            }
            vistas += 1
            // Si el dibujo es la cuenta, su resultado es la respuesta correcta
            // (salvo los problemas de dinero, que no se dibujan con cosas).
            if (typeof e.correcta === 'number' && !/Bs/.test(e.pregunta))
              expect(resultado(operacionDe(e, s)), `${id} ${n} ${v}: ${e.pregunta}`).toBe(
                e.correcta,
              )
          }
        }
      }
    }
    expect(vistas).toBeGreaterThan(10)
  })
})

describe('operacionDe: la cuenta para las herramientas', () => {
  it('del enunciado, de la columna o de la escena', () => {
    expect(operacionDe({ pregunta: '7 − 3 = ?' })).toEqual({ op: '−', a: 7, b: 3 })
    expect(operacionDe({ pregunta: '12 + 5 = ?' })).toEqual({ op: '+', a: 12, b: 5 })
    expect(operacionDe({ pregunta: 'x', columna: { nums: [45, 18], op: '-' } })).toEqual({
      op: '−',
      a: 45,
      b: 18,
    })
    expect(operacionDe({ pregunta: '¿Cuántos hay?' })).toBeNull()
  })
  it('el marco hasta 20 y la recta hasta 100', () => {
    expect(sirveMarco({ op: '+', a: 8, b: 5 })).toBe(true)
    expect(sirveMarco({ op: '+', a: 18, b: 5 })).toBe(false)
    expect(sirveRecta({ op: '−', a: 45, b: 18 })).toBe(true)
    expect(sirveRecta({ op: '+', a: 245, b: 18 })).toBe(false)
  })
})

describe('las herramientas', () => {
  it('marco de 10: los de la suma en dos colores; en la resta se tachan los que se van', () => {
    expect(puntosMarco({ op: '+', a: 3, b: 2 }).join(',')).toBe('a,a,a,b,b,,,,,')
    expect(puntosMarco({ op: '−', a: 7, b: 2 }).filter((p) => p === 'quita')).toHaveLength(2)
    expect(puntosMarco({ op: '+', a: 8, b: 5 })).toHaveLength(20)
  })
  it('recta: de 1 en 1 si son pocos; primero de 10 en 10 si son más de 10', () => {
    expect(saltosRecta({ op: '+', a: 5, b: 3 }).map((s) => s.hasta)).toEqual([6, 7, 8])
    const r = saltosRecta({ op: '−', a: 45, b: 18 })
    expect(r[0]).toEqual({ hasta: 35, de: 10 })
    expect(r.at(-1).hasta).toBe(27)
    expect(r).toHaveLength(9)
    const [d, h] = tramoRecta({ op: '−', a: 45, b: 18 })
    expect(d).toBeLessThanOrEqual(27)
    expect(h).toBeGreaterThanOrEqual(45)
  })
  it('«¿Cómo se hace?» usa otro ejemplo, nunca el mismo ejercicio', () => {
    for (let k = 0; k < 200; k++) {
      const o = { op: k % 2 ? '+' : '−', a: 6, b: 2 }
      const ej = ejemploParecido(o)
      expect(ej.op).toBe(o.op)
      expect(ej.a === o.a && ej.b === o.b).toBe(false)
      expect(resultado(ej)).toBeGreaterThanOrEqual(0)
      const g = ejemploParecido({ op: '−', a: 45, b: 18 })
      expect(resultado(g)).toBeGreaterThanOrEqual(0)
      expect(g.a).toBeGreaterThan(20)
    }
    expect(ejemploParecido(null)).toBeNull()
  })
  it('la luz de lectura sabe dónde empieza cada palabra', () => {
    expect(iniciosDePalabras('La  llama come.')).toEqual([0, 4, 10])
  })
})

describe('escenaDe: grupos de la multiplicación (25-11-2026)', () => {
  const v = (g, c) =>
    `<div class="grupos">${Array.from({ length: g }, () => `<span class="grupo">${'<span>🐸</span>'.repeat(c)}</span>`).join('')}</div>`
  it('cada grupo es una fila y se cuenta todo seguido', () => {
    const es = escenaDe({ visual: v(3, 4) })
    expect(es).toMatchObject({ tipo: 'grupos', a: 3, b: 4 })
    expect(es.grupos).toHaveLength(3)
  })
  it('con más de 20 cosas no se toca (queda el dibujo de siempre)', () => {
    expect(escenaDe({ visual: v(5, 5) })).toBeNull()
  })
})
