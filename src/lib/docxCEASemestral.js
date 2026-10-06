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
import { conEscala, esc, orientacionValidaDocx, propiedadesPagina } from './orientacionDocx.js'

/**
 * El PLAN CURRICULAR SEMESTRAL del CEA técnico (06-10-2026; ver
 * docs/CEA-PLAN-SEMESTRAL.md): los cinco módulos del semestre en una tabla, cada
 * uno con sus unidades temáticas, su objetivo holístico, su producto, sus
 * criterios en las CUATRO dimensiones —en EPJA DECIDIR lleva criterio propio— y
 * su tiempo. El plan de cada módulo, con sus semanas, es el PDC de CEA.
 *
 * La RM 0001/2026 Alternativa (art. 28.I.a.2) nombra el «Plan Curricular por
 * módulos» sin fijar columnas: el documento sale editable para que el
 * facilitador lo ajuste a lo que pida su Dirección Distrital.
 */

const AZUL = '1F4E79'
const AZUL_CLARO = 'D9E2F3'
const MARGENES = { top: 60, bottom: 60, left: 80, right: 80 }
const ANCHO_TABLA = 15398 // A4 apaisado
const COLS = [2200, 3000, 3200, 2000, 3398, 1600]

const run = (text, { bold, italics, color, size } = {}) =>
  new TextRun({ text, font: 'Arial', size: size ?? 18, bold, italics, color })
const parrafo = (texto, opts = {}) =>
  new Paragraph({ alignment: opts.align, children: [run(texto, opts)] })
const parrafos = (texto, opts = {}) =>
  String(texto || '')
    .split('\n')
    .map((l) => parrafo(l, opts))

const celda = ({ children, width, fill, colSpan, vAlign }) =>
  new TableCell({
    children,
    width: width ? { size: esc(width), type: WidthType.DXA } : undefined,
    shading: fill ? { type: ShadingType.CLEAR, color: 'auto', fill } : undefined,
    columnSpan: colSpan,
    margins: MARGENES,
    verticalAlign: vAlign ?? VerticalAlign.TOP,
  })
const encabezado = (texto, width, colSpan) =>
  celda({
    children: [
      parrafo(texto, { bold: true, color: 'FFFFFF', size: 17, align: AlignmentType.CENTER }),
    ],
    width,
    fill: AZUL,
    colSpan,
    vAlign: VerticalAlign.CENTER,
  })
const rotulo = (texto, width) =>
  celda({ children: [parrafo(texto, { bold: true, size: 17 })], width, fill: AZUL_CLARO })
const valor = (texto, width, colSpan) =>
  celda({ children: parrafos(texto || '', { size: 17 }), width, colSpan })

const tabla = (filas) =>
  new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: filas,
  })

function datosReferenciales(d) {
  const A = [2600, 5099, 2600, 5099]
  const fila = (a, b, c, e) =>
    new TableRow({ children: [rotulo(a, A[0]), valor(b, A[1]), rotulo(c, A[2]), valor(e, A[3])] })
  return tabla([
    new TableRow({ children: [encabezado('DATOS REFERENCIALES', ANCHO_TABLA, 4)] }),
    fila('Dirección Distrital', d.distrito, 'C.E.A.', d.unidad_educativa),
    fila('Facilitador/a', d.maestro, 'Director/a', d.director),
    fila('Carrera', d.carrera, 'Nivel', d.etapa),
    fila(
      'Semestre y Gestión',
      d.semestreTexto,
      'Carga horaria',
      `${(d.modulos?.length ?? 5) * 100} horas (${d.modulos?.length ?? 5} módulos de 100 h)`,
    ),
  ])
}

function marco(d) {
  return tabla([
    new TableRow({ children: [encabezado('OBJETIVO DEL POA DEL CENTRO', ANCHO_TABLA, 2)] }),
    new TableRow({ children: [valor(d.objetivoPOA || '', ANCHO_TABLA, 2)] }),
    new TableRow({
      children: [
        rotulo('Tema generador del semestre', 3600),
        valor(d.temaGenerador || '', ANCHO_TABLA - 3600),
      ],
    }),
  ])
}

function tablaModulos(d) {
  const filas = [
    new TableRow({
      tableHeader: true,
      children: [
        encabezado('MÓDULO', COLS[0]),
        encabezado('UNIDADES TEMÁTICAS', COLS[1]),
        encabezado('OBJETIVO HOLÍSTICO DEL MÓDULO', COLS[2]),
        encabezado('PRODUCTO', COLS[3]),
        encabezado('CRITERIOS DE EVALUACIÓN', COLS[4]),
        encabezado('TIEMPO', COLS[5]),
      ],
    }),
  ]
  for (const m of d.modulos ?? []) {
    const c = m.criterios ?? {}
    filas.push(
      new TableRow({
        children: [
          celda({
            children: [
              parrafo(`MÓDULO ${m.romano}`, { bold: true }),
              ...parrafos(m.titulo || (m.tipo === 'emergente' ? 'Emergente' : '')),
              ...(m.tipo === 'emergente'
                ? [parrafo('(según región y contexto)', { italics: true, size: 16 })]
                : []),
            ],
            width: COLS[0],
            fill: AZUL_CLARO,
          }),
          celda({
            children: (m.unidades ?? []).map((u, i) => parrafo(`${i + 1}. ${u}`)),
            width: COLS[1],
          }),
          celda({ children: parrafos(m.objetivo), width: COLS[2] }),
          celda({ children: parrafos(m.producto), width: COLS[3] }),
          celda({
            children: [
              ['SER', c.ser],
              ['SABER', c.saber],
              ['HACER', c.hacer],
              ['DECIDIR', c.decidir],
            ].flatMap(([dim, t]) => [
              new Paragraph({ children: [run(`${dim}: `, { bold: true }), run(t || '')] }),
            ]),
            width: COLS[4],
          }),
          celda({
            children: parrafos(m.tiempo, { align: AlignmentType.CENTER }),
            width: COLS[5],
            vAlign: VerticalAlign.CENTER,
          }),
        ],
      }),
    )
  }
  return tabla(filas)
}

const limpiar = (s) =>
  String(s ?? '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^A-Za-z0-9]+/g, '_')
    .replace(/^_+|_+$/g, '')
    .slice(0, 40)

async function armar(d, orientacion) {
  const separador = () => parrafo('', { size: 12 })
  const doc = new Document({
    styles: { default: { document: { run: { font: 'Arial', size: 18 } } } },
    sections: [
      {
        properties: { page: propiedadesPagina(orientacion) },
        children: [
          parrafo('PLAN CURRICULAR SEMESTRAL POR MÓDULOS', {
            bold: true,
            size: 26,
            align: AlignmentType.CENTER,
          }),
          parrafo('EDUCACIÓN TÉCNICA TECNOLÓGICA Y PRODUCTIVA DE PERSONAS JÓVENES Y ADULTAS', {
            bold: true,
            size: 18,
            align: AlignmentType.CENTER,
          }),
          separador(),
          datosReferenciales(d),
          separador(),
          marco(d),
          separador(),
          tablaModulos(d),
          separador(),
          separador(),
          parrafo('_____________________                        _____________________', {
            align: AlignmentType.CENTER,
          }),
          parrafo('Firma Facilitador/a                                  VoBo. Director/a', {
            align: AlignmentType.CENTER,
          }),
        ],
      },
    ],
  })
  const blob = await Packer.toBlob(doc)
  const ue = limpiar(d.unidad_educativa)
  const nombre = `Plan_semestral_CEA_${limpiar(d.carrera)}_${limpiar(d.etapa)}_S${d.semestre ?? 1}${ue ? `_${ue}` : ''}.docx`
  return { blob, nombre }
}

export async function generarDocxCEASemestralBlob(d) {
  const orientacion = orientacionValidaDocx(d?.orientacion, 'horizontal')
  return conEscala(orientacion, ANCHO_TABLA, () => armar(d, orientacion))
}

export async function generarYDescargarDocxCEASemestral(d) {
  const { blob, nombre } = await generarDocxCEASemestralBlob(d)
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = nombre
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
}
