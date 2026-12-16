import { jsPDF } from 'jspdf'
import { GREAT_VIBES_TTF } from './fuenteGreatVibes.js'

/**
 * Diploma «¡Terminé la Primaria!» (dueño, 18-11-2026): el regalo de 6.° al
 * superar el camino de una materia. Es un reconocimiento de la familia, para
 * colgar en la pared o llevar a la promoción. «Espacio familia» arriba y
 * «Reconocimiento familiar» al pie dicen que no es un documento del colegio.
 *
 * El dibujo se diseñó en Canva con el estilo que eligió el dueño (azul noche
 * y dorado de PDCFast, sello del rayo tricolor) y se exporta SIN los datos que
 * cambian: nombre, logros y fecha se escriben aquí encima. Así el fondo es uno
 * solo y no hay que volver a Canva por cada niño.
 *
 * Si el fondo no carga (sin conexión, o en pruebas) sale el diploma con un
 * marco dibujado: mejor un diploma sencillo que ninguno.
 */
export const URL_FONDO_DIPLOMA = '/familia/diploma/fondo-primaria.jpg'

// El diseño de Canva mide 1056 × 816 px = carta horizontal a 96 ppp.
const PX = 25.4 / 96
const AZUL = [18, 42, 75]
const ORO = [176, 135, 49]
const GRIS = [90, 100, 115]

const FECHA = new Intl.DateTimeFormat('es-BO', { day: 'numeric', month: 'long', year: 'numeric' })

/** Baja el fondo del diploma. Devuelve null si no se pudo: el PDF sale igual. */
export async function cargarFondoDiploma(url = URL_FONDO_DIPLOMA) {
  try {
    const r = await fetch(url)
    if (!r.ok) return null
    return new Uint8Array(await r.arrayBuffer())
  } catch {
    return null
  }
}

function marcoSencillo(doc, W, H) {
  doc.setDrawColor(...ORO)
  doc.setLineWidth(2.2)
  doc.roundedRect(10, 10, W - 20, H - 20, 6, 6)
  doc.setDrawColor(...AZUL)
  doc.setLineWidth(0.8)
  doc.roundedRect(15, 15, W - 30, H - 30, 4, 4)
  doc.setTextColor(...AZUL)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(48)
  doc.text('DIPLOMA', W / 2, 50, { align: 'center' })
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(20)
  doc.text('¡Terminé la Primaria!', W / 2, 66, { align: 'center' })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(13)
  doc.text('Este reconocimiento es para', W / 2, 92, { align: 'center' })
  doc.text(
    [
      'por practicar en casa, con su familia, los aprendizajes',
      'fundamentales de 6.° de Primaria de la Estrategia Nacional',
    ],
    W / 2,
    148,
    { align: 'center' },
  )
  doc.setDrawColor(...GRIS)
  doc.setLineWidth(0.3)
  doc.line(65, 177.3, 141, 177.3)
  doc.line(166.6, 177.3, 235.4, 177.3)
  doc.setFontSize(10)
  doc.text('Mamá, papá o quien le acompañó', 103, 183, { align: 'center' })
  doc.text('Fecha', 201, 183, { align: 'center' })
  doc.setFontSize(8)
  doc.text('PDCFast · Reconocimiento familiar', W / 2, H - 18, { align: 'center' })
}

/**
 * `logros`: [{ nombre: 'Matemática', hechos: 6, total: 6 }].
 * `monedas`: las que juntó en todo el año.
 * `fondo`: los bytes del JPG de Canva (`cargarFondoDiploma`), o null.
 */
export function diplomaPrimariaPdf({
  apodo,
  logros = [],
  monedas = 0,
  fecha = new Date(),
  fondo = null,
}) {
  const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'letter' })
  const W = doc.internal.pageSize.getWidth()
  const H = doc.internal.pageSize.getHeight()

  if (fondo) doc.addImage(fondo, 'JPEG', 0, 0, W, H, 'fondo', 'FAST')
  else marcoSencillo(doc, W, H)

  // Centro de la columna de texto del diseño (la cinta ocupa la izquierda).
  const cx = 531.8 * PX

  // Nombre en letra caligráfica, como en el diseño; se achica si es largo.
  doc.addFileToVFS('GreatVibes.ttf', GREAT_VIBES_TTF)
  doc.addFont('GreatVibes.ttf', 'GreatVibes', 'normal')
  doc.setFont('GreatVibes', 'normal')
  doc.setTextColor(...ORO)
  const nombre = String(apodo ?? '').trim() || 'nuestro campeón'
  let tam = 58
  doc.setFontSize(tam)
  const ancho = 640 * PX
  while (tam > 26 && doc.getTextWidth(nombre) > ancho) doc.setFontSize((tam -= 2))
  doc.text(nombre, cx, 488 * PX, { align: 'center' })
  doc.setDrawColor(...ORO)
  doc.setLineWidth(0.4)
  doc.line(cx - 72, 522 * PX, cx + 72, 522 * PX)

  // Lo que logró, en una línea dorada bajo la frase.
  const partes = [
    ...logros.map((l) => `${l.nombre}: ${l.hechos} de ${l.total}`),
    `${monedas} chispas`,
  ]
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(11)
  doc.setTextColor(...ORO)
  doc.text(partes.join('   ·   '), cx, 625 * PX, { align: 'center' })

  // Fecha sobre su línea de firma.
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(11)
  doc.setTextColor(...AZUL)
  doc.text(FECHA.format(fecha), 759.6 * PX, 662 * PX, { align: 'center' })

  return doc
}

export const nombreArchivoDiploma = (apodo) =>
  `Diploma-Termine-la-Primaria-${String(apodo ?? 'familia')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^A-Za-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')}.pdf`
