/**
 * «Haz lo que te digo» (Rincón de lectura, 1.° y 2.°). Una repisa con cosas y
 * una orden que dice la voz del celular: «Toca el gato que está arriba».
 * Es lo que pide el Anexo 1 en Comprensión oral: en 1.°, «mensajes orales
 * sencillos (instrucciones cortas)»; en 2.°, «instrucciones de varios pasos».
 *
 * En 🌱 la orden también se ve escrita. Desde 🌿 sólo se escucha (es
 * comprensión ORAL); la pista la muestra escrita.
 *
 * Cada orden se comprueba con la repisa: si dos cosas cumplen lo que dice, se
 * arma otra repisa. Una orden con dos respuestas buenas sería injusta.
 */
import { elegir, mezclar, rnd } from './comun.js'

export const APRENDIZAJE_ORDENES = { 1: 'cyl-1-co-f0', 2: 'cyl-2-co-f0' }

export const modosOrdenes = (g) =>
  APRENDIZAJE_ORDENES[Number(g)]
    ? [
        {
          k: 'ordenes',
          nombre: 'Escucha y toca',
          d: 'Escucha la orden y toca lo que te piden, en orden.',
          ic: '👂',
        },
      ]
    : []

export const FILAS = 3
export const COLS = 4
const NOMBRE_FILA = ['de arriba', 'del medio', 'de abajo']

// [dibujo, nombre, femenino]
export const COSAS = [
  ['🐱', 'gato', false],
  ['🐶', 'perro', false],
  ['⚽', 'pelota', true],
  ['🍎', 'manzana', true],
  ['🦆', 'pato', false],
  ['🚗', 'auto', false],
  ['🧸', 'oso', false],
  ['🌸', 'flor', true],
  ['🍌', 'plátano', false],
  ['🎈', 'globo', false],
  ['📕', 'libro', false],
  ['🥄', 'cuchara', true],
  ['🦙', 'llama', true],
  ['⭐', 'estrella', true],
]

const art = (c) => (c[2] ? 'la' : 'el')
const del_ = (c) => (c[2] ? 'de la' : 'del')

const fila = (i) => Math.floor(i / COLS)
const col = (i) => i % COLS
const alLado = (a, b) => fila(a) === fila(b) && Math.abs(col(a) - col(b)) === 1

/** Una repisa: 12 lugares, algunos vacíos. */
function repisa(cuantas) {
  const lugares = mezclar([...Array(FILAS * COLS).keys()]).slice(0, cuantas)
  // Algunas cosas van dos veces («el gato de arriba» necesita dos gatos) y
  // otras una sola («al lado del perro» necesita un solo perro).
  const dobles = Math.floor(cuantas / 3) + 1
  const tipos = mezclar(COSAS)
  const lista = []
  for (let k = 0; lista.length < cuantas; k++)
    lista.push(...(k < dobles ? [tipos[k], tipos[k]] : [tipos[k]]))
  const celdas = Array(FILAS * COLS).fill(null)
  lugares.forEach((l, k) => {
    celdas[l] = lista[k]
  })
  return celdas
}

const lugaresDe = (celdas, c) =>
  celdas.map((x, i) => (x && x[1] === c[1] ? i : -1)).filter((i) => i >= 0)

/**
 * Las órdenes simples. Cada una devuelve { texto, lugar } si en esta repisa
 * hay exactamente UNA cosa que la cumple; si no, null.
 */
const SIMPLES = {
  // «Toca el gato» (en 🌱 de 1.°: hay uno solo).
  sola(celdas) {
    const unicas = COSAS.filter((c) => lugaresDe(celdas, c).length === 1)
    if (!unicas.length) return null
    const c = elegir(unicas)
    return { texto: `toca ${art(c)} ${c[1]}`, lugar: lugaresDe(celdas, c)[0] }
  },
  // «Toca el gato de arriba»
  fila(celdas) {
    const varias = COSAS.filter((c) => lugaresDe(celdas, c).length >= 2)
    for (const c of mezclar(varias)) {
      const ls = lugaresDe(celdas, c)
      const f = fila(elegir(ls))
      const en = ls.filter((l) => fila(l) === f)
      if (en.length === 1)
        return { texto: `toca ${art(c)} ${c[1]} ${NOMBRE_FILA[f]}`, lugar: en[0] }
    }
    return null
  },
  // «Toca el gato que está al lado del perro»
  lado(celdas) {
    const varias = COSAS.filter((c) => lugaresDe(celdas, c).length >= 2)
    for (const c of mezclar(varias))
      for (const l of mezclar(lugaresDe(celdas, c))) {
        for (const v of [l - 1, l + 1]) {
          if (v < 0 || v >= celdas.length || !alLado(l, v) || !celdas[v]) continue
          const o = celdas[v]
          if (o[1] === c[1] || lugaresDe(celdas, o).length !== 1) continue
          const cumplen = lugaresDe(celdas, c).filter((x) => alLado(x, v))
          if (cumplen.length === 1)
            return {
              texto: `toca ${art(c)} ${c[1]} que está al lado ${del_(o)} ${o[1]}`,
              lugar: l,
            }
        }
      }
    return null
  },
  // «Toca el segundo globo de la fila de abajo» (contando desde la izquierda)
  orden(celdas) {
    const ORD = ['primer', 'segundo', 'tercer']
    for (const c of mezclar(COSAS)) {
      for (const f of mezclar([0, 1, 2])) {
        const en = lugaresDe(celdas, c).filter((l) => fila(l) === f)
        if (en.length < 2) continue
        const k = rnd(0, en.length - 1)
        const o = c[2] ? ['primera', 'segunda', 'tercera'][k] : ORD[k]
        return {
          texto: `toca ${c[2] ? 'la' : 'el'} ${o} ${c[1]} de la fila ${NOMBRE_FILA[f]}`,
          lugar: en[k],
        }
      }
    }
    return null
  },
}

// Qué órdenes salen por grado y nivel, y cuántos pasos tiene cada orden.
function plan(g, nivel) {
  const n = nivel === 'OK' ? 'L' : nivel
  if (Number(g) === 1)
    return {
      N: { tipos: ['sola'], pasos: 1, cosas: 5 },
      P: { tipos: ['fila', 'sola'], pasos: 1, cosas: 7 },
      L: { tipos: ['fila', 'lado'], pasos: 2, cosas: 8 },
    }[n]
  return {
    N: { tipos: ['fila', 'lado'], pasos: 2, cosas: 8 },
    P: { tipos: ['fila', 'lado', 'orden'], pasos: 2, cosas: 9 },
    L: { tipos: ['lado', 'orden', 'fila'], pasos: 3, cosas: 10 },
  }[n]
}

const PRIMERO = ['Primero', 'Después', 'Al final']

function unReto(g, nivel) {
  const p = plan(g, nivel)
  for (let intento = 0; intento < 200; intento++) {
    const celdas = repisa(p.cosas)
    const pasos = []
    for (let k = 0; k < p.pasos; k++) {
      const hecho = SIMPLES[p.tipos[(k + intento) % p.tipos.length]](celdas)
      if (!hecho || pasos.some((x) => x.lugar === hecho.lugar)) break
      pasos.push(hecho)
    }
    if (pasos.length !== p.pasos) continue
    const frase =
      pasos.length === 1
        ? `${pasos[0].texto[0].toUpperCase()}${pasos[0].texto.slice(1)}.`
        : pasos
            .map(
              (x, k) => `${k === pasos.length - 1 && k > 1 ? PRIMERO[2] : PRIMERO[k]}, ${x.texto}.`,
            )
            .join(' ')
    return { tipo: 'ordenes', celdas, pasos: pasos.map((x) => x.lugar), frase }
  }
  return null
}

export function armarOrdenes(g, nivel = 'N') {
  const retos = []
  for (let k = 0; retos.length < 6 && k < 60; k++) {
    // Si una repisa difícil no sale, se arma una del nivel de abajo: nunca se cuelga.
    const r = unReto(g, nivel) ?? unReto(g, nivel === 'L' ? 'P' : 'N')
    if (r) retos.push(r)
  }
  return retos
}

/** Los lugares que tocó, en orden. */
export const inicialOrdenes = () => []

export function revisarOrdenes(r, v) {
  const t = v ?? []
  if (!t.length) return { ok: false, msg: 'Toca lo que te pide la orden.' }
  if (t.length === r.pasos.length && t.every((x, k) => x === r.pasos[k]))
    return { ok: true, msg: '¡Eso es! Hiciste lo que te pidieron.' }
  const k = t.findIndex((x, i) => x !== r.pasos[i])
  if (k < 0) return { ok: false, msg: `Bien. ${PRIMERO[Math.min(t.length, 2)]}, ¿qué te pidieron?` }
  if (r.pasos.includes(t[k]))
    return { ok: false, msg: 'Tocaste lo correcto, pero en otro orden. Escucha otra vez.' }
  return { ok: false, msg: 'Ese no es. Escucha otra vez la orden.' }
}

export const pistaOrdenes = (r) => `La orden dice: «${r.frase}»`
export const respuestaOrdenes = (r) => [...r.pasos]

export const enunciadoOrdenes = (r, nivel) => ({
  titulo: nivel === 'N' ? r.frase : 'Escucha la orden y hazla',
  sub:
    r.pasos.length > 1
      ? `Son ${r.pasos.length} cosas para tocar, en orden.`
      : 'Toca 🔊 para escuchar otra vez.',
})
