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
import { ENCABEZADO_MULTIGRADO } from '../constants/multigrado.js'
import { OBJETIVOS_HOLISTICOS } from '../constants/sep.js'
import { tablaIntegracion } from './multigradoDiferenciacion.js'
import { condensarMomentos } from './momentosResumen.js'

/**
 * Generador del .docx del PDC MULTIGRADO de Primaria (aula multiaño).
 *
 * Sigue la Plantilla_Multigrado_2026: lo que la distingue del PDC de Primaria
 * regular es que ANTES del desarrollo va una tabla de integración de contenidos
 * afines por años de escolaridad, y que el desarrollo se organiza por año y no
 * por área.
 *
 *   Datos referenciales (años atendidos, matrícula, PSP, currículo regionalizado)
 *   Objetivo holístico de nivel + núcleo común del plan
 *   1. Integración de contenidos curriculares afines por años
 *   2. Desarrollo por año de escolaridad
 *   3. Adaptaciones curriculares
 *
 * El formato no es único a nivel nacional: la guía 2026 advierte que debe
 * adecuarse a lo que instruya la Dirección Distrital, así que el documento sale
 * editable y sin marcas que impidan ajustarlo.
 */

// Estilo formal (08-11-2026): encabezados grises con texto negro, como el PDC regular.
let AZUL = 'E3E3E3'
// Salto de línea dentro de una celda del documento.
const SALTO = '\n'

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

const ANCHO_TABLA = 15398 // A4 apaisado: la parrilla por años es ancha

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
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre',
  ]
  return `${Number(d)} de ${MESES[Number(m) - 1] ?? m} de ${y}`
}

const ORDINALES = {
  '1°': 'PRIMERO',
  '2°': 'SEGUNDO',
  '3°': 'TERCERO',
  '4°': 'CUARTO',
  '5°': 'QUINTO',
  '6°': 'SEXTO',
}
/** "1°" → "PRIMERO"; "1° y 2°" → "PRIMERO Y SEGUNDO" (como la plantilla). */
const rotuloColumna = (columna) =>
  columna.anios.map((a) => ORDINALES[a] ?? a).join(' Y ') || columna.etiqueta

// ── Datos referenciales ──────────────────────────────────────────────────────
function tablaDatosReferenciales(d) {
  const fila = (pares) =>
    new TableRow({
      children: pares.flatMap(([k, v]) => [
        celdaTexto(k, { width: 1900, fill: AZUL_CLARO, bold: true }),
        celdaTexto(v || '', { width: 5799 }),
      ]),
    })
  const matricula = (d.anios ?? [])
    .map((a) => {
      const n = d.matricula?.[a]
      return n ? `${a} (${n})` : a
    })
    .join(', ')

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({ children: [celdaEncabezado('DATOS REFERENCIALES', ANCHO_TABLA, 4)] }),
      fila([
        ['Distrito educativo', d.distrito],
        ['Unidad educativa', d.unidad_educativa],
      ]),
      fila([
        ['Maestra/o', d.maestro],
        ['Director/a', d.director],
      ]),
      fila([
        ['Nivel', 'EDUCACIÓN PRIMARIA COMUNITARIA VOCACIONAL — MULTIGRADO'],
        ['Años y matrícula', matricula],
      ]),
      fila([
        ['Trimestre', d.trimestre ? `${d.trimestre}° trimestre` : ''],
        ['Duración', `Del: ${fechaBonita(d.fecha_inicio)}  Al: ${fechaBonita(d.fecha_fin)}`],
      ]),
      // Sin fila de PSP: el Art. 5 de la RM 0001/2026 hace que el PDC
      // SUSTITUYA y unifique la intencionalidad del Proyecto Socioproductivo y
      // del Plan de Convivencia Pacífica y Armónica. Referenciar un PSP aparte
      // sería pedir un instrumento que la normativa de esta gestión ya no
      // contempla; en multigrado esa intencionalidad la carga el núcleo común.
      fila([
        ['Currículo regionalizado', d.curriculo_regionalizado],
        ['Lenguas de trabajo', d.lenguas],
      ]),
    ],
  })
}

// ── Objetivo holístico + núcleo común ────────────────────────────────────────
function tablaObjetivo(d) {
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    rows: [
      new TableRow({
        children: [celdaEncabezado('OBJETIVO HOLÍSTICO', ANCHO_TABLA, 2)],
      }),
      new TableRow({
        children: [
          celdaTexto('Núcleo común', { width: 2600, fill: AZUL_CLARO, bold: true }),
          // El producto común va en la misma celda y no en una fila aparte: es
          // parte de la situación articuladora —lo que cada año aporta a un
          // mismo resultado— y la plantilla oficial no tiene más filas aquí.
          celdaTexto(
            [d.nucleo || '', d.productoComun ? `Producto común: ${d.productoComun}` : '']
              .filter(Boolean)
              .join(SALTO),
            { width: ANCHO_TABLA - 2600 },
          ),
        ],
      }),
      new TableRow({
        children: [
          celdaTexto('Objetivo', { width: 2600, fill: AZUL_CLARO, bold: true }),
          celdaTexto(d.objetivoHolistico?.trim() || OBJETIVOS_HOLISTICOS.Primaria, {
            width: ANCHO_TABLA - 2600,
          }),
        ],
      }),
    ],
  })
}

// ── 1. Integración de contenidos afines por años ─────────────────────────────
function tablaIntegracionContenidos(d, columnas) {
  const ANCHO_SEM = 1500
  const ANCHO_AREA = 2600
  const anchoCol = Math.floor((ANCHO_TABLA - ANCHO_SEM - ANCHO_AREA) / Math.max(columnas.length, 1))
  const semanas = tablaIntegracion(d.areas ?? [], columnas, d.semanas ?? 4)

  const filas = [
    new TableRow({
      children: [
        celdaEncabezado('Semana', ANCHO_SEM, 1, 2),
        celdaEncabezado('Áreas', ANCHO_AREA, 1, 2),
        celdaEncabezado(
          'Integración de contenidos curriculares afines por años de escolaridad',
          anchoCol * columnas.length,
          columnas.length,
        ),
      ],
    }),
    new TableRow({
      children: columnas.map((c) => celdaEncabezado(rotuloColumna(c), anchoCol)),
    }),
  ]

  for (const s of semanas) {
    s.filas.forEach((f, i) => {
      filas.push(
        new TableRow({
          children: [
            ...(i === 0
              ? [
                  celda({
                    children: [
                      new Paragraph({
                        alignment: AlignmentType.CENTER,
                        children: [run(`Semana ${s.semana}`, { bold: true })],
                      }),
                    ],
                    width: ANCHO_SEM,
                    fill: GRIS,
                    rowSpan: s.filas.length,
                    vAlign: VerticalAlign.CENTER,
                  }),
                ]
              : []),
            celdaTexto(f.area, { width: ANCHO_AREA, bold: true }),
            ...columnas.map((c) => celdaTexto(f.porColumna[c.etiqueta] || '', { width: anchoCol })),
          ],
        }),
      )
    })
  }

  return new Table({ width: { size: esc(ANCHO_TABLA), type: WidthType.DXA }, rows: filas })
}

// ── 2. Desarrollo por año de escolaridad ─────────────────────────────────────
function tablaDesarrollo(d, columnas) {
  // Los momentos son, con diferencia, la columna con más texto: es la que fija
  // la altura de cada fila y por lo tanto el largo del documento. Se le da el
  // ancho que las demás no necesitan —el año son dos palabras y los períodos un
  // número— para que el mismo contenido ocupe menos hojas.
  const A_ANIO = 1200
  const A_OBJ = 2900
  const A_MOM = 6400
  const A_REC = 2000
  const A_PER = 700
  const A_CRI = ANCHO_TABLA - A_ANIO - A_OBJ - A_MOM - A_REC - A_PER

  const filas = [
    new TableRow({
      children: [
        celdaEncabezado('Año de escolaridad', A_ANIO),
        celdaEncabezado('Objetivo de aprendizaje', A_OBJ),
        celdaEncabezado('Momentos del proceso formativo', A_MOM),
        celdaEncabezado('Recursos', A_REC),
        celdaEncabezado('Períodos', A_PER),
        celdaEncabezado('Criterios de evaluación', A_CRI),
      ],
    }),
  ]

  for (const c of columnas) {
    const bloque = d.porColumna?.[c.etiqueta] ?? {}
    const criterios = bloque.criterios ?? {}
    const textoCriterios = [
      criterios.ser && `SER: ${criterios.ser}`,
      criterios.saber && `SABER: ${criterios.saber}`,
      criterios.hacer && `HACER: ${criterios.hacer}`,
    ]
      .filter(Boolean)
      .join('\n')
    filas.push(
      new TableRow({
        children: [
          celdaTexto(rotuloColumna(c), { width: A_ANIO, bold: true, align: AlignmentType.CENTER }),
          celdaTexto(bloque.objetivo || '', { width: A_OBJ }),
          // Los PDC guardados antes del resumen llevan los momentos ya
          // volcados a texto, semana por semana: se reagrupan aquí para que
          // re-descargar uno viejo no siga dando un documento de 30 hojas.
          celdaTexto(condensarMomentos(bloque.momentos, columnas.length), { width: A_MOM }),
          celdaTexto((bloque.recursos ?? []).join('\n'), { width: A_REC }),
          celdaTexto(bloque.periodos != null ? String(bloque.periodos) : '', {
            width: A_PER,
            align: AlignmentType.CENTER,
          }),
          celdaTexto(textoCriterios, { width: A_CRI }),
        ],
      }),
    )
  }

  return new Table({ width: { size: esc(ANCHO_TABLA), type: WidthType.DXA }, rows: filas })
}

// ── 3. Adaptaciones curriculares ─────────────────────────────────────────────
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
    .replace(/[^a-zA-Z0-9]+/g, '_')
    .replace(/^_+|_+$/g, '')

export async function generarDocxMultigradoBlob(d) {
  await ponerColores(d)
  // El layout está escrito en twips de la hoja horizontal: ahí la escala
  // vale 1 y el documento sale igual que siempre.
  const orientacion = orientacionValidaDocx(d?.orientacion, 'horizontal')
  return conEscala(orientacion, ANCHO_TABLA, () => armarDocxMultigrado(d, orientacion))
}

async function armarDocxMultigrado(d, orientacion) {
  const columnas = d.columnas ?? []
  const separador = () => parrafo('', { size: 12 })

  const hijos = [
    parrafo(ENCABEZADO_MULTIGRADO, { bold: true, size: 24, align: AlignmentType.CENTER }),
    parrafo(`PLAN DE DESARROLLO CURRICULAR N° ${d.num_pdc ?? 1}`, {
      bold: true,
      size: 20,
      align: AlignmentType.CENTER,
    }),
    separador(),
    tablaDatosReferenciales(d),
    separador(),
    tablaObjetivo(d),
    separador(),
    parrafo('1. Integración de contenidos curriculares afines por años', {
      bold: true,
      size: 20,
    }),
    tablaIntegracionContenidos(d, columnas),
    separador(),
    parrafo('2. Desarrollo por año de escolaridad', { bold: true, size: 20 }),
    tablaDesarrollo(d, columnas),
    separador(),
    parrafo('3. Adaptaciones curriculares', { bold: true, size: 20 }),
    parrafo(
      '(Estudiantes con dificultades en el aprendizaje, ritmos de aprendizaje distintos y otros.)',
      { italics: true, size: 16 },
    ),
    tablaAdaptaciones(d.adaptaciones),
  ]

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
  const anios = (d.anios ?? []).map((a) => a.replace('°', '')).join('-')
  // La unidad educativa es opcional: sin ella el nombre terminaba en «_.docx».
  const ue = limpiar(d.unidad_educativa)
  // El núcleo común abreviado distingue un PDC multigrado de otro del mismo N°.
  const nombre = `PDC_Multigrado_${anios || 'aula'}_T${d.trimestre ?? 1}_N${d.num_pdc ?? 1}${sufijoPDC(d, { conNumero: false })}${ue ? `_${ue}` : ''}.docx`
  return { blob, nombre }
}

export async function generarYDescargarDocxMultigrado(datos) {
  const { blob, nombre } = await generarDocxMultigradoBlob(datos)
  descargarArchivo(blob, nombre)
}
