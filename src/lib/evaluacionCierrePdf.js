import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { esDeEducacionFisica } from './evaluacionLogros.js'

/**
 * La evaluación de cierre de un PDC en PDF (ver lib/evaluacionCierre.js): para
 * el maestro, cómo se toma y la planilla con nombres; para fotocopiar, la hoja
 * de preguntas del estudiante.
 *
 * Helvetica de jsPDF: nada de flechas ni emojis, que no están en WinAnsi.
 */
const M = 14
const AZUL = [30, 64, 120]
const GRIS = [100, 108, 120]
const NEGRO = [20, 24, 32]
const FONDO = [234, 240, 248]

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : '____'
}

export function crearEvaluacionCierrePdf({
  config = {},
  curso,
  cursos,
  etiqueta,
  mes,
  evaluacion,
}) {
  // Varios paralelos con el mismo PDC (05-10-2026): el instrumento una vez y
  // una planilla por paralelo.
  const lista = (cursos?.length ? cursos : [curso]).filter(Boolean)
  const nombre = etiqueta || curso?.label || lista[0]?.label || ''
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const util = ancho - 2 * M
  const { estaciones, preguntas, ser, fecha } = evaluacion
  const fisica = esDeEducacionFisica(config.area)
  let y = M

  const titulo = (texto) => {
    if (y > alto - 40) {
      doc.addPage('letter', 'portrait')
      y = M + 2
    }
    y += 3
    doc.setFillColor(...AZUL)
    doc.rect(M, y - 4.6, util, 7, 'F')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.setTextColor(255, 255, 255)
    doc.text(texto, M + 2, y)
    y += 7
  }
  const parrafo = (texto, { tam = 9.5, color = NEGRO, sangria = 0 } = {}) => {
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(tam)
    doc.setTextColor(...color)
    const lineas = doc.splitTextToSize(texto, util - sangria)
    doc.text(lineas, M + sangria, y)
    y += lineas.length * tam * 0.42 + 1.6
  }
  const tabla = (opciones) => {
    autoTable(doc, {
      startY: y,
      margin: { left: M, right: M },
      theme: 'grid',
      styles: { fontSize: 8.5, cellPadding: 1.4, textColor: NEGRO, lineWidth: 0.1 },
      headStyles: { fillColor: FONDO, textColor: NEGRO, fontStyle: 'bold' },
      ...opciones,
    })
    y = doc.lastAutoTable.finalY + 4
  }

  doc.setFont('helvetica', 'bold')
  doc.setFontSize(14)
  doc.setTextColor(...AZUL)
  doc.text(`EVALUACIÓN DE CIERRE · ${mes?.etiqueta ?? ''}`.toUpperCase(), ancho / 2, y + 4, {
    align: 'center',
  })
  y += 10
  tabla({
    body: [
      ['Curso', nombre, 'Área', config.area ?? ''],
      ['Fecha', `${ddmm(fecha)} (última clase del PDC)`, 'Maestro/a', config.maestro ?? ''],
    ],
    columnStyles: {
      0: { fontStyle: 'bold', cellWidth: 20 },
      2: { fontStyle: 'bold', cellWidth: 22 },
    },
  })
  parrafo(
    'Es la evidencia final del PDC (evaluación permanente y continua, Reglamento de Evaluación, Art. 60): se anota al evaluar esa clase en la app y entra con los criterios del PDC. No es una nota aparte.',
    { tam: 8.5, color: GRIS },
  )

  titulo('La clase (80 min)')
  tabla({
    head: [['Minutos', 'Qué se hace']],
    // En Educación Física, circuito en la cancha; en las demás áreas, tarea en el aula.
    body: [
      fisica
        ? ['0-10', 'Calentamiento y explicación de las estaciones.']
        : ['0-10', 'Inicio: recordamos lo trabajado en el PDC.'],
      fisica
        ? [
            '10-45',
            'Circuito de estaciones prácticas (Hacer): el maestro observa y marca en la planilla.',
          ]
        : [
            '10-45',
            'Tareas prácticas (Hacer): cada uno las resuelve o las produce; el maestro observa y marca en la planilla.',
          ],
      ['45-65', 'Preguntas de Saber: hoja del estudiante, o de forma oral para quien lo necesite.'],
      ['65-80', 'Cierre: qué aprendimos en este PDC y qué reforzamos en el siguiente.'],
    ],
    columnStyles: { 0: { cellWidth: 18, halign: 'center' } },
  })

  titulo(fisica ? 'Hacer: estaciones del circuito' : 'Hacer: tareas prácticas')
  if (estaciones.length)
    tabla({
      head: [['', 'Qué demuestra', 'Cómo se mide']],
      body: estaciones.map((e, i) => [`E${i + 1}`, e.que, e.medida]),
      columnStyles: {
        0: { cellWidth: 10, halign: 'center', fontStyle: 'bold' },
        2: { cellWidth: 46 },
      },
    })
  else parrafo('Este PDC no tiene criterios de Hacer en el cuaderno.', { color: GRIS })

  titulo('Saber: preguntas')
  preguntas.forEach((p, i) => parrafo(`${i + 1}.  ${p}`, { sangria: 2 }))
  if (!preguntas.length) parrafo('Sin temas del PDC en el cuaderno.', { color: GRIS })

  titulo('Ser: lo que se observa durante la clase')
  ;(ser.length ? ser : ['Respeta las reglas y a sus compañeros.']).forEach((t) =>
    parrafo(`•  ${t}`, { sangria: 2 }),
  )
  parrafo('Los estudiantes con adaptación se evalúan con su criterio adaptado del PDC.', {
    tam: 8.5,
    color: GRIS,
  })

  // ── Planilla (una por paralelo) ──
  for (const c of lista) {
    doc.addPage('letter', 'portrait')
    y = M + 2
    titulo(`Planilla · ${c?.label ?? ''} · ${mes?.etiqueta ?? ''}`)
    tabla({
      head: [
        [
          'N°',
          'APELLIDOS Y NOMBRES',
          ...estaciones.map((_, i) => `E${i + 1}`),
          `SABER (${preguntas.length})`,
          'SER',
        ],
      ],
      body: (c?.students ?? []).map((s, i) => [i + 1, s.name, ...estaciones.map(() => ''), '', '']),
      styles: {
        fontSize: 7.5,
        cellPadding: 0.9,
        textColor: NEGRO,
        lineWidth: 0.1,
        minCellHeight: 5,
      },
      columnStyles: {
        0: { cellWidth: 8, halign: 'center' },
        ...Object.fromEntries(
          estaciones.map((_, k) => [k + 2, { cellWidth: 14, halign: 'center' }]),
        ),
        [estaciones.length + 2]: { cellWidth: 18, halign: 'center' },
        [estaciones.length + 3]: { cellWidth: 14, halign: 'center' },
      },
    })
  }

  // ── Hoja del estudiante (para fotocopiar) ──
  if (preguntas.length) {
    doc.addPage('letter', 'portrait')
    y = M + 2
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(13)
    doc.setTextColor(...NEGRO)
    doc.text(`Lo que aprendí · ${mes?.etiqueta ?? ''}`, ancho / 2, y + 4, { align: 'center' })
    y += 12
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(10)
    doc.text(
      'Nombre: ______________________________________________   Curso: __________   Fecha: ________',
      M,
      y,
    )
    y += 10
    preguntas.forEach((p, i) => {
      doc.setFont('helvetica', 'bold')
      doc.setFontSize(10.5)
      const lineas = doc.splitTextToSize(`${i + 1}. ${p}`, util)
      doc.text(lineas, M, y)
      y += lineas.length * 4.8 + 2
      doc.setDrawColor(...GRIS)
      doc.setLineWidth(0.2)
      for (let l = 0; l < 3; l++) {
        doc.line(M, y + 4, M + util, y + 4)
        y += 7
      }
      y += 3
    })
  }

  const total = doc.getNumberOfPages()
  for (let i = 1; i <= total; i++) {
    doc.setPage(i)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(...GRIS)
    doc.text(
      `Evaluación de cierre · ${nombre} · ${mes?.etiqueta ?? ''} · Hoja ${i} de ${total}`,
      ancho / 2,
      alto - 6,
      { align: 'center' },
    )
  }
  return doc
}
