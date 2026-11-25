/**
 * La escena que se toca (dueño, 24-11-2026). Lo pidió así, paso a paso:
 * «cada que toque una paraba la misma tome color», «una pequeña luz que marque
 * al que están contando o restando», «usa tu estilo 3D», y después «avanza a
 * todo Primaria, con la misma base sobre la lógica de todos los juegos».
 *
 * Por eso no se reescriben los cientos de generadores: se lee el dibujo que ya
 * traen (una fila de emojis, con ➕ o con los «clarito» que se fueron) y se
 * arma la escena desde ahí. Lo que no se puede leer queda como estaba.
 *
 * - contar: cada cosa empieza gris y al tocarla toma color, muestra su número y
 *   se prende la luz amarilla.
 * - suma: se cuenta el primer grupo y se sigue contando el segundo (contar todo).
 * - resta: se cuentan los que había, se van los que se fueron (luz roja) y se
 *   vuelven a contar los que quedan.
 *
 * Las herramientas (marco de 10, recta, «¿Cómo se hace?») salen de la cuenta
 * del ejercicio, venga del dibujo, del enunciado «7 − 3 = ?» o de la columna.
 */

// ── Las cosas en 3D ───────────────────────────────────────────────────────────
// Sólo las que tienen imagen del banco (public/familia). Lo demás sigue con su
// emoji, que también se pone gris y toma color al tocarlo.
const T = '/familia/tiendita/'
const D = '/familia/3d/'
const C = '/familia/3d/cosas/'
export const IMAGEN_COSA = {
  '🍎': `${T}manzana.webp`,
  '🍊': `${T}naranja.webp`,
  '🌽': `${T}choclo.webp`,
  '🍅': `${T}tomate.webp`,
  '🥟': `${T}saltena.webp`,
  '🍞': `${T}marraqueta.webp`,
  '🥕': `${T}zanahoria.webp`,
  '✏️': `${T}lapiz.webp`,
  '📒': `${T}cuaderno.webp`,
  '🎒': `${T}mochila.webp`,
  '🖍️': `${T}crayones.webp`,
  '🌹': `${T}rosa.webp`,
  '🥚': `${D}huevo.webp`,
  '🦜': `${D}paraba.webp`,
  '🐸': `${D}rana.webp`,
  '🐢': `${D}tortuga.webp`,
  '🦙': `${D}llama.webp`,
  '🦅': `${D}condor.webp`,
  '🦩': `${D}flamenco.webp`,
  '🐬': `${D}bufeo.webp`,
  '🐆': `${D}jaguar.webp`,
  '🐟': `${D}karachi.webp`,
  '🐍': `${D}sicuri.webp`,
  '🐻': `${D}jucumari.webp`,
  '🐹': `${D}cuy.webp`,
  '🐕': `${D}perro.webp`,
  '🐈': `${D}gato.webp`,
  // Las que faltaban (dueño, 24-11-2026: «haz los dibujos 3D para los que
  // faltan»): generadas en el mismo estilo y recortadas sin fondo.
  '🍬': `${C}dulce.webp`,
  '🧦': `${C}media.webp`,
  '📕': `${C}libro-rojo.webp`,
  '🍌': `${C}platano.webp`,
  '🥭': `${C}mango.webp`,
  '🎈': `${C}globo.webp`,
  '🍓': `${C}frutilla.webp`,
  '📦': `${C}caja.webp`,
  '🍑': `${C}durazno.webp`,
  '🥛': `${C}leche.webp`,
  '🦉': `${C}buho.webp`,
  '🦆': `${C}pato.webp`,
  '🐥': `${C}pollito.webp`,
  '🐤': `${C}pollito.webp`,
  '🐑': `${C}oveja.webp`,
  '🍭': `${C}chupete.webp`,
  '🥄': `${C}cuchara.webp`,
  '🥔': `${C}papa.webp`,
  '🍐': `${C}pera.webp`,
  '🥑': `${C}palta.webp`,
  '🐚': `${C}concha.webp`,
  '🐘': `${C}elefante.webp`,
  '🦋': `${C}mariposa.webp`,
  '🍇': `${C}uvas.webp`,
  '🍪': `${C}galleta.webp`,
  '🔑': `${C}llave.webp`,
  '🍋': `${C}limon.webp`,
  '🪀': `${C}yoyo.webp`,
  '🐒': `${C}mono.webp`,
  '🐵': `${C}mono.webp`,
  '🦒': `${C}jirafa.webp`,
  '🌼': `${C}flor.webp`,
  '🌻': `${C}flor.webp`,
  '🐔': `${C}gallina.webp`,
  '🐝': `${C}abeja.webp`,
  '🍂': `${C}hoja.webp`,
  '🍁': `${C}hoja.webp`,
  '🐖': `${C}chancho.webp`,
  '🐷': `${C}chancho.webp`,
  '🧤': `${C}guante.webp`,
  '🐄': `${C}vaca.webp`,
  '🐮': `${C}vaca.webp`,
  '⚽': `${C}pelota.webp`,
  '✂️': `${C}tijera.webp`,
  '🧅': `${C}cebolla.webp`,
  '🪁': `${C}cometa.webp`,
  '🥥': `${C}coco.webp`,
  '⭐': `${C}estrella.webp`,
  '🕯️': `${C}vela.webp`,
  '🦥': `${C}perezoso.webp`,
  '🐴': `${C}caballo.webp`,
  '🐎': `${C}caballo.webp`,
  '🚗': `${C}auto.webp`,
  '🐇': `${C}conejo.webp`,
  '🐰': `${C}conejo.webp`,
  '🐐': `${C}cabra.webp`,
  '🐊': `${C}cocodrilo.webp`,
  '🥣': `${C}plato-hondo.webp`,
  '🐞': `${C}mariquita.webp`,
  '🧸': `${C}osito.webp`,
  '🎲': `${C}dado.webp`,
  '🐌': `${C}caracol.webp`,
  '🧍': `${C}nino.webp`,
  '🧃': `${C}jugo.webp`,
  '🥤': `${C}refresco.webp`,
  '🍦': `${C}helado.webp`,
  '🍨': `${C}helado.webp`,
  '🧀': `${C}queso.webp`,
  '🍉': `${C}sandia.webp`,
  '🍍': `${C}pina.webp`,
  '🧁': `${C}queque.webp`,
  '🍏': `${C}manzana-verde.webp`,
}

export const imagenDe = (cosa) =>
  IMAGEN_COSA[cosa] ?? IMAGEN_COSA[String(cosa).replace(/️/g, '')] ?? null

// Un emoji solo (con sus modificadores), nunca «Bs 3» ni «…».
const UN_EMOJI =
  /^(?:\p{Extended_Pictographic}|\p{Regional_Indicator})(?:️|‍|\p{Extended_Pictographic}|\p{Emoji_Modifier})*$/u
const esEmoji = (s) => UN_EMOJI.test(String(s).trim())
const MAS = '➕'
// Más de esto ya no se cuenta tocando de a uno: se cuenta de 10 en 10.
export const MAX_COSAS = 20

/**
 * Lee el dibujo del ejercicio. Devuelve null si no es una fila de cosas que se
 * pueden contar (gráficos, figuras, billetes, «…»): ahí el dibujo queda igual.
 */
/**
 * Los grupos de la multiplicación («5 grupos de 4», 2.°) vienen como
 * <div class="grupos"><span class="grupo">🐸🐸…</span>…</div>: cada grupo pasa a
 * ser una fila de la escena, y se cuentan tocando como en contar (dueño,
 * 25-11-2026: las cosas que se tocan también fuera de sumar y restar).
 */
function gruposAFilas(html) {
  const m =
    /^\s*<div class="grupos">((?:<span class="grupo">(?:<span>[^<]*<\/span>)+<\/span>)+)<\/div>\s*$/.exec(
      html,
    )
  if (!m) return html
  return m[1].replace(
    /<span class="grupo">((?:<span>[^<]*<\/span>)+)<\/span>/g,
    '<div class="visual">$1</div>',
  )
}

export function escenaDe(e) {
  const html = typeof e?.visual === 'string' ? gruposAFilas(e.visual) : e?.visual
  if (!html || typeof html !== 'string') return null
  const sonGrupos = html !== e.visual
  const divs = [...html.matchAll(/<div class="visual(?: grande)?">([\s\S]*?)<\/div>/g)]
  if (!divs.length) return null
  // Todo el dibujo tiene que ser esas filas: si hay algo más, no se toca.
  if (html.replace(/<div class="visual(?: grande)?">[\s\S]*?<\/div>/g, '').trim()) return null
  const grupos = []
  for (const [, dentro] of divs) {
    // Sólo <span>emoji</span>, <span style="opacity:.25">emoji</span> y texto suelto.
    const piezas = dentro.split(/(<span(?: style="opacity:\.25")?>[^<]*<\/span>)/).filter(Boolean)
    const partes = [[]]
    let etiqueta = ''
    for (const p of piezas) {
      const m = /^<span( style="opacity:\.25")?>([^<]*)<\/span>$/.exec(p)
      if (!m) {
        if (/</.test(p)) return null
        const t = p.trim()
        if (!t) continue
        if (t === MAS) {
          partes.push([])
          continue
        }
        // Texto suelto: el 🚌 de la micro o los 🧒🧒 de un reparto. Va de rótulo.
        if (partes.some((x) => x.length)) return null
        etiqueta += t
        continue
      }
      const cosa = m[2].trim()
      if (cosa === MAS) {
        partes.push([])
        continue
      }
      if (!esEmoji(cosa)) return null
      partes[partes.length - 1].push({ cosa, quitado: Boolean(m[1]) })
    }
    grupos.push({ etiqueta, partes: partes.filter((x) => x.length) })
  }
  const conCosas = grupos.filter((g) => g.partes.length)
  if (!conCosas.length) return null
  const cuantas = (g) => g.partes.reduce((s, x) => s + x.length, 0)
  if (conCosas.some((g) => cuantas(g) > MAX_COSAS)) return null
  if (conCosas.reduce((s, g) => s + cuantas(g), 0) < 2) return null

  const cosas = (g) => g.partes.flat()
  const quitados = conCosas.length === 1 ? cosas(conCosas[0]).filter((x) => x.quitado).length : 0
  if (quitados && conCosas[0].partes.length === 1) {
    const todas = cosas(conCosas[0])
    // Los que se van son los clarito; se dibujan al final, como en el ejercicio.
    return {
      tipo: 'resta',
      grupos,
      a: todas.length,
      b: quitados,
      cosa: todas[0].cosa,
    }
  }
  if (grupos.some((g) => g.partes.some((x) => x.some((y) => y.quitado)))) return null
  if (conCosas.length === 1 && conCosas[0].partes.length === 2) {
    const [p1, p2] = conCosas[0].partes
    return { tipo: 'suma', grupos, a: p1.length, b: p2.length, cosa: p1[0].cosa }
  }
  if (conCosas.some((g) => g.partes.length > 1)) return null
  // En los grupos se cuenta todo seguido, de un grupo al otro: 4, 8, 12…
  if (sonGrupos && conCosas.reduce((n, g) => n + cuantas(g), 0) > MAX_COSAS) return null
  if (sonGrupos)
    return {
      tipo: 'grupos',
      grupos,
      a: conCosas.length,
      b: cosas(conCosas[0]).length,
      cosa: cosas(conCosas[0])[0].cosa,
    }
  return { tipo: 'contar', grupos, cosa: cosas(conCosas[0])[0].cosa }
}

// ── La cuenta del ejercicio ──────────────────────────────────────────────────
const SIGNO = { '+': '+', '−': '−', '-': '−' }

/**
 * La suma o resta que hay que hacer: {op, a, b}. Sale de la escena, del
 * enunciado («7 − 3 = ?», «7 + ? = 10» no) o de la cuenta en columna.
 */
export function operacionDe(e, escena = escenaDe(e)) {
  if (!e) return null
  if (escena?.tipo === 'suma') return { op: '+', a: escena.a, b: escena.b }
  if (escena?.tipo === 'resta') return { op: '−', a: escena.a, b: escena.b }
  const txt = typeof e.pregunta === 'string' ? e.pregunta.replace(/<[^>]+>/g, '').trim() : ''
  const m = /^(\d+)\s*([+−-])\s*(\d+)\s*=\s*\?$/.exec(txt)
  if (m) return { op: SIGNO[m[2]], a: Number(m[1]), b: Number(m[3]) }
  const c = e.columna
  if (c && Array.isArray(c.nums) && c.nums.length === 2 && SIGNO[c.op])
    return { op: SIGNO[c.op], a: Number(c.nums[0]), b: Number(c.nums[1]) }
  return null
}

export const resultado = ({ op, a, b }) => (op === '+' ? a + b : a - b)

/** El marco de 10 sirve mientras todo entre en dos marcos (hasta 20). */
export const sirveMarco = (o) =>
  Boolean(o) && o.a >= 0 && o.b >= 0 && Math.max(o.a, resultado(o)) <= 20 && resultado(o) >= 0

/** La recta, hasta 100: más allá conviene la columna. */
export const sirveRecta = (o) =>
  Boolean(o) && Math.max(o.a, resultado(o)) <= 100 && resultado(o) >= 0 && o.b > 0

/**
 * Los saltos en la recta, uno por paso: de 1 en 1 si son pocos; si son más de
 * 10, primero de 10 en 10 (las decenas) y después de 1 en 1.
 */
export function saltosRecta({ op, a, b }) {
  const signo = op === '+' ? 1 : -1
  const pasos = []
  let n = a
  const dieces = b > 10 ? Math.floor(b / 10) : 0
  for (let k = 0; k < dieces; k++) {
    n += 10 * signo
    pasos.push({ hasta: n, de: 10 })
  }
  for (let k = 0; k < b - dieces * 10; k++) {
    n += signo
    pasos.push({ hasta: n, de: 1 })
  }
  return pasos
}

/** Desde dónde hasta dónde dibujar la recta: que se vean los saltos y un poco más. */
export function tramoRecta(o) {
  const lo = Math.min(o.a, resultado(o))
  const hi = Math.max(o.a, resultado(o))
  if (hi <= 20) return [0, Math.max(10, hi + (hi < 20 ? 1 : 0))]
  const desde = Math.max(0, Math.floor((lo - 2) / 10) * 10)
  return [desde, Math.ceil((hi + 2) / 10) * 10]
}

/**
 * Los puntos del marco de 10: los del primer número, los que se agregan (suma)
 * o los que se tachan (resta). Cada punto: 'a' | 'b' | 'quita' | ''.
 */
export function puntosMarco({ op, a, b }) {
  const total = op === '+' ? a + b : a
  const marcos = total > 10 ? 2 : 1
  const puntos = Array.from({ length: marcos * 10 }, (_, k) => {
    if (op === '+') return k < a ? 'a' : k < a + b ? 'b' : ''
    return k < a - b ? 'a' : k < a ? 'quita' : ''
  })
  return puntos
}

/**
 * Un ejemplo parecido para «¿Cómo se hace?»: la misma cuenta con otros
 * números chicos, para que vea cómo se resuelve sin regalarle la respuesta.
 */
export function ejemploParecido(o, azar = Math.random) {
  if (!o) return null
  const r = (lo, hi) => lo + Math.floor(azar() * (hi - lo + 1))
  const grande = Math.max(o.a, resultado(o)) > 20
  for (let k = 0; k < 30; k++) {
    let ej
    if (!grande)
      ej = o.op === '+' ? { op: '+', a: r(2, 5), b: r(1, 4) } : { op: '−', a: r(5, 8), b: r(1, 3) }
    else {
      // Con números grandes, unos del mismo tamaño: si su cuenta pasa la
      // decena, la del ejemplo también se parece.
      const a = Math.max(o.op === '+' ? 1 : 2, o.a + r(-6, 6))
      const b = Math.max(1, o.b + r(-4, 4))
      ej = { op: o.op, a, b }
    }
    if (resultado(ej) < 0 || (ej.a === o.a && ej.b === o.b)) continue
    return ej
  }
  return o.op === '+' ? { op: '+', a: 3, b: 2 } : { op: '−', a: 6, b: 2 }
}

/** Lo que dice Kusi mientras cuenta: «uno», «dos»… hasta 100. */
const UNO =
  'cero uno dos tres cuatro cinco seis siete ocho nueve diez once doce trece catorce quince dieciséis diecisiete dieciocho diecinueve veinte'.split(
    ' ',
  )
export const numeroDicho = (n) => (n >= 0 && n <= 20 ? UNO[n] : String(n))

/** Dónde empieza cada palabra: para saber cuál suena según la voz. */
export function iniciosDePalabras(texto) {
  const out = []
  const re = /\S+/g
  let m
  while ((m = re.exec(String(texto ?? '')))) out.push(m.index)
  return out
}
