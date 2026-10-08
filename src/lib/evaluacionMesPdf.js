import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import {
  CASILLAS,
  casillaPorId,
  casillasPorEvidencia,
  evaluacionDelPdc,
  evidenciasDeClase,
} from './guiasClase/evidencias.js'
import { EVIDENCIAS_VOLEIBOL } from './guiasClase/voleibolEvaluacion.js'

/**
 * La evaluación de UN PDC (un mes) por evidencias, en PDF: lo que el maestro
 * necesita para calificar sin inventar nada.
 *
 *   1. Programación de evaluaciones (RM 0001/2026, Art. 6): clase, fecha, qué
 *      se califica, con qué instrumento y en qué casilla del registro.
 *   2. Clase por clase: la lista de cotejo o la clave de cada evidencia.
 *   3. Evaluación del PDC (clase 4): hoja del estudiante y clave del maestro.
 *   4. Planilla del mes, con el total de cada evidencia en la cabecera.
 *   5. Las 5 casillas de Saber y Hacer: cómo se llenan.
 *
 * Helvetica de jsPDF: sin flechas ni emojis (no están en WinAnsi).
 */
const M = 14
const AZUL = [30, 64, 120]
const GRIS = [100, 108, 120]
const NEGRO = [20, 24, 32]
const FONDO = [234, 240, 248]
const VERDE = [226, 240, 217]
const AMBAR = [255, 242, 204]

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : '____'
}

/** Abreviatura de una evidencia para la cabecera de la planilla. */
function codigo(p) {
  const base = {
    lecciones: 'Lec',
    fichas: 'Fic',
    resumen: 'Res',
    cuaderno: 'Cua',
    explica: 'Exp',
    tecnica: 'Téc',
    juego: 'Jue',
    marcas: 'Mar',
    retos: 'Ret',
    demostracion: 'Dem',
  }[p.casilla]
  const est = p.id.match(/:e(\d)$/)?.[1]
  return est ? `${base}${est}` : base
}

/** Qué número se escribe: aciertos (clave), puntos que cumple (cotejo) o logros (intentos). */
function seAnota(p) {
  if (p.casilla === 'lecciones' || p.casilla === 'fichas') return `aciertos de ${p.meta}`
  if (p.items) return `cuántos puntos cumple de ${p.meta}`
  return `cuántos logra de ${p.meta}`
}

/**
 * Lo que se califica en cada clase del mes. La última es la evaluación del PDC.
 * @param clases [{ numero, fecha, guia }] en orden
 */
export function planDelMes(clases = []) {
  return clases.map((c, i) => {
    const anterior = clases[i - 1]?.guia ?? null
    const ultima = i === clases.length - 1
    const ev = ultima ? evaluacionDelPdc(c.guia, anterior) : null
    return {
      ...c,
      esEvaluacion: Boolean(ev),
      evaluacion: ev,
      productos: ev ? ev.productos : evidenciasDeClase(c.guia, anterior),
    }
  })
}

export function crearEvaluacionMesPdf({
  config = {},
  curso,
  etiqueta = '',
  clases = [],
  notas = {},
  conProyecto = false,
}) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const util = ancho - 2 * M
  const plan = planDelMes(clases)
  const todos = plan.flatMap((c) => c.productos.map((p) => ({ ...p, clase: c })))
  let y = M

  const nuevaHoja = (orientacion = 'portrait') => {
    doc.addPage('letter', orientacion)
    y = M + 2
  }
  const titulo = (texto, color = AZUL) => {
    if (y > doc.internal.pageSize.getHeight() - 40) nuevaHoja()
    y += 3
    doc.setFillColor(...color)
    doc.rect(M, y - 4.6, doc.internal.pageSize.getWidth() - 2 * M, 7, 'F')
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(11)
    doc.setTextColor(255, 255, 255)
    doc.text(texto, M + 2, y)
    y += 7
  }
  const parrafo = (texto, { tam = 9.5, color = NEGRO, negrita = false, sangria = 0 } = {}) => {
    const w = doc.internal.pageSize.getWidth() - 2 * M
    doc.setFont('helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(tam)
    doc.setTextColor(...color)
    const lineas = doc.splitTextToSize(texto, w - sangria)
    if (y + lineas.length * tam * 0.42 > doc.internal.pageSize.getHeight() - 14) nuevaHoja()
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

  // ── 1. Programación de evaluaciones ──
  doc.setFont('helvetica', 'bold')
  doc.setFontSize(14)
  doc.setTextColor(...AZUL)
  doc.text(`PROGRAMACIÓN DE EVALUACIONES · ${etiqueta}`.toUpperCase(), ancho / 2, y + 4, {
    align: 'center',
  })
  y += 10
  tabla({
    body: [
      ['Curso', curso?.label ?? '', 'Área', config.area ?? ''],
      ['Unidad educativa', config.institucion ?? '', 'Maestro/a', config.maestro ?? ''],
    ],
    columnStyles: { 0: { fontStyle: 'bold', cellWidth: 30 }, 2: { fontStyle: 'bold', cellWidth: 22 } },
  })
  parrafo(
    'Cada nota sale de una CLAVE de respuestas (aciertos) o de una LISTA DE COTEJO (puntos que cumple): nada se califica a ojo. Cada evidencia va a una de las 5 casillas de su dimensión en el registro (RM 0001/2026, Arts. 6 y 29).',
    { tam: 8.5, color: GRIS },
  )
  tabla({
    head: [['Clase', 'Fecha', 'Qué se califica', 'Cuándo', 'Instrumento', 'Casilla']],
    body: todos.map((p) => [
      p.clase.esEvaluacion ? `${p.clase.numero} (Ev. PDC)` : String(p.clase.numero),
      ddmm(p.clase.fecha),
      p.titulo,
      p.cuando,
      p.items && !p.id.endsWith(':leccion') && p.casilla !== 'fichas' ? `Cotejo (${p.meta})` : `Sobre ${p.meta}`,
      `${casillaPorId(p.casilla)?.nombre} (${p.dimension === 'saber' ? 'Saber' : 'Hacer'})`,
    ]),
    styles: { fontSize: 7.8, cellPadding: 1.1, textColor: NEGRO, lineWidth: 0.1 },
    columnStyles: {
      0: { cellWidth: 16, halign: 'center' },
      1: { cellWidth: 12, halign: 'center' },
      3: { cellWidth: 30 },
      4: { cellWidth: 20, halign: 'center' },
      5: { cellWidth: 34 },
    },
    didParseCell: (d) => {
      if (d.section !== 'body') return
      const p = todos[d.row.index]
      if (p?.clase.esEvaluacion) d.cell.styles.fillColor = AMBAR
    },
  })

  // ── 2. Clase por clase ──
  for (const c of plan) {
    nuevaHoja()
    const tema = c.guia?.titulo ?? ''
    titulo(
      c.esEvaluacion
        ? `Clase ${c.numero} · ${ddmm(c.fecha)} · EVALUACIÓN DEL PDC`
        : `Clase ${c.numero} · ${ddmm(c.fecha)} · ${tema}`,
    )
    if (c.esEvaluacion) {
      tabla({
        head: [['Minutos', 'Qué se hace']],
        body: [
          ['0-10', 'Calentamiento. Explicar las estaciones.'],
          ['10-25', `Lección: ${c.evaluacion.titulo} (5 preguntas, hoja del estudiante). Mientras escriben, revisas los cuadernos.`],
          ['25-60', 'Circuito de estaciones: rotan en grupos y cuentan en parejas; tú supervisas una estación por vez.'],
          conProyecto
            ? ['60-80', 'Ensayo del proyecto de demostración.']
            : ['60-80', `Juego final: ${c.guia?.juego ?? 'mini torneo'}`],
        ],
        columnStyles: { 0: { cellWidth: 18, halign: 'center' } },
      })
    } else if (conProyecto) {
      parrafo('Los últimos 20 minutos de esta clase son ensayo del proyecto de demostración.', {
        tam: 8.5,
        color: GRIS,
      })
    }
    for (const p of c.productos) {
      parrafo(`${p.titulo}`, { negrita: true })
      parrafo(
        `${p.cuando} · Casilla: ${casillaPorId(p.casilla)?.nombre} (${p.dimension === 'saber' ? 'Saber' : 'Hacer'}) · Se anota: ${seAnota(p)}`,
        { tam: 8.5, color: GRIS },
      )
      if (p.items && p.id.endsWith(':leccion')) {
        tabla({
          head: [['N°', 'Pregunta', 'Respuesta correcta (clave)']],
          body: c.evaluacion.leccion.map((q, i) => [i + 1, q.p, q.r]),
          columnStyles: { 0: { cellWidth: 9, halign: 'center' }, 2: { cellWidth: 70 } },
        })
      } else if (p.items) {
        const esClave = p.casilla === 'fichas'
        tabla({
          head: [[esClave ? 'Clave: respuestas correctas' : 'Lista de cotejo: un punto por cada uno', '']],
          body: p.items.map((t, i) => [`${i + 1}. ${t}`, esClave ? '' : 'Sí / No']),
          columnStyles: { 1: { cellWidth: 20, halign: 'center' } },
          styles: { fontSize: 8.3, cellPadding: 1.1, textColor: NEGRO, lineWidth: 0.1 },
        })
      } else y += 1
    }
    const reto = EVIDENCIAS_VOLEIBOL[c.guia?.id]?.reto
    const casa = EVIDENCIAS_VOLEIBOL[c.guia?.id]?.casa
    if (!c.esEvaluacion && (reto || casa)) {
      titulo('Para la casa (se revisa la clase siguiente)', [90, 120, 90])
      if (casa) parrafo(`Cuadernillo: «${c.guia?.pagina?.titulo}»`, { negrita: true })
      if (reto) parrafo(`Reto: ${reto.que}  ${reto.anota}`)
    }
  }

  // ── 3. Hoja del estudiante: la lección ──
  const ev = plan.find((c) => c.esEvaluacion)?.evaluacion
  if (ev) {
    nuevaHoja()
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(13)
    doc.setTextColor(...NEGRO)
    doc.text(`Lección: ${ev.titulo}`, ancho / 2, y + 4, { align: 'center' })
    y += 12
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(10)
    doc.text('Nombre: _______________________________________   Curso: ________   Fecha: ________', M, y)
    y += 10
    ev.leccion.forEach((q, i) => {
      parrafo(`${i + 1}. ${q.p}`, { negrita: true, tam: 10.5 })
      if (q.opciones) {
        q.opciones.forEach((o, k) => parrafo(`(   )  ${String.fromCharCode(97 + k)}) ${o}`, { sangria: 4, tam: 10 }))
        y += 2
      } else {
        doc.setDrawColor(...GRIS)
        doc.setLineWidth(0.2)
        for (let l = 0; l < 2; l++) {
          doc.line(M, y + 3, M + util, y + 3)
          y += 7
        }
        y += 2
      }
    })
    parrafo('Aciertos: ____ de 5', { negrita: true })
  }

  // ── 4. Planilla del mes ──
  nuevaHoja('landscape')
  titulo(`Planilla del mes · ${curso?.label ?? ''} · ${etiqueta}`)
  const columnas = todos.map((p) => `C${p.clase.numero} ${codigo(p)}\n/${p.meta}`)
  const estudiantes = curso?.students ?? []
  tabla({
    head: [['N°', 'APELLIDOS Y NOMBRES', ...columnas]],
    body: estudiantes.map((s, i) => [
      i + 1,
      s.name,
      ...todos.map((p) => notas[s.name]?.[p.id] ?? ''),
    ]),
    styles: { fontSize: 7, cellPadding: 0.8, textColor: NEGRO, lineWidth: 0.1, minCellHeight: 5.2, halign: 'center' },
    headStyles: { fillColor: FONDO, textColor: NEGRO, fontStyle: 'bold', fontSize: 6.3, halign: 'center' },
    columnStyles: { 0: { cellWidth: 7 }, 1: { cellWidth: 52, halign: 'left' } },
  })
  parrafo(
    'C1 = clase 1. Lec lección · Fic ficha · Res resumen · Cua cuaderno · Exp explica · Téc técnica · Jue en el juego · Mar marcas · Ret reto en casa. Debajo, el total: se anota cuántos de ese total.',
    { tam: 7.8, color: GRIS },
  )

  // ── 5. Las 5 casillas ──
  titulo('Así llegan al registro: las 5 casillas de Saber y de Hacer')
  const filas = estudiantes.map((s, i) => {
    const c = casillasPorEvidencia(notas[s.name] ?? {}, todos)
    const fmt = (v) => (v === null ? '' : String(v))
    return [
      i + 1,
      s.name,
      ...c.saber.map(fmt),
      fmt(c.promedio.saber),
      ...c.hacer.map(fmt),
      fmt(c.promedio.hacer),
    ]
  })
  tabla({
    head: [
      [
        { content: '', colSpan: 2 },
        { content: 'SABER (45)', colSpan: 6, styles: { fillColor: AMBAR } },
        { content: 'HACER (40)', colSpan: 6, styles: { fillColor: VERDE } },
      ],
      [
        'N°',
        'APELLIDOS Y NOMBRES',
        ...CASILLAS.saber.map((c) => c.nombre),
        'Prom.',
        ...CASILLAS.hacer.map((c) => c.nombre),
        'Prom.',
      ],
    ],
    body: filas,
    styles: { fontSize: 7, cellPadding: 0.8, textColor: NEGRO, lineWidth: 0.1, minCellHeight: 5.2, halign: 'center' },
    headStyles: { fillColor: FONDO, textColor: NEGRO, fontStyle: 'bold', fontSize: 6.5, halign: 'center' },
    columnStyles: { 0: { cellWidth: 7 }, 1: { cellWidth: 52, halign: 'left' } },
  })
  parrafo(
    'Cada casilla es el promedio de las notas de ese tipo en el trimestre, en puntos de su dimensión: 4 de 5 en una lección = 36 de 45. Una casilla en blanco no es cero: todavía no hay notas de ese tipo. La casilla Demostración se llena con el proyecto de fin de trimestre; la evaluación final suma a Lecciones.',
    { tam: 8, color: GRIS },
  )

  const total = doc.getNumberOfPages()
  for (let i = 1; i <= total; i++) {
    doc.setPage(i)
    doc.setFont('helvetica', 'normal')
    doc.setFontSize(7.5)
    doc.setTextColor(...GRIS)
    doc.text(
      `Evaluación del PDC · ${curso?.label ?? ''} · ${etiqueta} · Hoja ${i} de ${total}`,
      doc.internal.pageSize.getWidth() / 2,
      doc.internal.pageSize.getHeight() - 6,
      { align: 'center' },
    )
  }
  return doc
}
