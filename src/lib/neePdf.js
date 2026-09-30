import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { esDeAcceso, listaConNee, nombreNecesidad } from './neeCuaderno.js'
import { claveEstudiante } from './asistenciaCuaderno.js'

/**
 * La lista de estudiantes con necesidades educativas, curso por curso, para
 * tenerla a mano al planificar o entregarla a la dirección si la pide.
 *
 * Lleva el aviso de confidencialidad en cada hoja: es una lista de menores con
 * datos sensibles, y una vez impresa ya no depende de la app.
 */
const M = 12
const COLOR = {
  cabecera: [226, 232, 240],
  linea: [150, 160, 170],
  texto: [31, 41, 55],
  suave: [100, 110, 125],
}

export function crearListaNeePdf({ config = {}, grupos = [], nee = {} }) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const bloques = listaConNee({ grupos, nee, claveDe: claveEstudiante })

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(13)
  doc.setTextColor(...COLOR.texto)
  doc.text('ESTUDIANTES CON NECESIDADES EDUCATIVAS', M, M + 4)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(9)
  doc.setTextColor(...COLOR.suave)
  const datos = [
    config.institucion,
    config.area,
    config.maestro && `Maestro(a): ${config.maestro}`,
    config.gestion && `Gestión ${config.gestion}`,
  ]
  doc.text(datos.filter(Boolean).join(' · '), M, M + 10)

  let y = M + 15
  if (!bloques.length) {
    doc.setFontSize(10)
    doc.text('No hay estudiantes marcados todavía.', M, y + 4)
  }
  for (const { curso, estudiantes } of bloques) {
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M, top: M, bottom: 16 },
      theme: 'grid',
      head: [
        [
          {
            content: `${curso.label}  ·  ${estudiantes.length} de ${curso.students.length} estudiantes`,
            colSpan: 4,
            styles: { halign: 'left', fillColor: [219, 234, 254] },
          },
        ],
        ['N°', 'APELLIDOS Y NOMBRES', 'NECESIDAD EDUCATIVA', 'APOYOS QUE LE SIRVEN'],
      ],
      body: estudiantes.map((e) => [
        e.numero,
        e.nombre,
        `${nombreNecesidad(e)}\n${esDeAcceso(e) ? 'Sólo apoyos de acceso' : 'Adaptación significativa'}`,
        e.apoyo ?? '',
      ]),
      styles: {
        fontSize: 8.5,
        cellPadding: 1.4,
        lineColor: COLOR.linea,
        lineWidth: 0.1,
        textColor: COLOR.texto,
        valign: 'top',
      },
      headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold' },
      columnStyles: {
        0: { cellWidth: 10, halign: 'center' },
        1: { cellWidth: 62 },
        2: { cellWidth: 44 },
      },
    })
    y = doc.lastAutoTable.finalY + 6
  }

  const paginas = doc.getNumberOfPages()
  for (let p = 1; p <= paginas; p++) {
    doc.setPage(p)
    doc.setFontSize(7.5)
    doc.setTextColor(...COLOR.suave)
    doc.text(
      'Documento confidencial: datos de menores de edad. Para uso del maestro y la dirección; no lo compartas por redes ni lo publiques.',
      ancho / 2,
      doc.internal.pageSize.getHeight() - 8,
      { align: 'center' },
    )
  }
  return doc
}
