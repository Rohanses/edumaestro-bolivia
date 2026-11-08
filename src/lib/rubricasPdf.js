/**
 * El PDF de una rúbrica: la hoja de criterios (para mostrar al curso antes del
 * trabajo, y pegar en el cuaderno) y una planilla por curso para marcar el
 * nivel de cada estudiante en el aula. Sólo texto WinAnsi: jsPDF no dibuja emojis.
 */
import autoTable from 'jspdf-autotable'
import { COMPRIMIR } from './pdfComprimido.js'
import { NIVELES, pts, puntosDeNivel, totalRubrica } from './rubricas.js'

const COLOR = { texto: [31, 41, 55], suave: [110, 118, 130], cabeza: [234, 241, 251] }
const M = 14
const txt = (v) => String(v ?? '').trim()

function cabecera(doc, titulo, linea) {
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.setTextColor(...COLOR.texto)
  doc.text(titulo, M, M + 2)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(8.5)
  doc.setTextColor(...COLOR.suave)
  doc.text(linea, M, M + 8)
}

/**
 * @param cursos [{ label, students: [{ name }] }] las planillas que van; vacío = sólo la rúbrica
 * @returns el jsPDF
 */
export async function crearRubricaPdf({ rubrica, cursos = [], config = {}, fecha = '' }) {
  const { jsPDF } = await import('jspdf')
  const doc = new jsPDF({
    compress: COMPRIMIR,
    orientation: 'landscape',
    unit: 'mm',
    format: 'letter',
  })
  const total = totalRubrica(rubrica)
  const linea = [
    `HACER - sobre ${total} puntos`,
    fecha,
    txt(config.institucion),
    txt(config.docente),
  ]
    .filter(Boolean)
    .join(' · ')

  cabecera(doc, `RÚBRICA: ${txt(rubrica.titulo)}`, linea)
  autoTable(doc, {
    startY: M + 12,
    head: [['CRITERIO', ...NIVELES.map((n) => n.etiqueta.toUpperCase())]],
    body: rubrica.criterios.map((c) => [
      `${txt(c.texto)}\n(${c.puntos} ${c.puntos === 1 ? 'punto' : 'puntos'})`,
      ...NIVELES.map((n) => `${txt(c.niveles?.[n.id])}\n${pts(puntosDeNivel(c.puntos, n.id))}`),
    ]),
    theme: 'grid',
    styles: { fontSize: 9, cellPadding: 2, textColor: COLOR.texto, valign: 'top' },
    headStyles: { fillColor: COLOR.cabeza, textColor: COLOR.texto, fontStyle: 'bold' },
    columnStyles: { 0: { cellWidth: 52, fontStyle: 'bold' } },
    margin: { left: M, right: M },
  })

  for (const curso of cursos) {
    doc.addPage('letter', 'landscape')
    cabecera(
      doc,
      `${txt(rubrica.titulo)} · ${txt(curso.label)}`,
      `${linea} · Marca L, EP o I en cada criterio y suma.`,
    )
    const corto = (t) => (t.length > 22 ? `${t.slice(0, 21)}.` : t)
    autoTable(doc, {
      startY: M + 12,
      head: [
        [
          'N°',
          'APELLIDOS Y NOMBRES',
          ...rubrica.criterios.map((c) => `${corto(txt(c.texto))}\n(${c.puntos})`),
          `TOTAL\n/${total}`,
        ],
      ],
      body: (curso.students ?? []).map((s, i) => [
        i + 1,
        txt(s.name),
        ...rubrica.criterios.map(() => 'L   EP   I'),
        '',
      ]),
      theme: 'grid',
      styles: { fontSize: 8, cellPadding: 1.6, textColor: COLOR.texto, halign: 'center' },
      headStyles: {
        fillColor: COLOR.cabeza,
        textColor: COLOR.texto,
        fontStyle: 'bold',
        fontSize: 7.5,
      },
      columnStyles: {
        0: { cellWidth: 9 },
        1: { cellWidth: 62, halign: 'left', textColor: COLOR.texto },
      },
      bodyStyles: { textColor: [150, 156, 166] },
      margin: { left: M, right: M },
    })
  }
  return doc
}
