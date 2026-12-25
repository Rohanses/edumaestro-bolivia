import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { FORMAL, seccionFormal, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'

/**
 * La ficha de un estudiante en UNA hoja (lib/fichaEstudiante.js), para la
 * reunión con su familia o la entrega de libretas. Aquí sí van los números: es
 * papel que el maestro entrega en mano, no un mensaje que se reenvía.
 */
const M = 14
const ddmm = (f) => `${f.slice(8, 10)}/${f.slice(5, 7)}`
const n = (v) => (v === null || v === undefined || v === '' ? '—' : String(v))

export function crearFichaEstudiantePdf({ ficha, config = {} }) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const datos = [config.institucion, config.area, config.maestro && `Maestro(a): ${config.maestro}`, config.gestion && `Gestión ${config.gestion}`]
  let y = tituloFormal(doc, 'FICHA DEL ESTUDIANTE', {
    y: M,
    x1: M,
    x2: ancho - M,
    tam: 13,
    subtitulo: datos.filter(Boolean).join(' · '),
  })

  doc.setFont('times', 'bold')
  doc.setFontSize(12)
  doc.setTextColor(...FORMAL.texto)
  doc.text(`${ficha.nombre}  ·  ${ficha.curso}`, M, y + 2)
  y += 8
  if (ficha.necesidad) {
    doc.setFont('times', 'italic')
    doc.setFontSize(9.5)
    doc.text(`Necesidad educativa: ${ficha.necesidad}`, M, y)
    y += 6
  }

  // `seccionFormal` recibe la línea base del texto: la franja empieza un poco arriba.
  const seccion = (texto) => {
    seccionFormal(doc, texto, { x: M, y: y + 5, ancho: ancho - 2 * M })
    y += 9
  }
  const tabla = (head, body, extra = {}) => {
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'grid',
      head: [head],
      body,
      styles: { fontSize: 9.5, cellPadding: 1.6, lineColor: FORMAL.linea, lineWidth: 0.1, textColor: FORMAL.texto },
      headStyles: { fillColor: FORMAL.cabecera, textColor: FORMAL.texto, fontStyle: 'bold' },
      ...extra,
    })
    y = doc.lastAutoTable.finalY + 6
  }

  seccion('Asistencia')
  const a = ficha.asistencia
  tabla(
    ['Clases', 'Asistió', 'Atrasos', 'Faltas', 'Licencias', 'Asistencia'],
    [[a.clases, a.A, a.R, a.F, a.L, a.pct === null ? '—' : `${a.pct} %`]],
    { styles: { fontSize: 10, halign: 'center', lineColor: FORMAL.linea, lineWidth: 0.1, textColor: FORMAL.texto } },
  )
  if (a.ultimasFaltas.length) {
    doc.setFont('times', 'normal')
    doc.setFontSize(9)
    doc.text(`Últimas faltas: ${a.ultimasFaltas.map(ddmm).join(', ')}`, M, y - 3)
    y += 3
  }

  seccion('Tareas y trabajos')
  const t = ficha.tareas
  tabla(
    ['Tareas', 'Entregó', 'En proceso', 'No presentó', 'Sin marcar'],
    [[t.total, t.entrego, t.enProceso, t.noPresento, t.sinMarcar]],
    { styles: { fontSize: 10, halign: 'center', lineColor: FORMAL.linea, lineWidth: 0.1, textColor: FORMAL.texto } },
  )
  if (t.pendientes.length) {
    doc.setFont('times', 'normal')
    doc.setFontSize(9)
    doc.text(`Pendientes: ${t.pendientes.map((p) => `${p.titulo} (${ddmm(p.fecha)})`).join('; ')}`, M, y - 3, { maxWidth: ancho - 2 * M })
    y += 4
  }

  seccion('Notas por trimestre')
  tabla(
    ['Trimestre', 'Ser (10)', 'Saber (45)', 'Hacer (40)', 'Auto (5)', 'Nota', 'Valoración'],
    ficha.notas.map((x) => [x.label, n(x.ser), n(x.saber), n(x.hacer), n(x.auto), n(x.nota), x.valoracion || '—']),
    { columnStyles: { 0: { halign: 'left' } }, styles: { fontSize: 9.5, halign: 'center', lineColor: FORMAL.linea, lineWidth: 0.1, textColor: FORMAL.texto } },
  )

  if (ficha.observaciones.resumen.length) {
    seccion('Observaciones del Ser')
    tabla(
      ['Observación', 'Veces'],
      ficha.observaciones.resumen.map((o) => [o.texto, o.veces]),
      { columnStyles: { 1: { halign: 'center', cellWidth: 22 } } },
    )
  }

  // Firmas: la reunión queda constancia en papel.
  y = Math.max(y + 18, doc.internal.pageSize.getHeight() - 40)
  doc.setDrawColor(...FORMAL.linea)
  const col = (ancho - 2 * M) / 2
  for (const [i, rotulo] of ['Maestro(a)', 'Padre, madre o tutor'].entries()) {
    const x = M + i * col + 10
    doc.line(x, y, x + col - 20, y)
    doc.setFont('times', 'normal')
    doc.setFontSize(9)
    doc.text(rotulo, x + (col - 20) / 2, y + 5, { align: 'center' })
  }

  doc.setFont('times', 'italic')
  doc.setFontSize(7.5)
  doc.setTextColor(...FORMAL.suave)
  doc.text('Datos de un menor de edad: para entregar a su familia; no lo compartas por redes.', ancho / 2, doc.internal.pageSize.getHeight() - 8, {
    align: 'center',
  })
  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return doc
}
