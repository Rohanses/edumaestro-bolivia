import { COMPRIMIR } from './pdfComprimido.js'
import { codigoDeEstudiante, textoQR } from './asistenciaCuaderno.js'
import { FORMAL, tituloFormal } from './estiloFormalPdf.js'
import { escudoDeLaMarca, identidadCargada } from './identidadInstitucional.js'

/**
 * Las credenciales con QR de un curso, para imprimir y recortar.
 *
 * POR QUÉ ASÍ. El QR lleva sólo un código: quien encuentre una credencial
 * perdida no lee el RUDE ni nada del estudiante. El nombre va impreso al lado
 * porque el carnet es para el estudiante, no para la calle, y el maestro tiene
 * que poder repartirlos.
 *
 * Diez por hoja carta (2 × 5), del tamaño de un carnet escolar.
 *
 * Sin marca de agua en la hoja: pasaría por debajo de los QR. En su lugar cada
 * credencial lleva el escudo chico (el del colegio o, si no hay, el de Bolivia).
 */
const M = 12
const ANCHO = 88
const ALTO = 50
const COLOR = { linea: FORMAL.linea, texto: FORMAL.texto, suave: FORMAL.suave }

const txt = (v) => String(v ?? '').trim()

export async function crearCredencialesPdf({ config = {}, grupos = [] }) {
  const [{ jsPDF }, { default: QRCode }] = await Promise.all([import('jspdf'), import('qrcode')])
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const columnas = Math.max(1, Math.floor((ancho - 2 * M) / ANCHO))
  const filas = Math.max(1, Math.floor((alto - 2 * M - 8) / ALTO))
  const porHoja = columnas * filas

  let escudo = escudoDeLaMarca(config.identidad ?? identidadCargada())
  let primera = true
  for (const curso of grupos) {
    let i = 0
    for (const estudiante of curso.students ?? []) {
      if (i % porHoja === 0) {
        if (!primera) doc.addPage('letter', 'portrait')
        primera = false
        tituloFormal(doc, `CREDENCIALES DE ASISTENCIA · ${curso.label ?? ''}`, {
          y: M - 9,
          x1: M,
          x2: ancho - M,
          tam: 10.5,
        })
      }
      const k = i % porHoja
      const x = M + (k % columnas) * ANCHO
      const y = M + 4 + Math.floor(k / columnas) * ALTO

      // Doble marco y cabecera con serifa: se ve como un carnet, no como un recorte.
      doc.setDrawColor(...COLOR.linea)
      doc.setLineWidth(0.35)
      doc.roundedRect(x, y, ANCHO - 4, ALTO - 4, 2, 2)
      doc.setLineWidth(0.12)
      doc.roundedRect(x + 1, y + 1, ANCHO - 6, ALTO - 6, 1.4, 1.4)
      doc.setFont('times', 'bold')
      doc.setFontSize(6.8)
      doc.setTextColor(...COLOR.texto)
      doc.text('CREDENCIAL DE ASISTENCIA', x + 4, y + 5.3, { charSpace: 0.5 })
      doc.setDrawColor(...FORMAL.tinta)
      doc.setLineWidth(0.3)
      doc.line(x + 4, y + 6.6, x + ANCHO - 8, y + 6.6)
      if (escudo) {
        try {
          doc.addImage(escudo, 'PNG', x + ANCHO - 17, y + 27, 10, 10, 'escudo-credencial', 'FAST')
        } catch {
          escudo = null
        }
      }

      const codigo = await codigoDeEstudiante(estudiante, curso)
      const imagen = await QRCode.toDataURL(textoQR(codigo), { margin: 0, width: 240 })
      doc.addImage(imagen, 'PNG', x + 3.5, y + 8.5, 29, 29, undefined, 'FAST')

      doc.setTextColor(...COLOR.texto)
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(8.5)
      doc.text(doc.splitTextToSize(txt(estudiante.name), ANCHO - 42).slice(0, 3), x + 36, y + 14)
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(7.5)
      doc.setTextColor(...COLOR.suave)
      doc.text(`${txt(curso.label)} · Turno ${txt(curso.shift)}`, x + 36, y + 30)
      doc.text(`Gestión ${txt(config.gestion)}`, x + 36, y + 35)
      doc.setFont('times', 'italic')
      doc.setFontSize(6.5)
      doc.text(txt(config.institucion).slice(0, 40), x + 4, y + 42.5)
      i += 1
    }
  }
  return doc
}
