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
import {
  ENCABEZADO_DIFICULTADES,
  ENCABEZADO_ESPECIAL,
  OBJETIVO_DIFICULTADES,
  OBJETIVO_HOLISTICO_ESPECIAL,
  PROGRAMAS_ESPECIAL,
} from '../constants/especial.js'

/**
 * Generador del .docx del PDC del ÁMBITO DE EDUCACIÓN ESPECIAL.
 * Estructura de la Guía Metodológica 2026 (1.1.2.3):
 *   I. Datos generales · II. Objetivo holístico anual · Trimestre + objetivo
 *   del trimestre · tabla [Áreas · Contenidos · Estrategias metodológicas ·
 *   Materiales educativos · Criterios de evaluación · Resultados] ·
 *   Adaptaciones curriculares por estudiante · firmas.
 */

const AZUL = '1F4E79'
const AZUL_CLARO = 'D9E2F3'
const GRIS = 'F2F2F2'
const MARGENES = { top: 60, bottom: 60, left: 80, right: 80 }
const ANCHO_TABLA = 10466 // A4 vertical con márgenes de 720 dxa

const run = (text, { bold, italics, color, size } = {}) =>
  new TextRun({ text, font: 'Arial', size: size ?? 18, bold, italics, color })

const parrafo = (texto, opts = {}) =>
  new Paragraph({ alignment: opts.align, children: [run(texto, opts)] })

const parrafosMulti = (texto, opts = {}) =>
  String(texto || '')
    .split('\n')
    .map((l) => parrafo(l, opts))

const celda = ({ children, width, fill, colSpan, rowSpan, vAlign }) =>
  new TableCell({
    children,
    width: width ? { size: width, type: WidthType.DXA } : undefined,
    shading: fill ? { type: ShadingType.CLEAR, color: 'auto', fill } : undefined,
    columnSpan: colSpan,
    rowSpan,
    margins: MARGENES,
    verticalAlign: vAlign ?? VerticalAlign.TOP,
  })

const celdaTexto = (texto, { width, fill, colSpan, rowSpan, bold, size, align } = {}) =>
  celda({ children: parrafosMulti(texto, { bold, size, align }), width, fill, colSpan, rowSpan })

const celdaEncabezado = (texto, width, colSpan) =>
  celda({
    children: [
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [run(texto, { bold: true, color: 'FFFFFF', size: 17 })],
      }),
    ],
    width,
    fill: AZUL,
    colSpan,
    vAlign: VerticalAlign.CENTER,
  })

// ── I. Datos generales ───────────────────────────────────────────────────────
function tablaDatosGenerales(d) {
  const esDif = d.area_atencion === 'Dificultades en el Aprendizaje'
  const etiquetaGrado = PROGRAMAS_ESPECIAL[d.programa]?.etiquetaGrado ?? 'Año'
  const fila = (pares) =>
    new TableRow({
      children: pares.flatMap(([k, v]) => [
        celdaTexto(k, { width: 1700, fill: AZUL_CLARO, bold: true }),
        celdaTexto(v || '', { width: 3533 }),
      ]),
    })
  return new Table({
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    rows: [
      new TableRow({ children: [celdaEncabezado('I. DATOS GENERALES', ANCHO_TABLA, 4)] }),
      fila([
        ['Departamento', d.departamento],
        ['Distrito educativo', d.distrito],
      ]),
      fila([
        ['Centro de Educación Especial', d.unidad_educativa],
        ['Director/a', d.director],
      ]),
      fila([
        ['Maestra/o', d.maestro],
        ['Área de atención', d.area_atencion],
      ]),
      ...(esDif
        ? [
            fila([
              ['Estudiante', d.estudiante],
              ['Fecha de nacimiento / edad', d.fecha_nacimiento],
            ]),
            fila([
              ['Diagnóstico', d.diagnostico],
              ['Turno y horario', d.turno],
            ]),
            fila([
              ['Gestión', d.gestion],
              ['Semestre', `${d.semestre}°`],
            ]),
          ]
        : [
            fila([
              ['Nivel', d.programa],
              [`${etiquetaGrado} de escolaridad`, d.grado],
            ]),
            fila([
              ['Número de estudiantes', d.num_estudiantes],
              ['Gestión', d.gestion],
            ]),
          ]),
    ],
  })
}

// ── Parrilla del trimestre: una fila por área ────────────────────────────────
function tablaDesarrollo(areas) {
  const ANCHOS = [1400, 2050, 2350, 1600, 1900, 1166] // = 10466
  const encabezados = [
    'ÁREAS',
    'CONTENIDOS',
    'ESTRATEGIAS METODOLÓGICAS',
    'MATERIALES EDUCATIVOS',
    'CRITERIOS DE EVALUACIÓN',
    'RESULTADOS',
  ]
  return new Table({
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    rows: [
      new TableRow({
        children: encabezados.map((t, i) => celdaEncabezado(t, ANCHOS[i])),
      }),
      ...areas.map(
        (a) =>
          new TableRow({
            children: [
              celdaTexto(a.area, { width: ANCHOS[0], bold: true, fill: GRIS }),
              celdaTexto(a.contenidos || '', { width: ANCHOS[1] }),
              celdaTexto(a.estrategias || '', { width: ANCHOS[2] }),
              celdaTexto(a.materiales || '', { width: ANCHOS[3] }),
              celdaTexto(a.criterios || '', { width: ANCHOS[4] }),
              celdaTexto(a.resultados || '', { width: ANCHOS[5] }),
            ],
          }),
      ),
    ],
  })
}

// ── Adaptaciones curriculares por estudiante ─────────────────────────────────
function tablaAdaptaciones(adaptaciones) {
  const filas = (adaptaciones?.significativas ?? [])
    .filter((a) => a?.contenido || a?.tipo || a?.adaptacion || a?.criterio)
    .map(
      (a) =>
        new TableRow({
          children: [
            celdaTexto(a.contenido || '', { width: 2600 }),
            celdaTexto(a.tipo === 'Otro' ? a.tipoOtro || 'Otro' : a.tipo || '', { width: 2600 }),
            celdaTexto(a.adaptacion || '', { width: 2666 }),
            celdaTexto(a.criterio || '', { width: 2600 }),
          ],
        }),
    )
  return new Table({
    width: { size: ANCHO_TABLA, type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [
          celdaEncabezado('ADAPTACIONES CURRICULARES O AJUSTES RAZONABLES', ANCHO_TABLA, 4),
        ],
      }),
      new TableRow({
        children: [
          celdaEncabezado('Contenidos', 2600),
          celdaEncabezado('Diagnóstico / condición', 2600),
          celdaEncabezado('Adaptación o ajuste razonable', 2666),
          celdaEncabezado('Criterio de evaluación', 2600),
        ],
      }),
      ...(filas.length > 0
        ? filas
        : [
            new TableRow({
              children: [
                celdaTexto('', { width: 2600 }),
                celdaTexto('', { width: 2600 }),
                celdaTexto('', { width: 2666 }),
                celdaTexto('', { width: 2600 }),
              ],
            }),
          ]),
    ],
  })
}

const limpiar = (s) =>
  String(s || '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-zA-Z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')

/**
 * Genera el .docx del PDC especial y devuelve { blob, nombre }.
 * `d`: { departamento, distrito, unidad_educativa, director, maestro,
 *        area_atencion, programa, grado, num_estudiantes, gestion, trimestre,
 *        objetivoHolistico, objetivoTrimestre,
 *        areas: [{ area, contenidos, estrategias, materiales, criterios,
 *        resultados }], adaptaciones }
 */
export async function generarDocxEspecialBlob(d) {
  const esDif = d.area_atencion === 'Dificultades en el Aprendizaje'
  const separador = () => parrafo('', { size: 12 })
  const periodoNum = esDif ? d.semestre : d.trimestre
  const periodoNombre = esDif ? 'SEMESTRE' : 'TRIMESTRE'
  const objetivoTrimestre =
    d.objetivoTrimestre?.trim() ||
    (esDif ? OBJETIVO_DIFICULTADES : (PROGRAMAS_ESPECIAL[d.programa]?.objetivo ?? ''))

  const hijos = [
    parrafo(esDif ? ENCABEZADO_DIFICULTADES : ENCABEZADO_ESPECIAL, {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo(`${esDif ? 'PLAN SEMESTRAL' : 'PLAN DE DESARROLLO CURRICULAR'} — ${String(periodoNum)}° ${periodoNombre}`, {
      bold: true,
      size: 20,
      align: AlignmentType.CENTER,
    }),
    separador(),
    tablaDatosGenerales(d),
    separador(),
    new Table({
      width: { size: ANCHO_TABLA, type: WidthType.DXA },
      rows: [
        new TableRow({
          children: [celdaEncabezado('II. OBJETIVO HOLÍSTICO ANUAL', ANCHO_TABLA)],
        }),
        new TableRow({
          children: [
            celdaTexto(d.objetivoHolistico?.trim() || OBJETIVO_HOLISTICO_ESPECIAL, {
              width: ANCHO_TABLA,
            }),
          ],
        }),
        new TableRow({
          children: [
            celdaEncabezado(`OBJETIVO DEL ${String(periodoNum)}° ${periodoNombre}`, ANCHO_TABLA),
          ],
        }),
        new TableRow({
          children: [celdaTexto(objetivoTrimestre, { width: ANCHO_TABLA })],
        }),
      ],
    }),
    separador(),
    tablaDesarrollo(d.areas ?? []),
    separador(),
    tablaAdaptaciones(d.adaptaciones),
    separador(),
    separador(),
    ...(esDif
      ? [
          parrafo(
            'CONCLUSIÓN — EVALUACIÓN DEL ESTADO FINAL: al concluir el proceso se emite un informe fundamentando uno de los estados: no incorporado, retiro o abandono, prosigue o concluido.',
            { italics: true, size: 16 },
          ),
          separador(),
        ]
      : []),
    new Table({
      width: { size: ANCHO_TABLA, type: WidthType.DXA },
      rows: [
        new TableRow({
          children: esDif
            ? [
                celdaTexto('FIRMA DEL MAESTRO', { width: 3489, align: AlignmentType.CENTER, bold: true }),
                celdaTexto('FIRMA DEL PADRE DE FAMILIA', { width: 3489, align: AlignmentType.CENTER, bold: true }),
                celdaTexto('FIRMA DEL DIRECTOR', { width: 3488, align: AlignmentType.CENTER, bold: true }),
              ]
            : [
                celdaTexto('FIRMA DEL MAESTRO', { width: 5233, align: AlignmentType.CENTER, bold: true }),
                celdaTexto('FIRMA DEL DIRECTOR', { width: 5233, align: AlignmentType.CENTER, bold: true }),
              ],
        }),
      ],
    }),
  ]

  const doc = new Document({
    styles: { default: { document: { run: { font: 'Arial', size: 18 } } } },
    sections: [
      {
        properties: {
          page: {
            size: { width: 11906, height: 16838 },
            margin: { top: 720, right: 720, bottom: 720, left: 720 },
          },
        },
        children: hijos,
      },
    ],
  })

  const blob = await Packer.toBlob(doc)
  const nombre = esDif
    ? `Plan_Semestral_Dificultades_${limpiar(d.estudiante || 'estudiante')}_S${d.semestre ?? 1}.docx`
    : `PDC_Especial_${limpiar(d.programa)}_${limpiar(d.grado)}_T${d.trimestre ?? 1}.docx`
  return { blob, nombre }
}

export async function generarYDescargarDocxEspecial(datos) {
  const { blob, nombre } = await generarDocxEspecialBlob(datos)
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = nombre
  document.body.appendChild(a)
  a.click()
  document.body.removeChild(a)
  URL.revokeObjectURL(url)
}
