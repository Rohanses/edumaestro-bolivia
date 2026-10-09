import { COMPRIMIR } from './pdfComprimido.js'
import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { casillaPorId, evaluacionDelPdc, evidenciasDeClase, tareaDeCasa } from './guiasClase/evidencias.js'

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

const DIMENSION = { ser: 'Ser', saber: 'Saber', hacer: 'Hacer' }

/** Con qué se califica. Lo que no trae total (notas de antes) no imprime «Sobre undefined». */
function instrumento(p) {
  if (p.items && !p.id.endsWith(':leccion') && p.casilla !== 'fichas') return `Cotejo (${p.meta ?? p.items.length})`
  if (p.meta) return `Sobre ${p.meta}`
  return p.medicion === 'cotejo' ? 'Cotejo' : 'Escala 1 a 3'
}

/** Qué número se escribe: aciertos (clave), puntos que cumple (cotejo) o logros (intentos). */
function seAnota(p) {
  if (p.casilla === 'lecciones' || p.casilla === 'fichas') return `aciertos de ${p.meta}`
  if (p.items) return `cuántos puntos cumple de ${p.meta}`
  return p.meta ? `cuántos logra de ${p.meta}` : 'su nivel (1, 2 o 3)'
}

/**
 * Lo que se califica en cada clase del mes. La última es la evaluación del PDC.
 * @param clases [{ numero, fecha, guia }] en orden
 */
export function planDelMes(clases = []) {
  return clases.map((c, i) => {
    const anterior = clases[i - 1]?.guia ?? null
    // Las clases del cuaderno ya traen sus productos (clasesDelMes.js); las del
    // ejemplo, sólo la guía.
    const yaArmada = Array.isArray(c.productos)
    const esEvaluacion = yaArmada
      ? c.productos.some((p) => /^pdc-.*:leccion$/.test(p.id))
      : i === clases.length - 1
    const ev = esEvaluacion ? evaluacionDelPdc(c.guia, anterior) : null
    return {
      ...c,
      esEvaluacion: Boolean(ev),
      evaluacion: ev,
      productos: yaArmada
        ? c.productos.filter((p) => p.items || p.casilla)
        : ev
          ? ev.productos
          : evidenciasDeClase(c.guia, anterior),
    }
  })
}

export function crearEvaluacionMesPdf({
  config = {},
  curso,
  etiqueta = '',
  clases = [],
  notas = {},
  notaDe = (s, c, p) => notas[s.name]?.[p.id],
  conProyecto = false,
}) {
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const util = ancho - 2 * M
  const plan = planDelMes(clases)
  // Las clases del cuaderno dicen cuáles ensayan; el ejemplo, todas si hay proyecto.
  const conEnsayos = plan.some((c) => 'ensayo' in c)
  const ensayaHoy = (c) => (conEnsayos ? Boolean(c.ensayo) : conProyecto)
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
    head: [['Clase', 'Fecha', 'Qué se califica', 'Cuándo', 'Instrumento', 'Tipo (dimensión)']],
    body: todos.map((p) => [
      p.clase.esEvaluacion ? `${p.clase.numero} (Ev. PDC)` : String(p.clase.numero),
      ddmm(p.clase.fecha),
      p.titulo,
      p.cuando ?? '',
      instrumento(p),
      `${casillaPorId(p.casilla)?.nombre ?? ''} (${DIMENSION[p.dimension] ?? 'Hacer'})`,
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
  // Una hoja nueva para la primera; las demás siguen debajo mientras quepan
  // (09-10-2026): una clase con 3 renglones ocupaba una hoja entera, y el
  // título ya salta de hoja solo cuando no queda lugar.
  for (const [k, c] of plan.entries()) {
    if (k === 0) nuevaHoja()
    else y += 4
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
          ensayaHoy(c)
            ? ['60-80', `Ensayo del proyecto${c.ensayo ? ` (${c.ensayo.objetivo})` : ''}.`]
            : ['60-80', `Juego final: ${c.guia?.juego ?? 'mini torneo'}`],
        ],
        columnStyles: { 0: { cellWidth: 18, halign: 'center' } },
      })
    } else if (ensayaHoy(c)) {
      parrafo(
        `Los últimos 20 minutos de esta clase son ensayo del proyecto de demostración${c.ensayo ? `: ${c.ensayo.objetivo}` : ''}.`,
        { tam: 8.5, color: GRIS },
      )
    }
    for (const p of c.productos) {
      parrafo(`${p.titulo}`, { negrita: true })
      parrafo(
        `${p.cuando ? `${p.cuando} · ` : ''}Casilla: ${casillaPorId(p.casilla)?.nombre ?? '—'} (${DIMENSION[p.dimension] ?? 'Hacer'}) · Se anota: ${seAnota(p)}`,
        { tam: 8.5, color: GRIS },
      )
      // La lección del PDC trae preguntas y clave. La evaluación final del
      // trimestre («final:leccion») también termina en «:leccion», pero puede
      // caer en una clase sin evaluación del PDC (una feria de clausura): ahí
      // c.evaluacion es null y el cuaderno entero no se descargaba (08-10-2026).
      // La final tiene su propio documento; aquí va sólo su clave.
      if (p.items && p.id.endsWith(':leccion') && c.evaluacion?.leccion) {
        tabla({
          head: [['N°', 'Pregunta', 'Respuesta correcta (clave)']],
          body: c.evaluacion.leccion.map((q, i) => [i + 1, q.p, q.r]),
          columnStyles: { 0: { cellWidth: 9, halign: 'center' }, 2: { cellWidth: 70 } },
        })
      } else if (p.items) {
        const esClave = p.casilla === 'fichas' || p.casilla === 'lecciones'
        tabla({
          head: [[esClave ? 'Clave: respuestas correctas' : 'Lista de cotejo: un punto por cada uno', '']],
          body: p.items.map((t, i) => [`${i + 1}. ${t}`, esClave ? '' : 'Sí / No']),
          columnStyles: { 1: { cellWidth: 20, halign: 'center' } },
          styles: { fontSize: 8.3, cellPadding: 1.1, textColor: NEGRO, lineWidth: 0.1 },
          // Unas pocas líneas: no se parten (dejaban 2 renglones solos en otra hoja).
          pageBreak: 'avoid',
        })
      } else y += 1
    }
    const { reto, casa } = tareaDeCasa(c.guia) ?? {}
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
  const columnas = todos.map((p) => `C${p.clase.numero} ${codigo(p) ?? ''}${p.meta ? `\n/${p.meta}` : ''}`)
  const estudiantes = curso?.students ?? []
  tabla({
    head: [['N°', 'APELLIDOS Y NOMBRES', ...columnas]],
    body: estudiantes.map((s, i) => [
      i + 1,
      s.name,
      ...todos.map((p) => notaDe(s, p.clase, p) ?? ''),
    ]),
    styles: { fontSize: 7, cellPadding: 0.8, textColor: NEGRO, lineWidth: 0.1, minCellHeight: 5.2, halign: 'center' },
    headStyles: { fillColor: FONDO, textColor: NEGRO, fontStyle: 'bold', fontSize: 6.3, halign: 'center' },
    columnStyles: { 0: { cellWidth: 7 }, 1: { cellWidth: 52, halign: 'left' } },
  })
  parrafo(
    'C1 = clase 1. Lec lección · Fic ficha · Res resumen · Cua cuaderno · Exp explica · Téc técnica · Jue en el juego · Mar marcas · Ret reto en casa. Debajo, el total: se anota cuántos de ese total.',
    { tam: 7.8, color: GRIS },
  )

  parrafo(
    'Cada trabajo va al criterio del PDC que evidencia; en el registro principal, cada casilla es el promedio de sus trabajos (agrupados por PDC si no entran en 5).',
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

/**
 * La evaluación FINAL del trimestre (Reglamento, Art. 61): las preguntas de las
 * lecciones del trimestre, con hoja del estudiante, clave y planilla. Suma a la
 * nota en su propia casilla de Saber.
 *
 * @param final la de `evaluacionFinal` (guiasClase/evidencias.js)
 */
export function crearEvaluacionFinalPdf({ curso, etiqueta = '', final, notaDe = () => '' }) {
  const doc = new jsPDF({ compress: COMPRIMIR, orientation: 'portrait', unit: 'mm', format: 'letter' })
  const ancho = doc.internal.pageSize.getWidth()
  const util = ancho - 2 * M
  let y = M + 4
  const linea = (t, { tam = 10, negrita = false, sangria = 0, color = NEGRO } = {}) => {
    doc.setFont('helvetica', negrita ? 'bold' : 'normal')
    doc.setFontSize(tam)
    doc.setTextColor(...color)
    const l = doc.splitTextToSize(t, util - sangria)
    if (y + l.length * tam * 0.42 > doc.internal.pageSize.getHeight() - 14) {
      doc.addPage('letter', 'portrait')
      y = M + 4
    }
    doc.text(l, M + sangria, y)
    y += l.length * tam * 0.42 + 1.6
  }
  const preguntas = final?.preguntas ?? []

  // Hoja del estudiante
  linea(`Evaluación final · ${etiqueta}`, { tam: 13, negrita: true })
  linea('Nombre: _______________________________________   Curso: ________   Fecha: ________')
  y += 3
  preguntas.forEach((q, i) => {
    linea(`${i + 1}. ${q.p}`, { negrita: true, tam: 10.5 })
    if (q.opciones) q.opciones.forEach((o, k) => linea(`(   )  ${String.fromCharCode(97 + k)}) ${o}`, { sangria: 4 }))
    else {
      linea('_______________________________________________________________________________', { color: GRIS })
    }
    y += 1.5
  })
  linea(`Aciertos: ____ de ${preguntas.length}`, { negrita: true })

  // Clave del maestro
  doc.addPage('letter', 'portrait')
  y = M + 2
  autoTable(doc, {
    startY: y,
    margin: { left: M, right: M },
    theme: 'grid',
    head: [['N°', 'Pregunta', 'Tema', 'Respuesta correcta (clave)']],
    body: preguntas.map((q, i) => [i + 1, q.p, q.tema ?? '', q.r]),
    styles: { fontSize: 8.3, cellPadding: 1.2, textColor: NEGRO, lineWidth: 0.1 },
    headStyles: { fillColor: FONDO, textColor: NEGRO, fontStyle: 'bold' },
    columnStyles: { 0: { cellWidth: 9, halign: 'center' }, 2: { cellWidth: 34 }, 3: { cellWidth: 62 } },
  })
  y = doc.lastAutoTable.finalY + 4
  linea(
    `Suma a la nota (Saber, en su propia casilla del registro) y arma la lista de nivelación de quien no llegue a 51 (Reglamento de Evaluación, Art. 61; RM 0001/2026, Art. 50).`,
    { tam: 8.5, color: GRIS },
  )

  // Planilla: la lista entera en una hoja (09-10-2026: con 38 estudiantes los
  // últimos 5 pasaban solos a otra). Las filas se ajustan al espacio que
  // queda; si ni así entran, la planilla empieza en hoja nueva.
  const altoHoja = doc.internal.pageSize.getHeight()
  const n = (curso?.students ?? []).length + 1
  let inicio = y + 2
  let altoFila = Math.min(5.5, (altoHoja - M - inicio - 1) / n)
  if (altoFila < 4) {
    doc.addPage('letter', 'portrait')
    inicio = M
    altoFila = Math.min(5.5, (altoHoja - 2 * M - 1) / n)
  }
  const apretada = altoFila < 5
  autoTable(doc, {
    startY: inicio,
    // El margen de abajo, explícito: con el de la librería (más grande) el
    // cálculo de arriba no coincidía y salía una hoja sólo con el encabezado.
    margin: { left: M, right: M, bottom: M },
    theme: 'grid',
    head: [['N°', 'APELLIDOS Y NOMBRES', `ACIERTOS (de ${preguntas.length})`]],
    body: (curso?.students ?? []).map((s, i) => [i + 1, s.name, notaDe(s) ?? '']),
    styles: { fontSize: apretada ? 7.2 : 8, cellPadding: apretada ? 0.6 : 1, textColor: NEGRO, lineWidth: 0.1, minCellHeight: altoFila },
    headStyles: { fillColor: FONDO, textColor: NEGRO, fontStyle: 'bold' },
    columnStyles: { 0: { cellWidth: 9, halign: 'center' }, 2: { cellWidth: 34, halign: 'center' } },
  })
  return doc
}
