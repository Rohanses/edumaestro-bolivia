import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import {
  RESULTADOS_LOGRO,
  comoSeEvalua,
  esDeEducacionFisica,
  listaDeNivelacion,
} from './evaluacionLogros.js'

/**
 * La evaluación de logros del trimestre en PDF (ver lib/evaluacionLogros.js):
 * qué se evalúa y cómo, la clase en que se toma, la planilla con los nombres y
 * la lista de nivelación. Es del maestro: lleva nombres.
 *
 * Helvetica de jsPDF: nada de flechas ni emojis, que no están en WinAnsi.
 */
const M = 14
const AZUL = [30, 64, 120]
const GRIS = [100, 108, 120]
const NEGRO = [20, 24, 32]
const FONDO = [234, 240, 248]
const DIMENSION = { hacer: 'Hacer', saber: 'Saber' }

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : '____'
}

export function crearEvaluacionLogrosPdf({
  config = {},
  curso,
  cursos,
  etiqueta,
  periodo,
  items = [],
  fecha = '',
  conDemostracion = false,
  delPeriodo = {},
  delPeriodoDe,
  claveDe,
}) {
  // Varios paralelos con los mismos PDC (05-10-2026): lo que se evalúa una vez;
  // planilla y nivelación, una por paralelo.
  const lista = (cursos?.length ? cursos : [curso]).filter(Boolean)
  const nombre = etiqueta || curso?.label || lista[0]?.label || ''
  const marcasDe = (c) => (delPeriodoDe ? delPeriodoDe(c) : delPeriodo)
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const alto = doc.internal.pageSize.getHeight()
  const util = ancho - 2 * M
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
  const parrafo = (texto, { tam = 9.5, color = NEGRO, negrita = false } = {}) => {
    doc.setFont('helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(tam)
    doc.setTextColor(...color)
    const lineas = doc.splitTextToSize(texto, util)
    doc.text(lineas, M, y)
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
  doc.text('EVALUACIÓN DE LOGROS DE APRENDIZAJE', ancho / 2, y + 4, { align: 'center' })
  y += 10
  tabla({
    body: [
      ['Curso', nombre, 'Trimestre', periodo?.label ?? ''],
      ['Área', config.area ?? '', 'Fecha', ddmm(fecha)],
      ['Maestro/a', config.maestro ?? '', 'Unidad educativa', config.institucion ?? ''],
    ],
    columnStyles: {
      0: { fontStyle: 'bold', cellWidth: 26 },
      2: { fontStyle: 'bold', cellWidth: 30 },
    },
  })
  parrafo(
    'Al finalizar el trimestre (Reglamento de Evaluación, Art. 61), para ver qué se logró de los tres PDC y planificar la nivelación. No suma puntos: la nota del trimestre sale de los PDC y la autoevaluación (RM 0001/2026, Art. 29).',
    { tam: 8.5, color: GRIS },
  )

  titulo('Qué se evalúa: lo central de cada PDC del trimestre')
  if (!items.length) {
    parrafo(
      'Este trimestre todavía no tiene PDC conectados en el cuaderno: conéctalos en «Mis PDC».',
      {
        color: [180, 40, 40],
      },
    )
  } else {
    tabla({
      head: [['', 'PDC', 'Dimensión', 'Criterio', 'Cómo se toma']],
      body: items.map((it, i) => [
        `P${i + 1}`,
        String(it.pdc),
        DIMENSION[it.dimension],
        it.texto,
        comoSeEvalua(it, { conDemostracion, area: config.area }),
      ]),
      columnStyles: {
        0: { cellWidth: 9, halign: 'center', fontStyle: 'bold' },
        1: { cellWidth: 11, halign: 'center' },
        2: { cellWidth: 20 },
      },
    })
  }

  titulo('La clase de la evaluación (80 min)')
  tabla({
    head: [['Minutos', 'Qué se hace']],
    body: conDemostracion
      ? [
          ['0-10', 'Calentamiento.'],
          [
            '10-40',
            'Preguntas cortas de Saber, de a uno o en grupos pequeños, mientras los demás practican.',
          ],
          [
            '40-65',
            'Autoevaluación: cada uno llena su ficha (la autoevaluación va junto a esta evaluación).',
          ],
          ['65-80', 'Cierre: qué logramos este trimestre y qué vamos a reforzar.'],
        ]
      : esDeEducacionFisica(config.area)
        ? [
            ['0-10', 'Calentamiento.'],
            [
              '10-45',
              'Circuito de estaciones prácticas (Hacer): el maestro observa y marca en la planilla.',
            ],
            ['45-60', 'Preguntas cortas de Saber, orales o escritas.'],
            [
              '60-75',
              'Autoevaluación: cada uno llena su ficha (la autoevaluación va junto a esta evaluación).',
            ],
            ['75-80', 'Cierre: qué logramos este trimestre y qué vamos a reforzar.'],
          ]
        : [
            ['0-10', 'Inicio: recordamos lo trabajado en los tres PDC del trimestre.'],
            [
              '10-45',
              'Tarea práctica (Hacer): cada uno la resuelve o la produce; el maestro observa y marca en la planilla.',
            ],
            ['45-60', 'Preguntas cortas de Saber, orales o escritas.'],
            [
              '60-75',
              'Autoevaluación: cada uno llena su ficha (la autoevaluación va junto a esta evaluación).',
            ],
            ['75-80', 'Cierre: qué logramos este trimestre y qué vamos a reforzar.'],
          ],
    columnStyles: { 0: { cellWidth: 18, halign: 'center' } },
  })
  if (conDemostracion)
    parrafo(
      'La parte práctica (Hacer) se toma en la demostración y sus ensayos: márcala en la planilla con lo que viste allí.',
      { tam: 9, color: GRIS },
    )
  parrafo(
    `Se marca: ${RESULTADOS_LOGRO.map((r) => `${r.valor} = ${r.etiqueta}`).join(' · ')}. Los estudiantes con adaptación se evalúan con su criterio adaptado.`,
    { tam: 9 },
  )

  const nivelar = lista.flatMap((c) =>
    listaDeNivelacion({ curso: c, items, delPeriodo: marcasDe(c), claveDe }).map((n) => ({
      ...n,
      curso: c,
    })),
  )

  // ── La planilla (una por paralelo) ──
  for (const c of lista) {
    const aNivelar = new Set(nivelar.filter((n) => n.curso === c).map((n) => n.clave))
    doc.addPage('letter', 'portrait')
    y = M + 2
    titulo(`Planilla · ${c?.label ?? ''} · ${periodo?.label ?? ''}`)
    tabla({
      head: [['N°', 'APELLIDOS Y NOMBRES', ...items.map((_, i) => `P${i + 1}`), 'NIVELAR']],
      body: (c?.students ?? []).map((s, i) => {
        const r = marcasDe(c)?.[claveDe(s, c)] ?? {}
        return [
          i + 1,
          s.name,
          ...items.map((it) => r[it.id] ?? ''),
          aNivelar.has(claveDe(s, c)) ? 'Sí' : '',
        ]
      }),
      styles: {
        fontSize: 7.5,
        cellPadding: 0.9,
        textColor: NEGRO,
        lineWidth: 0.1,
        minCellHeight: 5,
      },
      columnStyles: {
        0: { cellWidth: 8, halign: 'center' },
        ...Object.fromEntries(items.map((_, k) => [k + 2, { cellWidth: 12, halign: 'center' }])),
        [items.length + 2]: { cellWidth: 18, halign: 'center' },
      },
    })
  }

  // ── Nivelación ──
  titulo('Lista de nivelación')
  if (nivelar.length) {
    tabla({
      head: [['Estudiante', 'Qué reforzar']],
      body: nivelar.map((n) => [
        lista.length > 1 ? `${n.estudiante.name} (${n.curso.label})` : n.estudiante.name,
        n.puntos.map((p) => `${DIMENSION[p.dimension]} (PDC ${p.pdc}): ${p.texto}`).join('\n'),
      ]),
      columnStyles: { 0: { cellWidth: 55 } },
    })
  } else {
    parrafo(
      'Cuando marques la planilla en la app, aquí sale quién necesita nivelación y en qué. A mano: anota a quien tenga alguna N, o P en la mitad o más.',
      { tam: 9, color: GRIS },
    )
  }
  parrafo(
    // En el 3.er trimestre no hay «siguiente»: se nivela antes del cierre de
    // la gestión, con la segunda instancia que propone la Comisión (Art. 6).
    /3/.test(String(periodo?.id ?? ''))
      ? 'Último trimestre: la nivelación se trabaja antes del cierre de la gestión, con reforzamiento y una segunda oportunidad de mostrar lo aprendido (RM 0001/2026, Art. 50; Reglamento, Arts. 6 y 62).'
      : 'La nivelación se trabaja en las primeras clases del trimestre siguiente, con reforzamiento y otra oportunidad de mostrar lo aprendido (RM 0001/2026, Art. 50; Reglamento, Art. 62).',
    { tam: 8.5, color: GRIS },
  )

  const total = doc.getNumberOfPages()
  for (let i = 1; i <= total; i++) {
    doc.setPage(i)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(...GRIS)
    doc.text(`Evaluación de logros · ${nombre} · Hoja ${i} de ${total}`, ancho / 2, alto - 6, {
      align: 'center',
    })
  }
  return doc
}
