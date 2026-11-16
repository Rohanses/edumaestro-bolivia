import { obtenerIdentidad } from './identidadInstitucional.js'
import { hex, paletaDe, quiereColor } from './paletaDocumentos.js'
import { encabezadoInstitucional } from './membreteDocx.js'
import { descargarArchivo } from './descargarArchivo.js'
import { sufijoPDC } from './temasPdc.js'
import { necesidadConCantidad } from './adaptacionesTemas.js'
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
import { ENCABEZADO_MODULAR, OBJETIVO_HOLISTICO_MODULAR, nombreRote } from '../constants/modular.js'

/**
 * Generador del .docx del PDC MODULAR MULTIGRADO (Secundaria).
 * Replica el formato real de la modalidad (documento de referencia del
 * Diplomado 2017, ajustado a lineamientos 2026: Ser/Saber/Hacer sin Decidir):
 *   Datos referenciales (con zona de intervención y años múltiples)
 *   Objetivo holístico de nivel
 *   1. Por área: años × (objetivo de aprendizaje · contenidos por semana)
 *   2. Componentes curriculares por semana: inicio común · actividad por año ·
 *      recursos · periodos
 *   3. Criterios de evaluación por dimensión (Ser común · Saber/Hacer por año)
 *   4. Adaptaciones curriculares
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
const GRIS = 'F2F2F2'
const MARGENES = { top: 60, bottom: 60, left: 80, right: 80 }
import {
  conEscala,
  esc,
  orientacionValidaDocx,
  propiedadesPagina,
} from './orientacionDocx.js'

const ANCHO_TABLA = 15398 // A4 APAISADO con márgenes de 720 dxa (la parrilla es ancha)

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
    width: width ? { size: esc(width), type: WidthType.DXA } : undefined,
    shading: fill ? { type: ShadingType.CLEAR, color: 'auto', fill } : undefined,
    columnSpan: colSpan,
    rowSpan,
    margins: MARGENES,
    verticalAlign: vAlign ?? VerticalAlign.TOP,
  })

const celdaTexto = (texto, { width, fill, colSpan, rowSpan, bold, size, align } = {}) =>
  celda({ children: parrafosMulti(texto, { bold, size, align }), width, fill, colSpan, rowSpan })

const celdaEncabezado = (texto, width, colSpan, rowSpan) =>
  celda({
    children: [
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [run(texto, { bold: true, color: '000000', size: 17 })],
      }),
    ],
    width,
    fill: AZUL,
    colSpan,
    rowSpan,
    vAlign: VerticalAlign.CENTER,
  })

const fechaBonita = (iso) => {
  if (!iso) return '…………'
  const [y, m, d] = String(iso).split('-')
  const MESES = [
    'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
    'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
  ]
  return `${Number(d)} de ${MESES[Number(m) - 1] ?? m} de ${y}`
}

// ── Datos referenciales ──────────────────────────────────────────────────────
function tablaDatosReferenciales(d) {
  const fila = (pares) =>
    new TableRow({
      children: pares.flatMap(([k, v]) => [
        celdaTexto(k, { width: 1900, fill: AZUL_CLARO, bold: true }),
        celdaTexto(v || '', { width: 5799 }),
      ]),
    })
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [celdaEncabezado('DATOS REFERENCIALES', ANCHO_TABLA, 4)],
      }),
      fila([
        ['Distrito educativo', d.distrito],
        ['Unidad educativa', d.unidad_educativa],
      ]),
      fila([
        ['Zona de intervención', d.zona_intervencion],
        ['Maestra/o', d.maestro],
      ]),
      fila([
        ['Nivel', 'EDUCACIÓN SECUNDARIA COMUNITARIA PRODUCTIVA'],
        ['Años de escolaridad', (d.anios ?? []).join(', ')],
      ]),
      fila([
        ['Campo', d.campo],
        ['Áreas', (d.areasNombres ?? []).join(', ')],
      ]),
      fila([
        ['Rote', nombreRote(d.rote)],
        ['Duración', `Del: ${fechaBonita(d.fecha_inicio)}  Al: ${fechaBonita(d.fecha_fin)}`],
      ]),
    ],
  })
}

// ── 1. Contenidos por área: años × semanas ───────────────────────────────────
function tablaContenidosArea(area, anios, semanasCount) {
  const ANCHO_ANIO = 900
  const ANCHO_OBJ = 2600
  const anchoSem = Math.floor((ANCHO_TABLA - ANCHO_ANIO - ANCHO_OBJ) / semanasCount)

  const encabezado = new TableRow({
    children: [
      celdaEncabezado('Año de escolaridad', ANCHO_ANIO),
      celdaEncabezado('Objetivo de aprendizaje', ANCHO_OBJ),
      ...Array.from({ length: semanasCount }, (_, i) =>
        celdaEncabezado(`Semana ${i + 1}`, anchoSem),
      ),
    ],
  })

  const filas = anios.map((anio) => {
    const datosAnio = area.porAnio?.[anio] ?? {}
    return new TableRow({
      children: [
        celdaTexto(anio, { width: ANCHO_ANIO, bold: true, fill: GRIS }),
        celdaTexto(datosAnio.objetivo || '', { width: ANCHO_OBJ }),
        ...Array.from({ length: semanasCount }, (_, i) =>
          celdaTexto(datosAnio.contenidos?.[i] || '', { width: anchoSem }),
        ),
      ],
    })
  })

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [celdaEncabezado(`ÁREA: ${area.area}`, ANCHO_TABLA, 2 + semanasCount)],
      }),
      encabezado,
      ...filas,
    ],
  })
}

// ── 2. Componentes curriculares por semana ───────────────────────────────────
function tablaComponentesArea(area, anios, semanasCount) {
  const ANCHO_ANIO = 900
  const ANCHO_INICIO = 2500
  const ANCHO_REC = 1900
  const ANCHO_PER = 900
  const ANCHO_APR = ANCHO_TABLA - ANCHO_ANIO - ANCHO_INICIO - ANCHO_REC - ANCHO_PER

  const filas = []
  for (let i = 0; i < semanasCount; i++) {
    const sem = area.semanas?.[i] ?? {}
    filas.push(
      new TableRow({
        children: [celdaEncabezado(`Semana ${i + 1}`, ANCHO_TABLA, 5)],
      }),
      new TableRow({
        children: [
          celdaEncabezado('Año', ANCHO_ANIO),
          celdaEncabezado('Actividades de inicio (comunes)', ANCHO_INICIO),
          celdaEncabezado('Actividades de aprendizaje', ANCHO_APR),
          celdaEncabezado('Recursos', ANCHO_REC),
          celdaEncabezado('Periodos', ANCHO_PER),
        ],
      }),
    )
    anios.forEach((anio, idx) => {
      const hijos = [
        celdaTexto(anio, { width: ANCHO_ANIO, bold: true, fill: GRIS }),
      ]
      if (idx === 0) {
        hijos.push(
          celdaTexto(sem.inicio || '', { width: ANCHO_INICIO, rowSpan: anios.length }),
        )
      }
      hijos.push(celdaTexto(sem.porAnio?.[anio] || '', { width: ANCHO_APR }))
      if (idx === 0) {
        hijos.push(celdaTexto(sem.recursos || '', { width: ANCHO_REC, rowSpan: anios.length }))
      }
      hijos.push(
        celdaTexto(String(sem.periodos ?? ''), {
          width: ANCHO_PER,
          align: AlignmentType.CENTER,
        }),
      )
      filas.push(new TableRow({ children: hijos }))
    })
  }

  return new Table({ width: { size: esc(ANCHO_TABLA), type: WidthType.DXA }, rows: filas })
}

// ── 3. Criterios de evaluación (Ser común · Saber/Hacer por año) ─────────────
function tablaCriteriosArea(area, anios) {
  const ANCHO_DIM = 1200
  const anchoAnio = Math.floor((ANCHO_TABLA - ANCHO_DIM) / anios.length)

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [celdaEncabezado('CRITERIOS DE EVALUACIÓN', ANCHO_TABLA, 1 + anios.length)],
      }),
      new TableRow({
        children: [
          celdaEncabezado('Dimensión', ANCHO_DIM),
          ...anios.map((a) => celdaEncabezado(a, anchoAnio)),
        ],
      }),
      new TableRow({
        children: [
          celdaTexto('Ser', { width: ANCHO_DIM, bold: true, fill: AZUL_CLARO }),
          celdaTexto(area.ser || '', { width: anchoAnio * anios.length, colSpan: anios.length }),
        ],
      }),
      new TableRow({
        children: [
          celdaTexto('Saber', { width: ANCHO_DIM, bold: true, fill: AZUL_CLARO }),
          ...anios.map((a) =>
            celdaTexto(area.porAnio?.[a]?.saber || '', { width: anchoAnio }),
          ),
        ],
      }),
      new TableRow({
        children: [
          celdaTexto('Hacer', { width: ANCHO_DIM, bold: true, fill: AZUL_CLARO }),
          ...anios.map((a) =>
            celdaTexto(area.porAnio?.[a]?.hacer || '', { width: anchoAnio }),
          ),
        ],
      }),
    ],
  })
}

// ── 4. Adaptaciones curriculares ─────────────────────────────────────────────
function tablaAdaptaciones(adaptaciones) {
  const filas = (adaptaciones?.significativas ?? [])
    .filter((a) => a?.contenido || a?.tipo || a?.adaptacion || a?.criterio)
    .map(
      (a) =>
        new TableRow({
          children: [
            celdaTexto(a.contenido || '', { width: 3850 }),
            celdaTexto(necesidadConCantidad(a), { width: 3850 }),
            celdaTexto(a.adaptacion || '', { width: 3848 }),
            celdaTexto(a.criterio || '', { width: 3850 }),
          ],
        }),
    )
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [celdaEncabezado('ADAPTACIONES CURRICULARES SIGNIFICATIVAS', ANCHO_TABLA, 4)],
      }),
      new TableRow({
        children: [
          celdaEncabezado('Contenidos', 3850),
          celdaEncabezado('Discapacidad / talento / TDAH / TEA y otros', 3850),
          celdaEncabezado('Adaptación', 3848),
          celdaEncabezado('Criterio de evaluación', 3850),
        ],
      }),
      ...(filas.length > 0
        ? filas
        : [
            new TableRow({
              children: [
                celdaTexto('', { width: 3850 }),
                celdaTexto('', { width: 3850 }),
                celdaTexto('', { width: 3848 }),
                celdaTexto('', { width: 3850 }),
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
 * Genera el .docx modular y devuelve { blob, nombre }.
 * `d`: { distrito, zona_intervencion, unidad_educativa, maestro, campo,
 *        areasNombres, anios, rote, num_pdc, fecha_inicio, fecha_fin,
 *        semanas_count, objetivoHolistico, areas: [{ area, porAnio, semanas, ser }],
 *        adaptaciones }
 */
export async function generarDocxModularBlob(d) {
  await ponerColores(d)
  // El layout está escrito en twips de la hoja horizontal: ahí la escala
  // vale 1 y el documento sale igual que siempre.
  const orientacion = orientacionValidaDocx(d?.orientacion, 'horizontal')
  return conEscala(orientacion, ANCHO_TABLA, () => armarDocxModular(d, orientacion))
}

async function armarDocxModular(d, orientacion) {
  const anios = d.anios ?? []
  const semanasCount = Number(d.semanas_count) || 5
  const separador = () => parrafo('', { size: 12 })

  const hijos = [
    parrafo(ENCABEZADO_MODULAR, { bold: true, size: 24, align: AlignmentType.CENTER }),
    parrafo(`PLAN DE DESARROLLO CURRICULAR N° ${d.num_pdc ?? 1}`, {
      bold: true,
      size: 20,
      align: AlignmentType.CENTER,
    }),
    separador(),
    tablaDatosReferenciales(d),
    separador(),
    new Table({
      width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
      rows: [
        new TableRow({
          children: [celdaEncabezado('OBJETIVO HOLÍSTICO DE NIVEL', ANCHO_TABLA)],
        }),
        new TableRow({
          children: [
            celdaTexto(d.objetivoHolistico?.trim() || OBJETIVO_HOLISTICO_MODULAR, {
              width: ANCHO_TABLA,
            }),
          ],
        }),
      ],
    }),
  ]

  for (const area of d.areas ?? []) {
    hijos.push(separador())
    // Perfil de salida del área (Planes y Programas 2023), si está definido.
    if (area.perfilSalida?.trim()) {
      hijos.push(
        new Table({
          width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
          rows: [
            new TableRow({
              children: [
                celdaEncabezado(
                  `PERFIL DE SALIDA · ${(area.area || '').toUpperCase()}`,
                  ANCHO_TABLA,
                ),
              ],
            }),
            new TableRow({
              children: [celdaTexto(area.perfilSalida.trim(), { width: ANCHO_TABLA })],
            }),
          ],
        }),
        separador(),
      )
    }
    hijos.push(
      parrafo('1. Desarrollo de contenidos', { bold: true, size: 20 }),
      tablaContenidosArea(area, anios, semanasCount),
      separador(),
      parrafo('2. Componentes curriculares', { bold: true, size: 20 }),
      tablaComponentesArea(area, anios, semanasCount),
      separador(),
      parrafo('3. Criterios de evaluación', { bold: true, size: 20 }),
      tablaCriteriosArea(area, anios),
    )
  }

  hijos.push(
    separador(),
    parrafo('4. Adaptaciones curriculares', { bold: true, size: 20 }),
    parrafo(
      '(Estudiantes con dificultades en el aprendizaje, ritmos de aprendizaje distintos y otros.)',
      { italics: true, size: 16 },
    ),
    tablaAdaptaciones(d.adaptaciones),
  )

  const doc = new Document({
    styles: { default: { document: { run: { font: 'Arial', size: 18 } } } },
    sections: [
      {
        ...(await encabezadoInstitucional(d)),
        properties: {
          page: propiedadesPagina(orientacion),
        },
        children: hijos,
      },
    ],
  })

  const blob = await Packer.toBlob(doc)
  // Sin campo el nombre salía «PDC_Modular__Rote1_N1.docx», con el hueco a la
  // vista en el disco del maestro.
  const campo = limpiar(d.campo)
  // Con sus contenidos al final: dos PDC del mismo rote no se confundían en descargas.
  const nombre = `PDC_Modular${campo ? `_${campo}` : ''}_Rote${d.rote ?? 1}_N${d.num_pdc ?? 1}${sufijoPDC(d, { conNumero: false })}.docx`
  return { blob, nombre }
}

export async function generarYDescargarDocxModular(datos) {
  const { blob, nombre } = await generarDocxModularBlob(datos)
  descargarArchivo(blob, nombre)
}
