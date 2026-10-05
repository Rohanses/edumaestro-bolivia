/**
 * Los pasatiempos de la cartilla, sin dibujar: qué letras van dónde. Funciones
 * puras, con semilla, para que la hoja que se fotocopia y las respuestas de la
 * guía del maestro salgan iguales en cada descarga.
 */

/** Un generador con semilla (la misma semilla, la misma hoja). */
export function azar(semilla) {
  let s = 0
  for (const ch of String(semilla)) s = (s * 31 + ch.charCodeAt(0)) >>> 0
  return () => {
    s = (s * 1664525 + 1013904223) >>> 0
    return s / 2 ** 32
  }
}

export const sinTildes = (p) => String(p).normalize('NFD').replace(/[̀-ͯ]/g, '').toUpperCase()

/** Mezcla con semilla (Fisher-Yates). */
export function mezclar(lista, semilla) {
  const r = azar(semilla)
  const copia = [...lista]
  for (let i = copia.length - 1; i > 0; i -= 1) {
    const j = Math.floor(r() * (i + 1))
    ;[copia[i], copia[j]] = [copia[j], copia[i]]
  }
  return copia
}

/** Arma la sopa: sólo horizontal y vertical, que es lo que lee un niño de 9 años. */
export function armarSopa(palabras, lado = 12, semilla = 'sopa') {
  const r = azar(semilla + palabras.join())
  const grilla = Array.from({ length: lado }, () => Array(lado).fill(''))
  const colocadas = []
  for (const original of [...palabras].sort((a, b) => b.length - a.length)) {
    const p = sinTildes(original)
    if (p.length > lado) continue
    for (let intento = 0; intento < 200; intento += 1) {
      const vertical = r() < 0.5
      const fila = Math.floor(r() * (vertical ? lado - p.length + 1 : lado))
      const col = Math.floor(r() * (vertical ? lado : lado - p.length + 1))
      const cabe = [...p].every((letra, k) => {
        const actual = grilla[fila + (vertical ? k : 0)][col + (vertical ? 0 : k)]
        return actual === '' || actual === letra
      })
      if (!cabe) continue
      ;[...p].forEach((letra, k) => {
        grilla[fila + (vertical ? k : 0)][col + (vertical ? 0 : k)] = letra
      })
      colocadas.push(original)
      break
    }
  }
  const ABC = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
  for (const fila of grilla)
    for (let j = 0; j < lado; j += 1) if (!fila[j]) fila[j] = ABC[Math.floor(r() * ABC.length)]
  return { grilla, colocadas }
}

/**
 * Un crucigrama pequeño: cada palabra nueva cruza a una ya puesta. Las que no
 * encuentran cruce se dejan fuera (mejor 5 bien cruzadas que 7 sueltas).
 *
 * @param entradas [{ palabra, pista }] palabra sin tildes, en mayúsculas
 * @returns { filas, columnas, celdas: Map('f,c' → letra), entradas: [{ numero, fila, col, dir, palabra, pista }] }
 */
export function armarCrucigrama(entradas, { maximo = 7, tope = 13, semilla = 'cruci' } = {}) {
  const celdas = new Map() // 'f,c' → { letra, h, v }
  const puestas = []
  const k = (f, c) => `${f},${c}`
  const libre = (f, c) => !celdas.has(k(f, c))

  const sePuede = (palabra, f, c, dir) => {
    const df = dir === 'v' ? 1 : 0
    const dc = dir === 'h' ? 1 : 0
    // Ni antes ni después de la palabra puede haber letra: se leerían juntas.
    if (!libre(f - df, c - dc) || !libre(f + df * palabra.length, c + dc * palabra.length))
      return false
    let cruces = 0
    for (let i = 0; i < palabra.length; i += 1) {
      const ff = f + df * i
      const cc = c + dc * i
      const actual = celdas.get(k(ff, cc))
      if (actual) {
        if (actual.letra !== palabra[i] || actual[dir]) return false
        cruces += 1
      } else if (
        // Una letra nueva no puede tocar de costado a otra: formaría palabras raras.
        !libre(ff + dc, cc + df) ||
        !libre(ff - dc, cc - df)
      )
        return false
    }
    return cruces > 0
  }
  const poner = (e, f, c, dir) => {
    for (let i = 0; i < e.palabra.length; i += 1) {
      const ff = f + (dir === 'v' ? i : 0)
      const cc = c + (dir === 'h' ? i : 0)
      const actual = celdas.get(k(ff, cc)) ?? { letra: e.palabra[i] }
      celdas.set(k(ff, cc), { ...actual, [dir]: true })
    }
    puestas.push({ ...e, fila: f, col: c, dir })
  }
  const caja = () => {
    const fs = [...celdas.keys()].map((x) => Number(x.split(',')[0]))
    const cs = [...celdas.keys()].map((x) => Number(x.split(',')[1]))
    return { f0: Math.min(...fs), f1: Math.max(...fs), c0: Math.min(...cs), c1: Math.max(...cs) }
  }

  const lista = mezclar(entradas, semilla).sort((a, b) => b.palabra.length - a.palabra.length)
  if (!lista.length) return { filas: 0, columnas: 0, celdas: new Map(), entradas: [] }
  poner(lista[0], 0, 0, 'h')
  for (const e of lista.slice(1)) {
    if (puestas.length >= maximo) break
    let mejor = null
    for (const p of puestas)
      for (let i = 0; i < p.palabra.length; i += 1)
        for (let j = 0; j < e.palabra.length; j += 1) {
          if (p.palabra[i] !== e.palabra[j]) continue
          const dir = p.dir === 'h' ? 'v' : 'h'
          const f = p.dir === 'h' ? p.fila - j : p.fila + i
          const c = p.dir === 'h' ? p.col + i : p.col - j
          if (!sePuede(e.palabra, f, c, dir)) continue
          // Gana la que deja el crucigrama más compacto.
          const b = caja()
          const alto =
            Math.max(b.f1, f + (dir === 'v' ? e.palabra.length - 1 : 0)) - Math.min(b.f0, f) + 1
          const ancho =
            Math.max(b.c1, c + (dir === 'h' ? e.palabra.length - 1 : 0)) - Math.min(b.c0, c) + 1
          if (alto > tope || ancho > tope) continue
          const area = alto * ancho
          if (!mejor || area < mejor.area) mejor = { f, c, dir, area }
        }
    if (mejor) poner(e, mejor.f, mejor.c, mejor.dir)
  }

  // Se lleva todo a (0,0) y se numera de arriba abajo y de izquierda a derecha.
  const b = caja()
  const normal = new Map()
  for (const [clave, v] of celdas) {
    const [f, c] = clave.split(',').map(Number)
    normal.set(k(f - b.f0, c - b.c0), v.letra)
  }
  const ordenadas = puestas
    .map((e) => ({ ...e, fila: e.fila - b.f0, col: e.col - b.c0 }))
    .sort((x, y) => x.fila - y.fila || x.col - y.col)
  const numeros = new Map()
  for (const e of ordenadas)
    if (!numeros.has(k(e.fila, e.col))) numeros.set(k(e.fila, e.col), numeros.size + 1)
  return {
    filas: b.f1 - b.f0 + 1,
    columnas: b.c1 - b.c0 + 1,
    celdas: normal,
    entradas: ordenadas.map((e) => ({ ...e, numero: numeros.get(k(e.fila, e.col)) })),
  }
}

/**
 * Un laberinto perfecto (un solo camino entre dos casillas) por «retroceso»:
 * se cava al azar hasta un callejón y se vuelve atrás. Entrada arriba a la
 * izquierda, salida abajo a la derecha.
 *
 * @returns muros[f][c] = { n, s, e, o } (true = hay pared)
 */
export function armarLaberinto(columnas, filas, semilla = 'laberinto') {
  const r = azar(semilla)
  const muros = Array.from({ length: filas }, () =>
    Array.from({ length: columnas }, () => ({ n: true, s: true, e: true, o: true })),
  )
  const visto = Array.from({ length: filas }, () => Array(columnas).fill(false))
  const pila = [[0, 0]]
  visto[0][0] = true
  const PASOS = [
    ['n', -1, 0, 's'],
    ['s', 1, 0, 'n'],
    ['e', 0, 1, 'o'],
    ['o', 0, -1, 'e'],
  ]
  while (pila.length) {
    const [f, c] = pila.at(-1)
    const opciones = PASOS.filter(([, df, dc]) => {
      const ff = f + df
      const cc = c + dc
      return ff >= 0 && ff < filas && cc >= 0 && cc < columnas && !visto[ff][cc]
    })
    if (!opciones.length) {
      pila.pop()
      continue
    }
    const [lado, df, dc, opuesto] = opciones[Math.floor(r() * opciones.length)]
    muros[f][c][lado] = false
    muros[f + df][c + dc][opuesto] = false
    visto[f + df][c + dc] = true
    pila.push([f + df, c + dc])
  }
  return muros
}

/**
 * «Completa la palabra»: se esconden algunas letras, nunca la primera, y nunca
 * todas las vocales (sin ninguna, un niño de 9 años no la reconoce).
 * @returns [{ letra, oculta }]
 */
export function conHuecos(palabra, semilla = 'huecos') {
  const r = azar(semilla + palabra)
  const letras = [...palabra]
  const cuantas = Math.max(1, Math.round((letras.length - 1) * 0.45))
  const posibles = mezclar(
    letras.map((_, i) => i).slice(1),
    `${semilla}${palabra}${Math.floor(r() * 1000)}`,
  )
  const ocultas = new Set(posibles.slice(0, cuantas))
  const vocales = letras.map((l, i) => (/[AEIOU]/.test(l) ? i : -1)).filter((i) => i >= 0)
  if (vocales.length && vocales.every((i) => ocultas.has(i))) ocultas.delete(vocales[0])
  return letras.map((letra, i) => ({ letra, oculta: ocultas.has(i) }))
}

/**
 * Los puntos de «une los puntos», en orden y en coordenadas de 0 a 1. Formas
 * que un niño reconoce al terminar: es la gracia del juego.
 */
export function puntosDeFigura(nombre) {
  const circulo = (n, rx = 0.45, ry = 0.45, cx = 0.5, cy = 0.5, desde = -Math.PI / 2) =>
    Array.from({ length: n }, (_, i) => {
      const a = desde + (i * 2 * Math.PI) / n
      return [cx + rx * Math.cos(a), cy + ry * Math.sin(a)]
    })
  switch (nombre) {
    case 'estrella':
      return Array.from({ length: 10 }, (_, i) => {
        const rr = i % 2 === 0 ? 0.48 : 0.2
        const a = -Math.PI / 2 + (i * Math.PI) / 5
        return [0.5 + rr * Math.cos(a), 0.52 + rr * Math.sin(a)]
      })
    case 'corazon':
      return Array.from({ length: 18 }, (_, i) => {
        const t = Math.PI - (i * 2 * Math.PI) / 18
        const x = 16 * Math.sin(t) ** 3
        const y = 13 * Math.cos(t) - 5 * Math.cos(2 * t) - 2 * Math.cos(3 * t) - Math.cos(4 * t)
        return [0.5 + x / 36, 0.48 - y / 36]
      })
    case 'medalla':
      // La cinta en V y el círculo de la medalla.
      return [
        [0.3, 0.02],
        [0.42, 0.02],
        [0.5, 0.28],
        [0.58, 0.02],
        [0.7, 0.02],
        [0.6, 0.36],
        ...circulo(12, 0.3, 0.3, 0.5, 0.66, -Math.PI / 2 + 0.6).slice(0, 11),
        [0.4, 0.36],
      ]
    case 'torre':
      return [
        [0.25, 0.95],
        [0.75, 0.95],
        [0.75, 0.82],
        [0.66, 0.78],
        [0.62, 0.35],
        [0.72, 0.3],
        [0.72, 0.08],
        [0.62, 0.08],
        [0.62, 0.16],
        [0.55, 0.16],
        [0.55, 0.08],
        [0.45, 0.08],
        [0.45, 0.16],
        [0.38, 0.16],
        [0.38, 0.08],
        [0.28, 0.08],
        [0.28, 0.3],
        [0.38, 0.35],
        [0.34, 0.78],
        [0.25, 0.82],
      ]
    case 'paleta':
      return [
        ...circulo(14, 0.3, 0.32, 0.5, 0.36, Math.PI / 2 + 0.45).slice(0, 13),
        [0.44, 0.7],
        [0.44, 0.97],
        [0.56, 0.97],
        [0.56, 0.7],
      ]
    case 'balon':
    default:
      return circulo(16)
  }
}

/**
 * Qué pasatiempo lleva la página «¡Juego y aprendo!» de cada clase: rotan, así
 * las cuatro clases de un mes no repiten. La sopa entra sólo donde la guía no
 * la trae ya en su página.
 */
const ROTACION = ['crucigrama', 'laberinto', 'unir', 'recortar', 'completar', 'puntos', 'sopa']
export function pasatiempoDeLaClase(guia, numero = 1) {
  const conSopa = (guia?.pagina?.bloques ?? []).some((b) => b.tipo === 'sopa')
  const lista = conSopa ? ROTACION.filter((x) => x !== 'sopa') : ROTACION
  return lista[(Math.max(1, Number(numero) || 1) - 1) % lista.length]
}
