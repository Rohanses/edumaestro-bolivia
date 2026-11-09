/**
 * El PDF de una rúbrica: la hoja de criterios (para mostrar al curso antes del
 * trabajo, y pegar en el cuaderno) y una planilla por curso para marcar el
 * nivel de cada estudiante en el aula. Sólo texto WinAnsi: jsPDF no dibuja emojis.
 */
import autoTable from 'jspdf-autotable'
import { COMPRIMIR } from './pdfComprimido.js'
import { CABECERA_TABLA, CELDAS_FORMALES, FORMAL, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'
import { NIVELES, pts, puntosDeNivel, totalRubrica } from './rubricas.js'

const COLOR = { texto: FORMAL.texto, suave: FORMAL.suave, cabeza: FORMAL.cabecera }
const M = 14
const txt = (v) => String(v ?? '').trim()

// Devuelve dónde empieza la tabla: el título formal ocupa un poco más que el de antes.
function cabecera(doc, titulo, linea) {
  const ancho = doc.internal.pageSize.getWidth()
  return tituloFormal(doc, titulo, { y: M - 4, x1: M, x2: ancho - M, tam: 13, subtitulo: linea }) + 1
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

  const y0 = cabecera(doc, `RÚBRICA: ${txt(rubrica.titulo)}`, linea)
  autoTable(doc, {
    startY: y0,
    head: [['CRITERIO', ...NIVELES.map((n) => n.etiqueta.toUpperCase())]],
    body: rubrica.criterios.map((c) => [
      `${txt(c.texto)}\n(${c.puntos} ${c.puntos === 1 ? 'punto' : 'puntos'})`,
      ...NIVELES.map((n) => `${txt(c.niveles?.[n.id])}\n${pts(puntosDeNivel(c.puntos, n.id))}`),
    ]),
    theme: 'grid',
    styles: { fontSize: 9, cellPadding: 2, ...CELDAS_FORMALES, valign: 'top' },
    headStyles: CABECERA_TABLA,
    columnStyles: { 0: { cellWidth: 52, fontStyle: 'bold' } },
    margin: { left: M, right: M },
  })

  for (const curso of cursos) {
    doc.addPage('letter', 'landscape')
    const y1 = cabecera(
      doc,
      `${txt(rubrica.titulo)} · ${txt(curso.label)}`,
      `${linea} · Marca L, EP o I en cada criterio y suma.`,
    )
    const corto = (t) => (t.length > 22 ? `${t.slice(0, 21)}.` : t)
    autoTable(doc, {
      startY: y1,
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
      styles: { fontSize: 8, cellPadding: 1.6, ...CELDAS_FORMALES, halign: 'center' },
      headStyles: { ...CABECERA_TABLA, fontSize: 7.5 },
      columnStyles: {
        0: { cellWidth: 9 },
        1: { cellWidth: 62, halign: 'left', textColor: COLOR.texto },
      },
      bodyStyles: { textColor: [150, 156, 166] },
      margin: { left: M, right: M },
    })
  }
  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return doc
}
