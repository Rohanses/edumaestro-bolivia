import { DOBLE, EN_BLANCO, homografia, juntarCifras, leerQRHoja } from './hojaRespuestas.js'

/**
 * Leer una hoja de burbujas en una foto o en un cuadro de la cámara.
 *
 * POR QUÉ ASÍ, Y NO CON UNA BIBLIOTECA. OpenCV para el navegador pesa ~8 MB y
 * la mayoría de los maestros entra con datos móviles desde un Android modesto.
 * Leer NUESTRA hoja no necesita visión artificial general: la hoja trae cuatro
 * cuadrados negros macizos en las esquinas y se sabe dónde está cada burbuja
 * respecto de ellos (hojaRespuestas.js). Entonces basta con:
 *
 *   1. separar tinta de papel comparando cada píxel con el brillo de SU zona
 *      (no con un umbral fijo: en el aula hay una ventana de un lado y sombra
 *      del otro);
 *   2. encontrar las manchas oscuras, macizas y casi cuadradas: son las marcas.
 *      Una burbuja rellena es redonda (llena ~78 % de su caja) y más chica; los
 *      cuadros del QR son huecos o diminutos;
 *   3. con las cuatro marcas, calcular la perspectiva y medir cuán oscuro está
 *      el centro de cada burbuja respecto del papel que la rodea.
 *
 * Todo es aritmética sobre los píxeles: corre en el teléfono, sin internet y
 * sin mandar la foto de nadie a ningún servidor.
 */

/** Cuán oscura tiene que estar una burbuja para contar como rellena (0 a 1). */
export const UMBRAL_RELLENA = 0.35
/**
 * Cuánto más oscura que la siguiente tiene que estar la elegida cuando hay dos
 * marcadas. Cubre la burbuja mal borrada: el estudiante cambió de idea, borró y
 * quedó un gris. Si las dos están parecidas, es doble y no se adivina.
 */
const VENTAJA_SOBRE_BORRON = 0.25
/** Más cerca que esto del umbral, la burbuja se lee pero se pide revisarla. */
const MARGEN_DUDA = 0.07

/**
 * El umbral de ESTA hoja (06-11-2026). Idea tomada de OMRChecker (MIT): en vez
 * de un número fijo, mirar todas las burbujas de la hoja juntas. Las vacías
 * quedan amontonadas abajo y las rellenas arriba; el corte va en el salto más
 * grande entre las dos. Así una hoja hecha con lápiz suave (rellenas ~0.25)
 * se lee igual que una con lapicero (~0.6). Si no hay un salto claro (hoja en
 * blanco, todas iguales), se usa UMBRAL_RELLENA.
 */
export function umbralDeLaHoja(oscuridad) {
  const todas = oscuridad
    .flat()
    .filter((o) => Number.isFinite(o))
    .sort((a, b) => a - b)
  let mejor = { salto: 0, corte: UMBRAL_RELLENA }
  for (let i = 1; i < todas.length; i++) {
    const [a, b] = [todas[i - 1], todas[i]]
    const corte = (a + b) / 2
    if (corte < 0.08 || corte > 0.5) continue
    if (b - a > mejor.salto) mejor = { salto: b - a, corte }
  }
  return mejor.salto >= 0.1 ? Math.min(0.45, Math.max(0.12, mejor.corte)) : UMBRAL_RELLENA
}
const LADO_PROCESO = 1000

/** De RGBA a gris, achicando si hace falta: la foto entera de un Android son 12 Mpx. */
export function aGris({ data, width, height }) {
  const paso = Math.max(1, Math.ceil(Math.max(width, height) / LADO_PROCESO))
  const ancho = Math.floor(width / paso)
  const alto = Math.floor(height / paso)
  const gris = new Float32Array(ancho * alto)
  for (let y = 0; y < alto; y++) {
    for (let x = 0; x < ancho; x++) {
      let suma = 0
      for (let dy = 0; dy < paso; dy++) {
        for (let dx = 0; dx < paso; dx++) {
          const i = ((y * paso + dy) * width + x * paso + dx) * 4
          suma += 0.299 * data[i] + 0.587 * data[i + 1] + 0.114 * data[i + 2]
        }
      }
      gris[y * ancho + x] = suma / (paso * paso)
    }
  }
  return { gris, ancho, alto }
}

/** Imagen integral: el promedio de cualquier rectángulo en tiempo constante. */
function integral({ gris, ancho, alto }) {
  const s = new Float64Array((ancho + 1) * (alto + 1))
  for (let y = 0; y < alto; y++) {
    let fila = 0
    for (let x = 0; x < ancho; x++) {
      fila += gris[y * ancho + x]
      s[(y + 1) * (ancho + 1) + x + 1] = s[y * (ancho + 1) + x + 1] + fila
    }
  }
  return (x0, y0, x1, y1) => {
    const a = Math.max(0, Math.min(ancho, Math.floor(x0)))
    const b = Math.max(0, Math.min(alto, Math.floor(y0)))
    const c = Math.max(0, Math.min(ancho, Math.ceil(x1)))
    const d = Math.max(0, Math.min(alto, Math.ceil(y1)))
    const area = (c - a) * (d - b)
    if (area <= 0) return 0
    const W = ancho + 1
    return (s[d * W + c] - s[b * W + c] - s[d * W + a] + s[b * W + a]) / area
  }
}

/**
 * Las manchas de tinta que pueden ser marcas de esquina, con su centro. Se
 * recorren por componentes conexas (pila, no recursión: una mancha grande
 * desbordaría la pila del navegador).
 */
export function buscarMarcas(imagen, promedio = integral(imagen)) {
  const { gris, ancho, alto } = imagen
  const ventana = Math.max(15, Math.round(ancho / 12))
  const tinta = new Uint8Array(ancho * alto)
  for (let y = 0; y < alto; y++) {
    for (let x = 0; x < ancho; x++) {
      const zona = promedio(x - ventana, y - ventana, x + ventana, y + ventana)
      tinta[y * ancho + x] = gris[y * ancho + x] < zona * 0.7 ? 1 : 0
    }
  }

  const visto = new Uint8Array(ancho * alto)
  const pila = new Int32Array(ancho * alto)
  const minimo = Math.max(16, (ancho / 90) ** 2)
  const maximo = (ancho / 6) ** 2
  const manchas = []
  for (let inicio = 0; inicio < tinta.length; inicio++) {
    if (!tinta[inicio] || visto[inicio]) continue
    let tope = 0
    pila[tope++] = inicio
    visto[inicio] = 1
    let area = 0,
      sx = 0,
      sy = 0,
      x0 = ancho,
      y0 = alto,
      x1 = 0,
      y1 = 0
    while (tope) {
      const p = pila[--tope]
      const x = p % ancho
      const y = (p - x) / ancho
      area++
      sx += x
      sy += y
      if (x < x0) x0 = x
      if (x > x1) x1 = x
      if (y < y0) y0 = y
      if (y > y1) y1 = y
      for (const q of [p - 1, p + 1, p - ancho, p + ancho]) {
        if (q < 0 || q >= tinta.length || visto[q] || !tinta[q]) continue
        if ((q === p - 1 || q === p + 1) && Math.floor(q / ancho) !== y) continue
        visto[q] = 1
        pila[tope++] = q
      }
    }
    const w = x1 - x0 + 1
    const h = y1 - y0 + 1
    const llenado = area / (w * h)
    const proporcion = w / h
    if (area < minimo || area > maximo) continue
    if (llenado < 0.8 || proporcion < 0.6 || proporcion > 1.65) continue
    manchas.push({ x: sx / area, y: sy / area, area })
  }
  return manchas
}

/**
 * De las manchas candidatas, las cuatro esquinas. Se queda con las grandes (una
 * burbuja rellena muy cuadrada no debe colarse) y elige, para cada esquina de
 * la foto, la que está más hacia ella.
 */
/** Las manchas del tamaño de una marca de esquina (las demás son ruido o burbujas). */
const marcasGrandes = (manchas) => {
  const mayor = Math.max(...manchas.map((m) => m.area))
  return manchas.filter((m) => m.area >= mayor * 0.35)
}

export function elegirEsquinas(manchas) {
  if (manchas.length < 4) return null
  const grandes = marcasGrandes(manchas)
  if (grandes.length < 4) return null
  const hacia = [
    (m) => -m.x - m.y, // arriba-izquierda
    (m) => m.x - m.y, // arriba-derecha
    (m) => -m.x + m.y, // abajo-izquierda
    (m) => m.x + m.y, // abajo-derecha
  ]
  const elegidas = hacia.map((f) => grandes.reduce((a, b) => (f(b) > f(a) ? b : a)))
  if (new Set(elegidas).size < 4) return null
  return elegidas
}

/**
 * Lee las burbujas de una hoja.
 *
 * @param imagen { data, width, height } (un ImageData o lo que se le parezca)
 * @param diseno lo que devuelve disenoHoja() para la prueba que se está leyendo
 * @returns { respuestas, oscuridad, esquinas } o `null` si no se ven las cuatro
 *          marcas (la hoja no está entera en la foto)
 */
export function leerHoja(imagen, diseno) {
  const reducida = aGris(imagen)
  const promedio = integral(reducida)
  const manchas = buscarMarcas(reducida, promedio)
  // Dos medias hojas en la misma foto (la carta sin cortar): las esquinas se
  // mezclarían entre las dos y saldría una nota equivocada SIN avisar. Probado
  // el 06-11-2026 con la hoja real: leía 0 de 20. Mejor pedir que la corten.
  if (manchas.length >= 4 && marcasGrandes(manchas).length >= 6) return { varias: true }
  const esquinas = elegirEsquinas(manchas)
  if (!esquinas) return null

  // ¿Las cuatro forman la hoja que esperamos? La proporción alto/ancho del
  // cuadrilátero tiene que parecerse a la del diseño: si se ve sólo la mitad de
  // una hoja de carta, las «esquinas» de abajo son otra cosa.
  const [ai, ad, bi, bd] = esquinas
  const dist = (p, q) => Math.hypot(p.x - q.x, p.y - q.y)
  const anchoFoto = (dist(ai, ad) + dist(bi, bd)) / 2
  const altoFoto = (dist(ai, bi) + dist(ad, bd)) / 2
  const [mai, mad, mbi] = diseno.marcas
  const esperada = (mbi.y - mai.y) / (mad.x - mai.x)
  const vista = altoFoto / anchoFoto
  if (vista < esperada * 0.6 || vista > esperada * 1.6) return null

  const aFoto = homografia(diseno.marcas, esquinas)
  const escala = anchoFoto / (mad.x - mai.x) // píxeles por milímetro, en promedio

  // Las cifras de las respuestas numéricas se leen como una fila más de 10
  // burbujas; después juntarCifras arma el número de cada pregunta.
  const oscuridad = [...diseno.preguntas, ...(diseno.cifras ?? [])].map((p) =>
    p.burbujas.map((b) => {
      const c = aFoto(b.x, b.y)
      const r = Math.max(1, b.r * escala * 0.55)
      const centro = promedio(c.x - r, c.y - r, c.x + r, c.y + r)
      const papel = promedio(c.x - r * 6, c.y - r * 4, c.x + r * 6, c.y + r * 4)
      return papel > 0 ? Math.max(0, 1 - centro / papel) : 0
    }),
  )

  const umbral = umbralDeLaHoja(oscuridad)
  // Las preguntas que conviene mirar a mano: una burbuja cerca del umbral
  // (marca muy suave o mal borrada) o dos marcadas. Se leen igual; sólo se avisa.
  const dudosas = []
  const respuestas = oscuridad.map((fila, n) => {
    const orden = fila.map((o, i) => ({ o, i })).sort((a, b) => b.o - a.o)
    const [primera, segunda] = orden
    const cerca = (x) => x && Math.abs(x.o - umbral) < MARGEN_DUDA
    // También si hay una segunda marca, aunque la primera gane: quedó un borrón.
    if (cerca(primera) || cerca(segunda) || (segunda && segunda.o >= umbral)) dudosas.push(n)
    if (!primera || primera.o < umbral) return EN_BLANCO
    if (segunda && segunda.o >= umbral && primera.o - segunda.o < VENTAJA_SOBRE_BORRON) return DOBLE
    return primera.i
  })

  return { ...juntarCifras(diseno, respuestas, dudosas), oscuridad, esquinas, umbral }
}

/**
 * Dónde cae el recuadro del QR en la foto (por las cuatro marcas) y sus píxeles
 * a resolución completa, con `margen` milímetros alrededor.
 */
function recorteDelQR(imagen, diseno, lectura, margen) {
  const paso = Math.max(1, Math.ceil(Math.max(imagen.width, imagen.height) / LADO_PROCESO))
  const enFoto = lectura.esquinas.map((e) => ({
    x: e.x * paso + paso / 2,
    y: e.y * paso + paso / 2,
  }))
  const aFoto = homografia(diseno.marcas, enFoto)
  const { x, y, lado } = diseno.qr
  const puntos = [
    aFoto(x - margen, y - margen),
    aFoto(x + lado + margen, y - margen),
    aFoto(x - margen, y + lado + margen),
    aFoto(x + lado + margen, y + lado + margen),
  ]
  const x0 = Math.max(0, Math.floor(Math.min(...puntos.map((p) => p.x))))
  const y0 = Math.max(0, Math.floor(Math.min(...puntos.map((p) => p.y))))
  const x1 = Math.min(imagen.width, Math.ceil(Math.max(...puntos.map((p) => p.x))))
  const y1 = Math.min(imagen.height, Math.ceil(Math.max(...puntos.map((p) => p.y))))
  if (x1 - x0 <= 20 || y1 - y0 <= 20) return { enFoto, recorte: null }
  const w = x1 - x0
  const h = y1 - y0
  const data = new Uint8ClampedArray(w * h * 4)
  for (let fila = 0; fila < h; fila++) {
    const desde = ((y0 + fila) * imagen.width + x0) * 4
    data.set(imagen.data.subarray(desde, desde + w * 4), fila * w * 4)
  }
  return { enFoto, recorte: { data, width: w, height: h } }
}

/**
 * La hoja entera: las burbujas y el QR que dice de quién es. El QR se busca
 * SÓLO en su recuadro (que ya se sabe dónde cae, por las marcas) y a resolución
 * completa: en la foto entera, el QR de una hoja a un brazo de distancia son
 * pocos píxeles y jsQR no lo encuentra.
 *
 * @param jsQR la función de la biblioteca `jsqr` (se carga aparte, al abrir la cámara)
 * @returns { respuestas, texto, esquinas } o null si no se ven las marcas
 */
export function leerHojaCompleta(imagen, diseno, jsQR) {
  const lectura = leerHoja(imagen, diseno)
  if (!lectura || lectura.varias) return lectura
  const { enFoto, recorte } = recorteDelQR(imagen, diseno, lectura, 4)
  const texto = recorte
    ? (jsQR(recorte.data, recorte.width, recorte.height, { inversionAttempts: 'dontInvert' })?.data ?? null)
    : null
  return { respuestas: lectura.respuestas, dudosas: lectura.dudosas, texto, esquinas: enFoto }
}

/**
 * Igual que leerHojaCompleta, pero el QR lo lee el lector de lectorCodigos.js
 * (ZXing, 10-11-2026). El recuadro va con más margen (10 mm): ZXing necesita el
 * borde blanco del QR y, si las marcas se estimaron un poco corridas, el QR
 * entra igual. Si el recuadro no trae un QR de hoja, se intenta con el cuadro
 * entero: la mitad de las fallas de jsQR eran un recorte demasiado justo.
 *
 * @param leerCodigos (imagen) => Promise<[{ texto }]>
 */
export async function leerHojaConLector(imagen, diseno, leerCodigos) {
  const lectura = leerHoja(imagen, diseno)
  if (!lectura || lectura.varias) return lectura
  const { enFoto, recorte } = recorteDelQR(imagen, diseno, lectura, 10)
  const deHoja = (codigos) => codigos.map((c) => c.texto).find((t) => leerQRHoja(t)) ?? null
  let texto = recorte ? deHoja(await leerCodigos(recorte)) : null
  if (!texto) {
    const entera = { data: new Uint8ClampedArray(imagen.data), width: imagen.width, height: imagen.height }
    texto = deHoja(await leerCodigos(entera))
  }
  return { respuestas: lectura.respuestas, dudosas: lectura.dudosas, texto, esquinas: enFoto }
}
