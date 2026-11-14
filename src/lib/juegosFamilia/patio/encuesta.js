/**
 * «La encuesta del curso» (patio de juegos, 1.° a 6.°): armar el pictograma o
 * las barras con los votos y leer el gráfico. En 5.° y 6.° cada cuadrito vale 2
 * votos (la escala), que es lo que piden sus aprendizajes de gráficos.
 */
import { RETOS, elegir, mezclar, opcionesNum, rnd, veces } from './comun.js'

export const APRENDIZAJE_ENCUESTA = {
  1: 'mat-1-e-f1',
  2: 'mat-2-e-f1',
  3: 'mat-3-e-f1',
  4: 'mat-4-e-f1',
  5: 'mat-5-e-f1',
  6: 'mat-6-e-f1',
}

export const modosEncuesta = () => [
  {
    k: 'encuesta',
    nombre: 'La encuesta del curso',
    d: 'Arma el gráfico con los votos y responde preguntas.',
    ic: '📊',
  },
]

export const TEMAS_ENCUESTA = [
  {
    q: '¿Qué fruta te gusta más?',
    cats: [
      ['Plátano', '🍌'],
      ['Naranja', '🍊'],
      ['Mango', '🥭'],
      ['Manzana', '🍎'],
    ],
  },
  {
    q: '¿Qué deporte prefieres?',
    cats: [
      ['Fútbol', '⚽'],
      ['Vóley', '🏐'],
      ['Básquet', '🏀'],
      ['Atletismo', '🏃'],
    ],
  },
  {
    q: '¿Qué animal te gusta más?',
    cats: [
      ['Llama', '🦙'],
      ['Perro', '🐶'],
      ['Gato', '🐱'],
      ['Cóndor', '🦅'],
    ],
  },
  {
    q: '¿Cómo vienes a la escuela?',
    cats: [
      ['A pie', '🚶'],
      ['Micro', '🚌'],
      ['Teleférico', '🚡'],
      ['Bici', '🚲'],
    ],
  },
  {
    q: '¿Qué comida te gusta más?',
    cats: [
      ['Salteña', '🥟'],
      ['Sopa de maní', '🥣'],
      ['Silpancho', '🍳'],
      ['Pique', '🍖'],
    ],
  },
]

const conEscala = (grado) => Number(grado) >= 5

function datos(grado, max) {
  const tema = elegir(TEMAS_ENCUESTA)
  const esc = conEscala(grado) ? 2 : 1
  // Valores distintos: así «cuál tiene más» tiene una sola respuesta.
  const vals = mezclar(veces(max, (k) => (k + 1) * esc)).slice(0, 4)
  return { tema, esc, votos: vals }
}

function tipoDe(grado, nivel) {
  const k = { N: 0, P: 1, L: 2, OK: 2 }[nivel] ?? 0
  return (
    Number(grado) <= 2
      ? [['armar'], ['armar', 'cuantos', 'mas'], ['cuantos', 'diferencia']]
      : [
          ['armar', 'cuantos'],
          ['mas', 'menos', 'cuantos'],
          ['diferencia', 'total'],
        ]
  )[k]
}

function reto(grado, nivel) {
  const tipo = elegir(tipoDe(grado, nivel))
  const max = Number(grado) === 1 ? 6 : 8
  const { tema, esc, votos } = datos(grado, max)
  const base = { tipo, tema, esc, votos }
  if (tipo === 'armar') return base
  const i = rnd(0, 3)
  let j = rnd(0, 3)
  if (j === i) j = (i + 1) % 4
  const nombres = tema.cats.map((c) => c[0])
  if (tipo === 'mas' || tipo === 'menos') {
    const v = tipo === 'mas' ? Math.max(...votos) : Math.min(...votos)
    return { ...base, ok: nombres[votos.indexOf(v)], opciones: nombres }
  }
  if (tipo === 'cuantos')
    return {
      ...base,
      i,
      ok: votos[i],
      opciones: opcionesNum(votos[i], { trampas: esc > 1 ? [votos[i] / esc] : [], min: 0 }),
    }
  if (tipo === 'diferencia') {
    const [a, b] = votos[i] >= votos[j] ? [i, j] : [j, i]
    const d = votos[a] - votos[b]
    return {
      ...base,
      i: a,
      j: b,
      ok: d,
      opciones: opcionesNum(d, { trampas: [votos[a] + votos[b]], min: 0 }),
    }
  }
  const t = votos.reduce((x, y) => x + y, 0)
  return { ...base, ok: t, opciones: opcionesNum(t, { paso: esc, min: 1 }) }
}

export const armarEncuesta = (grado, nivel) => veces(RETOS, () => reto(grado, nivel))
export const inicialEncuesta = (r) => (r.tipo === 'armar' ? [0, 0, 0, 0] : null)

export function enunciadoEncuesta(r) {
  const n = (k) => r.tema.cats[k][0]
  if (r.tipo === 'armar')
    return {
      titulo: 'Arma el gráfico con los votos',
      sub: `${r.tema.q}${r.esc > 1 ? ' · Cada cuadrito vale 2 votos.' : ''}`,
    }
  if (r.tipo === 'mas') return { titulo: '¿Cuál eligieron más?', sub: r.tema.q }
  if (r.tipo === 'menos') return { titulo: '¿Cuál eligieron menos?', sub: r.tema.q }
  if (r.tipo === 'cuantos')
    return {
      titulo: `¿Cuántos votaron por ${n(r.i)}?`,
      sub: r.esc > 1 ? 'Cada cuadrito vale 2 votos.' : r.tema.q,
    }
  if (r.tipo === 'diferencia')
    return {
      titulo: `¿Cuántos votos más tiene ${n(r.i)} que ${n(r.j)}?`,
      sub: r.esc > 1 ? 'Cada cuadrito vale 2 votos.' : r.tema.q,
    }
  return {
    titulo: '¿Cuántas personas votaron en total?',
    sub: r.esc > 1 ? 'Cada cuadrito vale 2 votos.' : r.tema.q,
  }
}

export function revisarEncuesta(r, v) {
  if (r.tipo === 'armar') {
    const mal = r.votos.findIndex((x, k) => v[k] * r.esc !== x)
    if (mal < 0) return { ok: true, msg: '¡Sí! El gráfico muestra los votos.' }
    return {
      ok: false,
      msg: `Revisa ${r.tema.cats[mal][0]}: tiene ${r.votos[mal]} votos y tu barra dice ${v[mal] * r.esc}.`,
    }
  }
  if (v == null) return { ok: false, msg: 'Elige una respuesta.' }
  return v === r.ok
    ? { ok: true, msg: `¡Sí! ${explicarEncuesta(r)}` }
    : { ok: false, msg: 'Esa no. Mira el gráfico otra vez.' }
}

export function pistaEncuesta(r) {
  if (r.tipo === 'armar')
    return r.esc > 1
      ? 'Divide cada voto entre 2: 6 votos son 3 cuadritos.'
      : 'Sube cada barra tantos cuadritos como votos tiene.'
  if (r.tipo === 'mas') return 'Busca la barra más alta.'
  if (r.tipo === 'menos') return 'Busca la barra más baja.'
  if (r.tipo === 'cuantos')
    return r.esc > 1
      ? 'Cuenta los cuadritos de esa barra y multiplica por 2.'
      : 'Cuenta los cuadritos de esa barra.'
  if (r.tipo === 'diferencia') return 'Cuenta las dos barras y resta la más baja de la más alta.'
  return 'Suma los votos de las cuatro barras.'
}

export function explicarEncuesta(r) {
  const n = (k) => r.tema.cats[k][0]
  if (r.tipo === 'diferencia') return `${r.votos[r.i]} − ${r.votos[r.j]} = ${r.ok}.`
  if (r.tipo === 'total') return `${r.votos.join(' + ')} = ${r.ok}.`
  if (r.tipo === 'cuantos') return `${n(r.i)} tiene ${r.ok} votos.`
  return `Es ${r.ok}.`
}
export const respuestaEncuesta = (r) => (r.tipo === 'armar' ? r.votos.map((x) => x / r.esc) : r.ok)
