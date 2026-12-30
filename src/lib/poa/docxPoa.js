import {
  AlignmentType,
  Document,
  Packer,
  Paragraph,
  ShadingType,
  Table,
  TableCell,
  TableRow,
  TextRun,
  VerticalAlign,
  WidthType,
} from 'docx'
import { descargarArchivo } from '../descargarArchivo.js'
import { anchoUtil, propiedadesPagina } from '../orientacionDocx.js'
import {
  AMBITOS,
  MESES,
  PRIORIDADES,
  cronograma,
  etiquetaAmbito,
  textoMeses,
} from './poa.js'
import { NORMA } from '../normaVigente.js'

/**
 * El POA en Word, A4 apaisado porque la tabla de acciones lleva ocho columnas
 * y el cronograma doce meses. Grises con texto negro, como el resto de los
 * documentos formales. Sale editable: cada Dirección Distrital pide su propio
 * formato y el director lo ajusta en Word.
 */
const GRIS = 'E3E3E3'
const GRIS_CLARO = 'F0F0F0'
const ANCHO = anchoUtil('horizontal')
const MARGENES = { top: 60, bottom: 60, left: 80, right: 80 }

const run = (text, o = {}) =>
  new TextRun({ text, font: 'Arial', size: o.size ?? 18, bold: o.bold, italics: o.italics })
const parrafo = (texto, o = {}) =>
  new Paragraph({ alignment: o.align, spacing: o.spacing, children: [run(texto, o)] })
const parrafos = (texto, o = {}) =>
  String(texto || '')
    .split('\n')
    .map((l) => parrafo(l, o))

const celda = (children, width, { fill, colSpan, center } = {}) =>
  new TableCell({
    children,
    width: { size: width, type: WidthType.DXA },
    shading: fill ? { type: ShadingType.CLEAR, color: 'auto', fill } : undefined,
    columnSpan: colSpan,
    margins: MARGENES,
    verticalAlign: center ? VerticalAlign.CENTER : VerticalAlign.TOP,
  })
const encabezado = (texto, width, colSpan) =>
  celda([parrafo(texto, { bold: true, size: 17, align: AlignmentType.CENTER })], width, {
    fill: GRIS,
    colSpan,
    center: true,
  })
const rotulo = (texto, width) => celda([parrafo(texto, { bold: true, size: 17 })], width, { fill: GRIS_CLARO })
const valor = (texto, width, colSpan) => celda(parrafos(texto || ' ', { size: 17 }), width, { colSpan })

const tabla = (filas, columnas) =>
  new Table({ width: { size: ANCHO, type: WidthType.DXA }, columnWidths: columnas, rows: filas })

const reparto = (proporciones) => {
  const total = proporciones.reduce((a, b) => a + b, 0)
  const anchos = proporciones.map((p) => Math.floor((ANCHO * p) / total))
  anchos[anchos.length - 1] += ANCHO - anchos.reduce((a, b) => a + b, 0)
  return anchos
}

const titulo = (texto) =>
  parrafo(texto, { bold: true, size: 22, spacing: { before: 240, after: 100 } })

function datosDelColegio(poa) {
  const c = poa.colegio
  const A = reparto([2, 5, 2, 5])
  const fila = (a, b, d, e) =>
    new TableRow({ children: [rotulo(a, A[0]), valor(b, A[1]), rotulo(d, A[2]), valor(e, A[3])] })
  return tabla(
    [
      new TableRow({ children: [encabezado('DATOS REFERENCIALES', ANCHO, 4)] }),
      fila('Unidad educativa', c.nombre, 'Código SIE', c.sie),
      fila('Distrito educativo', c.distrito, 'Director/a', c.director),
      fila('Niveles', c.niveles.join(', '), 'Gestión', String(poa.gestion)),
      fila('N.° de estudiantes', c.estudiantes, 'N.° de maestros', c.maestros),
    ],
    A,
  )
}

function diagnostico(poa) {
  const d = poa.diagnostico
  const A = reparto([3, 11])
  const fila = (a, b) => new TableRow({ children: [rotulo(a, A[0]), valor(b, A[1])] })
  const prioridades = PRIORIDADES.filter((p) => d.prioridades.includes(p.valor))
    .map((p) => p.etiqueta)
    .join(', ')
  return tabla(
    [
      new TableRow({ children: [encabezado('DIAGNÓSTICO INTEGRAL', ANCHO, 2)] }),
      fila('Gestión pedagógica', d.pedagogico),
      fila('Gestión administrativa', d.administrativo),
      fila('Gestión sociocomunitaria', d.sociocomunitario),
      fila('Fortalezas', d.fortalezas),
      fila(`Prioridades (${NORMA.rm}, Art. 5)`, prioridades),
    ],
    A,
  )
}

function objetivos(poa) {
  const A = reparto([3, 11])
  const filas = [
    new TableRow({ children: [encabezado('OBJETIVO GENERAL', ANCHO, 2)] }),
    new TableRow({ children: [valor(poa.objetivo, ANCHO, 2)] }),
  ]
  const especificos = AMBITOS.filter((a) => poa.especificos[a.valor]?.trim())
  if (especificos.length) {
    filas.push(new TableRow({ children: [encabezado('OBJETIVOS ESPECÍFICOS', ANCHO, 2)] }))
    for (const a of especificos)
      filas.push(new TableRow({ children: [rotulo(a.etiqueta, A[0]), valor(poa.especificos[a.valor], A[1])] }))
  }
  return tabla(filas, A)
}

function acciones(poa) {
  const A = reparto([1, 9, 3, 4, 3, 3, 4])
  const cab = ['N.°', 'Acción', 'Gestión', 'Responsable', 'Cuándo', 'Recursos', 'Indicador de logro']
  const lista = cronograma(poa)
  return tabla(
    [
      new TableRow({ children: [encabezado('ACCIONES', ANCHO, cab.length)] }),
      new TableRow({ tableHeader: true, children: cab.map((t, i) => encabezado(t, A[i])) }),
      ...lista.map(
        (a, i) =>
          new TableRow({
            children: [
              valor(String(i + 1), A[0]),
              valor(a.evento ? `${a.accion} (evento)` : a.accion, A[1]),
              valor(etiquetaAmbito(a.ambito), A[2]),
              valor(a.responsable, A[3]),
              valor(textoMeses(a), A[4]),
              valor(a.recursos, A[5]),
              valor(a.indicador, A[6]),
            ],
          }),
      ),
    ],
    A,
  )
}

function tablaCronograma(poa) {
  const mes = Math.floor((ANCHO * 0.55) / 12)
  const A = [ANCHO - mes * 12, ...Array(12).fill(mes)]
  const lista = cronograma(poa)
  return tabla(
    [
      new TableRow({ children: [encabezado('CRONOGRAMA DE ACTIVIDADES', ANCHO, 13)] }),
      new TableRow({
        tableHeader: true,
        children: [encabezado('Acción', A[0]), ...MESES.map((m, i) => encabezado(m.slice(0, 3), A[i + 1]))],
      }),
      ...lista.map(
        (a) =>
          new TableRow({
            children: [
              valor(a.accion, A[0]),
              ...MESES.map((_, i) =>
                i + 1 >= a.desde && i + 1 <= a.hasta
                  ? celda([parrafo('X', { bold: true, size: 17, align: AlignmentType.CENTER })], A[i + 1], {
                      fill: GRIS,
                      center: true,
                    })
                  : valor('', A[i + 1]),
              ),
            ],
          }),
      ),
    ],
    A,
  )
}

function participacion(poa) {
  const A = reparto([3, 11])
  return tabla(
    [
      new TableRow({ children: [encabezado('MECANISMOS DE PARTICIPACIÓN', ANCHO, 2)] }),
      new TableRow({ children: [rotulo('Participan', A[0]), valor(poa.participacion.actores.join('\n'), A[1])] }),
      new TableRow({ children: [rotulo('Cómo participan', A[0]), valor(poa.participacion.como, A[1])] }),
    ],
    A,
  )
}

function riesgos(poa) {
  const A = reparto([3, 4, 4, 3])
  const cab = ['Riesgo', 'Prevención', 'Qué hacer si ocurre', 'Responsable']
  return tabla(
    [
      new TableRow({ children: [encabezado('ACCIONES DE CONTINGENCIA DE RIESGOS', ANCHO, 4)] }),
      new TableRow({ tableHeader: true, children: cab.map((t, i) => encabezado(t, A[i])) }),
      ...poa.riesgos
        .filter((r) => r.riesgo.trim())
        .map(
          (r) =>
            new TableRow({
              children: [valor(r.riesgo, A[0]), valor(r.prevencion, A[1]), valor(r.respuesta, A[2]), valor(r.responsable, A[3])],
            }),
        ),
    ],
    A,
  )
}

export function textoSeguimiento(poa) {
  const s = poa.seguimiento
  const lineas = []
  if (s.trimestral)
    lineas.push('Al cierre de cada trimestre, la Dirección revisa con los maestros el avance de cada acción y sus indicadores.')
  if (s.cierre)
    lineas.push(
      `Al cierre de la gestión: evaluación institucional sobre el POA y los PDC, con rendición de cuentas a la Junta Escolar, el Consejo Educativo Social Comunitario y el Gobierno Estudiantil (${NORMA.rm}, Art. 61).`,
    )
  if (s.detalle?.trim()) lineas.push(s.detalle.trim())
  return lineas.join('\n')
}

function seguimiento(poa) {
  return tabla(
    [
      new TableRow({ children: [encabezado('SEGUIMIENTO Y EVALUACIÓN', ANCHO, 1)] }),
      new TableRow({ children: [valor(textoSeguimiento(poa), ANCHO)] }),
    ],
    [ANCHO],
  )
}

function firmas(poa) {
  const A = reparto([1, 1, 1])
  const firma = (cargo, nombre, w) =>
    celda(
      [
        parrafo(' ', { spacing: { before: 700 } }),
        parrafo('______________________________', { align: AlignmentType.CENTER }),
        parrafo(nombre || ' ', { align: AlignmentType.CENTER, size: 17 }),
        parrafo(cargo, { align: AlignmentType.CENTER, bold: true, size: 17 }),
      ],
      w,
    )
  return tabla(
    [
      new TableRow({
        children: [
          firma('Director/a de la Unidad Educativa', poa.colegio.director, A[0]),
          firma('Presidente/a de la Junta Escolar', '', A[1]),
          firma('Vo. Bo. Director/a Distrital', '', A[2]),
        ],
      }),
    ],
    A,
  )
}

export function armarDocumentoPoa(poa) {
  const espacio = () => parrafo(' ', { size: 10 })
  return new Document({
    sections: [
      {
        properties: { page: propiedadesPagina('horizontal') },
        children: [
          parrafo(`PLAN OPERATIVO ANUAL (POA) — GESTIÓN ${poa.gestion}`, {
            bold: true,
            size: 28,
            align: AlignmentType.CENTER,
          }),
          parrafo(poa.colegio.nombre ? `Unidad Educativa ${poa.colegio.nombre}` : ' ', {
            size: 20,
            align: AlignmentType.CENTER,
            spacing: { after: 200 },
          }),
          datosDelColegio(poa),
          espacio(),
          diagnostico(poa),
          espacio(),
          objetivos(poa),
          titulo('Acciones y cronograma'),
          acciones(poa),
          espacio(),
          tablaCronograma(poa),
          espacio(),
          participacion(poa),
          espacio(),
          riesgos(poa),
          espacio(),
          seguimiento(poa),
          espacio(),
          firmas(poa),
          parrafo(
            `Elaborado con PDCFaster según la ${NORMA.rm} (Art. 5, 53 y 61). Revise si su Dirección Distrital pide otro formato.`,
            { italics: true, size: 14, spacing: { before: 200 } },
          ),
        ],
      },
    ],
  })
}

export const nombreArchivoPoa = (poa) =>
  `POA-${poa.gestion}-${(poa.colegio.nombre || 'unidad-educativa')
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/[^a-zA-Z0-9]+/g, '-')
    .replace(/^-|-$/g, '')}.docx`

export async function descargarPoa(poa) {
  const blob = await Packer.toBlob(armarDocumentoPoa(poa))
  descargarArchivo(blob, nombreArchivoPoa(poa))
}
