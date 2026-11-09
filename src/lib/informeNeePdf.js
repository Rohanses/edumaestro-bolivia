import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { claveEstudiante, esMarca } from './asistenciaCuaderno.js'
import { nombreNecesidad as necesidadEnDocumento } from './adaptacionesTemas.js'
import { RESULTADOS, adaptacionDelPdc, esDeAcceso, resumenSeguimiento } from './neeCuaderno.js'
import { FORMAL, tituloFormal } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'

/**
 * El informe del trimestre de cada estudiante con necesidades educativas.
 *
 * POR QUÉ. La dirección y la familia piden cuentas de la adaptación: qué se
 * hizo, si sirvió y qué sigue. El maestro ya lo tiene todo en el cuaderno —la
 * necesidad, lo que trae cada PDC, la asistencia y el seguimiento clase a
 * clase— y lo volvía a escribir a mano (pedido del usuario, 30-09-2026).
 *
 * Una hoja por estudiante. Lo que la app no puede saber (la valoración del
 * maestro y las recomendaciones) queda con líneas para escribir, porque inventar
 * un juicio sobre un menor no le toca a la app.
 */
const M = 14
const COLOR = {
  cabecera: FORMAL.cabecera,
  linea: FORMAL.linea,
  texto: FORMAL.texto,
  suave: FORMAL.suave,
  banda: FORMAL.fondo,
}
const ETIQUETA = Object.fromEntries(RESULTADOS.map((r) => [r.valor, r.etiqueta]))
const txt = (v) => String(v ?? '').trim()
const ddmm = (iso) => `${iso.slice(8, 10)}/${iso.slice(5, 7)}`

/**
 * Los datos de un informe, sin dibujar: se prueban solos.
 * @param plan  lo de `planDelTrimestre` del curso y el periodo (o null)
 */
export function datosInforme({ estudiante, curso, necesidad, fechas = [], plan, marcasCurso }) {
  const clave = claveEstudiante(estudiante, curso)
  const marcas = fechas.map((f) => marcasCurso?.[f]?.[clave]).filter(esMarca)
  const cuenta = (x) => marcas.filter((m) => m === x).length

  // Por PDC del trimestre: sus temas y lo que traía para esta necesidad.
  const pdcs = [1, 2, 3]
    .filter((num) => plan?.porNumero?.[num])
    .map((num) => {
      const temas = [
        ...new Set(
          (plan.avance ?? []).filter((t) => t.num === num && t.contenido).map((t) => t.contenido),
        ),
      ]
      return { num, temas, adaptacion: adaptacionDelPdc(plan.porNumero[num], necesidad) }
    })

  // Sólo el seguimiento de ESTE trimestre.
  const enRango = (f) => !fechas.length || (f >= fechas[0] && f <= fechas.at(-1))
  const seguimiento = Object.entries(necesidad?.seguimiento ?? {})
    .filter(([f]) => enRango(f))
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([fecha, v]) => ({ fecha, resultado: v?.resultado ?? '', nota: txt(v?.nota) }))
  const resumen = resumenSeguimiento({
    seguimiento: Object.fromEntries(seguimiento.map((x) => [x.fecha, x])),
  })

  return {
    necesidad: necesidadEnDocumento(necesidad),
    alcance: esDeAcceso(necesidad)
      ? 'Sólo apoyos de acceso (se evalúa con el criterio del curso)'
      : 'Adaptación curricular significativa (se evalúa con el criterio adaptado)',
    apoyo: txt(necesidad?.apoyo),
    asistencia: {
      clases: marcas.length,
      A: cuenta('A'),
      R: cuenta('R'),
      F: cuenta('F'),
      L: cuenta('L'),
    },
    pdcs,
    seguimiento,
    resumen,
  }
}

/** Una frase con lo que dice el seguimiento, para empezar la valoración. */
export function lecturaSeguimiento({ bien, medias, no, clases }) {
  if (!clases) return 'Sin clases anotadas en el seguimiento de este trimestre.'
  const anotadas = bien + medias + no
  if (!anotadas) return `${clases} ${clases === 1 ? 'clase' : 'clases'} con observaciones escritas.`
  const partes = [
    bien && `funcionó en ${bien}`,
    medias && `funcionó a medias en ${medias}`,
    no && `no funcionó en ${no}`,
  ].filter(Boolean)
  return `De ${anotadas} ${anotadas === 1 ? 'clase anotada' : 'clases anotadas'}, la adaptación ${partes.join(', ')}.`
}

function seccion(doc, titulo, y) {
  doc.setFont('times', 'bold')
  doc.setFontSize(10.5)
  doc.setTextColor(...COLOR.texto)
  doc.text(titulo, M, y)
  doc.setDrawColor(...FORMAL.linea)
  doc.setLineWidth(0.2)
  doc.line(M, y + 1, doc.internal.pageSize.getWidth() - M, y + 1)
  doc.setFont('helvetica', 'normal')
  return y + 2.5
}

const tabla = (doc, y, opciones) => {
  autoTable(doc, {
    startY: y,
    margin: { left: M, right: M, bottom: 18 },
    theme: 'grid',
    styles: {
      fontSize: 8,
      cellPadding: 1.3,
      lineColor: COLOR.linea,
      lineWidth: 0.1,
      textColor: COLOR.texto,
      valign: 'top',
    },
    headStyles: { fillColor: COLOR.cabecera, textColor: COLOR.texto, fontStyle: 'bold' },
    ...opciones,
  })
  return doc.lastAutoTable.finalY + 5
}

function paginaEstudiante(doc, { config, curso, estudiante, periodo, d }) {
  const ancho = doc.internal.pageSize.getWidth()
  const y0 = tituloFormal(doc, 'INFORME DE SEGUIMIENTO A LA ADAPTACIÓN CURRICULAR', {
    y: M,
    x1: M,
    x2: ancho - M,
    tam: 12.5,
    subtitulo: `${txt(periodo?.label)} · Gestión ${txt(config.gestion)}`,
  })
  let y = tabla(doc, y0, {
    body: [
      ['Unidad educativa', txt(config.institucion), 'Área', txt(config.area)],
      ['Estudiante', txt(estudiante.name), 'Curso', txt(curso.label)],
      ['Maestro(a)', txt(config.maestro), 'Director(a)', txt(config.director)],
    ],
    columnStyles: {
      0: { fontStyle: 'bold', cellWidth: 30, fillColor: COLOR.cabecera },
      2: { fontStyle: 'bold', cellWidth: 24, fillColor: COLOR.cabecera },
    },
  })

  y = seccion(doc, '1. Necesidad educativa y apoyos', y)
  y = tabla(doc, y, {
    body: [
      ['Necesidad', d.necesidad],
      ['Tipo de ajuste', d.alcance],
      ['Apoyos que le sirven', d.apoyo || '—'],
    ],
    columnStyles: { 0: { fontStyle: 'bold', cellWidth: 40, fillColor: COLOR.cabecera } },
  })

  y = seccion(doc, '2. Adaptaciones aplicadas en el trimestre (de sus PDC)', y)
  if (d.pdcs.length) {
    y = tabla(doc, y, {
      head: [['PDC', 'Temas', 'Adaptación', 'Criterio de evaluación']],
      body: d.pdcs.map((p) => [
        `N° ${p.num}`,
        p.temas.join('\n') || '—',
        p.adaptacion?.adaptacion ||
          (p.adaptacion?.general
            ? `Para todo el curso: ${p.adaptacion.general}`
            : 'Este PDC no trae adaptación para esta necesidad'),
        // El criterio del curso sólo vale para quien no tiene fila propia.
        p.adaptacion?.criterio ||
          (p.adaptacion?.general && !p.adaptacion?.adaptacion ? 'El del curso' : '—'),
      ]),
      columnStyles: { 0: { cellWidth: 14 }, 1: { cellWidth: 46 } },
    })
  } else {
    doc.setFontSize(8.5)
    doc.text('No hay PDC conectados en el cuaderno para este trimestre.', M, y + 3)
    y += 9
  }

  y = seccion(doc, '3. Asistencia', y)
  const a = d.asistencia
  y = tabla(doc, y, {
    head: [['Clases registradas', 'Asistió', 'Retraso', 'Licencia', 'Falta']],
    body: [[a.clases || '—', a.A, a.R, a.L, a.F]],
    styles: { fontSize: 8, halign: 'center', lineColor: COLOR.linea, lineWidth: 0.1 },
  })

  y = seccion(doc, '4. Seguimiento clase a clase', y)
  doc.setFontSize(8.5)
  doc.text(lecturaSeguimiento(d.resumen), M, y + 3)
  y += 6
  if (d.seguimiento.length) {
    y = tabla(doc, y, {
      head: [['Fecha', 'Con la adaptación', 'Observación']],
      body: d.seguimiento.map((x) => [ddmm(x.fecha), ETIQUETA[x.resultado] ?? '—', x.nota || '']),
      columnStyles: { 0: { cellWidth: 16 }, 1: { cellWidth: 30 } },
    })
  }

  // Lo que sólo el maestro puede decir: con líneas para escribir.
  const alto = doc.internal.pageSize.getHeight()
  if (y > alto - 80) {
    doc.addPage('letter', 'portrait')
    y = M + 4
  }
  y = seccion(doc, '5. Valoración del maestro(a)', y)
  doc.setDrawColor(...COLOR.linea)
  for (const rotulo of ['Logros', 'Aspectos a fortalecer', 'Recomendaciones para la familia']) {
    doc.setFont('helvetica', 'bold')
    doc.setFontSize(8.5)
    doc.text(`${rotulo}:`, M, y + 4)
    doc.setFont('helvetica', 'normal')
    for (let k = 0; k < 2; k++) doc.line(M, y + 9 + k * 6, ancho - M, y + 9 + k * 6)
    y += 19
  }

  const yFirma = Math.max(y + 14, alto - 32)
  const tercio = (ancho - 2 * M) / 3
  ;['Maestro(a)', 'Director(a)', 'Padre, madre o tutor(a)'].forEach((rotulo, k) => {
    const x = M + k * tercio
    doc.line(x + 6, yFirma, x + tercio - 6, yFirma)
    doc.setFontSize(8)
    doc.text(rotulo, x + tercio / 2, yFirma + 4, { align: 'center' })
  })
}

/**
 * @param cursos  [{ curso, fechas, plan }] del periodo elegido
 * @param nee     el del cuaderno
 * @param marcas  { [cursoId]: { [fecha]: { [clave]: marca } } }
 */
export function crearInformeNeePdf({ config = {}, periodo, cursos = [], nee = {}, marcas = {} }) {
  const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'letter' })
  let hojas = 0
  for (const { curso, fechas, plan } of cursos) {
    for (const estudiante of curso.students ?? []) {
      const necesidad = nee?.[curso.id]?.[claveEstudiante(estudiante, curso)]
      if (!necesidad?.tipo) continue
      if (hojas++) doc.addPage('letter', 'portrait')
      const d = datosInforme({
        estudiante,
        curso,
        necesidad,
        fechas,
        plan,
        marcasCurso: marcas?.[curso.id],
      })
      paginaEstudiante(doc, { config, curso, estudiante, periodo, d })
    }
  }
  if (!hojas) {
    doc.setFontSize(10)
    doc.text('No hay estudiantes marcados en los cursos elegidos.', M, M + 6)
  }
  const paginas = doc.getNumberOfPages()
  for (let p = 1; p <= paginas; p++) {
    doc.setPage(p)
    doc.setFont('times', 'italic')
    doc.setFontSize(7)
    doc.setTextColor(...COLOR.suave)
    doc.text(
      'Documento confidencial: datos de un menor de edad. Para el maestro, la dirección y la familia; no lo compartas por redes.',
      doc.internal.pageSize.getWidth() / 2,
      doc.internal.pageSize.getHeight() - 8,
      { align: 'center' },
    )
  }
  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return { doc, hojas }
}
