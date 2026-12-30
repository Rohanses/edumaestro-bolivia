import { holisticosDelDocumento } from './holisticoDocumento.js'
import { obtenerIdentidad } from './identidadInstitucional.js'
import { hex, paletaDe, quiereColor } from './paletaDocumentos.js'
import { encabezadoInstitucional } from './membreteDocx.js'
import { descargarArchivo } from './descargarArchivo.js'
import { sufijoPDC } from './temasPdc.js'
import { PUNTOS_FICHA, tablaFicha } from './registroEnPapel.js'
import {
  AlignmentType,
  BorderStyle,
  Document,
  ImageRun,
  Packer,
  PageBreak,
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
  OBJETIVOS_HOLISTICOS,
  encabezadoDeNivel,
  formacionCEA,
  AREAS_CEA_HUMANISTICA,
} from '../constants/sep.js'
import {
  areasDePDC,
  DIMENSIONES,
  FORMATOS,
  PONDERACION_2026,
  PUNTOS_TOTALES,
  ESCALA_AUTOEVAL,
  indicadoresAutoevaluacion,
  ASPECTOS_AUTOEVAL,
  planDiagnostico,
} from './evaluacion.js'
import { actividadesDePDC, esCualitativo } from './actividadesEvaluativas.js'
import {
  conEscala,
  esc,
  escLista,
  orientacionValidaDocx,
  propiedadesPagina,
} from './orientacionDocx.js'
import { lineasConVineta } from './pdcFormato.js'
import { TITULO_VERIFICACION } from './estrategiaEnMateria.js'
import {
  NOTA_MATERIAL,
  TITULO_MATERIAL,
  paginaImpresa,
  paginasDelMaterial,
  urlPagina,
} from './estrategiaSecundaria.js'
import { FORMATOS_PDC } from '../constants/formatosPDC.js'
import { estudiantesConAdaptacion, etiquetaFila, nombreNecesidad } from './adaptacionesTemas.js'
import { unidadesDelPlan } from './unidadesCEA.js'
import { NORMA } from './normaVigente.js'

// ─────────────────────────────────────────────────────────────────────────────
// PARSER — convierte el texto crudo de Claude (formato === SECCIÓN ===)
// en un objeto estructurado { objetivoHolistico, objetivoAprendizaje, semanas, criterios }
// ─────────────────────────────────────────────────────────────────────────────

const sinAcentos = (s) => s.normalize('NFD').replace(/[̀-ͯ]/g, '').toUpperCase().trim()

export function parsePDC(texto) {
  const secciones = {}
  const re = /^===\s*(.+?)\s*===\s*$/gm
  const marcas = []
  let m
  while ((m = re.exec(texto)) !== null) {
    marcas.push({ nombre: sinAcentos(m[1]), inicio: m.index, finEncabezado: re.lastIndex })
  }
  marcas.forEach((marca, i) => {
    const fin = i + 1 < marcas.length ? marcas[i + 1].inicio : texto.length
    secciones[marca.nombre] = texto.slice(marca.finEncabezado, fin).trim()
  })

  const campoSemana = (bloque, etiqueta) => {
    const reCampo = new RegExp(
      `${etiqueta}:\\s*([\\s\\S]*?)(?=\\n\\s*(?:CONTENIDO|MOMENTOS|RECURSOS|PER[IÍ]ODOS)\\s*:|$)`,
      'i',
    )
    const match = bloque.match(reCampo)
    return match ? match[1].trim() : ''
  }

  const semanas = [1, 2, 3, 4].map((n) => {
    const bloque = secciones[`SEMANA ${n}`] || ''
    return {
      contenido: campoSemana(bloque, 'CONTENIDO'),
      momentos: campoSemana(bloque, 'MOMENTOS'),
      recursos: campoSemana(bloque, 'RECURSOS'),
      periodos: campoSemana(bloque, 'PER[IÍ]ODOS'),
    }
  })

  const bloqueCriterios = secciones['CRITERIOS DE EVALUACION'] || ''
  const listaCriterios = (dimension) => {
    const reDim = new RegExp(
      `${dimension}\\s*:\\s*([\\s\\S]*?)(?=\\n\\s*(?:SER|SABER|HACER)\\s*:|$)`,
      'i',
    )
    const match = bloqueCriterios.match(reDim)
    if (!match) return []
    return match[1]
      .split('\n')
      .map((l) =>
        l
          .replace(/^\s*\d+\s*[.)]\s*/, '')
          .replace(/^\s*[-•]\s*/, '')
          .trim(),
      )
      .filter(Boolean)
  }

  return {
    objetivoHolistico: secciones['OBJETIVO HOLISTICO'] || '',
    objetivoAprendizaje: secciones['OBJETIVO DE APRENDIZAJE'] || '',
    semanas,
    criterios: {
      ser: listaCriterios('SER'),
      saber: listaCriterios('SABER'),
      hacer: listaCriterios('HACER'),
    },
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// HELPERS DOCX
// ─────────────────────────────────────────────────────────────────────────────

// Estilo formal (pedido del usuario, 08-11-2026): encabezados en gris con texto
// negro y bordes oscuros. El azul fuerte salía gris oscuro en la fotocopia y el
// texto blanco encima se perdía; el color queda para los escudos del membrete.
// Los nombres AZUL/AZUL_CLARO se conservan para no tocar cada tabla.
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
const GRIS_CLARO = 'F2F2F2'
const GRIS_BORDE = '595959'
const TEXTO_ENCABEZADO = '000000'
// Títulos con serifa: la tabla sigue en Arial, que se lee mejor en letra chica.
const SERIFA = 'Georgia'
const ANCHO_TABLA = 10466

// La orientación del papel vive en `orientacionDocx.js`, compartida con los
// generadores de Especial, Modular y Multigrado.

const BORDE = { style: BorderStyle.SINGLE, size: 1, color: GRIS_BORDE }
const BORDES_TABLA = {
  top: BORDE,
  bottom: BORDE,
  left: BORDE,
  right: BORDE,
  insideHorizontal: BORDE,
  insideVertical: BORDE,
}
const MARGENES_CELDA = { top: 60, bottom: 60, left: 100, right: 100 }

const run = (text, { bold, italics, color, size, font, espacio } = {}) =>
  new TextRun({
    text,
    font: font ?? 'Arial',
    size: size ?? 18,
    bold,
    italics,
    color,
    characterSpacing: espacio,
  })

const parrafo = (texto, { bold, italics, color, size, align, font, espacio } = {}) =>
  new Paragraph({
    alignment: align,
    children: [run(texto, { bold, italics, color, size, font, espacio })],
  })

// Texto multilínea → varios párrafos dentro de una celda.
//
// `vinetas`: cuando la celda trae una LISTA (recursos, momentos, varios temas),
// cada elemento sale con «• ». Sin eso las líneas quedaban pegadas y la celda
// parecía un párrafo corrido: no se distinguía un recurso del siguiente. La
// regla de qué es lista y qué es párrafo vive en `lineasConVineta`, compartida
// con la vista previa para que ambas partan el texto igual.
const parrafosMulti = (texto, opts = {}) => {
  const { vinetas, ...resto } = opts
  if (vinetas) {
    const lineas = lineasConVineta(texto)
    return lineas.length ? lineas.map((l) => parrafo(l, resto)) : [parrafo('', resto)]
  }
  const lineas = String(texto || '').split('\n')
  if (lineas.length === 0) return [parrafo('', resto)]
  return lineas.map((l) => parrafo(l, resto))
}

const celda = ({ children, width, fill, colSpan, rowSpan, vAlign }) =>
  new TableCell({
    children,
    width: width ? { size: esc(width), type: WidthType.DXA } : undefined,
    shading: fill ? { type: ShadingType.CLEAR, color: 'auto', fill } : undefined,
    columnSpan: colSpan,
    rowSpan,
    margins: MARGENES_CELDA,
    verticalAlign: vAlign ?? VerticalAlign.TOP,
  })

const celdaEncabezado = (texto, width, colSpan) =>
  celda({
    children: [
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [run(texto, { bold: true, color: TEXTO_ENCABEZADO, size: 17, font: SERIFA })],
      }),
    ],
    width,
    fill: AZUL,
    colSpan,
    vAlign: VerticalAlign.CENTER,
  })

const celdaEtiqueta = (texto, width) =>
  celda({
    children: [parrafo(texto, { bold: true })],
    width,
    fill: AZUL_CLARO,
    vAlign: VerticalAlign.CENTER,
  })

// ─────────────────────────────────────────────────────────────────────────────
// TABLA 1 — DATOS REFERENCIALES (4 columnas)
// ─────────────────────────────────────────────────────────────────────────────

/**
 * Encabezado comun de las planificaciones de CEA, tal como llegan de un centro
 * real (CEA Villa Montes, gestion 2025): los datos referenciales como lista, la
 * franja del objetivo del centro y la fila de Objetivo Holistico + Tema
 * Generador.
 *
 * Donde los ejemplos de 2025 ponen «TITULO DEL PSP» va el objetivo del POA: en
 * 2026 el PSP ya no se maneja y la planificacion se centralizo en el POA
 * (RM 0001/2026, Art. 28).
 */
function encabezadoCEA(d, area, titulo, extras = []) {
  const dato = (etiqueta, valor) =>
    new Paragraph({
      children: [run('• ' + etiqueta + '  ', { bold: true }), run(valor || '')],
    })
  return [
    parrafo(titulo, { bold: true, size: 26, align: AlignmentType.CENTER }),
    parrafo(''),
    parrafo('Datos Referenciales:', { bold: true }),
    dato('Direccion Distrital de Educacion:', d.distrito),
    dato('C.E.A.:', d.unidad_educativa),
    dato('Director/a:', d.director),
    dato('Docente:', d.maestro),
    dato('Nivel:', d.grado),
    dato('Semestre y Gestion:', d.semestreTexto),
    dato('Modulo:', d.moduloTexto),
    ...extras.map((x) => dato(x[0], x[1])),
    parrafo(''),
    new Table({
      width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
      borders: BORDES_TABLA,
      rows: [
        new TableRow({
          children: [
            celda({
              children: [
                parrafo('OBJETIVO DEL POA DEL CENTRO', { bold: true, align: AlignmentType.CENTER }),
                ...parrafosMulti(d.objetivoPOA || ''),
              ],
              width: ANCHO_TABLA,
              colSpan: 2,
              fill: AZUL_CLARO,
            }),
          ],
        }),
        new TableRow({
          children: [
            celdaEncabezado('Objetivo Holistico', 5233),
            celdaEncabezado('Tema Generador', 5233),
          ],
        }),
        new TableRow({
          children: [
            celda({
              children: parrafosMulti(area.objetivoHolistico || d.objetivoHolistico || ''),
              width: 5233,
            }),
            celda({
              children: parrafosMulti(d.temaGenerador || '', { vinetas: true }),
              width: 5233,
            }),
          ],
        }),
      ],
    }),
    parrafo(''),
  ]
}

/** Las firmas al pie, como en el documento del centro. */
function firmasCEA() {
  return [
    parrafo(''),
    parrafo(''),
    parrafo('_____________________                        _____________________', {
      align: AlignmentType.CENTER,
    }),
    parrafo('Firma Facilitador/a                                  VoBo. Director/a', {
      align: AlignmentType.CENTER,
    }),
  ]
}

/**
 * PLANIFICACION MODULAR: el modulo completo del semestre.
 * Contenidos · Temas generadores · Actividades articuladas al POA · Producto · Tiempo
 */
function documentoModularSemestre(d, areas) {
  const area = areas[0] ?? {}
  const cols = [2400, 2000, 2200, 2400, 1466]
  // UNA FILA POR UNIDAD TEMATICA. Antes iban las nueve juntas en una celda y las
  // otras columnas quedaban repetidas: en el documento del centro cada unidad
  // tiene su renglon. Lo que es del MODULO —temas generadores, actividades y
  // tiempo— se fusiona verticalmente con rowSpan.
  const unidades = unidadesDelPlan(area)
  const n = unidades.length || 1

  const filas = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('CONTENIDOS', cols[0]),
        celdaEncabezado('TEMAS GENERADORES', cols[1]),
        celdaEncabezado('ACTIVIDADES ARTICULADAS AL POA', cols[2]),
        celdaEncabezado('PRODUCTO', cols[3]),
        celdaEncabezado('TIEMPO', cols[4]),
      ],
    }),
  ]

  unidades.forEach((u, i) => {
    const celdas = [celda({ children: parrafosMulti(u.titulo), width: cols[0] })]
    if (i === 0) {
      celdas.push(
        celda({
          children: parrafosMulti(d.temaGenerador || '', { vinetas: true }),
          width: cols[1],
          rowSpan: n,
        }),
        celda({
          children: parrafosMulti(d.actividadesPSP || '', { vinetas: true }),
          width: cols[2],
          rowSpan: n,
        }),
      )
    }
    // El producto SI es por unidad: es lo que el participante entrega de ella.
    celdas.push(celda({ children: parrafosMulti(u.momentos.produccion), width: cols[3] }))
    if (i === 0) {
      celdas.push(
        celda({
          children: [parrafo(d.tiempoModulo || '', { align: AlignmentType.CENTER })],
          width: cols[4],
          rowSpan: n,
          vAlign: VerticalAlign.CENTER,
        }),
      )
    }
    filas.push(new TableRow({ children: celdas }))
  })

  return [
    ...encabezadoCEA(d, area, 'PLANIFICACIÓN MODULAR'),
    new Table({
      width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
      borders: BORDES_TABLA,
      rows: filas,
    }),
    ...firmasCEA(),
  ]
}

/**
 * PLANIFICACION AULA/TALLER: como se desarrolla el modulo en clase.
 * Contenidos · Momentos · Tecnicas · Procedimiento · Recursos · Criterios
 *
 * Los cuatro momentos van en filas y los criterios por DIMENSION al lado,
 * DECIDIR incluido: en EPJA esa dimension se evalua con criterio propio.
 */
function documentoAulaTaller(d, areas) {
  const area = areas[0] ?? {}
  const cols = [2200, 1500, 1500, 2200, 1500, 1566]
  // UNA FILA POR UNIDAD TEMATICA, con SU metodologia, SUS recursos y SU
  // evaluacion. Los cuatro momentos van dentro de la fila, rotulados, en el
  // orden del documento: Practica · Teoria · Valoracion · Produccion.
  const unidades = unidadesDelPlan(area)
  const TECNICAS = [
    'Exploración de conocimientos previos',
    'Aprendizaje basado en problemas',
    'Aprendizaje basado en el pensamiento',
    'Trabajo comunitario productivo',
  ]

  const filas = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('CONTENIDOS', cols[0]),
        celdaEncabezado('MOMENTOS METODOLÓGICOS', cols[1]),
        celdaEncabezado('TÉCNICAS', cols[2]),
        celdaEncabezado('PROCEDIMIENTO', cols[3]),
        celdaEncabezado('RECURSOS MATERIALES', cols[4]),
        celdaEncabezado('CRITERIOS DE EVALUACIÓN', cols[5]),
      ],
    }),
  ]

  unidades.forEach((u) => {
    const m = u.momentos
    const momentos = ['Práctica', 'Teoría', 'Valoración', 'Producción']
    const textos = [m.practica, m.teoria, m.valoracion, m.produccion]
    filas.push(
      new TableRow({
        children: [
          celda({ children: parrafosMulti(u.titulo), width: cols[0] }),
          celda({
            children: momentos.map((x) => parrafo('• ' + x, { bold: true })),
            width: cols[1],
          }),
          celda({ children: TECNICAS.map((x) => parrafo('• ' + x)), width: cols[2] }),
          celda({ children: parrafosMulti(textos.join(SALTO), { vinetas: true }), width: cols[3] }),
          celda({ children: parrafosMulti(u.recursos, { vinetas: true }), width: cols[4] }),
          celda({ children: parrafosMulti(u.criterios, { vinetas: true }), width: cols[5] }),
        ],
      }),
    )
  })

  return [
    ...encabezadoCEA(d, area, 'PLANIFICACIÓN AULA/TALLER', [['Duración:', d.tiempoModulo]]),
    new Table({
      width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
      borders: BORDES_TABLA,
      rows: filas,
    }),
    ...firmasCEA(),
  ]
}

/**
 * El documento que entregan los Centros de Educacion Alternativa.
 *
 * Sigue la planificacion modular real de un CEA, no el PDC: encabezado del
 * centro, datos referenciales del MODULO, Objetivo General del POA —que es del
 * centro y lo escribe el facilitador—, Objetivo Holistico del modulo, la tabla
 * de seis columnas y las firmas. No lleva adaptaciones curriculares
 * significativas: ese apartado es del PDC de Educacion Regular.
 */
function documentoModularCEA(d, areas) {
  const area = areas[0] ?? {}
  const hijos = [
    parrafo(d.unidad_educativa || 'Centro de Educación Alternativa', {
      bold: true,
      size: 22,
      align: AlignmentType.CENTER,
    }),
    parrafo('PLANIFICACIÓN MODULAR', { bold: true, size: 24, align: AlignmentType.CENTER }),
    parrafo(formacionCEA(d.grado), {
      bold: true,
      size: 20,
      align: AlignmentType.CENTER,
    }),
    parrafo(''),
    parrafo('DATOS REFERENCIALES', { bold: true, size: 20 }),
    tablaDatosReferencialesCEA(d),
    parrafo(''),
  ]

  // El POA y el holistico van en UNA FILA DE DOS CELDAS, como en la
  // planificacion real, no como parrafos sueltos. La celda del POA se dibuja
  // SIEMPRE aunque venga vacia: es el espacio donde el facilitador escribe el
  // objetivo general de su centro, y sin la celda no hay donde ponerlo.
  hijos.push(
    new Table({
      width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
      borders: BORDES_TABLA,
      rows: [
        new TableRow({
          children: [
            celda({
              children: [
                parrafo('Objetivo General POA:', { bold: true }),
                ...parrafosMulti(d.objetivoPOA || '', { size: 18 }),
              ],
              width: 5233,
            }),
            celda({
              children: [
                parrafo('Objetivo Holístico:', { bold: true }),
                ...parrafosMulti(
                  area.objetivoHolistico?.trim() || d.objetivoHolistico?.trim() || '',
                  { size: 18 },
                ),
              ],
              width: 5233,
            }),
          ],
        }),
      ],
    }),
    parrafo(''),
    tablaModulosCEA({ ...d, ...area }),
    parrafo(''),
    parrafo(''),
    // Las firmas van al pie, como en el documento que entregan al distrito.
    parrafo('_____________________                            _____________________', {
      align: AlignmentType.CENTER,
    }),
    parrafo('Facilitador/a                                                  Director/a', {
      align: AlignmentType.CENTER,
    }),
  )
  return hijos
}

/**
 * Datos referenciales de la PLANIFICACION MODULAR de CEA.
 *
 * No son los del PDC. El documento que firman los facilitadores identifica el
 * CENTRO y el MODULO, no el aula: no hay «Grado y paralelo» ni «Trimestre» sino
 * Nivel tecnico y Semestre, y en vez de «Unidad Educativa» va «C.E.A.». La
 * persona que ensena es el FACILITADOR, no la maestra.
 */
function tablaDatosReferencialesCEA(d) {
  const pares = [
    ['Dirección Distrital de Educación', d.distrito || ''],
    ['C.E.A.', d.unidad_educativa || ''],
    ['Director/a', d.director || ''],
    ['Facilitador/a', d.maestro || ''],
    [AREAS_CEA_HUMANISTICA.includes(d.area) ? 'Área' : 'Carrera', d.area || ''],
    ['Nivel', d.grado || ''],
    ['Semestre y Gestión', d.semestreTexto || ''],
    ['Módulo', d.moduloTexto || ''],
  ]
  const filas = []
  for (let i = 0; i < pares.length; i += 2) {
    const [et1, val1] = pares[i]
    const [et2, val2] = pares[i + 1] || ['', '']
    filas.push(
      new TableRow({
        children: [
          celdaEtiqueta(et1, 2400),
          celda({ children: [parrafo(val1)], width: 2833 }),
          celdaEtiqueta(et2, 2400),
          celda({ children: [parrafo(val2)], width: 2833 }),
        ],
      }),
    )
  }
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    borders: BORDES_TABLA,
    rows: filas,
  })
}

function tablaDatosReferenciales(d) {
  // Director/a va DEBAJO de Unidad Educativa, y en todos los niveles: Secundaria
  // no lo llevaba y su rejilla quedaba coja (4 datos a la izquierda, 3 a la
  // derecha). El PDC se entrega firmado a la dirección en todos los niveles, así
  // que la casilla hace falta siempre. Multigrado y Especial ya lo ubicaban así.
  const pares = [
    ['Distrito', d.distrito || ''],
    ['Unidad Educativa', d.unidad_educativa || ''],
    ['Maestra/o', d.maestro || ''],
    ['Director/a', d.director || ''],
  ]
  // En Inicial integrado esta casilla muestra el NIVEL (los campos van abajo, junto
  // al período); en el resto es el área única.
  const [etiquetaArea, valorArea] = d.esGlobalizado
    ? ['Nivel', 'Inicial en Familia Comunitaria']
    : ['Área', d.area || '']
  pares.push(
    [etiquetaArea, valorArea],
    ['Grado y paralelo', d.grado || ''],
    ['Trimestre', d.trimestre ? `${d.trimestre}° Trimestre` : ''],
    [
      'Carga horaria',
      d.carga_horaria_texto || d.periodos_semana
        ? `${d.carga_horaria_texto || d.periodos_semana} períodos/semana`
        : '',
    ],
  )

  const filas = []
  for (let i = 0; i < pares.length; i += 2) {
    const [et1, val1] = pares[i]
    const [et2, val2] = pares[i + 1] || ['', '']
    filas.push(
      new TableRow({
        children: [
          celdaEtiqueta(et1, 2000),
          celda({ children: [parrafo(val1)], width: 3233 }),
          celdaEtiqueta(et2, 2000),
          celda({ children: [parrafo(val2)], width: 3233 }),
        ],
      }),
    )
  }

  // Última fila. En Inicial: Período | Del…Al… | Campos | (lista de campos).
  // En el resto: Período | Del ___ Al ___ (colspan 3).
  const periodoTexto = `Del: ${d.fecha_inicio || '___________'}   Al: ${d.fecha_fin || '___________'}`
  const etiquetaCampos = String(d.campos || '').includes(' / ') ? 'Campos' : 'Campo'
  filas.push(
    new TableRow({
      children: d.esGlobalizado
        ? [
            celdaEtiqueta('Período', 2000),
            celda({ children: [parrafo(periodoTexto)], width: 3233 }),
            celdaEtiqueta(etiquetaCampos, 2000),
            celda({ children: [parrafo(d.campos || '')], width: 3233 }),
          ]
        : [
            celdaEtiqueta('Período', 2000),
            celda({ children: [parrafo(periodoTexto)], width: 8466, colSpan: 3 }),
          ],
    }),
  )

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista([2000, 3233, 2000, 3233]),
    borders: BORDES_TABLA,
    rows: filas,
  })
}

// ─────────────────────────────────────────────────────────────────────────────
// TABLA 2 — DESARROLLO (6 columnas)
// ─────────────────────────────────────────────────────────────────────────────

function textoCriterios(criterios) {
  const bloque = (titulo, items) =>
    `${titulo}:\n${(items || []).map((c, i) => `${i + 1}. ${c}`).join('\n')}`
  return [
    bloque('SER', criterios?.ser),
    bloque('SABER', criterios?.saber),
    bloque('HACER', criterios?.hacer),
    // La verificación de la Estrategia Nacional (lib/estrategiaEnMateria.js):
    // aparte, sin número de orden, porque no es un criterio con puntaje.
    ...(criterios?.verificacion?.length
      ? [`${TITULO_VERIFICACION}:\n${criterios.verificacion.join('\n')}`]
      : []),
  ].join('\n\n')
}

/**
 * Tabla de la PLANIFICACION MODULAR de los Centros de Educacion Alternativa.
 *
 * No es una variante del PDC: es otro documento (RM 0001/2026 Alternativa,
 * art. 28.I.a.2). La unidad tematica encabeza la fila, la metodologia reune los
 * cuatro momentos y la evaluacion va por dimensiones —con DECIDIR, que en
 * Educacion Regular no lleva criterio (Art. 29 II) pero en EPJA tiene 10 puntos
 * propios (RM 0183/2024, art. 13)—.
 *
 * Se dibuja aparte y no reusando `tablaPrincipal` porque casi nada coincide:
 * distintas columnas, distinto reparto por fila y distinto contenido.
 */
const SALTO = String.fromCharCode(10)

function tablaModulosCEA(d) {
  const cols = [1800, 2000, 2600, 1700, 900, 1466]
  // UNA FILA POR UNIDAD TEMATICA, igual que los otros formatos: antes la unidad
  // iba fusionada y los cuatro momentos ocupaban cuatro filas del modulo entero,
  // asi que con varias unidades no se sabia cual correspondia a cual.
  const unidades = unidadesDelPlan(d)
  const MOMENTOS = ['Práctica', 'Teoría', 'Valoración', 'Producción']

  const filas = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('Unidad temática', cols[0]),
        celdaEncabezado('Contenidos mínimos', cols[1]),
        celdaEncabezado('Metodología', cols[2]),
        celdaEncabezado('Recursos educativos', cols[3]),
        celdaEncabezado('Tiempo', cols[4]),
        celdaEncabezado('Evaluación', cols[5]),
      ],
    }),
  ]

  unidades.forEach((u) => {
    const m = u.momentos
    const metodologia = MOMENTOS.map(
      (etiqueta, k) => etiqueta + ': ' + [m.practica, m.teoria, m.valoracion, m.produccion][k],
    ).join(SALTO)
    const celdas = [
      celda({ children: parrafosMulti(u.titulo, { bold: true }), width: cols[0] }),
      celda({
        children: parrafosMulti(u.contenidosMinimos || '', { vinetas: true }),
        width: cols[1],
      }),
      celda({ children: parrafosMulti(metodologia, { vinetas: true }), width: cols[2] }),
      celda({ children: parrafosMulti(u.recursos, { vinetas: true }), width: cols[3] }),
    ]
    // El TIEMPO va por unidad y no fusionado: cada unidad tematica ocupa lo suyo
    // dentro del modulo, y el facilitador ajusta el de cada una.
    celdas.push(
      celda({
        children: [parrafo(d.tiempoModulo || '', { align: AlignmentType.CENTER })],
        width: cols[4],
        vAlign: VerticalAlign.CENTER,
      }),
    )
    celdas.push(celda({ children: parrafosMulti(u.criterios, { vinetas: true }), width: cols[5] }))
    filas.push(new TableRow({ children: celdas }))
  })

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    borders: BORDES_TABLA,
    rows: filas,
  })
}

function tablaPrincipal(d) {
  // CEA no entrega un PDC sino una planificacion modular: otra tabla entera.
  if (d.formato === 'modulos') return tablaModulosCEA(d)
  // Formato B: misma tabla de 6 columnas, pero la quinta trae los perfiles de
  // salida en vez de los períodos. Distintas direcciones distritales piden una
  // u otra; el maestro elige antes de descargar (ver constants/formatosPDC.js).
  const conPerfiles = d.formato === 'perfiles'
  // Los anchos viven en FORMATOS_PDC para que la vista previa dibuje lo mismo.
  const anchos = FORMATOS_PDC[conPerfiles ? 'perfiles' : 'periodos'].columnas.map((c) => c.ancho)
  const cursivaSemana = d.nivel === 'Secundaria'

  const encabezado = new TableRow({
    tableHeader: true,
    children: [
      celdaEncabezado('Objetivo de aprendizaje', anchos[0]),
      celdaEncabezado('Contenidos', anchos[1]),
      celdaEncabezado('Momentos del proceso formativo', anchos[2]),
      celdaEncabezado('Recursos', anchos[3]),
      celdaEncabezado(conPerfiles ? 'Perfiles de salida' : 'Períodos', anchos[4]),
      celdaEncabezado('Criterios de evaluación', anchos[5]),
    ],
  })

  const filas = [encabezado]

  for (let i = 0; i < 4; i++) {
    const s = d.semanas?.[i] || { contenido: '', momentos: '', recursos: '', periodos: '' }
    const celdas = []

    // Columna Objetivo: rowSpan=4, solo se declara en la primera fila de semanas
    if (i === 0) {
      celdas.push(
        celda({
          children: parrafosMulti(d.objetivoAprendizaje || '', { vinetas: true }),
          width: anchos[0],
          rowSpan: 4,
        }),
      )
    }

    // Contenidos: "Semana N" en cursiva negrita + contenido debajo
    celdas.push(
      celda({
        children: [
          parrafo(`Semana ${i + 1}`, { bold: true, italics: true }),
          ...parrafosMulti(s.contenido, { italics: cursivaSemana, vinetas: true }),
        ],
        width: anchos[1],
      }),
    )

    celdas.push(
      celda({
        children: parrafosMulti(s.momentos, { italics: cursivaSemana, vinetas: true }),
        width: anchos[2],
      }),
    )
    celdas.push(
      celda({
        children: parrafosMulti(s.recursos, { italics: cursivaSemana, vinetas: true }),
        width: anchos[3],
      }),
    )
    if (conPerfiles) {
      // El perfil de salida es del AÑO, no de la semana: se fusiona igual que el
      // objetivo para no repetir el mismo texto cuatro veces.
      if (i === 0) {
        celdas.push(
          celda({
            children: parrafosMulti(d.perfilSalida || '', { vinetas: true }),
            width: anchos[4],
            rowSpan: 4,
          }),
        )
      }
    } else {
      celdas.push(
        celda({
          children: [parrafo(String(s.periodos || ''), { align: AlignmentType.CENTER })],
          width: anchos[4],
          vAlign: VerticalAlign.CENTER,
        }),
      )
    }

    // Criterios: datos solo en la fila de la Semana 1; filas 2-4 vacías
    celdas.push(
      celda({
        children: i === 0 ? parrafosMulti(textoCriterios(d.criterios)) : [parrafo('')],
        width: anchos[5],
      }),
    )

    filas.push(new TableRow({ children: celdas }))
  }

  // Última fila: nota de adaptaciones curriculares (colspan 6, gris claro).
  // Es única del plan → solo se incluye cuando _incluirAdaptacion no es false.
  if (d._incluirAdaptacion !== false) {
    filas.push(
      new TableRow({
        children: [
          celda({
            children: [
              parrafo(
                'Adaptaciones curriculares: (Estudiantes con: dificultades en el aprendizaje generales y específicos, o ritmos de aprendizaje distinto y otros)',
                { bold: true },
              ),
              ...parrafosMulti(d.adaptaciones?.general || ''),
            ],
            width: ANCHO_TABLA,
            colSpan: 6,
            fill: GRIS_CLARO,
          }),
        ],
      }),
    )
  }

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(anchos),
    borders: BORDES_TABLA,
    rows: filas,
  })
}

// ─────────────────────────────────────────────────────────────────────────────
// TABLA 2-BIS — DESARROLLO GLOBALIZADO (Inicial): una fila por semana, cada una
// dedicada a un campo con su propio objetivo de aprendizaje (sin rowSpan).
// ─────────────────────────────────────────────────────────────────────────────

function tablaGlobalizado(d) {
  const anchos = [2200, 1800, 3300, 1600, 1566]
  const semanas = d.semanasGlobalizado ?? []
  const n = semanas.length || 1

  const encabezado = new TableRow({
    tableHeader: true,
    children: [
      celdaEncabezado('Campos y sus áreas de saberes y conocimientos', anchos[0]),
      celdaEncabezado('Perfiles de salida', anchos[1]),
      celdaEncabezado('Momentos del proceso formativo', anchos[2]),
      celdaEncabezado('Recursos', anchos[3]),
      celdaEncabezado('Criterios de evaluación', anchos[4]),
    ],
  })

  // Primera columna (rowSpan): los campos con sus temas, agrupados una sola vez.
  const celdaCampos = celda({
    children: parrafosMulti(d.camposGlobalizado || ''),
    width: anchos[0],
    rowSpan: n,
  })

  const filas = [encabezado]
  for (let i = 0; i < semanas.length; i++) {
    const s = semanas[i]
    const celdas = []
    if (i === 0) celdas.push(celdaCampos)
    celdas.push(celda({ children: parrafosMulti(s.perfil || ''), width: anchos[1] }))
    celdas.push(
      celda({
        children: [
          parrafo(`Semana ${i + 1} · ${s.rotulo || ''}`, { bold: true }),
          ...parrafosMulti(s.momentos || ''),
        ],
        width: anchos[2],
      }),
    )
    celdas.push(celda({ children: parrafosMulti(s.recursos || ''), width: anchos[3] }))
    celdas.push(celda({ children: parrafosMulti(textoCriterios(s.criterios)), width: anchos[4] }))
    filas.push(new TableRow({ children: celdas }))
  }

  if (d._incluirAdaptacion !== false) {
    filas.push(
      new TableRow({
        children: [
          celda({
            children: [
              parrafo(
                'Adaptaciones curriculares: (Estudiantes con: dificultades en el aprendizaje generales y específicos, o ritmos de aprendizaje distinto y otros)',
                { bold: true },
              ),
              ...parrafosMulti(d.adaptaciones?.general || ''),
            ],
            width: ANCHO_TABLA,
            colSpan: 5,
            fill: GRIS_CLARO,
          }),
        ],
      }),
    )
  }

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(anchos),
    borders: BORDES_TABLA,
    rows: filas,
  })
}

// ─────────────────────────────────────────────────────────────────────────────
// TABLA 3 — ADAPTACIONES CURRICULARES SIGNIFICATIVAS
// ─────────────────────────────────────────────────────────────────────────────

function tablaAdaptaciones(significativas) {
  const anchos = [2200, 2400, 3466, 2400]

  const filaTitulo = new TableRow({
    children: [
      celda({
        children: [
          new Paragraph({
            alignment: AlignmentType.CENTER,
            children: [
              run('ADAPTACIONES CURRICULARES SIGNIFICATIVAS', {
                bold: true,
                color: TEXTO_ENCABEZADO,
                size: 17,
              }),
            ],
          }),
        ],
        width: ANCHO_TABLA,
        colSpan: 4,
        fill: AZUL,
        vAlign: VerticalAlign.CENTER,
      }),
    ],
  })

  const filaEncabezado = new TableRow({
    children: [
      celda({
        children: [parrafo('CONTENIDO', { bold: true, align: AlignmentType.CENTER })],
        width: anchos[0],
        fill: AZUL_CLARO,
        vAlign: VerticalAlign.CENTER,
      }),
      celda({
        children: [
          parrafo('Discapacidad/talento extraordinario/TDH/TEA y otros', {
            bold: true,
            align: AlignmentType.CENTER,
          }),
        ],
        width: anchos[1],
        fill: AZUL_CLARO,
        vAlign: VerticalAlign.CENTER,
      }),
      celda({
        children: [parrafo('Adaptación', { bold: true, align: AlignmentType.CENTER })],
        width: anchos[2],
        fill: AZUL_CLARO,
        vAlign: VerticalAlign.CENTER,
      }),
      celda({
        children: [parrafo('Criterio de evaluación', { bold: true, align: AlignmentType.CENTER })],
        width: anchos[3],
        fill: AZUL_CLARO,
        vAlign: VerticalAlign.CENTER,
      }),
    ],
  })

  // Fila con los datos cargados desde la app.
  //
  // Se conservan las CUATRO columnas del formato que la unidad educativa ya
  // recibe firmado; lo que la guía 2026 añade —barrera, momento, responsable e
  // indicador— entra DENTRO de las celdas que le corresponden. Cambiar la
  // cuadrícula habría obligado a cada dirección a aceptar un documento distinto
  // del que venían aprobando, y la RM no impone una cuadrícula nacional.
  const filaEstudianteLlena = (e, n) => {
    const tipo = nombreNecesidad(e)
    // Columna 2: quién y ante qué barrera. La barrera es el motivo de la
    // adaptación, así que acompaña a la necesidad y no al ajuste.
    const identificacion = [
      parrafo(`${etiquetaFila(e, n - 1)}:`, { bold: true }),
      ...parrafosMulti(tipo),
    ]
    if (e.barrera) {
      identificacion.push(parrafo(`Barrera: ${e.barrera}`, { size: 16 }))
    }
    // Columna 3: el ajuste, con cuándo entra y quién lo prepara.
    const ajuste = parrafosMulti(e.adaptacion || '')
    const pie = [
      e.momento && `Momento: ${e.momento}`,
      e.responsable && `Responsable: ${e.responsable}`,
    ]
      .filter(Boolean)
      .join(' · ')
    if (pie) ajuste.push(parrafo(pie, { size: 16 }))
    // Columna 4: el criterio y cómo se comprobará que el apoyo sirvió.
    const evaluacion = parrafosMulti(e.criterio || '')
    if (e.indicador) evaluacion.push(parrafo(`Indicador: ${e.indicador}`, { size: 16 }))

    return new TableRow({
      children: [
        celda({ children: parrafosMulti(e.contenido || ''), width: anchos[0] }),
        celda({ children: identificacion, width: anchos[1] }),
        celda({ children: ajuste, width: anchos[2] }),
        celda({ children: evaluacion, width: anchos[3] }),
      ],
    })
  }

  const lista = estudiantesConAdaptacion(significativas)

  const filasEstudiantes = lista.map((e, i) => filaEstudianteLlena(e, i + 1))

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(anchos),
    borders: BORDES_TABLA,
    rows: [filaTitulo, filaEncabezado, ...filasEstudiantes],
  })
}

/**
 * Las actividades de fortalecimiento que el maestro añadió (lib/bancoFortalecimiento.js):
 * una tabla por objetivo, con una columna por estación. Van en su propio
 * apartado, después del plan y antes de las adaptaciones: son para el grupo que
 * aún no logra un contenido básico del grado, no para un estudiante con
 * necesidades educativas.
 */
function tablasFortalecimiento(lista) {
  const NOMBRE = {
    N: 'No logrado · apoyo intensivo',
    P: 'En proceso · consolidación',
    L: 'Logrado · profundización',
  }
  const hijos = [
    parrafo('ACTIVIDADES DE FORTALECIMIENTO', { bold: true, size: 20 }),
    parrafo(
      `${NORMA.rm}, Art. 50, y Estrategia Nacional de Fortalecimiento de Logro de Aprendizajes 2026. El curso trabaja por estaciones según el diagnóstico.`,
      { size: 16 },
    ),
  ]
  for (const f of lista) {
    const claves = Object.keys(f.estaciones ?? {})
    if (!claves.length) continue
    const ancho = Math.floor(ANCHO_TABLA / claves.length)
    const anchos = claves.map((_, i) => (i === claves.length - 1 ? ANCHO_TABLA - ancho * i : ancho))
    const filaAncha = (children, opciones = {}) =>
      new TableRow({
        children: [celda({ children, width: ANCHO_TABLA, colSpan: claves.length, ...opciones })],
      })
    const rotulo =
      f.clave === 'ini'
        ? `${f.dominio} · ${f.grado === 1 ? 'Primer' : 'Segundo'} año`
        : `${f.materia} ${f.grado}.° · ${f.dominio}`
    hijos.push(
      new Table({
        width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
        columnWidths: escLista(anchos),
        borders: BORDES_TABLA,
        rows: [
          filaAncha(
            [
              new Paragraph({
                children: [run(rotulo.toUpperCase(), { bold: true, color: TEXTO_ENCABEZADO, size: 17 })],
              }),
            ],
            { fill: AZUL },
          ),
          filaAncha([
            new Paragraph({
              children: [run('Objetivo de fortalecimiento: ', { bold: true }), run(f.objetivo || '')],
            }),
            new Paragraph({ children: [run('Propósito: ', { bold: true }), run(f.proposito || '')] }),
            ...(f.fuente
              ? [new Paragraph({ children: [run('Fuente: ', { bold: true }), run(f.fuente, { size: 16 })] })]
              : []),
            // La nivelación que salió del diagnóstico de inicio (lib/diagnosticoInicio.js).
            ...(f.diagnostico
              ? [new Paragraph({ children: [run('Por qué: ', { bold: true }), run(f.diagnostico, { size: 16 })] })]
              : []),
          ]),
          new TableRow({
            children: claves.map((k, i) =>
              celda({
                children: [parrafo(NOMBRE[k] ?? k, { bold: true, align: AlignmentType.CENTER })],
                width: anchos[i],
                fill: AZUL_CLARO,
                vAlign: VerticalAlign.CENTER,
              }),
            ),
          }),
          new TableRow({
            children: claves.map((k, i) =>
              celda({
                children: [
                  parrafo(f.estaciones[k]?.titulo || '', { bold: true }),
                  ...parrafosMulti(f.estaciones[k]?.actividad || ''),
                ],
                width: anchos[i],
              }),
            ),
          }),
          filaAncha([
            new Paragraph({
              children: [run('Verificación al cierre: ', { bold: true }), run(f.verificacion || '')],
            }),
          ]),
        ],
      }),
      parrafo(''),
    )
  }
  return hijos
}

/**
 * Secundaria: las páginas del documento del Ministerio con la actividad
 * completa de la Estrategia (lib/estrategiaSecundaria.js). En la tabla del PDC
 * va sólo lo que se hace en pocas líneas; la lectura, las tablas y los dibujos
 * que el maestro necesita para darla están aquí, tal como los publicó el
 * Ministerio. Sin red, el Word sale igual y dice dónde encontrarlas.
 */
// Una página carta a 96 ppp (816 × 1056) achicada para que entre también en el
// PDC horizontal, cuyo alto útil es menor.
const PAGINA_ANCHO = 464
const PAGINA_ALTO = 600

async function anexoMaterialSecundaria(material) {
  const hijos = [
    new Paragraph({ children: [new PageBreak()] }),
    parrafo(TITULO_MATERIAL, { bold: true, size: 20 }),
    parrafo(NOTA_MATERIAL, { size: 16 }),
    ...material.map((m) =>
      parrafo(
        `• ${m.titulo} · ${m.capacidad} · ${m.area} (pág. ${paginaImpresa(m.paginas[0])}${m.paginas[1] > m.paginas[0] ? `-${paginaImpresa(m.paginas[1])}` : ''} del documento)`,
        { size: 17 },
      ),
    ),
  ]
  const paginas = paginasDelMaterial(material)
  const imagenes = await Promise.all(
    paginas.map(async (n) => {
      try {
        const r = await fetch(urlPagina(n))
        if (!r.ok) return null
        return new Uint8Array(await r.arrayBuffer())
      } catch {
        return null
      }
    }),
  )
  if (imagenes.some((x) => !x)) {
    hijos.push(
      parrafo(
        'No se pudieron adjuntar todas las páginas (sin conexión). Están en el Anexo 1 del documento del Ministerio, en las páginas indicadas.',
        { italics: true, size: 16 },
      ),
    )
  }
  for (const data of imagenes) {
    if (!data) continue
    hijos.push(
      new Paragraph({
        alignment: AlignmentType.CENTER,
        children: [
          new ImageRun({
            type: 'jpg',
            data,
            transformation: { width: PAGINA_ANCHO, height: PAGINA_ALTO },
          }),
        ],
      }),
    )
  }
  hijos.push(parrafo(''))
  return hijos
}

// ─────────────────────────────────────────────────────────────────────────────
// DOCUMENTO COMPLETO + DESCARGA
// ─────────────────────────────────────────────────────────────────────────────

function nombreArchivo(d) {
  const limpiar = (s) =>
    String(s || '')
      .normalize('NFD')
      .replace(/[̀-ͯ]/g, '')
      .replace(/[^a-zA-Z0-9]+/g, '-')
      .replace(/^-+|-+$/g, '')
  // CEA no entrega un PDC sino una planificación modular, y su documento no
  // lleva «N° de PDC»: sin esto el archivo salía como «…_T1_Nundefined.docx».
  // Las partes vacías se caen en vez de dejar su hueco. El PDC de Inicial no
  // tiene un área única —la tabla globalizada junta los cuatro campos— y salía
  // como «PDC__2_Inicial_T1_N1.docx», con el doble guión a la vista.
  const unir = (...partes) => partes.map(limpiar).filter(Boolean).join('_')
  if (d.nivel === 'CEA') {
    return `${unir('Plan-Modular', d.area, d.grado)}_T${d.trimestre}${sufijoPDC(d, { conNumero: false })}.docx`
  }
  // Sin N° de PDC el sufijo se cae entero, en vez de dejar «…_T1_Nundefined».
  // Hoy los 992 PDC guardados traen `num_pdc`, así que esto no le ha pasado a
  // nadie; pero es la misma forma de fallar que ya se arregló para CEA, y el
  // maestro que la encontrara recibiría un archivo con «undefined» en el nombre.
  // El N° y los temas abreviados al final: en la carpeta de descargas, dos PDC
  // del mismo N° no se distinguían (pedido del usuario, 24-09-2026).
  return `${unir('PDC', d.area, d.grado, d.nivel)}_T${d.trimestre}${sufijoPDC(d)}.docx`
}

/**
 * Genera el .docx oficial SEP Bolivia y lo descarga en el navegador.
 * `datos`: { nivel, area, grado, trimestre, num_pdc, periodos_semana,
 *            fecha_inicio, fecha_fin, distrito, unidad_educativa, director, maestro,
 *            objetivoAprendizaje, objetivoHolistico?, semanas, criterios }
 */
/** Construye el .docx del PDC y devuelve { blob, nombre } (sin descargar).
 *  Se reutiliza para descargar Y para compartir el archivo por WhatsApp. */
export async function generarDocxBlob(datos) {
  await ponerColores(datos)
  const d = datos
  // Vertical es el de siempre: su ancho útil es justo ANCHO_TABLA, así que la
  // escala vale 1 y el documento sale byte a byte como salía.
  const orientacion = orientacionValidaDocx(d.orientacion)
  return conEscala(orientacion, ANCHO_TABLA, () => armarDocxPDC(d, orientacion))
}

async function armarDocxPDC(datos, orientacion) {
  const d = datos
  const objetivoHolistico = d.objetivoHolistico?.trim() || OBJETIVOS_HOLISTICOS[d.nivel] || ''

  // Si vienen múltiples áreas (Primaria/Inicial multi-área), generamos una tabla
  // principal por cada una. Si no, mantenemos retrocompatibilidad usando los
  // campos planos de `d` como una sola área.
  const areasParaTabla =
    Array.isArray(d.areas) && d.areas.length > 0
      ? d.areas
      : [
          {
            area: d.area,
            objetivoAprendizaje: d.objetivoAprendizaje,
            objetivoHolistico: d.objetivoHolistico,
            semanas: d.semanas,
            criterios: d.criterios,
          },
        ]

  // CEA entrega una PLANIFICACION MODULAR, no un PDC: cambia el documento
  // entero, no solo la tabla. Sin datos referenciales de aula, sin «N° de PDC»,
  // con el Objetivo General del POA del centro delante del holistico, y sin la
  // tabla de adaptaciones curriculares, que ese documento no lleva.
  // Las tres devuelven los HIJOS del documento, no el documento: hay que
  // empaquetarlas igual que el camino normal.
  //
  // Devolverlas tal cual era el motivo de que **ningún documento de CEA se
  // pudiera descargar**. `generarDocxBlob` entregaba un array, el
  // `const { blob, nombre } = …` de `generarYDescargarDocx` sacaba dos
  // `undefined` y `URL.createObjectURL(undefined)` reventaba. Como la llamada
  // en el editor no esperaba la promesa ni la atrapaba, el fallo no se veía por
  // ninguna parte: el maestro pagaba su crédito, leía «⬇️ Descargando tu PDC» y
  // no recibía archivo. Lo tapaba que la vista previa dibuja su propio HTML, así
  // que en pantalla el documento se veía entero.
  const hijosCEA =
    d.formato === 'modulos'
      ? documentoModularCEA(d, areasParaTabla)
      : d.formato === 'modular_semestre'
        ? documentoModularSemestre(d, areasParaTabla)
        : d.formato === 'aula_taller'
          ? documentoAulaTaller(d, areasParaTabla)
          : null
  if (hijosCEA) return empaquetar(hijosCEA, orientacion, d)

  const hijos = [
    parrafo(encabezadoDeNivel(d.nivel, d.grado), {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
      font: SERIFA,
    }),
    parrafo(`PLAN DE DESARROLLO CURRICULAR Nº ${d.num_pdc || 1}`, {
      bold: true,
      size: 22,
      align: AlignmentType.CENTER,
      font: SERIFA,
      espacio: 30,
    }),
    parrafo(''),
    parrafo('1. DATOS REFERENCIALES', { bold: true, size: 20, font: SERIFA, espacio: 10 }),
    tablaDatosReferenciales(d),
    parrafo(''),
    parrafo('2. DESARROLLO', { bold: true, size: 20, font: SERIFA, espacio: 10 }),
  ]

  // El objetivo del POA del colegio, SÓLO si el maestro lo tiene (le llega por
  // el enlace del director, lib/poa/poa.js). La RM 0001/2026 (Art. 5) pide que
  // POA y PDC sean coherentes; sin objetivo el PDC sale idéntico a antes.
  if (d.objetivoPOA?.trim()) {
    hijos.push(
      parrafo('Objetivo general del POA de la unidad educativa', { bold: true }),
      ...parrafosMulti(d.objetivoPOA.trim(), { size: 18 }),
      parrafo(''),
    )
  }

  if (d.esGlobalizado) {
    // Inicial GLOBALIZADO: holístico integrado + objetivo del periodo, y una sola
    // tabla con una fila por semana (por campo o por componente de desarrollo).
    hijos.push(
      parrafo('Objetivo holístico de nivel', { bold: true }),
      parrafo(d.objetivoHolistico?.trim() || objetivoHolistico, { size: 18 }),
      parrafo(''),
    )
    if (d.objetivoPeriodo?.trim()) {
      hijos.push(
        parrafo('Objetivo del periodo', { bold: true }),
        parrafo(d.objetivoPeriodo.trim(), { size: 18 }),
        parrafo(''),
      )
    }
    hijos.push(tablaGlobalizado({ ...d, _incluirAdaptacion: true }), parrafo(''))
  } else {
    // Plantilla oficial 2026: «Objetivo holístico de nivel» arriba; el del área
    // va debajo (una vez si todas lo comparten, o dentro de cada área).
    const hol = holisticosDelDocumento({ nivel: d.nivel, objetivoHolistico: d.objetivoHolistico, areas: areasParaTabla })
    for (const h of [hol.deNivel, hol.delAreaUnico].filter(Boolean)) {
      hijos.push(parrafo(h.rotulo, { bold: true }), parrafo(h.texto, { size: 18 }), parrafo(''))
    }

    // La nota de adaptaciones generales es única del plan: va en la PRIMERA área
    // con contenido (no en una área vacía que el docente haya agregado sin llenar).
    const areaTieneContenido = (a) =>
      Boolean(a.objetivoAprendizaje?.trim()) ||
      (a.semanas ?? []).some((s) => s?.contenido?.trim() || s?.momentos?.trim())
    const idxNotaAdapt = Math.max(0, areasParaTabla.findIndex(areaTieneContenido))

    // Una tabla principal por área (con encabezado del nombre del área cuando hay >1).
    areasParaTabla.forEach((a, i) => {
      if (areasParaTabla.length > 1) {
        hijos.push(
          parrafo(`Área de saberes y conocimientos: ${a.area || `Área ${i + 1}`}`, {
            bold: true,
            size: 20,
          }),
        )
      }
      const holArea = hol.delArea(a)
      if (holArea) {
        hijos.push(parrafo(holArea.rotulo, { bold: true }), parrafo(holArea.texto, { size: 18 }), parrafo(''))
      }
      hijos.push(
        tablaPrincipal({
          ...d,
          objetivoAprendizaje: a.objetivoAprendizaje,
          semanas: a.semanas,
          criterios: a.criterios,
          // El perfil de salida es del ÁREA: cada tabla lleva el suyo. El de `d`
          // es el respaldo de la ruta de una sola área.
          perfilSalida: a.perfilSalida ?? d.perfilSalida,
          // La nota de adaptaciones generales va una sola vez (primera área con contenido).
          _incluirAdaptacion: i === idxNotaAdapt,
        }),
      )
      hijos.push(parrafo(''))
    })
  }

  const material = areasParaTabla.flatMap((a) => a.materialEstrategia ?? [])
  if (material.length) hijos.push(...(await anexoMaterialSecundaria(material)))

  if (d.fortalecimiento?.length) hijos.push(...tablasFortalecimiento(d.fortalecimiento))

  // Sin estudiantes no se imprime: sus filas en blanco ocupaban una hoja casi vacía.
  if (estudiantesConAdaptacion(d.adaptaciones?.significativas).length > 0) {
    hijos.push(tablaAdaptaciones(d.adaptaciones?.significativas))
  }

  return empaquetar(hijos, orientacion, d)
}

/**
 * De la lista de párrafos y tablas al `.docx` listo para descargar.
 *
 * Está aparte porque hay DOS caminos que terminan aquí —el PDC y los tres
 * formatos de CEA— y el de CEA no lo hacía: devolvía los hijos sueltos y el
 * archivo no llegaba a existir.
 */
async function empaquetar(hijos, orientacion, d) {
  const doc = new Document({
    styles: {
      default: {
        document: { run: { font: 'Arial', size: 18 } },
      },
    },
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
  return { blob, nombre: nombreArchivo(d) }
}

/** Dispara la descarga de un blob como archivo (reutilizable). */
export function descargarBlob(blob, nombre) {
  descargarArchivo(blob, nombre)
}

/** Genera y descarga el .docx del PDC (comportamiento de siempre). */
export async function generarYDescargarDocx(datos) {
  const { blob, nombre } = await generarDocxBlob(datos)
  descargarBlob(blob, nombre)
}

// ─────────────────────────────────────────────────────────────────────────────
// INSTRUMENTO DE EVALUACIÓN derivado del PDC (rúbrica o lista de cotejo)
// ─────────────────────────────────────────────────────────────────────────────

const limpiarNombre = (s) =>
  String(s || '')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-zA-Z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')

function documentoA4(hijos) {
  return new Document({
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
}

async function descargarDocx(doc, nombre) {
  const blob = await Packer.toBlob(doc)
  descargarArchivo(blob, nombre)
}

/** Banda de ponderación oficial 2026 (Ser 10 · Saber 45 · Hacer 40 · Autoeval 5 = 100). */
function tablaPonderacion() {
  const cols = [...PONDERACION_2026, { etiqueta: 'Total', puntos: PUNTOS_TOTALES }]
  const ancho = Math.floor(ANCHO_TABLA / cols.length)
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(cols.map(() => ancho)),
    borders: BORDES_TABLA,
    rows: [
      new TableRow({
        tableHeader: true,
        children: cols.map((c) => celdaEncabezado(c.etiqueta, ancho)),
      }),
      new TableRow({
        children: cols.map((c) =>
          celda({
            children: [parrafo(String(c.puntos), { bold: true, align: AlignmentType.CENTER })],
            width: ancho,
            vAlign: VerticalAlign.CENTER,
          }),
        ),
      }),
    ],
  })
}

function tablaEvaluacion(area, formato) {
  const cfg = FORMATOS[formato] ?? FORMATOS.rubrica
  const escala = cfg.escala
  const anchoDim = 1200
  const anchoInd = 4200
  const anchoEscala = Math.floor((ANCHO_TABLA - anchoDim - anchoInd) / escala.length)
  const anchos = [anchoDim, anchoInd, ...escala.map(() => anchoEscala)]

  const filas = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('Dimensión', anchos[0]),
        celdaEncabezado('Indicador (criterio de evaluación)', anchos[1]),
        ...escala.map((e, i) => celdaEncabezado(e, anchos[2 + i])),
      ],
    }),
  ]

  DIMENSIONES.forEach((d) => {
    const items = area.criterios?.[d.key] ?? []
    items.forEach((texto, idx) => {
      const celdas = []
      if (idx === 0) {
        celdas.push(
          celda({
            children: [parrafo(d.etiqueta, { bold: true })],
            width: anchos[0],
            rowSpan: items.length,
            fill: AZUL_CLARO,
            vAlign: VerticalAlign.CENTER,
          }),
        )
      }
      celdas.push(celda({ children: parrafosMulti(texto), width: anchos[1] }))
      escala.forEach((_, i) =>
        celdas.push(celda({ children: [parrafo('')], width: anchos[2 + i] })),
      )
      filas.push(new TableRow({ children: celdas }))
    })
  })

  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(anchos),
    borders: BORDES_TABLA,
    rows: filas,
  })
}

/**
 * Genera y descarga el instrumento de evaluación (.docx) derivado del PDC.
 * `formato`: 'rubrica' (niveles de logro) | 'cotejo' (Sí/En proceso/No).
 * `datos`: la fila guardada del PDC o el objeto del editor (se normaliza con areasDePDC).
 */
export async function generarYDescargarEvaluacion(datos, { formato = 'rubrica' } = {}) {
  await ponerColores(datos)
  const d = datos
  const areas = areasDePDC(d)
  const cfg = FORMATOS[formato] ?? FORMATOS.rubrica

  // En Inicial la evaluación es CUALITATIVA (RM 0190/2024): sin ponderación numérica.
  const esInicial = d.nivel === 'Inicial'
  const hijos = [
    parrafo(encabezadoDeNivel(d.nivel, d.grado), {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo('INSTRUMENTO DE EVALUACIÓN', { bold: true, size: 22, align: AlignmentType.CENTER }),
    parrafo(`${cfg.etiqueta} · alineada al PDC N° ${d.num_pdc || 1}`, {
      size: 18,
      align: AlignmentType.CENTER,
    }),
    parrafo(''),
    parrafo(
      `${d.nivel || ''} · ${d.grado || ''}${d.trimestre ? ` · ${d.trimestre}° trimestre` : ''}`,
      { bold: true },
    ),
    parrafo(''),
    ...(esInicial
      ? [
          parrafo('Evaluación cualitativa (Reglamento RM N° 0190/2024)', { bold: true, size: 18 }),
          parrafo(
            'En Educación Inicial la evaluación es cualitativa, permanente y formativa: se valora el proceso mediante observación, registro anecdótico, lista de cotejo y producciones, sin ponderación numérica. La promoción es automática con seguimiento y acompañamiento.',
            { size: 16 },
          ),
          parrafo(''),
        ]
      : [
          parrafo(`Ponderación oficial 2026 (${NORMA.rmLarga})`, { bold: true, size: 18 }),
          tablaPonderacion(),
          parrafo('La autoevaluación (5 puntos) se valora en su propio instrumento.', {
            italics: true,
            size: 16,
          }),
          parrafo(''),
        ]),
  ]

  areas.forEach((a) => {
    if (areas.length > 1 || a.area) {
      hijos.push(parrafo(`Área: ${a.area || ''}`, { bold: true, size: 20 }))
    }
    hijos.push(tablaEvaluacion(a, formato))
    hijos.push(parrafo(''))
  })

  hijos.push(
    parrafo(`Escala de valoración: ${cfg.escala.join(' · ')}.`, { italics: true, size: 16 }),
  )

  const nombre = `Evaluacion_${limpiarNombre(cfg.etiqueta)}_${limpiarNombre(d.area || areas[0]?.area)}_${limpiarNombre(d.grado)}_T${d.trimestre || ''}${sufijoPDC(d)}.docx`
  await descargarDocx(documentoA4(hijos), nombre)
}

// ─────────────────────────────────────────────────────────────────────────────
// AUTOEVALUACIÓN del estudiante (convivencia + participación, 5 pts) — RM 0001/2026, Art. 29
// ─────────────────────────────────────────────────────────────────────────────

function tablaAutoevaluacion(area = '') {
  const anchoDim = 1400
  const anchoInd = 5400
  const anchoEscala = Math.floor((ANCHO_TABLA - anchoDim - anchoInd) / ESCALA_AUTOEVAL.length)
  const anchos = [anchoDim, anchoInd, ...ESCALA_AUTOEVAL.map(() => anchoEscala)]
  const filas = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('Aspecto', anchos[0]),
        celdaEncabezado('Me evalúo: ¿cómo lo hago?', anchos[1]),
        ...ESCALA_AUTOEVAL.map((e, i) => celdaEncabezado(e, anchos[2 + i])),
      ],
    }),
  ]
  const filasPorDim = indicadoresAutoevaluacion(area)
  ASPECTOS_AUTOEVAL.forEach((dim) => {
    const items = filasPorDim.filter((f) => f.dimension === dim)
    items.forEach((row, idx) => {
      const celdas = []
      if (idx === 0) {
        celdas.push(
          celda({
            children: [parrafo(dim, { bold: true })],
            width: anchos[0],
            rowSpan: items.length,
            fill: AZUL_CLARO,
            vAlign: VerticalAlign.CENTER,
          }),
        )
      }
      celdas.push(celda({ children: parrafosMulti(row.texto), width: anchos[1] }))
      ESCALA_AUTOEVAL.forEach((_, i) =>
        celdas.push(celda({ children: [parrafo('')], width: anchos[2 + i] })),
      )
      filas.push(new TableRow({ children: celdas }))
    })
  })
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(anchos),
    borders: BORDES_TABLA,
    rows: filas,
  })
}

/** Genera y descarga la ficha de autoevaluación del estudiante (.docx). */
export async function generarYDescargarAutoevaluacion(datos) {
  await ponerColores(datos)
  const d = datos
  const areaAuto =
    d.area || (Array.isArray(d.pdc_areas) ? d.pdc_areas[0]?.area : d.areas?.[0]?.area)
  const hijos = [
    parrafo(encabezadoDeNivel(d.nivel, d.grado), {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo('AUTOEVALUACIÓN DEL ESTUDIANTE', { bold: true, size: 22, align: AlignmentType.CENTER }),
    parrafo(
      d.nivel === 'Inicial'
        ? 'Convivencia y participación · autoevaluación cualitativa (sin puntaje)'
        : 'Convivencia y participación · vale 5 puntos · UNA vez por trimestre',
      { size: 18, align: AlignmentType.CENTER },
    ),
    parrafo(''),
    parrafo(
      `${d.nivel || ''} · ${d.grado || ''}${d.trimestre ? ` · ${d.trimestre}° trimestre` : ''}`,
      { bold: true },
    ),
    parrafo('Estudiante: ______________________________________', { size: 18 }),
    parrafo(''),
    parrafo('Marca con honestidad. Es un referente para tu maestra o maestro.', {
      italics: true,
      size: 16,
    }),
    parrafo(''),
    tablaAutoevaluacion(areaAuto),
    parrafo(''),
    parrafo(`Escala: ${ESCALA_AUTOEVAL.join(' · ')}.`, { italics: true, size: 16 }),
    parrafo(''),
    // La misma cuenta que la pantalla «Autoevaluación» del cuaderno
    // (autoevaluacionDesdeFicha): con la ficha en la mano, el maestro sólo
    // copia el número de la última casilla.
    parrafo(
      `Para la maestra o el maestro: 2 por cada «Siempre» y 1 por cada «A veces» = ____ de ${PUNTOS_FICHA}   →   ` +
        tablaFicha()
          .map((t) => `${t.desde === t.hasta ? t.desde : `${t.desde}-${t.hasta}`}: ${t.nota}`)
          .join(' · ') +
        '   →   Autoevaluación: ____ / 5',
      { size: 16 },
    ),
  ]
  // Sin el N° de PDC: la autoevaluación es del trimestre, no de cada PDC, y el
  // «PDC1» en el nombre hacía creer que había que tomarla tres veces.
  const nombre = `Autoevaluacion_${[limpiarNombre(areaAuto), limpiarNombre(d.grado)].filter(Boolean).join('_')}_T${d.trimestre || ''}.docx`
  await descargarDocx(documentoA4(hijos), nombre)
}

// ─────────────────────────────────────────────────────────────────────────────
// EVALUACIÓN DIAGNÓSTICA de inicio (formato 2026)
// ─────────────────────────────────────────────────────────────────────────────

function tablaDiagnostico(filas) {
  const anchoCap = 5200
  const anchoArea = 3200
  const anchoInst = ANCHO_TABLA - anchoCap - anchoArea
  const anchos = [anchoCap, anchoArea, anchoInst]
  const rows = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('Capacidades, cualidades y potencialidades', anchos[0]),
        celdaEncabezado('Campo y área de saberes', anchos[1]),
        celdaEncabezado('Instrumento', anchos[2]),
      ],
    }),
    ...filas.map(
      (f) =>
        new TableRow({
          children: [
            celda({ children: parrafosMulti(f.capacidad), width: anchos[0] }),
            celda({ children: [parrafo(f.area || '')], width: anchos[1] }),
            celda({ children: [parrafo(f.instrumento || '')], width: anchos[2] }),
          ],
        }),
    ),
  ]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(anchos),
    borders: BORDES_TABLA,
    rows,
  })
}

/** Genera y descarga el plan de evaluación diagnóstica de inicio (.docx). */
export async function generarYDescargarDiagnostico(datos) {
  await ponerColores(datos)
  const d = datos
  const plan = planDiagnostico(d)
  const cualitativa = d.nivel === 'Inicial'
  const hijos = [
    parrafo(encabezadoDeNivel(d.nivel, d.grado), {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo('EVALUACIÓN DIAGNÓSTICA', { bold: true, size: 22, align: AlignmentType.CENTER }),
    parrafo('Evaluación de inicio de gestión', { size: 18, align: AlignmentType.CENTER }),
    parrafo(''),
    parrafo('1. Datos referenciales', { bold: true, size: 20 }),
    tablaDatosReferenciales(d),
    parrafo(''),
    parrafo('2. Justificación', { bold: true, size: 20 }),
    ...parrafosMulti(plan.justificacion),
    parrafo(''),
    parrafo('3. Objetivo', { bold: true, size: 20 }),
    ...parrafosMulti(plan.objetivo),
    parrafo(''),
    parrafo('4. Desarrollo del plan', { bold: true, size: 20 }),
    tablaDiagnostico(plan.filas),
    parrafo(''),
    parrafo(
      cualitativa
        ? 'En Educación Inicial la valoración es cualitativa.'
        : 'Resultados: insumo para ajustar la planificación y prever adaptaciones.',
      { italics: true, size: 16 },
    ),
  ]
  const nombre = `Diagnostico_${limpiarNombre(d.area || plan.filas[0]?.area)}_${limpiarNombre(d.grado)}${sufijoPDC(d)}.docx`
  await descargarDocx(documentoA4(hijos), nombre)
}

// ─────────────────────────────────────────────────────────────────────────────
// ACTIVIDADES EVALUATIVAS por tema (10–15): guía del maestro y cuadernillo
// imprimible del estudiante. Ver src/lib/actividadesEvaluativas.js.
// ─────────────────────────────────────────────────────────────────────────────

function tablaActividades(items, { conPuntos = true } = {}) {
  const anchoN = 600
  const anchoDim = 1400
  const anchoTipo = 2000
  const anchoPts = conPuntos ? 800 : 0
  const anchoEnun = ANCHO_TABLA - anchoN - anchoDim - anchoTipo - anchoPts
  const anchos = [anchoN, anchoDim, anchoTipo, anchoEnun, anchoPts]
  const rows = [
    new TableRow({
      tableHeader: true,
      children: [
        celdaEncabezado('N°', anchos[0]),
        celdaEncabezado('Dimensión', anchos[1]),
        celdaEncabezado('Tipo', anchos[2]),
        celdaEncabezado('Actividad evaluativa', anchos[3]),
        // El maestro tenía que repartir los 100 puntos a mano aunque la app ya
        // conoce la ponderación de la RM 0001/2026. En Inicial no hay columna:
        // la valoración es cualitativa (RM 0190/2024).
        ...(conPuntos ? [celdaEncabezado('Pts.', anchos[4])] : []),
      ],
    }),
    ...items.map(
      (it) =>
        new TableRow({
          children: [
            celda({
              children: [parrafo(String(it.n), { align: AlignmentType.CENTER })],
              width: anchos[0],
              vAlign: VerticalAlign.CENTER,
            }),
            celda({
              children: [
                parrafo(it.dimension, { bold: true }),
                // En CEA el Decidir se conserva, pero sus puntos siguen yendo a
                // la autoevaluación. En Regular ya se rotula «Autoevaluación».
                ...(it.enAutoevaluacion && it.dimension === 'Decidir'
                  ? [parrafo('(autoevaluación)', { size: 14 })]
                  : []),
              ],
              width: anchos[1],
            }),
            celda({ children: [parrafo(it.tipo)], width: anchos[2] }),
            celda({ children: parrafosMulti(it.enunciado), width: anchos[3] }),
            ...(conPuntos
              ? [
                  celda({
                    children: [
                      parrafo(it.puntos != null ? String(it.puntos) : '', {
                        align: AlignmentType.CENTER,
                        bold: true,
                      }),
                    ],
                    width: anchos[4],
                    vAlign: VerticalAlign.CENTER,
                  }),
                ]
              : []),
          ],
        }),
    ),
  ]
  return new Table({
    width: { size: esc(ANCHO_TABLA), type: WidthType.DXA },
    columnWidths: escLista(conPuntos ? anchos : anchos.slice(0, 4)),
    borders: BORDES_TABLA,
    rows,
  })
}

const LINEA_RESPUESTA = '_'.repeat(90) // renglón para responder en el cuadernillo

/**
 * El espacio que necesita cada actividad, según lo que pide.
 *
 * Dos renglones para todo era el mismo hueco para «menciona tres elementos» que
 * para «dibuja y escribe» o «elabora una maqueta»: en el primero sobra papel y
 * en los otros el estudiante escribe en el margen.
 */
function espacioDeRespuesta(it) {
  const t = `${it.tipo ?? ''} ${it.enunciado ?? ''}`.toLowerCase()
  // Lo que se dibuja, se crea o se construye necesita un recuadro, no renglones.
  if (/dibuj|maqueta|afiche|mapa|esquema|l[ií]nea de tiempo|crea |creación|obra/.test(t)) {
    return [
      parrafo(''),
      parrafo(LINEA_RESPUESTA, { color: 'CCCCCC', size: 16 }),
      parrafo(''),
      parrafo(''),
      parrafo(LINEA_RESPUESTA, { color: 'CCCCCC', size: 16 }),
    ]
  }
  // Lo que se hace fuera de la hoja —ejecutar, presentar, entrevistar— sólo
  // necesita dónde anotar la constancia.
  if (/ejecuta|presenta|expone|entrevista|observa|realiza|organiza|practica/.test(t)) {
    return [parrafo(LINEA_RESPUESTA, { color: '999999', size: 16 })]
  }
  // Lo que se argumenta necesita más renglones que lo que se enumera.
  const largo = /explica|fundamenta|argumenta|describe|comenta|redacta|texto|párrafo/.test(t)
  return Array.from({ length: largo ? 4 : 2 }, () =>
    parrafo(LINEA_RESPUESTA, { color: '999999', size: 16 }),
  )
}

/**
 * Genera y descarga las actividades evaluativas del PDC (.docx).
 * `variante`: 'maestro' (tabla con dimensión y tipo) | 'estudiante'
 * (cuadernillo imprimible, numerado y con renglones para responder).
 */
export async function generarYDescargarActividades(datos, { variante = 'maestro' } = {}) {
  await ponerColores(datos)
  const d = datos
  const porArea = actividadesDePDC(d)
  // En Inicial no hay cuadernillo: el niño todavía no lee ni escribe, así que
  // la variante «para el estudiante» es en realidad la GUÍA DE OBSERVACIÓN de
  // la maestra —mismas situaciones, valoración cualitativa y espacio para
  // anotar la evidencia—. Entregarle renglones a un niño de cuatro años era
  // darle un documento sin destinatario.
  const cualitativo = esCualitativo(d.nivel)
  const esObservacion = variante === 'estudiante' && cualitativo
  const esCuadernillo = variante === 'estudiante' && !cualitativo

  const hijos = [
    parrafo(encabezadoDeNivel(d.nivel, d.grado), {
      bold: true,
      size: 24,
      align: AlignmentType.CENTER,
    }),
    parrafo(
      esObservacion
        ? 'GUÍA DE OBSERVACIÓN DE LA MAESTRA O MAESTRO'
        : esCuadernillo
          ? 'CUADERNILLO DE ACTIVIDADES DEL ESTUDIANTE'
          : 'ACTIVIDADES EVALUATIVAS · GUÍA DEL MAESTRO',
      { bold: true, size: 22, align: AlignmentType.CENTER },
    ),
    parrafo(
      `${d.nivel || ''} · ${d.grado || ''}${d.trimestre ? ` · ${d.trimestre}° trimestre` : ''} · PDC N° ${d.num_pdc || 1}`,
      { size: 18, align: AlignmentType.CENTER },
    ),
    parrafo(''),
  ]
  if (esObservacion) {
    hijos.push(
      parrafo('Niña/o: ______________________________________  Fecha: ______________', {
        size: 18,
      }),
      parrafo(
        'Propón cada situación durante la jornada y registra lo observado. La valoración es ' +
          'cualitativa y permanente (RM N° 0190/2024): no lleva puntaje.',
        { italics: true, size: 16 },
      ),
      parrafo(''),
    )
  } else if (esCuadernillo) {
    hijos.push(
      parrafo('Estudiante: ______________________________________  Fecha: ______________', {
        size: 18,
      }),
      parrafo(''),
    )
  } else {
    hijos.push(
      parrafo(
        cualitativo
          ? 'Situaciones de aprendizaje por tema, elegidas según el campo y la edad. En Inicial la ' +
              'valoración es cualitativa y permanente (RM N° 0190/2024): se observa el proceso, sin ' +
              'puntaje. Selecciona, adapta o amplía las que apliques con tu grupo.'
          : 'Batería de 10 a 15 actividades por tema, elegidas según el área y el año de escolaridad. ' +
              `El puntaje sigue la ${NORMA.rm} —Ser 10 · Saber 45 · Hacer 40— y los ítems de ` +
              'autoevaluación suman 5 pts: cada tema suma 100. Selecciona, adapta o amplía ' +
              'las actividades que apliques con tu grupo.',
        { italics: true, size: 16 },
      ),
      parrafo(''),
    )
  }

  porArea.forEach((a) => {
    if (porArea.length > 1 || a.area) {
      hijos.push(parrafo(`Área: ${a.area}`, { bold: true, size: 20 }))
    }
    a.temas.forEach((t) => {
      hijos.push(parrafo(`Tema: ${t.tema}`, { bold: true, size: 18 }))
      if (esObservacion) {
        // Una situación por bloque: qué proponer, cómo valorarlo y dónde anotar
        // lo que se vio. La escala es la cualitativa de Inicial.
        t.items.forEach((it) => {
          hijos.push(parrafo(`${it.n}. ${it.enunciado}`, { size: 18 }))
          hijos.push(
            parrafo('Valoración:   ☐ Lo logra    ☐ En proceso    ☐ Con apoyo', {
              size: 16,
              color: '444444',
            }),
          )
          hijos.push(
            parrafo(`Evidencia observada: ${LINEA_RESPUESTA}`, { color: '999999', size: 16 }),
          )
          hijos.push(parrafo(''))
        })
      } else if (esCuadernillo) {
        t.items.forEach((it) => {
          // El puntaje a la vista: el estudiante sabe cuánto vale cada consigna
          // y el maestro no tiene que anotarlo a mano en cada hoja.
          const pts = it.puntos != null ? `  (${it.puntos} pts)` : ''
          hijos.push(parrafo(`${it.n}. ${it.enunciado}${pts}`, { size: 18 }))
          hijos.push(...espacioDeRespuesta(it))
          hijos.push(parrafo(''))
        })
      } else {
        hijos.push(tablaActividades(t.items, { conPuntos: !cualitativo }))
        hijos.push(parrafo(''))
      }
    })
    hijos.push(parrafo(''))
  })

  const nombre = `${esCuadernillo ? 'Cuadernillo' : 'Actividades'}_${limpiarNombre(d.area || porArea[0]?.area)}_${limpiarNombre(d.grado)}_T${d.trimestre || ''}${sufijoPDC(d)}.docx`
  await descargarDocx(documentoA4(hijos), nombre)
}
