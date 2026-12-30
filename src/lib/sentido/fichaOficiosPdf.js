import { jsPDF } from 'jspdf'
import { FORMAL, seccionFormal, tituloFormal } from '../estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from '../marcaDeAguaPdf.js'

/**
 * La ficha de oficios y carreras de un área (función 4, ver oficiosPorArea.js):
 * una hoja para entregar al curso o pegar en el aula. Cierra con dos preguntas
 * para que el estudiante piense en su propio camino, porque decirle «esto te va
 * a servir» funciona peor que dejar que él lo escriba.
 */
const M = 14

export function fichaOficiosPdf(ficha, { curso = '', unidadEducativa = '' } = {}) {
  const doc = new jsPDF({ unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth() - 2 * M
  let y = tituloFormal(doc, `OFICIOS Y CARRERAS: ${ficha.nombre.toUpperCase()}`, {
    y: 14,
    subtitulo:
      [curso, unidadEducativa].filter(Boolean).join(' · ') ||
      'Educación Secundaria Comunitaria Productiva',
  })

  doc.setFont('helvetica', 'normal')
  doc.setFontSize(10)
  doc.setTextColor(...FORMAL.texto)
  const intro = doc.splitTextToSize(ficha.intro, ancho)
  doc.text(intro, M, y + 3)
  y += 3 + intro.length * 4.6 + 4

  seccionFormal(doc, 'Quién lo usa en su trabajo', { x: M, y, ancho, alto: 6.5, tam: 10 })
  y += 5
  const cols = [ancho * 0.27, ancho * 0.4, ancho * 0.33]
  const cab = ['Oficio', 'Qué hace', 'Qué usa de lo que estudias']
  doc.setDrawColor(...FORMAL.linea)
  doc.setLineWidth(0.2)
  const fila = (celdas, negrita) => {
    doc.setFont('helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(8.8)
    const lineas = celdas.map((t, i) => doc.splitTextToSize(t, cols[i] - 3))
    const alto = Math.max(...lineas.map((l) => l.length)) * 3.9 + 2.6
    let x = M
    lineas.forEach((l, i) => {
      doc.rect(x, y, cols[i], alto)
      doc.text(l, x + 1.5, y + 4)
      x += cols[i]
    })
    y += alto
  }
  fila(cab, true)
  for (const o of ficha.oficios) fila([o.nombre, o.hace, o.temas], false)
  y += 7

  seccionFormal(doc, 'Carreras del Bachillerato Técnico Humanístico que siguen este camino', {
    x: M,
    y,
    ancho,
    alto: 6.5,
    tam: 10,
  })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  const bth = doc.splitTextToSize(ficha.bth.join(' · '), ancho)
  doc.text(bth, M, y + 6)
  y += 6 + bth.length * 4.4 + 2
  doc.setFont('helvetica', 'italic')
  doc.setFontSize(8.5)
  doc.setTextColor(...FORMAL.suave)
  const nota = doc.splitTextToSize(
    'Pregunta en tu unidad educativa qué carreras técnicas ofrece desde 4.° de Secundaria, y en tu ciudad qué institutos técnicos y universidades las enseñan.',
    ancho,
  )
  doc.text(nota, M, y + 3)
  y += 3 + nota.length * 3.8 + 6

  seccionFormal(doc, 'Y a mí, ¿qué camino me llama?', { x: M, y, ancho, alto: 6.5, tam: 10 })
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9.5)
  doc.setTextColor(...FORMAL.texto)
  const preguntas = [
    '1. ¿Cuál de estos oficios te gustaría probar? ¿Por qué?',
    '2. ¿Quién de tu familia o tu barrio hace un trabajo parecido? Pregúntale qué usa de esta área.',
  ]
  y += 6
  for (const p of preguntas) {
    doc.text(p, M, y)
    doc.setDrawColor(...FORMAL.linea)
    for (let i = 1; i <= 2; i += 1) doc.line(M, y + i * 7, M + ancho, y + i * 7)
    y += 20
  }

  marcaDeAguaEnTodasLasHojas(doc)
  return doc
}
