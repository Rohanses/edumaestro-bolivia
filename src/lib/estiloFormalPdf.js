import { GRISES, paletaDe } from './paletaDocumentos.js'
import { alCambiarIdentidad } from './identidadInstitucional.js'

/**
 * El estilo formal de los PDF del Cuaderno (pedido del usuario, 09-11-2026:
 * «más bonito y formal, no igual que los packs pero con ese atractivo visual»).
 *
 * Mismo lenguaje que el PDC y la portada del Cuaderno (PR #111): títulos con
 * serifa sobre doble raya, cabeceras de tabla en gris claro y nada de bandas
 * llenas de color. Las bandas azules con letra blanca gastaban tóner y en la
 * fotocopia salían como un manchón gris donde no se leía el título; el gris
 * claro con una barra fina a la izquierda se ve elegante en color y en B/N.
 *
 * Blanco y negro o a color: ver `paletaDocumentos.js`.
 *
 * Todo con las fuentes estándar de jsPDF (Times y Helvetica en WinAnsi): nada
 * de emojis ni flechas.
 */
// Los arreglos se cambian EN SU LUGAR al elegir blanco y negro o color: los
// generadores guardan referencias a ellos (COLOR.cabecera = FORMAL.cabecera, la
// cabecera de autoTable…) y así todos ven la paleta vigente sin tocar cada uno.
export const FORMAL = Object.fromEntries(Object.entries(GRISES).map(([k, v]) => [k, [...v]]))

/** Pone la paleta de esta identidad (o los grises, sin ella). */
export function fijarPaleta(identidad) {
  const p = paletaDe(identidad)
  for (const k of Object.keys(FORMAL)) FORMAL[k].splice(0, 3, ...p[k])
}

// La paleta sigue a la identidad cargada: el Cuaderno la pide al abrirse y el
// Perfil la avisa al guardar.
alCambiarIdentidad(fijarPaleta)

/** Cabecera de autoTable: gris claro, letra negra, bordes grises finos. */
export const CABECERA_TABLA = {
  fillColor: FORMAL.cabecera,
  textColor: FORMAL.texto,
  fontStyle: 'bold',
  lineColor: FORMAL.linea,
  lineWidth: 0.15,
}

/** Bordes de las celdas del cuerpo, a juego con la cabecera. */
export const CELDAS_FORMALES = { lineColor: FORMAL.linea, lineWidth: 0.15, textColor: FORMAL.texto }

/** Un rombo chico relleno, el adorno de los títulos. */
function rombo(doc, cx, cy, r) {
  doc.triangle(cx - r, cy, cx, cy - r, cx + r, cy, 'F')
  doc.triangle(cx - r, cy, cx, cy + r, cx + r, cy, 'F')
}

/**
 * Raya doble con un rombo al centro: separa el título del contenido. Las dos
 * rayas se cortan alrededor del rombo para que no lo atraviesen.
 */
export function rayaConRombo(doc, x1, x2, y) {
  const cx = (x1 + x2) / 2
  doc.setDrawColor(...FORMAL.tinta)
  doc.setFillColor(...FORMAL.adorno)
  doc.setLineWidth(0.45)
  doc.line(x1, y, cx - 3, y)
  doc.line(cx + 3, y, x2, y)
  doc.setLineWidth(0.15)
  doc.line(x1, y + 0.8, cx - 3, y + 0.8)
  doc.line(cx + 3, y + 0.8, x2, y + 0.8)
  rombo(doc, cx, y + 0.4, 1.3)
}

/**
 * El título del documento: serifa en negrita y espaciada, centrado, sobre la
 * raya con rombo; el subtítulo va debajo, en cursiva. Devuelve la «y» donde
 * sigue el contenido.
 */
export function tituloFormal(doc, texto, { y, x1, x2, subtitulo = '', tam = 14 }) {
  const ancho = doc.internal.pageSize.getWidth()
  const a = x1 ?? 14
  const b = x2 ?? ancho - a
  const cx = (a + b) / 2
  doc.setFont('times', 'bold')
  doc.setTextColor(...FORMAL.tinta)
  let t = tam
  doc.setFontSize(t)
  const espacio = 0.6
  const medir = () => doc.getTextWidth(texto) + espacio * Math.max(0, texto.length - 1)
  while (t > 9 && medir() > b - a) doc.setFontSize((t -= 0.5))
  // jsPDF no cuenta el espaciado al centrar: se centra a mano con el ancho real.
  doc.text(texto, cx - medir() / 2, y + t * 0.3, { charSpace: espacio })
  let sigue = y + t * 0.3 + 2.6
  rayaConRombo(doc, a, b, sigue)
  sigue += 2.6
  if (subtitulo) {
    doc.setFont('times', 'italic')
    doc.setFontSize(10)
    doc.setTextColor(...FORMAL.suave)
    const ls = doc.splitTextToSize(subtitulo, b - a)
    doc.text(ls, cx, sigue + 3.2, { align: 'center' })
    sigue += 3.2 + ls.length * 4.2
  }
  return sigue + 1
}

/**
 * El rótulo de una sección: franja gris muy clara con una barra oscura a la
 * izquierda y el texto con serifa. Ocupa el mismo alto que las bandas azules
 * de antes para no correr el resto de la hoja. `y` es la línea base del texto,
 * como en las bandas que reemplaza.
 */
export function seccionFormal(doc, texto, { x, y, ancho, alto = 7, tam = 11 }) {
  const arriba = y - alto * 0.66
  doc.setFillColor(...FORMAL.fondo)
  doc.setDrawColor(...FORMAL.linea)
  doc.setLineWidth(0.15)
  doc.rect(x, arriba, ancho, alto, 'FD')
  doc.setFillColor(...FORMAL.acento)
  doc.rect(x, arriba, 1.6, alto, 'F')
  doc.setFont('times', 'bold')
  doc.setFontSize(tam)
  doc.setTextColor(...FORMAL.tinta)
  const ls = doc.splitTextToSize(texto, ancho - 6)
  doc.text(ls[0] ?? '', x + 4, y)
}

/**
 * Un recuadro de aviso o mensaje: esquinas redondeadas, fondo gris muy claro y
 * borde fino. Reemplaza los recuadros verdes, amarillos y azules.
 */
export function cajaFormal(doc, x, y, ancho, alto, { fondo = FORMAL.fondo } = {}) {
  doc.setFillColor(...fondo)
  doc.setDrawColor(...FORMAL.linea)
  doc.setLineWidth(0.25)
  doc.roundedRect(x, y, ancho, alto, 1.8, 1.8, 'FD')
}

/**
 * El pie de cada hoja: raya fina y, centrado en cursiva, el texto con «Hoja n
 * de N». Se llama al final, con todas las hojas ya hechas.
 */
export function pieFormal(doc, texto = '', { margen = 14 } = {}) {
  const total = doc.getNumberOfPages()
  for (let p = 1; p <= total; p += 1) {
    doc.setPage(p)
    const w = doc.internal.pageSize.getWidth()
    const h = doc.internal.pageSize.getHeight()
    doc.setDrawColor(...FORMAL.linea)
    doc.setLineWidth(0.15)
    doc.line(margen, h - 9, w - margen, h - 9)
    doc.setFont('times', 'italic')
    doc.setFontSize(7.5)
    doc.setTextColor(...FORMAL.suave)
    const hoja = total > 1 ? `Hoja ${p} de ${total}` : ''
    doc.text([texto, hoja].filter(Boolean).join('  ·  '), w / 2, h - 5.5, { align: 'center' })
  }
}
