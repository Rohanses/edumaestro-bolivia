import { obtenerIdentidad } from './identidadInstitucional.js'
import { hex, paletaDe, quiereColor } from './paletaDocumentos.js'
import { encabezadoInstitucional } from './membreteDocx.js'
import { descargarArchivo } from './descargarArchivo.js'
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
import { formacionCEA } from '../constants/sep.js'

/**
 * El PLAN CURRICULAR SEMESTRAL del CEA, técnico y humanístico (06-10-2026; ver
 * docs/CEA-PLAN-SEMESTRAL.md): los cinco módulos del semestre en una tabla, cada
 * uno con sus unidades temáticas, su objetivo holístico, su producto, sus
 * criterios en las CUATRO dimensiones —en EPJA DECIDIR lleva criterio propio— y
 * su tiempo. El plan de cada módulo, con sus semanas, es el PDC de CEA.
 *
 * La RM 0001/2026 Alternativa (art. 28.I.a.2) nombra el «Plan Curricular por
 * módulos» sin fijar columnas: el documento sale editable para que el
 * facilitador lo ajuste a lo que pida su Dirección Distrital.
 */

// Estilo formal (08-11-2026): encabezados grises con texto negro, como el PDC regular.
let AZUL = 'E3E3E3'
let AZUL_CLARO = 'F0F0F0'

// Blanco y negro o a color (09-11-2026, `paletaDocumentos.js`): cada Word pone
// sus colores al empezar, según lo que el maestro eligió en Perfil.
async function ponerColores(d) {
  let identidad = d?.identidad ?? null
  if (!identidad) identidad = await obtenerIdentidad().catch(() => null)
  // Elegido al descargar (sólo este documento): gana sobre lo de Perfil.
  if (d?.documentos === 'color' || d?.documentos === 'bn')
    identidad = { ...(identidad ?? {}), documentos: d.documentos }
  // En blanco y negro, los grises de siempre (PR #111).
  const p = quiereColor(identidad) ? paletaDe(identidad) : null
  AZUL = p ? hex(p.cabecera) : 'E3E3E3'
  AZUL_CLARO = p ? hex(p.fondo) : 'F0F0F0'
}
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
      parrafo(texto, { bold: true, color: '000000', size: 17, align: AlignmentType.CENTER }),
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

const humanistica = (d) => d?.formacion === 'humanistica'

function cargaHoraria(d) {
  const n = d.modulos?.length ?? 5
  if (!humanistica(d)) return `${n * 100} horas (${n} módulos de 100 h)`
  const total = (d.modulos ?? []).reduce((a, m) => a + (Number(m.horas) || 0), 0)
  return `${total} horas (${n} módulos)`
}

function datosReferenciales(d) {
  const A = [2600, 5099, 2600, 5099]
  const fila = (a, b, c, e) =>
    new TableRow({ children: [rotulo(a, A[0]), valor(b, A[1]), rotulo(c, A[2]), valor(e, A[3])] })
  return tabla([
    new TableRow({ children: [encabezado('DATOS REFERENCIALES', ANCHO_TABLA, 4)] }),
    fila('Dirección Distrital', d.distrito, 'C.E.A.', d.unidad_educativa),
    fila('Facilitador/a', d.maestro, 'Director/a', d.director),
    humanistica(d)
      ? fila('Áreas', d.areaTexto, 'Etapa', d.etapa)
      : fila('Carrera', d.carrera, 'Nivel', d.etapa),
    fila('Semestre y Gestión', d.semestreTexto, 'Carga horaria', cargaHoraria(d)),
  ])
}

/** Primera columna: «MÓDULO VII» en técnica; el rótulo propio en humanística. */
function celdaDelModulo(m) {
  const emergente = m.tipo === 'emergente'
  const titulo = m.tipo === 'integrado' ? `«${m.titulo}»` : m.titulo
  return [
    parrafo(m.rotulo ?? `MÓDULO ${m.romano}`, { bold: true }),
    ...parrafos(titulo || (emergente ? 'Emergente' : '')),
    ...(m.rotulo && m.horas ? [parrafo(`(${m.horas} h)`, { size: 16 })] : []),
    ...(emergente ? [parrafo('(según región y contexto)', { italics: true, size: 16 })] : []),
  ]
}

/** Las unidades y, en los módulos integrados, los contenidos de cada área. */
function celdaDeUnidades(m) {
  const hijos = (m.unidades ?? []).filter(Boolean).map((u, i) => parrafo(`${i + 1}. ${u}`))
  const contenidos = (m.contenidos ?? []).filter((c) => c.lista?.length)
  if (contenidos.length) {
    hijos.push(parrafo(''), parrafo('Contenidos por área:', { bold: true }))
    for (const c of contenidos)
      hijos.push(
        new Paragraph({
          children: [run(`${c.area}: `, { bold: true }), run(c.lista.filter(Boolean).join('; '))],
        }),
      )
  }
  return hijos.length ? hijos : [parrafo('')]
}

function marco(d) {
  return tabla([
    new TableRow({ children: [encabezado('OBJETIVO DEL POA DEL CENTRO', ANCHO_TABLA, 2)] }),
    new TableRow({ children: [valor(d.objetivoPOA || '', ANCHO_TABLA, 2)] }),
    // En la humanística, el objetivo de la etapa de los Planes y Programas: los
    // de cada módulo se desprenden de él.
    ...(d.objetivoEtapa
      ? [
          new TableRow({
            children: [
              rotulo('Objetivo holístico de la etapa', 3600),
              valor(d.objetivoEtapa, ANCHO_TABLA - 3600),
            ],
          }),
        ]
      : []),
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
          celda({ children: celdaDelModulo(m), width: COLS[0], fill: AZUL_CLARO }),
          celda({ children: celdaDeUnidades(m), width: COLS[1] }),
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
        ...(await encabezadoInstitucional(d)),
        properties: { page: propiedadesPagina(orientacion) },
        children: [
          parrafo('PLAN CURRICULAR SEMESTRAL POR MÓDULOS', {
            bold: true,
            size: 26,
            align: AlignmentType.CENTER,
          }),
          parrafo(
            humanistica(d)
              ? formacionCEA(d.etapa)
              : 'EDUCACIÓN TÉCNICA TECNOLÓGICA Y PRODUCTIVA DE PERSONAS JÓVENES Y ADULTAS',
            {
              bold: true,
              size: 18,
              align: AlignmentType.CENTER,
            },
          ),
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
  const nombre = `Plan_semestral_CEA_${limpiar(humanistica(d) ? d.areaTexto : d.carrera)}_${limpiar(d.etapa)}_S${d.semestre ?? 1}${ue ? `_${ue}` : ''}.docx`
  return { blob, nombre }
}

export async function generarDocxCEASemestralBlob(d) {
  await ponerColores(d)
  const orientacion = orientacionValidaDocx(d?.orientacion, 'horizontal')
  return conEscala(orientacion, ANCHO_TABLA, () => armar(d, orientacion))
}

export async function generarYDescargarDocxCEASemestral(d) {
  const { blob, nombre } = await generarDocxCEASemestralBlob(d)
  descargarArchivo(blob, nombre)
}
