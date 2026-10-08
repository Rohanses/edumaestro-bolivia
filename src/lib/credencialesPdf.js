import { COMPRIMIR } from './pdfComprimido.js'
import { codigoDeEstudiante, textoQR } from './asistenciaCuaderno.js'

/**
 * Las credenciales con QR de un curso, para imprimir y recortar.
 *
 * POR QUÉ ASÍ. El QR lleva sólo un código: quien encuentre una credencial
 * perdida no lee el RUDE ni nada del estudiante. El nombre va impreso al lado
 * porque el carnet es para el estudiante, no para la calle, y el maestro tiene
 * que poder repartirlos.
 *
 * Diez por hoja carta (2 × 5), del tamaño de un carnet escolar.
 */
const M = 12
const ANCHO = 88
const ALTO = 50
const COLOR = { linea: [150, 160, 160], texto: [31, 41, 55], suave: [110, 118, 130] }

const txt = (v) => String(v ?? '').trim()

export async function crearCredencialesPdf({ config = {}, grupos = [] }) {
  const [{ jsPDF }, { default: QRCode }] = await Promise.all([import('jspdf'), import('qrcode')])
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const columnas = Math.max(1, Math.floor((ancho - 2 * M) / ANCHO))
  const filas = Math.max(1, Math.floor((alto - 2 * M - 8) / ALTO))
  const porHoja = columnas * filas

  let primera = true
  for (const curso of grupos) {
    let i = 0
    for (const estudiante of curso.students ?? []) {
      if (i % porHoja === 0) {
        if (!primera) doc.addPage('letter', 'portrait')
        primera = false
        doc.setFont('helvetica', 'bold')
        doc.setFontSize(10)
        doc.setTextColor(...COLOR.texto)
        doc.text(`CREDENCIALES DE ASISTENCIA · ${curso.label ?? ''}`, M, M - 3)
        doc.setFont('helvetica', 'normal')
        doc.setFontSize(7.5)
        doc.setTextColor(...COLOR.suave)
        doc.text(txt(config.institucion), ancho - M, M - 3, { align: 'right' })
      }
      const k = i % porHoja
      const x = M + (k % columnas) * ANCHO
      const y = M + 4 + Math.floor(k / columnas) * ALTO

      doc.setDrawColor(...COLOR.linea)
      doc.setLineWidth(0.2)
      doc.roundedRect(x, y, ANCHO - 4, ALTO - 4, 2, 2)

      const codigo = await codigoDeEstudiante(estudiante, curso)
      const imagen = await QRCode.toDataURL(textoQR(codigo), { margin: 0, width: 240 })
      doc.addImage(imagen, 'PNG', x + 3, y + 8, 30, 30, undefined, 'FAST')

      doc.setTextColor(...COLOR.texto)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(8.5)
      doc.text(doc.splitTextToSize(txt(estudiante.name), ANCHO - 42).slice(0, 3), x + 36, y + 14)
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(7.5)
      doc.setTextColor(...COLOR.suave)
      doc.text(`${txt(curso.label)} · Turno ${txt(curso.shift)}`, x + 36, y + 30)
      doc.text(`Gestión ${txt(config.gestion)}`, x + 36, y + 35)
      doc.setFontSize(6)
      doc.text(txt(config.institucion).slice(0, 34), x + 3, y + 43)
      i += 1
    }
  }
  return doc
}
