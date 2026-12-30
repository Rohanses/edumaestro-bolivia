/**
 * Lo que comparten los moldes prácticos (Practica.jsx) y la Pinta de
 * JuegoCiencia.jsx: la voz, los tonos y los dibujos de las técnicas.
 */
export function decir(texto, lang = 'es-ES') {
  try {
    if (!('speechSynthesis' in window) || !texto) return
    window.speechSynthesis.cancel()
    const u = new SpeechSynthesisUtterance(String(texto))
    u.lang = lang
    u.rate = lang === 'es-ES' ? 0.9 : 0.75
    window.speechSynthesis.speak(u)
  } catch {
    // sin voz: el texto sigue en pantalla
  }
}

let audio = null
export function tono(freq, dur = 0.45, cuando = 0, tipo = 'triangle') {
  try {
    const AC = window.AudioContext || window.webkitAudioContext
    if (!AC) return
    audio ??= new AC()
    const t = audio.currentTime + cuando
    const o = audio.createOscillator()
    const g = audio.createGain()
    o.type = tipo
    o.frequency.value = freq
    g.gain.setValueAtTime(0.0001, t)
    g.gain.exponentialRampToValueAtTime(0.5, t + 0.02)
    g.gain.exponentialRampToValueAtTime(0.0001, t + dur)
    o.connect(g).connect(audio.destination)
    o.start(t)
    o.stop(t + dur + 0.05)
  } catch {
    // sin sonido: se ve igual
  }
}

// Guías punteadas para practicar (las pinta Pinta en JuegoCiencia.jsx).
export const GUIAS_TECNICA = {
  // Los diseños de los pueblos (tejidos, cerámica, petroglifos), 30-12-2026.
  greca: 'M20 150 H60 V110 H100 V70 H140 V110 H180 V150 H220 V110 H260 V70 H290',
  onda: 'M20 100 C60 40 100 40 140 100 S220 160 260 100',
  espiral:
    'M150 100 m0 0 a10 10 0 1 1 20 0 a20 20 0 1 1 -40 0 a30 30 0 1 1 60 0 a40 40 0 1 1 -80 0 a50 50 0 1 1 100 0',
  tramado: 'M80 30 H220 V170 H80 Z',
  puntillismo: 'M150 30 a70 70 0 1 0 0.1 0 Z',
  degradado: 'M20 60 H280 V140 H20 Z M72 60 V140 M124 60 V140 M176 60 V140 M228 60 V140',
  perspectiva: 'M10 80 H290 M150 80 L40 195 M150 80 L260 195 M150 80 L10 130 M150 80 L290 130',
  cubo: 'M90 70 L150 40 L220 70 L160 100 Z M90 70 V150 L160 180 V100 M160 180 L220 150 V70',
  esfera: 'M150 25 a75 75 0 1 0 0.1 0 Z M70 185 H230',
  textura:
    'M20 30 H140 V95 H20 Z M160 30 H280 V95 H160 Z M20 110 H140 V175 H20 Z M160 110 H280 V175 H160 Z',
  contorno:
    'M60 160 C60 80 110 40 150 40 C190 40 240 80 240 160 Z M110 100 a10 10 0 1 0 0.1 0 M190 100 a10 10 0 1 0 0.1 0',
  cuadricula:
    'M60 20 V180 M120 20 V180 M180 20 V180 M240 20 V180 M30 60 H270 M30 110 H270 M30 160 H270',
  mandala:
    'M150 100 m-80 0 a80 80 0 1 0 160 0 a80 80 0 1 0 -160 0 M150 100 m-50 0 a50 50 0 1 0 100 0 a50 50 0 1 0 -100 0 M150 100 m-20 0 a20 20 0 1 0 40 0 a20 20 0 1 0 -40 0 M150 20 V180 M70 100 H230',
}

// El ejemplo hecho, para mirar antes de practicar.
const lineas = (n, f) => Array.from({ length: n }, (_, i) => f(i)).join('')
export const DEMOS = {
  greca: `<path d="M20 150 H60 V110 H100 V70 H140 V110 H180 V150 H220 V110 H260 V70 H290" fill="none" stroke="#2d241e" stroke-width="6" stroke-linejoin="round"/><text x="150" y="192" text-anchor="middle">la greca escalonada</text>`,
  onda: `<path d="M20 100 C60 40 100 40 140 100 S220 160 260 100" fill="none" stroke="#2d241e" stroke-width="6" stroke-linejoin="round"/><text x="150" y="192" text-anchor="middle">la onda del río</text>`,
  espiral: `<path d="M150 100 m0 0 a10 10 0 1 1 20 0 a20 20 0 1 1 -40 0 a30 30 0 1 1 60 0 a40 40 0 1 1 -80 0 a50 50 0 1 1 100 0" fill="none" stroke="#2d241e" stroke-width="6" stroke-linejoin="round"/><text x="150" y="192" text-anchor="middle">la espiral</text>`,
  tramado: `<rect x="40" y="40" width="100" height="120" fill="none" stroke="#2d241e" stroke-width="3"/>${lineas(11, (i) => `<line x1="${40 + i * 10}" y1="40" x2="${40 + i * 10}" y2="160" stroke="#2d241e" stroke-width="2"/>`)}<rect x="170" y="40" width="100" height="120" fill="none" stroke="#2d241e" stroke-width="3"/>${lineas(11, (i) => `<line x1="${170 + i * 10}" y1="40" x2="${170 + i * 10}" y2="160" stroke="#2d241e" stroke-width="2"/><line x1="170" y1="${40 + i * 11}" x2="270" y2="${40 + i * 11}" stroke="#2d241e" stroke-width="2"/>`)}<text x="90" y="185" text-anchor="middle">tramado</text><text x="220" y="185" text-anchor="middle">tramado cruzado</text>`,
  puntillismo: `${lineas(140, (i) => {
    const a = (i * 137.5 * Math.PI) / 180
    const r = Math.sqrt(i / 140) * 70
    const x = 150 + Math.cos(a) * r
    const y = 95 + Math.sin(a) * r
    return x > 150 - r * 0.2 || i % 3 === 0
      ? `<circle cx="${x.toFixed(1)}" cy="${y.toFixed(1)}" r="2.6" fill="#2d241e"/>`
      : ''
  })}<text x="150" y="190" text-anchor="middle">más puntos = más oscuro</text>`,
  degradado: `${lineas(5, (i) => `<rect x="${20 + i * 52}" y="50" width="52" height="80" fill="${['#f2f2f2', '#c8c8c8', '#9a9a9a', '#666', '#2e2e2e'][i]}" stroke="#2d241e" stroke-width="2"/>`)}<text x="46" y="155" text-anchor="middle">claro</text><text x="254" y="155" text-anchor="middle">oscuro</text>`,
  perspectiva: `<line x1="10" y1="80" x2="290" y2="80" stroke="#2d241e" stroke-width="2"/><circle cx="150" cy="80" r="5" fill="#d62828"/><polygon points="150,80 60,195 240,195" fill="#bfa98a"/><line x1="150" y1="80" x2="10" y2="130" stroke="#2d241e" stroke-width="2"/><line x1="150" y1="80" x2="290" y2="130" stroke="#2d241e" stroke-width="2"/>${lineas(5, (i) => `<line x1="${150 - 18 * (i + 1)}" y1="${80 + 22 * (i + 1)}" x2="${150 + 18 * (i + 1)}" y2="${80 + 22 * (i + 1)}" stroke="#fff" stroke-width="3"/>`)}<text x="150" y="70" text-anchor="middle">punto de fuga</text>`,
  cubo: `<polygon points="90,70 150,40 220,70 160,100" fill="#eee" stroke="#2d241e" stroke-width="3"/><polygon points="90,70 160,100 160,180 90,150" fill="#9a9a9a" stroke="#2d241e" stroke-width="3"/><polygon points="160,100 220,70 220,150 160,180" fill="#555" stroke="#2d241e" stroke-width="3"/><text x="255" y="40">☀️</text>`,
  esfera: `<defs><radialGradient id="pr-esf" cx="35%" cy="30%" r="70%"><stop offset="0" stop-color="#fff"/><stop offset="0.6" stop-color="#999"/><stop offset="1" stop-color="#333"/></radialGradient></defs><ellipse cx="170" cy="182" rx="80" ry="12" fill="#bbb"/><circle cx="150" cy="100" r="75" fill="url(#pr-esf)" stroke="#2d241e" stroke-width="2"/><text x="40" y="35">☀️</text>`,
  textura: `<rect x="20" y="30" width="120" height="65" fill="none" stroke="#2d241e" stroke-width="2"/>${lineas(8, (i) => `<path d="M25 ${38 + i * 7} q10 -6 20 0 t20 0 t20 0 t20 0 t20 0" fill="none" stroke="#2d241e" stroke-width="1.5"/>`)}<rect x="160" y="30" width="120" height="65" fill="none" stroke="#2d241e" stroke-width="2"/>${lineas(30, (i) => `<circle cx="${168 + (i % 6) * 20}" cy="${38 + Math.floor(i / 6) * 12}" r="3" fill="#2d241e"/>`)}<rect x="20" y="110" width="120" height="65" fill="none" stroke="#2d241e" stroke-width="2"/>${lineas(12, (i) => `<line x1="${24 + i * 10}" y1="114" x2="${24 + i * 10 - 8}" y2="172" stroke="#2d241e" stroke-width="1.5"/>`)}<rect x="160" y="110" width="120" height="65" fill="none" stroke="#2d241e" stroke-width="2"/>${lineas(5, (i) => `<path d="M${168 + i * 22} 120 l8 10 l-8 10 l8 10 l-8 10" fill="none" stroke="#2d241e" stroke-width="2"/>`)}`,
  contorno: `<path d="M60 160 C60 80 110 40 150 40 C190 40 240 80 240 160 Z" fill="none" stroke="#2d241e" stroke-width="5"/><circle cx="110" cy="100" r="10" fill="#2d241e"/><circle cx="190" cy="100" r="10" fill="#2d241e"/><path d="M120 130 Q150 150 180 130" fill="none" stroke="#2d241e" stroke-width="4"/><text x="150" y="190" text-anchor="middle">línea segura, sin levantar el dedo</text>`,
  cuadricula: `${lineas(4, (i) => `<line x1="${60 + i * 60}" y1="20" x2="${60 + i * 60}" y2="180" stroke="#bbb" stroke-width="2"/>`)}${lineas(3, (i) => `<line x1="30" y1="${60 + i * 50}" x2="270" y2="${60 + i * 50}" stroke="#bbb" stroke-width="2"/>`)}<text x="150" y="130" text-anchor="middle" font-size="90">🦙</text><text x="150" y="196" text-anchor="middle">copia cuadro por cuadro</text>`,
  mandala: `${lineas(8, (i) => `<ellipse cx="150" cy="55" rx="14" ry="34" transform="rotate(${i * 45} 150 100)" fill="${['#d62828', '#f7c600', '#1d4e9e', '#43a047'][i % 4]}" stroke="#2d241e" stroke-width="2"/>`)}<circle cx="150" cy="100" r="18" fill="#fb8c00" stroke="#2d241e" stroke-width="2"/>`,
}

export const PALETAS = {
  grises: ['#e6e6e6', '#b3b3b3', '#808080', '#4d4d4d', '#1a1a1a'],
  calidos: ['#d62828', '#f77f00', '#fcbf49', '#e85d75', '#8c2f39'],
  frios: ['#1d4e9e', '#3a86ff', '#2a9d8f', '#7b2cbf', '#80ffdb'],
}
