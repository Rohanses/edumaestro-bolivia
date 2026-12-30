import { jsPDF } from 'jspdf'
import { FORMAL, seccionFormal, tituloFormal } from '../estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from '../marcaDeAguaPdf.js'

/**
 * La plantilla de una página del mini proyecto comunitario (función 3 del plan
 * «¿Para qué me sirve?», ver miniProyecto.js): la hoja que el curso llena a lo
 * largo del trimestre. Trae el proyecto propuesto ya escrito y deja espacio
 * para lo que el curso decide: el problema con sus palabras, los datos, el
 * producto y a quién se presenta. Una sola hoja, para fotocopiar barato.
 */
const M = 14

function renglones(doc, y, n, ancho) {
  doc.setDrawColor(...FORMAL.linea)
  doc.setLineWidth(0.2)
  for (let i = 0; i < n; i += 1) doc.line(M, y + i * 7, M + ancho, y + i * 7)
  return y + (n - 1) * 7 + 4
}

function seccion(doc, texto, y, ancho) {
  seccionFormal(doc, texto, { x: M, y, ancho, alto: 6.5, tam: 10 })
  return y + 5
}

function propuesta(doc, texto, y, ancho) {
  doc.setFont('helvetica', 'italic')
  doc.setFontSize(8.5)
  doc.setTextColor(...FORMAL.suave)
  const ls = doc.splitTextToSize(`Propuesta: ${texto}`, ancho)
  doc.text(ls, M, y + 3)
  return y + 3 + ls.length * 3.8 + 2
}

/** @returns jsPDF con la ficha lista para `save`. */
export function fichaMiniProyectoPdf(
  proyecto,
  { area = '', curso = '', unidadEducativa = '' } = {},
) {
  const doc = new jsPDF({ unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth() - 2 * M
  let y = tituloFormal(doc, 'MINI PROYECTO COMUNITARIO DEL TRIMESTRE', {
    y: 14,
    subtitulo: `«${proyecto.titulo}» · ${[area, curso].filter(Boolean).join(' · ')} · articulado al POA de la unidad educativa`,
  })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  doc.setTextColor(...FORMAL.texto)
  doc.text(`Unidad educativa: ${unidadEducativa || '______________________________'}`, M, y + 3)
  doc.text('Integrantes: ____________________________________________________________', M, y + 9)
  y += 16

  y = seccion(doc, '1. El problema del barrio (con nuestras palabras)', y, ancho)
  y = propuesta(doc, proyecto.problema, y, ancho)
  y = renglones(doc, y + 4, 3, ancho)

  y = seccion(doc, '2. Los datos que juntamos', y + 3, ancho)
  y = propuesta(doc, proyecto.datos, y, ancho)
  // Tabla: qué medimos, cómo, resultado.
  const cols = [ancho * 0.36, ancho * 0.34, ancho * 0.3]
  const alto = 7
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(8.5)
  doc.setTextColor(...FORMAL.texto)
  doc.setDrawColor(...FORMAL.linea)
  let x = M
  for (const [i, t] of ['Qué medimos o preguntamos', 'Cómo y dónde', 'Resultado'].entries()) {
    doc.rect(x, y, cols[i], alto)
    doc.text(t, x + 1.5, y + 4.6)
    x += cols[i]
  }
  for (let f = 1; f <= 5; f += 1) {
    x = M
    for (const w of cols) {
      doc.rect(x, y + f * alto, w, alto)
      x += w
    }
  }
  y += 6 * alto + 9

  y = seccion(doc, '3. El producto', y, ancho)
  y = propuesta(doc, proyecto.producto, y, ancho)
  y = renglones(doc, y + 4, 2, ancho)

  y = seccion(doc, '4. A quién lo presentamos y cuándo', y + 3, ancho)
  y = propuesta(doc, proyecto.publico, y, ancho)
  y = renglones(doc, y + 4, 2, ancho)

  y = seccion(doc, '5. Las tres fases del trimestre', y + 3, ancho)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...FORMAL.texto)
  const fases = [
    'PDC 1 · Investigamos el problema y juntamos los datos',
    'PDC 2 · Analizamos los datos y armamos el producto',
    'PDC 3 · Presentamos el producto y recogemos opiniones',
  ]
  for (const t of fases) {
    doc.rect(M, y + 1, 3.5, 3.5)
    doc.text(`${t}      Fecha: ________`, M + 6, y + 4)
    y += 7
  }

  y = seccion(doc, '6. Y a nosotros, ¿para qué nos sirvió?', y + 6, ancho)
  renglones(doc, y + 4, 3, ancho)

  marcaDeAguaEnTodasLasHojas(doc)
  return doc
}
