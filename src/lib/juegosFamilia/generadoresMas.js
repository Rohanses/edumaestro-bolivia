// Juegos de Matemática de 1.° y 2.° y de Lenguaje (comprensión oral, comprensión
// lectora y ortografía) de 1.°, 2.°, 4.°, 5.° y 6.° de Primaria (Anexo 1 de la
// Estrategia Nacional 2026). Matemática se arma con reglas fijas; las lecturas
// y relatos están escritos a mano, con lugares y costumbres de Bolivia.
// Expresión oral, producción de textos y fluidez siguen «en casa» (Art. 52).
import { emojis, mezclar, opciones, pick, rnd } from './generadores.js'
import {
  DEPORTES,
  PAREJAS_PESO,
  SIMBOLOS,
  TRANSPORTE,
  cuentoResta,
  cuentoSuma,
  temaPicto,
  variado,
} from './cosas1.js'

const COLORES = ['var(--fam)', 'var(--sun)', '#5b9bd5', '#e0892b', '#a77bd1']

// ── dibujos ───────────────────────────────────────────────────────────────────
const FORMAS = {
  Círculo: '<circle cx="80" cy="70" r="55"/>',
  Cuadrado: '<rect x="25" y="15" width="110" height="110" rx="4"/>',
  Triángulo: '<polygon points="80,12 145,125 15,125"/>',
  Rectángulo: '<rect x="8" y="35" width="144" height="76" rx="4"/>',
}
const forma = (k, color) =>
  `<svg class="figura" viewBox="0 0 160 140" role="img" aria-label="Figura"><g fill="${color}" stroke="var(--fam-deep)" stroke-width="4" stroke-linejoin="round">${FORMAS[k]}</g></svg>`

/** Dos cintas para comparar el largo. */
function cintas(a, b, ca, cb) {
  const u = 26
  return `<svg class="recta" viewBox="0 0 320 110" role="img" aria-label="Dos cintas"><rect x="10" y="14" width="${a * u}" height="28" rx="8" fill="${ca}"/><rect x="10" y="66" width="${b * u}" height="28" rx="8" fill="${cb}"/></svg>`
}

/** Balanza inclinada hacia el lado que pesa más. */
function balanza(izq, der, pesaIzq) {
  const t = pesaIzq ? -10 : 10
  return `<svg class="recta" viewBox="0 0 300 170" role="img" aria-label="Balanza"><polygon points="140,160 160,160 150,70" fill="var(--fam-deep)"/><g transform="rotate(${t} 150 70)"><line x1="40" y1="70" x2="260" y2="70" stroke="var(--fam-deep)" stroke-width="6" stroke-linecap="round"/><path d="M15,95 Q65,125 115,95 Z" fill="var(--sun)"/><path d="M185,95 Q235,125 285,95 Z" fill="var(--sun)"/><line x1="40" y1="70" x2="25" y2="95" stroke="var(--muted)"/><line x1="40" y1="70" x2="105" y2="95" stroke="var(--muted)"/><line x1="260" y1="70" x2="195" y2="95" stroke="var(--muted)"/><line x1="260" y1="70" x2="275" y2="95" stroke="var(--muted)"/><text x="65" y="92" text-anchor="middle" font-size="34">${izq}</text><text x="235" y="92" text-anchor="middle" font-size="34">${der}</text></g></svg>`
}

/** Pictograma: cada dibujo vale `vale`. */
function pictograma(filas, vale, titulo) {
  const f = filas
    .map(([n, e, k]) => `<tr><th>${n}</th><td class="picto">${emojis(e, k)}</td></tr>`)
    .join('')
  return `<table class="tabla-datos picto-t"><caption>${titulo}${vale > 1 ? ` · cada dibujo vale ${vale}` : ''}</caption><tbody>${f}</tbody></table>`
}

/** Regla en centímetros con milímetros, y un objeto encima. */
function reglaMm(mm) {
  const w = 340,
    x0 = 14,
    max = 12,
    xs = (v) => x0 + (v / max) * (w - 2 * x0)
  let s = `<rect x="4" y="54" width="${w - 8}" height="44" rx="6" fill="#f3d27a" stroke="#a4801f"/>`
  for (let v = 0; v <= max * 10; v++) {
    const x = xs(v / 10).toFixed(1)
    const largo = v % 10 === 0 ? 74 : v % 5 === 0 ? 68 : 62
    s += `<line x1="${x}" y1="54" x2="${x}" y2="${largo}" stroke="#5b4510" stroke-width="${v % 10 ? 0.8 : 1.6}"/>`
    if (v % 10 === 0)
      s += `<text x="${x}" y="91" text-anchor="middle" font-size="12" fill="#3f2f08" font-weight="700">${v / 10}</text>`
  }
  s += `<rect x="${xs(0)}" y="22" width="${(xs(mm / 10) - xs(0)).toFixed(1)}" height="20" rx="4" fill="var(--fam)"/>`
  return `<svg class="recta" viewBox="0 0 ${w} 104" role="img" aria-label="Regla con milímetros">${s}</svg>`
}

// ── Matemática 1.° y 2.° ──────────────────────────────────────────────────────

export const GEN_MAS = {
  // 1.° Adiciones y sustracciones
  'mat-1-n-f1': {
    N() {
      // La mitad de las veces, un cuentito (corral, árbol, lago, canasta…) con
      // otra cosa cada vez: antes era siempre la cuenta sola con 8 dibujos.
      const a = rnd(1, 5),
        b = rnd(1, 4)
      if (Math.random() < 0.5) {
        const { pregunta, x } = cuentoSuma(a, b)
        return {
          pregunta,
          visual: `<div class="visual">${emojis(x.e, a)}<span>➕</span>${emojis(x.e, b)}</div>`,
          correcta: a + b,
          ops: opciones(a + b, [a + b + 1, a + b - 1, a, a + b + 2]),
          pista: 'Junta todos los dibujos y cuéntalos desde el primero.',
          hablar: pregunta,
        }
      }
      const e = variado(1)[0].e
      return {
        pregunta: `${a} + ${b} = ?`,
        visual: `<div class="visual">${emojis(e, a)}<span>➕</span>${emojis(e, b)}</div>`,
        correcta: a + b,
        ops: opciones(a + b, [a + b + 1, a + b - 1, a, a + b + 2]),
        pista: 'Junta todos los dibujos y cuéntalos desde el primero.',
        hablar: `${a} más ${b}`,
      }
    },
    P() {
      const a = rnd(5, 10),
        b = rnd(1, a - 1)
      if (Math.random() < 0.5) {
        const { pregunta, x } = cuentoResta(a, b)
        return {
          pregunta,
          visual: `<div class="visual">${emojis(x.e, a - b)}${Array.from({ length: b }, () => `<span style="opacity:.25">${x.e}</span>`).join('')}</div>`,
          correcta: a - b,
          ops: opciones(a - b, [a + b, a - b + 1, a - b - 1, b]),
          pista: 'Los clarito ya se fueron. Cuenta solo los que quedan.',
          hablar: pregunta,
        }
      }
      const e = variado(1)[0].e
      return {
        pregunta: `${a} − ${b} = ?`,
        visual: `<div class="visual">${emojis(e, a - b)}${Array.from({ length: b }, () => `<span style="opacity:.25">${e}</span>`).join('')}</div>`,
        correcta: a - b,
        ops: opciones(a - b, [a + b, a - b + 1, a - b - 1, b]),
        pista: 'Los clarito ya se fueron. Cuenta solo los que quedan.',
        hablar: `${a} menos ${b}`,
      }
    },
    L() {
      if (Math.random() < 0.5) {
        const a = rnd(8, 15),
          b = rnd(2, 20 - a)
        return {
          pregunta: `${a} + ${b} = ?`,
          correcta: a + b,
          ops: opciones(a + b, [a + b + 1, a + b - 1, a + b + 10, a - b]),
          pista: `Empieza en ${a} y cuenta ${b} más con los dedos.`,
          hablar: `${a} más ${b}`,
        }
      }
      const a = rnd(11, 20),
        b = rnd(2, 9)
      return {
        pregunta: `${a} − ${b} = ?`,
        correcta: a - b,
        ops: opciones(a - b, [a + b, a - b + 1, a - b - 1, a - b + 10]),
        pista: `Empieza en ${a} y cuenta ${b} hacia atrás.`,
        hablar: `${a} menos ${b}`,
      }
    },
  },

  // 1.° Figuras geométricas del entorno
  'mat-1-g-f0': {
    N() {
      const k = pick(Object.keys(FORMAS))
      return {
        pregunta: '¿Cómo se llama esta figura?',
        visual: forma(k, pick(COLORES)),
        correcta: k,
        ops: opciones(k, mezclar(Object.keys(FORMAS))),
        // «Rectángulo» no entraba en el botón grande del celular.
        largas: true,
        pista:
          'El círculo es redondo; el triángulo tiene 3 lados; el cuadrado 4 lados iguales; el rectángulo 2 largos y 2 cortos.',
        hablar: '¿Cómo se llama esta figura?',
      }
    },
    P() {
      const c = pick([
        ['🍕', 'Triángulo', 'Una tajada de pizza'],
        ['🪟', 'Cuadrado', 'Una ventana'],
        ['🕐', 'Círculo', 'Un reloj'],
        ['📱', 'Rectángulo', 'Un celular'],
        ['🍪', 'Círculo', 'Una galleta'],
        ['🚪', 'Rectángulo', 'Una puerta'],
        ['⛺', 'Triángulo', 'Una carpa'],
        ['🎲', 'Cuadrado', 'La cara de un dado'],
      ])
      return {
        pregunta: `${c[2]}, ¿a qué figura se parece?`,
        visual: `<div class="visual grande">${c[0]}</div>`,
        correcta: c[1],
        ops: opciones(c[1], mezclar(Object.keys(FORMAS))),
        // «Rectángulo» no entraba en el botón grande del celular.
        largas: true,
        pista: 'Mira el borde del objeto: ¿es redondo o tiene esquinas? ¿cuántas?',
        hablar: `${c[2]}, ¿a qué figura se parece?`,
      }
    },
    L() {
      const k = pick(['Triángulo', 'Cuadrado', 'Rectángulo'])
      const n = { Triángulo: 3, Cuadrado: 4, Rectángulo: 4 }[k]
      const que = pick(['lados', 'esquinas'])
      return {
        pregunta: `¿Cuántos ${que} tiene el ${k.toLowerCase()}?`,
        visual: forma(k, pick(COLORES)),
        correcta: n,
        ops: opciones(n, [n + 1, n - 1, n + 2]),
        pista: `Pasa el dedo por cada ${que === 'lados' ? 'lado' : 'esquina'} y cuenta.`,
        hablar: `¿Cuántos ${que} tiene el ${k}?`,
      }
    },
  },

  // 1.° Comparar longitud y masa
  'mat-1-g-f1': {
    N() {
      const a = rnd(2, 11),
        b = rnd(2, 11)
      if (a === b) return this.N()
      const larga = Math.random() < 0.5
      const ok = larga === a > b ? 'La de arriba' : 'La de abajo'
      return {
        pregunta: `¿Cuál cinta es más ${larga ? 'larga' : 'corta'}?`,
        visual: cintas(a, b, 'var(--fam)', '#e0892b'),
        correcta: ok,
        ops: ['La de arriba', 'La de abajo'],
        pista: 'Las dos empiezan en el mismo lugar. Mira dónde termina cada una.',
        hablar: `¿Cuál cinta es más ${larga ? 'larga' : 'corta'}?`,
      }
    },
    P() {
      const par = pick(PAREJAS_PESO)
      const izq = Math.random() < 0.5
      const [L, R, nL, nR] = izq ? par : [par[1], par[0], par[3], par[2]]
      const pesaIzq = izq
      return {
        pregunta: '¿Qué pesa más?',
        visual: balanza(L, R, pesaIzq),
        correcta: pesaIzq ? nL[0].toUpperCase() + nL.slice(1) : nR[0].toUpperCase() + nR.slice(1),
        ops: mezclar([nL, nR].map((x) => x[0].toUpperCase() + x.slice(1))),
        pista: 'En la balanza, el lado que baja es el que pesa más.',
        hablar: '¿Qué pesa más?',
      }
    },
    L() {
      const n = mezclar(['🟥', '🟧', '🟩']).slice(0, 3)
      const largos = mezclar([3, 6, 9])
      const svg = `<svg class="recta" viewBox="0 0 320 150" role="img" aria-label="Tres cintas">${largos.map((l, i) => `<rect x="10" y="${12 + i * 46}" width="${l * 32}" height="30" rx="8" fill="${COLORES[i]}"/><text x="${20 + l * 32}" y="${34 + i * 46}" font-size="18">${n[i]}</text>`).join('')}</svg>`
      const orden = largos.map((l, i) => [l, n[i]]).sort((a, b) => a[0] - b[0])
      const pide = pick(['la más corta', 'la más larga', 'la del medio'])
      const ok = {
        'la más corta': orden[0][1],
        'la más larga': orden[2][1],
        'la del medio': orden[1][1],
      }[pide]
      return {
        pregunta: `¿Cuál es ${pide}?`,
        visual: svg,
        correcta: ok,
        ops: mezclar(n),
        pista: 'Ordénalas de la más corta a la más larga mirando dónde terminan.',
        hablar: `¿Cuál es ${pide}?`,
      }
    },
  },

  // 1.° Seriación y secuencias simples
  'mat-1-e-f0': {
    N() {
      const [a, b] = mezclar(SIMBOLOS).slice(0, 2)
      const s = [a, b, a, b, a, b]
      const h = rnd(3, 5)
      return {
        tipo: 'serie',
        serie: s.map((v, i) => (i === h ? '?' : v)),
        pregunta: '¿Qué va en el hueco?',
        correcta: s[h],
        ops: mezclar([a, b]),
        pista: 'Dilo en voz alta, uno por uno, desde el principio… ¿qué toca?',
        hablar: '¿Qué va en el hueco?',
      }
    },
    P() {
      const [a, b, c] = mezclar(SIMBOLOS).slice(0, 3)
      const s = pick([
        [a, b, c, a, b, c],
        [a, a, b, a, a, b],
        [a, b, b, a, b, b],
      ])
      const h = rnd(3, 5)
      return {
        tipo: 'serie',
        serie: s.map((v, i) => (i === h ? '?' : v)),
        pregunta: '¿Qué va en el hueco?',
        correcta: s[h],
        ops: mezclar([a, b, c]),
        pista: 'Busca el grupo que se repite y síguelo con el dedo.',
        hablar: '¿Qué va en el hueco?',
      }
    },
    L() {
      const k = pick([1, 2, 5, 10]),
        a = rnd(0, 6) * k,
        s = Array.from({ length: 6 }, (_, i) => a + i * k),
        h = rnd(2, 5)
      return {
        tipo: 'serie',
        serie: s.map((v, i) => (i === h ? '?' : v)),
        pregunta: '¿Qué número falta?',
        correcta: s[h],
        ops: opciones(s[h], [s[h] + 1, s[h] - 1, s[h] + k, s[h] + 2]),
        pista: `Cuenta de ${k} en ${k}.`,
        hablar: '¿Qué número falta?',
      }
    },
  },

  // 1.° Pictogramas
  'mat-1-e-f1': {
    N() {
      // Diez temas de encuesta (cosas1.js) en vez de siempre perros, gatos y pollitos.
      const { titulo, filas: f } = temaPicto(3, 6)
      const c = pick(f)
      return {
        pregunta: `¿Cuántos dibujos tiene la fila de ${c[0].toLowerCase()}?`,
        visual: pictograma(f, 1, titulo),
        correcta: c[2],
        ops: opciones(c[2], [c[2] + 1, c[2] - 1, c[2] + 2]),
        pista: 'Busca la fila y cuenta los dibujos tocándolos.',
        hablar: `¿Cuántos dibujos tiene la fila de ${c[0]}?`,
      }
    },
    P() {
      const { titulo, filas: f } = temaPicto(3, 7)
      const mas = Math.random() < 0.5
      const ok = f.slice().sort((a, b) => (mas ? b[2] - a[2] : a[2] - b[2]))[0][0]
      return {
        pregunta: `¿Qué fila tiene ${mas ? 'más' : 'menos'} dibujos?`,
        visual: pictograma(f, 1, titulo),
        correcta: ok,
        ops: mezclar(f.map((x) => x[0])),
        pista: `La fila ${mas ? 'más larga' : 'más corta'} es la respuesta.`,
        hablar: `¿Qué fila tiene ${mas ? 'más' : 'menos'} dibujos?`,
      }
    },
    L() {
      const { titulo, filas: f } = temaPicto(3, 6)
      const t = f.reduce((s, x) => s + x[2], 0)
      return {
        pregunta: '¿Cuántos dibujos hay en total, contando las tres filas?',
        visual: pictograma(f, 1, titulo),
        correcta: t,
        ops: opciones(t, [t + 1, t - 1, t + 2, f[0][2]]),
        pista: 'Cuenta cada fila y suma las tres.',
        hablar: '¿Cuántos dibujos hay en total?',
      }
    },
  },

  // 2.° Comprensión de la multiplicación y la división
  'mat-2-n-f1': {
    N() {
      const g = rnd(2, 5),
        c = rnd(2, 5),
        e = variado(1)[0].e
      const grupos = Array.from(
        { length: g },
        () => `<span class="grupo">${emojis(e, c)}</span>`,
      ).join('')
      return {
        pregunta: `${g} grupos de ${c}. ¿Cuántos hay en total?`,
        visual: `<div class="grupos">${grupos}</div>`,
        correcta: g * c,
        ops: opciones(g * c, [g + c, g * c + 1, g * c - 1, g * c + c]),
        pista: `Cuenta de ${c} en ${c}: una vez por cada grupo.`,
        hablar: `${g} grupos de ${c}. ¿Cuántos hay en total?`,
      }
    },
    P() {
      const g = rnd(2, 5),
        c = rnd(2, 5)
      return {
        pregunta: `${g} × ${c} = ?`,
        contexto: `Es lo mismo que ${Array(g).fill(c).join(' + ')}.`,
        correcta: g * c,
        ops: opciones(g * c, [g + c, g * c + 1, g * c - 1, g * c + c]),
        pista: 'Multiplicar es sumar el mismo número varias veces.',
        hablar: `${g} por ${c}`,
      }
    },
    L() {
      const g = rnd(2, 5),
        c = rnd(2, 5),
        t = g * c,
        e = pick(['🍬', '🍪', '🥟', '🍓', '🍊', '🍌', '🥚', '🍞', '🍭', '🍇', '🥭', '🍑'])
      return {
        pregunta: `Reparte ${t} ${e} entre ${g} niños, lo mismo a cada uno. ¿Cuántos le tocan a cada uno?`,
        visual: `<div class="visual">${emojis(e, t)}</div>`,
        correcta: c,
        ops: opciones(c, [c + 1, c - 1, g, t - g]),
        pista: `Da uno a cada niño, vuelta por vuelta, hasta que no quede ninguno.`,
        hablar: `Reparte ${t} entre ${g} niños. ¿Cuántos le tocan a cada uno?`,
      }
    },
  },

  // 2.° Figuras y cuerpos: elementos
  'mat-2-g-f0': {
    N() {
      const k = pick(['Triángulo', 'Cuadrado', 'Rectángulo'])
      const n = { Triángulo: 3, Cuadrado: 4, Rectángulo: 4 }[k]
      const que = pick(['lados', 'vértices'])
      return {
        pregunta: `¿Cuántos ${que} tiene esta figura?`,
        visual: forma(k, pick(COLORES)),
        correcta: n,
        ops: opciones(n, [n + 1, n - 1, n + 2]),
        pista:
          que === 'lados'
            ? 'Los lados son las líneas del borde.'
            : 'Los vértices son las esquinas.',
        hablar: `¿Cuántos ${que} tiene esta figura?`,
      }
    },
    P() {
      const c = pick([
        ['¿Qué figura tiene 3 lados?', 'Triángulo'],
        ['¿Qué figura no tiene esquinas?', 'Círculo'],
        ['¿Qué figura tiene 4 lados iguales?', 'Cuadrado'],
        ['¿Qué figura tiene 2 lados largos y 2 cortos?', 'Rectángulo'],
        ['¿Qué figura es redonda?', 'Círculo'],
        ['¿Qué figura tiene 3 vértices?', 'Triángulo'],
      ])
      return {
        pregunta: c[0],
        correcta: c[1],
        ops: mezclar(Object.keys(FORMAS)),
        pista: 'Imagina cada figura y cuenta sus lados y esquinas.',
        hablar: c[0],
      }
    },
    L() {
      const c = pick([
        ['🎲', '¿Cuántas caras tiene un dado (cubo)?', 6, [4, 8, 5]],
        ['📦', '¿Cuántas caras tiene una caja?', 6, [4, 5, 8]],
        ['🥫', '¿Una lata rueda o no rueda?', 'Rueda', ['No rueda']],
        ['🎲', '¿Un dado rueda o no rueda?', 'No rueda', ['Rueda']],
        ['⚽', '¿Cuántas esquinas tiene una pelota?', 0, [1, 2, 4]],
        ['🎲', '¿Qué forma tiene cada cara de un dado?', 'Cuadrado', ['Círculo', 'Triángulo']],
      ])
      return {
        pregunta: c[1],
        visual: `<div class="visual grande">${c[0]}</div>`,
        correcta: c[2],
        ops: opciones(c[2], c[3]),
        pista: 'Si puedes, busca ese objeto en la casa y míralo bien.',
        hablar: c[1],
      }
    },
  },

  // 2.° Metro, centímetro y milímetro
  'mat-2-g-f1': {
    N() {
      const cm = rnd(2, 11)
      return {
        pregunta: '¿Cuántos centímetros mide la barra verde?',
        visual: reglaMm(cm * 10),
        correcta: `${cm} cm`,
        ops: opciones(`${cm} cm`, [`${cm + 1} cm`, `${cm - 1} cm`, `${cm * 10} cm`]),
        pista: 'La barra empieza en el 0. Mira el número donde termina.',
        hablar: '¿Cuántos centímetros mide la barra verde?',
      }
    },
    P() {
      const mm = rnd(15, 110)
      if (mm % 10 === 0) return this.P()
      return {
        pregunta: '¿Cuánto mide la barra verde?',
        visual: reglaMm(mm),
        correcta: `${Math.floor(mm / 10)} cm y ${mm % 10} mm`,
        ops: opciones(`${Math.floor(mm / 10)} cm y ${mm % 10} mm`, [
          `${Math.floor(mm / 10) + 1} cm y ${mm % 10} mm`,
          `${Math.floor(mm / 10)} cm y ${10 - (mm % 10)} mm`,
          `${mm % 10} cm y ${Math.floor(mm / 10)} mm`,
        ]),
        pista:
          'Los números grandes son centímetros. Las rayitas chiquitas después del último número son milímetros.',
        hablar: '¿Cuánto mide la barra verde?',
      }
    },
    L() {
      const c = pick([
        ['¿Con qué medirías el largo de la cancha?', 'Metros', ['Milímetros', 'Centímetros']],
        ['¿Con qué medirías un lápiz?', 'Centímetros', ['Metros', 'Kilómetros']],
        ['¿Con qué medirías una hormiga?', 'Milímetros', ['Metros', 'Kilómetros']],
        ['¿Cuántos centímetros tiene 1 metro?', '100', ['10', '1000']],
        ['¿Cuántos milímetros tiene 1 centímetro?', '10', ['100', '1']],
        ['¿Con qué medirías el alto de tu casa?', 'Metros', ['Milímetros', 'Centímetros']],
        [
          '¿Qué es más largo: 1 metro o 50 centímetros?',
          '1 metro',
          ['50 centímetros', 'Son iguales'],
        ],
      ])
      return {
        pregunta: c[0],
        correcta: c[1],
        ops: opciones(c[1], c[2]),
        pista:
          'Milímetros para cosas muy chiquitas, centímetros para cosas de la mano, metros para cosas grandes.',
        hablar: c[0],
      }
    },
  },

  // 2.° Tablas, pictogramas y gráficos sencillos
  'mat-2-e-f1': {
    N() {
      const f = mezclar(DEPORTES)
        .slice(0, 3)
        .map(([e, n]) => [n, e, rnd(1, 6)])
      while (new Set(f.map((x) => x[2])).size < 3) f.forEach((x) => (x[2] = rnd(1, 6)))
      const c = pick(f)
      return {
        pregunta: `¿Cuántos niños eligieron ${c[0].toLowerCase()}?`,
        visual: pictograma(f, 2, 'Deporte preferido'),
        correcta: c[2] * 2,
        ops: opciones(c[2] * 2, [c[2], c[2] * 2 + 1, c[2] * 2 + 2]),
        pista: 'Cada dibujo vale 2: cuenta de 2 en 2.',
        hablar: `¿Cuántos niños eligieron ${c[0]}?`,
      }
    },
    P() {
      const d = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes']
      const v = d.map(() => rnd(2, 15))
      while (new Set(v).size < 5) v.forEach((_, i) => (v[i] = rnd(2, 15)))
      const tabla = `<table class="tabla-datos"><caption>Tucumanas vendidas</caption><tbody>${d.map((x, i) => `<tr><th>${x}</th><td>${v[i]}</td></tr>`).join('')}</tbody></table>`
      const i = rnd(0, 4)
      return {
        pregunta: `¿Cuántas tucumanas se vendieron el ${d[i].toLowerCase()}?`,
        visual: tabla,
        correcta: v[i],
        ops: opciones(v[i], [v[(i + 1) % 5], v[i] + 1, v[i] - 1]),
        pista: 'Busca el día en la columna de la izquierda y mira su número.',
        hablar: `¿Cuántas tucumanas se vendieron el ${d[i]}?`,
      }
    },
    L() {
      const f = mezclar(TRANSPORTE)
        .slice(0, 3)
        .map(([e, n]) => [n, e, rnd(1, 6)])
      while (new Set(f.map((x) => x[2])).size < 3) f.forEach((x) => (x[2] = rnd(1, 6)))
      const o = f.slice().sort((a, b) => b[2] - a[2])
      const dif = (o[0][2] - o[2][2]) * 2
      return {
        pregunta: `¿Cuántos más vienen en «${o[0][0].toLowerCase()}» que en «${o[2][0].toLowerCase()}»?`,
        visual: pictograma(f, 2, '¿Cómo vienen a la escuela?'),
        correcta: dif,
        ops: opciones(dif, [o[0][2] - o[2][2], dif + 2, o[0][2] * 2]),
        pista: 'Cada dibujo vale 2. Cuenta las dos filas y resta.',
        hablar: '¿Cuántos más vienen de una forma que de la otra?',
      }
    },
  },
}

// ── Lenguaje: ortografía y gramática ──────────────────────────────────────────
/** Arma un ejercicio de «elige la bien escrita» o «elige la palabra». */
const elegir = (pregunta, pista, banco) => () => {
  const c = pick(banco)
  return {
    pregunta,
    contexto: c[0],
    correcta: c[1],
    ops: mezclar([c[1], ...c[2]]),
    largas: c[1].length > 12,
    pista: c[3] ?? pista,
    hablar: pregunta,
  }
}

Object.assign(GEN_MAS, {
  // 1.° Mayúsculas, minúsculas y punto
  'cyl-1-go-f0': {
    N: elegir(
      '¿Con qué letra empieza el nombre?',
      'Los nombres de personas y lugares empiezan con mayúscula.',
      [
        ['___ana', 'A', ['a']],
        ['___ucía', 'L', ['l']],
        ['___ruro (ciudad)', 'O', ['o']],
        ['___omás', 'T', ['t']],
        ['___otosí (ciudad)', 'P', ['p']],
        ['___osa', 'R', ['r']],
        ['___ucre (ciudad)', 'S', ['s']],
        ['___arija (ciudad)', 'T', ['t']],
      ],
    ),
    P: elegir('¿Cuál está bien escrita?', 'Empieza con mayúscula y termina con punto.', [
      ['', 'Mi gato duerme.', ['mi gato duerme.', 'Mi gato duerme']],
      ['', 'Hoy hace sol.', ['hoy hace sol.', 'Hoy hace sol']],
      ['', 'Tengo una pelota.', ['tengo una pelota.', 'Tengo una pelota']],
      ['', 'La sopa está rica.', ['la sopa está rica.', 'La sopa está rica']],
      ['', 'Me gusta cantar.', ['me gusta cantar.', 'Me gusta cantar']],
      ['', 'El perro ladra.', ['el perro ladra.', 'El perro ladra']],
      ['', 'Mamá hace pan.', ['mamá hace pan.', 'Mamá hace pan']],
    ]),
    L: elegir(
      '¿Cuál está bien escrita?',
      'Mayúscula al empezar y en los nombres. Punto al final.',
      [
        ['', 'Juan vive en La Paz.', ['juan vive en la paz.', 'Juan vive en la paz.']],
        ['', 'Ana juega con Toby.', ['ana juega con toby.', 'Ana juega con toby.']],
        ['', 'Vamos a Sucre.', ['vamos a sucre.', 'Vamos a sucre.']],
        ['', 'Mi abuela se llama Eva.', ['mi abuela se llama eva.', 'Mi abuela se llama eva.']],
        ['', 'Pedro come api.', ['pedro come api.', 'Pedro come api']],
        ['', 'Rosa fue a Oruro.', ['rosa fue a oruro.', 'Rosa fue a oruro.']],
        ['', 'Luis tiene un perro.', ['luis tiene un perro.', 'Luis tiene un perro']],
      ],
    ),
  },

  // 2.° Mayúsculas, minúsculas, comas y punto
  'cyl-2-go-f0': {
    N: elegir(
      '¿Cuál está bien escrita?',
      'Mayúscula al empezar y en los nombres. Punto al final.',
      [
        [
          '',
          'El domingo fuimos a Cochabamba.',
          ['el domingo fuimos a Cochabamba.', 'El domingo fuimos a cochabamba.'],
        ],
        [
          '',
          'Mi tía Carmen vive en Tarija.',
          ['Mi tía carmen vive en Tarija.', 'mi tía Carmen vive en tarija.'],
        ],
        [
          '',
          'Mañana iremos al lago Titicaca.',
          ['mañana iremos al lago Titicaca.', 'Mañana iremos al lago titicaca.'],
        ],
        [
          '',
          'Sofía y Diego juegan en el patio.',
          ['sofía y Diego juegan en el patio.', 'Sofía y diego juegan en el patio'],
        ],
        [
          '',
          'El perro de Marta se llama Rayo.',
          ['El perro de marta se llama rayo.', 'el perro de Marta se llama Rayo.'],
        ],
        [
          '',
          'En Santa Cruz hace calor.',
          ['En santa cruz hace calor.', 'en Santa Cruz hace calor.'],
        ],
      ],
    ),
    P: elegir(
      '¿Dónde van bien las comas?',
      'Cuando nombras varias cosas, pon coma entre ellas y «y» antes de la última.',
      [
        [
          '',
          'Compré papas, arroz y fideo.',
          ['Compré papas arroz, y fideo.', 'Compré, papas arroz y fideo.'],
        ],
        [
          '',
          'Tengo lápiz, goma y regla.',
          ['Tengo lápiz goma, y regla.', 'Tengo, lápiz goma y regla.'],
        ],
        [
          '',
          'Vi llamas, vicuñas y alpacas.',
          ['Vi llamas vicuñas, y alpacas.', 'Vi, llamas vicuñas y alpacas.'],
        ],
        [
          '',
          'Me gusta el rojo, el azul y el verde.',
          ['Me gusta el rojo el azul, y el verde.', 'Me gusta, el rojo el azul y el verde.'],
        ],
        [
          '',
          'Juego con Ana, Luis y Pedro.',
          ['Juego con Ana Luis, y Pedro.', 'Juego, con Ana Luis y Pedro.'],
        ],
        [
          '',
          'Comimos sopa, arroz y ensalada.',
          ['Comimos sopa arroz, y ensalada.', 'Comimos, sopa arroz y ensalada.'],
        ],
      ],
    ),
    L: elegir(
      '¿Qué signo falta al final?',
      'Si pregunta va ¿?; si es una emoción fuerte va ¡!; si cuenta algo, punto.',
      [
        ['¿Cómo te llamas___', '?', ['.', '!']],
        ['¡Qué lindo día___', '!', ['.', '?']],
        ['Mi casa es azul___', '.', ['?', '!']],
        ['¿Dónde está mi mochila___', '?', ['.', '!']],
        ['¡Ganamos el partido___', '!', ['.', '?']],
        ['El sol sale temprano___', '.', ['?', '!']],
        ['¿Quieres jugar conmigo___', '?', ['.', '!']],
      ],
    ),
  },

  // 4.° Concordancia, acentuación y puntuación
  'cyl-4-go-f0': {
    N: elegir(
      'Elige la palabra que concuerda',
      'El que hace y lo que hace tienen que ir los dos en singular o los dos en plural.',
      [
        ['Los niños ___ en el patio.', 'juegan', ['juega', 'jugamos']],
        ['La llama ___ pasto.', 'come', ['comen', 'comemos']],
        ['Mis hermanas ___ altas.', 'son', ['es', 'soy']],
        ['El micro ___ lleno.', 'está', ['están', 'estamos']],
        ['Las flores ___ bonitas.', 'son', ['es', 'eres']],
        ['Tú y yo ___ amigos.', 'somos', ['son', 'es']],
        ['Las casas ___ blancas.', 'eran', ['era', 'éramos']],
      ],
    ),
    P: elegir(
      '¿Cuál lleva tilde?',
      'Di la palabra en voz alta y busca la sílaba que suena más fuerte.',
      [
        ['', 'canción', ['cancion', 'cánción']],
        ['', 'árbol', ['arbol', 'arból']],
        ['', 'lápiz', ['lapiz', 'lapíz']],
        ['', 'música', ['musica', 'musíca']],
        ['', 'café', ['cafe', 'cáfe']],
        ['', 'pájaro', ['pajaro', 'pajáro']],
        ['', 'avión', ['avion', 'ávion']],
        ['', 'difícil', ['dificil', 'díficil']],
      ],
    ),
    L: elegir(
      '¿Cuál está bien puntuada?',
      'Las comas separan lo que enumeras y el nombre de a quién le hablas.',
      [
        ['', 'Carlos, ven a comer.', ['Carlos ven, a comer.', 'Carlos ven a, comer.']],
        [
          '',
          'Mamá, ya terminé la tarea.',
          ['Mamá ya, terminé la tarea.', 'Mamá ya terminé, la tarea.'],
        ],
        [
          '',
          'Primero leí, después escribí.',
          ['Primero, leí después escribí.', 'Primero leí después, escribí.'],
        ],
        ['', 'Sí, quiero ir contigo.', ['Sí quiero, ir contigo.', 'Sí quiero ir, contigo.']],
        ['', 'Profesora, ¿puedo salir?', ['Profesora ¿puedo, salir?', '¿Profesora puedo, salir?']],
        [
          '',
          'Hoy, como era feriado, no hubo clases.',
          ['Hoy como, era feriado no hubo clases.', 'Hoy como era, feriado no hubo clases.'],
        ],
      ],
    ),
  },

  // 5.° Estructuras gramaticales, acentuación y puntuación
  'cyl-5-go-f0': {
    N: elegir(
      '¿Qué clase de palabra está en mayúsculas?',
      'Sustantivo nombra, adjetivo dice cómo es, verbo dice lo que se hace.',
      [
        ['La llama CAMINA despacio.', 'Verbo', ['Sustantivo', 'Adjetivo']],
        ['El cielo está AZUL.', 'Adjetivo', ['Verbo', 'Sustantivo']],
        ['La MONTAÑA es alta.', 'Sustantivo', ['Verbo', 'Adjetivo']],
        ['Los niños CORREN en el patio.', 'Verbo', ['Sustantivo', 'Adjetivo']],
        ['Tengo una chompa CALIENTITA.', 'Adjetivo', ['Verbo', 'Sustantivo']],
        ['El CÓNDOR vuela alto.', 'Sustantivo', ['Verbo', 'Adjetivo']],
        ['El agua está FRÍA.', 'Adjetivo', ['Sustantivo', 'Verbo']],
        ['Mi abuela TEJE una chompa.', 'Verbo', ['Sustantivo', 'Adjetivo']],
        ['El TELEFÉRICO cruza la ciudad.', 'Sustantivo', ['Verbo', 'Adjetivo']],
        ['La sopa está muy SALADA.', 'Adjetivo', ['Verbo', 'Sustantivo']],
        ['Los músicos TOCAN en la entrada.', 'Verbo', ['Adjetivo', 'Sustantivo']],
        ['Compré una MARRAQUETA caliente.', 'Sustantivo', ['Adjetivo', 'Verbo']],
        ['El lago Titicaca es ENORME.', 'Adjetivo', ['Sustantivo', 'Verbo']],
        ['Mañana ESTUDIAREMOS juntos.', 'Verbo', ['Sustantivo', 'Adjetivo']],
        ['La VICUÑA vive en el altiplano.', 'Sustantivo', ['Verbo', 'Adjetivo']],
        ['Tengo un perro JUGUETÓN.', 'Adjetivo', ['Verbo', 'Sustantivo']],
        ['Ellos BAILARON toda la noche.', 'Verbo', ['Adjetivo', 'Sustantivo']],
      ],
    ),
    P: elegir(
      '¿Qué tipo de palabra es según su acento?',
      'Aguda: fuerte al final. Grave: en la penúltima. Esdrújula: en la antepenúltima (siempre con tilde).',
      [
        ['camión', 'Aguda', ['Grave', 'Esdrújula']],
        ['lápiz', 'Grave', ['Aguda', 'Esdrújula']],
        ['murciélago', 'Esdrújula', ['Aguda', 'Grave']],
        ['reloj', 'Aguda', ['Grave', 'Esdrújula']],
        ['mesa', 'Grave', ['Aguda', 'Esdrújula']],
        ['América', 'Esdrújula', ['Aguda', 'Grave']],
        ['papel', 'Aguda', ['Grave', 'Esdrújula']],
        ['árbol', 'Grave', ['Aguda', 'Esdrújula']],
        ['canción', 'Aguda', ['Grave', 'Esdrújula']],
        ['pájaro', 'Esdrújula', ['Aguda', 'Grave']],
        ['cuaderno', 'Grave', ['Aguda', 'Esdrújula']],
        ['Potosí', 'Aguda', ['Grave', 'Esdrújula']],
        ['teléfono', 'Esdrújula', ['Aguda', 'Grave']],
        ['azúcar', 'Grave', ['Aguda', 'Esdrújula']],
        ['ciudad', 'Aguda', ['Grave', 'Esdrújula']],
        ['brújula', 'Esdrújula', ['Aguda', 'Grave']],
        ['ventana', 'Grave', ['Aguda', 'Esdrújula']],
        ['Sucre', 'Grave', ['Aguda', 'Esdrújula']],
        ['matemáticas', 'Esdrújula', ['Aguda', 'Grave']],
        ['maní', 'Aguda', ['Grave', 'Esdrújula']],
      ],
    ),
    L: elegir(
      '¿Cuál está bien escrita?',
      'Revisa las tildes y los signos: ¿? y ¡! se abren y se cierran.',
      [
        [
          '',
          '¿Cuándo llega el tren a Uyuni?',
          ['¿Cuando llega el tren a Uyuni?', 'Cuándo llega el tren a Uyuni?'],
        ],
        [
          '',
          '¡Qué rápido corrió Tomás!',
          ['¡Que rápido corrió Tomás!', 'Qué rápido corrió Tomás!'],
        ],
        [
          '',
          'El médico atendió a mi abuelo.',
          ['El medico atendió a mi abuelo.', 'El médico atendio a mi abuelo.'],
        ],
        [
          '',
          'Mi papá trabajó todo el día.',
          ['Mi papa trabajó todo el día.', 'Mi papá trabajo todo el dia.'],
        ],
        [
          '',
          '¿Dónde está el cuaderno de inglés?',
          ['¿Donde está el cuaderno de inglés?', '¿Dónde esta el cuaderno de ingles?'],
        ],
        [
          '',
          'La canción del Himno se canta de pie.',
          ['La cancion del Himno se canta de pie.', 'La canción del himno se canta de pie'],
        ],
        [
          '',
          '¡Cuidado, el piso está mojado!',
          ['¡Cuidado el piso esta mojado!', 'Cuidado, el piso está mojado!'],
        ],
        [
          '',
          'Compramos papa, haba, choclo y queso.',
          ['Compramos papa haba, choclo, y queso.', 'Compramos, papa haba choclo y queso.'],
        ],
        [
          '',
          '¿Quién ganó el partido del sábado?',
          ['¿Quien ganó el partido del sábado?', '¿Quién gano el partido del sabado?'],
        ],
        [
          '',
          'El lunes iremos al museo de Tiahuanaco.',
          ['El lúnes iremos al museo de Tiahuanaco.', 'el lunes iremos al museo de tiahuanaco.'],
        ],
        [
          '',
          'Mi tía vive en Cochabamba, cerca del Cristo.',
          [
            'Mi tia vive en Cochabamba cerca, del Cristo.',
            'Mi tía vive en cochabamba, cerca del cristo.',
          ],
        ],
      ],
    ),
  },

  // 6.° Empleo correcto de la lengua escrita
  'cyl-6-go-f0': {
    N: elegir(
      'Elige la palabra bien escrita',
      'Si dudas, piensa en otra palabra de la misma familia: «hierba» → «herbívoro».',
      [
        ['La ___ es verde.', 'hierba', ['ierba', 'yerva']],
        ['Voy a ___ la tarea.', 'hacer', ['aser', 'acer']],
        ['El ___ del bus fue rápido.', 'viaje', ['biaje', 'viage']],
        ['Me ___ la cabeza.', 'duele', ['duéle', 'dwele']],
        ['Mañana ___ a llover.', 'va', ['ba', 'vá']],
        ['___ un libro nuevo.', 'Tuve', ['Tube', 'Tuvé']],
        ['El ___ sopla fuerte.', 'viento', ['biento', 'vientó']],
        ['Quiero ___ tu casa.', 'ver', ['ber', 'vér']],
        ['Ayer ___ al mercado.', 'fuimos', ['fuímos', 'fuymos']],
        ['La ___ del cuento era valiente.', 'heroína', ['eroína', 'heroina']],
        ['___ que estudiar para el examen.', 'Hay', ['Ay', 'Ahí']],
        ['El perro está ___ debajo de la mesa.', 'ahí', ['hay', 'ay']],
        ['Mi hermano ___ fútbol los sábados.', 'juega', ['juéga', 'jhuega']],
        ['Necesito una ___ para el dibujo.', 'goma', ['joma', 'gomma']],
        ['El ___ de la escuela es grande.', 'patio', ['pátio', 'pacio']],
        ['Mi abuelo ___ cuentos de antes.', 'cuenta', ['quenta', 'cuénta']],
        ['La comida estaba muy ___.', 'rica', ['rrica', 'ríca']],
        ['El avión ___ alto.', 'vuela', ['buela', 'vuéla']],
        ['Me ___ que mañana hay clases.', 'dijeron', ['dijieron', 'dijerón']],
        ['Hay que ___ las plantas.', 'regar', ['rejar', 'regár']],
      ],
    ),
    P: elegir(
      '¿Lleva tilde o no?',
      '«Tú» con tilde es la persona; «tu» sin tilde es de quién es. Igual: él/el, mí/mi, sí/si.',
      [
        ['___ eres mi amigo.', 'Tú', ['Tu']],
        ['Este es ___ cuaderno.', 'tu', ['tú']],
        ['___ llegó temprano.', 'Él', ['El']],
        ['___ perro es grande.', 'El', ['Él']],
        ['El regalo es para ___.', 'mí', ['mi']],
        ['___ mamá cocina rico.', 'Mi', ['Mí']],
        ['Dijo que ___, que vendría.', 'sí', ['si']],
        ['___ llueve, no salimos.', 'Si', ['Sí']],
        ['¿___ vienes a la fiesta?', 'Tú', ['Tu']],
        ['Préstame ___ lápiz, por favor.', 'tu', ['tú']],
        ['A ___ me gusta el api con pastel.', 'mí', ['mi']],
        ['___ abuelo vive en Tarija.', 'Mi', ['Mí']],
        ['El libro es de ___, no mío.', 'él', ['el']],
        ['___ partido empieza a las tres.', 'El', ['Él']],
        ['Me preguntó ___ quería ir.', 'si', ['sí']],
        ['¿Ya terminaste? —___, ya terminé.', 'Sí', ['Si']],
        ['No sé ___ vendrá.', 'quién', ['quien']],
        ['El niño ___ ganó es mi primo.', 'que', ['qué']],
        ['¿___ hora es?', 'Qué', ['Que']],
        ['___ llegues, avísame.', 'Cuando', ['Cuándo']],
      ],
    ),
    L: elegir('¿Cuál está bien escrita?', 'Revisa tildes, mayúsculas, comas y signos.', [
      [
        '',
        'Bolivia tiene nueve departamentos: La Paz, Oruro, Potosí, entre otros.',
        [
          'Bolivia tiene nueve departamentos La Paz, Oruro Potosí entre otros.',
          'bolivia tiene nueve departamentos: la paz, oruro, potosí, entre otros.',
        ],
      ],
      [
        '',
        'Aunque estaba cansado, terminó su trabajo.',
        [
          'Aunque estaba cansado terminó, su trabajo.',
          'Aunque, estaba cansado terminó su trabajo.',
        ],
      ],
      [
        '',
        'El Illimani, que es muy alto, se ve desde La Paz.',
        [
          'El Illimani que es muy alto se ve, desde La Paz.',
          'El illimani, que es muy alto, se ve desde la paz.',
        ],
      ],
      [
        '',
        '¿Sabías que el salar de Uyuni es el más grande del mundo?',
        [
          '¿Sabias que el salar de Uyuni es el mas grande del mundo?',
          'Sabías que el salar de Uyuni es el más grande del mundo?',
        ],
      ],
      [
        '',
        'Mi hermano, el mayor, estudia Medicina.',
        ['Mi hermano el mayor, estudia Medicina.', 'Mi hermano, el mayor estudia, Medicina.'],
      ],
      [
        '',
        'Por la mañana, después del desayuno, salimos de viaje.',
        [
          'Por la mañana después, del desayuno salimos de viaje.',
          'Por la mañana después del desayuno salimos, de viaje.',
        ],
      ],
    ]),
  },
})

// ── Lenguaje: comprensión oral (con la voz del celular) y lectora ─────────────
// Formato de LECTURAS_POR: { banco: { N, P, L: [{ t, q: [[pregunta, correcta, [malas]]] }] }, pistas, oral? }
const L = (t, ...q) => ({ t, q })

export const LECTURAS_MAS = {
  'cyl-1-co-f0': {
    oral: true,
    pistas: {
      N: 'Escucha otra vez con atención. ¿Qué te pidió hacer?',
      P: 'Fíjate qué se hace primero y qué después.',
      L: 'Escucha todas las partes: hay más de una cosa.',
    },
    banco: {
      N: [
        L(
          'Toma tu lápiz rojo y dibuja un sol.',
          ['¿Con qué color dibujas?', 'Rojo', ['Azul', 'Verde']],
          ['¿Qué dibujas?', 'Un sol', ['Una casa', 'Un perro']],
          ['¿Con qué dibujas?', 'Con un lápiz', ['Con tiza', 'Con el dedo']],
        ),
        L(
          'Abre tu mochila y saca el cuaderno verde.',
          ['¿Qué abres?', 'La mochila', ['La puerta', 'La ventana']],
          ['¿Qué sacas?', 'El cuaderno', ['La pelota', 'La galleta']],
          ['¿De qué color es el cuaderno?', 'Verde', ['Rojo', 'Amarillo']],
        ),
        // Más instrucciones (dueño, 10-11-2026: los juegos de 1.° se repetían).
        L(
          'Dale de comer a la gallina. Ponle maíz en su plato.',
          ['¿A quién le das de comer?', 'A la gallina', ['Al perro', 'Al gato']],
          ['¿Qué le das?', 'Maíz', ['Pan', 'Leche']],
          ['¿Dónde le pones la comida?', 'En su plato', ['En el suelo', 'En la mesa']],
        ),
        L(
          'Ponte tu gorra azul para salir al patio.',
          ['¿Qué te pones?', 'La gorra', ['La chompa', 'Los zapatos']],
          ['¿De qué color es la gorra?', 'Azul', ['Roja', 'Verde']],
          ['¿A dónde vas a salir?', 'Al patio', ['A la tienda', 'Al baño']],
        ),
        L(
          'Riega la plantita con un vaso de agua.',
          ['¿Qué riegas?', 'La plantita', ['El patio', 'El perro']],
          ['¿Con qué la riegas?', 'Con un vaso de agua', ['Con leche', 'Con jugo']],
          ['¿Cuántos vasos usas?', 'Uno', ['Tres', 'Cinco']],
        ),
        L(
          'Busca tus zapatos negros debajo de la cama.',
          ['¿Qué buscas?', 'Mis zapatos', ['Mi pelota', 'Mi gorra']],
          ['¿De qué color son?', 'Negros', ['Blancos', 'Rojos']],
          ['¿Dónde están?', 'Debajo de la cama', ['En la cocina', 'En la mochila']],
        ),
      ],
      P: [
        L(
          'Primero lávate las manos. Después siéntate a la mesa para comer.',
          ['¿Qué haces primero?', 'Lavarme las manos', ['Comer', 'Sentarme']],
          ['¿Dónde te sientas?', 'En la mesa', ['En la cama', 'En el piso']],
          ['¿Para qué te sientas?', 'Para comer', ['Para dormir', 'Para jugar']],
        ),
        L(
          'Guarda tus juguetes en la caja y después apaga la luz.',
          ['¿Dónde guardas los juguetes?', 'En la caja', ['En la mochila', 'En el ropero']],
          ['¿Qué haces después?', 'Apago la luz', ['Abro la ventana', 'Me baño']],
          ['¿Qué guardas?', 'Mis juguetes', ['Mis zapatos', 'Mi ropa']],
        ),
        L(
          'Primero cepíllate los dientes. Después ponte la pijama y a dormir.',
          ['¿Qué haces primero?', 'Cepillarme los dientes', ['Dormir', 'Ponerme la pijama']],
          ['¿Qué te pones?', 'La pijama', ['El uniforme', 'La chompa']],
          ['¿Qué haces al final?', 'Dormir', ['Comer', 'Jugar']],
        ),
        L(
          'Lava las tazas y después sécalas con el trapo.',
          ['¿Qué lavas?', 'Las tazas', ['Los zapatos', 'La ropa']],
          ['¿Con qué las secas?', 'Con el trapo', ['Con el sol', 'Con la mano']],
          ['¿Qué haces después de lavarlas?', 'Secarlas', ['Romperlas', 'Guardarlas sucias']],
        ),
        L(
          'Saca tu lápiz y escribe tu nombre en la hoja.',
          ['¿Qué sacas?', 'Mi lápiz', ['Mi pelota', 'Mi gorra']],
          ['¿Qué escribes?', 'Mi nombre', ['Un cuento', 'Un número']],
          ['¿Dónde lo escribes?', 'En la hoja', ['En la pared', 'En la mesa']],
        ),
        L(
          'Pela la mandarina y comparte la mitad con tu hermana.',
          ['¿Qué pelas?', 'La mandarina', ['El plátano', 'La papa']],
          ['¿Cuánto compartes?', 'La mitad', ['Toda', 'Nada']],
          ['¿Con quién compartes?', 'Con mi hermana', ['Con el perro', 'Con la maestra']],
        ),
      ],
      L: [
        L(
          'Ve a la cocina, trae dos platos y ponlos en la mesa. Luego llama a tu hermano.',
          ['¿A dónde vas?', 'A la cocina', ['Al patio', 'Al baño']],
          ['¿Cuántos platos traes?', 'Dos', ['Tres', 'Uno']],
          ['¿A quién llamas al final?', 'A mi hermano', ['A mi abuela', 'A mi perro']],
        ),
        L(
          'Ponte la chompa, porque hace frío, y espera a mamá en la puerta.',
          ['¿Qué te pones?', 'La chompa', ['El sombrero', 'Los zapatos']],
          ['¿Por qué?', 'Porque hace frío', ['Porque llueve', 'Porque es tarde']],
          ['¿Dónde esperas a mamá?', 'En la puerta', ['En la cocina', 'En la escuela']],
        ),
        L(
          'Ve a la tienda con tu abuelo, compra tres panes y trae el cambio.',
          ['¿Con quién vas?', 'Con mi abuelo', ['Solo', 'Con mi tía']],
          ['¿Cuántos panes compras?', 'Tres', ['Dos', 'Cinco']],
          ['¿Qué traes además del pan?', 'El cambio', ['Un dulce', 'Un globo']],
        ),
        L(
          'Junta las hojas del patio, ponlas en la bolsa y lávate las manos.',
          ['¿Qué juntas?', 'Las hojas', ['Las piedras', 'Los juguetes']],
          ['¿Dónde las pones?', 'En la bolsa', ['En la mesa', 'En la cama']],
          ['¿Qué haces al final?', 'Me lavo las manos', ['Me duermo', 'Como']],
        ),
        L(
          'Cuando suene el timbre, forma en la fila y espera a la maestra sin correr.',
          ['¿Cuándo formas?', 'Cuando suena el timbre', ['Al llegar a casa', 'En la noche']],
          ['¿Dónde te pones?', 'En la fila', ['En la puerta', 'En el patio']],
          ['¿Cómo esperas?', 'Sin correr', ['Gritando', 'Saltando']],
        ),
        L(
          'Pon la llama de juguete en la caja roja y el cóndor en la caja verde.',
          ['¿Dónde va la llama?', 'En la caja roja', ['En la caja verde', 'En la mochila']],
          ['¿Dónde va el cóndor?', 'En la caja verde', ['En la caja roja', 'En la mesa']],
          ['¿Cuántas cajas hay?', 'Dos', ['Una', 'Tres']],
        ),
      ],
    },
  },

  'cyl-1-cl-f0': {
    pistas: {
      N: 'Vuelve a leer despacio, con el dedo debajo de cada palabra.',
      P: 'La respuesta está escrita en el texto. Búscala.',
      L: 'Lee todo el texto antes de responder.',
    },
    banco: {
      N: [
        L(
          'Mi gato es gris. Se llama Copo.',
          ['¿De qué color es el gato?', 'Gris', ['Negro', 'Blanco']],
          ['¿Cómo se llama?', 'Copo', ['Pirata', 'Toby']],
          ['¿Qué animal es?', 'Un gato', ['Un perro', 'Un pato']],
        ),
        L(
          'Pepa come una manzana roja.',
          ['¿Quién come?', 'Pepa', ['Mamá', 'El perro']],
          ['¿Qué come?', 'Una manzana', ['Un pan', 'Una sopa']],
          ['¿De qué color es?', 'Roja', ['Verde', 'Amarilla']],
        ),
        // Más lecturas cortitas (dueño, 10-11-2026: los juegos de 1.° se repetían).
        L(
          'La llama de Inti es blanca. Come pasto.',
          ['¿De quién es la llama?', 'De Inti', ['De Ana', 'De la abuela']],
          ['¿De qué color es?', 'Blanca', ['Negra', 'Café']],
          ['¿Qué come?', 'Pasto', ['Pan', 'Arroz']],
        ),
        L(
          'Wara tiene un sapo verde. El sapo salta.',
          ['¿Qué tiene Wara?', 'Un sapo', ['Un pato', 'Un gato']],
          ['¿De qué color es?', 'Verde', ['Rojo', 'Azul']],
          ['¿Qué hace el sapo?', 'Salta', ['Vuela', 'Duerme']],
        ),
        L(
          'El sol sale. Beto va a la escuela.',
          ['¿Qué sale?', 'El sol', ['La luna', 'La lluvia']],
          ['¿Quién va a la escuela?', 'Beto', ['Pepa', 'Mamá']],
          ['¿A dónde va?', 'A la escuela', ['A la tienda', 'Al río']],
        ),
        L(
          'Mi mamá teje una chompa. La chompa es roja.',
          ['¿Quién teje?', 'Mi mamá', ['Mi tío', 'Mi perro']],
          ['¿Qué teje?', 'Una chompa', ['Una gorra', 'Una media']],
          ['¿De qué color es?', 'Roja', ['Verde', 'Azul']],
        ),
      ],
      P: [
        L(
          'Leo tiene una pelota azul. Juega con su amigo Beto en el patio.',
          ['¿Qué tiene Leo?', 'Una pelota', ['Un perro', 'Un libro']],
          ['¿Con quién juega?', 'Con Beto', ['Con su mamá', 'Solo']],
          ['¿Dónde juegan?', 'En el patio', ['En la calle', 'En la cama']],
        ),
        L(
          'La abuela hace api. El api es morado y calientito.',
          ['¿Quién hace api?', 'La abuela', ['El papá', 'La maestra']],
          ['¿De qué color es el api?', 'Morado', ['Blanco', 'Verde']],
          ['¿Cómo está el api?', 'Calientito', ['Frío', 'Salado']],
        ),
        L(
          'Nayra sube al teleférico con su tío. Desde arriba ve las casas chiquitas.',
          ['¿A qué sube Nayra?', 'Al teleférico', ['A la micro', 'A un árbol']],
          ['¿Con quién va?', 'Con su tío', ['Con su abuela', 'Sola']],
          ['¿Cómo ve las casas?', 'Chiquitas', ['Grandes', 'Rojas']],
        ),
        L(
          'En la feria, papá compra choclos y habas. Mateo lleva la bolsa.',
          ['¿Dónde están?', 'En la feria', ['En la escuela', 'En el río']],
          ['¿Qué compra papá?', 'Choclos y habas', ['Pan y queso', 'Dulces']],
          ['¿Quién lleva la bolsa?', 'Mateo', ['Papá', 'La vendedora']],
        ),
        L(
          'El perro Toby duerme en su casita. Tiene una manta café.',
          ['¿Cómo se llama el perro?', 'Toby', ['Copo', 'Pirata']],
          ['¿Dónde duerme?', 'En su casita', ['En la cama', 'En el patio']],
          ['¿De qué color es la manta?', 'Café', ['Azul', 'Blanca']],
        ),
        L(
          'Luci pinta un arcoíris en su cuaderno. Usa siete colores.',
          ['¿Qué pinta Luci?', 'Un arcoíris', ['Un sol', 'Una casa']],
          ['¿Dónde lo pinta?', 'En su cuaderno', ['En la pared', 'En el piso']],
          ['¿Cuántos colores usa?', 'Siete', ['Dos', 'Diez']],
        ),
      ],
      L: [
        L(
          'Hoy llueve. Rosa lleva su paraguas amarillo a la escuela. No quiere mojarse.',
          ['¿Cómo está el día?', 'Llueve', ['Hace sol', 'Hay viento']],
          ['¿Qué lleva Rosa?', 'Su paraguas', ['Su perro', 'Su pelota']],
          ['¿Por qué lo lleva?', 'Para no mojarse', ['Para jugar', 'Para regalarlo']],
        ),
        L(
          'Juan planta una semilla. Le pone agua cada día. Pronto sale una plantita.',
          ['¿Qué planta Juan?', 'Una semilla', ['Un árbol', 'Una piedra']],
          ['¿Qué le pone cada día?', 'Agua', ['Arena', 'Leche']],
          ['¿Qué sale después?', 'Una plantita', ['Un pájaro', 'Una flor de papel']],
        ),
        L(
          'El cóndor vuela alto sobre la montaña. Busca comida con sus ojos grandes. Después descansa en una roca.',
          ['¿Qué animal vuela?', 'El cóndor', ['El pato', 'La gallina']],
          ['¿Dónde vuela?', 'Sobre la montaña', ['Sobre el mar', 'Dentro de la casa']],
          ['¿Dónde descansa?', 'En una roca', ['En un árbol', 'En el agua']],
        ),
        L(
          'Kevin perdió su pelota. La buscó en el patio y en la cocina. Al final la encontró debajo de la mesa.',
          ['¿Qué perdió Kevin?', 'Su pelota', ['Su gorra', 'Su lápiz']],
          ['¿Dónde buscó primero?', 'En el patio', ['En la escuela', 'En la tienda']],
          ['¿Dónde estaba?', 'Debajo de la mesa', ['En la cama', 'En el patio']],
        ),
        L(
          'En el lago Titicaca hay totoras. Con ellas, don Félix hace un bote. El bote flota en el agua.',
          ['¿Qué hay en el lago?', 'Totoras', ['Árboles', 'Piedras']],
          ['¿Qué hace don Félix?', 'Un bote', ['Una casa', 'Una pelota']],
          ['¿Qué hace el bote?', 'Flota', ['Se hunde', 'Vuela']],
        ),
        L(
          'Valeria está triste porque llueve y no puede jugar. Su abuela le enseña a hacer un barquito de papel. Ahora Valeria sonríe.',
          [
            '¿Por qué estaba triste?',
            'Porque llovía',
            ['Porque tenía hambre', 'Porque perdió algo'],
          ],
          ['¿Qué le enseña la abuela?', 'A hacer un barquito', ['A cocinar', 'A cantar']],
          ['¿Cómo está al final?', 'Contenta', ['Enojada', 'Triste']],
        ),
      ],
    },
  },

  'cyl-2-co-f0': {
    oral: true,
    pistas: {
      N: 'Escucha otra vez: ¿quién?, ¿dónde?, ¿qué pasó?',
      P: 'Piensa en el orden: qué pasó primero, después y al final.',
      L: 'Recuerda cada paso de la instrucción.',
    },
    banco: {
      N: [
        L(
          'Ayer, Martina fue al mercado con su papá. Compraron naranjas y un pan grande. En el camino vieron un perro con manchas.',
          ['¿Con quién fue Martina?', 'Con su papá', ['Con su abuela', 'Sola']],
          ['¿Qué compraron?', 'Naranjas y pan', ['Leche y queso', 'Papas']],
          ['¿Qué vieron en el camino?', 'Un perro con manchas', ['Un gato', 'Una llama']],
        ),
        L(
          'El sábado hubo fiesta en la escuela. Los niños bailaron caporales y comieron empanadas.',
          ['¿Cuándo fue la fiesta?', 'El sábado', ['El lunes', 'Ayer']],
          ['¿Qué bailaron?', 'Caporales', ['Cueca', 'Morenada']],
          ['¿Qué comieron?', 'Empanadas', ['Salteñas', 'Helado']],
        ),
      ],
      P: [
        L(
          'Para hacer limonada: primero exprime tres limones. Después agrega agua y azúcar. Al final, mezcla con una cuchara.',
          ['¿Qué haces primero?', 'Exprimir los limones', ['Mezclar', 'Agregar azúcar']],
          ['¿Cuántos limones?', 'Tres', ['Dos', 'Cinco']],
          ['¿Qué haces al final?', 'Mezclar con una cuchara', ['Exprimir', 'Lavar el vaso']],
        ),
        L(
          'Carla perdió su gorro. Lo buscó en su cuarto y en la cocina. Al final lo encontró debajo de la mesa.',
          ['¿Qué perdió Carla?', 'Su gorro', ['Su zapato', 'Su lápiz']],
          ['¿Dónde buscó primero?', 'En su cuarto', ['En la cocina', 'En el patio']],
          ['¿Dónde lo encontró?', 'Debajo de la mesa', ['En la cama', 'En la mochila']],
        ),
      ],
      L: [
        L(
          'Para plantar una semilla: haz un hoyo pequeño en la tierra, pon la semilla, tápala y riégala. Ponla donde le dé el sol.',
          ['¿Qué haces primero?', 'Un hoyo en la tierra', ['Regar', 'Tapar']],
          ['¿Qué haces después de taparla?', 'Regarla', ['Sacarla', 'Pintarla']],
          ['¿Dónde la pones?', 'Donde le dé el sol', ['En el ropero', 'En la nevera']],
        ),
        L(
          'Diego quería ganar la carrera. Practicó cada tarde en la cancha. El día de la carrera llegó segundo, pero estaba feliz porque mejoró mucho.',
          ['¿Qué quería Diego?', 'Ganar la carrera', ['Jugar fútbol', 'Dormir']],
          ['¿Dónde practicaba?', 'En la cancha', ['En su casa', 'En el río']],
          ['¿Por qué estaba feliz?', 'Porque mejoró mucho', ['Porque ganó', 'Porque no corrió']],
        ),
      ],
    },
  },

  'cyl-4-co-f0': {
    oral: true,
    pistas: {
      N: 'Fíjate cómo se siente el personaje: ¿qué palabras lo dicen?',
      P: 'Separa lo que pasó de lo que siente el personaje.',
      L: 'Piensa qué información es la más importante.',
    },
    banco: {
      N: [
        L(
          'Valeria esperó toda la semana para ir al Carnaval de Oruro. Cuando por fin vio pasar a los diablos, aplaudió y gritó de alegría.',
          ['¿Cómo se sintió Valeria?', 'Alegre', ['Triste', 'Enojada']],
          ['¿A dónde fue?', 'Al Carnaval de Oruro', ['Al mercado', 'A la escuela']],
          ['¿Qué hizo al ver a los diablos?', 'Aplaudió y gritó', ['Lloró', 'Se fue a dormir']],
        ),
        L(
          'A Joaquín se le rompió su carrito favorito. Se quedó callado, mirando las piezas, y le cayó una lágrima.',
          ['¿Cómo se sintió Joaquín?', 'Triste', ['Feliz', 'Asustado']],
          ['¿Qué se le rompió?', 'Su carrito', ['Su lápiz', 'Su mochila']],
          ['¿Qué palabra muestra lo que sentía?', 'Una lágrima', ['Las piezas', 'Favorito']],
        ),
      ],
      P: [
        L(
          'En la reunión, la directora dijo: el lunes no hay clases porque se arreglará el techo. Los estudiantes harán tareas en casa y volverán el martes.',
          [
            '¿Por qué no hay clases el lunes?',
            'Porque se arreglará el techo',
            ['Porque es feriado', 'Porque llueve'],
          ],
          ['¿Qué harán los estudiantes?', 'Tareas en casa', ['Un paseo', 'Deporte']],
          ['¿Cuándo vuelven?', 'El martes', ['El miércoles', 'El lunes']],
        ),
        L(
          'Mi abuelo cuenta que antes no había luz eléctrica en su pueblo. Estudiaba con una vela y caminaba una hora para llegar a la escuela.',
          ['¿Qué no había en el pueblo?', 'Luz eléctrica', ['Agua', 'Escuela']],
          ['¿Con qué estudiaba?', 'Con una vela', ['Con una linterna', 'Con el celular']],
          ['¿Cuánto caminaba?', 'Una hora', ['Cinco minutos', 'Un día']],
        ),
      ],
      L: [
        L(
          'Los guardaparques del Madidi piden no dejar basura en el bosque. Una botella de plástico tarda cientos de años en desaparecer y puede dañar a los animales.',
          [
            '¿Qué piden los guardaparques?',
            'No dejar basura',
            ['No caminar', 'Dar comida a los animales'],
          ],
          [
            '¿Por qué?',
            'Porque daña a los animales',
            ['Porque es feo', 'Porque está prohibido nadar'],
          ],
          ['¿Cuánto tarda en desaparecer una botella?', 'Cientos de años', ['Un día', 'Un mes']],
        ),
        L(
          'Ana estaba nerviosa antes de exponer. Respiró hondo, miró a su maestra que le sonrió, y empezó a hablar con voz clara. Al final, todos aplaudieron.',
          ['¿Cómo se sentía Ana al inicio?', 'Nerviosa', ['Aburrida', 'Enojada']],
          ['¿Qué la ayudó?', 'Respirar y la sonrisa de su maestra', ['Un dulce', 'Salir al patio']],
          ['¿Cómo terminó?', 'Todos aplaudieron', ['Se fue llorando', 'No expuso']],
        ),
      ],
    },
  },

  'cyl-5-co-f0': {
    oral: true,
    pistas: {
      N: 'Un hecho se puede comprobar. Una opinión es lo que alguien piensa o siente.',
      P: 'Palabras como «creo», «me parece», «es el mejor» muestran opiniones.',
      L: 'Busca qué dato se puede comprobar con un libro o una medida.',
    },
    banco: {
      N: [
        L(
          'El lago Titicaca está entre Bolivia y Perú. Para mí, es el lugar más lindo del mundo.',
          ['«El lago Titicaca está entre Bolivia y Perú» es…', 'Un hecho', ['Una opinión']],
          ['«Es el lugar más lindo del mundo» es…', 'Una opinión', ['Un hecho']],
          [
            '¿Entre qué países está el lago?',
            'Bolivia y Perú',
            ['Bolivia y Chile', 'Perú y Brasil'],
          ],
        ),
        L(
          'La salteña lleva carne, papa y jugo. Creo que es la comida más rica de Bolivia.',
          ['«La salteña lleva carne, papa y jugo» es…', 'Un hecho', ['Una opinión']],
          ['«Es la comida más rica» es…', 'Una opinión', ['Un hecho']],
          ['¿Qué palabra muestra la opinión?', 'Creo', ['Lleva', 'Carne']],
        ),
      ],
      P: [
        L(
          'El partido terminó dos a uno. El árbitro fue malísimo y nuestro equipo mereció ganar por más goles.',
          ['«Terminó dos a uno» es…', 'Un hecho', ['Una opinión']],
          ['«El árbitro fue malísimo» es…', 'Una opinión', ['Un hecho']],
          [
            '¿Cuál es un dato comprobable?',
            'El resultado del partido',
            ['Que el árbitro fue malo', 'Que merecían más goles'],
          ],
        ),
        L(
          'En invierno, en El Alto, la temperatura puede bajar de cero grados. Me parece que el frío es mejor que el calor.',
          ['«Puede bajar de cero grados» es…', 'Un hecho', ['Una opinión']],
          ['«El frío es mejor que el calor» es…', 'Una opinión', ['Un hecho']],
          ['¿Qué palabras muestran la opinión?', 'Me parece', ['Puede bajar', 'En invierno']],
        ),
      ],
      L: [
        L(
          'La tienda anuncia: «¡La mejor chompa de alpaca! Hecha en Potosí, con 100 % lana de alpaca. Cuesta 150 bolivianos». Mi hermana dice que es carísima.',
          [
            '¿Qué dato se puede comprobar?',
            'Que cuesta 150 bolivianos',
            ['Que es la mejor', 'Que es carísima'],
          ],
          ['«La mejor chompa» es…', 'Una opinión', ['Un hecho']],
          ['¿Dónde está hecha?', 'En Potosí', ['En Sucre', 'En Lima']],
        ),
        L(
          'Según el censo, Santa Cruz es el departamento con más habitantes. Algunos dicen que es la ciudad más divertida.',
          [
            '¿Cuál es el hecho?',
            'Santa Cruz tiene más habitantes',
            ['Es la más divertida', 'Algunos dicen'],
          ],
          ['¿De dónde sale el dato?', 'Del censo', ['De un amigo', 'De una canción']],
          ['«La ciudad más divertida» es…', 'Una opinión', ['Un hecho']],
        ),
      ],
    },
  },

  'cyl-6-co-f0': {
    oral: true,
    pistas: {
      N: '¿Qué quiere lograr quien habla: informar, convencer o entretener?',
      P: 'Piensa si el mensaje da razones o solo quiere vender algo.',
      L: 'Valora: ¿la razón que da es buena? ¿hay algo que no dice?',
    },
    banco: {
      N: [
        L(
          '¡Compra Refresco Burbujas! Con un solo vaso tendrás energía para todo el día. ¡Todos tus amigos ya lo toman!',
          [
            '¿Qué quiere el mensaje?',
            'Convencer de comprar',
            ['Informar del clima', 'Contar un cuento'],
          ],
          ['¿Qué promete?', 'Energía para todo el día', ['Que es barato', 'Que es natural']],
          [
            '¿Es una buena razón «todos tus amigos lo toman»?',
            'No, no dice si es sano',
            ['Sí, siempre', 'Sí, porque es rico'],
          ],
        ),
        L(
          'Mañana se espera lluvia en Cochabamba, con temperaturas entre 12 y 20 grados. Se recomienda llevar paraguas.',
          ['¿Qué quiere el mensaje?', 'Informar', ['Vender', 'Entretener']],
          ['¿Qué tiempo habrá?', 'Lluvia', ['Sol', 'Nieve']],
          ['¿Qué recomienda?', 'Llevar paraguas', ['Ir a la piscina', 'Quedarse en casa']],
        ),
      ],
      P: [
        L(
          'Vecinos: la próxima semana habrá vacunación gratuita en la posta. Traigan el carnet de cada niño. La vacuna protege contra enfermedades graves.',
          [
            '¿Qué quiere el mensaje?',
            'Informar y pedir que vacunen',
            ['Vender vacunas', 'Contar un chiste'],
          ],
          ['¿Qué deben llevar?', 'El carnet de cada niño', ['Dinero', 'Comida']],
          ['¿Qué razón da?', 'Protege contra enfermedades', ['Es divertido', 'Lo dijo un artista']],
        ),
        L(
          'El candidato dijo: si me eligen, en un mes todas las calles estarán pavimentadas. No explicó de dónde saldrá el dinero.',
          [
            '¿Qué promete?',
            'Pavimentar todas las calles',
            ['Construir una escuela', 'Bajar precios'],
          ],
          ['¿Qué no explicó?', 'De dónde saldrá el dinero', ['Su nombre', 'Dónde vive']],
          [
            '¿La promesa es creíble?',
            'Es difícil, falta información',
            ['Sí, totalmente', 'Sí, porque lo dijo fuerte'],
          ],
        ),
      ],
      L: [
        L(
          'Un video dice: «Tomar agua de coco cura todas las enfermedades». No dice quién lo investigó ni muestra pruebas.',
          ['¿Qué falta en el mensaje?', 'Pruebas y quién lo investigó', ['Música', 'Colores']],
          [
            '¿Qué deberías hacer?',
            'Preguntar a un médico',
            ['Creerlo de inmediato', 'Compartirlo con todos'],
          ],
          ['El mensaje es…', 'Poco confiable', ['Muy confiable', 'Científico']],
        ),
        L(
          'La maestra explicó: reciclar papel ahorra árboles y agua. Por cada tonelada de papel reciclado se salvan unos 17 árboles. Por eso juntaremos papel en el curso.',
          [
            '¿Qué propone la maestra?',
            'Juntar papel en el curso',
            ['Comprar papel nuevo', 'Plantar flores'],
          ],
          [
            '¿Qué dato usa?',
            'Se salvan unos 17 árboles',
            ['Que es divertido', 'Que lo hace la directora'],
          ],
          ['Su argumento es…', 'Fuerte, porque da datos', ['Débil, no da razones', 'Un chiste']],
        ),
      ],
    },
  },

  'cyl-4-cl-f0': {
    pistas: {
      N: 'La respuesta está escrita en el texto: búscala.',
      P: 'No está escrita tal cual: piensa con las pistas del texto.',
      L: 'Da tu opinión pensando en lo que dice el texto.',
    },
    banco: {
      N: [
        L(
          'La quinua es un grano que se cultiva en el altiplano. Crece en lugares fríos y secos. Tiene muchas proteínas y se usa para hacer sopa, pito y galletas.',
          ['¿Dónde se cultiva la quinua?', 'En el altiplano', ['En la selva', 'En el mar']],
          [
            '¿Cómo son los lugares donde crece?',
            'Fríos y secos',
            ['Calientes y húmedos', 'Con mucha lluvia'],
          ],
          ['¿Qué se hace con ella?', 'Sopa, pito y galletas', ['Jugo y helado', 'Pan y queso']],
        ),
        L(
          'El tatú es un animal con caparazón. Cuando tiene miedo, se enrolla como una pelota. Vive en los llanos y come insectos.',
          ['¿Qué hace cuando tiene miedo?', 'Se enrolla como pelota', ['Corre al río', 'Grita']],
          ['¿Dónde vive?', 'En los llanos', ['En el lago', 'En la ciudad']],
          ['¿Qué come?', 'Insectos', ['Pasto', 'Peces']],
        ),
      ],
      P: [
        L(
          'Sergio miró el cielo lleno de nubes negras. Guardó la ropa que estaba colgada y cerró las ventanas a toda prisa.',
          [
            '¿Qué crees que iba a pasar?',
            'Iba a llover',
            ['Iba a salir el sol', 'Iba a nevar arena'],
          ],
          [
            '¿Por qué guardó la ropa?',
            'Para que no se moje',
            ['Porque estaba sucia', 'Para regalarla'],
          ],
          ['¿Cómo actuó Sergio?', 'Rápido', ['Lento', 'Con miedo']],
        ),
        L(
          'Cuando Lucía llegó a casa, la mesa estaba decorada con globos y había una torta con diez velas. Toda su familia gritó: «¡Sorpresa!».',
          ['¿Qué celebraban?', 'El cumpleaños de Lucía', ['Navidad', 'Año nuevo']],
          ['¿Cuántos años cumple?', 'Diez', ['Nueve', 'Once']],
          ['¿Lucía sabía de la fiesta?', 'No, era sorpresa', ['Sí, la organizó', 'Sí, la invitó']],
        ),
      ],
      L: [
        L(
          'En una escuela de Potosí, los estudiantes crearon un huerto. Riegan con agua de lluvia que guardan en turriles. Con lo que cosechan, preparan el desayuno escolar.',
          ['¿Qué hicieron los estudiantes?', 'Un huerto', ['Una cancha', 'Una biblioteca']],
          [
            '¿Por qué guardan agua de lluvia?',
            'Para no desperdiciar agua',
            ['Para jugar', 'Para venderla'],
          ],
          [
            '¿Es una buena idea para tu escuela?',
            'Sí, ayuda a comer sano y cuidar el agua',
            ['No, ensucia todo', 'No sirve para nada'],
          ],
        ),
        L(
          'Algunos niños pasan más de cinco horas al día con el celular. Los médicos dicen que eso puede dañar la vista y quitar horas de sueño y de juego.',
          [
            '¿Qué dicen los médicos?',
            'Puede dañar la vista y el sueño',
            ['Que es bueno para la salud', 'Que no pasa nada'],
          ],
          [
            '¿Qué quitan las horas de celular?',
            'Sueño y juego',
            ['Comida', 'Amigos de la escuela'],
          ],
          [
            '¿Qué opinas que conviene?',
            'Usarlo menos tiempo',
            ['Usarlo toda la noche', 'Nunca dormir'],
          ],
        ),
      ],
    },
  },

  'cyl-5-cl-f0': {
    pistas: {
      N: 'Busca el dato en el texto y después piensa en tu vida.',
      P: 'Relaciona lo que dice el texto con algo que tú conoces.',
      L: 'Piensa qué harías tú con esa información.',
    },
    banco: {
      N: [
        L(
          'Lavarse las manos con jabón por 20 segundos elimina la mayoría de los microbios. Hay que hacerlo antes de comer y después de ir al baño.',
          ['¿Cuánto tiempo hay que lavarse?', '20 segundos', ['2 segundos', '5 minutos']],
          [
            '¿Cuándo hay que lavarse?',
            'Antes de comer y después del baño',
            ['Solo en la mañana', 'Una vez por semana'],
          ],
          [
            '¿Qué harías en tu casa?',
            'Lavarme las manos antes de comer',
            ['Comer sin lavarme', 'Lavarme solo con agua fría un segundo'],
          ],
        ),
        L(
          'El agua potable es limitada. Una llave que gotea puede perder más de 30 litros al día. Cerrar la llave al cepillarse los dientes ahorra mucha agua.',
          [
            '¿Cuánto puede perder una llave que gotea?',
            'Más de 30 litros al día',
            ['Medio vaso', 'Nada'],
          ],
          [
            '¿Cómo ahorrar agua?',
            'Cerrar la llave al cepillarse',
            ['Dejarla abierta', 'Bañarse dos veces'],
          ],
          [
            'Si en tu casa gotea una llave, ¿qué harías?',
            'Avisar para arreglarla',
            ['Nada', 'Abrirla más'],
          ],
        ),
      ],
      P: [
        L(
          'El 21 de junio se celebra el Año Nuevo Andino Amazónico. Las familias esperan la salida del sol con las manos levantadas para recibir su energía. Es el día más corto del año en el hemisferio sur.',
          [
            '¿Qué se celebra el 21 de junio?',
            'El Año Nuevo Andino Amazónico',
            ['La Navidad', 'El Carnaval'],
          ],
          [
            '¿Qué hacen las familias?',
            'Esperan la salida del sol',
            ['Van a la playa', 'Encienden fuegos artificiales'],
          ],
          [
            '¿Qué tiene de especial ese día?',
            'Es el día más corto del año',
            ['Es el más largo', 'No sale el sol'],
          ],
        ),
        L(
          'Las abejas llevan polen de flor en flor. Así ayudan a que crezcan frutas como la manzana o el durazno. Sin abejas, habría mucha menos comida.',
          ['¿Qué llevan las abejas?', 'Polen', ['Agua', 'Hojas']],
          ['¿En qué nos ayudan?', 'A que haya frutas', ['A hacer pan', 'A limpiar la casa']],
          [
            'Si ves un panal, ¿qué conviene?',
            'No destruirlo y avisar a un adulto',
            ['Romperlo', 'Tirarle piedras'],
          ],
        ),
      ],
      L: [
        L(
          'Una familia gasta menos si planifica sus compras: hace una lista, compara precios en la feria y no compra cosas que no necesita.',
          ['¿Qué recomienda el texto?', 'Planificar las compras', ['Comprar todo', 'No comer']],
          [
            '¿Qué hace primero una familia que planifica?',
            'Una lista',
            ['Va al cine', 'Pide prestado'],
          ],
          [
            '¿Cómo usarías esto?',
            'Ayudar a hacer la lista de la feria',
            ['Comprar dulces sin pensar', 'No ir nunca a la feria'],
          ],
        ),
        L(
          'En 2025, muchas regiones de Bolivia tuvieron incendios. Gran parte empezó por quemas de pastizales que se salieron de control.',
          [
            '¿Cómo empezaron muchos incendios?',
            'Por quemas que se salieron de control',
            ['Por la lluvia', 'Por la nieve'],
          ],
          ['¿Qué se puede hacer?', 'No hacer quemas', ['Hacer más quemas', 'Nada']],
          [
            '¿Por qué te importa?',
            'Porque se pierden bosques y animales',
            ['No importa', 'Porque hace frío'],
          ],
        ),
      ],
    },
  },

  'cyl-6-cl-f0': {
    pistas: {
      N: 'Piensa para qué fue escrito: contar, informar, enseñar a hacer o convencer.',
      P: 'Busca la idea principal y cómo está organizado el texto.',
      L: 'Analiza: ¿las razones apoyan la idea? ¿falta algo?',
    },
    banco: {
      N: [
        L(
          'Ingredientes: 2 tazas de harina, 1 huevo, 1 taza de leche. Preparación: mezcla todo, calienta la sartén y cocina cada panqueque por los dos lados.',
          ['¿Qué tipo de texto es?', 'Una receta', ['Un cuento', 'Una noticia']],
          [
            '¿Para qué sirve?',
            'Para enseñar a hacer algo',
            ['Para contar una aventura', 'Para opinar'],
          ],
          ['¿Cuántos huevos lleva?', 'Uno', ['Dos', 'Ninguno']],
        ),
        L(
          'Había una vez un zorro que quería alcanzar la luna. Subió al cerro más alto, pero la luna seguía lejos. Entonces aprendió a mirarla desde abajo y fue feliz.',
          ['¿Qué tipo de texto es?', 'Un cuento', ['Una receta', 'Una carta']],
          ['¿Qué quería el zorro?', 'Alcanzar la luna', ['Comer', 'Dormir']],
          [
            '¿Qué enseñanza deja?',
            'Disfrutar sin tener todo',
            ['Siempre ganar', 'No subir cerros'],
          ],
        ),
      ],
      P: [
        L(
          'El Salar de Uyuni es el desierto de sal más grande del mundo. Tiene más de 10 000 km². En época de lluvias se forma un espejo de agua que refleja el cielo. Recibe miles de turistas cada año.',
          [
            '¿Cuál es la idea principal?',
            'El Salar de Uyuni es único en el mundo',
            ['Los turistas gastan dinero', 'Llueve mucho en Bolivia'],
          ],
          [
            '¿Qué pasa en época de lluvias?',
            'Se forma un espejo de agua',
            ['Se seca', 'Se llena de árboles'],
          ],
          ['¿Qué tipo de texto es?', 'Informativo', ['Un poema', 'Una receta']],
        ),
        L(
          'Querida abuela: te escribo desde Santa Cruz. Aquí hace mucho calor y ya aprendí a nadar. Te extraño y espero verte en vacaciones. Un abrazo, Tania.',
          ['¿Qué tipo de texto es?', 'Una carta', ['Una noticia', 'Un afiche']],
          ['¿Quién escribe?', 'Tania', ['La abuela', 'Santa Cruz']],
          ['¿Qué siente Tania?', 'Extraña a su abuela', ['Está enojada', 'Tiene miedo']],
        ),
      ],
      L: [
        L(
          'Deberíamos tener más bibliotecas en los barrios. Leer mejora el vocabulario y la imaginación. Además, no todas las familias pueden comprar libros. Una biblioteca da a todos las mismas oportunidades.',
          [
            '¿Qué busca el texto?',
            'Convencer de tener más bibliotecas',
            ['Contar un cuento', 'Explicar una receta'],
          ],
          [
            '¿Qué razón da?',
            'No todas las familias pueden comprar libros',
            ['Las bibliotecas son bonitas', 'Los libros son pesados'],
          ],
          [
            '¿Las razones apoyan la idea?',
            'Sí, dan motivos claros',
            ['No, no dan ninguna razón', 'Hablan de otra cosa'],
          ],
        ),
        L(
          'Un afiche dice: «¡Ven a la feria del libro! Del 5 al 12 de agosto, en la plaza principal. Entrada libre». No dice el horario.',
          ['¿Qué tipo de texto es?', 'Un afiche', ['Una carta', 'Un cuento']],
          ['¿Qué información falta?', 'El horario', ['El lugar', 'Las fechas']],
          ['¿Cuánto cuesta entrar?', 'Es gratis', ['10 bolivianos', 'No dice']],
        ),
      ],
    },
  },
}

export const JUEGOS_MAS = {
  'mat-1-n-f1': 'Suma y quita',
  'mat-1-g-f0': 'Las figuras de mi casa',
  'mat-1-g-f1': '¿Cuál es más?',
  'mat-1-e-f0': 'Sigue el patrón',
  'mat-1-e-f1': 'Cuenta los dibujos',
  'mat-2-n-f1': 'Grupos y repartos',
  'mat-2-g-f0': 'Lados, esquinas y caras',
  'mat-2-g-f1': 'Mide con la regla',
  'mat-2-e-f1': 'Tablas y pictogramas',
  'cyl-1-co-f0': 'Escucha y haz',
  'cyl-1-cl-f0': 'Lee y responde',
  'cyl-1-go-f0': 'Mayúscula y punto',
  'cyl-2-co-f0': 'Escucha el relato',
  'cyl-2-go-f0': 'Comas y signos',
  'cyl-4-co-f0': 'Escucha y siente',
  'cyl-4-cl-f0': 'Lee, piensa y opina',
  'cyl-4-go-f0': 'Tildes y concordancia',
  'cyl-5-co-f0': '¿Hecho u opinión?',
  'cyl-5-cl-f0': 'Lee y relaciona',
  'cyl-5-go-f0': 'Palabras y acentos',
  'cyl-6-co-f0': '¿Qué quiere el mensaje?',
  'cyl-6-cl-f0': 'Analiza el texto',
  'cyl-6-go-f0': 'Escribe sin errores',
}
