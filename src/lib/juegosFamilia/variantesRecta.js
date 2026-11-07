// «¿Dónde va el número?» (dueño, 07-11-2026: ideas de repositorios con más de
// mil estrellas). Ubicar un número en la recta es de los juegos con más
// evidencia para el sentido numérico (Siegler y Booth, 2004; Siegler y Ramani,
// 2008): el niño que sabe DÓNDE cae el 47 entiende cuánto es. Aquí la recta
// marca cuatro lugares (A, B, C, D) y el niño toca la letra: no hace falta
// arrastrar, que en celulares viejos falla.
//
// Va en tres aprendizajes del Anexo 1 donde la recta ES el contenido:
// 1.° lectura de números, 3.° fracciones y 6.° números enteros.
// rnd y mezclar propios: generadores.js importa variantes.js, que importa este
// archivo, y entrar por aquí rompería el ciclo de importaciones.
const rnd = (a, b) => a + Math.floor(Math.random() * (b - a + 1))
const mezclar = (xs) => {
  const a = [...xs]
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1))
    ;[a[i], a[j]] = [a[j], a[i]]
  }
  return a
}

const LETRAS = ['A', 'B', 'C', 'D']

/**
 * La recta de `desde` a `hasta` con sus rayitas cada `paso`, números escritos
 * cada `rotulo`, y las cuatro flechas en `lugares` (ya ordenados de izquierda a
 * derecha). `texto(v)` escribe cada número (fracciones, negativos).
 */
function recta({ desde, hasta, paso, rotulo, lugares, texto = String }) {
  const w = 340,
    x0 = 22,
    xs = (v) => x0 + ((v - desde) / (hasta - desde)) * (w - 2 * x0)
  let s = `<line x1="${x0}" y1="62" x2="${w - x0}" y2="62" stroke="var(--fam-deep)" stroke-width="3"/>`
  const n = Math.round((hasta - desde) / paso)
  for (let k = 0; k <= n; k++) {
    const v = desde + k * paso
    const conNumero = Math.abs(Math.round((v - desde) / rotulo) * rotulo - (v - desde)) < 1e-9
    s += `<line x1="${xs(v)}" y1="${conNumero ? 54 : 57}" x2="${xs(v)}" y2="${conNumero ? 70 : 67}" stroke="var(--fam-deep)" stroke-width="${conNumero ? 2.5 : 1.2}"/>`
    if (conNumero)
      s += `<text x="${xs(v)}" y="90" text-anchor="middle" font-size="13" font-weight="800" fill="var(--fam-deep)">${texto(v)}</text>`
  }
  lugares.forEach((v, k) => {
    const x = xs(v)
    s += `<path d="M${x},50 l-7,-12 h14 z" fill="#e0892b"/>`
    s += `<circle cx="${x}" cy="22" r="12" fill="#e0892b"/><text x="${x}" y="27" text-anchor="middle" font-size="14" font-weight="900" fill="#fff">${LETRAS[k]}</text>`
  })
  return `<svg class="recta" viewBox="0 0 ${w} 100" role="img" aria-label="Recta numérica de ${texto(desde)} a ${texto(hasta)} con los lugares A, B, C y D">${s}</svg>`
}

/**
 * El número que se pide y tres lugares más, todos múltiplos de `grano` dentro
 * de la recta y separados al menos `lejos` entre sí, para que la respuesta no
 * dependa de un ojo de águila. Devuelve los lugares ordenados y la letra buena.
 */
function lugaresPara(meta, { desde, hasta, grano, lejos }) {
  const todos = []
  for (let v = desde; v <= hasta + 1e-9; v += grano) todos.push(Math.round(v * 1000) / 1000)
  const elegidos = [meta]
  for (const v of mezclar(todos)) {
    if (elegidos.length === 4) break
    if (elegidos.every((u) => Math.abs(u - v) >= lejos - 1e-9)) elegidos.push(v)
  }
  // Si la recta es corta y no entran cuatro bien separados, se acepta lo que haya
  // (nunca menos de dos: el test de rondas justas lo exige).
  const lugares = [...elegidos].sort((a, b) => a - b)
  return { lugares, correcta: LETRAS[lugares.indexOf(meta)], ops: LETRAS.slice(0, lugares.length) }
}

function ejercicio({ meta, dice, rango, pista, texto }) {
  const { lugares, correcta, ops } = lugaresPara(meta, rango)
  return {
    pregunta: `¿Dónde va el ${dice}?`,
    visual: recta({ ...rango, lugares, texto }),
    correcta,
    ops,
    pista,
    hablar: `¿Dónde va el ${dice}? Toca la letra.`,
  }
}

const mitad = (desde, hasta) => (desde + hasta) / 2

// ── 1.° números naturales ────────────────────────────────────────────────────
function naturales(hasta, paso, rotulo, lejos) {
  return () => {
    const meta = rnd(1, hasta - 1)
    const m = mitad(0, hasta)
    return ejercicio({
      meta,
      dice: String(meta),
      rango: { desde: 0, hasta, paso, rotulo, grano: 1, lejos },
      pista:
        meta === m
          ? `El ${meta} está justo en la mitad entre 0 y ${hasta}.`
          : `La mitad es ${m}. El ${meta} es ${meta < m ? 'menor' : 'mayor'}, así que va ${meta < m ? 'antes, a la izquierda' : 'después, a la derecha'}.`,
    })
  }
}

// ── 3.° fracciones de 0 a 1 (y a 2 en ⭐) ───────────────────────────────────
const texFrac = (d) => (v) => {
  if (Math.abs(v) < 1e-9) return '0'
  const n = Math.round(v * d)
  return n % d === 0 ? String(n / d) : `${n}/${d}`
}
function fracciones(dens, hasta) {
  return () => {
    const d = dens[rnd(0, dens.length - 1)]
    const n = rnd(1, d * hasta - 1)
    const meta = Math.round((n / d) * 1000) / 1000
    return ejercicio({
      meta,
      dice: `${n}/${d}`,
      rango: { desde: 0, hasta, paso: 1 / d, rotulo: 1, grano: 1 / d, lejos: Math.max(1 / d, 0.2) },
      texto: texFrac(d),
      pista: `Entre 0 y 1 hay ${d} partes iguales. Cuenta ${n} rayitas desde el 0.`,
    })
  }
}

// ── 6.° números enteros ──────────────────────────────────────────────────────
const texEnt = (v) => (v < 0 ? `−${Math.abs(v)}` : String(v))
function enteros(lim, paso, rotulo, lejos) {
  return () => {
    let meta = rnd(-lim + 1, lim - 1)
    if (meta === 0) meta = -3
    return ejercicio({
      meta,
      dice: texEnt(meta),
      rango: { desde: -lim, hasta: lim, paso, rotulo, grano: 1, lejos },
      texto: texEnt,
      pista:
        meta < 0
          ? `Los negativos van a la izquierda del 0. El ${texEnt(meta)} está ${-meta} lugares antes del 0.`
          : `Los positivos van a la derecha del 0: cuenta ${meta} lugares desde el 0.`,
    })
  }
}

export const VARIANTES_RECTA = {
  'mat-1-n-f0': [
    {
      clave: 'recta1',
      nombre: '¿Dónde va el número?',
      gen: { N: naturales(10, 1, 5, 2), P: naturales(20, 1, 10, 3), L: naturales(100, 10, 50, 15) },
    },
  ],
  'mat-3-n-f1': [
    {
      clave: 'recta3',
      nombre: '¿Dónde va la fracción?',
      gen: { N: fracciones([2, 4], 1), P: fracciones([3, 5, 6], 1), L: fracciones([2, 3, 4], 2) },
    },
  ],
  'mat-6-n-f1': [
    {
      clave: 'recta6',
      nombre: '¿Dónde va el número entero?',
      gen: { N: enteros(5, 1, 5, 2), P: enteros(10, 1, 5, 3), L: enteros(20, 1, 10, 5) },
    },
  ],
}
