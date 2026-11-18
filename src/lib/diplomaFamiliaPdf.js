import { jsPDF } from 'jspdf'

/**
 * Diploma «¡Terminé la Primaria!» (dueño, 18-11-2026): el regalo de 6.° al
 * superar el camino de una materia. Es un reconocimiento de la familia, para
 * colgar en la pared o llevar a la promoción; lo dice abajo para que nadie lo
 * confunda con un documento del colegio.
 *
 * Helvetica de jsPDF: sin emojis (no están en WinAnsi). Los adornos son
 * figuras dibujadas, y el color va suave para que también salga bien en una
 * fotocopiadora en blanco y negro.
 */
const ORO = [214, 160, 40]
const VERDE = [46, 125, 50]
const TINTA = [40, 40, 40]
const GRIS = [110, 110, 110]

function estrella(doc, cx, cy, r, color) {
  const pts = []
  for (let i = 0; i < 10; i++) {
    const a = -Math.PI / 2 + (i * Math.PI) / 5
    const rr = i % 2 ? r * 0.45 : r
    pts.push([cx + rr * Math.cos(a), cy + rr * Math.sin(a)])
  }
  doc.setFillColor(...color)
  const tramos = pts.slice(1).map((p, i) => [p[0] - pts[i][0], p[1] - pts[i][1]])
  doc.lines(tramos, pts[0][0], pts[0][1], [1, 1], 'F', true)
}

const FECHA = new Intl.DateTimeFormat('es-BO', { day: 'numeric', month: 'long', year: 'numeric' })

/**
 * `logros`: [{ nombre: 'Matemática', hechos: 6, total: 6 }].
 * `monedas`: las que juntó en todo el año.
 */
export function diplomaPrimariaPdf({ apodo, logros = [], monedas = 0, fecha = new Date() }) {
  const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'a4' })
  const W = doc.internal.pageSize.getWidth()
  const H = doc.internal.pageSize.getHeight()
  const cx = W / 2

  // Marco doble
  doc.setDrawColor(...ORO)
  doc.setLineWidth(2.2)
  doc.roundedRect(10, 10, W - 20, H - 20, 6, 6)
  doc.setDrawColor(...VERDE)
  doc.setLineWidth(0.8)
  doc.roundedRect(15, 15, W - 30, H - 30, 4, 4)
  for (const [x, y] of [
    [24, 24],
    [W - 24, 24],
    [24, H - 24],
    [W - 24, H - 24],
  ])
    estrella(doc, x, y, 5, ORO)

  doc.setTextColor(...VERDE)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(16)
  doc.text('D I P L O M A', cx, 38, { align: 'center' })

  doc.setTextColor(...TINTA)
  doc.setFontSize(38)
  doc.text('¡Terminé la Primaria!', cx, 58, { align: 'center' })

  doc.setFont('helvetica', 'normal')
  doc.setFontSize(14)
  doc.setTextColor(...GRIS)
  doc.text('Este reconocimiento es para', cx, 76, { align: 'center' })

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(32)
  doc.setTextColor(...TINTA)
  const nombre = String(apodo ?? '').trim() || 'nuestro campeón'
  doc.text(nombre, cx, 94, { align: 'center' })
  doc.setDrawColor(...ORO)
  doc.setLineWidth(0.6)
  doc.line(cx - 70, 98, cx + 70, 98)

  doc.setFont('helvetica', 'normal')
  doc.setFontSize(13)
  doc.setTextColor(...TINTA)
  const frase = doc.splitTextToSize(
    'por practicar en casa, con su familia, los aprendizajes fundamentales de 6.° de Primaria de la Estrategia Nacional de Fortalecimiento de Logros de Aprendizaje.',
    W - 90,
  )
  doc.text(frase, cx, 110, { align: 'center' })

  // Lo que logró, en sellos redondos
  const sellos = [
    ...logros.map((l) => ({ arriba: `${l.hechos} de ${l.total}`, abajo: l.nombre })),
    { arriba: String(monedas), abajo: 'monedas' },
  ]
  const paso = 52
  let x = cx - ((sellos.length - 1) * paso) / 2
  for (const s of sellos) {
    doc.setFillColor(255, 248, 225)
    doc.setDrawColor(...ORO)
    doc.setLineWidth(1)
    doc.circle(x, 140, 15, 'FD')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(13)
    doc.setTextColor(...VERDE)
    doc.text(s.arriba, x, 140, { align: 'center' })
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(9)
    doc.setTextColor(...TINTA)
    doc.text(s.abajo, x, 146, { align: 'center' })
    x += paso
  }

  // Firmas
  doc.setDrawColor(...GRIS)
  doc.setLineWidth(0.3)
  doc.line(45, 178, 120, 178)
  doc.line(W - 120, 178, W - 45, 178)
  doc.setFontSize(10)
  doc.setTextColor(...GRIS)
  doc.text('Mamá, papá o quien le acompañó', 82.5, 183, { align: 'center' })
  doc.text(FECHA.format(fecha), W - 82.5, 176, { align: 'center' })
  doc.text('Fecha', W - 82.5, 183, { align: 'center' })

  doc.setFontSize(8)
  doc.text(
    'Espacio familia de PDCFast · Reconocimiento familiar: no reemplaza la libreta ni los documentos del colegio.',
    cx,
    H - 19,
    { align: 'center' },
  )
  return doc
}

export const nombreArchivoDiploma = (apodo) =>
  `Diploma-Termine-la-Primaria-${String(apodo ?? 'familia')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^A-Za-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')}.pdf`
