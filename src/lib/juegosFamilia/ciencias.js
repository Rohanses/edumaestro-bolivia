/**
 * Juegos de Ciencias Naturales y Ciencias Sociales de la cartilla (dueño,
 * 19-12-2026). Plan: https://claude.ai/artifact/WXXCqt92wKfYekHQ3QraXr.
 *
 * Estas materias no tienen aprendizajes fundamentales en el Anexo 1 de la
 * Estrategia Nacional (sólo Matemática y Lenguaje), así que sus juegos NO mueven
 * ninguna escalera ni dan chispas (las chispas viven en la fila de progreso de
 * un aprendizaje): suman a la medalla del tema de la cartilla, en el celular.
 *
 * Todos salen de seis moldes, y cada juego es sólo su banco de tarjetas:
 *   canastas  { grupos: { 'Grupo': 'tarjeta|tarjeta' }, pregunta? }  ¿a qué grupo va?
 *   mapa      igual que canastas, pero los grupos son lugares o regiones
 *   parejas   { pares: 'a=b|a=b', pregunta: '…{a}…' }               ¿con qué va?
 *   linea     { lineas: [{ titulo, pasos: 'a>b>c' }] }                ordena
 *   quehacer  { casos: [[situación, buena, mala, mala]], pregunta? }  ¿qué harías?
 *   dibujo    { titulo, partes: 'emoji pista=nombre|…', pregunta? }    pon cada nombre
 *   escucha   { lang: 'en-US', pares: 'lo que se toca=lo que se oye|…' } escucha y toca
 *   reto      { pasos: 'paso|paso', papa: 'qué mira el adulto' }          fuera de la pantalla
 *   ritmo     { patrones: [[título, 'x.xx']] }   x = palmada, . = silencio: repítelo
 *   camino    { mapas: ['K..|.#.|..M'], max? }   flechas para llevar a Kusi (K) a casa (M)
 *   pinta     { lienzos: [[título, guía]] }      pinta con el dedo sobre una guía
 *             (guía: 'linea' | 'zigzag' | 'onda' | 'espiral' | un emoji o una letra)
 *
 * Secundaria (planes HdexXshyL31jwVHPWL1gX4, U6vzwoXB91SpuzVrwpZoP4 y
 * D7oDUB8Vb11yLzRqseRXkH) suma cuatro moldes:
 *   pasos     { ejercicios: [{ e: '2x + 3 = 11', p: ['buena ~ mala ~ mala', …] }] }
 *             paso a paso: elige el paso siguiente; lo hecho queda arriba
 *   grafica   { casos: [[dibujo, pregunta, buena, mala, …]] }  mira el plano y elige
 *             (dibujo: 'p 2,3,A; r 2,1; q 1,0,-4; c 0,0,3; e 0,0,4,2; h 0,0,2,1;
 *              v 1; s 0,0,3,2; i -2,3,c,a'; ver leerGrafica)
 *   sudoku    { tableros: [['1234|3412|2143|4321', '1.34|3..2|2143|.32.']] } 4×4
 *   simulacro { preguntas: [[pregunta, buena, mala, …]], minutos }  con reloj
 *
 * Los moldes sirven también para Inglés, Valores, Música, Artes, Técnica y
 * Educación Física (plan SZrj9jA92GR7nicALkkXLL): mismas reglas, sin chispas.
 *
 * Las tarjetas se escriben en el archivo de cada grado (porGrado/cienciaN.js).
 */

import { MOLDES_PRACTICA, NOMBRE_PRACTICA, armarPractica } from './practica.js'

/** Los de Secundaria llevan `sec: true`: su grado es de otro nivel. */
// Se llena al cargarse cada nivel (porGrado.js para cada grado de Primaria, cienciasSecundaria.js),
// para que un niño de Primaria no baje los de Secundaria y al revés.
export const JUEGOS_CIENCIA = []
const porId = new Map()
/** Lo llama el archivo de cada nivel al cargarse. Dos veces el mismo, no duplica. */
export function registrarCiencias(lista) {
  for (const j of lista) {
    if (porId.has(j.id)) continue
    porId.set(j.id, j)
    JUEGOS_CIENCIA.push(j)
  }
}

export const MOLDES = [
  'canastas',
  'mapa',
  'parejas',
  'linea',
  'quehacer',
  'dibujo',
  'escucha',
  'reto',
  'ritmo',
  'camino',
  'pinta',
  'pasos',
  'grafica',
  'sudoku',
  'simulacro',
  ...MOLDES_PRACTICA,
]
export const NOMBRE_MOLDE = {
  ...NOMBRE_PRACTICA,
  canastas: 'Canastas',
  mapa: 'Mapa',
  parejas: 'Parejas',
  linea: 'Línea del tiempo',
  quehacer: '¿Qué harías?',
  dibujo: 'Arma el dibujo',
  escucha: 'Escucha y toca',
  reto: 'Reto en casa',
  ritmo: 'Ritmo',
  camino: 'Programa el camino',
  pinta: 'Pinta',
  pasos: 'Paso a paso',
  grafica: 'Gráfica',
  sudoku: 'Sudoku',
  simulacro: 'Simulacro',
}
export const RONDA = 6

export const juegoCiencia = (id) => porId.get(id) ?? null
export const juegosCienciaDe = (grado, area, sec = false) =>
  JUEGOS_CIENCIA.filter(
    (j) => j.grado === Number(grado) && Boolean(j.sec) === sec && (!area || j.area === area),
  )

export function mezclar(xs, rnd) {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const k = Math.floor(rnd() * (i + 1))
    ;[a[i], a[k]] = [a[k], a[i]]
  }
  return a
}
export const lista = (s) =>
  String(s)
    .split('|')
    .map((x) => x.trim())
    .filter(Boolean)

/** «🦴 Protege el cerebro» → ['🦴', 'Protege el cerebro'] (el emoji es opcional). */
export function conEmoji(s) {
  // También una imagen del banco («/familia/…webp texto»): los planetas en 3D.
  const img = /^(\/familia\/\S+\.webp)\s+(.*)$/.exec(s)
  if (img) return [img[1], img[2]]
  const m =
    /^(\p{Extended_Pictographic}[\uFE0F\u200D\p{Extended_Pictographic}\p{EMod}]*)\s+(.*)$/u.exec(s)
  return m ? [m[1], m[2]] : [null, s]
}

/** Opciones: la buena y hasta tres malas, distintas, mezcladas. */
function opciones(buena, otras, rnd) {
  const malas = mezclar(
    [...new Set(otras)].filter((x) => x !== buena),
    rnd,
  ).slice(0, 3)
  return mezclar([buena, ...malas], rnd)
}

const llenar = (plantilla, a) => plantilla.replace('{a}', a)

/** Hasta dos tarjetas de cada grupo, sin la que se pregunta: «ahí van…». */
function ejemplosDe(tarjetas, grupos, sin) {
  return Object.fromEntries(
    grupos.map((g) => [
      g,
      tarjetas
        .filter(([x, gg]) => gg === g && x !== sin)
        .slice(0, 2)
        .map(([x]) => conEmoji(x)[1]),
    ]),
  )
}

/** Las tarjetas de un juego de canastas o mapa: [[texto, grupo]]. */
export function tarjetasDe(j) {
  return Object.entries(j.data.grupos).flatMap(([g, ts]) => lista(ts).map((t) => [t, g]))
}

// ── Preguntas al revés (22-12-2026) ─────────────────────────────────────────
// Casi todos los juegos de la cartilla tenían 6 a 8 preguntas: el niño veía la
// misma ronda cada vez. Con los MISMOS datos (nada inventado) se pregunta
// también al revés: en vez de «¿A qué grupo va el sapo?», «¿Cuál va en
// Anfibios?» con una tarjeta de ese grupo y otras de grupos distintos. Así cada
// juego tiene muchas más preguntas distintas sin escribir ni pesar más.
const PARTE_AL_REVES = 0.4
// La tarjeta como opción: con su emoji (ayuda a quien todavía no lee), pero
// sin la ruta de la imagen 3D, que no se puede mostrar en un botón.
const opcionDeTarjeta = (x) => (x.startsWith('/familia/') ? conEmoji(x)[1] : x)

/** «¿Cuál va en Anfibios?»: una de ese grupo y hasta tres de otros. Null si no toca o no se puede. */
function alRevesCanasta(j, tarjetas, t, g, usados, rnd) {
  if (usados.has(g) || rnd() >= PARTE_AL_REVES) return null
  const texto = opcionDeTarjeta
  const delGrupo = new Set(tarjetas.filter(([, gg]) => gg === g).map(([x]) => texto(x)))
  const buena = texto(t)
  // Una tarjeta escrita igual en dos grupos no sirve de opción mala.
  const malas = [...new Set(tarjetas.filter(([, gg]) => gg !== g).map(([x]) => texto(x)))].filter(
    (x) => !delGrupo.has(x),
  )
  if (malas.length < 1) return null
  usados.add(g)
  return {
    tipo: 'mc',
    pregunta: j.molde === 'mapa' ? `¿Cuál es de «${g}»?` : `¿Cuál va en «${g}»?`,
    tarjeta: null,
    emoji: null,
    correcta: buena,
    ops: mezclar([buena, ...mezclar(malas, rnd).slice(0, 3)], rnd),
    alReves: true,
  }
}

/** «¿Cuál va con madera?»: sólo si esa respuesta es de una sola pareja. */
function alRevesPareja(pares, a, b, usados, rnd) {
  if (usados.has(b) || rnd() >= PARTE_AL_REVES) return null
  if (pares.filter(([, bb]) => bb === b).length !== 1) return null
  const texto = opcionDeTarjeta
  const buena = texto(a)
  const malas = [...new Set(pares.filter(([, bb]) => bb !== b).map(([x]) => texto(x)))].filter(
    (x) => x !== buena,
  )
  if (malas.length < 1) return null
  usados.add(b)
  return {
    tipo: 'mc',
    pregunta: `¿Cuál va con «${b}»?`,
    tarjeta: null,
    emoji: null,
    correcta: buena,
    ops: mezclar([buena, ...mezclar(malas, rnd).slice(0, 3)], rnd),
    alReves: true,
  }
}

/** «En el ciclo del agua, ¿qué va primero?»: dos pasos de una línea, sin repetir pregunta. */
function antesQue(lineas, rnd, cuantos) {
  const pares = lineas.flatMap((l) => {
    const ps = l.pasos.split('>').map((x) => x.trim())
    return ps.flatMap((a, i) => ps.slice(i + 1).map((b) => [l.titulo, a, b]))
  })
  return mezclar(pares, rnd)
    .slice(0, cuantos)
    .map(([titulo, a, b]) => ({
      tipo: 'mc',
      pregunta: `En «${titulo}», ¿qué va primero?`,
      // Va en la tarjeta (no se muestra otra cosa): así dos de la misma línea no se confunden.
      tarjeta: `${a} o ${b}`,
      emoji: null,
      correcta: a,
      ops: mezclar([a, b], rnd),
      alReves: true,
    }))
}

/**
 * Una ronda del juego: hasta seis pasos. Cada paso es
 *   { tipo: 'mc', pregunta, tarjeta, emoji, ops, correcta }   elegir una
 *   { tipo: 'orden', titulo, pasos }                         ordenar (línea del tiempo)
 * En «Arma el dibujo» la ronda trae además `hoja`: todas las partes, para ir
 * poniendo cada nombre en su lugar.
 */
/** El primero fijo y tres de los demás, al azar y en desorden. */
const primeroYTres = (xs, rnd) => [xs[0], ...mezclar(xs.slice(1), rnd).slice(0, 3)]

export function armarCiencia(j, rnd = Math.random) {
  const d = j.data
  if (j.molde === 'canastas' || j.molde === 'mapa') {
    const grupos = Object.keys(d.grupos)
    const pregunta = d.pregunta ?? (j.molde === 'mapa' ? '¿Dónde va?' : '¿A qué grupo va?')
    const tarjetas = tarjetasDe(j)
    const usados = new Set()
    const pasos = mezclar(tarjetas, rnd)
      .slice(0, RONDA)
      .map(([t, g]) => {
        const alReves = alRevesCanasta(j, tarjetas, t, g, usados, rnd)
        if (alReves) return alReves
        const [emoji, texto] = conEmoji(t)
        const ops = opciones(g, grupos, rnd)
        return {
          tipo: 'mc',
          pregunta: llenar(pregunta, texto),
          tarjeta: d.pregunta?.includes('{a}') ? null : texto,
          emoji,
          correcta: g,
          ops,
          // El error explicado (informe de calidad, 30-12-2026): la tabla
          // «¿va aquí?» con otras tarjetas del mismo banco, nada inventado.
          dibujo: {
            tipo: 'canasta',
            tarjeta: texto,
            grupo: g,
            grupos: ops,
            ejemplos: ejemplosDe(tarjetas, ops, t),
          },
        }
      })
    return { pasos }
  }
  if (j.molde === 'parejas') {
    const pares = lista(d.pares).map((p) => p.split('=').map((x) => x.trim()))
    const bs = pares.map(([, b]) => b)
    const usados = new Set()
    const pasos = mezclar(pares, rnd)
      .slice(0, RONDA)
      .map(([a, b]) => {
        const alReves = alRevesPareja(pares, a, b, usados, rnd)
        if (alReves) return alReves
        const [emoji, texto] = conEmoji(a)
        return {
          tipo: 'mc',
          pregunta: llenar(d.pregunta, texto),
          tarjeta: d.pregunta.includes('{a}') ? null : texto,
          emoji,
          correcta: b,
          ops: opciones(b, bs, rnd),
        }
      })
    return { pasos }
  }
  if (j.molde === 'quehacer') {
    const pasos = mezclar(d.casos, rnd)
      .slice(0, RONDA)
      .map(([sit, buena, ...malas]) => ({
        tipo: 'mc',
        pregunta: d.pregunta ?? '¿Qué harías?',
        tarjeta: sit,
        emoji: null,
        correcta: buena,
        ops: opciones(buena, malas, rnd),
      }))
    return { pasos }
  }
  if (j.molde === 'linea') {
    const ordenes = mezclar(d.lineas, rnd)
      .slice(0, 3)
      .map((l) => ({
        tipo: 'orden',
        titulo: l.titulo,
        pasos: l.pasos.split('>').map((x) => x.trim()),
      }))
    // Y dos de «¿qué va primero?» (22-12-2026): con una o dos líneas, la ronda
    // era siempre la misma. Salen de las mismas líneas, en su mismo orden.
    return { pasos: [...ordenes, ...antesQue(d.lineas, rnd, 2)] }
  }
  if (j.molde === 'dibujo') {
    const hoja = lista(d.partes).map((p) => {
      const [pista, nombre] = p.split('=').map((x) => x.trim())
      const [emoji, texto] = conEmoji(pista)
      return { emoji, pista: texto, nombre }
    })
    const nombres = hoja.map((h) => h.nombre)
    const pasos = mezclar(
      hoja.map((h, k) => ({ ...h, k })),
      rnd,
    )
      .slice(0, RONDA)
      .map((h) => ({
        tipo: 'mc',
        pregunta: d.pregunta ?? '¿Cómo se llama?',
        tarjeta: h.pista,
        emoji: h.emoji,
        correcta: h.nombre,
        ops: opciones(h.nombre, nombres, rnd),
        parte: h.k,
      }))
    return { pasos, hoja, titulo: d.titulo }
  }
  if (j.molde === 'escucha') {
    const pares = lista(d.pares).map((p) => p.split('=').map((x) => x.trim()))
    const vistos = pares.map(([a]) => a)
    const pasos = mezclar(pares, rnd)
      .slice(0, RONDA)
      .map(([a, oir]) => ({
        tipo: 'mc',
        pregunta: d.pregunta ?? '¿Qué escuchaste? Toca el dibujo.',
        tarjeta: oir,
        oculta: true,
        oir,
        lang: d.lang ?? 'en-US',
        emoji: null,
        correcta: a,
        ops: opciones(a, vistos, rnd),
      }))
    return { pasos }
  }
  if (j.molde === 'reto') {
    return { pasos: [{ tipo: 'reto', pasos: lista(d.pasos), papa: d.papa }] }
  }
  if (j.molde === 'ritmo') {
    // El primero queda fijo (el más fácil, para entrar) y los otros tres
    // rotan: antes la ronda era siempre la misma (revisión 30-12-2026).
    const pasos = primeroYTres(d.patrones, rnd).map(([titulo, patron]) => ({
      tipo: 'ritmo',
      titulo,
      patron: [...patron],
    }))
    return { pasos }
  }
  if (j.molde === 'camino') {
    const pasos = primeroYTres(d.mapas, rnd).map((m) => ({
      tipo: 'camino',
      ...leerMapa(m),
      max: d.max ?? null,
    }))
    return { pasos }
  }
  if (j.molde === 'pinta') {
    return {
      pasos: primeroYTres(d.lienzos, rnd).map(([titulo, guia]) => ({
        tipo: 'pinta',
        titulo,
        guia,
      })),
    }
  }
  if (j.molde === 'pasos') {
    const pasos = []
    for (const ej of mezclar(d.ejercicios, rnd)) {
      if (pasos.length >= RONDA - 1) break
      const hechos = []
      for (const linea of ej.p) {
        const [buena, ...malas] = linea.split('~').map((x) => x.trim())
        pasos.push({
          tipo: 'mc',
          pregunta: d.pregunta ?? '¿Cuál es el paso siguiente?',
          tarjeta: [ej.e, ...hechos].join('\n'),
          emoji: null,
          correcta: buena,
          ops: opciones(buena, malas, rnd),
          pista: ej.pista ?? null,
        })
        hechos.push(buena)
      }
    }
    return { pasos }
  }
  if (j.molde === 'grafica') {
    const pasos = mezclar(d.casos, rnd)
      .slice(0, RONDA)
      .map(([dibujo, pregunta, buena, ...malas]) => ({
        tipo: 'mc',
        pregunta,
        tarjeta: null,
        emoji: null,
        grafica: leerGrafica(dibujo),
        // Dueño, 21-12-2026 («Mueve la parábola»: mostrar la ecuación): la
        // parábola va con su ecuación, salvo cuando eso es lo que se pregunta.
        ecuacion: /ecuaci/i.test(pregunta) ? null : ecuacionParabola(leerGrafica(dibujo)),
        correcta: buena,
        ops: opciones(buena, malas, rnd),
      }))
    return { pasos }
  }
  if (j.molde === 'sudoku') {
    const [sol, mascara] = d.tableros[Math.floor(rnd() * d.tableros.length)]
    const S = sol.split('|').map((f) => [...f])
    const M = mascara.split('|').map((f) => [...f])
    const huecos = []
    M.forEach((f, r) => f.forEach((ch, c) => ch === '.' && huecos.push([r, c])))
    const pasos = huecos.slice(0, RONDA).map(([r, c]) => {
      const cuadro = M.map((f, rr) => f.map((ch, cc) => (rr === r && cc === c ? '⭐' : ch)))
      M[r][c] = S[r][c]
      return {
        tipo: 'mc',
        pregunta:
          d.pregunta ?? '¿Qué número va en la ⭐? Cada fila, columna y cuadrado lleva 1, 2, 3 y 4.',
        tarjeta: null,
        emoji: null,
        cuadro,
        correcta: S[r][c],
        ops: ['1', '2', '3', '4'],
      }
    })
    return { pasos }
  }
  if (j.molde === 'simulacro') {
    const pasos = mezclar(d.preguntas, rnd)
      .slice(0, 10)
      .map(([q, buena, ...malas]) => ({
        tipo: 'mc',
        pregunta: '¿Cuál es la respuesta?',
        tarjeta: q,
        emoji: null,
        correcta: buena,
        ops: opciones(buena, malas, rnd),
      }))
    return { pasos, reloj: (d.minutos ?? 10) * 60 }
  }
  const practica = armarPractica(j, rnd)
  if (practica) return practica
  throw new Error(`Molde desconocido: ${j.molde}`)
}

// ── Gráfica: el plano cartesiano de Secundaria ──────────────────────────────
const FIGURA = {
  p: 'punto', // x,y[,etiqueta]
  r: 'recta', // m,b        y = m·x + b
  v: 'vertical', // a       x = a
  q: 'parabola', // a,h,k   y = a·(x − h)² + k
  c: 'circunferencia', // h,k,r
  e: 'elipse', // h,k,a,b
  h: 'hiperbola', // h,k,a,b  (x−h)²/a² − (y−k)²/b² = 1
  s: 'flecha', // x1,y1,x2,y2  un vector
  i: 'intervalo', // a,b,[c|a],[c|a]  en la recta numérica: cerrado o abierto
}

/** 'p 2,3,A; r 2,1' → [{ f: 'punto', n: [2, 3], etiqueta: 'A' }, { f: 'recta', n: [2, 1] }] */
export function leerGrafica(dibujo) {
  return String(dibujo)
    .split(';')
    .map((x) => x.trim())
    .filter(Boolean)
    .map((parte) => {
      const [k, resto = ''] = parte.split(/\s+(.*)/)
      const f = FIGURA[k]
      if (!f) throw new Error(`Figura desconocida: ${parte}`)
      const vals = resto.split(',').map((x) => x.trim())
      if (f === 'intervalo') return { f, n: vals.slice(0, 2).map(Number), cierre: vals.slice(2, 4) }
      const n = vals.filter((x) => x !== '' && !Number.isNaN(Number(x))).map(Number)
      const etiqueta = vals.find((x) => x !== '' && Number.isNaN(Number(x))) ?? null
      return { f, n, etiqueta }
    })
}
const conSigno = (v) => (v < 0 ? ` − ${-v}` : ` + ${v}`)
/** La ecuación de la (única) parábola del dibujo: y = a(x − h)² + k, escrita como en el cuaderno. */
export function ecuacionParabola(figuras) {
  const q = figuras.filter((x) => x.f === 'parabola')
  if (q.length !== 1) return null
  const [a, h, k] = q[0].n
  const base = h ? `(x${conSigno(-h)})²` : 'x²'
  const coef = a === 1 ? '' : a === -1 ? '−' : a < 0 ? `−${-a}` : String(a)
  return `y = ${coef}${base}${k ? conSigno(k) : ''}`
}
export const ARGUMENTOS_FIGURA = {
  punto: 2,
  recta: 2,
  vertical: 1,
  parabola: 3,
  circunferencia: 3,
  elipse: 4,
  hiperbola: 4,
  flecha: 4,
  intervalo: 2,
}

// ── Programa el camino ───────────────────────────────────────────────────────
export const FLECHAS = { '⬆️': [-1, 0], '⬇️': [1, 0], '⬅️': [0, -1], '➡️': [0, 1] }

/** 'K..|.#.|..M' → filas, inicio, meta y muros. */
export function leerMapa(m) {
  const filas = m.split('|').map((f) => [...f])
  const buscar = (ch) => {
    for (let r = 0; r < filas.length; r++) {
      const c = filas[r].indexOf(ch)
      if (c >= 0) return [r, c]
    }
    return null
  }
  return { filas, inicio: buscar('K'), meta: buscar('M') }
}

/**
 * Corre el programa de flechas: { ok, choco (n.° de paso o null), camino }.
 * Choca si sale del tablero o pisa una piedra (#).
 */
export function correrCamino(mapa, programa) {
  let [r, c] = mapa.inicio
  const camino = [[r, c]]
  for (let k = 0; k < programa.length; k++) {
    const [dr, dc] = FLECHAS[programa[k]]
    const nr = r + dr
    const nc = c + dc
    if (!mapa.filas[nr]?.[nc] || mapa.filas[nr][nc] === '#')
      return { ok: false, choco: k + 1, camino }
    r = nr
    c = nc
    camino.push([r, c])
  }
  const ok = r === mapa.meta[0] && c === mapa.meta[1]
  return { ok, choco: null, camino }
}

/** El camino más corto (para la prueba y para la pista): número de flechas o null. */
export function caminoMasCorto(mapa) {
  const key = ([r, c]) => `${r},${c}`
  const vistos = new Set([key(mapa.inicio)])
  let frente = [mapa.inicio]
  for (let d = 0; frente.length; d++) {
    const sig = []
    for (const [r, c] of frente) {
      if (r === mapa.meta[0] && c === mapa.meta[1]) return d
      for (const [dr, dc] of Object.values(FLECHAS)) {
        const p = [r + dr, c + dc]
        const ch = mapa.filas[p[0]]?.[p[1]]
        if (!ch || ch === '#' || vistos.has(key(p))) continue
        vistos.add(key(p))
        sig.push(p)
      }
    }
    frente = sig
  }
  return null
}
