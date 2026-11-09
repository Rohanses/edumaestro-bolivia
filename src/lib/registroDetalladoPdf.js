import { jsPDF } from 'jspdf'
import autoTable from 'jspdf-autotable'
import { claveEstudiante, esMarca } from './asistenciaCuaderno.js'
import { puntajePorDimension, textoDeMarca } from './notasDeClase.js'
import { evaluacionCualitativa } from './cuadernoPDC.js'
import { LEYENDA_ADAPTADA } from './neeCuaderno.js'
import { FORMAL } from './estiloFormalPdf.js'
import { marcaDeAguaEnTodasLasHojas } from './marcaDeAguaPdf.js'

/**
 * El registro detallado: TODAS las notas de un mes, clase por clase.
 *
 * POR QUÉ. El registro oficial tiene una casilla por criterio y un trimestre
 * deja unas 16 notas por estudiante al mes; el usuario pidió un registro aparte
 * donde «cada lección o avance se subdivida en varias calificaciones y luego
 * sólo se promedien» (24-09-2026). Éste es ese registro: el respaldo de cada
 * número que aparece en el oficial.
 *
 * Una hoja por mes (un PDC): 4 clases × 4 notas caben en carta apaisada con
 * letra legible; el trimestre entero en una hoja no cabría.
 */
const M = 10
const COLOR = {
  cabecera: FORMAL.cabecera,
  linea: FORMAL.linea,
  texto: FORMAL.texto,
  suave: FORMAL.suave,
  mes: FORMAL.fondo,
}
const SIGLA = { hacer: 'H', saber: 'Sa', ser: 'Se' }

// En la hoja detallada van 16 notas por fila: «En proceso» no cabe.
const marcaCorta = (producto, marca) =>
  producto?.medicion === 'cotejo' && marca
    ? String(marca).toUpperCase()
    : textoDeMarca(producto, marca)

const ddmm = (iso) => {
  const [, m, d] = String(iso ?? '').split('-')
  return d && m ? `${d}/${m}` : ''
}

/** La sigla de cada nota en la cabecera: H1, H2, Sa (cuadernillo), Se. */
function siglas(productos) {
  const vistos = {}
  return productos.map((p) => {
    vistos[p.dimension] = (vistos[p.dimension] ?? 0) + 1
    const n = productos.filter((q) => q.dimension === p.dimension).length
    return `${SIGLA[p.dimension] ?? p.dimension}${n > 1 ? vistos[p.dimension] : ''}`
  })
}

function paginaMes(doc, { config, curso, mes, notasCurso, marcasCurso, confirmadoEl, marcaDe }) {
  const ancho = doc.internal.pageSize.getWidth()
  doc.setFont('times', 'bold')
  doc.setFontSize(11.5)
  doc.setTextColor(...COLOR.texto)
  doc.text(`REGISTRO DETALLADO · ${curso.label} · ${mes.etiqueta}`, M, M + 2)
  doc.setFont('helvetica', 'normal')
  doc.setFontSize(7.5)
  doc.setTextColor(...COLOR.suave)
  const estado = confirmadoEl
    ? `Mes confirmado el ${ddmm(confirmadoEl)}: sus promedios ya van al registro oficial.`
    : 'Mes SIN confirmar: sus notas todavía no van al registro oficial.'
  doc.text(`${config.institucion || ''} · ${config.area || ''} · ${estado}`, M, M + 6.5)
  doc.text(
    'As = asistencia (A, F, R, L) · H = Hacer · Sa = Saber (cuadernillo) · Se = Ser · Conteo: logradas/meta · S sí, P en proceso, N no · Niveles: 1, 2, 3',
    M,
    M + 10,
  )

  const clases = mes.clases.filter((c) => c.productos?.length)
  // En Inicial no hay puntaje: el registro detallado guarda las observaciones
  // de cada clase, sin promedios sobre 10, 45 y 40 (ver evaluacionCualitativa).
  const conPromedio = !evaluacionCualitativa(curso)
  const head = [
    [
      { content: 'N°', rowSpan: 2 },
      { content: 'APELLIDOS Y NOMBRES', rowSpan: 2 },
      ...clases.map((c) => ({
        content: `Clase ${c.numero} · ${ddmm(c.fecha)}`,
        // +1: la asistencia de ese día abre cada clase. Antes no salía aquí y
        // el maestro que pasaba lista en la app no la encontraba al exportar.
        colSpan: c.productos.length + 1,
        styles: { halign: 'center' },
      })),
      ...(conPromedio
        ? [
            {
              content: 'PROMEDIO DEL MES',
              colSpan: 3,
              styles: { halign: 'center', fillColor: COLOR.mes },
            },
          ]
        : []),
    ],
    [
      ...clases.flatMap((c) => ['As', ...siglas(c.productos)]),
      ...(conPromedio ? ['Ser /10', 'Saber /45', 'Hacer /40'] : []),
    ],
  ]
  const body = curso.students.map((s, i) => {
    const clave = claveEstudiante(s, curso)
    const notas = clases.flatMap((c) => {
      const asistencia = marcasCurso?.[c.fecha]?.[clave]
      return [
        esMarca(asistencia) ? asistencia : '',
        ...c.productos.map((p) => marcaCorta(p, notasCurso?.[c.fecha]?.[clave]?.[p.id])),
      ]
    })
    // El promedio del mes no depende de los criterios: un PDC sin criterios
    // también tiene notas que promediar.
    const nombre = s.name + marcaDe(s, curso)
    if (!conPromedio) return [i + 1, nombre, ...notas]
    const prom = puntajePorDimension({ notas: { c: notasCurso }, cursoId: 'c', clave, clases })
    return [i + 1, nombre, ...notas, prom.ser ?? '', prom.saber ?? '', prom.hacer ?? '']
  })
  const nNotas = clases.reduce((t, c) => t + c.productos.length + 1, 0)
  const anchoNota = Math.min(12, (ancho - 2 * M - 7 - 58 - 3 * 12) / Math.max(1, nNotas))
  autoTable(doc, {
    startY: M + 13,
    margin: { left: M, right: M },
    theme: 'grid',
    head,
    body,
    showHead: 'everyPage',
    styles: {
      fontSize: 6.5,
      cellPadding: 0.5,
      halign: 'center',
      lineColor: COLOR.linea,
      lineWidth: 0.1,
      textColor: COLOR.texto,
      overflow: 'ellipsize',
    },
    headStyles: {
      fillColor: COLOR.cabecera,
      textColor: COLOR.texto,
      fontStyle: 'bold',
      fontSize: 6.3,
    },
    columnStyles: {
      0: { cellWidth: 7 },
      1: { cellWidth: 58, halign: 'left' },
      ...Object.fromEntries(
        Array.from({ length: nNotas }, (_, k) => [k + 2, { cellWidth: anchoNota }]),
      ),
      [nNotas + 2]: { cellWidth: 12, fillColor: COLOR.mes, fontStyle: 'bold' },
      [nNotas + 3]: { cellWidth: 12, fillColor: COLOR.mes, fontStyle: 'bold' },
      [nNotas + 4]: { cellWidth: 12, fillColor: COLOR.mes, fontStyle: 'bold' },
    },
  })
  if (curso.students.some((s) => marcaDe(s, curso))) {
    doc.setFont('helvetica', 'italic')
    doc.setFontSize(6)
    const alto = doc.internal.pageSize.getHeight()
    doc.text(LEYENDA_ADAPTADA, M, Math.min(doc.lastAutoTable.finalY + 3.5, alto - 4))
    doc.setFont('helvetica', 'normal')
  }
}

/**
 * El registro detallado de un curso: una hoja por mes.
 * @param meses los de `mesesDelCurso` (clases con sus productos)
 * @param cierres { [mesId]: fecha ISO } de ESTE curso
 */
export function crearRegistroDetalladoPdf({
  config = {},
  curso,
  meses = [],
  notasCurso,
  marcasCurso,
  cierres = {},
  marcaDe = () => '',
}) {
  const doc = new jsPDF({ orientation: 'landscape', unit: 'mm', format: 'letter' })
  const conClases = meses.filter((m) => m.clases.some((c) => c.productos?.length))
  conClases.forEach((mes, i) => {
    if (i > 0) doc.addPage('letter', 'landscape')
    paginaMes(doc, {
      config,
      curso,
      mes,
      notasCurso,
      marcasCurso,
      confirmadoEl: cierres?.[mes.id],
      marcaDe,
    })
  })
  marcaDeAguaEnTodasLasHojas(doc, config.identidad)
  return doc
}
