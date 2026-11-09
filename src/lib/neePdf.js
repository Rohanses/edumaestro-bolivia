import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { esDeAcceso, listaConNee, nombreNecesidad } from './neeCuaderno.js'
import { claveEstudiante } from './asistenciaCuaderno.js'
import { FORMAL, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'

/**
 * La lista de estudiantes con necesidades educativas, curso por curso, para
 * tenerla a mano al planificar o entregarla a la dirección si la pide.
 *
 * Lleva el aviso de confidencialidad en cada hoja: es una lista de menores con
 * datos sensibles, y una vez impresa ya no depende de la app.
 */
const M = 12
const COLOR = {
  cabecera: FORMAL.cabecera,
  linea: FORMAL.linea,
  texto: FORMAL.texto,
  suave: FORMAL.suave,
}

export function crearListaNeePdf({ config = {}, grupos = [], nee = {} }) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const bloques = listaConNee({ grupos, nee, claveDe: claveEstudiante })

  const datos = [
    config.institucion,
    config.area,
    config.maestro && `Maestro(a): ${config.maestro}`,
    config.gestion && `Gestión ${config.gestion}`,
  ]
  let y = tituloFormal(doc, 'ESTUDIANTES CON NECESIDADES EDUCATIVAS', {
    y: M,
    x1: M,
    x2: ancho - M,
    tam: 13,
    subtitulo: datos.filter(Boolean).join(' · '),
  })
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
            styles: { halign: 'left', fillColor: FORMAL.fondo, font: 'times', fontSize: 9.5 },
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
    doc.setFont('times', 'italic')
    doc.setFontSize(7.5)
    doc.setTextColor(...COLOR.suave)
    doc.text(
      'Documento confidencial: datos de menores de edad. Para uso del maestro y la dirección; no lo compartas por redes ni lo publiques.',
      ancho / 2,
      doc.internal.pageSize.getHeight() - 8,
      { align: 'center' },
    )
  }
  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return doc
}
