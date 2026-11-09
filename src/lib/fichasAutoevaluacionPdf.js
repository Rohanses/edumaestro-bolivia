import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { ESCALA_AUTOEVAL, indicadoresAutoevaluacion } from './evaluacion.js'
import { PUNTOS_FICHA, tablaFicha } from './registroEnPapel.js'
import { CABECERA_TABLA, CELDAS_FORMALES, FORMAL, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'

/**
 * Las fichas de autoevaluación del TRIMESTRE, una por estudiante con su nombre
 * ya impreso, dos por hoja.
 *
 * POR QUÉ. La autoevaluación es trimestral (RM 0001/2026, Art. 29: 5 puntos,
 * convivencia y participación), pero la ficha sólo se bajaba desde los Materiales de cada PDC
 * —«T3 · PDC 1»— y sin nombres: parecía de cada mes y el maestro escribía 35
 * nombres a mano (revisión del 30-09-2026). Sale del cuaderno, que tiene la
 * lista, y la cuenta de abajo es la misma que la pantalla «Autoevaluación»
 * (`autoevaluacionDesdeFicha`): el maestro sólo copia el número.
 */
const M = 12
const txt = (v) => String(v ?? '').trim()

export function crearFichasAutoevaluacionPdf({ config = {}, curso, cursos, periodo }) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const mitad = alto / 2
  const filas = indicadoresAutoevaluacion(config.area)
  const cuenta = tablaFicha()
    .map((t) => `${t.desde === t.hasta ? t.desde : `${t.desde}-${t.hasta}`}: ${t.nota}`)
    .join(' · ')

  // Varios paralelos del grado en un solo PDF (05-10-2026): cada ficha con su
  // curso, y cada paralelo empieza hoja nueva para repartirlas por curso.
  const lista = (cursos?.length ? cursos : [curso]).filter(Boolean)
  const todos = []
  for (const c of lista) {
    if (todos.length % 2) todos.push(null)
    for (const s of c.students ?? []) todos.push({ s, c })
  }
  todos.forEach((x, i) => {
    if (!x) return
    const { s, c: curso } = x
    if (i > 0 && i % 2 === 0) doc.addPage('letter', 'portrait')
    const y0 = i % 2 === 0 ? M : mitad + 4
    tituloFormal(doc, 'AUTOEVALUACIÓN DEL ESTUDIANTE', { y: y0 - 1, x1: M + 30, x2: ancho - M - 30, tam: 11.5 })
    doc.setTextColor(...FORMAL.texto)
    doc.setFont('times', 'italic')
    doc.setFontSize(9)
    doc.text(
      [txt(config.institucion), txt(config.area), txt(curso.label), txt(periodo?.label)]
        .filter(Boolean)
        .join(' · '),
      ancho / 2,
      y0 + 9,
      { align: 'center' },
    )
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(10)
    doc.text(`${(curso.students ?? []).indexOf(s) + 1}. ${txt(s.name)}`, M, y0 + 16)
    doc.setFont('helvetica', 'italic')
    doc.setFontSize(8)
    doc.text(
      'Marca con una X lo que haces de verdad. No es un examen: te ayuda a ver cómo vas.',
      M,
      y0 + 21,
    )

    autoTable(doc, {
      startY: y0 + 24,
      margin: { left: M, right: M },
      theme: 'grid',
      head: [['', 'Me evalúo', ...ESCALA_AUTOEVAL]],
      body: filas.map((f, k) => [
        k === 0 || filas[k - 1].dimension !== f.dimension ? f.dimension : '',
        f.texto,
        '',
        '',
        '',
      ]),
      styles: {
        fontSize: 8.5,
        cellPadding: 1.6,
        ...CELDAS_FORMALES,
        valign: 'middle',
      },
      headStyles: { ...CABECERA_TABLA, halign: 'center' },
      columnStyles: {
        0: { cellWidth: 18, fontStyle: 'bold' },
        2: { cellWidth: 18 },
        3: { cellWidth: 18 },
        4: { cellWidth: 18 },
      },
    })
    const y = doc.lastAutoTable.finalY + 5
    // Sin «→»: la fuente estándar del PDF no lo tiene y desarmaba toda la línea.
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(...FORMAL.suave)
    doc.text(
      doc.splitTextToSize(
        `Para la maestra o el maestro: 2 por cada «Siempre» y 1 por cada «A veces» = ____ de ${PUNTOS_FICHA}. Equivale a (suma: nota): ${cuenta}. Autoevaluación: ____ / 5`,
        ancho - 2 * M,
      ),
      M,
      y,
    )
    // Línea de corte entre las dos fichas de la hoja.
    if (i % 2 === 0) {
      doc.setDrawColor(190, 190, 190)
      doc.setLineDashPattern([1.5, 1.5], 0)
      doc.line(M, mitad, ancho - M, mitad)
      doc.setLineDashPattern([], 0)
    }
  })
  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return doc
}
