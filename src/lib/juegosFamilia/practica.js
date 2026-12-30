/**
 * Aprender haciendo, dentro de la plataforma (dueño, 30-12-2026: «en artes
 * plásticas no son preguntas son actividades prácticas, pintura, saturación de
 * color, técnicas de dibujo… y para las demás materias que requieran práctica
 * más que teoría como en música y quizá algunas actividades de ciencias
 * naturales»). Antes casi todos los juegos de las materias chicas eran
 * preguntas que sólo respondía quien ya tenía la cartilla del colegio.
 *
 * Dos cosas viven aquí:
 *
 * 1. «Aprende primero» (`leccionDe`): una mini clase armada con las MISMAS
 *    tarjetas del juego, antes de la primera pregunta. Nada inventado: si el
 *    juego pregunta «¿Para qué sirve el voleo?», la lección ya lo mostró.
 *
 * 2. Cinco moldes prácticos (los arma `armarPractica`, los dibuja Practica.jsx):
 *    color        { retos: [{ meta: 'r1 y1', texto, explica, botes? }] }
 *                 mezcla pinturas en la pantalla hasta llegar al color pedido
 *                 (r rojo, y amarillo, b azul, w blanco, k negro, g gris)
 *    tecnica      { tecnicas: [[título, guía, 'cómo|se|hace', paleta?]] }
 *                 ve cómo se hace la técnica y practícala con el dedo
 *    sesion       { ejercicios: [{ nombre, emoji, como, seg | reps }], papa }
 *                 Ed. Física guiada: cómo se hace, reloj o conteo, tu marca
 *    melodia      { melodias: [[título, 'do re mi …']] }
 *                 escucha la melodía en el xilófono y tócala tú
 *    experimento  { experimentos: [{ titulo, materiales, prediccion, pasos,
 *                   observa, explica }] }   predice, hazlo, mira, entiende
 */

const lista = (s) =>
  (Array.isArray(s) ? s : String(s ?? '').split('|')).map((x) => String(x).trim()).filter(Boolean)

function mezclar(xs, rnd) {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const k = Math.floor(rnd() * (i + 1))
    ;[a[i], a[k]] = [a[k], a[i]]
  }
  return a
}
const primeroYTres = (xs, rnd) => [xs[0], ...mezclar(xs.slice(1), rnd).slice(0, 3)]

function conEmoji(s) {
  const img = /^(\/familia\/\S+\.webp)\s+(.*)$/.exec(s)
  if (img) return [null, img[2]]
  const m =
    /^(\p{Extended_Pictographic}[\uFE0F\u200D\p{Extended_Pictographic}\p{EMod}]*)\s+(.*)$/u.exec(s)
  return m ? [m[1], m[2]] : [null, s]
}

export const MOLDES_PRACTICA = ['color', 'tecnica', 'sesion', 'melodia', 'experimento']
export const NOMBRE_PRACTICA = {
  color: 'Taller de color',
  tecnica: 'Técnicas de dibujo',
  sesion: 'Sesión guiada',
  melodia: 'Xilófono',
  experimento: 'Experimento en casa',
}
/** Cuántas piezas necesita cada molde para que dos rondas no sean iguales. */
// Un experimento basta: se hace de verdad y se repite igual (dueño, 30-12-2026: un tema, una práctica).
export const MINIMO_PRACTICA = { color: 4, tecnica: 4, sesion: 3, melodia: 4, experimento: 1 }

// ═══════════════════════════ 1. APRENDE PRIMERO ════════════════════════════
const POR_PAGINA = 4

function enPaginas(titulo, items, intro) {
  const out = []
  for (let i = 0; i < items.length; i += POR_PAGINA)
    out.push({
      titulo: i ? `${titulo} (sigue)` : titulo,
      intro: i ? null : intro,
      items: items.slice(i, i + POR_PAGINA),
    })
  return out
}

const item = (s, detalle = null, extra = {}) => {
  const [emoji, texto] = conEmoji(s)
  return { emoji, texto, detalle, ...extra }
}

/**
 * La mini clase de un juego de preguntas, con sus propias tarjetas. Null si el
 * molde ya es práctico (pinta, reto, ritmo…) o es de razonar (pasos, gráfica).
 */
export function leccionDe(j) {
  const d = j.data ?? {}
  if (j.molde === 'canastas' || j.molde === 'mapa') {
    const paginas = Object.entries(d.grupos).flatMap(([g, ts]) =>
      enPaginas(
        j.molde === 'mapa' ? `Es de ${g}` : g,
        lista(ts).map((t) => item(t)),
        null,
      ),
    )
    return { titulo: j.nombre, intro: 'Mira cada grupo y lo que va en él.', paginas }
  }
  if (j.molde === 'parejas') {
    const pares = lista(d.pares).map((p) => p.split('=').map((x) => x.trim()))
    const pregunta = String(d.pregunta ?? '').replace('{a}', 'cada uno')
    return {
      titulo: j.nombre,
      intro: pregunta || 'Mira qué va con qué.',
      paginas: enPaginas(
        'Cada uno con lo suyo',
        pares.map(([a, b]) => item(a, b)),
        null,
      ),
    }
  }
  if (j.molde === 'dibujo') {
    const partes = lista(d.partes).map((p) => p.split('=').map((x) => x.trim()))
    return {
      titulo: d.titulo ?? j.nombre,
      intro: 'Así se llama cada parte.',
      paginas: enPaginas(
        d.titulo ?? j.nombre,
        partes.map(([pista, nombre]) => {
          const [emoji, texto] = conEmoji(pista)
          return { emoji, texto: nombre, detalle: texto }
        }),
        null,
      ),
    }
  }
  if (j.molde === 'linea') {
    return {
      titulo: j.nombre,
      intro: 'Mira el orden, de arriba abajo.',
      paginas: d.lineas.map((l) => ({
        titulo: l.titulo,
        intro: null,
        numerada: true,
        items: l.pasos.split('>').map((x) => item(x.trim())),
      })),
    }
  }
  if (j.molde === 'quehacer') {
    return {
      titulo: j.nombre,
      intro: 'Así se actúa en cada caso.',
      paginas: enPaginas(
        d.pregunta && !d.pregunta.includes('{') ? d.pregunta : 'Lo correcto es…',
        d.casos.map(([sit, buena]) =>
          sit ? item(sit, `✅ ${buena}`) : { emoji: '✅', texto: buena, detalle: null },
        ),
        null,
      ),
    }
  }
  if (j.molde === 'escucha') {
    const pares = lista(d.pares).map((p) => p.split('=').map((x) => x.trim()))
    return {
      titulo: j.nombre,
      intro: 'Toca 🔊 para oír cada palabra y repítela en voz alta.',
      paginas: enPaginas(
        'Escucha y repite',
        pares.map(([a, oir]) => item(a, oir, { oir, lang: d.lang ?? 'en-US' })),
        null,
      ),
    }
  }
  return null
}

const claveLeccion = (hijo) => `familia-leccion:${hijo}`
/** ¿Ya vio la lección de este juego? (en el celular; si no hay dónde guardar, no). */
export function vioLeccion(hijo, id) {
  try {
    return JSON.parse(localStorage.getItem(claveLeccion(hijo)) ?? '[]').includes(id)
  } catch {
    return false
  }
}
export function marcarLeccion(hijo, id) {
  try {
    const xs = JSON.parse(localStorage.getItem(claveLeccion(hijo)) ?? '[]')
    if (!xs.includes(id)) localStorage.setItem(claveLeccion(hijo), JSON.stringify([...xs, id]))
  } catch {
    // sin almacenamiento: la volverá a ver, no pasa nada
  }
}

// ═══════════════════════════ 2. TALLER DE COLOR ════════════════════════════
// La rueda de los pintores (rojo, amarillo, azul), no la de las pantallas: es
// la que el niño usa con témperas. Fórmula de Gossett y Chen (2004): una
// interpolación entre los ocho colores de las esquinas del cubo RYB.
const ESQUINAS = [
  [1, 1, 1], // nada: el papel blanco
  [1, 0, 0], // rojo
  [1, 1, 0], // amarillo
  [1, 0.5, 0], // rojo + amarillo
  [0.163, 0.373, 0.6], // azul
  [0.5, 0, 0.5], // rojo + azul
  [0, 0.66, 0.2], // amarillo + azul
  [0.2, 0.094, 0], // los tres
]
/** RYB (0 a 1 cada uno) → RGB (0 a 1). */
export function rybARgb(r, y, b) {
  const out = [0, 0, 0]
  for (let k = 0; k < 8; k++) {
    const pr = k & 1 ? r : 1 - r
    const py = k & 2 ? y : 1 - y
    const pb = k & 4 ? b : 1 - b
    const w = pr * py * pb
    for (let c = 0; c < 3; c++) out[c] += w * ESQUINAS[k][c]
  }
  return out
}

export const BOTES = {
  r: { nombre: 'Rojo', hex: '#d62828' },
  y: { nombre: 'Amarillo', hex: '#f7c600' },
  b: { nombre: 'Azul', hex: '#1d4e9e' },
  w: { nombre: 'Blanco', hex: '#ffffff' },
  k: { nombre: 'Negro', hex: '#1b1b1b' },
  g: { nombre: 'Gris', hex: '#8a8a8a' },
}

/** 'r2 y1' → { r: 2, y: 1 }. */
export function leerReceta(s) {
  const o = {}
  for (const t of String(s).trim().split(/\s+/)) {
    const m = /^([rybwkg])(\d*)$/.exec(t)
    if (!m) throw new Error(`Receta de color mala: «${s}»`)
    o[m[1]] = (o[m[1]] ?? 0) + Number(m[2] || 1)
  }
  return o
}

/** Las gotas mezcladas → color RGB 0-1. Sin gotas: el papel blanco. */
export function mezclarGotas(g) {
  const r = g.r ?? 0,
    y = g.y ?? 0,
    b = g.b ?? 0,
    w = g.w ?? 0,
    k = g.k ?? 0,
    gr = g.g ?? 0
  const tinta = r + y + b
  const total = tinta + w + k + gr
  if (!total) return [1, 1, 1]
  const max = Math.max(r, y, b)
  const base = tinta ? rybARgb(r / max, y / max, b / max) : [0, 0, 0]
  // El negro pinta más que el blanco: una gota oscurece lo que tres aclaran.
  const pesoT = tinta,
    pesoW = w,
    pesoK = k * 2.2,
    pesoG = gr
  const suma = pesoT + pesoW + pesoK + pesoG
  return base.map(
    (c, i) => (c * pesoT + 1 * pesoW + 0.08 * pesoK + [0.54, 0.54, 0.54][i] * pesoG) / suma,
  )
}

export const aHex = (rgb) =>
  `#${rgb
    .map((c) =>
      Math.round(Math.max(0, Math.min(1, c)) * 255)
        .toString(16)
        .padStart(2, '0'),
    )
    .join('')}`

export const distancia = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1], a[2] - b[2]) / Math.sqrt(3)
/** Lo bastante parecido para el ojo de un niño (y para el de un adulto). */
export const PARECIDO = 0.05

/**
 * La gota que falta, según la receta del color pedido (null si ya llegó;
 * 'lavar' si hay una pintura que la receta no lleva). Se cuenta por
 * proporción: con 2 de rojo y la receta «r1 y1», faltan 2 de amarillo.
 */
export function pistaColor(gotas, meta, receta) {
  if (distancia(mezclarGotas(gotas), meta) <= PARECIDO) return null
  const sobra = Object.keys(gotas).some((b) => gotas[b] > 0 && !receta[b])
  if (sobra) return 'lavar'
  const veces = Math.max(
    1,
    ...Object.keys(receta).map((b) => Math.ceil((gotas[b] ?? 0) / receta[b])),
  )
  let mejor = null
  for (const [b, n] of Object.entries(receta)) {
    const falta = n * veces - (gotas[b] ?? 0)
    if (falta > 0 && (!mejor || falta > mejor.falta)) mejor = { bote: b, falta }
  }
  return mejor ? mejor.bote : 'lavar'
}

// ═══════════════════════════ 4. XILÓFONO ═══════════════════════════════════
export const NOTAS = ['do', 're', 'mi', 'fa', 'sol', 'la', 'si', 'do2']
export const FRECUENCIA = {
  do: 261.63,
  re: 293.66,
  mi: 329.63,
  fa: 349.23,
  sol: 392,
  la: 440,
  si: 493.88,
  do2: 523.25,
}
export const COLOR_NOTA = {
  do: '#e53935',
  re: '#fb8c00',
  mi: '#fdd835',
  fa: '#43a047',
  sol: '#00acc1',
  la: '#1e88e5',
  si: '#8e24aa',
  do2: '#e53935',
}
export const nombreNota = (n) => (n === 'do2' ? 'do agudo' : n)

export function leerMelodia(s) {
  const ns = String(s).trim().split(/\s+/)
  for (const n of ns) if (!NOTAS.includes(n)) throw new Error(`Nota desconocida: «${n}» en «${s}»`)
  return ns
}

// ═══════════════════════════ 3. SESIÓN: tu marca ═══════════════════════════
const claveMarca = (hijo, id) => `familia-marcas:${hijo}:${id}`
export function leerMarcas(hijo, id) {
  try {
    return JSON.parse(localStorage.getItem(claveMarca(hijo, id)) ?? '{}')
  } catch {
    return {}
  }
}
/** Guarda la marca de hoy y devuelve la anterior (para comparar). */
export function guardarMarca(hijo, id, ejercicio, valor) {
  const m = leerMarcas(hijo, id)
  const antes = m[ejercicio] ?? null
  try {
    localStorage.setItem(
      claveMarca(hijo, id),
      JSON.stringify({
        ...m,
        [ejercicio]: { valor, fecha: new Date().toISOString().slice(0, 10) },
      }),
    )
  } catch {
    // sin almacenamiento: no hay comparación la próxima vez
  }
  return antes
}

// ═══════════════════════════ armar la ronda ════════════════════════════════
/** La ronda de un molde práctico, o null si el molde no es de aquí. */
export function armarPractica(j, rnd = Math.random) {
  const d = j.data
  if (j.molde === 'color') {
    return {
      pasos: primeroYTres(d.retos, rnd).map((r) => {
        const receta = leerReceta(r.meta)
        const botes = r.botes ? [...r.botes] : ['r', 'y', 'b', 'w', 'k']
        return {
          tipo: 'color',
          texto: r.texto,
          explica: r.explica,
          receta,
          meta: mezclarGotas(receta),
          botes,
        }
      }),
    }
  }
  if (j.molde === 'tecnica') {
    return {
      pasos: primeroYTres(d.tecnicas, rnd).map(([titulo, guia, como, paleta]) => ({
        tipo: 'pinta',
        titulo,
        guia,
        como: lista(como),
        demo: guia,
        paleta: paleta ?? null,
      })),
    }
  }
  if (j.molde === 'sesion') {
    return {
      pasos: d.ejercicios.map((e) => ({
        tipo: 'sesion',
        nombre: e.nombre,
        emoji: e.emoji,
        como: lista(e.como),
        seg: e.seg ?? null,
        reps: e.reps ?? null,
        fase: e.fase ?? null,
      })),
      papa: d.papa ?? null,
    }
  }
  if (j.molde === 'melodia') {
    return {
      pasos: primeroYTres(d.melodias, rnd).map(([titulo, notas]) => ({
        tipo: 'melodia',
        titulo,
        notas: leerMelodia(notas),
      })),
    }
  }
  if (j.molde === 'experimento') {
    // En orden: a veces el segundo sigue del primero (neutralizar lo que se tiñó).
    return {
      pasos: d.experimentos.map((e) => {
        const [pq, ...pops] = e.prediccion
        const [oq, buena, ...malas] = e.observa
        return {
          tipo: 'experimento',
          titulo: e.titulo,
          materiales: lista(e.materiales),
          prediccion: { pregunta: pq, ops: pops },
          pasos: lista(e.pasos),
          observa: { pregunta: oq, correcta: buena, ops: mezclar([buena, ...malas], rnd) },
          explica: e.explica,
          cuidado: e.cuidado ?? null,
        }
      }),
    }
  }
  return null
}

/** Las piezas de un molde práctico (para la guardia de tamaño). */
export function piezasPractica(j) {
  const d = j.data ?? {}
  if (j.molde === 'color') return (d.retos ?? []).map((r) => r.texto)
  if (j.molde === 'tecnica') return (d.tecnicas ?? []).map((t) => t[0])
  if (j.molde === 'sesion') return (d.ejercicios ?? []).map((e) => e.nombre)
  if (j.molde === 'melodia') return (d.melodias ?? []).map((m) => m[0])
  if (j.molde === 'experimento') return (d.experimentos ?? []).map((e) => e.titulo)
  return []
}

/** Pone los prácticos al inicio de sus temas (sin tocar las cartillas de origen). */
export function conPractica(areas, porArea) {
  const out = { ...areas }
  for (const [area, puestos] of Object.entries(porArea ?? {})) {
    if (!out[area]) throw new Error(`práctica: no existe la materia «${area}»`)
    out[area] = out[area].map((tri, t) =>
      tri.map((tema, k) => {
        const nuevos = puestos.filter(([tt, kk]) => tt === t && kk === k).map(([, , ref]) => ref)
        return nuevos.length ? { ...tema, juegos: [...nuevos, ...tema.juegos] } : tema
      }),
    )
    for (const [t, k] of puestos)
      if (!areas[area][t]?.[k]) throw new Error(`práctica: ${area} no tiene el tema ${t}.${k}`)
  }
  return out
}
