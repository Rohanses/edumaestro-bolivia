import { informeFamiliar, resumenNotas } from './domain.js'

export function descargar(blob, name) {
  const url = URL.createObjectURL(blob),
    a = document.createElement('a')
  a.href = url
  a.download = name
  a.click()
  setTimeout(() => URL.revokeObjectURL(url), 30000)
}
export async function credenciales(students) {
  const [{ jsPDF }, { default: QRCode }] = await Promise.all([import('jspdf'), import('qrcode')])
  const pdf = new jsPDF()
  for (let i = 0; i < students.length; i++) {
    if (i && i % 8 === 0) pdf.addPage()
    const s = students[i],
      x = 12 + (i % 2) * 96,
      y = 12 + Math.floor((i % 8) / 2) * 68
    pdf.setDrawColor(180)
    pdf.roundedRect(x, y, 90, 62, 3, 3)
    const code = await QRCode.toDataURL(`pdcfaster:student:${s.qrToken}`, {
      margin: 4,
      errorCorrectionLevel: 'M',
      width: 280,
    })
    pdf.addImage(code, 'PNG', x + 2, y + 2, 43, 43)
    pdf.setFontSize(10)
    pdf.text(pdf.splitTextToSize(s.name, 40), x + 47, y + 10)
    pdf.setFontSize(9)
    pdf.text(s.group, x + 47, y + 43)
    pdf.text('Credencial de asistencia · PDCFast', x + 4, y + 55)
  }
  pdf.save('credenciales-estudiantes.pdf')
}
export async function exportarCuaderno({ students, attendance, evidence, goals, lessons, period }) {
  const XLSX = await import('xlsx-js-style'),
    book = XLSX.utils.book_new()
  function sheet(name, rows) {
    const ws = XLSX.utils.aoa_to_sheet(rows)
    ws['!cols'] = rows[0].map((_, i) => ({ wch: i === 0 ? 30 : 24 }))
    rows[0].forEach((_, i) => {
      ws[XLSX.utils.encode_cell({ r: 0, c: i })].s = {
        font: { bold: true, color: { rgb: 'FFFFFF' } },
        fill: { fgColor: { rgb: '003DA5' } },
        alignment: { wrapText: true },
      }
    })
    ws['!autofilter'] = { ref: ws['!ref'] }
    XLSX.utils.book_append_sheet(book, ws, name)
  }
  const names = Object.fromEntries(students.map((s) => [s.id, s.name])),
    ids = new Set(students.map((s) => s.id))
  sheet('Estudiantes', [
    ['Nombre', 'Curso', 'Nacimiento', 'RUDE', 'Identificador'],
    ...students.map((s) => [s.name, s.group, s.birthDate, s.rude, s.id]),
  ])
  sheet('Asistencia', [
    ['Estudiante', 'Fecha', 'Estado', 'Periodo'],
    ...attendance
      .filter((a) => ids.has(a.studentId) && a.period === period)
      .map((a) => [names[a.studentId], a.date, a.status, a.period]),
  ])
  sheet('Evidencias', [
    [
      'Estudiante',
      'Fecha',
      'Ámbito',
      'Actividad',
      'Estado',
      'Instrumento',
      'Medida',
      'Unidad',
      'Apoyo',
      'Devolución',
      'Dimensión',
      'Nota sobre 100',
    ],
    ...evidence
      .filter((e) => ids.has(e.studentId) && e.period === period)
      .map((e) => [
        names[e.studentId],
        e.date,
        e.domain,
        e.activity,
        e.status,
        e.protocol,
        e.value,
        e.unit,
        e.adaptation,
        e.feedback,
        e.graded ? e.gradeDimension : '',
        e.graded ? e.score : '',
      ]),
  ])
  sheet('Resumen trimestral', [
    ['Estudiante', 'SER /10', 'SABER /45', 'HACER /40', 'AUTO /5', 'Nota /100', 'Estado'],
    ...students.map((s) => {
      const n = resumenNotas(evidence, s.id, period)
      return [
        s.name,
        ...n.dimensiones.map((d) =>
          d.promedio === null ? 'Pendiente' : Math.round(d.promedio * d.peso) / 100,
        ),
        n.total ?? 'Pendiente',
        n.completa ? 'Síntesis de evidencias registradas' : 'Faltan dimensiones',
      ]
    }),
  ])
  sheet('Objetivos', [
    [
      'Estudiante',
      'Ámbito',
      'Punto de partida',
      'Objetivo',
      'Actividad',
      'Apoyo en casa',
      'Revisar',
      'Alcanzado',
      'Apoyo en clase',
      'Clase vinculada',
      'Qué observar',
      'Evaluación de origen',
      'Estado del apoyo',
    ],
    ...goals
      .filter((g) => ids.has(g.studentId))
      .map((g) => [
        names[g.studentId],
        g.domain,
        g.baseline,
        g.objective,
        g.activity,
        g.home,
        g.reviewDate,
        g.achieved ? 'Sí' : 'En seguimiento',
        g.support || '',
        g.lessonDate || '',
        g.reviewCriterion || '',
        g.sourceAssessmentId || '',
        g.withdrawn ? 'Retirado' : g.approvedAt ? 'Aprobado' : '',
      ]),
  ])
  sheet('Revisión de apoyos', [
    [
      'Estudiante',
      'Objetivo',
      'Clase',
      'Fecha revisión',
      'Resultado',
      'Condiciones',
      'Observación',
    ],
    ...goals
      .filter((g) => ids.has(g.studentId) && g.period === period)
      .flatMap((g) =>
        (g.reviews || []).map((r) => [
          names[g.studentId],
          g.objective,
          g.lessonDate,
          r.date,
          r.result,
          r.conditions,
          r.observation,
        ]),
      ),
  ])
  sheet('Concreción curricular', [
    [
      'Curso',
      'Fecha',
      'PDC origen',
      'Objetivo',
      'Contenido',
      'Práctica',
      'Teoría',
      'Valoración',
      'Producción',
      'Evidencia',
      'Adaptaciones',
      'Reflexión',
      'Objetivo de aprendizaje',
      'Próximo paso',
      'Cierre guardado',
      'Actividades originales del PDC',
      'Materiales del PDC',
    ],
    ...lessons
      .filter((l) => l.period === period)
      .map((l) => [
        l.group,
        l.date,
        l.pdcId || '',
        l.objective,
        l.content,
        l.practica,
        l.teoria,
        l.valoracion,
        l.produccion,
        l.evidence,
        l.adaptations,
        l.reflection,
        l.learningObjective || '',
        l.nextStep || '',
        l.closedAt || '',
        l.sourceMoments || '',
        l.resources || '',
      ]),
  ])
  sheet('Lectura del informe', [
    ['Aspecto', 'Criterio'],
    ['Periodo', period],
    [
      'Notas',
      'Promedio por dimensión de evidencias curriculares observadas. SER 10, SABER 45, HACER 40, AUTO 5; Educación Regular.',
    ],
    [
      'Pendientes',
      'No equivalen a cero. No se calcula total hasta contar con las cuatro dimensiones.',
    ],
    ['Desarrollo', 'Las medidas no se convierten automáticamente en notas ni diagnósticos.'],
    [
      'Privacidad',
      'Este archivo docente contiene datos personales. Los informes familiares se exportan por estudiante.',
    ],
  ])
  XLSX.writeFile(book, `cuaderno-seguimiento-${period}.xlsx`)
}
export async function exportarInforme(report) {
  const [{ jsPDF }, { default: autoTable }] = await Promise.all([
    import('jspdf'),
    import('jspdf-autotable'),
  ])
  const pdf = new jsPDF()
  pdf.setFontSize(19)
  pdf.text('Informe de progreso educativo', 14, 20)
  pdf.setFontSize(11)
  pdf.text(
    pdf.splitTextToSize(
      `${report.nombre} · ${report.curso}\n${report.periodo} · Emitido: ${report.fecha}`,
      180,
    ),
    14,
    30,
  )
  autoTable(pdf, {
    startY: 47,
    head: [['Dimensión', 'Evidencias', 'Aporte ponderado']],
    body: report.notas.dimensiones.map((d) => [
      d.dimension,
      d.cantidad,
      d.promedio === null ? 'Pendiente' : `${((d.promedio * d.peso) / 100).toFixed(2)} / ${d.peso}`,
    ]),
  })
  const rows = [
    [
      'Asistencia registrada',
      `${report.asistencia.presentes} presencias en ${report.asistencia.registros} registros`,
    ],
    [
      'Síntesis curricular',
      report.notas.total === null
        ? 'Pendiente: faltan evidencias en alguna dimensión.'
        : `${report.notas.total} / 100`,
    ],
  ]
  report.progreso.forEach((p) =>
    rows.push([
      p.domain,
      `${p.protocol}: inicio ${p.inicio} ${p.unit}; último ${p.ultimo} ${p.unit}. ${p.cantidad} mediciones comparables. ${p.cambio === null ? 'Aún no hay comparación.' : `Diferencia: ${p.cambio} ${p.unit}; interpretar según la tarea.`}`,
    ]),
  )
  report.objetivos.forEach((g) =>
    rows.push([
      g.achieved ? 'Objetivo alcanzado' : 'Objetivo en seguimiento',
      `${g.objective}\nEn clase: ${g.activity}\nEn casa (voluntario): ${g.home || 'Sin actividad asignada'}\nRevisión: ${g.reviewDate}`,
    ]),
  )
  report.evidencias.forEach((e) =>
    rows.push([`${e.date} · ${e.domain}`, `${e.activity}\n${e.feedback || ''} · ${e.status}`]),
  )
  rows.push([
    'Cómo interpretar',
    'Describe lo observado; no es un diagnóstico ni demuestra por sí solo el efecto causal de las clases. Los resultados dependen también de las condiciones, los apoyos y el desarrollo.',
  ])
  autoTable(pdf, {
    startY: pdf.lastAutoTable.finalY + 8,
    head: [['Seguimiento', 'Detalle']],
    body: rows,
    columnStyles: { 0: { cellWidth: 45 } },
    styles: { fontSize: 10, cellPadding: 4 },
    margin: { top: 15, bottom: 18 },
  })
  pdf.save(`informe-${report.nombre.replace(/[^\p{L}\p{N} -]/gu, '')}-${report.periodo}.pdf`)
}
export async function exportarGuia(lesson) {
  const { Document, Packer, Paragraph, HeadingLevel, TextRun } = await import('docx')
  const children = [
    new Paragraph({ text: 'Guía de concreción curricular', heading: HeadingLevel.TITLE }),
    new Paragraph(`${lesson.group} · ${lesson.date} · ${lesson.period}`),
  ]
  for (const [label, field] of [
    ['Objetivo holístico del PDC', 'objective'],
    ['Objetivo de aprendizaje', 'learningObjective'],
    ['Contenido', 'content'],
    ['Actividades originales del PDC', 'sourceMoments'],
    ['Materiales del PDC', 'resources'],
    ['Práctica', 'practica'],
    ['Teoría', 'teoria'],
    ['Valoración', 'valoracion'],
    ['Producción', 'produccion'],
    ['Evidencia y criterio', 'evidence'],
    ['Adaptaciones y seguridad', 'adaptations'],
    ['Reflexión después de la clase', 'reflection'],
    ['Próximo paso', 'nextStep'],
  ]) {
    children.push(
      new Paragraph({ text: label, heading: HeadingLevel.HEADING_2 }),
      new Paragraph({
        children: [new TextRun(lesson[field] || 'Pendiente de completar por el docente')],
      }),
    )
  }
  descargar(
    await Packer.toBlob(new Document({ sections: [{ children }] })),
    `guia-concrecion-${lesson.date}.docx`,
  )
}
export { informeFamiliar }
