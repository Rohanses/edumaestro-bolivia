import { AVISO_INICIAL, SITUACIONES, resumirInicial } from './evaluacionInicial.js'

export async function exportarInicial(student, record) {
  const [{ jsPDF }, { default: autoTable }] = await Promise.all([
    import('jspdf'),
    import('jspdf-autotable'),
  ])
  const motor = record.motorSnapshot
  if (!motor) throw new Error('Falta la versión del instrumento en este registro.')
  const pdf = new jsPDF()
  let y = 18
  function paragraph(text, size = 10) {
    pdf.setFontSize(size)
    for (const line of pdf.splitTextToSize(String(text || 'Sin registro'), 175)) {
      if (y > 276) {
        pdf.addPage()
        y = 18
      }
      pdf.text(line, 18, y)
      y += 5
    }
    y += 3
  }
  const result = resumirInicial(record, motor)
  paragraph('Informe de observación educativa inicial', 16)
  paragraph(`${student.name} · Curso ${student.group}`)
  paragraph(`${motor.name} · ${record.motorVersion} · ${record.date}`)
  paragraph(
    `Estado: ${record.assessmentComplete ? 'Formulario finalizado' : 'Borrador parcial'}. ${result.observed}/${result.total} tareas observadas; ${result.notObserved} no observadas, no realizadas o interrumpidas.`,
  )
  paragraph(AVISO_INICIAL)
  paragraph(
    `Docente: ${record.teacher || 'No registrado'}. Nacimiento: ${student.birthDate || 'No registrado; no se infiere edad por curso'}.`,
  )
  paragraph(`Condiciones: ${record.context}`)
  paragraph(
    `Apoyos y adaptaciones: ${record.adaptations || 'No consignados; no equivale a ausencia de apoyos'}`,
  )
  autoTable(pdf, {
    startY: y,
    head: [['Ítem y fecha', 'Resultado observado', 'Nota / motivo']],
    body: motor.items.map((i) => {
      const a = record.answers?.[i.id]
      const level = [...i.levels, ...SITUACIONES].find((l) => l.id === a?.level)
      return [
        i.name + '\n' + (a?.date || record.date),
        level ? `${level.label}: ${level.description}` : 'Pendiente',
        a?.note || 'Sin anotación adicional',
      ]
    }),
    styles: { fontSize: 9, cellPadding: 3 },
    margin: { left: 18, right: 18, top: 18, bottom: 18 },
  })
  y = pdf.lastAutoTable.finalY + 10
  paragraph('Logros bajo las condiciones y apoyos registrados', 12)
  paragraph(
    result.strengths.join('; ') ||
      'No se registraron aún tareas en «Realiza lo acordado». No implica ausencia de capacidades.',
  )
  paragraph('Oportunidades para la enseñanza', 12)
  result.practice.forEach((p) => paragraph(`${p.name}: ${p.support}`))
  if (!result.practice.length)
    paragraph('Continuar el seguimiento; esta sesión no descarta dificultades en otros contextos.')
  paragraph(`Síntesis del docente: ${record.summary || 'Pendiente'}`)
  paragraph(
    `Seguimiento elegido por el docente: ${record.followUp || 'Pendiente'}. Revisión: ${record.reviewDate || 'Por acordar'}.`,
  )
  paragraph(
    'Para conversar con familia o profesional: ¿se repite en otros momentos?, ¿afecta el juego o tareas cotidianas?, ¿qué apoyos ayudan?, ¿qué necesita valorarse? No se atribuyen causas clínicas a partir de estos resultados.',
  )
  paragraph(
    'Fuentes de orientación y límites (no validan esta rúbrica): CanChild, recursos para escuela y familia: https://canchild.ca/diagnoses/developmental-coordination-disorder/workshops/ · Move!, seguimiento educativo: https://www.oph.fi/en/move-0',
    8,
  )
  pdf.save(`evaluacion-inicial-${motor.id}-${record.date}.pdf`)
}
