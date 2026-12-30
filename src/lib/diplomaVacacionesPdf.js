import { jsPDF } from 'jspdf'
import { GREAT_VIBES_TTF } from './fuenteGreatVibes.js'

/**
 * Diploma del Reto de vacaciones (dueño, 30-12-2026): se gana con 15 de los
 * 20 días. Es un reconocimiento de la familia, no un documento del colegio:
 * por eso dice «CHISPAS · Reconocimiento familiar» al pie. Dibujado aquí, sin
 * fondo de Canva, para que salga igual sin conexión.
 */
const MORADO = [69, 40, 184]
const ORO = [196, 146, 40]
const TINTA = [36, 26, 77]
const FECHA = new Intl.DateTimeFormat('es-BO', { day: 'numeric', month: 'long', year: 'numeric' })

export function diplomaVacacionesPdf({ apodo, dias, curso, fecha = new Date() }) {
  const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'letter' })
  const W = doc.internal.pageSize.getWidth()
  const H = doc.internal.pageSize.getHeight()

  doc.setFillColor(239, 233, 255)
  doc.rect(0, 0, W, H, 'F')
  doc.setFillColor(255, 255, 255)
  doc.roundedRect(14, 14, W - 28, H - 28, 10, 10, 'F')
  doc.setDrawColor(...MORADO)
  doc.setLineWidth(1.6)
  doc.roundedRect(14, 14, W - 28, H - 28, 10, 10)
  doc.setDrawColor(...ORO)
  doc.setLineWidth(0.6)
  doc.roundedRect(19, 19, W - 38, H - 38, 8, 8)

  doc.setTextColor(...MORADO)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(40)
  doc.text('DIPLOMA', W / 2, 52, { align: 'center' })
  doc.setFontSize(20)
  doc.text('Reto de vacaciones 2027', W / 2, 66, { align: 'center' })

  doc.setFont('helvetica', 'normal')
  doc.setTextColor(...TINTA)
  doc.setFontSize(13)
  doc.text('Este reconocimiento es para', W / 2, 88, { align: 'center' })

  doc.addFileToVFS('GreatVibes.ttf', GREAT_VIBES_TTF)
  doc.addFont('GreatVibes.ttf', 'GreatVibes', 'normal')
  doc.setFont('GreatVibes', 'normal')
  doc.setTextColor(...ORO)
  const nombre = String(apodo ?? '').trim() || 'nuestro campeón'
  let tam = 54
  doc.setFontSize(tam)
  while (tam > 26 && doc.getTextWidth(nombre) > W - 90) doc.setFontSize((tam -= 2))
  doc.text(nombre, W / 2, 116, { align: 'center' })
  doc.setDrawColor(...ORO)
  doc.line(W / 2 - 70, 122, W / 2 + 70, 122)

  doc.setFont('helvetica', 'normal')
  doc.setTextColor(...TINTA)
  doc.setFontSize(13)
  doc.text(
    [
      `por jugar ${dias} días del Reto de vacaciones en enero,`,
      `repasando ${curso} con 10 minutos al día en familia.`,
    ],
    W / 2,
    140,
    { align: 'center' },
  )

  doc.setFontSize(11)
  doc.text(FECHA.format(fecha), W / 2, H - 40, { align: 'center' })
  doc.setTextColor(...MORADO)
  doc.setFont('helvetica', 'bold')
  doc.text('CHISPAS · Reconocimiento familiar', W / 2, H - 30, { align: 'center' })
  return doc
}

export const nombreDiplomaVacaciones = (apodo) =>
  `Diploma-Reto-de-vacaciones-${String(apodo ?? 'familia')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^A-Za-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')}.pdf`
