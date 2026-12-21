/**
 * Monedas y billetes de Bolivia dibujados para los juegos.
 *
 * Antes la moneda era un circulito amarillo de 18 px con «20¢»: en el celular no se
 * entendía qué era, y el «¢» no lo usa nadie en Bolivia. Ahora cada moneda es una
 * imagen 3D con el número grande y la palabra CENTAVOS o BOLIVIANOS, con su tamaño real
 * relativo (la de 10 centavos es la más chica). Los billetes son los de la Tiendita
 * del curso en 3D, para que el niño reconozca el mismo dinero en todos los juegos.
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

/**
 * Una moneda boliviana en 3D. `centavos`: 10, 20, 50, 100 (Bs 1), 200 (Bs 2) o 500 (Bs 5).
 * `escala` achica el dibujo cuando hay muchas monedas juntas.
 *
 * Las imágenes (public/familia/dinero/moneda-*.webp) están renderizadas en 3D: metal
 * con su brillo, canto estriado, número en relieve y sombra (dueño, 19-12-2026:
 * «quiero en 3D»). Acero las de centavos, 1 y 2 Bs; bimetálica la de 5 Bs.
 */
export function monedaBo(centavos, { escala = 1 } = {}) {
  const mm = MM[centavos]
  if (!mm) throw new Error(`No hay moneda boliviana de ${centavos} centavos`)
  const w = Math.round(mm * 3.6 * escala)
  return `<img class="moneda-bo" src="/familia/dinero/moneda-${centavos}.webp" width="${w}" height="${Math.round((w * 216) / 256)}" alt="Moneda de ${nombreDinero(centavos)}">`
}

/** Un billete boliviano (10, 20, 50, 100 o 200) en 3D, con el dibujo de la Tiendita. */
export function billeteBo(bs, { escala = 1 } = {}) {
  if (!BILLETES_BS.includes(bs)) throw new Error(`No hay billete de ${bs} bolivianos`)
  // Dueño, 21-12-2026: «agrandar el Bs 10». El valor va grande en el centro del
  // billete (scripts/dibujos-3d) y el billete se muestra más ancho.
  const w = Math.round(160 * escala)
  return `<img class="billete-bo" src="/familia/dinero/billete-${bs}.webp" width="${w}" height="${Math.round((w * 199) / 480)}" alt="Billete de ${bs} bolivianos">`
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
