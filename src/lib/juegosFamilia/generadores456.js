// Juegos de Matemática de 4.°, 5.° y 6.° de Primaria (Anexo 1 de la Estrategia
// Nacional 2026). Igual que los de 3.°: cada llamada arma un ejercicio nuevo con
// reglas fijas, sin IA, y los dibujos son SVG propios. Mismo formato de
// ejercicio que `generadores.js` (pregunta, visual, correcta, ops, pista, hablar).
import { emojis, frac, mezclar, opciones, pick, rnd, tira } from './generadores.js'
import { concuerda, elegir, elegirPara, mayus, un } from './productos.js'
import { DEPORTES, PUESTOS_FERIA, TRANSPORTE, VERDURAS, etiquetas } from './cosas1.js'
import { ayudaPorcentaje, caminoDe, erroresPorcentaje } from './porcentajes.js'
import { billeteBo, monedaBo } from './dinero.js'
import { cuerpo3d, poligono3d } from './figuras3d.js'
import {
  AMBIENTES,
  COMPRAS,
  ENVASES,
  FRIOS,
  JARRAS,
  PAREJAS,
  PESADOS,
  POR_KILO,
  REBAJAS,
  REDONDAS,
  REPARTOS,
  TERRENOS,
  VIAJES,
  contexto,
} from './contextos.js'

// ── utilidades ────────────────────────────────────────────────────────────────
const mcd = (a, b) => (b ? mcd(b, a % b) : Math.abs(a))
const reducir = (n, d) => {
  const g = mcd(n, d) || 1
  return `${n / g}/${d / g}`
}
/** Número con coma decimal, como se escribe en Bolivia: 3,5 · 12,75 */
const coma = (x) => {
  const r = Math.round(x * 100) / 100
  return String(r).replace('.', ',')
}
/** Entero con signo menos tipográfico: −3 */
const ent = (n) => (n < 0 ? `−${Math.abs(n)}` : String(n))
const bs = (x) => `Bs. ${(Math.round(x * 100) / 100).toFixed(2).replace('.', ',')}`
const COLORES = ['var(--fam)', 'var(--sun)', '#5b9bd5', '#e0892b', '#a77bd1']

// ── dibujos ───────────────────────────────────────────────────────────────────
/** Billetes de 10 y monedas de 1 para ver decenas y unidades. */
function plata(veces, n) {
  const d = Math.floor(n / 10),
    u = n % 10
  const grupo =
    `<span class="bandeja">` +
    billeteBo(10, { escala: 0.75 }).repeat(d) +
    monedaBo(100, { escala: 0.45 }).repeat(u) +
    `</span>`
  return `<div class="platos">${Array.from({ length: veces }, () => grupo).join('')}</div>`
}

/** Polígono regular con vértices marcados. */
function figura(n, color = 'var(--sun-soft)') {
  const en3d = color === 'var(--sun-soft)' ? poligono3d(n) : null
  if (en3d) return en3d
  const r = 66,
    cx = 90,
    cy = 86,
    pts = []
  for (let i = 0; i < n; i++) {
    const a = -Math.PI / 2 + (i * 2 * Math.PI) / n
    pts.push([cx + r * Math.cos(a), cy + r * Math.sin(a)])
  }
  const p = pts.map(([x, y]) => `${x.toFixed(1)},${y.toFixed(1)}`).join(' ')
  const v = pts
    .map(([x, y]) => `<circle cx="${x.toFixed(1)}" cy="${y.toFixed(1)}" r="5" fill="var(--fam)"/>`)
    .join('')
  return `<svg class="figura" viewBox="0 0 180 172" role="img" aria-label="Figura de ${n} lados"><polygon points="${p}" fill="${color}" stroke="var(--fam-deep)" stroke-width="4" stroke-linejoin="round"/>${v}</svg>`
}

/** Cuadriláteros dibujados (cuadrado, rectángulo, rombo, trapecio, romboide). */
const CUADRI = {
  Cuadrado: '30,30 130,30 130,130 30,130',
  Rectángulo: '10,45 170,45 170,125 10,125',
  Rombo: '90,15 160,85 90,155 20,85',
  Trapecio: '50,40 130,40 170,130 10,130',
  Romboide: '50,40 170,40 130,130 10,130',
}
const cuadri = (k, giro = 0) =>
  `<svg class="figura" viewBox="0 0 180 170" role="img" aria-label="Cuadrilátero"><polygon points="${CUADRI[k]}" transform="rotate(${giro} 90 85)" fill="var(--sun-soft)" stroke="var(--fam-deep)" stroke-width="4" stroke-linejoin="round"/></svg>`

/** Cuerpos geométricos en perspectiva. */
const CUERPOS = {
  cubo: `<polygon points="40,60 100,60 100,120 40,120" fill="var(--sun)" stroke="var(--fam-deep)" stroke-width="3"/><polygon points="40,60 70,35 130,35 100,60" fill="var(--sun-soft)" stroke="var(--fam-deep)" stroke-width="3"/><polygon points="100,60 130,35 130,95 100,120" fill="#e0a52a" stroke="var(--fam-deep)" stroke-width="3"/>`,
  prisma: `<polygon points="20,70 120,70 120,120 20,120" fill="var(--sun)" stroke="var(--fam-deep)" stroke-width="3"/><polygon points="20,70 50,45 150,45 120,70" fill="var(--sun-soft)" stroke="var(--fam-deep)" stroke-width="3"/><polygon points="120,70 150,45 150,95 120,120" fill="#e0a52a" stroke="var(--fam-deep)" stroke-width="3"/>`,
  piramide: `<polygon points="30,125 110,125 85,20" fill="var(--sun)" stroke="var(--fam-deep)" stroke-width="3" stroke-linejoin="round"/><polygon points="110,125 150,100 85,20" fill="#e0a52a" stroke="var(--fam-deep)" stroke-width="3" stroke-linejoin="round"/><polyline points="30,125 70,100 150,100" fill="none" stroke="var(--fam-deep)" stroke-width="2" stroke-dasharray="5 4"/>`,
  cilindro: `<rect x="45" y="35" width="90" height="85" fill="var(--sun)" stroke="none"/><line x1="45" y1="35" x2="45" y2="120" stroke="var(--fam-deep)" stroke-width="3"/><line x1="135" y1="35" x2="135" y2="120" stroke="var(--fam-deep)" stroke-width="3"/><ellipse cx="90" cy="120" rx="45" ry="14" fill="#e0a52a" stroke="var(--fam-deep)" stroke-width="3"/><ellipse cx="90" cy="35" rx="45" ry="14" fill="var(--sun-soft)" stroke="var(--fam-deep)" stroke-width="3"/>`,
  cono: `<polygon points="45,118 135,118 90,20" fill="var(--sun)" stroke="var(--fam-deep)" stroke-width="3" stroke-linejoin="round"/><ellipse cx="90" cy="118" rx="45" ry="14" fill="#e0a52a" stroke="var(--fam-deep)" stroke-width="3"/>`,
  esfera: `<circle cx="90" cy="78" r="56" fill="var(--sun)" stroke="var(--fam-deep)" stroke-width="3"/><ellipse cx="90" cy="78" rx="56" ry="16" fill="none" stroke="var(--fam-deep)" stroke-width="2" stroke-dasharray="5 4"/><circle cx="70" cy="58" r="12" fill="#fff" opacity=".45"/>`,
}
export const cuerpo = (k) =>
  cuerpo3d(k) ??
  `<svg class="figura" viewBox="0 0 180 150" role="img" aria-label="Cuerpo geométrico">${CUERPOS[k]}</svg>`

/** Ángulo de g grados con su arco. */
function angulo(g) {
  const cx = 40,
    cy = 130,
    L = 120,
    rad = (g * Math.PI) / 180
  const x = cx + L * Math.cos(rad),
    y = cy - L * Math.sin(rad)
  const ax = cx + 34 * Math.cos(rad),
    ay = cy - 34 * Math.sin(rad)
  const arco =
    g === 90
      ? `<polyline points="${cx + 22},${cy} ${cx + 22},${cy - 22} ${cx},${cy - 22}" fill="none" stroke="var(--fam)" stroke-width="3"/>`
      : `<path d="M${cx + 34},${cy} A34,34 0 0 0 ${ax.toFixed(1)},${ay.toFixed(1)}" fill="var(--sun-soft)" stroke="var(--fam)" stroke-width="3"/>`
  return `<svg class="figura ancha" viewBox="-80 0 260 150" role="img" aria-label="Ángulo">${arco}<line x1="${cx}" y1="${cy}" x2="${cx + L}" y2="${cy}" stroke="var(--fam-deep)" stroke-width="5" stroke-linecap="round"/><line x1="${cx}" y1="${cy}" x2="${x.toFixed(1)}" y2="${y.toFixed(1)}" stroke="var(--fam-deep)" stroke-width="5" stroke-linecap="round"/><circle cx="${cx}" cy="${cy}" r="6" fill="var(--sun)"/></svg>`
}

/** Dos rectas: paralelas, perpendiculares o secantes. */
function rectas(tipo, giro = 0) {
  const l = (x1, y1, x2, y2, c) =>
    `<line x1="${x1}" y1="${y1}" x2="${x2}" y2="${y2}" stroke="${c}" stroke-width="6" stroke-linecap="round"/>`
  const d = {
    paralelas: l(20, 50, 220, 30, 'var(--fam)') + l(20, 120, 220, 100, '#e0892b'),
    perpendiculares:
      l(20, 80, 220, 80, 'var(--fam)') +
      l(120, 10, 120, 150, '#e0892b') +
      '<polyline points="120,62 138,62 138,80" fill="none" stroke="var(--ink)" stroke-width="2"/>',
    secantes: l(20, 40, 220, 120, 'var(--fam)') + l(20, 130, 220, 30, '#e0892b'),
  }[tipo]
  return `<svg class="recta" viewBox="0 0 240 160" role="img" aria-label="Dos rectas"><g transform="rotate(${giro} 120 80)">${d}</g></svg>`
}

/**
 * Termómetro con una rayita por grado (dueño, 19-11-2026: con rayitas sólo
 * cada 5 no se distinguía 3 de 4 ni 7 de 8, y las opciones traen justo el
 * número de al lado). Muestra sólo un tramo de 20 grados (más si `incluir` lo
 * pide), con número cada 5, para que cada grado mida lo suficiente en el
 * celular y se pueda contar desde el 0 o desde el número más cercano.
 */
export function tramoTermometro(t, incluir = []) {
  const vals = [t, ...incluir]
  const min = Math.min(...vals),
    max = Math.max(...vals)
  // Múltiplos de 5 que dejan al menos un grado de aire arriba y abajo.
  let lo = Math.floor((min - 1) / 5) * 5
  let hi = Math.ceil((max + 1) / 5) * 5
  while (hi - lo < 20) {
    // Se agranda hacia el 0 para que, si se puede, el 0 quede a la vista.
    if (lo > 0 || (hi < 0 ? false : hi - max > min - lo)) lo -= 5
    else hi += 5
  }
  return [lo, hi]
}

function termometro(t, incluir = []) {
  const [lo, hi] = tramoTermometro(t, incluir)
  const paso = Math.min(10, 220 / (hi - lo))
  const top = 16,
    base = top + (hi - lo) * paso
  const y = (v) => base - (v - lo) * paso
  const bulbo = base + 22
  const n = (v) => +v.toFixed(1)
  let s = `<rect x="70" y="${top - 8}" width="26" height="${n(bulbo - top + 8)}" rx="13" fill="var(--card)" stroke="var(--ink)" stroke-width="2.5"/>`
  s += `<rect x="77" y="${n(y(t))}" width="12" height="${n(bulbo - y(t))}" fill="#d9534f"/>`
  s += `<circle cx="83" cy="${bulbo}" r="20" fill="#d9534f" stroke="var(--ink)" stroke-width="2.5"/>`
  for (let v = lo; v <= hi; v++) {
    const largo = v % 5 === 0 ? 16 : 8
    s += `<line x1="96" y1="${n(y(v))}" x2="${96 + largo}" y2="${n(y(v))}" stroke="var(--ink)" stroke-width="${v % 5 === 0 ? 2.2 : 1.3}"/>`
    if (v % 5 === 0)
      s += `<text x="117" y="${n(y(v) + 5)}" font-size="15" font-weight="800" fill="${v < 0 ? '#2f6db0' : 'var(--ink)'}">${ent(v)}</text>`
  }
  if (lo <= 0 && hi >= 0)
    s += `<line x1="40" y1="${n(y(0))}" x2="70" y2="${n(y(0))}" stroke="#2f6db0" stroke-width="2" stroke-dasharray="4 3"/>`
  // Una flechita a la altura del líquido ayuda a ver en qué rayita termina.
  s += `<path d="M56 ${n(y(t))} l10 0 m-5 -5 l5 5 l-5 5" fill="none" stroke="#d9534f" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"/>`
  return `<svg class="figura termo" viewBox="30 0 140 ${n(bulbo + 26)}" role="img" aria-label="Termómetro">${s}</svg>`
}

/** Rectángulo (o forma de L) en cuadrícula de cuadraditos de 1 cm. */
function cuadricula(celdas, w, h, etiquetas = true) {
  const t = 22,
    W = w * t + 50,
    H = h * t + 40
  let s = ''
  for (let i = 0; i <= w; i++)
    s += `<line x1="${20 + i * t}" y1="10" x2="${20 + i * t}" y2="${10 + h * t}" stroke="var(--line)"/>`
  for (let j = 0; j <= h; j++)
    s += `<line x1="20" y1="${10 + j * t}" x2="${20 + w * t}" y2="${10 + j * t}" stroke="var(--line)"/>`
  for (const [x, y] of celdas)
    s += `<rect x="${20 + x * t + 1}" y="${10 + y * t + 1}" width="${t - 2}" height="${t - 2}" rx="3" fill="var(--sun)" opacity=".85"/>`
  if (etiquetas)
    s += `<text x="${20 + (w * t) / 2}" y="${H - 8}" text-anchor="middle" font-size="14" font-weight="700" fill="var(--ink)">${w} cm</text><text x="${W - 22}" y="${10 + (h * t) / 2}" font-size="14" font-weight="700" fill="var(--ink)">${h} cm</text>`
  return `<svg class="recta" style="max-width:${Math.round((W + 10) * 1.3)}px" viewBox="0 0 ${W + 10} ${H}" role="img" aria-label="Cuadrícula">${s}</svg>`
}
const rect = (w, h, ox = 0, oy = 0) => {
  const c = []
  for (let x = 0; x < w; x++) for (let y = 0; y < h; y++) c.push([x + ox, y + oy])
  return c
}

/** Gráfico de barras con escala dada. */
function barras(datos, max, paso, titulo) {
  const w = 340,
    h = 230,
    x0 = 42,
    y0 = 186,
    top = 18
  const ys = (v) => y0 - (v / max) * (y0 - top)
  const bw = (w - x0 - 10) / datos.length
  let s = ''
  for (let v = 0; v <= max; v += paso)
    s += `<line x1="${x0}" y1="${ys(v).toFixed(1)}" x2="${w - 6}" y2="${ys(v).toFixed(1)}" stroke="var(--line)"/><text x="${x0 - 6}" y="${(ys(v) + 4).toFixed(1)}" text-anchor="end" font-size="12" fill="var(--muted)">${v}</text>`
  datos.forEach(([f, v], i) => {
    const x = x0 + i * bw + 8,
      bwi = bw - 16
    s += `<path d="M${x.toFixed(1)},${y0} V${(ys(v) + 6).toFixed(1)} q0,-6 6,-6 h${(bwi - 12).toFixed(1)} q6,0 6,6 V${y0} Z" fill="${COLORES[i % COLORES.length]}"/>`
    s += `<text x="${(x + bwi / 2).toFixed(1)}" y="${y0 + 26}" text-anchor="middle" font-size="22">${f.split(' ')[0]}</text>`
  })
  return `<div class="eti-graf">${titulo}</div><svg class="recta" viewBox="0 0 ${w} ${h}" role="img" aria-label="${titulo}">${s}</svg>`
}
const nombre = (d) => d[0].split(' ').slice(1).join(' ')
function datosDistintos(cosas, n, gen) {
  const datos = mezclar(cosas)
    .slice(0, n)
    .map((c) => [c, gen()])
  while (new Set(datos.map((d) => d[1])).size < datos.length) datos.forEach((d) => (d[1] = gen()))
  return datos
}

/** Gráfico circular con porciones en cuartos y octavos. */
function torta(datos) {
  // datos: [[etiqueta, octavos]] que suman 8
  let a0 = -Math.PI / 2,
    s = ''
  const cx = 90,
    cy = 90,
    r = 78
  datos.forEach(([, oct], i) => {
    const a1 = a0 + (oct / 8) * 2 * Math.PI
    const big = oct > 4 ? 1 : 0
    const p = (a) => `${(cx + r * Math.cos(a)).toFixed(1)},${(cy + r * Math.sin(a)).toFixed(1)}`
    s +=
      oct === 8
        ? `<circle cx="${cx}" cy="${cy}" r="${r}" fill="${COLORES[i]}"/>`
        : `<path d="M${cx},${cy} L${p(a0)} A${r},${r} 0 ${big} 1 ${p(a1)} Z" fill="${COLORES[i]}" stroke="var(--card)" stroke-width="3"/>`
    const am = (a0 + a1) / 2
    s += `<text x="${(cx + r * 0.6 * Math.cos(am)).toFixed(1)}" y="${(cy + r * 0.6 * Math.sin(am) + 9).toFixed(1)}" text-anchor="middle" font-size="24">${datos[i][0].split(' ')[0]}</text>`
    a0 = a1
  })
  return `<svg class="figura" viewBox="0 0 180 180" role="img" aria-label="Gráfico circular">${s}</svg>`
}
function repartoTorta() {
  // Reparte 8 octavos en 3 o 4 porciones distintas.
  const formas = [
    [4, 2, 1, 1],
    [4, 2, 2],
    [2, 2, 2, 2],
    [6, 1, 1],
    [4, 3, 1],
    [3, 3, 2],
    [5, 2, 1],
  ]
  const f = pick(formas)
  const cosas = etiquetas(DEPORTES, f.length, { minus: true })
  return f.map((o, i) => [cosas[i], o])
}
const PORC = { 1: '12,5 %', 2: '25 %', 3: '37,5 %', 4: '50 %', 5: '62,5 %', 6: '75 %' }

// ── generadores ───────────────────────────────────────────────────────────────
export const GEN_456 = {
  // 4.° Multiplicación y división exacta
  'mat-4-n-f0': {
    N() {
      const a = rnd(11, 34),
        b = rnd(2, 4)
      return {
        pregunta: `${a} × ${b} = ?`,
        visual: plata(b, a),
        contexto: `${b} platos con ${a} Bs. cada uno.`,
        correcta: a * b,
        ops: opciones(a * b, [a + b, a * b + 10, a * b - 10, a * b + 1]),
        pista: 'Junta primero los billetes de 10, después las monedas, y suma.',
        hablar: `${a} por ${b}`,
      }
    },
    P() {
      if (Math.random() < 0.5) {
        const b = rnd(2, 5),
          c = rnd(11, 25),
          p = b * c
        return {
          pregunta: `${p} ÷ ${b} = ?`,
          contexto: `Reparte ${p} Bs. entre ${b} hermanos, lo mismo a cada uno.`,
          correcta: c,
          ops: opciones(c, [c + 1, c - 1, p - b, c + 10]),
          pista: `Prueba: ${b} × tu respuesta tiene que dar ${p}.`,
          hablar: `${p} dividido entre ${b}`,
        }
      }
      const a = rnd(102, 245),
        b = rnd(2, 4)
      return {
        pregunta: `${a} × ${b} = ?`,
        correcta: a * b,
        ops: opciones(a * b, [a * b + 100, a * b - 10, a + b, a * b + 1]),
        pista: 'Multiplica las centenas, las decenas y las unidades por separado y suma.',
        hablar: `${a} por ${b}`,
      }
    },
    L() {
      const caja = rnd(12, 24),
        cajas = rnd(12, 19),
        t = caja * cajas,
        e = contexto(ENVASES),
        // «Una caja» → «cajas»; «Un cajón» → «cajones»; «Un racimo» → «racimos».
        envase = e.caja.replace(/^Una? /, ''),
        envases = envase.endsWith('n') ? `${envase.replace('ó', 'o')}es` : `${envase}s`,
        pregunta = `${e.caja} trae ${caja} ${e.trae}. ¿Cuántos hay en ${cajas} ${envases}?`
      if (Math.random() < 0.5)
        return {
          pregunta,
          visual: `<div class="visual">${emojis(e.emoji, 3)}<span>…</span></div>`,
          correcta: t,
          ops: opciones(t, [caja + cajas, t + caja, t - 10, t + 10]),
          pista: `Separa: ${caja} × 10 y ${caja} × ${cajas - 10}, y suma los dos.`,
          hablar: pregunta,
        }
      const b = rnd(4, 9),
        c = rnd(21, 99),
        p = b * c,
        [que, entre, cada] = contexto(REPARTOS),
        reparto = `Se reparten ${p} ${que} en ${b} ${entre} por igual. ¿Cuántos recibe ${cada}?`
      return {
        pregunta: reparto,
        correcta: c,
        ops: opciones(c, [c + 1, c - 1, c + 10, p - b]),
        pista: `Comprueba con una multiplicación: ${b} × tu respuesta = ${p}.`,
        hablar: reparto,
      }
    },
  },

  // 4.° Multiplicación de fracciones
  'mat-4-n-f1': {
    N() {
      const d = rnd(3, 8),
        n = rnd(1, d - 1),
        k = rnd(2, 4)
      return {
        pregunta: `${frac(n, d)} × ${k} = ?`,
        visual: tira(d, n),
        contexto: `${k} veces la parte pintada.`,
        correcta: `${n * k}/${d}`,
        ops: opciones(`${n * k}/${d}`, [`${n * k}/${d * k}`, `${n}/${d * k}`, `${n + k}/${d}`]),
        pista: 'Multiplica solo el de arriba por el número entero. El de abajo no cambia.',
        hablar: `${n} de ${d} por ${k}`,
      }
    },
    P() {
      const d = rnd(3, 7),
        a = rnd(1, d - 1),
        b = rnd(1, d - 1)
      return {
        pregunta: `${frac(a, d)} × ${frac(b, d)} = ?`,
        correcta: `${a * b}/${d * d}`,
        ops: opciones(`${a * b}/${d * d}`, [
          `${a * b}/${d}`,
          `${a + b}/${d}`,
          `${a + b}/${d * d}`,
          `${a * b + 1}/${d * d}`,
        ]),
        pista: 'Para multiplicar fracciones: arriba por arriba y abajo por abajo.',
        hablar: `${a} de ${d} por ${b} de ${d}`,
      }
    },
    L() {
      const b = rnd(2, 6),
        d = pick([2, 3, 4, 5, 7].filter((x) => x !== b)),
        a = rnd(1, b - 1),
        c = rnd(1, d - 1)
      if (Math.random() < 0.4) {
        const total = b * d * rnd(1, 3)
        return {
          pregunta: `¿Cuánto es ${frac(a, b)} de ${total} Bs.?`,
          correcta: `${(total / b) * a} Bs.`,
          ops: opciones(`${(total / b) * a} Bs.`, [
            `${total / b} Bs.`,
            `${total * a} Bs.`,
            `${(total / b) * a + 1} Bs.`,
          ]),
          pista: `Divide ${total} en ${b} partes iguales y toma ${a}.`,
          hablar: `¿Cuánto es ${a} de ${b} de ${total} bolivianos?`,
        }
      }
      return {
        pregunta: `${frac(a, b)} × ${frac(c, d)} = ?`,
        correcta: `${a * c}/${b * d}`,
        ops: opciones(`${a * c}/${b * d}`, [
          `${a + c}/${b + d}`,
          `${a * c}/${b + d}`,
          `${a * d}/${b * c}`,
          `${a * c + 1}/${b * d}`,
        ]),
        pista: 'Aunque los de abajo sean distintos: arriba por arriba y abajo por abajo.',
        hablar: `${a} de ${b} por ${c} de ${d}`,
      }
    },
  },

  // 4.° Clasificación de figuras y cuerpos
  'mat-4-g-f0': {
    N() {
      const nombres = {
        3: 'Triángulo',
        4: 'Cuadrilátero',
        5: 'Pentágono',
        6: 'Hexágono',
        7: 'Heptágono',
        8: 'Octágono',
      }
      const n = rnd(3, 8)
      if (Math.random() < 0.5)
        return {
          pregunta: '¿Cómo se llama esta figura?',
          visual: figura(n),
          correcta: nombres[n],
          ops: opciones(nombres[n], mezclar(Object.values(nombres))),
          pista: 'Cuenta los puntos verdes: tri 3, cuadri 4, penta 5, hexa 6, hepta 7, octo 8.',
          hablar: '¿Cómo se llama esta figura?',
        }
      return {
        pregunta: `¿Cuántos vértices tiene esta figura?`,
        visual: figura(n),
        correcta: n,
        ops: opciones(n, [n + 1, n - 1, n * 2]),
        pista: 'Los vértices son las esquinas: cuenta los puntos verdes.',
        hablar: '¿Cuántos vértices tiene esta figura?',
      }
    },
    P() {
      const k = pick(Object.keys(CUADRI))
      const pistas = {
        Cuadrado: '4 lados iguales y 4 esquinas rectas.',
        Rectángulo: 'Esquinas rectas, pero dos lados largos y dos cortos.',
        Rombo: '4 lados iguales, pero sin esquinas rectas: parece un diamante.',
        Trapecio: 'Solo dos lados son paralelos: el de arriba y el de abajo.',
        Romboide: 'Lados opuestos paralelos, inclinado, y sin esquinas rectas.',
      }
      return {
        pregunta: '¿Qué cuadrilátero es?',
        visual: cuadri(k, pick([0, 0, -12, 12, 20, -20, 90])),
        correcta: k,
        ops: opciones(k, mezclar(Object.keys(CUADRI))),
        pista: pistas[k],
        hablar: '¿Qué cuadrilátero es?',
      }
    },
    L() {
      const c = pick([
        ['cubo', '¿Cuántas caras tiene este cuerpo?', 6, [4, 8, 12]],
        ['cubo', '¿Cuántas aristas tiene este cuerpo?', 12, [6, 8, 10]],
        ['prisma', '¿Cuántos vértices tiene este prisma?', 8, [6, 4, 12]],
        ['piramide', '¿Cuántas caras tiene esta pirámide de base cuadrada?', 5, [4, 6, 8]],
        ['piramide', '¿Cuántos vértices tiene esta pirámide de base cuadrada?', 5, [4, 6, 8]],
        ['cilindro', '¿Este cuerpo es poliedro o cuerpo redondo?', 'Cuerpo redondo', ['Poliedro']],
        ['cono', '¿Este cuerpo es poliedro o cuerpo redondo?', 'Cuerpo redondo', ['Poliedro']],
        ['prisma', '¿Este cuerpo es poliedro o cuerpo redondo?', 'Poliedro', ['Cuerpo redondo']],
        ['esfera', '¿Cuántos vértices tiene una esfera?', 0, [1, 2, 4]],
        ['cono', '¿Cuántos vértices tiene un cono?', 1, [0, 2, 3]],
      ])
      return {
        pregunta: c[1],
        visual: cuerpo(c[0]),
        correcta: c[2],
        ops: opciones(c[2], c[3]),
        pista:
          'Los poliedros tienen solo caras planas; los cuerpos redondos tienen una parte curva que rueda.',
        hablar: c[1],
      }
    },
  },

  // 4.° Estimación y medición de magnitudes
  'mat-4-g-f1': {
    N() {
      const c = pick([
        ['¿Cuánto mide más o menos una puerta de alto?', '2 m', ['20 cm', '20 m', '2 km'], '🚪'],
        ['¿Cuánto mide más o menos un lápiz nuevo?', '18 cm', ['18 m', '2 cm', '1 m'], '✏️'],
        ['¿Cuánto pesa más o menos una sandía?', '5 kg', ['5 g', '50 kg', '500 kg'], '🍉'],
        ['¿Cuánto pesa más o menos un pan?', '80 g', ['80 kg', '8 kg', '1 g'], '🥖'],
        ['¿Cuánto cabe más o menos en un balde?', '10 L', ['10 mL', '100 L', '1 mL'], '🪣'],
        ['¿Cuánto cabe más o menos en una cuchara?', '5 mL', ['5 L', '50 L', '500 L'], '🥄'],
        [
          '¿Cuánto mide más o menos una cancha de fútbol de largo?',
          '100 m',
          ['100 cm', '10 km', '10 cm'],
          '⚽',
        ],
        [
          '¿Cuánto pesa más o menos un estudiante de 4.°?',
          '30 kg',
          ['30 g', '300 kg', '3 kg'],
          '🧒',
        ],
      ])
      return {
        pregunta: c[0],
        visual: `<div class="visual grande">${c[3]}</div>`,
        correcta: c[1],
        ops: opciones(c[1], c[2]),
        pista: 'Imagina el objeto en tu mano o a tu lado y compáralo con algo que conozcas.',
        hablar: c[0],
      }
    },
    P() {
      const a = rnd(2, 9),
        b = rnd(1, 9)
      const l = a * 10 + b
      return {
        pregunta: `La cinta mide ${a} cm y ${b} mm. ¿Cuántos milímetros son?`,
        visual: `<div class="visual">📏</div>`,
        correcta: `${l} mm`,
        ops: opciones(`${l} mm`, [`${a + b} mm`, `${a * 100 + b} mm`, `${l + 10} mm`]),
        pista: '1 cm tiene 10 mm. Multiplica los cm por 10 y suma los mm.',
        hablar: `La cinta mide ${a} centímetros y ${b} milímetros. ¿Cuántos milímetros son?`,
      }
    },
    L() {
      const kg = rnd(1, 4),
        g = pick([100, 200, 250, 500, 750])
      const t = kg * 1000 + g,
        pe = contexto(PESADOS)
      if (Math.random() < 0.5)
        return {
          pregunta: `En la balanza hay ${kg} kg y ${g} g de ${pe.que}. ¿Cuántos gramos son?`,
          visual: `<div class="visual grande">⚖️${pe.emoji}</div>`,
          correcta: `${t} g`,
          ops: opciones(`${t} g`, [`${kg + g} g`, `${kg * 100 + g} g`, `${t + 1000} g`]),
          pista: '1 kg son 1000 g. Suma los gramos que sobran.',
          hablar: `En la balanza hay ${kg} kilos y ${g} gramos de ${pe.que}. ¿Cuántos gramos son?`,
        }
      const ml = pick([250, 500]),
        L = rnd(1, 4),
        v = (L * 1000) / ml,
        ja = contexto(JARRAS)
      return {
        pregunta: `¿Cuántos vasos de ${ml} mL se llenan con ${ja} de ${L} L?`,
        visual: `<div class="visual grande">🫙➡️${emojis('🥛', 3)}</div>`,
        correcta: v,
        ops: opciones(v, [v + 1, v - 1, v * 2, L]),
        pista: '1 L son 1000 mL. ¿Cuántas veces entra el vaso en esa cantidad?',
        hablar: `¿Cuántos vasos de ${ml} mililitros se llenan con ${L} litros?`,
      }
    },
  },

  // 4.° Secuencias con reglas sencillas
  'mat-4-e-f0': {
    N() {
      const k = pick([5, 10, 25, 50, 100]),
        a = rnd(1, 20) * k,
        h = rnd(2, 5)
      const s = Array.from({ length: 6 }, (_, i) => a + i * k)
      return {
        tipo: 'serie',
        serie: s.map((v, i) => (i === h ? '?' : v)),
        pregunta: '¿Qué número falta?',
        correcta: s[h],
        ops: opciones(s[h], [s[h] + 1, s[h] + k, s[h] - 1, s[h] + 10]),
        pista: 'Mira cuánto sube de un número al siguiente.',
        hablar: '¿Qué número falta en la serie?',
      }
    },
    P() {
      if (Math.random() < 0.5) {
        const a = rnd(2, 5),
          s = Array.from({ length: 5 }, (_, i) => a * 2 ** i)
        return {
          tipo: 'serie',
          serie: [...s.slice(0, 4), '?'],
          pregunta: '¿Qué número sigue?',
          correcta: s[4],
          ops: opciones(s[4], [s[3] + a, s[4] + 2, s[3] + s[2], s[4] * 2]),
          pista: 'Cada número es el doble del anterior.',
          hablar: '¿Qué número sigue?',
        }
      }
      const k = rnd(3, 9),
        a = rnd(60, 120),
        s = Array.from({ length: 6 }, (_, i) => a - i * k)
      return {
        tipo: 'serie',
        serie: [...s.slice(0, 5), '?'],
        pregunta: '¿Qué número sigue?',
        correcta: s[5],
        ops: opciones(s[5], [s[5] + 2 * k, s[4] + k, s[5] - 1, s[5] + 1]),
        pista: 'Esta serie baja. ¿Cuánto resta cada vez?',
        hablar: '¿Qué número sigue?',
      }
    },
    L() {
      const r = pick([
        ['suma 3', (x) => x + 3],
        ['suma 7', (x) => x + 7],
        ['multiplica por 2', (x) => x * 2],
        ['multiplica por 3', (x) => x * 3],
        ['resta 4', (x) => x - 4],
        ['suma 11', (x) => x + 11],
      ])
      let v = rnd(20, 40)
      const s = [v]
      for (let i = 0; i < 3; i++) s.push((v = r[1](v)))
      return {
        tipo: 'serie',
        serie: s,
        pregunta: '¿Cuál es la regla de la serie?',
        correcta: `La regla es: ${r[0]}`,
        ops: opciones(
          `La regla es: ${r[0]}`,
          mezclar([
            'La regla es: suma 3',
            'La regla es: suma 7',
            'La regla es: multiplica por 2',
            'La regla es: multiplica por 3',
            'La regla es: resta 4',
            'La regla es: suma 11',
          ]),
        ),
        largas: true,
        pista: 'Compara los dos primeros números y prueba la regla con los siguientes.',
        hablar: '¿Cuál es la regla de la serie?',
      }
    },
  },

  // 4.° Lectura de tablas y gráficos
  'mat-4-e-f1': {
    N() {
      const d = datosDistintos(etiquetas(VERDURAS, 4, { minus: true }), 4, () => rnd(2, 10) * 5)
      const c = pick(d)
      return {
        pregunta: `¿Cuántas arrobas de ${nombre(c)} se vendieron?`,
        visual: barras(d, 50, 10, 'Arrobas vendidas en el mercado'),
        correcta: c[1],
        ops: opciones(c[1], [c[1] + 5, c[1] - 5, c[1] + 10]),
        pista: 'Las líneas van de 10 en 10. Si la barra queda en medio, es el número del medio.',
        hablar: `¿Cuántas arrobas de ${nombre(c)} se vendieron?`,
      }
    },
    P() {
      const dias = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes']
      const v = dias.map(() => rnd(8, 30))
      while (new Set(v).size < v.length) v.forEach((_, i) => (v[i] = rnd(8, 30)))
      const [x] = elegir(1, { contables: true })
      const tabla = `<table class="tabla-datos"><caption>${mayus(x.p)} ${concuerda(x, 'vendidos')} por día</caption><tbody>${dias.map((d, i) => `<tr><th>${d}</th><td>${v[i]}</td></tr>`).join('')}</tbody></table>`
      if (Math.random() < 0.5) {
        const i = v.indexOf(Math.max(...v))
        return {
          pregunta: `¿Qué día se vendieron más ${x.p}?`,
          visual: tabla,
          correcta: dias[i],
          ops: opciones(dias[i], mezclar(dias)),
          pista: 'Busca el número más grande de la columna.',
          hablar: `¿Qué día se vendieron más ${x.p}?`,
        }
      }
      const [a, b] = mezclar([0, 1, 2, 3, 4]).slice(0, 2)
      return {
        pregunta: `¿Cuánt${x.f ? 'as' : 'os'} ${x.p} se vendieron entre el ${dias[a].toLowerCase()} y el ${dias[b].toLowerCase()}, juntos?`,
        visual: tabla,
        correcta: v[a] + v[b],
        ops: opciones(v[a] + v[b], [Math.abs(v[a] - v[b]), v[a] + v[b] + 1, v[a] + v[b] - 10]),
        pista: 'Busca los dos días en la tabla y suma sus números.',
        hablar: `¿Cuánt${x.f ? 'as' : 'os'} ${x.p} se vendieron entre el ${dias[a]} y el ${dias[b]}?`,
      }
    },
    L() {
      const d = datosDistintos(etiquetas(TRANSPORTE, 4, { minus: true }), 4, () => rnd(2, 10) * 5)
      const t = d.reduce((s, x) => s + x[1], 0)
      if (Math.random() < 0.5)
        return {
          pregunta: '¿Cuántos estudiantes respondieron en total?',
          visual: barras(d, 50, 10, '¿Cómo llegas a la escuela?'),
          correcta: t,
          ops: opciones(t, [t + 5, t - 5, t + 10]),
          pista: 'Lee las cuatro barras y súmalas.',
          hablar: '¿Cuántos estudiantes respondieron en total?',
        }
      const o = d.slice().sort((x, y) => y[1] - x[1])
      return {
        pregunta: `¿Cuántos más llegan en ${nombre(o[0])} que en ${nombre(o[3])}?`,
        visual: barras(d, 50, 10, '¿Cómo llegas a la escuela?'),
        correcta: o[0][1] - o[3][1],
        ops: opciones(o[0][1] - o[3][1], [o[0][1] + o[3][1], o[0][1], o[0][1] - o[3][1] + 5]),
        pista: 'Resta la barra más baja de la más alta.',
        hablar: `¿Cuántos más llegan en ${nombre(o[0])} que en ${nombre(o[3])}?`,
      }
    },
  },

  // 5.° Operaciones combinadas
  'mat-5-n-f0': {
    N() {
      const a = rnd(2, 20),
        b = rnd(2, 9),
        c = rnd(2, 9)
      return {
        pregunta: `${a} + ${b} × ${c} = ?`,
        correcta: a + b * c,
        ops: opciones(a + b * c, [(a + b) * c, a + b + c, a * b + c]),
        pista: 'Primero la multiplicación, después la suma.',
        hablar: `${a} más ${b} por ${c}`,
      }
    },
    P() {
      const a = rnd(2, 9),
        b = rnd(2, 9),
        c = rnd(2, 6),
        // Que el resultado nunca salga negativo: (2 + 2) × 2 − 9 daba −1.
        d = rnd(1, Math.min(9, (a + b) * c - 1))
      return {
        pregunta: `(${a} + ${b}) × ${c} − ${d} = ?`,
        correcta: (a + b) * c - d,
        ops: opciones((a + b) * c - d, [a + b * c - d, (a + b) * (c - d), (a + b) * c + d]),
        pista: 'Primero lo de adentro del paréntesis, después multiplica y al final resta.',
        hablar: `Paréntesis ${a} más ${b}, por ${c}, menos ${d}`,
      }
    },
    L() {
      const p = rnd(3, 8),
        n = rnd(2, 5),
        q = rnd(4, 12),
        m = rnd(2, 4),
        pago = Math.ceil((p * n + q * m) / 10) * 10 + pick([0, 10, 20])
      const vuelto = pago - (p * n + q * m),
        [c1, c2, e1, e2] = contexto(COMPRAS)
      return {
        pregunta: `Compras ${n} ${c1} de ${p} Bs. y ${m} ${c2} de ${q} Bs. Pagas con ${pago} Bs. ¿Cuánto te dan de cambio?`,
        visual: `<div class="visual">${emojis(e1, Math.min(n, 4))}${emojis(e2, Math.min(m, 3))}</div>`,
        correcta: vuelto,
        ops: opciones(vuelto, [p * n + q * m, pago - p - q, vuelto + 10, vuelto + p]),
        pista: `Primero ${n} × ${p} y ${m} × ${q}, súmalos, y eso réstalo de ${pago}.`,
        hablar: `Compras ${n} ${c1} de ${p} bolivianos y ${m} ${c2} de ${q}. Pagas con ${pago}. ¿Cuánto te dan de cambio?`,
      }
    },
  },

  // 5.° Suma y resta de fracciones heterogéneas
  'mat-5-n-f1': {
    N() {
      const b = pick([2, 3, 4, 5]),
        k = pick([2, 3]),
        d = b * k,
        a = rnd(1, b - 1),
        c = rnd(1, d - a * k)
      const n = a * k + c
      return {
        pregunta: `${frac(a, b)} + ${frac(c, d)} = ?`,
        visual: tira(d, a * k, c),
        contexto: `${a}/${b} es lo mismo que ${a * k}/${d}.`,
        correcta: `${n}/${d}`,
        ops: opciones(`${n}/${d}`, [`${a + c}/${b + d}`, `${a + c}/${d}`, `${n + 1}/${d}`]),
        pista:
          'Convierte la primera fracción a la misma cantidad de partes que la segunda y suma arriba.',
        hablar: `${a} de ${b} más ${c} de ${d}`,
      }
    },
    P() {
      const [b, d] = pick([
        [2, 3],
        [3, 4],
        [2, 5],
        [3, 5],
        [4, 5],
        [2, 7],
      ])
      const a = rnd(1, b - 1),
        c = rnd(1, d - 1)
      const n = a * d + c * b,
        m = b * d
      return {
        pregunta: `${frac(a, b)} + ${frac(c, d)} = ?`,
        correcta: reducir(n, m),
        ops: opciones(reducir(n, m), [
          `${a + c}/${b + d}`,
          `${a * c}/${m}`,
          `${a + c}/${m}`,
          `${n + 1}/${m}`,
        ]),
        pista: `Usa ${m} partes para las dos: multiplica en cruz y suma.`,
        hablar: `${a} de ${b} más ${c} de ${d}`,
      }
    },
    L() {
      const [b, d] = pick([
        [2, 3],
        [3, 4],
        [2, 5],
        [4, 3],
        [5, 2],
      ])
      const a = rnd(1, b - 1),
        c = rnd(1, d - 1),
        red = contexto(REDONDAS)
      const n = a * d - c * b,
        m = b * d
      if (n <= 0) {
        // Si sale negativo, que quede como suma de lo que comió la familia.
        const s = a * d + c * b,
          [n1, n2] = contexto(PAREJAS)
        return {
          pregunta: `${mayus(red.de)}, ${n1} comió ${frac(a, b)} y ${n2} ${frac(c, d)}. ¿Qué parte comieron entre los dos?`,
          correcta: reducir(s, m),
          ops: opciones(reducir(s, m), [`${a + c}/${b + d}`, `${a + c}/${m}`, `${s + 1}/${m}`]),
          pista: `Pasa las dos a ${m} partes y suma.`,
          hablar: `Qué parte ${red.de} comieron entre los dos`,
        }
      }
      return {
        pregunta: `Había ${frac(a, b)} ${red.de} y comieron ${frac(c, d)}. ¿Cuánto queda?`,
        visual: `<div class="visual grande">🍰</div>`,
        correcta: reducir(n, m),
        ops: opciones(reducir(n, m), [
          `${a - c > 0 ? a - c : a + c}/${Math.abs(b - d) || 1}`,
          `${a + c}/${m}`,
          `${n + 1}/${m}`,
        ]),
        pista: `Pasa las dos fracciones a ${m} partes y resta arriba.`,
        hablar: `Había ${a} de ${b} ${red.de} y comieron ${c} de ${d}. ¿Cuánto queda?`,
      }
    },
  },

  // 5.° Ángulos, paralelismo y perpendicularidad
  'mat-5-g-f0': {
    N() {
      const t = pick(['agudo', 'recto', 'obtuso', 'llano'])
      const g = { agudo: rnd(2, 8) * 10, recto: 90, obtuso: rnd(10, 17) * 10, llano: 180 }[t]
      return {
        pregunta: '¿Qué tipo de ángulo es?',
        visual: angulo(g),
        correcta: `Ángulo ${t}`,
        ops: opciones(
          `Ángulo ${t}`,
          mezclar(['Ángulo agudo', 'Ángulo recto', 'Ángulo obtuso', 'Ángulo llano']),
        ),
        pista:
          'Recto es como la esquina de un cuaderno. Más cerrado: agudo. Más abierto: obtuso. Una línea: llano.',
        hablar: '¿Qué tipo de ángulo es?',
      }
    },
    P() {
      const t = pick(['paralelas', 'perpendiculares', 'secantes'])
      return {
        pregunta: '¿Cómo son estas dos rectas?',
        visual: rectas(t, pick([0, 15, -15, 30, -30, 45, 60, -45])),
        correcta: `Son ${t}`,
        ops: opciones(
          `Son ${t}`,
          mezclar(['Son paralelas', 'Son perpendiculares', 'Son secantes']),
        ),
        pista:
          'Paralelas nunca se cruzan (como los rieles). Perpendiculares se cruzan formando una esquina recta.',
        hablar: '¿Cómo son estas dos rectas?',
      }
    },
    L() {
      if (Math.random() < 0.5) {
        const a = rnd(3, 9) * 10,
          b = rnd(3, 9) * 10
        const c = 180 - a - b
        if (c > 0)
          return {
            pregunta: `Un triángulo tiene ángulos de ${a}° y ${b}°. ¿Cuánto mide el tercero?`,
            visual: `<div class="visual grande">📐</div>`,
            correcta: `${c}°`,
            ops: opciones(`${c}°`, [`${360 - a - b}°`, `${a + b}°`, `${c + 10}°`]),
            pista: 'Los tres ángulos de un triángulo suman 180°.',
            hablar: `Un triángulo tiene ángulos de ${a} y ${b} grados. ¿Cuánto mide el tercero?`,
          }
      }
      const a = rnd(2, 8) * 10
      return {
        pregunta: `Dos ángulos forman un ángulo recto. Uno mide ${a}°. ¿Cuánto mide el otro?`,
        visual: angulo(90),
        correcta: `${90 - a}°`,
        ops: opciones(`${90 - a}°`, [`${180 - a}°`, `${a}°`, `${90 - a + 10}°`]),
        pista: 'Un ángulo recto mide 90°. Resta.',
        hablar: `Dos ángulos forman un recto. Uno mide ${a} grados. ¿Cuánto mide el otro?`,
      }
    },
  },

  // 5.° Conversión de unidades
  'mat-5-g-f1': {
    N() {
      const m = rnd(2, 15)
      if (Math.random() < 0.5)
        return {
          pregunta: `${m} m = ? cm`,
          visual: `<div class="visual grande">📏</div>`,
          correcta: `${m * 100} cm`,
          ops: opciones(`${m * 100} cm`, [`${m * 10} cm`, `${m * 1000} cm`, `${m + 100} cm`]),
          pista: '1 metro tiene 100 centímetros.',
          hablar: `${m} metros, ¿cuántos centímetros son?`,
        }
      const cm = m * 100
      return {
        pregunta: `${cm} cm = ? m`,
        correcta: `${m} m`,
        ops: opciones(`${m} m`, [`${cm / 10} m`, `${m * 1000} m`, `${m + 1} m`]),
        pista: 'Cada 100 cm forman 1 m: divide entre 100.',
        hablar: `${cm} centímetros, ¿cuántos metros son?`,
      }
    },
    P() {
      const c = pick([
        () => {
          const k = rnd(2, 9)
          return [
            `${k} km = ? m`,
            `${k * 1000} m`,
            [`${k * 100} m`, `${k * 10} m`, `${k * 10000} m`],
            '1 km son 1000 m.',
          ]
        },
        () => {
          const k = rnd(2, 9)
          return [
            `${k} kg = ? g`,
            `${k * 1000} g`,
            [`${k * 100} g`, `${k * 10} g`, `${k + 1000} g`],
            '1 kg son 1000 g.',
          ]
        },
        () => {
          const k = rnd(2, 9)
          return [
            `${k * 1000} mL = ? L`,
            `${k} L`,
            [`${k * 10} L`, `${k * 100} L`, `${k + 1} L`],
            '1000 mL forman 1 L.',
          ]
        },
        () => {
          const k = rnd(2, 9)
          return [
            `${k} h = ? min`,
            `${k * 60} min`,
            [`${k * 100} min`, `${k * 10} min`, `${k * 60 + 10} min`],
            '1 hora tiene 60 minutos.',
          ]
        },
      ])()
      return {
        pregunta: c[0],
        correcta: c[1],
        ops: opciones(c[1], c[2]),
        pista: c[3],
        hablar: c[0].replace('= ?', 'son cuántos'),
      }
    },
    L() {
      const m = rnd(1, 9),
        cm = rnd(5, 95)
      if (Math.random() < 0.5)
        return {
          pregunta: `${m} m y ${cm} cm = ? cm`,
          correcta: `${m * 100 + cm} cm`,
          ops: opciones(`${m * 100 + cm} cm`, [
            `${m + cm} cm`,
            `${m * 10 + cm} cm`,
            `${m * 1000 + cm} cm`,
          ]),
          pista: 'Pasa los metros a centímetros (× 100) y suma los que sobran.',
          hablar: `${m} metros y ${cm} centímetros, ¿cuántos centímetros son?`,
        }
      const g = rnd(1, 4) * 250
      const kg = rnd(1, 5),
        pe2 = contexto(PESADOS)
      return {
        pregunta: `Una bolsa de ${pe2.que} pesa ${kg} kg y otra ${g} g. ¿Cuántos gramos pesan juntas?`,
        visual: `<div class="visual grande">🛍️🛍️</div>`,
        correcta: `${kg * 1000 + g} g`,
        ops: opciones(`${kg * 1000 + g} g`, [
          `${kg + g} g`,
          `${kg * 100 + g} g`,
          `${kg * 1000 + g + 100} g`,
        ]),
        pista: 'Primero pasa los kg a g (× 1000), después suma.',
        hablar: `Una bolsa pesa ${kg} kilos y otra ${g} gramos. ¿Cuántos gramos pesan juntas?`,
      }
    },
  },

  // 5.° Patrones y secuencias
  'mat-5-e-f0': {
    N() {
      const k = rnd(3, 12),
        a = rnd(1, 30),
        s = Array.from({ length: 6 }, (_, i) => a + i * k),
        h = rnd(1, 5)
      return {
        tipo: 'serie',
        serie: s.map((v, i) => (i === h ? '?' : v)),
        pregunta: '¿Qué número falta?',
        correcta: s[h],
        ops: opciones(s[h], [s[h] + 1, s[h] - 1, s[h] + k, s[h] - 2]),
        pista: 'Encuentra cuánto aumenta cada vez.',
        hablar: '¿Qué número falta?',
      }
    },
    P() {
      // Sube cada vez un poco más: +1, +2, +3…
      // 18-11-2026: el primer salto y cuánto crece cambian (antes, siempre +2, +3, +4…).
      const a = rnd(1, 20),
        d = rnd(1, 5),
        c = pick([1, 1, 2]),
        s = [a]
      for (let i = 1; i < 6; i++) s.push(s[i - 1] + d + (i - 1) * c)
      return {
        tipo: 'serie',
        serie: [...s.slice(0, 5), '?'],
        pregunta: '¿Qué número sigue?',
        correcta: s[5],
        ops: opciones(s[5], [s[4] + 5, s[5] + 1, s[4] + 2, s[5] - 1]),
        pista: `Mira los saltos: cada salto es ${c === 1 ? 'uno' : 'dos'} más grande que el anterior.`,
        hablar: '¿Qué número sigue?',
      }
    },
    L() {
      // Figuras que crecen: cuadrados de palitos, o la cuenta al revés.
      const n = rnd(4, 20)
      const fila = (k) => `<span class="palitos">${'<i></i>'.repeat(k)}</span>`
      const visual = `<div class="crecen">${fila(1)}${fila(2)}${fila(3)}<b>…</b></div>`
      if (Math.random() < 0.35) {
        const p = 3 * n + 1
        return {
          pregunta: `Con 1 cuadrado se usan 4 palitos, con 2 en fila 7, con 3 en fila 10. Si usé ${p} palitos, ¿cuántos cuadrados armé?`,
          visual,
          correcta: n,
          ops: opciones(n, [n + 1, n - 1, Math.round(p / 4)]),
          pista: `Quita el primer palito (${p} − 1) y reparte de 3 en 3.`,
          hablar: `¿Cuántos cuadrados con ${p} palitos?`,
        }
      }
      return {
        pregunta: `Con 1 cuadrado se usan 4 palitos, con 2 cuadrados en fila 7, con 3 cuadrados 10. ¿Cuántos palitos para ${n} cuadrados?`,
        visual,
        correcta: 3 * n + 1,
        ops: opciones(3 * n + 1, [4 * n, 3 * n, 3 * n + 4]),
        pista: 'Cada cuadrado nuevo agrega 3 palitos. Empiezas con 4.',
        hablar: `¿Cuántos palitos se necesitan para ${n} cuadrados?`,
      }
    },
  },

  // 5.° Tablas y gráficos de barras
  'mat-5-e-f1': {
    N() {
      const d = datosDistintos(etiquetas(PUESTOS_FERIA, 5), 4, () => rnd(2, 12) * 10)
      const c = pick(d)
      return {
        pregunta: `¿Cuánto vendió el puesto de ${nombre(c)}?`,
        visual: barras(d, 120, 20, 'Lo que vendió cada puesto de la feria (Bs.)'),
        correcta: c[1],
        ops: opciones(c[1], [c[1] + 10, c[1] - 10, c[1] + 20]),
        pista: 'Las líneas van de 20 en 20: si la barra queda entre dos, es el número del medio.',
        hablar: `¿Cuánto vendió el puesto de ${nombre(c)}?`,
      }
    },
    P() {
      const d = datosDistintos(etiquetas(PUESTOS_FERIA, 5), 4, () => rnd(2, 12) * 10)
      const o = d.slice().sort((x, y) => y[1] - x[1])
      return {
        pregunta: `¿Cuántos bolivianos más vendió ${nombre(o[0])} que ${nombre(o[3])}?`,
        visual: barras(d, 120, 20, 'Lo que vendió cada puesto de la feria (Bs.)'),
        correcta: o[0][1] - o[3][1],
        ops: opciones(o[0][1] - o[3][1], [o[0][1] + o[3][1], o[0][1], o[0][1] - o[3][1] + 10]),
        pista: 'Lee las dos barras y resta la más baja de la más alta.',
        hablar: `¿Cuánto más vendió ${nombre(o[0])} que ${nombre(o[3])}?`,
      }
    },
    L() {
      const d = datosDistintos(etiquetas(PUESTOS_FERIA, 5), 4, () => rnd(2, 12) * 10)
      const t = d.reduce((x, y) => x + y[1], 0)
      return {
        pregunta: '¿Cuánto vendió la feria en total?',
        visual: barras(d, 120, 20, 'Lo que vendió cada puesto de la feria (Bs.)'),
        correcta: t,
        ops: opciones(t, [t + 20, t - 20, t + 100]),
        pista: 'Lee cada barra y súmalas.',
        hablar: '¿Cuánto vendió la feria en total?',
      }
    },
  },

  // 6.° Problemas con naturales, decimales y fracciones
  'mat-6-n-f0': {
    N() {
      const a = rnd(2, 9) + pick([0.5, 0.25, 0.75, 0.2]),
        b = rnd(1, 6) + pick([0.5, 0.25, 0.75, 0.3])
      const t = a + b
      const [x, y] = elegirPara([a, b])
      return {
        pregunta: `${mayus(un(x))} cuesta ${bs(a)} y ${un(y)} ${bs(b)}. ¿Cuánto pagas por los dos?`,
        visual: `<div class="visual grande">${x.e}${y.e}</div>`,
        correcta: bs(t),
        ops: opciones(bs(t), [bs(t + 1), bs(t - 0.1), bs(Math.floor(a) + Math.floor(b))]),
        pista: 'Escribe uno debajo del otro, con la coma en la misma columna, y suma.',
        hablar: `${mayus(un(x))} cuesta ${coma(a)} y ${un(y)} ${coma(b)}. ¿Cuánto pagas por los dos?`,
      }
    },
    P() {
      const d = pick([2, 3, 4, 5, 8, 10]),
        n = rnd(1, d - 1),
        total = d * rnd(4, 30)
      return {
        pregunta: `¿Cuánto es ${frac(n, d)} de ${total}?`,
        correcta: (total / d) * n,
        ops: opciones((total / d) * n, [total / d, total * n, (total / d) * n + d, total - n]),
        pista: `Divide ${total} entre ${d} y multiplica por ${n}.`,
        hablar: `¿Cuánto es ${n} de ${d} de ${total}?`,
      }
    },
    L() {
      const kg = pick([1.5, 2.5, 0.5, 3.5]),
        p = rnd(4, 12),
        pk = contexto(POR_KILO)
      if (Math.random() < 0.5)
        return {
          pregunta: `El kilo de ${pk.que} cuesta ${p * 5} Bs. ¿Cuánto cuestan ${coma(kg)} kg?`,
          visual: `<div class="visual grande">${pk.emoji}⚖️</div>`,
          correcta: bs(kg * p * 5),
          ops: opciones(bs(kg * p * 5), [
            bs(p * 5 + kg),
            bs(Math.floor(kg) * p * 5),
            bs(kg * p * 5 + 5),
          ]),
          pista: `Medio kilo es la mitad del precio. Suma los kilos enteros y la mitad.`,
          hablar: `El kilo de ${pk.que} cuesta ${p * 5} bolivianos. ¿Cuánto cuestan ${coma(kg)} kilos?`,
        }
      const precio = rnd(4, 20) * 10,
        pc = pick([10, 20, 25, 50]),
        rebaja = contexto(REBAJAS)
      return {
        pregunta: `${rebaja} cuesta ${precio} Bs. y tiene ${pc} % de descuento. ¿Cuánto pagas?`,
        visual: `<div class="visual grande">🎒🏷️</div>`,
        correcta: bs(precio - (precio * pc) / 100),
        ops: opciones(bs(precio - (precio * pc) / 100), [
          bs((precio * pc) / 100),
          // El error de restar el número del % sin calcularlo; nunca bajo cero.
          bs(precio > pc ? precio - pc : precio + pc),
          bs(precio),
        ]),
        pista: `${caminoDe(pc, precio)} Ese es el descuento: réstalo del precio.`,
        ...ayudaPorcentaje(pc, precio, 'descuento'),
        errores: erroresPorcentaje(pc, precio, 'descuento', bs),
        hablar: `${rebaja} cuesta ${precio} bolivianos con ${pc} por ciento de descuento. ¿Cuánto pagas?`,
      }
    },
  },

  // 6.° Operaciones con números enteros
  'mat-6-n-f1': {
    N() {
      const t = rnd(-9, 25)
      return {
        pregunta: '¿Qué temperatura marca el termómetro?',
        visual: termometro(t),
        correcta: `${ent(t)} °C`,
        ops: opciones(`${ent(t)} °C`, [
          `${ent(-t || 1)} °C`,
          `${ent(t + 1)} °C`,
          `${ent(t - 2)} °C`,
        ]),
        pista: 'Debajo del 0 los números llevan el signo menos. Cuenta las rayitas desde el 0.',
        hablar: '¿Qué temperatura marca el termómetro?',
      }
    },
    P() {
      const t = rnd(-6, 12),
        c = rnd(3, 12),
        sube = Math.random() < 0.5
      const f = sube ? t + c : t - c
      return {
        pregunta: `En ${contexto(FRIOS)}, a la madrugada hacía ${ent(t)} °C. La temperatura ${sube ? 'subió' : 'bajó'} ${c} grados. ¿Cuánto hace ahora?`,
        visual: termometro(t, [f]),
        correcta: `${ent(f)} °C`,
        ops: opciones(`${ent(f)} °C`, [
          `${ent(sube ? t - c : t + c)} °C`,
          `${ent(-f || 1)} °C`,
          `${ent(f + 1)} °C`,
        ]),
        pista: sube
          ? 'Si sube, cuenta hacia arriba en el termómetro.'
          : 'Si baja, cuenta hacia abajo; después del 0 vienen los negativos.',
        hablar: `Hacía ${ent(t)} grados y ${sube ? 'subió' : 'bajó'} ${c}. ¿Cuánto hace ahora?`,
      }
    },
    L() {
      const a = rnd(-12, 12) || 3,
        b = rnd(-12, 12) || -4,
        op = pick(['+', '−'])
      const r = op === '+' ? a + b : a - b
      const pb = b < 0 ? `(${ent(b)})` : ent(b)
      return {
        pregunta: `${ent(a)} ${op} ${pb} = ?`,
        correcta: ent(r),
        ops: opciones(ent(r), [
          ent(-r || 1),
          ent(op === '+' ? a - b : a + b),
          ent(r + 1),
          ent(r - 2),
        ]),
        pista:
          op === '+'
            ? 'Piensa en el termómetro: empieza en el primero y muévete lo que dice el segundo.'
            : 'Restar un número negativo es lo mismo que sumar su positivo.',
        hablar: `${ent(a)} ${op === '+' ? 'más' : 'menos'} ${ent(b)}`,
      }
    },
  },

  // 6.° Áreas y perímetros
  'mat-6-g-f0': {
    N() {
      const w = rnd(2, 8),
        h = rnd(2, 5)
      return {
        pregunta: '¿Cuál es el área? Cuenta los cuadraditos de 1 cm².',
        visual: cuadricula(rect(w, h), w, h),
        correcta: `${w * h} cm²`,
        ops: opciones(`${w * h} cm²`, [`${2 * (w + h)} cm²`, `${w + h} cm²`, `${w * h + 1} cm²`]),
        pista: `Hay ${h} filas de ${w} cuadraditos: ${h} × ${w}.`,
        hablar: '¿Cuál es el área?',
      }
    },
    P() {
      const w = rnd(3, 12),
        h = rnd(2, 9),
        amb = contexto(AMBIENTES)
      if (Math.random() < 0.5)
        return {
          pregunta: `${contexto(TERRENOS)} es un rectángulo de ${w} m por ${h} m. ¿Cuántos metros de alambre se necesitan para rodearlo?`,
          visual: `<div class="visual grande">🏡</div>`,
          correcta: `${2 * (w + h)} m`,
          ops: opciones(`${2 * (w + h)} m`, [`${w * h} m`, `${w + h} m`, `${2 * (w + h) + 2} m`]),
          pista: 'El perímetro es la vuelta completa: suma los 4 lados.',
          hablar: `Un rectángulo de ${w} por ${h} metros. ¿Cuánto alambre para rodearlo?`,
        }
      return {
        pregunta: `${amb} mide ${w} m por ${h} m. ¿Cuántos metros cuadrados de piso tiene?`,
        visual: `<div class="visual grande">🛏️</div>`,
        correcta: `${w * h} m²`,
        ops: opciones(`${w * h} m²`, [`${2 * (w + h)} m²`, `${w + h} m²`, `${w * h + w} m²`]),
        pista: 'El área de un rectángulo es largo × ancho.',
        hablar: `${amb} mide ${w} por ${h} metros. ¿Cuántos metros cuadrados tiene?`,
      }
    },
    L() {
      const b = rnd(3, 10) * 2,
        h = rnd(2, 9)
      if (Math.random() < 0.5)
        return {
          pregunta: `Un triángulo tiene base ${b} cm y altura ${h} cm. ¿Cuál es su área?`,
          visual: `<svg class="figura" viewBox="0 0 180 130" role="img" aria-label="Triángulo"><polygon points="15,115 165,115 60,15" fill="var(--sun-soft)" stroke="var(--fam-deep)" stroke-width="4" stroke-linejoin="round"/><line x1="60" y1="15" x2="60" y2="115" stroke="var(--fam)" stroke-width="2.5" stroke-dasharray="5 4"/><text x="90" y="128" font-size="13" font-weight="700" fill="var(--ink)">${b} cm</text><text x="64" y="70" font-size="13" font-weight="700" fill="var(--ink)">${h} cm</text></svg>`,
          correcta: `${(b * h) / 2} cm²`,
          ops: opciones(`${(b * h) / 2} cm²`, [
            `${b * h} cm²`,
            `${b + h} cm²`,
            `${(b * h) / 2 + 2} cm²`,
          ]),
          pista: 'El triángulo es la mitad de un rectángulo: base × altura ÷ 2.',
          hablar: `Un triángulo tiene base ${b} y altura ${h}. ¿Cuál es su área?`,
        }
      const w = rnd(4, 7),
        h1 = rnd(2, 3),
        w2 = rnd(1, w - 2),
        h2 = rnd(1, 3)
      const celdas = [...rect(w, h1), ...rect(w2, h2, 0, h1)]
      return {
        pregunta: 'Esta figura tiene forma de L. ¿Cuál es su área?',
        visual: cuadricula(celdas, w, h1 + h2, false),
        correcta: `${celdas.length} cm²`,
        ops: opciones(`${celdas.length} cm²`, [
          `${w * (h1 + h2)} cm²`,
          `${celdas.length + 2} cm²`,
          `${w * h1} cm²`,
        ]),
        pista: 'Pártela en dos rectángulos, calcula cada área y súmalas.',
        hablar: 'Esta figura tiene forma de L. ¿Cuál es su área?',
      }
    },
  },

  // 6.° Conversión de unidades (con decimales)
  'mat-6-g-f1': {
    N() {
      const c = pick([
        () => {
          const k = rnd(2, 9)
          return [`${k} km = ? m`, `${k * 1000} m`, [`${k * 100} m`, `${k * 10} m`]]
        },
        () => {
          const k = rnd(2, 9)
          return [`${k} L = ? mL`, `${k * 1000} mL`, [`${k * 100} mL`, `${k * 10} mL`]]
        },
        () => {
          const k = rnd(2, 9)
          return [`${k} t = ? kg`, `${k * 1000} kg`, [`${k * 100} kg`, `${k * 10} kg`]]
        },
      ])()
      return {
        pregunta: c[0],
        correcta: c[1],
        ops: opciones(c[1], c[2]),
        pista: 'Kilo y tonelada valen mil: multiplica por 1000.',
        hablar: c[0].replace('= ?', 'son cuántos'),
      }
    },
    P() {
      const k = rnd(1, 9) + pick([0.5, 0.25, 0.75])
      const c = pick([
        [
          `${coma(k)} km = ? m`,
          `${k * 1000} m`,
          [`${k * 100} m`, `${Math.floor(k) * 1000} m`, `${k * 10} m`],
        ],
        [
          `${coma(k)} kg = ? g`,
          `${k * 1000} g`,
          [`${k * 100} g`, `${Math.floor(k) * 1000} g`, `${k * 10} g`],
        ],
        [
          `${coma(k)} L = ? mL`,
          `${k * 1000} mL`,
          [`${k * 100} mL`, `${Math.floor(k) * 1000} mL`, `${k * 10} mL`],
        ],
      ])
      return {
        pregunta: c[0],
        correcta: c[1],
        ops: opciones(c[1], c[2]),
        pista: 'Multiplicar por 1000 es correr la coma tres lugares a la derecha.',
        hablar: c[0].replace('= ?', 'son cuántos'),
      }
    },
    L() {
      const g = rnd(11, 99) * 50
      if (Math.random() < 0.5)
        return {
          pregunta: `${g} g = ? kg`,
          correcta: `${coma(g / 1000)} kg`,
          ops: opciones(`${coma(g / 1000)} kg`, [
            `${coma(g / 100)} kg`,
            `${coma(g / 10)} kg`,
            `${g * 1000} kg`,
          ]),
          pista:
            'Para pasar de g a kg divide entre 1000: corre la coma tres lugares a la izquierda.',
          hablar: `${g} gramos son cuántos kilos`,
        }
      const vi = contexto(VIAJES),
        min = Math.max(70, rnd(vi.min[0], vi.min[1]))
      return {
        pregunta: `El viaje de ${vi.de} a ${vi.a} dura ${min} minutos. ¿Cuántas horas y minutos son?`,
        visual: `<div class="visual grande">🚌⏱️</div>`,
        correcta: `${Math.floor(min / 60)} h ${min % 60} min`,
        ops: opciones(`${Math.floor(min / 60)} h ${min % 60} min`, [
          `${Math.floor(min / 100)} h ${min % 100} min`,
          `${Math.floor(min / 60) + 1} h ${min % 60} min`,
          `${Math.floor(min / 60)} h ${(min % 60) + 10} min`,
        ]),
        pista: 'Cada 60 minutos forman 1 hora. Lo que sobra son minutos.',
        hablar: `${min} minutos, ¿cuántas horas y minutos son?`,
      }
    },
  },

  // 6.° Reglas de patrones y secuencias
  'mat-6-e-f0': {
    N() {
      const k = rnd(4, 15),
        a = rnd(2, 40),
        s = Array.from({ length: 6 }, (_, i) => a + i * k)
      return {
        tipo: 'serie',
        serie: [...s.slice(0, 5), '?'],
        pregunta: '¿Qué número sigue?',
        correcta: s[5],
        ops: opciones(s[5], [s[5] + 1, s[5] - k + 1, s[5] + k]),
        pista: 'Resta dos números seguidos para saber cuánto aumenta.',
        hablar: '¿Qué número sigue?',
      }
    },
    P() {
      const m = rnd(2, 6),
        c = rnd(0, 5),
        n = rnd(8, 15)
      const t = (i) => m * i + c
      return {
        tipo: 'serie',
        serie: [t(1), t(2), t(3), t(4), '…'],
        pregunta: `¿Qué número va en el lugar ${n}?`,
        correcta: t(n),
        ops: opciones(t(n), [t(n) + m, t(4) + n, m * n, t(n) - 1]),
        pista: `Sube de ${m} en ${m}: el lugar ${n} es ${m} × ${n}${c ? ` + ${c}` : ''}.`,
        hablar: `¿Qué número va en el lugar ${n}?`,
      }
    },
    L() {
      const m = rnd(2, 7),
        c = rnd(1, 9)
      const regla = `${m} × n + ${c}`
      return {
        tipo: 'serie',
        serie: [m + c, 2 * m + c, 3 * m + c, 4 * m + c],
        pregunta: '¿Qué regla forma la serie? (n es el lugar)',
        correcta: regla,
        ops: opciones(regla, [
          `${m} × n`,
          `n + ${m + c}`,
          `${m + 1} × n + ${c - 1}`,
          `${c} × n + ${m}`,
        ]),
        largas: true,
        pista: 'Prueba la regla con n = 1 y n = 2: tiene que dar los dos primeros números.',
        hablar: '¿Qué regla forma la serie?',
      }
    },
  },

  // 6.° Gráficos de barras y circulares
  'mat-6-e-f1': {
    N() {
      const d = repartoTorta()
      const o = d.slice().sort((a, b) => b[1] - a[1])
      if (o[0][1] === o[1][1]) {
        const menos = d.find((x) => x[1] === Math.min(...d.map((y) => y[1])))
        return {
          pregunta: '¿Qué deporte eligieron menos estudiantes?',
          visual: torta(d),
          correcta: menos[0],
          ops: opciones(menos[0], mezclar(d.map((x) => x[0]))),
          pista: 'La porción más chica es la que menos eligieron.',
          largas: true,
          hablar: '¿Qué deporte eligieron menos estudiantes?',
        }
      }
      return {
        pregunta: '¿Qué deporte prefiere la mayoría del curso?',
        visual: torta(d),
        correcta: o[0][0],
        ops: opciones(o[0][0], mezclar(d.map((x) => x[0]))),
        largas: true,
        pista: 'La porción más grande del círculo es la preferida.',
        hablar: '¿Qué deporte prefiere la mayoría del curso?',
      }
    },
    P() {
      const d = repartoTorta()
      const c = pick(d)
      return {
        pregunta: `¿Qué porcentaje del curso eligió ${nombre(c)}?`,
        visual: torta(d),
        correcta: PORC[c[1]],
        ops: opciones(PORC[c[1]], mezclar(Object.values(PORC))),
        pista: 'Todo el círculo es 100 %. La mitad es 50 % y un cuarto es 25 %.',
        hablar: `¿Qué porcentaje eligió ${nombre(c)}?`,
      }
    },
    L() {
      const d = repartoTorta()
      const c = pick(d),
        total = pick([16, 24, 32, 40])
      const r = (total / 8) * c[1]
      return {
        pregunta: `En el curso hay ${total} estudiantes. ¿Cuántos eligieron ${nombre(c)}?`,
        visual: torta(d),
        correcta: r,
        ops: opciones(r, [c[1], r + total / 8, total - r, r + 1]),
        pista: `Cada octavo del círculo son ${total / 8} estudiantes.`,
        hablar: `En el curso hay ${total} estudiantes. ¿Cuántos eligieron ${nombre(c)}?`,
      }
    },
  },
}

// Para los juegos de variantesMat.js (31-10-2026).
export {
  angulo,
  barras,
  bs,
  coma,
  cuadri,
  cuadricula,
  ent,
  figura,
  mcd,
  rect,
  rectas,
  reducir,
  termometro,
  torta,
}

export { JUEGOS_456 } from './nombresJuegos.js'
