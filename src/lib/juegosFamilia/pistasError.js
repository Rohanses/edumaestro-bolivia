/**
 * Pistas según el error (pedido del dueño, 06-11-2026).
 *
 * Antes, al equivocarse, el niño leía la misma pista elegía lo que eligiera
 * («Suma las unidades y después las decenas»). Pero 47 + 25 = 62 y 47 + 25 = 22
 * son errores distintos: en el primero se olvidó la llevada, en el segundo
 * restó. La pista tiene que hablar de SU error.
 *
 * La idea viene de Oppia (cada respuesta equivocada tiene su propia
 * retroalimentación). Lo propio aquí: en vez de escribir a mano una pista por
 * cada distractor de los ~270 generadores, se reconoce el error mirando la
 * pregunta y el número que eligió, con las confusiones típicas de Primaria. Si
 * no se reconoce ninguna, queda la pista de siempre del ejercicio.
 *
 * `tipo` sirve también para el informe del papá (escalera.js, ERRORES): sólo
 * se pone cuando el error dice algo de cómo piensa, no en un «casi» por uno.
 */

const NUM = '(\\d+)'
const limpiar = (s) =>
  String(s ?? '')
    .replace(/<[^>]*>/g, ' ')
    .replace(/[−–]/g, '-')
    .replace(/[x×]/g, '*')
    .replace(/÷/g, '/')
    .replace(/\s+/g, ' ')
    .trim()

/** Resta columna por columna «el menor del mayor»: 52 − 17 → 45. */
export function restaAlReves(a, b) {
  const da = String(a).split('').reverse()
  const db = String(b).split('').reverse()
  let r = ''
  for (let i = 0; i < da.length; i++) r = String(Math.abs(Number(da[i]) - Number(db[i] ?? 0))) + r
  return Number(r)
}

/** ¿Hubo llevada en a + b? (alguna columna pasa de 9) */
const conLlevada = (a, b) => {
  let x = a
  let y = b
  while (x || y) {
    if ((x % 10) + (y % 10) > 9) return true
    x = Math.floor(x / 10)
    y = Math.floor(y / 10)
  }
  return false
}

/** Se equivocó por poco: se dice hacia dónde, sin dar la respuesta. */
function porUno(x, c) {
  if (x === c + 1)
    return { tipo: null, texto: '¡Casi! Te pasaste por uno. Vuelve a contar con calma.' }
  if (x === c - 1) return { tipo: null, texto: '¡Casi! Te faltó uno. Vuelve a contar con calma.' }
  return null
}

function binaria(a, op, b, x) {
  if (op === '+') {
    const c = a + b
    if (x === Math.abs(a - b))
      return { tipo: 'restaEnSuma', texto: `Restaste. El signo + es juntar: a ${a} agrégale ${b}.` }
    if (x === a * b)
      return {
        tipo: 'restaEnSuma',
        texto: `Multiplicaste. El signo + es juntar: a ${a} agrégale ${b}.`,
      }
    if (conLlevada(a, b) && (x === c - 10 || x === c - 100))
      return {
        tipo: 'llevada',
        texto:
          'Se te olvidó la que llevas: cuando una columna pasa de 9, esa decena se suma en la columna de al lado.',
      }
    return porUno(x, c)
  }
  if (op === '-') {
    const c = a - b
    if (x === a + b)
      return { tipo: 'sumaEnResta', texto: `Sumaste. El signo − es quitar: a ${a} quítale ${b}.` }
    if (x !== c && x === restaAlReves(a, b))
      return {
        tipo: 'prestamo',
        texto:
          'En una columna restaste al revés (el de abajo menos el de arriba). Si arriba hay menos, pide prestada una decena a la columna de al lado.',
      }
    if (x === c + 10 || x === c + 100)
      return {
        tipo: 'prestamo',
        texto: 'Pediste prestado pero no lo descontaste: la columna que prestó tiene uno menos.',
      }
    return porUno(x, c)
  }
  if (op === '*') {
    const c = a * b
    if (x === a + b)
      return {
        tipo: 'suma',
        texto: `Sumaste. ${a} × ${b} es ${b} veces ${a}: ${Array(Math.min(b, 6)).fill(a).join(' + ')}${b > 6 ? ' + …' : ''}.`,
      }
    if (x === c + a || x === c - a || x === c + b || x === c - b)
      return {
        tipo: 'vecina',
        texto: `Te pasaste o te faltó un ${Math.max(a, b)}. Cuenta de ${Math.max(a, b)} en ${Math.max(a, b)}, ${Math.min(a, b)} veces.`,
      }
    return null
  }
  if (op === '/') {
    // Lo demás de la división ya lo explica porqueDiv («si a cada uno le tocaran…»).
    if (b && a % b === 0) {
      if (x === a - b)
        return {
          tipo: 'resta',
          texto: `Restaste. Dividir es repartir: ${a} en ${b} grupos iguales, ¿cuántos en cada uno?`,
        }
      if (x === a * b)
        return {
          tipo: 'reparto',
          texto: `Multiplicaste. Dividir es repartir: ${a} en ${b} grupos iguales.`,
        }
    }
    return null
  }
  return null
}

/** Evalúa sólo números, + − * / y paréntesis (lo que sale de `limpiar`). */
function evaluar(expr, { izquierdaADerecha = false } = {}) {
  const tokens = expr.match(/\d+|[()+\-*/]/g)
  if (!tokens || tokens.join('') !== expr.replace(/\s/g, '')) return null
  let i = 0
  const factor = () => {
    const t = tokens[i++]
    if (t === '(') {
      const v = suma()
      i++
      return v
    }
    return Number(t)
  }
  const producto = () => {
    let v = factor()
    while (tokens[i] === '*' || tokens[i] === '/') {
      const op = tokens[i++]
      const w = factor()
      v = op === '*' ? v * w : v / w
    }
    return v
  }
  const suma = () => {
    let v = producto()
    while (tokens[i] === '+' || tokens[i] === '-') {
      const op = tokens[i++]
      const w = producto()
      v = op === '+' ? v + w : v - w
    }
    return v
  }
  const todoSeguido = () => {
    let v = factor()
    while (i < tokens.length && tokens[i] !== ')') {
      const op = tokens[i++]
      const w = factor()
      v = op === '+' ? v + w : op === '-' ? v - w : op === '*' ? v * w : v / w
    }
    return v
  }
  try {
    const v = izquierdaADerecha ? todoSeguido() : suma()
    return Number.isFinite(v) ? v : null
  } catch {
    return null
  }
}

/** La pista para la serie: cuánto salta y qué hizo él. */
function deSerie(serie, x, c) {
  const nums = serie.map((s) => (s === '?' ? null : Number(s)))
  const k = nums.indexOf(null)
  const conocidos = nums.filter((n) => Number.isFinite(n))
  if (k < 0 || conocidos.length < 2) return null
  const i0 = nums.findIndex((n) => Number.isFinite(n))
  const i1 = nums.findIndex((n, i) => i > i0 && Number.isFinite(n))
  const salto = (nums[i1] - nums[i0]) / (i1 - i0)
  if (!Number.isInteger(salto) || salto === 0) return null
  const s = Math.abs(salto)
  const sube = salto > 0
  if (s > 1 && (x === c + 1 || x === c - 1))
    return { tipo: null, texto: `Contaste de uno en uno, pero aquí va de ${s} en ${s}.` }
  if (x === c + salto || x === c - salto)
    return {
      tipo: 'saltoSerie',
      texto: `Te ${x === c + salto ? 'pasaste' : 'faltó'} un salto. Cada vez ${sube ? 'sube' : 'baja'} ${s}: cuéntalo desde el número de al lado.`,
    }
  if ((sube && x < c - s) || (!sube && x > c + s))
    return {
      tipo: 'saltoSerie',
      texto: `Fíjate: los números ${sube ? 'suben' : 'bajan'} de ${s} en ${s}.`,
    }
  return null
}

/**
 * La pista para lo que eligió. Devuelve { tipo, texto } o null si no se
 * reconoce el error (entonces se usa la pista del ejercicio).
 */
export function pistaDelError(e, elegida) {
  // Un ejercicio puede traer su explicación por respuesta (porcentajes.js).
  const propia = e?.errores?.[String(elegida)]
  if (propia) return propia
  const x = Number(elegida)
  const c = Number(e?.correcta)
  if (!e || !Number.isFinite(x) || !Number.isFinite(c) || x === c) return null
  if (Array.isArray(e.serie)) return deSerie(e.serie, x, c)

  const p = limpiar(e.pregunta)
  // a + ? = t   y   a × ? = t
  let m = p.match(new RegExp(`^${NUM} ([+*]) \\? = ${NUM}$`))
  if (m) {
    const a = Number(m[1])
    const t = Number(m[3])
    if (m[2] === '+') {
      if (x === a + t)
        return {
          tipo: 'faltante',
          texto: `Sumaste los dos. Busca cuánto le falta a ${a} para llegar a ${t}: cuenta desde ${a} hasta ${t}.`,
        }
      return porUno(x, c)
    }
    if (x === t - a)
      return {
        tipo: 'faltante',
        texto: `Restaste. Busca cuántas veces ${a} hacen ${t}: di la tabla del ${a} hasta llegar a ${t}.`,
      }
    return x * a !== t
      ? { tipo: null, texto: `Compruébalo: ${a} × ${x} da ${a * x}, no ${t}.` }
      : null
  }
  // a op b = ?
  m = p.match(new RegExp(`^${NUM} ([+\\-*/]) ${NUM}(?: = \\?|: ¿cuál es el resultado\\?)$`))
  if (m) return binaria(Number(m[1]), m[2], Number(m[3]), x)
  // Operaciones combinadas: el error típico es hacerlas en el orden en que se leen.
  m = p.match(/^([\d+\-*/() ]+) = \?$/)
  if (m && /[-+].*[*/]|[*/].*[-+]|\(/.test(m[1])) {
    const conParentesis = /\(/.test(m[1])
    const mal = conParentesis
      ? evaluar(m[1].replace(/[()]/g, ''))
      : evaluar(m[1], { izquierdaADerecha: true })
    if (mal !== null && mal !== c && x === mal)
      return conParentesis
        ? { tipo: 'jerarquia', texto: 'Primero se resuelve lo que está entre paréntesis.' }
        : {
            tipo: 'jerarquia',
            texto:
              'Lo hiciste en el orden en que se lee. Primero se multiplica o divide, después se suma o resta.',
          }
    return null
  }
  return deProblema(p, x, c)
}

/**
 * Problemas con palabras («Mamá compró 5 panes y después 3 más»): si la
 * pregunta trae justo dos números, se ve qué cuenta hizo con ellos.
 */
function deProblema(p, x, c) {
  const nums = (p.match(/\d+/g) ?? []).map(Number)
  if (nums.length !== 2) return null
  const [a, b] = nums
  const mayor = Math.max(a, b)
  const menor = Math.min(a, b)
  if (c === a + b) {
    if (x === mayor - menor)
      return {
        tipo: 'restaEnSuma',
        texto: 'Restaste, pero aquí se juntan: suma las dos cantidades.',
      }
    if (x === a || x === b)
      return {
        tipo: null,
        texto: 'Contaste sólo una parte. Junta las dos cantidades y cuenta todo.',
      }
    return porUno(x, c)
  }
  if (c === mayor - menor) {
    if (x === a + b)
      return {
        tipo: 'sumaEnResta',
        texto: `Sumaste, pero aquí se quitan: a ${mayor} quítale ${menor}.`,
      }
    if (x === menor)
      return {
        tipo: null,
        texto: `Ése es el número que se quita. La pregunta es cuánto queda: a ${mayor} quítale ${menor}.`,
      }
    return porUno(x, c)
  }
  if (c === a * b && x === a + b)
    return { tipo: 'suma', texto: `Sumaste, pero aquí se repite: son ${menor} veces ${mayor}.` }
  if (menor && mayor % menor === 0 && c === mayor / menor) {
    if (x === mayor - menor)
      return {
        tipo: 'resta',
        texto: `Restaste, pero aquí se reparte en partes iguales: ${mayor} entre ${menor}.`,
      }
    if (x === mayor * menor)
      return {
        tipo: 'reparto',
        texto: `Multiplicaste, pero aquí se reparte: ${mayor} entre ${menor}.`,
      }
  }
  return null
}
