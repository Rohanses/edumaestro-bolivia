/**
 * Monedas y billetes de Bolivia dibujados para los juegos.
 *
 * Antes la moneda era un circulito amarillo de 18 px con «20¢»: en el celular no se
 * entendía qué era, y el «¢» no lo usa nadie en Bolivia. Ahora cada moneda se dibuja
 * en SVG con su color (acero las de centavos y de 1 y 2 Bs, bimetálica la de 5 Bs),
 * el canto estriado, el número grande y la palabra CENTAVOS o BOLIVIANOS, y con su
 * tamaño real relativo (la de 10 centavos es la más chica). Los billetes usan los
 * mismos dibujos de la Tiendita del curso, para que el niño reconozca el mismo
 * dinero en todos los juegos.
 */

/** Diámetro real en mm (Banco Central de Bolivia): da el tamaño relativo del dibujo. */
const MM = { 10: 19, 20: 22, 50: 24, 100: 27, 200: 29, 500: 28 }

export const MONEDAS_CENTAVOS = [10, 20, 50, 100, 200, 500]
export const BILLETES_BS = [10, 20, 50, 100, 200]

/** «10 centavos», «1 boliviano», «5 bolivianos». */
export function nombreDinero(centavos) {
  if (centavos < 100) return `${centavos} centavos`
  const bs = centavos / 100
  return bs === 1 ? '1 boliviano' : `${bs} bolivianos`
}

const ACERO = ['#ffffff', '#dfe3e8', '#a9b1bb', '#6d7782']
const ORO = ['#fff6c4', '#f3cf5a', '#c9962a', '#8a6212']

/**
 * Una moneda boliviana. `centavos`: 10, 20, 50, 100 (Bs 1), 200 (Bs 2) o 500 (Bs 5).
 * `escala` achica el dibujo cuando hay muchas monedas juntas.
 */
export function monedaBo(centavos, { escala = 1 } = {}) {
  const mm = MM[centavos]
  if (!mm) throw new Error(`No hay moneda boliviana de ${centavos} centavos`)
  const px = Math.round(mm * 3.2 * escala)
  const bimetal = centavos === 500
  const id = `mbo${centavos}`
  const [c0, c1, c2, borde] = ACERO
  const numero = centavos < 100 ? String(centavos) : String(centavos / 100)
  const palabra = centavos < 100 ? 'CENTAVOS' : centavos === 100 ? 'BOLIVIANO' : 'BOLIVIANOS'
  // Canto estriado: rayitas cortas alrededor, como el borde de la moneda de verdad.
  let estrias = ''
  for (let k = 0; k < 72; k++) {
    const a = (k / 72) * 2 * Math.PI
    const x1 = 50 + 45.5 * Math.cos(a),
      y1 = 50 + 45.5 * Math.sin(a)
    const x2 = 50 + 48.5 * Math.cos(a),
      y2 = 50 + 48.5 * Math.sin(a)
    estrias += `M${x1.toFixed(1)} ${y1.toFixed(1)}L${x2.toFixed(1)} ${y2.toFixed(1)}`
  }
  const tinta = bimetal ? '#5a3d05' : '#2f3742'
  const centro = bimetal
    ? `<circle cx="50" cy="50" r="33" fill="url(#${id}o)" stroke="${ORO[3]}" stroke-width="1.2"/>`
    : `<circle cx="50" cy="50" r="36" fill="none" stroke="${borde}" stroke-width="1" opacity=".55"/>`
  const fuenteNum = numero.length > 1 ? 30 : 38
  return (
    `<svg class="moneda-bo" width="${px}" height="${px}" viewBox="0 0 100 100" role="img" aria-label="Moneda de ${nombreDinero(centavos)}">` +
    `<defs>` +
    `<radialGradient id="${id}a" cx="35%" cy="30%" r="80%"><stop offset="0" stop-color="${c0}"/><stop offset=".45" stop-color="${c1}"/><stop offset="1" stop-color="${c2}"/></radialGradient>` +
    (bimetal
      ? `<radialGradient id="${id}o" cx="35%" cy="30%" r="80%"><stop offset="0" stop-color="${ORO[0]}"/><stop offset=".5" stop-color="${ORO[1]}"/><stop offset="1" stop-color="${ORO[2]}"/></radialGradient>`
      : '') +
    `<path id="${id}t" d="M14 50A36 36 0 0 1 86 50"/>` +
    `</defs>` +
    `<circle cx="50" cy="51.5" r="48.5" fill="#000" opacity=".25"/>` +
    `<circle cx="50" cy="50" r="48.5" fill="url(#${id}a)" stroke="${borde}" stroke-width="1.5"/>` +
    `<path d="${estrias}" stroke="${borde}" stroke-width="1.1" opacity=".55"/>` +
    `<circle cx="50" cy="50" r="44.5" fill="none" stroke="#fff" stroke-width="1" opacity=".7"/>` +
    centro +
    (bimetal
      ? ''
      : `<text font-family="Arial, Helvetica, sans-serif" font-size="8" font-weight="700" fill="${tinta}" letter-spacing="1.5"><textPath href="#${id}t" startOffset="50%" text-anchor="middle">BOLIVIA</textPath></text>`) +
    `<text x="50" y="${bimetal ? 57 : 58}" text-anchor="middle" font-family="Arial Black, Arial, Helvetica, sans-serif" font-weight="900" font-size="${fuenteNum}" fill="${tinta}">${numero}</text>` +
    `<text x="50" y="${bimetal ? 70 : 72}" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-weight="700" font-size="${palabra.length > 8 ? 7 : 8}" fill="${tinta}" letter-spacing=".5">${palabra}</text>` +
    `<path d="M40 80l1.2 2.4 2.6.4-1.9 1.8.5 2.6-2.4-1.3-2.3 1.3.4-2.6-1.9-1.8 2.6-.4zM50 82l1.2 2.4 2.6.4-1.9 1.8.5 2.6-2.4-1.3-2.3 1.3.4-2.6-1.9-1.8 2.6-.4zM60 80l1.2 2.4 2.6.4-1.9 1.8.5 2.6-2.4-1.3-2.3 1.3.4-2.6-1.9-1.8 2.6-.4z" fill="${tinta}" opacity="${bimetal ? 0 : 0.55}"/>` +
    `<ellipse cx="36" cy="28" rx="14" ry="7" fill="#fff" opacity=".35" transform="rotate(-30 36 28)"/>` +
    `</svg>`
  )
}

/** Un billete boliviano (10, 20, 50, 100 o 200), con el dibujo de la Tiendita. */
export function billeteBo(bs, { escala = 1 } = {}) {
  if (!BILLETES_BS.includes(bs)) throw new Error(`No hay billete de ${bs} bolivianos`)
  const w = Math.round(118 * escala)
  return `<img class="billete-bo" src="/familia/tiendita/b${bs}.webp" width="${w}" height="${Math.round(w * 0.408)}" alt="Billete de ${bs} bolivianos">`
}

/**
 * Varias monedas y billetes juntos, ordenados de mayor a menor (así se cuenta).
 * `lista` en centavos: 1000 = billete de 10, 100 = moneda de 1 Bs…
 */
export function dineroBo(lista) {
  const n = lista.length
  const escala = n > 12 ? 0.55 : n > 6 ? 0.7 : 0.85
  const partes = [...lista]
    .sort((a, b) => b - a)
    .map((c) =>
      c >= 1000 ? billeteBo(c / 100, { escala: escala + 0.1 }) : monedaBo(c, { escala }),
    )
  return `<div class="visual dinero-bo">${partes.join('')}</div>`
}
