import { COMPRIMIR } from '../pdfComprimido.js'
import { FORMAL, tituloFormal } from '../estiloFormalPdf.js'
import { textoQRDireccion, nombreCompleto } from './reglas.js'

/**
 * Los carnets con QR del módulo Dirección, diez por hoja carta.
 *
 * POR QUÉ jsPDF Y NO pdfme. El plan sugería pdfme para los carnets, pero la
 * app ya arma las credenciales del Cuaderno con jsPDF + qrcode
 * (credencialesPdf.js) y se ven bien. pdfme sumaría otra librería grande para
 * hacer lo mismo; se deja para cuando haga falta un editor de plantillas.
 *
 * El QR lleva sólo el código al azar de la tarjeta: quien encuentra un carnet
 * perdido no lee nada del estudiante. Nunca el RUDE.
 */
const M = 12
const ANCHO = 88
const ALTO = 50

export async function carnetsPdf({
  unidad,
  gestion,
  grupos,
  titulo = 'CARNET DE ASISTENCIA',
  tituloHoja = 'CARNETS DE ASISTENCIA',
  qrDe = (e) => e.tarjeta?.qr_token && textoQRDireccion(e.tarjeta.qr_token),
  nombreDe = nombreCompleto,
}) {
  const [{ jsPDF }, { default: QRCode }] = await Promise.all([import('jspdf'), import('qrcode')])
  const doc = new jsPDF({
    compress: COMPRIMIR,
    orientation: 'portrait',
    unit: 'mm',
    format: 'letter',
  })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const columnas = Math.max(1, Math.floor((ancho - 2 * M) / ANCHO))
  const porHoja = columnas * Math.max(1, Math.floor((alto - 2 * M - 8) / ALTO))
  let primera = true
  for (const { curso, estudiantes } of grupos) {
    const conTarjeta = estudiantes.filter((e) => qrDe(e))
    for (let i = 0; i < conTarjeta.length; i++) {
      const e = conTarjeta[i]
      if (i % porHoja === 0) {
        if (!primera) doc.addPage('letter', 'portrait')
        primera = false
        tituloFormal(doc, `${tituloHoja} · ${curso}`, {
          y: M - 9,
          x1: M,
          x2: ancho - M,
          tam: 10.5,
        })
      }
      const k = i % porHoja
      const x = M + (k % columnas) * ANCHO
      const y = M + 4 + Math.floor(k / columnas) * ALTO
      doc.setDrawColor(...FORMAL.linea)
      doc.setLineWidth(0.35)
      doc.roundedRect(x, y, ANCHO - 4, ALTO - 4, 2, 2)
      doc.setFont('times', 'bold')
      doc.setFontSize(6.8)
      doc.setTextColor(...FORMAL.texto)
      doc.text(titulo, x + 4, y + 5.3, { charSpace: 0.5 })
      const qr = await QRCode.toDataURL(textoQRDireccion(e.tarjeta.qr_token), {
        margin: 0,
        width: 240,
      })
      doc.addImage(qr, 'PNG', x + 3.5, y + 8.5, 29, 29, undefined, 'FAST')
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(8.5)
      doc.text(doc.splitTextToSize(nombreDe(e), ANCHO - 42).slice(0, 3), x + 36, y + 14)
      doc.setFont('helvetica', 'normal')
      doc.setFontSize(7.5)
      doc.setTextColor(...FORMAL.suave)
      doc.text(curso, x + 36, y + 30)
      if (gestion) doc.text(`Gestión ${gestion}`, x + 36, y + 35)
      doc.setFont('times', 'italic')
      doc.setFontSize(6.5)
      doc.text(String(unidad ?? '').slice(0, 44), x + 4, y + 42.5)
    }
  }
  if (primera) throw new Error('No hay carnets para imprimir.')
  return doc
}
