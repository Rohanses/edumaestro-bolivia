import { jsPDF } from 'jspdf'
import { FORMAL, seccionFormal, tituloFormal } from '../estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from '../marcaDeAguaPdf.js'
import { NOMBRE_AREA } from './unidadIntegrada.js'

/**
 * Hoja de la unidad integrada para compartir con los maestros de las otras
 * áreas: qué aporta cada una, quién la lleva y cuándo. Los nombres y fechas se
 * llenan a mano en la reunión, porque los acuerdos son de la unidad educativa
 * (POA), no de este PDC.
 */
const M = 14

export function fichaUnidadIntegradaPdf(fenomeno, { curso = '', unidadEducativa = '' } = {}) {
  const doc = new jsPDF({ unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth() - 2 * M
  let y = tituloFormal(doc, 'UNIDAD INTEGRADA DEL TRIMESTRE', {
    y: 14,
    subtitulo:
      [curso, unidadEducativa].filter(Boolean).join(' · ') ||
      'Educación Secundaria Comunitaria Productiva',
  })

  doc.setTextColor(...FORMAL.texto)
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.text(`«${fenomeno.titulo}»`, M, y + 4)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(10)
  const preg = doc.splitTextToSize(`Pregunta que nos une: ${fenomeno.pregunta}`, ancho)
  doc.text(preg, M, y + 10)
  y += 10 + preg.length * 4.6
  const prod = doc.splitTextToSize(`Producto común: ${fenomeno.producto}.`, ancho)
  doc.text(prod, M, y + 1)
  y += 1 + prod.length * 4.6 + 5

  seccionFormal(doc, 'Qué aporta cada área', { x: M, y, ancho, alto: 6.5, tam: 10 })
  y += 5
  const cols = [ancho * 0.24, ancho * 0.46, ancho * 0.18, ancho * 0.12]
  doc.setDrawColor(...FORMAL.linea)
  doc.setLineWidth(0.2)
  const fila = (celdas, negrita) => {
    doc.setFont('helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(8.8)
    const lineas = celdas.map((t, i) => doc.splitTextToSize(t, cols[i] - 3))
    const alto = Math.max(negrita ? 1 : 3, ...lineas.map((l) => l.length)) * 3.9 + 2.6
    let x = M
    lineas.forEach((l, i) => {
      doc.rect(x, y, cols[i], alto)
      doc.text(l, x + 1.5, y + 4)
      x += cols[i]
    })
    y += alto
  }
  fila(['Área', 'Desde esta área se…', 'Maestra o maestro', 'Semanas'], true)
  for (const [clave, aporte] of Object.entries(fenomeno.aportes))
    fila([NOMBRE_AREA[clave], aporte, '', ''], false)
  y += 7

  seccionFormal(doc, 'Cómo lo organizamos', { x: M, y, ancho, alto: 6.5, tam: 10 })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  const pasos = [
    '1. Primera semana: cada área presenta la pregunta y recoge datos de la comunidad.',
    '2. Semanas del medio: cada área trabaja su parte con sus propios contenidos y criterios.',
    '3. Última semana: el curso junta las partes y presenta el producto común.',
    'Cada área evalúa sólo su parte, con los criterios de su PDC.',
  ]
  y += 6
  for (const p of pasos) {
    const l = doc.splitTextToSize(p, ancho)
    doc.text(l, M, y)
    y += l.length * 4.6 + 1
  }
  y += 5

  seccionFormal(doc, 'Acuerdos de la reunión', { x: M, y, ancho, alto: 6.5, tam: 10 })
  y += 6
  doc.setDrawColor(...FORMAL.linea)
  for (let i = 1; i <= 4; i += 1) doc.line(M, y + i * 7, M + ancho, y + i * 7)

  marcaDeAguaEnTodasLasHojas(doc)
  return doc
}
