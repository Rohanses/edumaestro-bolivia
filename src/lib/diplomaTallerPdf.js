import { jsPDF } from 'jspdf'
import { GREAT_VIBES_TTF } from './fuenteGreatVibes.js'

/**
 * Diploma por nivel de un taller (dueño, 12-12-2026: ideas para que las familias
 * vuelvan). Sale al terminar todas las lecciones de un nivel, la práctica
 * incluida. Como el de «¡Terminé la Primaria!» es un reconocimiento de la
 * familia, no del colegio: lo dice al pie.
 *
 * El marco se dibuja aquí (verde del Espacio familia y dorado) y la portada del
 * taller va arriba si la pantalla la pudo convertir a JPEG; sin ella sale igual.
 */
const VERDE = [27, 77, 54]
const ORO = [176, 135, 49]
const GRIS = [90, 100, 115]
const FECHA = new Intl.DateTimeFormat('es-BO', { day: 'numeric', month: 'long', year: 'numeric' })

export function diplomaTallerPdf({
  apodo,
  taller,
  nivel,
  cursos,
  insignias = 0,
  fecha = new Date(),
  imagen = null,
}) {
  const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'letter' })
  const W = doc.internal.pageSize.getWidth()
  const H = doc.internal.pageSize.getHeight()
  const cx = W / 2

  doc.setDrawColor(...ORO)
  doc.setLineWidth(2.4)
  doc.roundedRect(9, 9, W - 18, H - 18, 7, 7)
  doc.setDrawColor(...VERDE)
  doc.setLineWidth(0.9)
  doc.roundedRect(14, 14, W - 28, H - 28, 5, 5)

  let y = 62
  if (imagen) {
    // Banda con la portada del taller (16:9 recortada a una franja).
    doc.addImage(imagen, 'JPEG', cx - 45, 20, 90, 50.6, 'portada', 'FAST')
    y = 80
  }
  doc.setTextColor(...VERDE)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(imagen ? 30 : 40)
  doc.text('DIPLOMA', cx, y, { align: 'center' })
  doc.setFontSize(15)
  doc.text(`Taller «${taller}» · ${nivel}`, cx, y + 10, { align: 'center' })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(11)
  doc.setTextColor(...GRIS)
  doc.text(cursos, cx, y + 17, { align: 'center' })
  doc.text('Este reconocimiento es para', cx, y + 28, { align: 'center' })

  doc.addFileToVFS('GreatVibes.ttf', GREAT_VIBES_TTF)
  doc.addFont('GreatVibes.ttf', 'GreatVibes', 'normal')
  doc.setFont('GreatVibes', 'normal')
  doc.setTextColor(...ORO)
  const nombre = String(apodo ?? '').trim() || 'nuestro campeón'
  let tam = 46
  doc.setFontSize(tam)
  while (tam > 24 && doc.getTextWidth(nombre) > 170) doc.setFontSize((tam -= 2))
  doc.text(nombre, cx, y + 46, { align: 'center' })
  doc.setDrawColor(...ORO)
  doc.setLineWidth(0.4)
  doc.line(cx - 70, y + 50, cx + 70, y + 50)

  doc.setFont('helvetica', 'normal')
  doc.setFontSize(12)
  doc.setTextColor(...VERDE)
  doc.text('por terminar la teoría en la app y la práctica en vivo de este nivel.', cx, y + 60, {
    align: 'center',
  })
  if (insignias) {
    doc.setFont('helvetica', 'bold')
    doc.setTextColor(...ORO)
    doc.text(`Insignias de la ruta: ${insignias}`, cx, y + 68, { align: 'center' })
  }

  const yf = H - 34
  doc.setDrawColor(...GRIS)
  doc.setLineWidth(0.3)
  doc.line(55, yf, 125, yf)
  doc.line(W - 125, yf, W - 55, yf)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(10)
  doc.setTextColor(...GRIS)
  doc.text('Mamá, papá o quien le acompañó', 90, yf + 6, { align: 'center' })
  doc.setTextColor(...VERDE)
  doc.setFontSize(11)
  doc.text(FECHA.format(fecha), W - 90, yf - 2, { align: 'center' })
  doc.setFontSize(10)
  doc.setTextColor(...GRIS)
  doc.text('Fecha', W - 90, yf + 6, { align: 'center' })
  doc.setFontSize(8)
  doc.text('PDCFast · Espacio familia · Reconocimiento familiar', cx, H - 18, { align: 'center' })
  return doc
}

export const nombreArchivoDiplomaTaller = (apodo, taller, n) =>
  `Diploma-${taller}-Nivel-${n}-${apodo || 'familia'}`
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^A-Za-z0-9]+/g, '-')
    .replace(/^-|-$/g, '') + '.pdf'

/** La portada (webp) como JPEG para jsPDF, con el canvas del navegador; null si no se puede. */
export async function portadaJpeg(url) {
  try {
    const img = new Image()
    img.src = url
    await img.decode()
    const c = document.createElement('canvas')
    c.width = 640
    c.height = 360
    c.getContext('2d').drawImage(img, 0, 0, c.width, c.height)
    return c.toDataURL('image/jpeg', 0.85)
  } catch {
    return null
  }
}
